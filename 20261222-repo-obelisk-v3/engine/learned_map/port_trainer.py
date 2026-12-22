"""Fixed-basis continuous native-port trainer through ObeliskSystem's causal NLL (R-027).

Learns continuous native cell locations e = (a, b, theta) on a fixed populated bulk field basis U_m
together with constrained dynamics (f_c(L) + i omega J_theta, gamma >= 0, declared process noise q,
observation calibration) by minimizing causal predictive NLL through the actual propagation and
belief-update sequence:

  (sigma, tau, theta) -> (a, b, theta) [open admissible set]
    -> 3D profile phi_e on fixed quadrature -> p_m(e) = U_m^T W phi_e
    -> coverage check eps_m(e)^2 = 1 - ||p_m(e)||^2 -> normalized port b_m(e)
    -> constrained H_theta, loss, Van Loan (X_r, Q_d)
    -> causal observation sequence (classical nondestructive or passive tap) -> NLL.

No dense X @ W shortcut, no prescribed depth/apex formula, and no eigh of a learned quantity is differentiated. eigh is applied only to the constant projector (in nll_and_grad, and in ObeliskSystem.stationary_covariance) and for a PSD sanity clean-up of the stationary covariance, never to a quantity being optimized.
"""
from __future__ import annotations

import math
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import expm, expm_frechet, solve_continuous_lyapunov
from scipy.optimize import minimize

from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    ProcessNoise,
    real_rep,
    to_quadratures,
)
from engine.coherent_bridge.smooth_profiles import SmoothCell, profile_and_gradient


def _sigmoid(x: np.ndarray | float) -> np.ndarray | float:
    x_arr = np.asarray(x, dtype=float)
    out = np.where(x_arr >= 0.0, 1.0 / (1.0 + np.exp(-np.clip(x_arr, -60.0, 60.0))),
                   np.exp(np.clip(x_arr, -60.0, 60.0)) / (1.0 + np.exp(np.clip(x_arr, -60.0, 60.0))))
    return float(out) if np.ndim(x) == 0 else out


def _softplus(x: float) -> float:
    if x > 40.0:
        return float(x)
    if x < -40.0:
        return math.exp(x)
    return math.log1p(math.exp(x))


def _inv_softplus(y: float, floor: float = 1e-8) -> float:
    yv = max(float(y), floor)
    if yv > 40.0:
        return yv
    return math.log(math.expm1(yv))


def _inv_sigmoid(p: float, eps: float = 1e-6) -> float:
    pc = min(max(float(p), eps), 1.0 - eps)
    return math.log(pc / (1.0 - pc))


@dataclass(frozen=True)
class AdmissibleBounds:
    """Open admissible region 0 < b < a - d_min < a < a_max < 1 for trainable SmoothCells."""

    d_min: float = 0.04
    d_max_apex: float = 0.05

    def __post_init__(self) -> None:
        if self.d_min <= 0.0 or self.d_max_apex <= 0.0 or self.d_min + self.d_max_apex >= 1.0:
            raise ValueError("need d_min > 0, d_max_apex > 0, and d_min + d_max_apex < 1")

    @property
    def a_max(self) -> float:
        return 1.0 - self.d_max_apex

    def to_cell_params(self, sigma: float, tau: float, theta: float) -> Tuple[float, float, float, np.ndarray]:
        """Map unconstrained (sigma, tau, theta) -> (a, b, theta) and its 3x3 Jacobian."""
        s_sig = float(_sigmoid(sigma))
        s_tau = float(_sigmoid(tau))
        span_a = self.a_max - self.d_min
        a = self.d_min + span_a * s_sig
        b = (a - self.d_min) * s_tau

        da_dsigma = span_a * s_sig * (1.0 - s_sig)
        db_dsigma = s_tau * da_dsigma
        db_dtau = (a - self.d_min) * s_tau * (1.0 - s_tau)
        jac = np.array(
            [
                [da_dsigma, 0.0, 0.0],
                [db_dsigma, db_dtau, 0.0],
                [0.0, 0.0, 1.0],
            ],
            dtype=float,
        )
        return a, b, float(theta), jac

    def from_cell(self, cell: SmoothCell) -> Tuple[float, float, float]:
        """Invert (a, b, theta) inside the open admissible bounds into (sigma, tau, theta)."""
        span_a = self.a_max - self.d_min
        p_a = (cell.a - self.d_min) / span_a
        if not (0.0 < p_a < 1.0):
            raise ValueError(
                f"cell a={cell.a} lies outside the open admissible range ({self.d_min}, {self.a_max}); "
                "it would be silently relocated"
            )
        p_b = cell.b / (cell.a - self.d_min)
        if not (0.0 < p_b < 1.0):
            raise ValueError(
                f"cell (a={cell.a}, b={cell.b}) violates 0 < b < a - d_min with d_min={self.d_min}; "
                "it would be silently relocated"
            )
        return _inv_sigmoid(p_a), _inv_sigmoid(p_b), float(cell.theta)


@dataclass(frozen=True)
class FixedNativeFieldBasis:
    """Fixed populated native bulk field basis U_m and geometric operators (no runtime eigh)."""

    system: ObeliskSystem
    points: np.ndarray
    weights: np.ndarray
    U_m: np.ndarray
    W_U: np.ndarray
    Pi: np.ndarray
    G: np.ndarray
    L_ref: np.ndarray
    J_theta: np.ndarray
    n_cells: int
    dim: int = 0             # state dimension (n_cells in the legacy configuration)
    G_state: np.ndarray = None  # J G J^T: the native noise prior in state coordinates

    @classmethod
    def from_system(cls, system: ObeliskSystem) -> "FixedNativeFieldBasis":
        if system.rank == 0:
            raise ValueError("populated bulk basis requires active rank > 0")
        if isinstance(system.roughness_scale, str) and system.roughness_scale != "none":
            raise ValueError(
                "PortTrainer requires fixed roughness reference units: build the bulk ObeliskSystem "
                "with roughness_scale='none' or a fixed positive float"
            )
        w = np.asarray(system.weights, dtype=float)
        u_m = np.real(system.F).astype(float)
        return cls(
            system=system,
            points=np.asarray(system.points, dtype=float),
            weights=w,
            U_m=u_m,
            W_U=w[:, None] * u_m,
            Pi=np.real(system.Pi).astype(float),
            G=np.real(system.G).astype(float),
            L_ref=np.real(system.L_norm).astype(float),
            J_theta=np.real(system.azimuthal_generator()).astype(float),
            n_cells=system.n_cells,
            dim=system.dim,
            G_state=np.real(system.G_state).astype(float),
        )


