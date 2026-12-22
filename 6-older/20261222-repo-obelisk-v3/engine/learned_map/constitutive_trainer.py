"""Constitutive + multi-scale + finite-mixture native-port trainer.

Trains the coupled field-and-memory model end-to-end by causal predictive NLL:
  - Multi-scale bulk cell layouts (fixed or learned with full operator gradients);
  - K-component Gaussian coherent-state mixture {(w_k, mu_k, P_k)} coupled to one common
    observation-driven constitutive state z via the complete mixture moment R = sum_k w_k(m_k m_k^H + C_k);
  - Mixture predictive likelihood via component log-likelihoods and log-sum-exp (never collapsed to
    an aggregate Gaussian);
  - Strict clock separation: elapsed-time propagation once per bin, zero-time simultaneous
    assimilation with z fixed;
  - Learned continuous native observation ports (and optional learned drive ports) on supp(G);
  - Constrained Hamiltonian H = c0 Pi + c1 L_ref + c2 L_ref^2 + i omega J_theta (c1 > 0);
  - Constitutive dynamics K(z) = k0 Pi - sum_p g(z_p) T_p with Heun z-steps inside the forward pass
    and field positivity kappa = k0 - |alpha| sum_p (1 + |gamma_p|) > 0 enforced everywhere;
  - Exact reverse-mode adjoint + expm_frechet + Lyapunov adjoint gradients through trajectory and
    non-bulk parameters, plus operator-level central FD on FixedNativeFieldBasis when learn_bulk=True,
    and exact replay verification against ConstitutiveMemorySystem (K=1) or ConstitutiveCoherentMixture (K>1).
"""
from __future__ import annotations

import inspect
import math
import warnings
from dataclasses import dataclass, field
from typing import Callable, Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import expm, expm_frechet, solve_continuous_lyapunov
from scipy.optimize import minimize
from scipy.special import logsumexp

from engine.coherent_bridge.constitutive_memory import (
    ConstitutiveMemorySystem,
    g_coupling,
    g_prime,
    resolve_port_basis,
    well_prime,
)
from engine.coherent_bridge.constitutive_mixture import ConstitutiveCoherentMixture
from engine.coherent_bridge.obelisk_system import (
    ObeliskSystem,
    ProcessNoise,
    complex_covariance,
    real_rep,
    to_quadratures,
)
from engine.coherent_bridge.smooth_profiles import SmoothCell
from engine.learned_map.port_trainer import (
    AdmissibleBounds,
    FixedNativeFieldBasis,
    PortStream,
    _inv_softplus,
    _sigmoid,
    _softplus,
    project_candidate_with_grad,
)


def multiscale_bulk_cells(
    n_cells: int = 12,
    heights_a: Sequence[float] = (0.48, 0.72, 0.90),
    departures: Sequence[float] = (0.20, 0.34, 0.52),
) -> List[SmoothCell]:
    """Build a multi-scale, multi-depth SmoothCell layout (including wide-span near-apex cells)."""
    if n_cells < 3:
        raise ValueError("multiscale_bulk_cells requires n_cells >= 3")
    if len(heights_a) != len(departures):
        raise ValueError("heights_a and departures must have the same length")
    cells: List[SmoothCell] = []
    n_tiers = len(heights_a)
    for j in range(n_cells):
        tier = j % n_tiers
        a = float(heights_a[tier])
        d = float(departures[tier])
        b = max(0.05, a - d)
        theta = (2.0 * math.pi * j / n_cells) + 0.17 * tier
        cells.append(SmoothCell(a=a, b=b, theta=theta))
    return cells


@dataclass(frozen=True)
class ConstitutiveEpisode:
    """One independent sequence of observations and its known pre-step controls."""

    stream: PortStream
    controls: Optional[np.ndarray] = None


@dataclass(frozen=True)
class ConstitutiveTrainerConfig:
    """Declared modeling & training choices for ConstitutivePortTrainer."""

    pairs: Tuple[Tuple[int, int], ...]
    # "native" | "effect" (Parseval R-037) | None. None resolves exactly as ConstitutiveMemorySystem does: "effect"
    # for an apex-reference system (a new configuration claiming R-037 silence), "native" for the legacy cell span.
    # Fit, geometry, replay and equilibrium checks all use the one resolved value (ConstitutivePortTrainer.port_basis).
    port_basis: Optional[str] = None
    poly_degree: int = 1
    noise_mode: str = "distributed"       # "distributed" | "declared_sources" | "drive_ports"
    B_in: Optional[np.ndarray] = None
    R_bg: Optional[np.ndarray] = None     # fixed declared Hermitian PSD background (None = zero)
    n_components: int = 1
    learn_bulk: bool = False
    max_bulk_cond: float = 1e6
    learn_calibration: bool = True
    learn_z0: bool = True
    kappa_min: float = 0.05
    obs_var_floor: float = 1e-4
    min_coverage: float = 0.5
    coverage_penalty: float = 500.0
    max_residual_target: float = 0.15
    validation_start: str = "continue"    # "continue" | "restart"
    dt_substeps: int = 1
    bounds: AdmissibleBounds = field(default_factory=AdmissibleBounds)
    tangent_width: float = 0.16
    azimuth_width: float = 0.18
    inward_floor: float = 0.12
    inward_ratio: float = 0.7

    def __post_init__(self) -> None:
        if len(self.pairs) == 0:
            raise ValueError("declare at least one constitutive pair")
        for e, f in self.pairs:
            if int(e) == int(f):
                raise ValueError("a constitutive pair needs two distinct cell indices")
        if self.port_basis not in (None, "native", "effect"):
            raise ValueError("port_basis must be 'native', 'effect' or None (resolved from the system)")
        if self.poly_degree not in (1, 2):
            raise ValueError("poly_degree must be 1 or 2")
        if self.noise_mode not in ("distributed", "declared_sources", "drive_ports"):
            raise ValueError("noise_mode must be 'distributed', 'declared_sources', or 'drive_ports'")
        if self.noise_mode == "drive_ports" and self.B_in is not None:
            raise ValueError("drive-port noise uses the learned drive locations rather than B_in")
        if self.noise_mode == "declared_sources" and self.B_in is None:
            raise ValueError("B_in must be supplied when noise_mode='declared_sources'")
        if self.n_components < 1:
            raise ValueError("n_components must be >= 1")
        if self.validation_start not in ("continue", "restart"):
            raise ValueError("validation_start must be 'continue' or 'restart'")
        if self.kappa_min <= 0.0 or self.dt_substeps < 1 or self.max_bulk_cond <= 1.0:
            raise ValueError("kappa_min > 0, dt_substeps >= 1, and max_bulk_cond > 1 required")
        if self.R_bg is not None:
            rbg = np.asarray(self.R_bg, dtype=complex)
            if rbg.ndim != 2 or rbg.shape[0] != rbg.shape[1] or not np.all(np.isfinite(rbg)):
                raise ValueError("R_bg must be a finite square complex matrix")
            scale = max(1.0, float(np.linalg.norm(rbg)))
            if float(np.linalg.norm(rbg - rbg.conj().T)) > 1e-10 * scale:
                raise ValueError("R_bg must be Hermitian")
            min_ev = float(np.min(np.linalg.eigvalsh(0.5 * (rbg + rbg.conj().T))))
            if min_ev < -1e-10 * scale:
                raise ValueError("R_bg must be positive semidefinite")