def _profile_and_param_derivs(
    points: np.ndarray,
    a: float,
    b: float,
    theta: float,
    tangent_width: float = 0.16,
    azimuth_width: float = 0.18,
    inward_floor: float = 0.12,
    inward_ratio: float = 0.7,
) -> Tuple[np.ndarray, np.ndarray]:
    """Unnormalized smooth two-anchor profile phi_raw and d(phi_raw)/d(a, b, theta) of shape (N_q, 3)."""
    c, s = math.cos(theta), math.sin(theta)
    m = 0.5 * (a + b)
    d = a - b
    delta2 = 0.5 * d * d
    midpoint = np.array([(1.0 - m) * c, (1.0 - m) * s, m], dtype=float)
    e_t = np.array([-c, -s, 1.0], dtype=float) / math.sqrt(2.0)
    e_n = np.array([-c, -s, -1.0], dtype=float) / math.sqrt(2.0)
    e_y = np.array([-s, c, 0.0], dtype=float)
    frame = np.column_stack((e_t, e_n, e_y))

    rel = points - midpoint[None, :]
    coords = rel @ frame
    t, n, y = coords[:, 0], coords[:, 1], coords[:, 2]

    wt2 = tangent_width * tangent_width
    denom = wt2 * (wt2 + 4.0 * delta2)
    wn2 = inward_floor * inward_floor + (inward_ratio * in_delta(d)) ** 2
    wy2 = azimuth_width * azimuth_width

    diff = t * t - delta2
    V = (diff * diff) / denom + (n * n) / wn2 + (y * y) / wy2
    phi_raw = np.exp(-0.5 * V)

    # d(delta^2)/da = d, d(wn^2)/da = inward_ratio^2 * d, dt/da = dt/db = -1/sqrt(2)
    dV_dt_term = (4.0 * t * diff / denom) * (-1.0 / math.sqrt(2.0))
    dV_ddelta2 = -(2.0 * diff) / denom - (4.0 * wt2 * (diff * diff)) / (denom * denom)
    dV_dwn2 = -(n * n) / (wn2 * wn2)
    d_struct = d * dV_ddelta2 + (inward_ratio * inward_ratio * d) * dV_dwn2

    dV_da = dV_dt_term + d_struct
    dV_db = dV_dt_term - d_struct

    # Theta derivatives: dt/dtheta = -y/sqrt(2), dn/dtheta = -y/sqrt(2), dy/dtheta = -(1-m) + (t+n)/sqrt(2)
    inv_rt2 = 1.0 / math.sqrt(2.0)
    dt_dth = -y * inv_rt2
    dn_dth = -y * inv_rt2
    dy_dth = -(1.0 - m) + (t + n) * inv_rt2
    dV_dth = (4.0 * t * diff / denom) * dt_dth + (2.0 * n / wn2) * dn_dth + (2.0 * y / wy2) * dy_dth

    dphi = -0.5 * phi_raw[:, None] * np.column_stack((dV_da, dV_db, dV_dth))
    return phi_raw, dphi


def in_delta(d: float) -> float:
    return d / math.sqrt(2.0)


def project_candidate_cell(
    basis: FixedNativeFieldBasis,
    cell: SmoothCell,
    min_coverage: float = 0.0,
) -> Dict[str, object]:
    """Project a SmoothCell onto the fixed bulk basis U_m without renormalizing away poor coverage."""
    phi_raw, _ = profile_and_gradient(basis.points, cell)
    norm_sq = float(np.dot(basis.weights, phi_raw * phi_raw))
    if norm_sq <= 1e-24:
        raise ValueError("candidate SmoothCell has zero L^2 norm on the cone quadrature")
    phi = phi_raw / math.sqrt(norm_sq)
    p_m = basis.W_U.T @ phi
    cov = float(np.dot(p_m, p_m))
    eps_sq = max(0.0, 1.0 - cov)
    if cov <= 1e-16:
        raise ValueError("candidate SmoothCell has zero projection onto the fixed bulk basis U_m")
    if cov < float(min_coverage):
        raise ValueError(
            f"candidate SmoothCell coverage ||p_m||^2={cov:.4f} is below min_coverage={min_coverage:.4f} "
            f"(residual eps_m^2={eps_sq:.4f})"
        )
    b_m = p_m / math.sqrt(cov)
    return {
        "p_m": p_m,
        "b_m": b_m,
        "coverage": cov,
        "coverage_residual": eps_sq,
    }


def project_candidate_with_grad(
    basis: FixedNativeFieldBasis,
    sigma: float,
    tau: float,
    theta: float,
    bounds: AdmissibleBounds,
    tangent_width: float = 0.16,
    azimuth_width: float = 0.18,
    inward_floor: float = 0.12,
    inward_ratio: float = 0.7,
) -> Dict[str, object]:
    """Smooth projection (sigma, tau, theta) -> (b_m, coverage, db_m/du, deps_sq/du)."""
    a, b, th, jac_abt = bounds.to_cell_params(sigma, tau, theta)
    cell = SmoothCell(
        a=a,
        b=b,
        theta=th,
        tangent_width=tangent_width,
        azimuth_width=azimuth_width,
        inward_floor=inward_floor,
        inward_ratio=inward_ratio,
    )
    phi_raw, dphi_abt = _profile_and_param_derivs(
        basis.points,
        a,
        b,
        th,
        tangent_width=tangent_width,
        azimuth_width=azimuth_width,
        inward_floor=inward_floor,
        inward_ratio=inward_ratio,
    )
    dphi_u = dphi_abt @ jac_abt  # (N_q, 3)

    w = basis.weights
    norm_sq = float(np.dot(w, phi_raw * phi_raw))
    if norm_sq <= 1e-24:
        raise ValueError("candidate SmoothCell has zero L^2 norm on the cone quadrature")
    inv_norm = 1.0 / math.sqrt(norm_sq)
    phi = phi_raw * inv_norm
    # d(phi)/du = inv_norm * (dphi_raw/du - phi * <w * phi, dphi_raw/du>)
    proj_inner = (w * phi) @ dphi_u  # (3,)
    dphi_du = inv_norm * (dphi_u - np.outer(phi, proj_inner))

    p_m = basis.W_U.T @ phi
    dp_m_du = basis.W_U.T @ dphi_du  # (n_cells, 3)

    cov = float(np.dot(p_m, p_m))
    if cov <= 1e-18:
        raise ValueError("candidate SmoothCell has negligible projection onto fixed U_m")
    p_norm = math.sqrt(cov)
    b_m = p_m / p_norm
    # d(b_m)/du = (I - b_m b_m^T) (dp_m/du) / ||p_m||
    db_m_du = (dp_m_du - np.outer(b_m, b_m @ dp_m_du)) / p_norm
    deps_sq_du = -2.0 * (p_m @ dp_m_du)
    return {
        "cell": cell,
        "p_m": p_m,
        "b_m": b_m,
        "coverage": cov,
        "coverage_residual": max(0.0, 1.0 - cov),
        "db_m_du": db_m_du,
        "deps_sq_du": deps_sq_du,
    }


@dataclass(frozen=True)
class PortStream:
    """Time series over T steps on a fixed port set of size P.

    observations has shape (T, P); missing readings are NaN (or None converted to NaN) and are
    never turned into zeros. dts has shape (T,) of nonnegative step durations before each step's reads.
    """

    dts: np.ndarray
    observations: np.ndarray
    phases: Optional[np.ndarray] = None
    drives: Optional[np.ndarray] = None

    def __post_init__(self) -> None:
        dts = np.asarray(self.dts, dtype=float)
        obs = np.asarray(self.observations, dtype=float)
        if obs.ndim != 2:
            raise ValueError("observations must have shape (T, P)")
        if dts.shape != (obs.shape[0],) or np.any(dts < 0.0) or not np.all(np.isfinite(dts)):
            raise ValueError("dts must have shape (T,) of finite nonnegative durations")
        if np.any(np.isinf(obs)):
            raise ValueError("observations must be finite or NaN (NaN marks a missing reading); got +/-inf")
        if self.phases is not None:
            ph = np.asarray(self.phases, dtype=float)
            if ph.shape != obs.shape or not np.all(np.isfinite(ph)):
                raise ValueError(f"phases must be finite with shape {obs.shape}")
        if self.drives is not None:
            dr = np.asarray(self.drives, dtype=complex)
            if dr.ndim != 2 or dr.shape[0] != obs.shape[0] or not np.all(np.isfinite(dr)):
                raise ValueError("drives must be finite with shape (T, n_cells)")