class ConstitutivePortTrainer:
    """End-to-end causal-NLL trainer over ConstitutiveMemorySystem / ConstitutiveCoherentMixture."""

    def __init__(
        self,
        basis: FixedNativeFieldBasis,
        n_ports: int,
        config: ConstitutiveTrainerConfig,
        descriptor_features: Optional[np.ndarray] = None,
        n_drive_ports: int = 0,
        initial_component_means: Optional[Sequence[np.ndarray]] = None,
        initial_weights: Optional[Sequence[float]] = None,
    ) -> None:
        self.basis = basis
        self.n_ports = int(n_ports)
        self.n_drive_ports = int(n_drive_ports)
        self.config = config
        self.port_basis, self.port_basis_declared = resolve_port_basis(config.port_basis, basis.system.reference)
        if not self.port_basis_declared:
            warnings.warn(
                f"ConstitutiveTrainerConfig.port_basis is undeclared; resolved to {self.port_basis!r} "
                f"({'apex reference present' if basis.system.reference is not None else 'no reference'}). "
                "Declare port_basis explicitly to pin the fitted model.",
                UserWarning, stacklevel=2,
            )
        self.n_components = int(config.n_components)
        self.placement_source = "learned" if config.learn_bulk else "declared"
        if self.n_ports <= 0:
            raise ValueError("n_ports must be positive")
        if self.n_drive_ports < 0:
            raise ValueError("n_drive_ports must be nonnegative")

        n = self.basis.dim  # state dimension (n_cells in the legacy configuration)
        nc = self.basis.n_cells
        if self.config.R_bg is not None and np.asarray(self.config.R_bg).shape not in ((n, n), (nc, nc)):
            raise ValueError(f"R_bg must have shape ({n}, {n}) or ({nc}, {nc}) (cell coordinates, lifted by J)")

        self.descriptors: Optional[np.ndarray] = None
        if descriptor_features is not None:
            x = np.asarray(descriptor_features, dtype=float)
            if x.shape != (self.n_ports, x.shape[1]) or not np.all(np.isfinite(x)):
                raise ValueError(f"descriptor_features must have shape ({self.n_ports}, d_feat)")
            self.descriptors = x

        if initial_weights is None:
            self.w0 = np.full(self.n_components, 1.0 / self.n_components, dtype=float)
        else:
            w = np.asarray(initial_weights, dtype=float)
            if w.shape != (self.n_components,) or np.any(w <= 0.0) or not np.all(np.isfinite(w)):
                raise ValueError(f"initial_weights must be {self.n_components} positive finite numbers")
            self.w0 = w / float(np.sum(w))
        self.log_w0 = np.log(self.w0)

        if initial_component_means is not None:
            if len(initial_component_means) != self.n_components:
                raise ValueError(f"need {self.n_components} initial_component_means")
            means_r = []
            for m in initial_component_means:
                arr = np.asarray(m)
                if np.iscomplexobj(arr) and arr.shape == (n,):
                    means_r.append(to_quadratures(arr))
                elif arr.shape == (2 * n,):
                    means_r.append(arr.astype(float).copy())
                else:
                    raise ValueError(f"component mean must have shape ({n},) complex or ({2*n},) real")
            self.initial_means_r = means_r
        elif self.n_components == 1:
            self.initial_means_r = [np.zeros(2 * n, dtype=float)]
        else:
            # Distinct declared perturbations along low-roughness active mode so K>1 is non-degenerate
            ev, vec = np.linalg.eigh(0.5 * (self.basis.L_ref + self.basis.L_ref.T))
            mode = vec[:, int(np.argmin(np.abs(ev)))]
            offsets_k = np.linspace(-0.25, 0.25, self.n_components)
            self.initial_means_r = [
                np.concatenate([float(off) * mode, np.zeros(n, dtype=float)]) for off in offsets_k
            ]

        if self.config.noise_mode == "distributed":
            self.n_noise_params = 1
        elif self.config.noise_mode == "drive_ports":
            if self.n_drive_ports == 0:
                raise ValueError("drive-port noise requires at least one learned drive port")
            self.n_noise_params = self.n_drive_ports
        else:
            b_in = np.asarray(self.config.B_in, dtype=complex)
            if b_in.ndim == 1:
                b_in = b_in[:, None]
            if b_in.shape[0] not in (n, nc):
                raise ValueError(f"B_in must have {n} (state) or {nc} (cell) rows")
            self.n_noise_params = int(b_in.shape[1])

        self._cached_geom = self._compute_geometry(self.basis)

    def _compute_geometry(self, basis: FixedNativeFieldBasis) -> Dict[str, object]:
        n = basis.n_cells
        if self.port_basis == "native":
            pair_ports: List[Tuple[np.ndarray, np.ndarray]] = [
                (np.real(basis.system.native_port(e)).astype(float),
                 np.real(basis.system.native_port(f)).astype(float))
                for e, f in self.config.pairs
            ]
        else:
            pair_ports = []
            for e, f in self.config.pairs:
                be = np.real(basis.Pi[:, int(e)]).astype(float)
                bf = np.real(basis.Pi[:, int(f)]).astype(float)
                if float(np.linalg.norm(be)) <= 1e-12 or float(np.linalg.norm(bf)) <= 1e-12:
                    raise ValueError(f"silent cell in pair {(e, f)} for port_basis='effect'")
                pair_ports.append((be, bf))
        pair_gammas = np.array([float(np.dot(be, bf)) for be, bf in pair_ports], dtype=float)
        pair_templates = [np.outer(be, bf) + np.outer(bf, be) for be, bf in pair_ports]
        if self.port_basis == "native":
            gamma_sum_bound = float(np.sum(1.0 + np.abs(pair_gammas)))
        else:
            port_norms = np.array([[np.linalg.norm(be), np.linalg.norm(bf)] for be, bf in pair_ports], dtype=float)
            gamma_sum_bound = float(np.sum(port_norms[:, 0] * port_norms[:, 1] + np.abs(pair_gammas)))

        if self.config.R_bg is not None:
            rbg = np.asarray(self.config.R_bg, dtype=complex)
            if rbg.shape[0] == basis.n_cells and basis.dim != basis.n_cells:
                rbg = basis.system.J @ rbg @ basis.system.J.T
            r_bg = basis.Pi @ np.real(0.5 * (rbg + rbg.conj().T)) @ basis.Pi
            r_bg_coact = np.array([float(be @ r_bg @ bf) for be, bf in pair_ports], dtype=float)
        else:
            r_bg = None
            r_bg_coact = np.zeros(len(self.config.pairs), dtype=float)

        B_in_proj = None
        if self.config.noise_mode == "declared_sources":
            b_in = np.asarray(self.config.B_in, dtype=complex)
            if b_in.ndim == 1:
                b_in = b_in[:, None]
            if b_in.shape[0] == basis.n_cells and basis.dim != basis.n_cells:
                b_in = basis.system.J @ b_in
            B_in_proj = basis.Pi.astype(complex) @ b_in

        Pi_r = np.kron(np.eye(2), basis.Pi)
        ev_pi, vec_pi = np.linalg.eigh(Pi_r)
        U_r = vec_pi[:, ev_pi > 0.5]
        ev_G = np.linalg.eigvalsh(0.5 * (basis.G + basis.G.T))
        cond_G = float(ev_G[-1] / max(ev_G[0], 1e-15)) if ev_G.size else 1.0
        return {
            "basis": basis,
            "pair_ports": pair_ports,
            "pair_gammas": pair_gammas,
            "pair_templates": pair_templates,
            "gamma_sum_bound": gamma_sum_bound,
            "r_bg": r_bg,
            "r_bg_coact": r_bg_coact,
            "B_in_proj": B_in_proj,
            "U_r": U_r,
            "rank": int(basis.system.rank),
            "cond_G": cond_G,
        }

    def _build_geometry_from_bulk_u(self, bulk_u: np.ndarray) -> Dict[str, object]:
        src = self.basis.system
        n = src.n_cells
        coords = bulk_u.reshape(n, 3)
        cells = []
        for r in coords:
            a, b, th, _ = self.config.bounds.to_cell_params(float(r[0]), float(r[1]), float(r[2]))
            cells.append(SmoothCell(a=a, b=b, theta=th))
        sys_b = ObeliskSystem(
            axiom=src.axiom,
            cells=cells,
            orders=src.orders,
            coalesced_policy=src.coalesced_policy,
            placement_source="learned",
            tol=src.tol,
            activation_tol=src.activation_tol,
            cell_weights=src.cell_weights,
            roughness_scale=src.roughness_scale,
            reference=src.reference,  # the declared A is fixed; the interior is recomputed for the new cells
        )
        basis_b = FixedNativeFieldBasis.from_system(sys_b)
        geom = self._compute_geometry(basis_b)
        geom["bulk_cells"] = cells
        return geom

    def init_theta(
        self,
        initial_cells: Sequence[SmoothCell],
        *,
        initial_drive_cells: Optional[Sequence[SmoothCell]] = None,
        c0: float = 0.0,
        c1: float = 0.2,
        c2: float = 0.0,
        omega: float = 0.0,
        kappa_slack: float = 0.5,
        alpha: float = 0.4,
        z0: float | Sequence[float] = -0.8,
        noise_rates: float | Sequence[float] = 0.05,
        obs_vars: float | Sequence[float] = 0.1,
        scales: Optional[Sequence[float]] = None,
        offsets: Optional[Sequence[float]] = None,
        drive_gains: Optional[Sequence[float]] = None,
    ) -> np.ndarray:
        """Pack initial parameters into a flat vector with guaranteed K(z) >= kappa_min Pi."""
        if len(initial_cells) != self.n_ports:
            raise ValueError(f"need {self.n_ports} initial_cells")

        parts: List[np.ndarray] = []
        if self.config.learn_bulk:
            bulk_targets = np.array([self.config.bounds.from_cell(c) for c in self.basis.system.cells], dtype=float)
            parts.append(bulk_targets.ravel())

        targets = np.array([self.config.bounds.from_cell(c) for c in initial_cells], dtype=float)
        if self.descriptors is None:
            obs_loc = targets.ravel()
        else:
            d_feat = self.descriptors.shape[1]
            x_aug = np.column_stack([self.descriptors, np.ones(self.n_ports, dtype=float)])
            coef, *_ = np.linalg.lstsq(x_aug, targets, rcond=None)
            obs_loc = np.concatenate([coef[:d_feat, :].ravel(), coef[d_feat, :]])
        parts.append(obs_loc)

        if self.n_drive_ports > 0:
            if initial_drive_cells is None or len(initial_drive_cells) != self.n_drive_ports:
                raise ValueError(f"need {self.n_drive_ports} initial_drive_cells")
            drv_targets = np.array([self.config.bounds.from_cell(c) for c in initial_drive_cells], dtype=float)
            parts.append(drv_targets.ravel())
            dg = np.ones(self.n_drive_ports, dtype=float) if drive_gains is None else np.asarray(drive_gains, dtype=float)
            if dg.shape != (self.n_drive_ports,):
                raise ValueError(f"drive_gains must have length {self.n_drive_ports}")
            parts.append(dg)

        if c1 <= 0.0 or kappa_slack <= 0.0:
            raise ValueError("c1 and kappa_slack must be strictly positive")
        dyn = [float(c0), math.log(float(c1))]
        if self.config.poly_degree == 2:
            dyn.append(float(c2))
        dyn.extend([float(omega), _inv_softplus(float(kappa_slack)), float(alpha)])
        parts.append(np.array(dyn, dtype=float))

        n_pairs = len(self.config.pairs)
        if self.config.learn_z0:
            z0_arr = np.full(n_pairs, float(z0), dtype=float) if np.ndim(z0) == 0 else np.asarray(z0, dtype=float)
            if z0_arr.shape != (n_pairs,):
                raise ValueError(f"z0 must have length {n_pairs}")
            parts.append(z0_arr)

        q_arr = np.full(self.n_noise_params, float(noise_rates), dtype=float) if np.ndim(noise_rates) == 0 else np.asarray(noise_rates, dtype=float)
        if q_arr.shape != (self.n_noise_params,) or np.any(q_arr < 0.0):
            raise ValueError("noise_rates must be nonnegative")
        parts.append(np.array([_inv_softplus(max(float(q), 1e-5)) for q in q_arr], dtype=float))

        ov_arr = np.full(self.n_ports, float(obs_vars), dtype=float) if np.ndim(obs_vars) == 0 else np.asarray(obs_vars, dtype=float)
        if ov_arr.shape != (self.n_ports,) or np.any(ov_arr < self.config.obs_var_floor):
            raise ValueError("obs_vars must be >= obs_var_floor")
        parts.append(
            np.array([_inv_softplus(max(float(v) - self.config.obs_var_floor, 1e-4)) for v in ov_arr], dtype=float)
        )

        if self.config.learn_calibration:
            sc = np.ones(self.n_ports, dtype=float) if scales is None else np.asarray(scales, dtype=float)
            of = np.zeros(self.n_ports, dtype=float) if offsets is None else np.asarray(offsets, dtype=float)
            parts.extend([sc.copy(), of.copy()])

        return np.concatenate(parts)

    def _project_drive_ports(self, basis: FixedNativeFieldBasis, coords: np.ndarray):
        return [
            project_candidate_with_grad(
                basis, float(sigma), float(tau), float(theta),
                self.config.bounds, tangent_width=self.config.tangent_width,
                azimuth_width=self.config.azimuth_width, inward_floor=self.config.inward_floor,
                inward_ratio=self.config.inward_ratio,
            )
            for sigma, tau, theta in coords
        ]

    def unpack(self, theta_vec: np.ndarray, fixed_z0: Optional[np.ndarray] = None) -> Dict[str, object]:
        v = np.asarray(theta_vec, dtype=float)
        idx = 0
        n = self.basis.n_cells
        if self.config.learn_bulk:
            bulk_u = v[idx : idx + 3 * n].copy()
            idx += 3 * n
            geom = self._build_geometry_from_bulk_u(bulk_u)
        else:
            bulk_u = None
            geom = dict(self._cached_geom)
            geom["bulk_cells"] = list(self.basis.system.cells)

        basis: FixedNativeFieldBasis = geom["basis"]
        obs_cnt = 3 * self.n_ports if self.descriptors is None else (self.descriptors.shape[1] + 1) * 3
        obs_raw = v[idx : idx + obs_cnt]
        idx += obs_cnt
        if self.descriptors is None:
            obs_coords = obs_raw.reshape(self.n_ports, 3)
        else:
            d_feat = self.descriptors.shape[1]
            W_loc = obs_raw[: d_feat * 3].reshape(d_feat, 3)
            b_loc = obs_raw[d_feat * 3 :]
            obs_coords = self.descriptors @ W_loc + b_loc[None, :]

        if self.n_drive_ports > 0:
            drv_coords = v[idx : idx + 3 * self.n_drive_ports].reshape(self.n_drive_ports, 3)
            idx += 3 * self.n_drive_ports
            drive_gains = v[idx : idx + self.n_drive_ports].copy()
            idx += self.n_drive_ports
        else:
            drv_coords = np.zeros((0, 3), dtype=float)
            drive_gains = np.zeros(0, dtype=float)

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
        u_kappa = float(v[idx + 1])
        alpha = float(v[idx + 2])
        idx += 3
        kappa_slack = self.config.kappa_min + _softplus(u_kappa)
        k0 = abs(alpha) * float(geom["gamma_sum_bound"]) + kappa_slack

        n_pairs = len(self.config.pairs)
        if self.config.learn_z0:
            z0 = v[idx : idx + n_pairs].copy()
            idx += n_pairs
        else:
            z0 = np.full(n_pairs, -1.0, dtype=float) if fixed_z0 is None else np.asarray(fixed_z0, dtype=float).copy()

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

        L_ref = basis.L_ref
        H = c0 * basis.Pi.astype(complex) + c1 * L_ref.astype(complex)
        if self.config.poly_degree == 2:
            H = H + c2 * (L_ref @ L_ref).astype(complex)
        H = H + 1j * omega * basis.J_theta.astype(complex)
        H = 0.5 * (H + H.conj().T)

        drive_data = self._project_drive_ports(basis, drv_coords)
        B_in_proj = geom["B_in_proj"]
        if self.config.noise_mode == "drive_ports":
            B_in_proj = np.column_stack([port["b_m"] for port in drive_data])
        if self.config.noise_mode == "distributed":
            pn = ProcessNoise.distributed(float(q_rates[0]))
            D_c = float(q_rates[0]) * basis.G_state.astype(complex)
        else:
            pn = ProcessNoise.from_sources(B_in_proj, q_rates)
            D_c = (B_in_proj * q_rates[None, :]) @ B_in_proj.conj().T
        D_r = real_rep(D_c)
        D_r = 0.5 * (D_r + D_r.T)

        return {
            "bulk_u": bulk_u,
            "bulk_cells": geom["bulk_cells"],
            "geom": geom,
            "obs_coords": obs_coords,
            "drv_coords": drv_coords,
            "drive_data": drive_data,
            "B_in_proj": B_in_proj,
            "drive_gains": drive_gains,
            "c0": c0,
            "u_c1": u_c1,
            "c1": c1,
            "c2": c2,
            "omega": omega,
            "u_kappa": u_kappa,
            "kappa": kappa_slack,
            "k0": k0,
            "alpha": alpha,
            "memory_coupling": alpha,
            "z0": z0,
            "u_q": u_q,
            "noise_rates": q_rates,
            "u_ov": u_ov,
            "obs_vars": obs_vars,
            "scales": scales,
            "offsets": offsets,
            "H": H,
            "process_noise": pn,
            "D_r": D_r,
        }

    def _K_from_z(self, z: np.ndarray, k0: float, alpha: float, geom: Dict[str, object]) -> np.ndarray:
        basis: FixedNativeFieldBasis = geom["basis"]
        K = k0 * basis.Pi.copy()
        for gp, Tp in zip(g_coupling(z, alpha), geom["pair_templates"]):
            K = K - float(gp) * Tp
        return 0.5 * (K + K.T)

    def _van_loan(self, K: np.ndarray, H: np.ndarray, D_r: np.ndarray, dt: float, basis: FixedNativeFieldBasis):
        n = basis.dim
        dim_r = 2 * n
        if dt <= 0.0:
            I_r = np.kron(np.eye(2), basis.Pi)
            return I_r, np.zeros((dim_r, dim_r), dtype=float), np.zeros((2 * dim_r, 2 * dim_r)), np.zeros((dim_r, dim_r)), I_r
        Pi_c = basis.Pi.astype(complex)
        A_c = Pi_c @ (K.astype(complex) + 1j * H) @ Pi_c
        F_r = real_rep(-A_c)
        M_VL = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
        M_VL[:dim_r, :dim_r] = -F_r
        M_VL[:dim_r, dim_r:] = D_r
        M_VL[dim_r:, dim_r:] = F_r.T
        EM = expm(M_VL * dt)
        e22 = EM[dim_r:, dim_r:]
        e12 = EM[:dim_r, dim_r:]
        X_r = e22.T
        Q_d = 0.5 * (e22.T @ e12 + e12.T @ e22)
        return X_r, Q_d, M_VL, e12, e22

    def initial_belief(
        self,
        theta_vec: np.ndarray,
        fixed_z0: Optional[np.ndarray] = None,
        unpacked: Optional[Dict[str, object]] = None,
    ) -> Tuple[np.ndarray, List[np.ndarray], List[np.ndarray], np.ndarray]:
        """Declared initial mixture {(w0_k, mu0_k, P0_k)} and z0.

        Note: P0 is the stationary field covariance conditional on fixed z0,
        NOT a stationary distribution of the coupled field-memory system.
        """
        p = self.unpack(theta_vec, fixed_z0=fixed_z0) if unpacked is None else unpacked
        geom = p["geom"]
        basis: FixedNativeFieldBasis = geom["basis"]
        z0 = p["z0"]
        K0 = self._K_from_z(z0, p["k0"], p["alpha"], geom)
        P0 = basis.system.stationary_covariance(p["H"], process_noise=p["process_noise"], K_loss=K0)
        Pi_r = np.kron(np.eye(2), basis.Pi)
        mu0_list = [Pi_r @ m.copy() for m in self.initial_means_r]
        P0_list = [P0.copy() for _ in range(self.n_components)]
        return self.log_w0.copy(), mu0_list, P0_list, z0.copy()

    def _mixture_coactivity(
        self,
        w: np.ndarray,
        mu_list: List[np.ndarray],
        P_list: List[np.ndarray],
        geom: Dict[str, object],
    ) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
        n = geom["basis"].dim
        n_pairs = len(self.config.pairs)
        mean_part = np.zeros(n_pairs, dtype=float)
        cov_part = np.zeros(n_pairs, dtype=float)
        for k in range(self.n_components):
            wk = float(w[k])
            mk = mu_list[k]
            Pk = P_list[k]
            mk_re, mk_im = mk[:n], mk[n:]
            Pk_sum = Pk[:n, :n] + Pk[n:, n:]
            for idx_p, Tp in enumerate(geom["pair_templates"]):
                mean_part[idx_p] += 0.25 * wk * float(mk_re @ Tp @ mk_re + mk_im @ Tp @ mk_im)
                cov_part[idx_p] += 0.25 * wk * float(np.sum(Tp * Pk_sum))
        return mean_part + cov_part - geom["r_bg_coact"], mean_part, cov_part

    def _forward_trajectory(
        self,
        theta_vec: np.ndarray,
        stream: PortStream,
        controls: Optional[np.ndarray] = None,
        initial_state: Optional[Tuple[np.ndarray, List[np.ndarray], List[np.ndarray], np.ndarray]] = None,
        enforce_coverage: bool = True,
        freeze_z: bool = False,
        fixed_z0: Optional[np.ndarray] = None,
        record_history: bool = False,
    ) -> Tuple[float, Dict[str, object]]:
        p = self.unpack(theta_vec, fixed_z0=fixed_z0)
        geom = p["geom"]
        basis: FixedNativeFieldBasis = geom["basis"]
        n = basis.dim
        if geom["rank"] < basis.n_cells or geom["cond_G"] > self.config.max_bulk_cond:
            raise ValueError(f"bulk geometry ill-conditioned: rank={geom['rank']}/{basis.n_cells}, "
                             f"cond={geom['cond_G']:.2e}")

        obs_coords = p["obs_coords"]
        drv_coords = p["drv_coords"]
        H = p["H"]
        D_r = p["D_r"]
        k0, alpha = p["k0"], p["alpha"]
        obs_vars, scales, offsets = p["obs_vars"], p["scales"], p["offsets"]

        obs_port_data = [
            project_candidate_with_grad(
                basis, float(obs_coords[e, 0]), float(obs_coords[e, 1]), float(obs_coords[e, 2]),
                self.config.bounds, tangent_width=self.config.tangent_width,
                azimuth_width=self.config.azimuth_width, inward_floor=self.config.inward_floor,
                inward_ratio=self.config.inward_ratio,
            )
            for e in range(self.n_ports)
        ]
        b_obs = [pd["b_m"] for pd in obs_port_data]
        coverages = np.array([pd["coverage"] for pd in obs_port_data], dtype=float)
        residuals = np.array([pd["coverage_residual"] for pd in obs_port_data], dtype=float)

        drv_port_data = p["drive_data"]
        b_drv = [pd["b_m"] for pd in drv_port_data]
        if self.n_drive_ports > 0:
            coverages = np.concatenate([coverages, np.array([pd["coverage"] for pd in drv_port_data], dtype=float)])
            residuals = np.concatenate([residuals, np.array([pd["coverage_residual"] for pd in drv_port_data], dtype=float)])

        if enforce_coverage and np.any(coverages < self.config.min_coverage):
            bad = [int(i) for i in np.flatnonzero(coverages < self.config.min_coverage)]
            raise ValueError(f"ports {bad} below min_coverage={self.config.min_coverage}")

        if initial_state is None:
            log_w, mu_list, P_list, z = self.initial_belief(theta_vec, fixed_z0=fixed_z0, unpacked=p)
        else:
            log_w = np.asarray(initial_state[0], dtype=float).copy()
            mu_list = [m.copy() for m in initial_state[1]]
            P_list = [P.copy() for P in initial_state[2]]
            z = np.asarray(initial_state[3], dtype=float).copy()
        P0 = P_list[0].copy()

        dim_r = 2 * n
        T_steps = stream.observations.shape[0]
        if stream.observations.shape[1] != self.n_ports:
            raise ValueError(f"observations width {stream.observations.shape[1]} != n_ports {self.n_ports}")
        if controls is not None:
            ctrl = np.asarray(controls, dtype=float)
            if ctrl.shape != (T_steps, self.n_drive_ports) or not np.all(np.isfinite(ctrl)):
                raise ValueError(f"controls must be finite with shape ({T_steps}, {self.n_drive_ports})")
        else:
            ctrl = None

        total_nll = 0.0
        n_scored = 0
        n_pairs = len(self.config.pairs)
        step_nll = np.zeros(T_steps, dtype=float)
        pred_mean = np.zeros((T_steps, self.n_ports), dtype=float)
        pred_var = np.zeros((T_steps, self.n_ports), dtype=float)
        marg_nll = np.zeros((T_steps, self.n_ports), dtype=float)
        z_trace = np.zeros((T_steps, n_pairs), dtype=float)
        w_trace = np.zeros((T_steps, self.n_components), dtype=float)
        coact_mean_trace = np.zeros((T_steps, n_pairs), dtype=float)
        coact_cov_trace = np.zeros((T_steps, n_pairs), dtype=float)
        K_diff_trace = np.zeros(T_steps, dtype=float)
        comp_pred_spread = np.zeros(T_steps, dtype=float)
        K0_ref = self._K_from_z(p["z0"], k0, alpha, geom)

        sub_n = self.config.dt_substeps
        history = []

        for t in range(T_steps):
            # 1. External drive / native write before step propagation
            if ctrl is not None and self.n_drive_ports > 0:
                f_drv = np.zeros(n, dtype=float)
                for d in range(self.n_drive_ports):
                    f_drv = f_drv + float(ctrl[t, d]) * float(p["drive_gains"][d]) * b_drv[d]
                shift = math.sqrt(2.0) * np.concatenate([f_drv, np.zeros(n, dtype=float)])
                mu_list = [mk + shift for mk in mu_list]
            if stream.drives is not None:
                shift_s = to_quadratures(basis.Pi @ np.asarray(stream.drives[t], dtype=complex))
                mu_list = [mk + shift_s for mk in mu_list]

            # 2. Elapsed-time propagation once per bin (weights unchanged, common X_r, Q_d)
            sub_dt = float(stream.dts[t]) / sub_n
            sub_recs = []
            for _ in range(sub_n):
                w_cur = np.exp(log_w)
                mu_s0 = mu_list
                P_s0 = P_list
                z_s0 = z
                if freeze_z:
                    z_mid = z_s0
                    K_mid = self._K_from_z(z_mid, k0, alpha, geom)
                    X_r, Q_d, M_VL, e12, e22 = self._van_loan(K_mid, H, D_r, sub_dt, basis)
                    mu_list = [X_r @ mk for mk in mu_s0]
                    P_list = [0.5 * (X_r @ Pk @ X_r.T + Q_d + (X_r @ Pk @ X_r.T + Q_d).T) for Pk in P_s0]
                    if record_history:
                        sub_recs.append((sub_dt, w_cur, mu_s0, P_s0, z_s0, None, None, None, None, z_mid, X_r, M_VL, e12, e22, list(mu_list), list(P_list)))
                else:
                    c0_val, _, _ = self._mixture_coactivity(w_cur, mu_s0, P_s0, geom)
                    f0 = -well_prime(z_s0) + g_prime(z_s0, alpha) * c0_val
                    z_pred = z_s0 + sub_dt * f0
                    z_mid = 0.5 * (z_s0 + z_pred)
                    K_mid = self._K_from_z(z_mid, k0, alpha, geom)
                    X_r, Q_d, M_VL, e12, e22 = self._van_loan(K_mid, H, D_r, sub_dt, basis)
                    mu_list = [X_r @ mk for mk in mu_s0]
                    P_list = [0.5 * (X_r @ Pk @ X_r.T + Q_d + (X_r @ Pk @ X_r.T + Q_d).T) for Pk in P_s0]
                    c1_val, _, _ = self._mixture_coactivity(w_cur, mu_list, P_list, geom)
                    f1 = -well_prime(z_pred) + g_prime(z_pred, alpha) * c1_val
                    z = z_s0 + 0.5 * sub_dt * (f0 + f1)
                    if record_history:
                        sub_recs.append((sub_dt, w_cur, mu_s0, P_s0, z_s0, c0_val, f0, z_pred, c1_val, z_mid, X_r, M_VL, e12, e22, list(mu_list), list(P_list)))

            # Prior-to-bin-t mixture predictive marginals (causal, before reading bin t)
            w_prior = np.exp(log_w)
            max_spread = 0.0
            for e in range(self.n_ports):
                phase = 0.0 if stream.phases is None else float(stream.phases[t, e])
                c_ph, s_ph = math.cos(phase), math.sin(phase)
                h_e = (float(scales[e]) / math.sqrt(2.0)) * np.concatenate([c_ph * b_obs[e], s_ph * b_obs[e]])
                s_noise = float(obs_vars[e])
                means_k = np.array([float(offsets[e]) + float(h_e @ mk) for mk in mu_list], dtype=float)
                vars_k = np.array([float(h_e @ Pk @ h_e) + s_noise for Pk in P_list], dtype=float)
                m_mix = float(np.dot(w_prior, means_k))
                v_mix = float(np.dot(w_prior, vars_k + (means_k - m_mix) ** 2))
                pred_mean[t, e] = m_mix
                pred_var[t, e] = v_mix
                if self.n_components > 1:
                    sp = float(np.max(means_k) - np.min(means_k))
                    if sp > max_spread:
                        max_spread = sp
                y_obs = float(stream.observations[t, e])
                if math.isfinite(y_obs):
                    ll_k = -0.5 * (np.log(2.0 * math.pi * vars_k) + ((y_obs - means_k) ** 2) / vars_k)
                    marg_nll[t, e] = -float(logsumexp(log_w + ll_k))
            comp_pred_spread[t] = max_spread

            # 3. Zero-time simultaneous assimilation with z fixed: component log-likelihoods + logsumexp
            log_w_pre = log_w.copy()
            ell = np.zeros(self.n_components, dtype=float)
            comp_obs_recs: List[List[tuple]] = [[] for _ in range(self.n_components)]
            bin_scored = 0
            for e in range(self.n_ports):
                y_obs = float(stream.observations[t, e])
                if not math.isfinite(y_obs):
                    continue
                bin_scored += 1
                phase = 0.0 if stream.phases is None else float(stream.phases[t, e])
                c_ph, s_ph = math.cos(phase), math.sin(phase)
                h_base = np.concatenate([c_ph * b_obs[e], s_ph * b_obs[e]])
                coeff = float(scales[e]) / math.sqrt(2.0)
                h = coeff * h_base
                s_noise = float(obs_vars[e])
                for k in range(self.n_components):
                    mu_in, P_in = mu_list[k], P_list[k]
                    y_pred = float(offsets[e]) + float(h @ mu_in)
                    s_val = float(h @ P_in @ h) + s_noise
                    nu = y_obs - y_pred
                    ell[k] += -0.5 * (math.log(2.0 * math.pi * s_val) + (nu * nu) / s_val)
                    K_gain = (P_in @ h) / s_val
                    mu_list[k] = mu_in + K_gain * nu
                    I_K = np.eye(dim_r) - np.outer(K_gain, h)
                    P_new = I_K @ P_in @ I_K.T + s_noise * np.outer(K_gain, K_gain)
                    P_list[k] = 0.5 * (P_new + P_new.T)
                    if record_history:
                        comp_obs_recs[k].append((e, c_ph, s_ph, coeff, h_base, h, s_noise, s_val, nu, K_gain, mu_in, P_in))

            n_scored += bin_scored
            if bin_scored > 0:
                log_num = log_w_pre + ell
                log_Z = float(logsumexp(log_num))
                step_nll[t] = -log_Z
                total_nll += -log_Z
                log_w = log_num - log_Z
            w_post = np.exp(log_w)

            _, c_mean_post, c_cov_post = self._mixture_coactivity(w_post, mu_list, P_list, geom)
            z_trace[t] = z
            w_trace[t] = w_post
            coact_mean_trace[t] = c_mean_post
            coact_cov_trace[t] = c_cov_post
            K_cur = self._K_from_z(z, k0, alpha, geom)
            K_diff_trace[t] = float(np.linalg.norm(K_cur - K0_ref))

            if record_history:
                history.append((t, sub_recs, log_w_pre, w_post, bin_scored, comp_obs_recs))

        cov_pen = 0.0
        for res in residuals:
            ex = float(res) - self.config.max_residual_target
            if ex > 0.0:
                cov_pen += self.config.coverage_penalty * ex * ex

        return total_nll + cov_pen, {
            "nll": total_nll,
            "step_nll": step_nll,
            "pred_mean": pred_mean,
            "pred_var": pred_var,
            "marg_nll": marg_nll,
            "coverage_penalty": cov_pen,
            "n_scored": n_scored,
            "coverages": coverages,
            "coverage_residuals": residuals,
            "obs_cells": [pd["cell"] for pd in obs_port_data],
            "drive_cells": [pd["cell"] for pd in drv_port_data],
            "obs_ports": b_obs,
            "drive_ports": b_drv,
            "obs_port_data": obs_port_data,
            "drv_port_data": drv_port_data,
            "z_trace": z_trace,
            "w_trace": w_trace,
            "coact_mean_trace": coact_mean_trace,
            "coact_cov_trace": coact_cov_trace,
            "K_diff_trace": K_diff_trace,
            "comp_pred_spread": comp_pred_spread,
            "final_state": (log_w, mu_list, P_list, z),
            "P0": P0,
            "history": history,
            "unpacked": p,
        }

    def nll_and_grad(
        self,
        theta_vec: np.ndarray,
        stream: PortStream,
        controls: Optional[np.ndarray] = None,
        compute_grad: bool = True,
        initial_state: Optional[Tuple[np.ndarray, List[np.ndarray], List[np.ndarray], np.ndarray]] = None,
        enforce_coverage: bool = True,
        freeze_z: bool = False,
        fixed_z0: Optional[np.ndarray] = None,
    ) -> Tuple[float, Optional[np.ndarray], Dict[str, object]]:
        """Evaluate causal mixture constitutive NLL and exact reverse-mode adjoint gradient."""
        if initial_state is not None and compute_grad:
            raise ValueError("initial_state is for scoring only")
        loss, info = self._forward_trajectory(
            theta_vec, stream, controls=controls, initial_state=initial_state,
            enforce_coverage=enforce_coverage, freeze_z=freeze_z, fixed_z0=fixed_z0,
            record_history=compute_grad,
        )
        if not compute_grad:
            return loss, None, info

        p = info["unpacked"]
        geom = p["geom"]
        basis: FixedNativeFieldBasis = geom["basis"]
        n = basis.dim
        dim_r = 2 * n
        Pi_c = basis.Pi.astype(complex)
        n_pairs = len(self.config.pairs)
        T_diag = [np.block([[Tp, np.zeros((n, n))], [np.zeros((n, n)), Tp]]) for Tp in geom["pair_templates"]]

        K = self.n_components
        log_w_bar = np.zeros(K, dtype=float)
        mu_bars = [np.zeros(dim_r, dtype=float) for _ in range(K)]
        P_bars = [np.zeros((dim_r, dim_r), dtype=float) for _ in range(K)]
        z_bar = np.zeros(n_pairs, dtype=float)

        b_obs_bars = [np.zeros(n, dtype=float) for _ in range(self.n_ports)]
        b_drv_bars = [np.zeros(n, dtype=float) for _ in range(self.n_drive_ports)]
        drv_gain_bars = np.zeros(self.n_drive_ports, dtype=float)
        obs_var_bars = np.zeros(self.n_ports, dtype=float)
        scale_bars = np.zeros(self.n_ports, dtype=float)
        offset_bars = np.zeros(self.n_ports, dtype=float)
        F_r_bar = np.zeros((dim_r, dim_r), dtype=float)
        D_r_bar = np.zeros((dim_r, dim_r), dtype=float)
        T_p_bars = [np.zeros((n, n), dtype=float) for _ in range(n_pairs)]
        r_bg_coact_bars = np.zeros(n_pairs, dtype=float)
        k0_bar = 0.0
        alpha_bar = 0.0

        alpha = float(p["alpha"])
        k0 = float(p["k0"])
        ctrl = None if controls is None else np.asarray(controls, dtype=float)

        def coact_adjoints(c_bar: np.ndarray, w_cur: np.ndarray, mu_v: List[np.ndarray], P_v: List[np.ndarray]):
            w_b = np.zeros(K, dtype=float)
            dm_list = [np.zeros(dim_r, dtype=float) for _ in range(K)]
            dP_list = [np.zeros((dim_r, dim_r), dtype=float) for _ in range(K)]
            for idx_p, cb in enumerate(c_bar):
                if cb == 0.0:
                    continue
                r_bg_coact_bars[idx_p] -= float(cb)
                Td = T_diag[idx_p]
                Tp = geom["pair_templates"][idx_p]
                for k in range(K):
                    mk = mu_v[k]
                    Pk = P_v[k]
                    mk_re, mk_im = mk[:n], mk[n:]
                    Pk_sum = Pk[:n, :n] + Pk[n:, n:]
                    w_b[k] += 0.25 * cb * (
                        float(mk_re @ Tp @ mk_re + mk_im @ Tp @ mk_im)
                        + float(np.sum(Tp * Pk_sum))
                    )
                    wk = float(w_cur[k])
                    dm_list[k] += 0.5 * cb * wk * (Td @ mk)
                    dP_list[k] += 0.25 * cb * wk * Td
                    T_p_bars[idx_p] += 0.25 * cb * wk * (
                        np.outer(mk_re, mk_re) + np.outer(mk_im, mk_im) + Pk_sum
                    )
            return w_b, dm_list, dP_list

        for t, sub_recs, log_w_pre, w_post, bin_scored, comp_obs_recs in reversed(info["history"]):
            if bin_scored > 0:
                a_bar = log_w_bar - (1.0 + float(np.sum(log_w_bar))) * w_post
                log_w_bar = a_bar.copy()
                ell_bars = a_bar
            else:
                ell_bars = np.zeros(K, dtype=float)

            for k in range(K):
                ell_k_bar = float(ell_bars[k])
                mu_bar = mu_bars[k]
                P_bar = P_bars[k]
                for e, c_ph, s_ph, coeff, h_base, h, s_noise, s_val, nu, K_gain, mu_in, P_in in reversed(comp_obs_recs[k]):
                    P_bar_sym = 0.5 * (P_bar + P_bar.T)
                    I_K = np.eye(dim_r) - np.outer(K_gain, h)
                    Ph = P_in @ h
                    # nll contribution is +ell_k_bar * (-0.5 * (log s + nu^2/s))
                    s_bar_nll = -0.5 * ell_k_bar * (1.0 / s_val - (nu * nu) / (s_val * s_val))
                    nu_bar = -ell_k_bar * (nu / s_val) + float(np.dot(K_gain, mu_bar))
                    y_pred_bar = -nu_bar
                    offset_bars[e] += y_pred_bar

                    K_bar = nu * mu_bar + 2.0 * s_noise * (P_bar_sym @ K_gain) - 2.0 * (P_bar_sym @ I_K @ P_in @ h)
                    h_bar = float(y_pred_bar) * mu_in - 2.0 * (P_in @ I_K.T @ P_bar_sym @ K_gain)
                    P_in_bar = I_K.T @ P_bar_sym @ I_K
                    mu_in_bar = mu_bar + float(y_pred_bar) * h

                    s_bar = s_bar_nll - float(np.dot(K_bar, Ph)) / (s_val * s_val)
                    Ph_bar = K_bar / s_val
                    h_bar += P_in @ Ph_bar + 2.0 * s_bar * Ph
                    P_in_bar += np.outer(Ph_bar, h) + s_bar * np.outer(h, h)
                    P_in_bar = 0.5 * (P_in_bar + P_in_bar.T)
                    obs_var_bars[e] += s_bar + float(K_gain @ P_bar_sym @ K_gain)

                    h_base_bar = coeff * h_bar
                    b_obs_bars[e] += c_ph * h_base_bar[:n] + s_ph * h_base_bar[n:]
                    if self.config.learn_calibration:
                        scale_bars[e] += (1.0 / math.sqrt(2.0)) * float(np.dot(h_base, h_bar))
                    mu_bar, P_bar = mu_in_bar, P_in_bar
                mu_bars[k] = mu_bar
                P_bars[k] = P_bar

            for sub_dt, w_cur, mu_s0, P_s0, z_s0, c0_val, f0, z_pred, c1_val, z_mid, X_r, M_VL, e12, e22, mu_s1, P_s1 in reversed(sub_recs):
                if not freeze_z:
                    z_s0_bar = z_bar.copy()
                    f0_bar = 0.5 * sub_dt * z_bar
                    f1_bar = 0.5 * sub_dt * z_bar

                    sech2_1 = 1.0 / np.cosh(z_pred) ** 2
                    gp1 = alpha * sech2_1
                    gpp1 = -2.0 * alpha * np.tanh(z_pred) * sech2_1
                    z_pred_bar = f1_bar * (-(3.0 * z_pred ** 2 - 1.0) + gpp1 * c1_val)
                    alpha_bar += float(np.sum(f1_bar * sech2_1 * c1_val))
                    c1_bar = f1_bar * gp1
                    wb1, dm1, dP1 = coact_adjoints(c1_bar, w_cur, mu_s1, P_s1)
                    log_w_bar += w_cur * wb1
                    for k in range(K):
                        mu_bars[k] = mu_bars[k] + dm1[k]
                        P_bars[k] = 0.5 * (P_bars[k] + P_bars[k].T) + dP1[k]
                    z_mid_bar = np.zeros(n_pairs, dtype=float)
                else:
                    z_s0_bar = z_bar.copy()
                    z_pred_bar = np.zeros(n_pairs, dtype=float)
                    z_mid_bar = np.zeros(n_pairs, dtype=float)

                X_r_bar = np.zeros((dim_r, dim_r), dtype=float)
                Q_d_bar = np.zeros((dim_r, dim_r), dtype=float)
                for k in range(K):
                    P_bar_sym = 0.5 * (P_bars[k] + P_bars[k].T)
                    X_r_bar += np.outer(mu_bars[k], mu_s0[k]) + 2.0 * (P_bar_sym @ X_r @ P_s0[k])
                    Q_d_bar += P_bar_sym
                    mu_bars[k] = X_r.T @ mu_bars[k]
                    P_bars[k] = X_r.T @ P_bar_sym @ X_r

                if sub_dt > 0.0:
                    EM_bar = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
                    EM_bar[:dim_r, dim_r:] = e22 @ Q_d_bar
                    EM_bar[dim_r:, dim_r:] = X_r_bar.T + e12 @ Q_d_bar
                    _, M_bar = expm_frechet((M_VL * sub_dt).T, EM_bar)
                    F_r_loc_bar = sub_dt * (-M_bar[:dim_r, :dim_r] + M_bar[dim_r:, dim_r:].T)
                    D_r_bar += sub_dt * M_bar[:dim_r, dim_r:]
                    F_r_bar += F_r_loc_bar
                    K_mid_bar = -(F_r_loc_bar[:n, :n] + F_r_loc_bar[n:, n:])
                    K_mid_bar = basis.Pi @ (0.5 * (K_mid_bar + K_mid_bar.T)) @ basis.Pi
                    k0_bar += float(np.sum(K_mid_bar * basis.Pi))
                    for idx_p, Tp in enumerate(geom["pair_templates"]):
                        gp_m = math.tanh(float(z_mid[idx_p])) * alpha
                        T_p_bars[idx_p] += -gp_m * K_mid_bar
                        g_bar = -float(np.sum(K_mid_bar * Tp))
                        sech2_m = 1.0 / math.cosh(float(z_mid[idx_p])) ** 2
                        if freeze_z:
                            z_s0_bar[idx_p] += g_bar * (alpha * sech2_m)
                        else:
                            z_mid_bar[idx_p] += g_bar * (alpha * sech2_m)
                        alpha_bar += g_bar * math.tanh(float(z_mid[idx_p]))

                if not freeze_z:
                    z_s0_bar += 0.5 * z_mid_bar
                    z_pred_bar += 0.5 * z_mid_bar
                    z_s0_bar += z_pred_bar
                    f0_bar += sub_dt * z_pred_bar
                    sech2_0 = 1.0 / np.cosh(z_s0) ** 2
                    gp0 = alpha * sech2_0
                    gpp0 = -2.0 * alpha * np.tanh(z_s0) * sech2_0
                    z_s0_bar += f0_bar * (-(3.0 * z_s0 ** 2 - 1.0) + gpp0 * c0_val)
                    alpha_bar += float(np.sum(f0_bar * sech2_0 * c0_val))
                    c0_bar_co = f0_bar * gp0
                    wb0, dm0, dP0 = coact_adjoints(c0_bar_co, w_cur, mu_s0, P_s0)
                    log_w_bar += w_cur * wb0
                    for k in range(K):
                        mu_bars[k] = mu_bars[k] + dm0[k]
                        P_bars[k] = 0.5 * (P_bars[k] + P_bars[k].T) + dP0[k]
                z_bar = z_s0_bar

            if ctrl is not None and self.n_drive_ports > 0:
                mu_re_sum = sum(mk_bar[:n] for mk_bar in mu_bars)
                mu_re_bar = math.sqrt(2.0) * mu_re_sum
                for d in range(self.n_drive_ports):
                    u_d = float(ctrl[t, d])
                    if u_d != 0.0:
                        drv_gain_bars[d] += u_d * float(np.dot(mu_re_bar, info["drive_ports"][d]))
                        b_drv_bars[d] += u_d * float(p["drive_gains"][d]) * mu_re_bar

        # Initial belief P0 = stationary_covariance(K(z0) + i H, D_r)
        P_bar_sum = sum(0.5 * (Pb + Pb.T) for Pb in P_bars)
        z0 = p["z0"]
        K0 = self._K_from_z(z0, k0, alpha, geom)
        F0_r = real_rep(-(Pi_c @ (K0.astype(complex) + 1j * p["H"]) @ Pi_c))
        U_r = geom["U_r"]
        F0_act = U_r.T @ F0_r @ U_r
        P0_act_bar = U_r.T @ P_bar_sum @ U_r
        Lam_act = solve_continuous_lyapunov(F0_act.T, -0.5 * (P0_act_bar + P0_act_bar.T))
        Lam_act = 0.5 * (Lam_act + Lam_act.T)
        Lam = U_r @ Lam_act @ U_r.T
        F0_r_bar = 2.0 * (Lam @ info["P0"])
        D_r_bar += Lam
        F_r_bar += F0_r_bar
        K0_bar = -(F0_r_bar[:n, :n] + F0_r_bar[n:, n:])
        K0_bar = basis.Pi @ (0.5 * (K0_bar + K0_bar.T)) @ basis.Pi
        k0_bar += float(np.sum(K0_bar * basis.Pi))
        for idx_p, Tp in enumerate(geom["pair_templates"]):
            gp0_z = math.tanh(float(z0[idx_p])) * alpha
            T_p_bars[idx_p] += -gp0_z * K0_bar
            g_bar = -float(np.sum(K0_bar * Tp))
            sech2_0 = 1.0 / math.cosh(float(z0[idx_p])) ** 2
            z_bar[idx_p] += g_bar * (alpha * sech2_0)
            alpha_bar += g_bar * math.tanh(float(z0[idx_p]))

        c0_bar = float(np.sum(F_r_bar * real_rep(-1j * Pi_c)))
        c1_bar = float(np.sum(F_r_bar * real_rep(-1j * basis.L_ref.astype(complex))))
        u_c1_bar = c1_bar * p["c1"]
        if self.config.poly_degree == 2:
            c2_bar = float(np.sum(F_r_bar * real_rep(-1j * (basis.L_ref @ basis.L_ref).astype(complex))))
        omega_bar = float(np.sum(F_r_bar * real_rep(basis.J_theta.astype(complex))))

        u_kappa_bar = k0_bar * float(_sigmoid(p["u_kappa"]))
        if alpha != 0.0:
            alpha_bar += k0_bar * float(geom["gamma_sum_bound"]) * (1.0 if alpha > 0.0 else -1.0)

        dyn_bars = [c0_bar, u_c1_bar]
        if self.config.poly_degree == 2:
            dyn_bars.append(c2_bar)
        dyn_bars.extend([omega_bar, u_kappa_bar, alpha_bar])

        q_u_bars = np.zeros(self.n_noise_params, dtype=float)
        if self.config.noise_mode == "distributed":
            q_bar = float(np.sum(D_r_bar * real_rep(basis.G_state.astype(complex))))
            q_u_bars[0] = q_bar * float(_sigmoid(float(p["u_q"][0])))
        else:
            B_in_proj = p["B_in_proj"]
            for j in range(self.n_noise_params):
                bj = B_in_proj[:, j]
                dj = np.outer(bj, bj.conj())
                q_bar_j = float(np.sum(D_r_bar * real_rep(dj)))
                q_u_bars[j] = q_bar_j * float(_sigmoid(float(p["u_q"][j])))
            if self.config.noise_mode == "drive_ports":
                # Diffusion is block diagonal for these real source vectors.
                spatial_bar = D_r_bar[:n, :n] + D_r_bar[n:, n:]
                for d, b_d in enumerate(B_in_proj.T):
                    b_drv_bars[d] += p["noise_rates"][d] * ((spatial_bar + spatial_bar.T) @ b_d)


        ov_u_bars = np.array(
            [obs_var_bars[e] * float(_sigmoid(float(p["u_ov"][e]))) for e in range(self.n_ports)], dtype=float
        )

        obs_coords_bar = np.zeros((self.n_ports, 3), dtype=float)
        residuals = info["coverage_residuals"]
        for e, pd in enumerate(info["obs_port_data"]):
            obs_coords_bar[e] = b_obs_bars[e] @ pd["db_m_du"]
            ex = float(residuals[e]) - self.config.max_residual_target
            if ex > 0.0:
                obs_coords_bar[e] += 2.0 * self.config.coverage_penalty * ex * pd["deps_sq_du"]
        if self.descriptors is None:
            obs_loc_bar = obs_coords_bar.ravel()
        else:
            W_bar = self.descriptors.T @ obs_coords_bar
            b_loc_bar = np.sum(obs_coords_bar, axis=0)
            obs_loc_bar = np.concatenate([W_bar.ravel(), b_loc_bar])

        parts: List[np.ndarray] = []
        if self.config.learn_bulk:
            bulk_u = p["bulk_u"]
            bulk_bar = np.zeros(3 * basis.n_cells, dtype=float)
            eps_b = 1e-6
            obs_coords = p["obs_coords"]
            drv_coords = p["drv_coords"]

            def eval_geom_terms(bu: np.ndarray):
                g_pm = self._build_geometry_from_bulk_u(bu)
                b_pm: FixedNativeFieldBasis = g_pm["basis"]
                H_pm = p["c0"] * b_pm.Pi.astype(complex) + p["c1"] * b_pm.L_ref.astype(complex)
                if self.config.poly_degree == 2:
                    H_pm = H_pm + p["c2"] * (b_pm.L_ref @ b_pm.L_ref).astype(complex)
                H_pm = H_pm + 1j * p["omega"] * b_pm.J_theta.astype(complex)
                H_pm = 0.5 * (H_pm + H_pm.conj().T)
                F_H_pm = real_rep(-1j * (b_pm.Pi.astype(complex) @ H_pm @ b_pm.Pi.astype(complex)))
                # Drive-port diffusion already contributes via the drive vector adjoint.
                if self.config.noise_mode == "drive_ports":
                    D_r_pm = np.zeros_like(D_r_bar)
                elif self.config.noise_mode == "distributed":
                    D_r_pm = real_rep(float(p["noise_rates"][0]) * b_pm.G_state)
                else:
                    Bp = g_pm["B_in_proj"]
                    D_r_pm = real_rep((Bp * p["noise_rates"][None, :]) @ Bp.conj().T)
                obs_pm = [
                    project_candidate_with_grad(
                        b_pm, float(obs_coords[e, 0]), float(obs_coords[e, 1]), float(obs_coords[e, 2]),
                        self.config.bounds, tangent_width=self.config.tangent_width,
                        azimuth_width=self.config.azimuth_width, inward_floor=self.config.inward_floor,
                        inward_ratio=self.config.inward_ratio,
                    )
                    for e in range(self.n_ports)
                ]
                drv_pm = self._project_drive_ports(b_pm, drv_coords)
                return g_pm, F_H_pm, D_r_pm, obs_pm, drv_pm

            for j in range(3 * basis.n_cells):
                bu_p = bulk_u.copy(); bu_p[j] += eps_b
                bu_m = bulk_u.copy(); bu_m[j] -= eps_b
                gp, FHp, Drp, obp, drp = eval_geom_terms(bu_p)
                gm, FHm, Drm, obm, drm = eval_geom_terms(bu_m)
                inv2e = 0.5 / eps_b
                val = 0.0
                val += float(np.sum(F_r_bar * ((FHp - FHm) * inv2e)))
                val += float(np.sum(D_r_bar * ((Drp - Drm) * inv2e)))
                val += abs(alpha) * k0_bar * ((float(gp["gamma_sum_bound"]) - float(gm["gamma_sum_bound"])) * inv2e)
                for idx_p in range(n_pairs):
                    dTp = (gp["pair_templates"][idx_p] - gm["pair_templates"][idx_p]) * inv2e
                    val += float(np.sum(T_p_bars[idx_p] * dTp))
                    val += float(r_bg_coact_bars[idx_p]) * ((float(gp["r_bg_coact"][idx_p]) - float(gm["r_bg_coact"][idx_p])) * inv2e)
                for e in range(self.n_ports):
                    val += float(np.dot(b_obs_bars[e], (obp[e]["b_m"] - obm[e]["b_m"]) * inv2e))
                    ex = float(residuals[e]) - self.config.max_residual_target
                    if ex > 0.0:
                        val += 2.0 * self.config.coverage_penalty * ex * ((float(obp[e]["coverage_residual"]) - float(obm[e]["coverage_residual"])) * inv2e)
                for d in range(self.n_drive_ports):
                    val += float(np.dot(b_drv_bars[d], (drp[d]["b_m"] - drm[d]["b_m"]) * inv2e))
                    ex = float(residuals[self.n_ports + d]) - self.config.max_residual_target
                    if ex > 0.0:
                        val += 2.0 * self.config.coverage_penalty * ex * ((float(drp[d]["coverage_residual"]) - float(drm[d]["coverage_residual"])) * inv2e)
                bulk_bar[j] = val
            parts.append(bulk_bar)

        parts.append(obs_loc_bar)
        if self.n_drive_ports > 0:
            drv_coords_bar = np.zeros((self.n_drive_ports, 3), dtype=float)
            for d, pd in enumerate(info["drv_port_data"]):
                drv_coords_bar[d] = b_drv_bars[d] @ pd["db_m_du"]
                ex = float(residuals[self.n_ports + d]) - self.config.max_residual_target
                if ex > 0.0:
                    drv_coords_bar[d] += 2.0 * self.config.coverage_penalty * ex * pd["deps_sq_du"]
            parts.extend([drv_coords_bar.ravel(), drv_gain_bars])
        parts.append(np.array(dyn_bars, dtype=float))
        if self.config.learn_z0:
            parts.append(z_bar)
        parts.extend([q_u_bars, ov_u_bars])
        if self.config.learn_calibration:
            parts.extend([scale_bars, offset_bars])
        return loss, np.concatenate(parts), info

    def validation_nll(
        self,
        theta_vec: np.ndarray,
        train_stream: PortStream,
        val_stream: PortStream,
        train_controls: Optional[np.ndarray] = None,
        val_controls: Optional[np.ndarray] = None,
        freeze_z: bool = False,
        fixed_z0: Optional[np.ndarray] = None,
    ) -> float:
        if self.config.validation_start == "continue":
            _, info = self._forward_trajectory(
                theta_vec, train_stream, controls=train_controls,
                enforce_coverage=True, freeze_z=freeze_z, fixed_z0=fixed_z0,
            )
            _, vinfo = self._forward_trajectory(
                theta_vec, val_stream, controls=val_controls,
                initial_state=info["final_state"], enforce_coverage=True, freeze_z=freeze_z, fixed_z0=fixed_z0,
            )
        else:
            _, vinfo = self._forward_trajectory(
                theta_vec, val_stream, controls=val_controls,
                enforce_coverage=True, freeze_z=freeze_z, fixed_z0=fixed_z0,
            )
        return float(vinfo["nll"])

    def fit(
        self,
        stream: PortStream | Sequence[ConstitutiveEpisode],
        theta0: np.ndarray,
        val_stream: PortStream | Sequence[ConstitutiveEpisode] | None = None,
        controls: Optional[np.ndarray] = None,
        val_controls: Optional[np.ndarray] = None,
        maxiter: int = 60,
        freeze_z: bool = False,
        fixed_z0: Optional[np.ndarray] = None,
    ) -> Dict[str, object]:
        """Fit one continuous record or independent episodes with a shared initial belief.

        When passing episodes, attach controls to each episode and use
        validation_start="restart". Each episode contributes its causal NLL
        and the same coverage penalty. The summed objective fits shared
        parameters without carrying history between independent records.
        """
        independent = not isinstance(stream, PortStream)
        if independent:
            if self.config.validation_start != "restart":
                raise ValueError("independent episodes require validation_start='restart'")
            if controls is not None or val_controls is not None:
                raise ValueError("attach controls to each ConstitutiveEpisode")
            train = tuple(stream)
            validation = ()
            if val_stream is not None:
                if isinstance(val_stream, PortStream):
                    raise ValueError("supply validation as independent ConstitutiveEpisode objects")
                validation = tuple(val_stream)
                if not validation:
                    raise ValueError("validation episodes cannot be empty")
            if not train:
                raise ValueError("training episodes cannot be empty")
        else:
            if val_stream is not None and not isinstance(val_stream, PortStream):
                raise ValueError("single-stream fitting requires a single validation stream")
            train = (ConstitutiveEpisode(stream, controls),)
            validation = ()

        for episode in (*train, *validation):
            if episode.stream.observations.shape[1] != self.n_ports:
                raise ValueError(f"episode observations must have {self.n_ports} columns")
            if episode.controls is not None:
                shape = (episode.stream.observations.shape[0], self.n_drive_ports)
                if np.shape(episode.controls) != shape or not np.all(np.isfinite(episode.controls)):
                    raise ValueError(f"episode controls must be finite with shape {shape}")
        if independent and not any(np.any(np.isfinite(e.stream.observations)) for e in train):
            raise ValueError("training episodes contain no finite observations")

        def evaluate(vec: np.ndarray, episodes: Sequence[ConstitutiveEpisode], enforce_coverage: bool):
            return [
                self._forward_trajectory(
                    vec, episode.stream, controls=episode.controls, enforce_coverage=enforce_coverage,
                    freeze_z=freeze_z, fixed_z0=fixed_z0,
                )
                for episode in episodes
            ]

        def validation_score(vec: np.ndarray) -> float:
            if independent:
                return sum(float(info["nll"]) for _, info in evaluate(vec, validation, True))
            return self.validation_nll(
                vec, stream, val_stream, train_controls=controls, val_controls=val_controls,
                freeze_z=freeze_z, fixed_z0=fixed_z0,
            )

        theta0 = np.asarray(theta0, dtype=float).copy()
        history: List[float] = []
        candidates: List[Tuple[int, np.ndarray]] = [(0, theta0.copy())]

        def obj(vec: np.ndarray) -> Tuple[float, np.ndarray]:
            try:
                val, grad = 0.0, np.zeros_like(vec)
                for episode in train:
                    episode_loss, episode_grad, _ = self.nll_and_grad(
                        vec, episode.stream, controls=episode.controls, compute_grad=True,
                        enforce_coverage=False, freeze_z=freeze_z, fixed_z0=fixed_z0,
                    )
                    val += float(episode_loss)
                    grad += episode_grad
            except ValueError:
                return 1e12, np.zeros_like(vec)
            history.append(float(val))
            return float(val), np.asarray(grad, dtype=float)

        def callback(xk: np.ndarray) -> None:
            candidates.append((len(candidates), np.asarray(xk, dtype=float).copy()))

        res = minimize(
            obj, theta0, method="L-BFGS-B", jac=True, callback=callback,
            options={"maxiter": int(maxiter), "ftol": 1e-10, "gtol": 1e-6},
        )
        final_x = np.asarray(res.x, dtype=float)
        if not np.array_equal(final_x, candidates[-1][1]):
            candidates.append((len(candidates), final_x.copy()))

        scored: List[Tuple[float, int, np.ndarray]] = []
        for it, vec in candidates:
            try:
                outcomes = evaluate(vec, train, False)
            except ValueError:
                continue
            if np.any(outcomes[0][1]["coverages"] < self.config.min_coverage):
                continue
            score = validation_score(vec) if val_stream is not None else sum(loss for loss, _ in outcomes)
            scored.append((score, it, vec))
        if not scored:
            raise ValueError("no iterate kept all ports above min_coverage and rank/conditioning")

        best_score, best_it, best_theta = min(scored, key=lambda r: (r[0], r[1]))
        outcomes = evaluate(best_theta, train, True)
        train_info = outcomes[0][1]
        train_loss = sum(loss for loss, _ in outcomes)
        train_nll = sum(float(info["nll"]) for _, info in outcomes)
        val_nll = best_score if val_stream is not None else train_nll
        unpacked = self.unpack(best_theta, fixed_z0=fixed_z0)
        result = {
            "theta": best_theta,
            "selected_iterate": int(best_it),
            "n_candidates": len(candidates),
            "train_loss": float(train_loss),
            "train_nll": train_nll,
            "val_nll": float(val_nll),
            "obs_cells": train_info["obs_cells"],
            "drive_cells": train_info["drive_cells"],
            "coverages": train_info["coverages"],
            "unpacked": unpacked,
            "nit": int(res.nit),
            "loss_history": history,
            "port_basis": self.port_basis,
            "port_basis_declared": self.port_basis_declared,
        }
        if independent:
            result["episode_results"] = [
                {key: info[key] for key in ("nll", "n_scored", "z_trace", "w_trace", "final_state")}
                for _, info in outcomes
            ]
        else:
            result.update({key: train_info[key] for key in ("z_trace", "w_trace", "final_state")})
        return result

    def _check_engine_port_basis(self, cm: ConstitutiveMemorySystem) -> None:
        """Fail loudly if the replay engine resolved a different basis or declaration than the fit used."""
        if (cm.port_basis, cm.port_basis_declared) != (self.port_basis, self.port_basis_declared):
            raise RuntimeError(
                f"replay engine port_basis {(cm.port_basis, cm.port_basis_declared)} != trainer "
                f"{(self.port_basis, self.port_basis_declared)}")

    def verify_against_engine(
        self,
        theta_vec: np.ndarray,
        stream: PortStream,
        controls: Optional[np.ndarray] = None,
        freeze_z: bool = False,
        fixed_z0: Optional[np.ndarray] = None,
        *,
        on_step: Optional[Callable[[
            int, ConstitutiveMemorySystem | ConstitutiveCoherentMixture, np.ndarray
        ], None]] = None,
    ) -> Dict[str, object]:
        """Replay the causal trajectory with optional diagnostics on the live engine.

        The observer sees the initial state at index -1 and each post-observation
        state at its bin index. It must not change the state or observation schedule.
        """
        p = self.unpack(theta_vec, fixed_z0=fixed_z0)
        geom = p["geom"]
        src = geom["basis"].system
        cm_kwargs = dict(
            axiom=src.axiom,
            cells=p["bulk_cells"],
            pairs=self.config.pairs,
            k0=p["k0"],
            memory_coupling=p["memory_coupling"],
            z0=0.0,
            R_bg=self.config.R_bg,
            orders=src.orders,
            coalesced_policy=src.coalesced_policy,
            placement_source=self.placement_source,
            tol=src.tol,
            activation_tol=src.activation_tol,
            cell_weights=src.cell_weights,
            roughness_scale=src.roughness_scale,
            reference=src.reference,
            excitation_capacity=src.excitation_capacity,
        )
        # Pass the declaration, not the resolved value, so the engine's port_basis_declared matches the trainer's.
        cm_kwargs["port_basis"] = self.config.port_basis
        cm = ConstitutiveMemorySystem(**cm_kwargs)
        self._check_engine_port_basis(cm)
        cm.z = p["z0"].copy()
        H = p["H"]
        pn = p["process_noise"]
        P0 = cm.stationary_covariance(H, process_noise=pn, K_loss=cm.generator())

        _, fast_info = self._forward_trajectory(
            theta_vec, stream, controls=controls, enforce_coverage=True, freeze_z=freeze_z, fixed_z0=fixed_z0
        )
        obs_ports = [b.astype(complex) for b in fast_info["obs_ports"]]
        drv_ports = [b.astype(complex) for b in fast_info["drive_ports"]]

        if self.n_components == 1:
            cm.set_gaussian_state(to_quadratures_inverse(self.initial_means_r[0], cm.dim), P0)
            engine_obj = cm
        else:
            means_c = [to_quadratures_inverse(mk, cm.dim) for mk in self.initial_means_r]
            covs = [P0.copy() for _ in range(self.n_components)]
            engine_obj = ConstitutiveCoherentMixture(cm, weights=self.w0, means=means_c, covariances=covs)

        step_nll_replay = np.zeros(stream.observations.shape[0])
        if on_step is not None:
            on_step(-1, engine_obj, H)
        sub_n = self.config.dt_substeps
        ctrl = None if controls is None else np.asarray(controls, dtype=float)
        for t in range(stream.observations.shape[0]):
            if ctrl is not None and np.any(ctrl[t]):
                f_drv = np.zeros(cm.dim, dtype=complex)
                for d in range(self.n_drive_ports):
                    f_drv = f_drv + float(ctrl[t, d]) * float(p["drive_gains"][d]) * drv_ports[d]
                if self.n_components == 1:
                    engine_obj.drive(f_drv)
                else:
                    engine_obj.coherent_write(f_drv)
            if stream.drives is not None:
                fd = np.asarray(stream.drives[t], dtype=complex)
                if self.n_components == 1:
                    engine_obj.drive(fd)
                else:
                    engine_obj.coherent_write(fd)
            sub_dt = float(stream.dts[t]) / sub_n
            for _ in range(sub_n):
                engine_obj.step(sub_dt, H=H, freeze=freeze_z, process_noise=pn)
            for e in range(self.n_ports):
                y_obs = float(stream.observations[t, e])
                if not math.isfinite(y_obs):
                    continue
                phase = 0.0 if stream.phases is None else float(stream.phases[t, e])
                if self.n_components == 1:
                    obs = engine_obj.classical_port_observe(
                        obs_ports[e],
                        y_obs=y_obs,
                        obs_var=float(p["obs_vars"][e]),
                        phase=phase,
                        scale=float(p["scales"][e]),
                        offset=float(p["offsets"][e]),
                    )
                    step_nll_replay[t] -= float(obs["log_likelihood"])
                else:
                    obs = engine_obj.classical_observe(
                        obs_ports[e],
                        y_obs=y_obs,
                        obs_var=float(p["obs_vars"][e]),
                        phase=phase,
                        scale=float(p["scales"][e]),
                        offset=float(p["offsets"][e]),
                    )
                    step_nll_replay[t] -= float(obs["log_predictive"])

            if on_step is not None:
                on_step(t, engine_obj, H)

        nll_replay = float(step_nll_replay.sum())
        final_z = engine_obj.z
        z_diff = float(np.max(np.abs(final_z - fast_info["final_state"][3])))
        w_fast = np.exp(fast_info["final_state"][0])
        w_rep = np.array([1.0]) if self.n_components == 1 else engine_obj.weights
        w_diff = float(np.max(np.abs(w_rep - w_fast)))
        audit_target = engine_obj if self.n_components == 1 else engine_obj.constitutive
        return {
            "nll_replay": nll_replay,
            "step_nll_replay": step_nll_replay,
            "max_step_nll_diff": float(np.max(np.abs(step_nll_replay - fast_info["step_nll"]), initial=0.0)),
            "nll_fast": float(fast_info["nll"]),
            "nll_diff": abs(nll_replay - float(fast_info["nll"])),
            "z_diff": z_diff,
            "w_diff": w_diff,
            "kappa": float(audit_target.kappa),
            "final_z": final_z.copy(),
            "final_weights": w_rep.copy(),
            "audit": engine_obj.construction_audit(require_learned_placement=False),
            "engine": engine_obj,
        }

    def check_retention_equilibria(
        self,
        theta_vec: np.ndarray,
        equilibria: Optional[Sequence[Sequence[float]]] = None,
    ) -> List[Dict[str, object]]:
        """Solve for passive (C_eq, z_eq) fixed points near target branches and check coupled Jacobian."""
        p = self.unpack(theta_vec)
        geom = p["geom"]
        basis: FixedNativeFieldBasis = geom["basis"]
        n_pairs = len(self.config.pairs)
        if equilibria is None:
            equilibria = [[-1.0] * n_pairs, [1.0] * n_pairs]
        src = basis.system
        cm_kwargs = dict(
            axiom=src.axiom, cells=p["bulk_cells"], pairs=self.config.pairs,
            k0=p["k0"], memory_coupling=p["memory_coupling"], z0=0.0, R_bg=self.config.R_bg,
            orders=src.orders, cell_weights=src.cell_weights, roughness_scale=src.roughness_scale,
            reference=src.reference,
        )
        cm_kwargs["port_basis"] = self.config.port_basis
        cm = ConstitutiveMemorySystem(**cm_kwargs)
        self._check_engine_port_basis(cm)
        U = cm._U_act
        r_act = U.shape[1]
        H_act = U.conj().T @ p["H"] @ U
        D_act = U.conj().T @ complex_covariance(p["D_r"]) @ U
        T_acts = [U.conj().T @ T @ U for T in geom["pair_templates"]]

        def solve_C_for_z(zv: np.ndarray) -> np.ndarray:
            K_eq = self._K_from_z(zv, p["k0"], p["alpha"], geom)
            A_eq = (U.conj().T @ K_eq @ U) + 1j * H_act
            C_eq = solve_continuous_lyapunov(-A_eq, -D_act)
            return 0.5 * (C_eq + C_eq.conj().T)

        def z_rhs(zv: np.ndarray) -> Tuple[np.ndarray, np.ndarray]:
            C_eq = solve_C_for_z(zv)
            coact = np.array([float(np.real(np.trace(Ta @ C_eq))) * 0.5 for Ta in T_acts])
            return -well_prime(zv) + g_prime(zv, p["alpha"]) * (coact - geom["r_bg_coact"]), C_eq

        idx_tri = np.triu_indices(r_act)
        n_c = len(idx_tri[0])

        def pack_c(C):
            re = np.real(C)[idx_tri]
            im = np.imag(C)[np.triu_indices(r_act, k=1)]
            return np.concatenate([re, im])

        def unpack_c(v):
            C = np.zeros((r_act, r_act), dtype=complex)
            C[idx_tri] = v[:n_c]
            C = C + np.triu(C, 1).T
            C_im = np.zeros((r_act, r_act), dtype=float)
            tri_s = np.triu_indices(r_act, k=1)
            C_im[tri_s] = v[n_c:]
            C_im = C_im - C_im.T
            return C + 1j * C_im

        def rhs(state):
            C_cur = unpack_c(state[: state.size - n_pairs])
            z_cur = state[state.size - n_pairs :]
            K_cur = p["k0"] * np.eye(r_act)
            for gp, Ta in zip(g_coupling(z_cur, p["alpha"]), T_acts):
                K_cur = K_cur - gp * Ta
            A_cur = K_cur + 1j * H_act
            dC = -(A_cur @ C_cur + C_cur @ A_cur.conj().T) + D_act
            coact = np.array([float(np.real(np.trace(Ta @ C_cur))) * 0.5 for Ta in T_acts])
            dz = -well_prime(z_cur) + g_prime(z_cur, p["alpha"]) * (coact - geom["r_bg_coact"])
            return np.concatenate([pack_c(dC), dz])

        results = []
        for z_seed in equilibria:
            ze = np.asarray(z_seed, dtype=float).copy()
            # Damped Newton solve for actual fixed point f_z(z_eq) = 0
            for _ in range(30):
                fz, C_eq = z_rhs(ze)
                if float(np.max(np.abs(fz))) < 1e-11:
                    break
                Jz = np.zeros((n_pairs, n_pairs), dtype=float)
                eps_z = 1e-6
                for j in range(n_pairs):
                    zp, zm = ze.copy(), ze.copy()
                    zp[j] += eps_z
                    zm[j] -= eps_z
                    Jz[:, j] = (z_rhs(zp)[0] - z_rhs(zm)[0]) / (2.0 * eps_z)
                try:
                    step_z = np.linalg.solve(Jz, -fz)
                except np.linalg.LinAlgError:
                    break
                if float(np.max(np.abs(step_z))) > 0.5:
                    step_z *= 0.5 / float(np.max(np.abs(step_z)))
                ze = ze + step_z

            fz_final, C_eq = z_rhs(ze)
            fp_res = float(np.max(np.abs(fz_final)))
            if fp_res > 1e-8 or float(cm.kappa) <= 0.0:
                results.append({
                    "seed": list(z_seed),
                    "z_eq": ze.tolist(),
                    "fixed_point_residual": fp_res,
                    "kappa": float(cm.kappa),
                    "max_real_eig": None,
                    "status": "inconclusive",
                })
                continue

            x0 = np.concatenate([pack_c(C_eq), ze])
            J = np.zeros((x0.size, x0.size), dtype=float)
            eps = 1e-7
            for k in range(x0.size):
                xp, xm = x0.copy(), x0.copy()
                xp[k] += eps
                xm[k] -= eps
                J[:, k] = (rhs(xp) - rhs(xm)) / (2.0 * eps)
            max_re = float(np.max(np.real(np.linalg.eigvals(J))))
            status = "certified" if max_re < -1e-9 else ("unstable" if max_re > 1e-9 else "inconclusive")
            results.append({
                "seed": list(z_seed),
                "z_eq": ze.tolist(),
                "fixed_point_residual": fp_res,
                "kappa": float(cm.kappa),
                "max_real_eig": max_re,
                "status": status,
            })
        return results


def to_quadratures_inverse(mu_r: np.ndarray, n: int) -> np.ndarray:
    """Convert real quadrature vector [sqrt(2)*Re(m), sqrt(2)*Im(m)] back to complex amplitude m."""
    return (mu_r[:n] + 1j * mu_r[n:]) / math.sqrt(2.0)