@dataclass(frozen=True)
class PortTrainerConfig:
    """Declared architecture & modeling choices for PortTrainer (no silent defaults)."""

    observation_mode: str = "classical"  # "classical" | "passive"
    poly_degree: int = 1                 # degree 1 (c0 + c1 L_ref, c1 > 0) or 2 (+ c2 L_ref^2)
    # Initial belief. "stationary": the model's own stationary law, mean 0 (the unique fixed point of
    # the lossy, undriven drift) and Lyapunov covariance P_inf. "declared": the application must supply
    # both initial_mean and initial_P0; nothing is filled in (a known coherent default would be a
    # stand-in prior that the data never supported).
    initial_cov_mode: str = "stationary" # "stationary" | "declared"
    initial_P0: Optional[np.ndarray] = None
    initial_mean: Optional[np.ndarray] = None
    # Validation scoring: "continue" runs the validation stream from the filter state at the end of the
    # training stream (validation follows training in time); "restart" scores it from the initial belief
    # (independent episodes).
    validation_start: str = "continue"   # "continue" | "restart"
    zetas: Optional[Sequence[float]] = None  # required if observation_mode == "passive"
    learn_calibration: bool = False
    noise_mode: str = "distributed"      # "distributed" (q Re G) | "declared_sources"
    B_in: Optional[np.ndarray] = None    # required if noise_mode == "declared_sources"
    obs_var_floor: float = 1e-6
    min_coverage: float = 0.5
    coverage_penalty: float = 500.0
    max_residual_target: float = 0.15
    bounds: AdmissibleBounds = field(default_factory=AdmissibleBounds)
    tangent_width: float = 0.16
    azimuth_width: float = 0.18
    inward_floor: float = 0.12
    inward_ratio: float = 0.7

    def __post_init__(self) -> None:
        if self.observation_mode not in ("classical", "passive"):
            raise ValueError("observation_mode must be 'classical' or 'passive'")
        if self.poly_degree not in (1, 2):
            raise ValueError("poly_degree must be 1 or 2")
        if self.initial_cov_mode not in ("stationary", "declared"):
            raise ValueError("initial_cov_mode must be 'stationary' or 'declared'")
        if self.initial_cov_mode == "stationary" and self.initial_mean is not None:
            raise ValueError(
                "initial_cov_mode='stationary' fixes the initial mean at the stationary mean 0; "
                "use initial_cov_mode='declared' to supply initial_mean"
            )
        if self.initial_cov_mode == "declared" and (self.initial_mean is None or self.initial_P0 is None):
            raise ValueError("initial_cov_mode='declared' requires both initial_mean and initial_P0")
        if self.initial_cov_mode == "declared":
            p0 = np.asarray(self.initial_P0, dtype=float)
            if p0.ndim != 2 or p0.shape[0] != p0.shape[1] or p0.shape[0] % 2 != 0 or not np.all(np.isfinite(p0)):
                raise ValueError("initial_P0 must be a finite square 2n x 2n real matrix")
            if float(np.linalg.norm(p0 - p0.T)) > 1e-10 * max(1.0, float(np.linalg.norm(p0))):
                raise ValueError("initial_P0 must be symmetric")
            if float(np.linalg.eigvalsh(0.5 * (p0 + p0.T)).min()) < -1e-10 * max(1.0, float(np.trace(p0))):
                raise ValueError("initial_P0 must be positive semidefinite")
            m0 = np.asarray(self.initial_mean, dtype=complex)
            if m0.shape != (p0.shape[0] // 2,) or not np.all(np.isfinite(m0)):
                raise ValueError("initial_mean must be a finite vector of length n_cells matching initial_P0")
        if self.validation_start not in ("continue", "restart"):
            raise ValueError("validation_start must be 'continue' or 'restart'")
        if not 0.0 <= self.min_coverage < 1.0:
            raise ValueError("min_coverage must lie in [0, 1)")
        if self.max_residual_target >= 1.0 - self.min_coverage:
            raise ValueError(
                "max_residual_target must be < 1 - min_coverage so the coverage penalty engages "
                "before the hard min_coverage gate"
            )
        if self.noise_mode not in ("distributed", "declared_sources"):
            raise ValueError("noise_mode must be 'distributed' or 'declared_sources'")
        if self.noise_mode == "declared_sources" and self.B_in is None:
            raise ValueError("B_in must be supplied when noise_mode='declared_sources'")


class PortTrainer:
    """Continuous native-port placement & constrained-dynamics trainer on a fixed bulk basis U_m."""

    def __init__(
        self,
        basis: FixedNativeFieldBasis,
        n_ports: int,
        config: Optional[PortTrainerConfig] = None,
        descriptor_features: Optional[np.ndarray] = None,
    ) -> None:
        self.basis = basis
        self.n_ports = int(n_ports)
        if self.n_ports <= 0:
            raise ValueError("n_ports must be positive")
        self.config = config or PortTrainerConfig()
        if self.config.observation_mode == "passive":
            if self.config.zetas is None or len(self.config.zetas) != self.n_ports:
                raise ValueError("passive mode requires zetas of length n_ports")
            for z in self.config.zetas:
                if not 0.0 <= float(z) < 1.0:
                    raise ValueError("each passive zeta must lie in [0, 1)")

        if self.config.initial_cov_mode == "declared" and np.asarray(self.config.initial_mean).shape != (
            basis.dim,
        ):
            raise ValueError(f"initial_mean/initial_P0 must match the state dimension dim={basis.dim}")

        self.descriptors: Optional[np.ndarray] = None
        if descriptor_features is not None:
            x = np.asarray(descriptor_features, dtype=float)
            if x.shape[0] != self.n_ports or x.ndim != 2 or not np.all(np.isfinite(x)):
                raise ValueError(f"descriptor_features must have shape ({self.n_ports}, d_feat)")
            self.descriptors = x

        self.n_noise_params = (
            1
            if self.config.noise_mode == "distributed"
            else int(np.asarray(self.config.B_in).reshape(np.asarray(self.config.B_in).shape[0], -1).shape[1])
        )
        if self.config.noise_mode == "declared_sources":
            b_in = np.asarray(self.config.B_in, dtype=complex)
            if b_in.ndim == 1:
                b_in = b_in[:, None]
            if b_in.shape[0] == self.basis.n_cells and self.basis.dim != self.basis.n_cells:
                b_in = self.basis.system.J @ b_in       # cell-coordinate sources, lifted exactly
            if b_in.shape[0] != self.basis.dim:
                raise ValueError(f"B_in must have {self.basis.n_cells} (cell) or {self.basis.dim} (state) rows")
            self._B_in_proj = self.basis.Pi.astype(complex) @ b_in
        else:
            self._B_in_proj = None

    def init_theta(
        self,
        initial_cells: Sequence[SmoothCell],
        c0: float = 0.0,
        c1: float = 0.2,
        c2: float = 0.0,
        omega: float = 0.0,
        gamma: float = 0.25,
        noise_rates: float | Sequence[float] = 0.05,
        obs_vars: float | Sequence[float] = 0.1,
        scales: Optional[Sequence[float]] = None,
        offsets: Optional[Sequence[float]] = None,
    ) -> np.ndarray:
        """Pack initial parameters into a single flat vector."""
        if self.descriptors is None:
            if len(initial_cells) != self.n_ports:
                raise ValueError(f"need {self.n_ports} initial_cells")
            loc_vec = np.concatenate(
                [np.array(self.config.bounds.from_cell(c)) for c in initial_cells]
            )
        else:
            # Fit initial affine feature-to-location map X_aug @ [W_loc; b_loc] ~= targets
            d_feat = self.descriptors.shape[1]
            if len(initial_cells) != self.n_ports:
                raise ValueError(f"need {self.n_ports} initial_cells")
            targets = np.array([self.config.bounds.from_cell(c) for c in initial_cells], dtype=float)
            x_aug = np.column_stack([self.descriptors, np.ones(self.n_ports, dtype=float)])
            coef, *_ = np.linalg.lstsq(x_aug, targets, rcond=None)
            W_loc = coef[:d_feat, :]
            b_loc = coef[d_feat, :]
            loc_vec = np.concatenate([W_loc.ravel(), b_loc])

        if c1 <= 0.0:
            raise ValueError("c1 must be strictly positive (Proposition 2.3 sign convention)")
        if not float(gamma) > 0.0:
            raise ValueError("gamma must be strictly positive")
        dyn = [float(c0), math.log(float(c1))]
        if self.config.poly_degree == 2:
            dyn.append(float(c2))
        dyn.append(float(omega))
        dyn.append(_inv_softplus(max(float(gamma), 1e-4)))

        if np.ndim(noise_rates) == 0:
            q_arr = np.full(self.n_noise_params, float(noise_rates), dtype=float)
        else:
            q_arr = np.asarray(noise_rates, dtype=float)
        if not np.all(np.isfinite(q_arr)) or np.any(q_arr < 0.0):
            raise ValueError("noise_rates must be finite and nonnegative")
        if q_arr.shape != (self.n_noise_params,):
            raise ValueError(f"noise_rates must have length {self.n_noise_params}")
        q_u = np.array([_inv_softplus(max(float(q), 1e-5)) for q in q_arr], dtype=float)

        if np.ndim(obs_vars) == 0:
            ov_arr = np.full(self.n_ports, float(obs_vars), dtype=float)
        else:
            ov_arr = np.asarray(obs_vars, dtype=float)
        if not np.all(np.isfinite(ov_arr)) or np.any(ov_arr <= self.config.obs_var_floor):
            raise ValueError(f"obs_vars must exceed obs_var_floor={self.config.obs_var_floor}")
        ov_u = np.array(
            [_inv_softplus(max(float(v) - self.config.obs_var_floor, 1e-4)) for v in ov_arr],
            dtype=float,
        )

        parts = [loc_vec, np.array(dyn, dtype=float), q_u, ov_u]
        if self.config.learn_calibration:
            sc = np.ones(self.n_ports, dtype=float) if scales is None else np.asarray(scales, dtype=float)
            of = np.zeros(self.n_ports, dtype=float) if offsets is None else np.asarray(offsets, dtype=float)
            parts.extend([sc, of])
        return np.concatenate(parts)

    def _loc_param_count(self) -> int:
        if self.descriptors is None:
            return 3 * self.n_ports
        return (self.descriptors.shape[1] + 1) * 3

    def unpack(self, theta_vec: np.ndarray) -> Dict[str, object]:
        """Decode flat parameter vector into location params, constrained H, gamma, D_r, and obs params."""
        v = np.asarray(theta_vec, dtype=float)
        idx = 0
        n_loc = self._loc_param_count()
        loc_raw = v[idx : idx + n_loc]
        idx += n_loc

        if self.descriptors is None:
            coords = loc_raw.reshape(self.n_ports, 3)
            dcoords_dloc = None
        else:
            d_feat = self.descriptors.shape[1]
            W_loc = loc_raw[: d_feat * 3].reshape(d_feat, 3)
            b_loc = loc_raw[d_feat * 3 :]
            coords = self.descriptors @ W_loc + b_loc[None, :]
            dcoords_dloc = (W_loc, b_loc)

        c0 = float(v[idx])
        u_c1 = float(v[idx + 1])
        c1 = math.exp(min(max(u_c1, -20.0), 20.0))
        idx += 2
        if self.config.poly_degree == 2:
            c2 = float(v[idx])
            idx += 1
        else:
            c2 = 0.0
        omega = float(v[idx])
        u_gamma = float(v[idx + 1])
        idx += 2
        gamma = _softplus(u_gamma) + 1e-6

        u_q = v[idx : idx + self.n_noise_params]
        idx += self.n_noise_params
        q_rates = np.array([_softplus(float(uq)) for uq in u_q], dtype=float)

        u_ov = v[idx : idx + self.n_ports]
        idx += self.n_ports
        obs_vars = np.array([self.config.obs_var_floor + _softplus(float(uo)) for uo in u_ov], dtype=float)

        if self.config.learn_calibration:
            scales = v[idx : idx + self.n_ports].copy()
            offsets = v[idx + self.n_ports : idx + 2 * self.n_ports].copy()
            idx += 2 * self.n_ports
        else:
            scales = np.ones(self.n_ports, dtype=float)
            offsets = np.zeros(self.n_ports, dtype=float)
        if idx != v.size:
            raise ValueError(f"parameter vector length mismatch: expected {idx}, got {v.size}")

        # Build constrained Hermitian H = c0 Pi + c1 L_ref + c2 L_ref^2 + i omega J_theta
        L_ref = self.basis.L_ref
        H = c0 * self.basis.Pi.astype(complex) + c1 * L_ref.astype(complex)
        if self.config.poly_degree == 2:
            H = H + c2 * (L_ref @ L_ref).astype(complex)
        if omega != 0.0:
            H = H + 1j * omega * self.basis.J_theta.astype(complex)
        H = self.basis.Pi @ (0.5 * (H + H.conj().T)) @ self.basis.Pi

        # Complex diffusion D_c and real diffusion D_r
        if self.config.noise_mode == "distributed":
            D_c = q_rates[0] * self.basis.G_state.astype(complex)
            pn = ProcessNoise.distributed(float(q_rates[0]))
        else:
            D_c = (self._B_in_proj * q_rates[None, :]) @ self._B_in_proj.conj().T
            D_c = 0.5 * (D_c + D_c.conj().T)
            pn = ProcessNoise.from_sources(self._B_in_proj, q_rates)
        D_r = real_rep(self.basis.Pi @ D_c @ self.basis.Pi)
        D_r = 0.5 * (D_r + D_r.T)

        return {
            "coords": coords,
            "dcoords_dloc": dcoords_dloc,
            "c0": c0,
            "c1": c1,
            "u_c1": u_c1,
            "c2": c2,
            "omega": omega,
            "gamma": gamma,
            "u_gamma": u_gamma,
            "q_rates": q_rates,
            "u_q": u_q,
            "obs_vars": obs_vars,
            "u_ov": u_ov,
            "scales": scales,
            "offsets": offsets,
            "H": H,
            "D_r": D_r,
            "process_noise": pn,
        }

    def _van_loan_forward(
        self, F_r: np.ndarray, D_r: np.ndarray, dt: float
    ) -> Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
        """Compute (X_r, Q_d, M_VL, E12, E22) for drift F_r and diffusion D_r over dt."""
        dim_r = F_r.shape[0]
        if dt == 0.0:
            I_r = np.eye(dim_r, dtype=float)
            Z = np.zeros((dim_r, dim_r), dtype=float)
            M_VL = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
            return I_r, Z, M_VL, Z, I_r
        M_VL = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
        M_VL[:dim_r, :dim_r] = -F_r * dt
        M_VL[:dim_r, dim_r:] = D_r * dt
        M_VL[dim_r:, dim_r:] = F_r.T * dt
        em = expm(M_VL)
        e12 = em[:dim_r, dim_r:]
        e22 = em[dim_r:, dim_r:]
        X_r = e22.T
        Q_d = 0.5 * (e22.T @ e12 + e12.T @ e22)
        return X_r, Q_d, M_VL, e12, e22

    def initial_belief(self, theta_vec: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
        """Declared initial belief (mu_0, P_0) in quadratures for parameters theta_vec."""
        p = self.unpack(theta_vec)
        n = self.basis.dim
        Pi_c = self.basis.Pi.astype(complex)
        Pi_r = np.kron(np.eye(2), self.basis.Pi)
        if self.config.initial_cov_mode == "stationary":
            P = self.basis.system.stationary_covariance(
                p["H"], gamma=p["gamma"], process_noise=p["process_noise"]
            )
            return np.zeros(2 * n, dtype=float), P
        mu = to_quadratures(self.basis.Pi @ np.asarray(self.config.initial_mean, dtype=complex))
        P = Pi_r @ np.asarray(self.config.initial_P0, dtype=float) @ Pi_r
        return mu, 0.5 * (P + P.T)

    def nll_and_grad(
        self,
        theta_vec: np.ndarray,
        stream: PortStream,
        compute_grad: bool = True,
        initial_state: Optional[Tuple[np.ndarray, np.ndarray]] = None,
        enforce_coverage: bool = True,
    ) -> Tuple[float, Optional[np.ndarray], Dict[str, object]]:
        """Evaluate causal NLL (+ coverage penalty) and exact end-to-end gradient.

        ``initial_state=(mu, P)`` starts the filter from a supplied quadrature belief (e.g. the end of
        a preceding stream) instead of the declared initial belief; it is scoring-only, so it cannot
        be combined with ``compute_grad=True``. With ``enforce_coverage=True`` (the default) any port
        whose coverage ||p_m||^2 falls below ``min_coverage`` is rejected: a footprint the field barely
        represents is never normalized into a scored port. Only the optimizer's inner objective turns
        this off, and ``fit`` never returns or selects such an iterate.
        """
        if initial_state is not None and compute_grad:
            raise ValueError("initial_state is for scoring only; it cannot be combined with compute_grad=True")
        if stream.observations.shape[1] != self.n_ports:
            raise ValueError(
                f"stream has {stream.observations.shape[1]} sensor columns but the trainer has n_ports={self.n_ports}"
            )
        if stream.drives is not None and np.asarray(stream.drives).shape[1] not in (self.basis.n_cells, self.basis.dim):
            raise ValueError(f"drives must have {self.basis.n_cells} (cell) or {self.basis.dim} (state) columns")
        p = self.unpack(theta_vec)
        coords = p["coords"]
        H = p["H"]
        gamma = p["gamma"]
        D_r = p["D_r"]
        obs_vars = p["obs_vars"]
        scales = p["scales"]
        offsets = p["offsets"]

        n = self.basis.dim
        dim_r = 2 * n
        Pi_c = self.basis.Pi.astype(complex)
        Pi_r = np.kron(np.eye(2), self.basis.Pi)

        # 1. Project candidate native ports on fixed U_m
        port_data = [
            project_candidate_with_grad(
                self.basis,
                float(coords[e, 0]),
                float(coords[e, 1]),
                float(coords[e, 2]),
                self.config.bounds,
                tangent_width=self.config.tangent_width,
                azimuth_width=self.config.azimuth_width,
                inward_floor=self.config.inward_floor,
                inward_ratio=self.config.inward_ratio,
            )
            for e in range(self.n_ports)
        ]
        b_ports = [pd["b_m"] for pd in port_data]
        coverages = np.array([pd["coverage"] for pd in port_data], dtype=float)
        residuals = np.array([pd["coverage_residual"] for pd in port_data], dtype=float)
        if enforce_coverage and np.any(coverages < self.config.min_coverage):
            bad = [int(e) for e in np.flatnonzero(coverages < self.config.min_coverage)]
            raise ValueError(
                f"ports {bad} have coverage {coverages[bad].round(4).tolist()} below "
                f"min_coverage={self.config.min_coverage}; refusing to score poorly represented ports"
            )

        # 2. Drift F_r and initial state (mu_0, P_0)
        gen = gamma * Pi_c + 1j * H
        F_r = real_rep(-(Pi_c @ gen @ Pi_c))

        ev_pi, vec_pi = np.linalg.eigh(Pi_r)
        U_r = vec_pi[:, ev_pi > 0.5]
        if initial_state is not None:
            mu = np.asarray(initial_state[0], dtype=float).copy()
            P = np.asarray(initial_state[1], dtype=float).copy()
            if mu.shape != (dim_r,) or P.shape != (dim_r, dim_r):
                raise ValueError(f"initial_state must be (mu of shape ({dim_r},), P of shape ({dim_r}, {dim_r}))")
        else:
            mu, P = self.initial_belief(theta_vec)
        P0 = P.copy()

        # Cache Van Loan propagation matrices per unique dt
        vl_cache: Dict[float, Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray, np.ndarray]] = {}
        T_steps = stream.observations.shape[0]
        total_nll = 0.0
        n_scored = 0
        history = []

        for t in range(T_steps):
            dt = float(stream.dts[t])
            if dt not in vl_cache:
                vl_cache[dt] = self._van_loan_forward(F_r, D_r, dt)
            X_r, Q_d, _, _, _ = vl_cache[dt]
            mu_prev, P_prev = mu, P
            mu = X_r @ mu_prev
            P = 0.5 * (X_r @ P_prev @ X_r.T + Q_d + (X_r @ P_prev @ X_r.T + Q_d).T)
            if stream.drives is not None:
                drive_q = to_quadratures(self.basis.Pi @ self.basis.system._as_state_vector(stream.drives[t]))
                mu = mu + drive_q
            step_obs_records = []

            for e in range(self.n_ports):
                y_obs = float(stream.observations[t, e])
                if not math.isfinite(y_obs):
                    continue
                phase = 0.0 if stream.phases is None else float(stream.phases[t, e])
                b_e = b_ports[e]
                c_ph, s_ph = math.cos(phase), math.sin(phase)
                # Real b_e -> g = (c_ph + i s_ph) b_e
                if self.config.observation_mode == "classical":
                    coeff = float(scales[e]) / math.sqrt(2.0)
                    h_base = np.concatenate([c_ph * b_e, s_ph * b_e])
                    h = coeff * h_base
                    s_noise = float(obs_vars[e])
                    y_pred = float(offsets[e]) + float(h @ mu)
                    T_r = None
                else:
                    zeta = float(self.config.zetas[e])
                    sc_e = float(scales[e])
                    coeff = sc_e * math.sqrt(1.0 - zeta)
                    h_base = np.concatenate([c_ph * b_e, s_ph * b_e])
                    h = coeff * h_base
                    s_noise = 0.5 * sc_e * sc_e + float(obs_vars[e])
                    y_pred = float(offsets[e]) + float(h @ mu)
                    T_c = np.eye(n, dtype=complex) + (math.sqrt(zeta) - 1.0) * np.outer(b_e, b_e)
                    T_r = real_rep(T_c)

                s_val = float(h @ P @ h) + s_noise
                nu = y_obs - y_pred
                total_nll += 0.5 * (math.log(2.0 * math.pi * s_val) + (nu * nu) / s_val)
                n_scored += 1

                Ph = P @ h
                K = Ph / s_val
                mu_cond = mu + K * nu
                I_K = np.eye(dim_r) - np.outer(K, h)
                P_cond = I_K @ P @ I_K.T + s_noise * np.outer(K, K)

                if T_r is None:
                    mu_next, P_next = mu_cond, P_cond
                else:
                    mu_next = T_r @ mu_cond
                    P_next = T_r @ P_cond @ T_r.T

                if compute_grad:
                    step_obs_records.append(
                        (e, c_ph, s_ph, coeff, h_base, h, s_noise, s_val, nu, K, mu, P, mu_cond, P_cond, T_r)
                    )
                mu, P = mu_next, P_next

            if compute_grad:
                history.append((dt, mu_prev, P_prev, X_r, step_obs_records))

        # Coverage penalty for poorly represented ports
        cov_pen = 0.0
        for e in range(self.n_ports):
            excess = residuals[e] - self.config.max_residual_target
            if excess > 0.0:
                cov_pen += self.config.coverage_penalty * excess * excess
        loss = total_nll + cov_pen

        info: Dict[str, object] = {
            "nll": total_nll,
            "coverage_penalty": cov_pen,
            "n_scored": n_scored,
            "coverages": coverages,
            "coverage_residuals": residuals,
            "cells": [pd["cell"] for pd in port_data],
            "ports": b_ports,
            "final_state": (mu.copy(), P.copy()),
        }
        if not compute_grad:
            return loss, None, info

        # 3. Exact reverse-mode adjoint pass
        mu_bar = np.zeros(dim_r, dtype=float)
        P_bar = np.zeros((dim_r, dim_r), dtype=float)
        X_r_bars: Dict[float, np.ndarray] = {dt: np.zeros((dim_r, dim_r), dtype=float) for dt in vl_cache}
        Q_d_bars: Dict[float, np.ndarray] = {dt: np.zeros((dim_r, dim_r), dtype=float) for dt in vl_cache}
        b_bars = [np.zeros(n, dtype=float) for _ in range(self.n_ports)]
        obs_var_bars = np.zeros(self.n_ports, dtype=float)
        scale_bars = np.zeros(self.n_ports, dtype=float)
        offset_bars = np.zeros(self.n_ports, dtype=float)

        for t in range(T_steps - 1, -1, -1):
            dt, mu_prev, P_prev, X_r, step_obs_records = history[t]
            for rec in reversed(step_obs_records):
                e, c_ph, s_ph, coeff, h_base, h, s_noise, s_val, nu, K, mu_in, P_in, mu_cond, P_cond, T_r = rec
                P_bar_sym = 0.5 * (P_bar + P_bar.T)
                if T_r is not None:
                    # mu_next = T_r mu_cond, P_next = T_r P_cond T_r^T
                    T_r_bar = np.outer(mu_bar, mu_cond) + 2.0 * (P_bar_sym @ T_r @ P_cond)
                    mu_cond_bar = T_r.T @ mu_bar
                    P_cond_bar = T_r.T @ P_bar_sym @ T_r
                    # T_r = kron(I_2, T_c_real), T_c_real = I + (sqrt(zeta)-1) b b^T
                    zeta = float(self.config.zetas[e])
                    fac = math.sqrt(zeta) - 1.0
                    Tc_bar = T_r_bar[:n, :n] + T_r_bar[n:, n:]
                    b_e = b_ports[e]
                    b_bars[e] += fac * (Tc_bar + Tc_bar.T) @ b_e
                else:
                    mu_cond_bar = mu_bar
                    P_cond_bar = P_bar_sym

                # Exact Kalman update adjoint (mu_cond = mu + K nu, P_cond = (I - K h^T) P (I - K h^T)^T + s_noise K K^T)
                I_K = np.eye(dim_r) - np.outer(K, h)
                Ph = P_in @ h
                P_cond_bar_sym = 0.5 * (P_cond_bar + P_cond_bar.T)

                # Direct contributions to (mu_in, P_in, h, s_val, K)
                # From L_t = 0.5*(log(2 pi s) + nu^2 / s)
                s_bar_nll = 0.5 * (1.0 / s_val - (nu * nu) / (s_val * s_val))
                nu_bar_nll = nu / s_val

                nu_bar = nu_bar_nll + float(np.dot(K, mu_cond_bar))
                y_pred_bar = -nu_bar
                offset_bars[e] += y_pred_bar

                K_bar = nu * mu_cond_bar + 2.0 * s_noise * (P_cond_bar_sym @ K) - 2.0 * (P_cond_bar_sym @ I_K @ P_in @ h)
                # Note: in P_cond = P - (P h h^T P)/s? No, general Joseph derivative w.r.t. K & h & P_in:
                # dP_cond = (I-Kh) dP (I-Kh)^T + s_noise (dK K^T + K dK^T) - (dK h^T P (I-Kh)^T + sym) - (K dh^T P (I-Kh)^T + sym)
                h_bar = float(y_pred_bar) * mu_in - 2.0 * (P_in @ I_K.T @ P_cond_bar_sym @ K)
                P_in_bar = I_K.T @ P_cond_bar_sym @ I_K
                mu_in_bar = mu_cond_bar + float(y_pred_bar) * h

                # From K = (P_in h) / s_val, s_val = h^T P_in h + s_noise
                s_bar = s_bar_nll - float(np.dot(K_bar, Ph)) / (s_val * s_val)
                Ph_bar = K_bar / s_val
                h_bar += P_in @ Ph_bar + 2.0 * s_bar * Ph
                P_in_bar += np.outer(Ph_bar, h) + s_bar * np.outer(h, h)
                P_in_bar = 0.5 * (P_in_bar + P_in_bar.T)
                obs_var_bars[e] += s_bar + float(K @ P_cond_bar_sym @ K)

                # h = coeff * [c_ph b_e, s_ph b_e]
                h_base_bar = coeff * h_bar
                b_bars[e] += c_ph * h_base_bar[:n] + s_ph * h_base_bar[n:]
                if self.config.learn_calibration:
                    if self.config.observation_mode == "classical":
                        scale_bars[e] += (1.0 / math.sqrt(2.0)) * float(np.dot(h_base, h_bar))
                    else:
                        sc_e = float(scales[e])
                        scale_bars[e] += (
                            math.sqrt(1.0 - float(self.config.zetas[e])) * float(np.dot(h_base, h_bar))
                            + (s_bar + float(K @ P_cond_bar_sym @ K)) * sc_e
                        )

                mu_bar, P_bar = mu_in_bar, P_in_bar

            # Reverse propagation step: mu = X_r mu_prev (+ drive), P = X_r P_prev X_r^T + Q_d
            P_bar_sym = 0.5 * (P_bar + P_bar.T)
            X_r_bars[dt] += np.outer(mu_bar, mu_prev) + 2.0 * (P_bar_sym @ X_r @ P_prev)
            Q_d_bars[dt] += P_bar_sym
            mu_bar = X_r.T @ mu_bar
            P_bar = X_r.T @ P_bar_sym @ X_r

        # 4. Backprop through stationary P_0 (if used) and Van Loan blocks -> (F_r_bar, D_r_bar)
        F_r_bar = np.zeros((dim_r, dim_r), dtype=float)
        D_r_bar = np.zeros((dim_r, dim_r), dtype=float)

        if self.config.initial_cov_mode == "stationary":
            P_bar_sym = 0.5 * (P_bar + P_bar.T)
            F_act = U_r.T @ F_r @ U_r
            P_act_bar = U_r.T @ P_bar_sym @ U_r
            # Solve F_act^T Lambda + Lambda F_act = -P_act_bar
            Lambda_act = solve_continuous_lyapunov(F_act.T, -0.5 * (P_act_bar + P_act_bar.T))
            Lambda_act = 0.5 * (Lambda_act + Lambda_act.T)
            Lambda = U_r @ Lambda_act @ U_r.T
            F_r_bar += 2.0 * (Lambda @ P0)
            D_r_bar += Lambda

        for dt, (X_r, Q_d, M_VL, e12, e22) in vl_cache.items():
            if dt == 0.0:
                continue
            Xb = X_r_bars[dt]
            Qb = 0.5 * (Q_d_bars[dt] + Q_d_bars[dt].T)
            EM_bar = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
            EM_bar[:dim_r, dim_r:] = e22 @ Qb
            EM_bar[dim_r:, dim_r:] = Xb.T + e12 @ Qb
            _, M_bar = expm_frechet(M_VL.T, EM_bar)
            F_r_bar += dt * (-M_bar[:dim_r, :dim_r] + M_bar[dim_r:, dim_r:].T)
            D_r_bar += dt * M_bar[:dim_r, dim_r:]

        # 5. Chain rule to parameter vector
        # F_r = real_rep(-(gamma Pi + i H)), where H = c0 Pi + c1 L_ref + c2 L_ref^2 + i omega J_theta
        # Note real_rep(-gamma Pi - i(c0 Pi + c1 L + c2 L^2) + omega J_theta):
        #   Re = -gamma Pi + omega J_theta, Im = -(c0 Pi + c1 L + c2 L^2)
        c0_bar = float(np.sum(F_r_bar * real_rep(-1j * Pi_c)))
        c1_bar = float(np.sum(F_r_bar * real_rep(-1j * self.basis.L_ref.astype(complex))))
        u_c1_bar = c1_bar * p["c1"]
        if self.config.poly_degree == 2:
            c2_bar = float(np.sum(F_r_bar * real_rep(-1j * (self.basis.L_ref @ self.basis.L_ref).astype(complex))))
        omega_bar = float(np.sum(F_r_bar * real_rep(self.basis.J_theta.astype(complex))))
        gamma_bar = float(np.sum(F_r_bar * real_rep(-Pi_c)))
        u_gamma_bar = gamma_bar * float(_sigmoid(p["u_gamma"]))

        dyn_bars = [c0_bar, u_c1_bar]
        if self.config.poly_degree == 2:
            dyn_bars.append(c2_bar)
        dyn_bars.extend([omega_bar, u_gamma_bar])

        q_u_bars = np.zeros(self.n_noise_params, dtype=float)
        if self.config.noise_mode == "distributed":
            q_bar = float(np.sum(D_r_bar * real_rep(self.basis.G_state.astype(complex))))
            q_u_bars[0] = q_bar * float(_sigmoid(float(p["u_q"][0])))
        else:
            for j in range(self.n_noise_params):
                bj = self._B_in_proj[:, j]
                dj = np.outer(bj, bj.conj())
                q_bar_j = float(np.sum(D_r_bar * real_rep(dj)))
                q_u_bars[j] = q_bar_j * float(_sigmoid(float(p["u_q"][j])))

        ov_u_bars = np.array(
            [obs_var_bars[e] * float(_sigmoid(float(p["u_ov"][e]))) for e in range(self.n_ports)],
            dtype=float,
        )

        # Port location gradients (including coverage penalty)
        coords_bar = np.zeros((self.n_ports, 3), dtype=float)
        for e in range(self.n_ports):
            pd = port_data[e]
            coords_bar[e] = b_bars[e] @ pd["db_m_du"]
            excess = residuals[e] - self.config.max_residual_target
            if excess > 0.0:
                coords_bar[e] += 2.0 * self.config.coverage_penalty * excess * pd["deps_sq_du"]

        if self.descriptors is None:
            loc_bars = coords_bar.ravel()
        else:
            W_bar = self.descriptors.T @ coords_bar
            b_loc_bar = np.sum(coords_bar, axis=0)
            loc_bars = np.concatenate([W_bar.ravel(), b_loc_bar])

        grad_parts = [loc_bars, np.array(dyn_bars, dtype=float), q_u_bars, ov_u_bars]
        if self.config.learn_calibration:
            grad_parts.extend([scale_bars, offset_bars])
        grad = np.concatenate(grad_parts)
        return loss, grad, info

    def validation_nll(
        self,
        theta_vec: np.ndarray,
        train_stream: PortStream,
        val_stream: PortStream,
    ) -> float:
        """Validation NLL under the declared ``validation_start`` policy (coverage gate enforced).

        "continue": the filter runs causally through ``train_stream`` and the validation readings are
        scored from the resulting belief, so validation is a genuine continuation in time and never
        enters a gradient. "restart": the validation stream is scored from the initial belief.
        """
        if self.config.validation_start == "continue":
            _, _, info = self.nll_and_grad(theta_vec, train_stream, compute_grad=False)
            _, _, vinfo = self.nll_and_grad(
                theta_vec, val_stream, compute_grad=False, initial_state=info["final_state"]
            )
        else:
            _, _, vinfo = self.nll_and_grad(theta_vec, val_stream, compute_grad=False)
        return float(vinfo["nll"])

    def fit(
        self,
        stream: PortStream,
        theta0: np.ndarray,
        val_stream: Optional[PortStream] = None,
        maxiter: int = 80,
    ) -> Dict[str, object]:
        """Train port locations and constrained dynamics by L-BFGS-B on causal training NLL.

        Only the training stream enters the gradient. Every accepted iterate (and theta0) is a
        candidate; candidates with any port below ``min_coverage`` are discarded, and the returned
        parameters are the feasible candidate with the lowest validation NLL (lowest training loss
        when no validation stream is given). Raises if no candidate is feasible.
        """
        if not np.any(np.isfinite(stream.observations)):
            raise ValueError("training stream has no finite observations; nothing to fit")
        theta0 = np.asarray(theta0, dtype=float).copy()
        history: List[float] = []
        candidates: List[Tuple[int, np.ndarray]] = [(0, theta0.copy())]

        def obj(vec: np.ndarray) -> Tuple[float, np.ndarray]:
            val, grad, _ = self.nll_and_grad(vec, stream, compute_grad=True, enforce_coverage=False)
            history.append(float(val))
            return float(val), np.asarray(grad, dtype=float)

        def callback(xk: np.ndarray) -> None:
            candidates.append((len(candidates), np.asarray(xk, dtype=float).copy()))

        res = minimize(
            obj,
            theta0,
            method="L-BFGS-B",
            jac=True,
            callback=callback,
            options={"maxiter": int(maxiter), "ftol": 1e-10, "gtol": 1e-6},
        )
        final_x = np.asarray(res.x, dtype=float)
        if not np.array_equal(final_x, candidates[-1][1]):
            candidates.append((len(candidates), final_x.copy()))

        scored: List[Tuple[float, int, np.ndarray]] = []
        n_infeasible = 0
        for it, vec in candidates:
            _, _, info = self.nll_and_grad(vec, stream, compute_grad=False, enforce_coverage=False)
            if np.any(info["coverages"] < self.config.min_coverage):
                n_infeasible += 1
                continue
            if val_stream is not None:
                score = self.validation_nll(vec, stream, val_stream)
            else:
                score = float(self.nll_and_grad(vec, stream, compute_grad=False)[0])
            scored.append((score, it, vec))
        if not scored:
            raise ValueError(
                f"no iterate kept every port above min_coverage={self.config.min_coverage}; "
                "re-initialize the ports or relax the declared coverage gate"
            )
        best_score, best_it, best_theta = min(scored, key=lambda r: (r[0], r[1]))

        train_loss, _, train_info = self.nll_and_grad(best_theta, stream, compute_grad=False)
        val_nll = self.validation_nll(best_theta, stream, val_stream) if val_stream is not None else float(train_info["nll"])
        unpacked = self.unpack(best_theta)
        return {
            "theta": best_theta,
            "selected_iterate": int(best_it),
            "selection": "validation_nll" if val_stream is not None else "train_loss",
            "validation_start": self.config.validation_start if val_stream is not None else None,
            "n_candidates": len(candidates),
            "n_infeasible_candidates": n_infeasible,
            "final_iterate_theta": final_x,
            "train_loss": float(train_loss),
            "train_nll": float(train_info["nll"]),
            "val_nll": float(val_nll),
            "cells": train_info["cells"],
            "ports": train_info["ports"],
            "coverages": train_info["coverages"],
            "coverage_residuals": train_info["coverage_residuals"],
            "coverage_ok": True,
            "H": unpacked["H"],
            "c0": unpacked["c0"],
            "c1": unpacked["c1"],
            "c2": unpacked["c2"],
            "omega": unpacked["omega"],
            "gamma": unpacked["gamma"],
            "q_rates": unpacked["q_rates"],
            "obs_vars": unpacked["obs_vars"],
            "scales": unpacked["scales"],
            "offsets": unpacked["offsets"],
            "process_noise": unpacked["process_noise"],
            "nit": int(res.nit),
            "success": bool(res.success),
            "loss_history": history,
        }

    def verify_against_obelisk_system(
        self,
        theta_vec: np.ndarray,
        stream: PortStream,
    ) -> Dict[str, object]:
        """Replay causal NLL step-by-step through an actual ObeliskSystem instance and audit telemetry."""
        p = self.unpack(theta_vec)
        src = self.basis.system
        sys_replay = ObeliskSystem(
            axiom=src.axiom,
            cells=src.cells,
            orders=src.orders,
            coalesced_policy=src.coalesced_policy,
            # The replay carries the bulk basis's own provenance. Its ports are learned by this trainer,
            # but its cells are whatever the caller built; a declared ring must not be audited as learned.
            placement_source=src.placement_source,
            tol=src.tol,
            activation_tol=src.activation_tol,
            cell_weights=src.cell_weights,
            roughness_scale=src.roughness_scale,
            reference=src.reference,
        )
        H = p["H"]
        gamma = p["gamma"]
        pn = p["process_noise"]

        # The engine computes its own initial belief, independently of the trainer's fast path.
        if self.config.initial_cov_mode == "stationary":
            m0 = np.zeros(sys_replay.dim, dtype=complex)
            P0 = sys_replay.stationary_covariance(H, gamma=gamma, process_noise=pn)
        else:
            m0 = sys_replay.Pi @ np.asarray(self.config.initial_mean, dtype=complex)
            P0 = np.asarray(self.config.initial_P0, dtype=float)
        sys_replay.set_gaussian_state(m0, P0)

        # Project ports directly via project_candidate_cell
        coords = p["coords"]
        ports = []
        for e in range(self.n_ports):
            a, b, th, _ = self.config.bounds.to_cell_params(
                float(coords[e, 0]), float(coords[e, 1]), float(coords[e, 2])
            )
            cell = SmoothCell(
                a=a,
                b=b,
                theta=th,
                tangent_width=self.config.tangent_width,
                azimuth_width=self.config.azimuth_width,
                inward_floor=self.config.inward_floor,
                inward_ratio=self.config.inward_ratio,
            )
            ports.append(
                project_candidate_cell(self.basis, cell, min_coverage=self.config.min_coverage)["b_m"].astype(complex)
            )

        nll_replay = 0.0
        for t in range(stream.observations.shape[0]):
            sys_replay.evolve(float(stream.dts[t]), H=H, gamma=gamma, process_noise=pn)
            if stream.drives is not None:
                sys_replay.coherent_write(np.asarray(stream.drives[t], dtype=complex))
            for e in range(self.n_ports):
                y_obs = float(stream.observations[t, e])
                if not math.isfinite(y_obs):
                    continue
                phase = 0.0 if stream.phases is None else float(stream.phases[t, e])
                if self.config.observation_mode == "classical":
                    obs = sys_replay.classical_port_observe(
                        ports[e],
                        y_obs=y_obs,
                        obs_var=float(p["obs_vars"][e]),
                        phase=phase,
                        scale=float(p["scales"][e]),
                        offset=float(p["offsets"][e]),
                    )
                else:
                    sc_e = float(p["scales"][e])
                    y_adj = (y_obs - float(p["offsets"][e])) / sc_e
                    obs = sys_replay.passive_port_observe(
                        ports[e],
                        y_obs=y_adj,
                        zeta=float(self.config.zetas[e]),
                        obs_var=float(p["obs_vars"][e]) / (sc_e * sc_e),
                        phase=phase,
                    )
                    nll_replay += -float(obs["log_likelihood"]) + math.log(abs(sc_e))
                    continue
                nll_replay += -float(obs["log_likelihood"])

        # The audit reports what the replay actually invoked. No query is made here just to satisfy it:
        # this trainer's likelihood never uses the interior field, the exterior cell read, or a cell
        # activation, and the audit says so in ``missing``.
        audit = sys_replay.construction_audit(require_learned_placement=True)
        _, _, info_fast = self.nll_and_grad(theta_vec, stream, compute_grad=False)
        return {
            "nll_replay": nll_replay,
            "nll_fast": float(info_fast["nll"]),
            "nll_diff": abs(nll_replay - float(info_fast["nll"])),
            "audit": audit,
            "bulk_placement_source": src.placement_source,
            "port_placement_source": "trainer_projected_ports",  # not a claim that they were fitted
        }
