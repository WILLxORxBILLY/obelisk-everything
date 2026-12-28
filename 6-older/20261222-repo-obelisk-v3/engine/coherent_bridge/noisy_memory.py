"""Noisy constitutive memory: reference analysis, retention certificates, and a sample-path reference.

Status: candidate-model (theory/dynamics/noisy-memory-contract.md). One declared native pair only.

Three systems are kept apart:
  A. sample-forced memory: z driven by the realized coactivity alpha^H B alpha (MicroscopicMemoryPath);
  B. memory driven by the unconditional moment R = E[alpha alpha^H] (ConstitutiveMemorySystem, no readings);
  C. memory driven by the observation-conditioned moment (ConstitutiveMemorySystem after port readings).
The engine implements B/C. In B (no readings) z is a deterministic function of the fixed inputs. In C, z is
a deterministic function of the observation record, so it is random across records (readings drawn from their
predictive law); C can therefore switch with record-dependent probability, which needs the observation law.
Given the known (record-adapted) z, (m, P_cl) is the exact conditional Gaussian law of the field; that is a
statement about closure, separate from the step-size accuracy of the integrator and from model A.
The certificates in this module are theorems about A only.

Native objects throughout: b_e, b_f = ConstitutiveMemorySystem.ports[0] (native ports S e / |S e|),
T = b_e b_f^H + b_f b_e^H, B = T / 2, K(z) = k0 Pi - g(z) T, g = alpha tanh, U = (z^2 - 1)^2 / 4, the engine's
H on supp(G), and the declared ProcessNoise resolved by ObeliskSystem.resolve_process_diffusion into the
quadrature rate D_r (xi = sqrt 2 (Re alpha, Im alpha)); its complex part D = complex_covariance(D_r) is
E[dW dW^H] / dt.
"""
from __future__ import annotations

import math
from dataclasses import dataclass, field
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import solve_continuous_lyapunov

from engine.coherent_bridge.constitutive_memory import (
    ConstitutiveMemorySystem,
    g_coupling,
    g_prime,
    well_prime,
)
from engine.coherent_bridge.obelisk_system import (
    ProcessNoise,
    complex_covariance,
    from_quadratures,
    to_quadratures,
)


# ----------------------------------------------------------------------
# The restoring-force constant of the quartic well
# ----------------------------------------------------------------------


def restoring_profile(x: float) -> float:
    """rho(x) = x (1 - x^2) cosh^2(x): the forcing a crossing of +-x must overcome, in units of g'."""
    return float(x * (1.0 - x * x) * math.cosh(x) ** 2)


def _maximize_restoring_profile() -> Tuple[float, float]:
    # rho'(x) = (1 - 3x^2) cosh^2 x + x (1 - x^2) sinh 2x: positive at 0, negative at 1, single sign change.
    lo, hi = 0.0, 1.0
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        d = (1.0 - 3.0 * mid * mid) * math.cosh(mid) ** 2 + mid * (1.0 - mid * mid) * math.sinh(2.0 * mid)
        if d > 0.0:
            lo = mid
        else:
            hi = mid
    x = 0.5 * (lo + hi)
    return x, restoring_profile(x)


X_STAR, H_STAR = _maximize_restoring_profile()  # 0.69096..., 0.56270715...


# ----------------------------------------------------------------------
# Frozen stationary analysis on the active support
# ----------------------------------------------------------------------


def _uniform_damping(system: ConstitutiveMemorySystem) -> None:
    """The derivations here use K(z) = k0 Pi - g(z) T on the whole support. With the apex realization that holds
    exactly when k_perp == k0; a different k_perp is a different model, and these results are not transferred."""
    if abs(float(getattr(system, "k_perp", system.k0)) - float(system.k0)) > 0.0:
        raise ValueError("this noisy-memory result assumes K(z) = k0 Pi - g T on the whole support (k_perp == k0); "
                         "it is not transferred to k_perp != k0")


def _single_pair(system: ConstitutiveMemorySystem) -> None:
    if len(system.pairs) != 1:
        raise ValueError("noisy-memory analysis is implemented for exactly one declared native pair")


def _reference_ops(system: ConstitutiveMemorySystem, process_noise: Optional[ProcessNoise],
                   H: Optional[np.ndarray]) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
    """(U, D_act, H_act): orthonormal support basis and the complex D, H restricted to it.

    Defaults to the system's declared stationary-noise reference when process_noise is None.
    """
    U = system._U_act
    if process_noise is None:
        if system.noise_reference is None:
            raise ValueError("pass process_noise (the system declares no noise reference)")
        return U, system._ref_D_act, system._ref_H_act
    D_c = complex_covariance(system.resolve_process_diffusion(process_noise))
    H_eff = system._hermitian_on_support(H)
    return U, U.conj().T @ D_c @ U, U.conj().T @ H_eff @ U


def _frozen(system: ConstitutiveMemorySystem, coupling: float, D_act: np.ndarray, H_act: np.ndarray
            ) -> Tuple[np.ndarray, np.ndarray, np.ndarray, np.ndarray]:
    """(A, C, K, T) on the support at scalar coupling g: A C + C A^H = D, A = K + i H, K = k0 - g T."""
    _uniform_damping(system)
    U = system._U_act
    T = U.conj().T @ system.templates[0] @ U
    K = system.k0 * np.eye(U.shape[1]) - float(coupling) * T
    A = K + 1j * H_act
    C = solve_continuous_lyapunov(-A, -D_act)
    return A, 0.5 * (C + C.conj().T), K, T


def stationary_coactivity(system: ConstitutiveMemorySystem, coupling: float,
                          process_noise: Optional[ProcessNoise] = None, H: Optional[np.ndarray] = None) -> float:
    """q(g) = 1/2 Tr[T C_g] for the frozen field at coupling g (noise-only covariance)."""
    _single_pair(system)
    _, D_act, H_act = _reference_ops(system, process_noise, H)
    _, C, _, T = _frozen(system, coupling, D_act, H_act)
    return float(0.5 * np.real(np.trace(T @ C)))


def coactivity_slope(system: ConstitutiveMemorySystem, coupling: float,
                     process_noise: Optional[ProcessNoise] = None, H: Optional[np.ndarray] = None
                     ) -> Dict[str, float]:
    """Exact slope q'(g) = 1/2 Tr[D S^2] + Tr[C S K S] >= 0, S solving A^H S + S A = T. No [H, T] = 0 needed.

    Also returns the uniform bound q'(g) <= ||T||^2 Tr D / (4 kappa_g^2), kappa_g = lambda_min(K_g), from
    q' = 1/2 Tr[C (S T + T S)] <= 1/2 Tr C * 2 ||S|| ||T||, Tr C <= Tr D / (2 kappa_g), ||S|| <= ||T|| / (2 kappa_g).
    """
    _single_pair(system)
    _, D_act, H_act = _reference_ops(system, process_noise, H)
    A, C, K, T = _frozen(system, coupling, D_act, H_act)
    S = solve_continuous_lyapunov(A.conj().T, T)
    S = 0.5 * (S + S.conj().T)
    noise_term = float(0.5 * np.real(np.trace(D_act @ S @ S)))
    cov_term = float(np.real(np.trace(C @ S @ K @ S)))
    kappa_g = float(np.linalg.eigvalsh(K).min())
    rho_T = float(np.linalg.norm(T, 2))
    return {
        "q": float(0.5 * np.real(np.trace(T @ C))),
        "slope": noise_term + cov_term,
        "noise_term": noise_term,
        "covariance_term": cov_term,
        "slope_bound": rho_T ** 2 * float(np.real(np.trace(D_act))) / (4.0 * kappa_g ** 2),
        "kappa_g": kappa_g,
    }


def frozen_averaged_drift(system: ConstitutiveMemorySystem, z: float,
                          process_noise: Optional[ProcessNoise] = None, H: Optional[np.ndarray] = None) -> float:
    """F(z) = -U'(z) + g'(z) [q(C_inf(z)) - reference(z)], the drift with the covariance frozen at stationarity.

    The reference is the system's own centering. This is an adiabatic object: neither model A nor the engine
    moment model is required to follow it.
    """
    _single_pair(system)
    zz = np.array([float(z)])
    q_inf = stationary_coactivity(system, float(g_coupling(zz, system.alpha)[0]), process_noise, H)
    ref = float(system.reference_coactivity(zz)[0])
    return float(-well_prime(zz)[0] + g_prime(zz, system.alpha)[0] * (q_inf - ref))


def _hermitian_basis(r: int) -> List[np.ndarray]:
    basis: List[np.ndarray] = []
    for i in range(r):
        E = np.zeros((r, r), dtype=complex); E[i, i] = 1.0; basis.append(E)
    for i in range(r):
        for j in range(i + 1, r):
            E = np.zeros((r, r), dtype=complex); E[i, j] = E[j, i] = 1.0 / math.sqrt(2.0); basis.append(E)
            E = np.zeros((r, r), dtype=complex); E[i, j] = 1j / math.sqrt(2.0); E[j, i] = -1j / math.sqrt(2.0)
            basis.append(E)
    return basis


def coupled_moment_jacobian(k0: float, T: np.ndarray, H: np.ndarray, D: np.ndarray, alpha: float, z0: float,
                            centering: str, q_ref_fixed: float = 0.0) -> Dict[str, object]:
    """Exact Jacobian of the moment model B at (z0, C* = C_inf(z0), m = 0), on explicit matrices.

    Joint ODE (one pair, Hermitian C, ref per centering: 0, the constant q_ref_fixed, or q_bg(z)):
        C' = -A(z) C - C A(z)^H + D,       z' = -U'(z) + g'(z) [l(C) - ref(z)],   l(X) = 1/2 Tr(T X).
    With a = g'(z0), L X = A X + X A^H, gamma = -dz'/dz at fixed C:
        dC' = -L dC + a (T C* + C* T) dz,  dz' = a l(dC) - gamma dz,
        gamma = U''(z0) - g''(z0)[q(C*) - ref(z0)] + a ref'(z0),   ref' = a q' for stationary centering.
    (The mean block -A decouples at m = 0 because the force is quadratic in m.)

    Facts used:
      * spec(L) = {lambda_i(A) + conj lambda_j(A)} has real parts >= 2 lambda_min(K) > 0, so -L is Hurwitz.
      * Schur: det J = det(-L) (-gamma + a^2 q'), and -gamma + a^2 q' is F'(z0) of the frozen drift. At an
        equilibrium F'(z0) > 0 therefore forces a real positive eigenvalue. F'(z0) < 0 (e.g. -U'' = -2 under
        stationary centering) does NOT imply stability: a complex pair can cross (see the counterexample test).
      * Sufficient stability criterion (Lyapunov function |dC|_F^2/2 + w dz^2/2, <X, L X>_F = 2 Tr(K X^2)):
            gamma > a^2 ||T||_F ||T C* + C* T||_F / (4 lambda_min(K))   ==>  J Hurwitz.
    """
    T = np.asarray(T, dtype=complex)
    H = np.asarray(H, dtype=complex)
    D = np.asarray(D, dtype=complex)
    r = T.shape[0]
    if centering not in ("none", "fixed_background", "stationary_noise"):
        raise ValueError("unknown centering")

    def frozen(zz: float) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
        K = float(k0) * np.eye(r) - float(alpha) * math.tanh(zz) * T
        A = K + 1j * H
        C = solve_continuous_lyapunov(-A, -D)
        return A, 0.5 * (C + C.conj().T), K

    A, C0, K = frozen(z0)
    S = solve_continuous_lyapunov(A.conj().T, T)
    S = 0.5 * (S + S.conj().T)
    slope = float(0.5 * np.real(np.trace(D @ S @ S)) + np.real(np.trace(C0 @ S @ K @ S)))
    a = float(alpha) / math.cosh(z0) ** 2
    gpp = -2.0 * float(alpha) * math.tanh(z0) / math.cosh(z0) ** 2
    q0 = float(0.5 * np.real(np.trace(T @ C0)))
    ref = {"none": 0.0, "fixed_background": float(q_ref_fixed), "stationary_noise": q0}[centering]
    ref_prime = a * slope if centering == "stationary_noise" else 0.0
    gamma = (3.0 * z0 * z0 - 1.0) - gpp * (q0 - ref) + a * ref_prime

    basis = _hermitian_basis(r)

    def coords(X: np.ndarray) -> np.ndarray:
        return np.array([float(np.real(np.trace(E.conj().T @ X))) for E in basis])

    nC = len(basis)
    J = np.zeros((nC + 1, nC + 1))
    J[0, 0] = -gamma
    for k, E in enumerate(basis):
        J[0, 1 + k] = a * 0.5 * float(np.real(np.trace(T @ E)))
        J[1:, 1 + k] = coords(-(A @ E + E @ A.conj().T))
    J[1:, 0] = coords(a * (T @ C0 + C0 @ T))
    eig = np.linalg.eigvals(J)
    lam_K = float(np.linalg.eigvalsh(0.5 * (K + K.conj().T)).min())
    crit_rhs = a * a * float(np.linalg.norm(T)) * float(np.linalg.norm(T @ C0 + C0 @ T)) / (4.0 * lam_K)
    return {
        "jacobian": J,
        "eigenvalues": eig,
        "max_real_part": float(np.max(np.real(eig))),
        "fixed_point_residual_force": float(-(z0 ** 3 - z0) + a * (q0 - ref)),
        "adiabatic_slope": float(-gamma + a * a * slope),  # F'(z0) of the frozen averaged drift
        "z_block": float(-gamma),
        "gamma": float(gamma),
        "coactivity_slope": slope,
        "lambda_min_K": lam_K,
        "criterion_rhs": crit_rhs,
        # Sufficient only, and only meaningful at an equilibrium (residual force 0).
        "sufficient_stability_criterion": bool(gamma > crit_rhs),
    }


def moment_model_linearization(system: ConstitutiveMemorySystem, z0: float,
                               process_noise: Optional[ProcessNoise] = None, H: Optional[np.ndarray] = None
                               ) -> Dict[str, object]:
    """coupled_moment_jacobian on the system's native operators restricted to supp(G).

    The process noise and H are the run's (default: the declared stationary-noise reference). For stationary
    centering the reference is evaluated with that same (D, H), i.e. this is the matched case.
    """
    _single_pair(system)
    U, D_act, H_act = _reference_ops(system, process_noise, H)
    T = U.conj().T @ system.templates[0] @ U
    q_ref_fixed = float(system.reference_coactivity(np.array([float(z0)]))[0]) \
        if system.centering == "fixed_background" else 0.0
    _uniform_damping(system)
    return coupled_moment_jacobian(system.k0, T, H_act, D_act, system.alpha, float(z0), system.centering,
                                   q_ref_fixed)


# ----------------------------------------------------------------------
# Field preparations and the accessible subspace
# ----------------------------------------------------------------------


@dataclass(frozen=True)
class FieldPreparation:
    """Declared Gaussian law of the field at the start of a certified interval: alpha ~ (mean, P_cl).

    P_cl is the engine's real quadrature covariance of xi = sqrt 2 (Re alpha, Im alpha); P_cl = 0 is a
    deterministic field. The certificate is only as true as this declaration.
    """

    mean: np.ndarray
    P_cl: np.ndarray
    label: str

    @classmethod
    def vacuum(cls, n: int) -> "FieldPreparation":
        return cls(np.zeros(n, dtype=complex), np.zeros((2 * n, 2 * n)), "coherent vacuum (alpha = 0)")

    @classmethod
    def deterministic(cls, alpha: np.ndarray, label: str = "deterministic coherent field") -> "FieldPreparation":
        a = np.asarray(alpha, dtype=complex)
        return cls(a, np.zeros((2 * a.size, 2 * a.size)), label)

    @classmethod
    def from_system(cls, system: ConstitutiveMemorySystem, label: str) -> "FieldPreparation":
        return cls(system.mean.copy(), system.P_cl.copy(), label)


def accessible_subspace(system: ConstitutiveMemorySystem, process_noise: Optional[ProcessNoise],
                        H: Optional[np.ndarray], preparation: Optional[FieldPreparation],
                        tol: float = 1e-10) -> np.ndarray:
    """Orthonormal basis of the smallest subspace V that holds alpha for all time (model A, passive interval).

    V contains the initial field's support and range(D), and is closed under T and H, hence under every
    A(z) = k0 Pi - g(z) T + i H; so alpha_0 in V and dW in V give alpha_t in V for all t, whatever z does.
    Without a preparation the initial support is unknown and V = supp(G).
    """
    n = system.dim
    if preparation is None:
        return system._U_act
    seeds: List[np.ndarray] = []

    def add_real_range(M: np.ndarray) -> None:
        M = 0.5 * (M + M.T)
        w, v = np.linalg.eigh(M)
        scale = max(1.0, float(np.max(np.abs(w)))) if w.size else 1.0
        for k in np.nonzero(w > tol * scale)[0]:
            seeds.append(from_quadratures(v[:, k]))

    if process_noise is not None:
        add_real_range(system.resolve_process_diffusion(process_noise))
    add_real_range(np.asarray(preparation.P_cl, dtype=float))
    m = system.Pi @ np.asarray(preparation.mean, dtype=complex)
    if float(np.linalg.norm(m)) > tol:
        seeds.append(m)
    if not seeds:
        return np.zeros((n, 0), dtype=complex)
    gens = [system.templates[0], system._hermitian_on_support(H)]
    V = _orth(np.stack(seeds, axis=1), tol)
    while True:
        grown = _orth(np.concatenate([V] + [G @ V for G in gens], axis=1), tol)
        if grown.shape[1] == V.shape[1]:
            return grown
        V = grown


def _orth(M: np.ndarray, tol: float) -> np.ndarray:
    if M.shape[1] == 0:
        return M
    u, sv, _ = np.linalg.svd(M, full_matrices=False)
    keep = sv > tol * max(1.0, float(sv[0]))
    return u[:, keep]


# ----------------------------------------------------------------------
# Exact field-excursion bound for the coupled process (model A)
# ----------------------------------------------------------------------


def _initial_exponential_moment(prep: FieldPreparation, c: float) -> float:
    """E exp(c ||alpha_0||^2) = det(I - c P)^{-1/2} exp(c/2 mu^T (I - c P)^{-1} mu), mu = xi-mean; inf if c P >= I."""
    P = np.asarray(prep.P_cl, dtype=float)
    mu = to_quadratures(np.asarray(prep.mean, dtype=complex))
    M = np.eye(P.shape[0]) - c * P
    w = np.linalg.eigvalsh(0.5 * (M + M.T))
    if float(w.min()) <= 0.0:
        return math.inf
    quad = float(mu @ np.linalg.solve(M, mu))
    expo = 0.5 * c * quad - 0.5 * float(np.sum(np.log(w)))
    return float(math.exp(expo)) if expo < 700.0 else math.inf


def field_excursion_bound(level: float, horizon: float, kappa: float, D_real: np.ndarray,
                          preparation: FieldPreparation, n_grid: int = 400) -> Dict[str, object]:
    """P(sup_{t <= horizon} ||alpha_t||^2 >= level) for model A, from V = exp(c ||alpha||^2).

    With d = ||D_r||_op, t_D = Tr(D_r) / 2 (= Tr D for circular noise), K(z) >= kappa:
        L V <= c V [t_D - (2 kappa - c d) ||alpha||^2] <= lam(c),
        lam(c) = c t_D                                  if c t_D <= 2 kappa - c d,
               = (2 kappa - c d) exp(c t_D / (2 kappa - c d) - 1)   otherwise,
    so P <= (M0(c) + horizon lam(c)) exp(-c level) for every 0 < c < 2 kappa / d with M0(c) finite.
    c = kappa / d gives the attachment's (M0 + kappa T e^{r_D - 1}) e^{-kappa L / d}; the minimum over c is
    never worse. With d = 0, ||alpha||^2 is nonincreasing, so the event is {||alpha_0||^2 >= level}.
    """
    out: Dict[str, object] = {"level": float(level), "c": None, "M0": None, "bound_at_kappa_over_d": None}
    if not (level > 0.0) or not math.isfinite(level):
        out.update(bound=1.0, status="uninformative", reason="nonpositive level")
        return out
    D_r = 0.5 * (np.asarray(D_real, dtype=float) + np.asarray(D_real, dtype=float).T)
    d = float(np.linalg.eigvalsh(D_r).max()) if D_r.size else 0.0
    t_D = 0.5 * float(np.trace(D_r))
    P = np.asarray(preparation.P_cl, dtype=float)
    lam_P = float(np.linalg.eigvalsh(0.5 * (P + P.T)).max()) if P.size else 0.0
    deterministic = lam_P <= 0.0
    E0 = float(np.real(np.vdot(preparation.mean, preparation.mean)))

    if d <= 0.0:
        if deterministic:
            b = 1.0 if E0 >= level else 0.0
            out.update(bound=b, status="exact", reason="no noise: ||alpha||^2 nonincreasing from a known field")
            return out
        cs = (1.0 / lam_P) * np.linspace(0.0, 1.0, n_grid + 2)[1:-1]
        vals = [_initial_exponential_moment(preparation, c) * math.exp(-c * level) for c in cs]
        k = int(np.argmin(vals))
        out.update(bound=min(1.0, float(vals[k])), c=float(cs[k]),
                   M0=_initial_exponential_moment(preparation, float(cs[k])), status="bounded",
                   reason="no noise: Chernoff bound on ||alpha_0||^2")
        return out

    c_hi = 2.0 * kappa / d
    if not deterministic:
        c_hi = min(c_hi, 1.0 / lam_P)
    cs = c_hi * np.linspace(0.0, 1.0, n_grid + 2)[1:-1]

    def lam(c: float) -> float:
        beta = 2.0 * kappa - c * d
        if c * t_D <= beta:
            return c * t_D
        expo = c * t_D / beta - 1.0
        return beta * math.exp(expo) if expo < 700.0 else math.inf

    best = (math.inf, None, None)
    for c in cs:
        M0 = _initial_exponential_moment(preparation, float(c))
        if not math.isfinite(M0):
            continue
        lc = lam(float(c))
        if not math.isfinite(lc):
            continue
        val = (M0 + horizon * lc) * math.exp(-float(c) * level)
        if val < best[0]:
            best = (val, float(c), M0)
    c_std = kappa / d
    M0_std = _initial_exponential_moment(preparation, c_std) if (deterministic or c_std * lam_P < 1.0) else math.inf
    if math.isfinite(M0_std):
        out["bound_at_kappa_over_d"] = min(1.0, (M0_std + horizon * lam(c_std)) * math.exp(-c_std * level))
    if best[1] is None:
        out.update(bound=1.0, status="initial_moment_unavailable",
                   reason="no admissible c gives a finite initial exponential moment")
        return out
    out.update(bound=min(1.0, best[0]), c=best[1], M0=best[2], status="bounded", reason="")
    return out


# ----------------------------------------------------------------------
# Retention certificates (model A, passive interval, one pair)
# ----------------------------------------------------------------------


@dataclass
class DirectionCertificate:
    direction: str  # "write" (from z0 < 0 to z = 0) or "erase" (from z0 > 0 to z = 0)
    # bounded | exact | pathwise_impossible | uninformative | initial_moment_unavailable
    # | deterministic_switch | deterministic_no_switch (empty field subspace: the reference-only ODE decides)
    status: str
    probability_bound: float
    informative: bool
    threshold: Optional[float] = None  # L: required sup ||alpha||^2
    crossing_x: Optional[float] = None
    numerator: Optional[float] = None
    accessible_sign_bound: Optional[float] = None  # s_+ (write) or s_- (erase) on the accessible subspace
    reference_at_crossing: Optional[float] = None  # sgn(alpha) * q_ref(-+x)
    exponential_rate_c: Optional[float] = None
    initial_moment: Optional[float] = None
    reason: str = ""


@dataclass
class RetentionCertificate:
    horizon: float
    centering: str
    kappa: float
    noise_op_norm: float
    noise_trace_ratio: Optional[float]
    accessible_dim: int
    preparation: str
    write: DirectionCertificate
    erase: DirectionCertificate
    assumptions: Tuple[str, ...] = field(default_factory=tuple)

    def as_dict(self) -> Dict[str, object]:
        def d(c: DirectionCertificate) -> Dict[str, object]:
            return dict(c.__dict__)
        return {"horizon": self.horizon, "centering": self.centering, "kappa": self.kappa,
                "noise_op_norm": self.noise_op_norm, "noise_trace_ratio": self.noise_trace_ratio,
                "accessible_dim": self.accessible_dim, "preparation": self.preparation,
                "write": d(self.write), "erase": d(self.erase), "assumptions": list(self.assumptions)}


def _reference_only_outcome(system: ConstitutiveMemorySystem, name: str, z0: float, horizon: float
                            ) -> "DirectionCertificate":
    """Exact outcome when the accessible field subspace is empty (alpha = 0 for all t, no noise).

    z then obeys the autonomous scalar ODE z' = f(z) = constitutive_force(z, R = 0) = -U'(z) - g'(z) q_ref(z),
    so the event is deterministic. Exact negative: if f(z_k) points away from 0 (or vanishes) at some z_k between
    z0 and 0 inclusive, the path can never pass z_k (crossing needs f(z_k) toward 0; a zero of f is an equilibrium
    that uniqueness forbids reaching in finite time). Otherwise the ODE is integrated to the horizon with an event
    at z = 0 (rtol 1e-10): a numerical integration, reported as such.
    """
    from scipy.integrate import solve_ivp

    toward = 1.0 if name == "write" else -1.0

    def f(zv: float) -> float:
        return float(system.constitutive_force(np.array([zv]), np.zeros((system.dim, system.dim)))[0])

    grid = np.linspace(float(z0), 0.0, 801)
    for zk in grid:
        if toward * f(float(zk)) <= 0.0:
            return DirectionCertificate(
                name, "deterministic_no_switch", 0.0, True, accessible_sign_bound=0.0,
                reason=f"field identically 0; the reference-only force f(z) = -U' - g' q_ref does not point toward "
                       f"0 at z = {float(zk):.4f}, which the path therefore cannot pass")
    if horizon == 0.0:
        return DirectionCertificate(name, "deterministic_no_switch", 0.0, True, accessible_sign_bound=0.0,
                                    reason="zero horizon")

    def event(_t: float, y: np.ndarray) -> float:
        return float(y[0])

    event.terminal = True  # type: ignore[attr-defined]
    sol = solve_ivp(lambda _t, y: [f(float(y[0]))], (0.0, float(horizon)), [float(z0)], events=event,
                    rtol=1e-10, atol=1e-12)
    if sol.t_events[0].size > 0:
        t_hit = float(sol.t_events[0][0])
        return DirectionCertificate(
            name, "deterministic_switch", 1.0, True, accessible_sign_bound=0.0,
            reason=f"field identically 0, yet the reference-only force f(z) = -U' - g' q_ref drives z to 0 at "
                   f"t = {t_hit:.6g} (numerical ODE, rtol 1e-10): the reference alone {name}s the memory")
    return DirectionCertificate(name, "deterministic_no_switch", 0.0, True, accessible_sign_bound=0.0,
                                reason="field identically 0; the reference-only ODE does not reach 0 by the horizon "
                                       "(numerical ODE, rtol 1e-10)")


def retention_certificate(system: ConstitutiveMemorySystem, horizon: float, *,
                          preparation: Optional[FieldPreparation], process_noise: Optional[ProcessNoise],
                          H: Optional[np.ndarray] = None, z0_write: float = -1.0, z0_erase: float = 1.0,
                          n_crossing: int = 96) -> RetentionCertificate:
    """Finite-horizon bounds on z reaching 0 for the sample-forced memory (model A), per initial well.

    Necessary condition (exact, pathwise): a C^1 path from z0 <= -x to 0 has a last time sigma before reaching 0
    with z(sigma) = -x; there z'(sigma) >= 0, where
        z' = -x (1 - x^2) + a sech^2(x) [Q~ - beta(-x)],  Q~ = sgn(alpha) alpha^H B alpha,  beta = sgn(alpha) q_ref,
    so Q~ >= beta(-x) + rho(x)/a there; with Q~ <= s_+ ||alpha||^2 on the accessible subspace this needs
    sup ||alpha||^2 >= L_w(x) = (rho(x)/a + beta(-x)) / s_+. Erasure: L_e(x) = (rho(x)/a - beta(x)) / s_-.
    Every x in (0, min(1, |z0|)] is valid; the best on a grid is used. The reference is evaluated at the
    crossing point, so a state-dependent q_bg gets its own thresholds. Then field_excursion_bound.
    """
    _single_pair(system)
    _uniform_damping(system)
    if horizon < 0.0 or not math.isfinite(horizon):
        raise ValueError("horizon must be finite and nonnegative")
    D_r = (np.zeros((2 * system.dim, 2 * system.dim)) if process_noise is None
           else system.resolve_process_diffusion(process_noise))
    d = float(np.linalg.eigvalsh(D_r).max())
    r_D = (0.5 * float(np.trace(D_r)) / d) if d > 0.0 else None
    V = accessible_subspace(system, process_noise, H, preparation)
    a = abs(system.alpha)
    sgn = 1.0 if system.alpha >= 0.0 else -1.0
    if V.shape[1] > 0:
        Bt = sgn * 0.5 * (V.conj().T @ system.templates[0] @ V)
        ev = np.linalg.eigvalsh(0.5 * (Bt + Bt.conj().T))
        s_plus, s_minus = max(float(ev.max()), 0.0), max(-float(ev.min()), 0.0)
    else:
        s_plus = s_minus = 0.0
    tol_s = 1e-12

    assumptions = (
        "model A: z' = -U'(z) + g'(z) [alpha^H B alpha - q_ref(z)] driven by the realized field, with this "
        f"system's centering ({system.centering}); not the engine's moment-driven controller (B/C)",
        "passive interval: d alpha = -(K(z) + i H) alpha dt + dW with the declared additive noise; no coherent "
        "drives, clamps, probes, port taps, or re-preparations during [0, horizon]",
        f"uniform stability K(z) >= kappa Pi, kappa = {system.kappa:.6g} (k0 - |alpha| (1 + |gamma|))",
        "initial field law = the declared preparation; z(0) <= -x for write, z(0) >= x for erase",
        "event bounded: z reaches 0 by the horizon (necessary for a sign change); one bound per initial well",
        f"model identity: a_realization = {system.telemetry.a_realization}, state dim = {system.dim} "
        "(the certificate covers this model only)",
    )

    def direction(name: str, z0: float) -> DirectionCertificate:
        s = s_plus if name == "write" else s_minus
        if a == 0.0:
            return DirectionCertificate(name, "pathwise_impossible", 0.0, True, accessible_sign_bound=s,
                                        reason="zero coupling: z' = z - z^3 never crosses 0")
        if (name == "write" and z0 >= 0.0) or (name == "erase" and z0 <= 0.0):
            raise ValueError(f"{name} certificate needs z0 on the {'negative' if name == 'write' else 'positive'} side")
        if V.shape[1] == 0:
            # The field is identically 0 for all t, but the reference still acts: z' = -U'(z) - g'(z) q_ref(z).
            return _reference_only_outcome(system, name, z0, horizon)
        x_max = min(1.0, abs(z0))
        xs = list(np.linspace(0.0, x_max, n_crossing + 1)[1:-1]) if x_max == 1.0 else \
            list(np.linspace(0.0, x_max, n_crossing + 1)[1:])
        if X_STAR <= x_max:
            xs.append(X_STAR)
        best: Optional[Tuple[float, float, float, float]] = None  # (score, x, numerator, beta)
        for x in xs:
            zc = -x if name == "write" else x
            beta = sgn * float(system.reference_coactivity(np.array([zc]))[0])
            num = restoring_profile(x) / a + (beta if name == "write" else -beta)
            score = num / s if s > tol_s else num
            if best is None or score > best[0]:
                best = (score, x, num, beta)
        assert best is not None
        score, x, num, beta = best
        base = dict(crossing_x=float(x), numerator=float(num), accessible_sign_bound=s, reference_at_crossing=beta)
        if num <= 0.0:
            return DirectionCertificate(name, "uninformative", 1.0, False, reason="nonpositive threshold numerator",
                                        **base)
        if s <= tol_s:
            # Valid only because num > 0 was checked first: Q~ cannot reach the required sign on V (V nonempty).
            return DirectionCertificate(name, "pathwise_impossible", 0.0, True,
                                        reason="the accessible coactivity never has the needed sign, and the "
                                               "threshold numerator is positive", **base)
        L = num / s
        if preparation is None:
            return DirectionCertificate(name, "initial_moment_unavailable", 1.0, False, threshold=L,
                                        reason="no declared initial field law", **base)
        res = field_excursion_bound(L, horizon, system.kappa, D_r, preparation)
        b = float(res["bound"])
        status = str(res["status"])
        informative = b < 1.0
        if not informative and status in ("bounded", "exact"):
            status = "uninformative"
        return DirectionCertificate(name, status, b, informative, threshold=L, exponential_rate_c=res["c"],
                                    initial_moment=res["M0"], reason=str(res["reason"]), **base)

    return RetentionCertificate(
        horizon=float(horizon), centering=system.centering, kappa=system.kappa, noise_op_norm=d,
        noise_trace_ratio=r_D, accessible_dim=int(V.shape[1]),
        preparation=preparation.label if preparation is not None else "undeclared",
        write=direction("write", z0_write), erase=direction("erase", z0_erase), assumptions=assumptions)


# ----------------------------------------------------------------------
# Model A: a sample path of the field and its constitutive state, on native operators
# ----------------------------------------------------------------------


class MicroscopicMemoryPath:
    """Sample path of model A on a ConstitutiveMemorySystem's native operators (the system is not modified).

    Field: exact frozen-generator Gaussian step (ObeliskSystem.van_loan_step) at the predictor midpoint, as in
    ConstitutiveMemorySystem.step; z: Heun on z' = constitutive_force(z, alpha alpha^H), i.e. the same force law
    and centering as the engine, evaluated on the realized field instead of the moment R.
    """

    def __init__(self, system: ConstitutiveMemorySystem, alpha0: np.ndarray, z0: float,
                 rng: Optional[np.random.Generator] = None) -> None:
        _single_pair(system)
        self.system = system
        self.alpha = system.Pi @ np.asarray(alpha0, dtype=complex)
        self.z = np.array([float(z0)])
        self.rng = rng if rng is not None else np.random.default_rng()
        self.time = 0.0
        self.z_min = float(z0)
        self.z_max = float(z0)
        self.sup_energy = self.energy
        self.first_zero_time: Optional[float] = None
        self.interventions: List[Dict[str, object]] = []

    @property
    def energy(self) -> float:
        return float(np.real(np.vdot(self.alpha, self.alpha)))

    def coactivity(self) -> float:
        be, bf = self.system.ports[0]
        return float(np.real(np.vdot(be, self.alpha) * np.conj(np.vdot(bf, self.alpha))))

    def _force(self, z: np.ndarray, alpha: np.ndarray) -> np.ndarray:
        return self.system.constitutive_force(z, np.outer(alpha, alpha.conj()))

    def _noise_factor(self, Q: np.ndarray) -> np.ndarray:
        w, v = np.linalg.eigh(0.5 * (Q + Q.T))
        return v * np.sqrt(np.clip(w, 0.0, None))[None, :]

    def step(self, dt: float, H: Optional[np.ndarray] = None, process_noise: Optional[ProcessNoise] = None,
             normals: Optional[Sequence[np.ndarray]] = None) -> None:
        """One step. ``normals``: k standard-normal 2n-vectors; the field noise over dt is then assembled from k
        exact frozen sub-steps (for pathwise-coupled step-size checks). Default k = 1, freshly drawn."""
        s = self.system
        z0 = self.z.copy()
        f0 = self._force(z0, self.alpha)
        z_pred = z0 + dt * f0
        gen = s._drift_generator(0.5 * (z0 + z_pred), H)
        k = 1 if normals is None else len(normals)
        X_sub, Q_sub = s.van_loan_step(gen, dt / k, process_noise=process_noise)
        Lf = self._noise_factor(Q_sub)
        a = self.alpha
        for j in range(k):
            w = self.rng.standard_normal(2 * s.dim) if normals is None else np.asarray(normals[j], dtype=float)
            a = X_sub @ a + from_quadratures(Lf @ w)
        self.alpha = s.Pi @ a
        f1 = self._force(z_pred, self.alpha)
        self.z = z0 + 0.5 * dt * (f0 + f1)
        self.time += dt
        self._track(z0)

    def _track(self, z_prev: np.ndarray) -> None:
        zf = float(self.z[0])
        self.z_min = min(self.z_min, zf)
        self.z_max = max(self.z_max, zf)
        self.sup_energy = max(self.sup_energy, self.energy)
        if self.first_zero_time is None and (zf == 0.0 or np.sign(zf) != np.sign(float(z_prev[0]))):
            self.first_zero_time = self.time

    def evolve_for(self, duration: float, dt: float, H: Optional[np.ndarray] = None,
                   process_noise: Optional[ProcessNoise] = None, clamp: Optional[np.ndarray] = None) -> None:
        n_steps = max(1, int(round(float(duration) / float(dt))))
        if clamp is not None:
            self.clamp_ports(clamp)
        for _ in range(n_steps):
            self.step(dt, H=H, process_noise=process_noise)
            if clamp is not None:
                self.clamp_ports(clamp)

    def drive(self, f: np.ndarray) -> None:
        """Coherent displacement of the realized field (an intervention, like ConstitutiveMemorySystem.drive)."""
        self.alpha = self.alpha + self.system.Pi @ np.asarray(f, dtype=complex)

    def clamp_ports(self, targets: np.ndarray) -> None:
        """Ideal clamp (E8) on the realized field: minimal displacement setting (b_e^H alpha, b_f^H alpha)."""
        be, bf = self.system.ports[0]
        Bm = np.stack([be, bf], axis=1)
        want = np.asarray(targets, dtype=complex).reshape(2)
        coef = np.linalg.solve(Bm.conj().T @ Bm, want - Bm.conj().T @ self.alpha)
        self.alpha = self.alpha + Bm @ coef

    def reprepare(self, alpha: np.ndarray, label: str) -> None:
        """Declared field re-preparation of the realized field; z is kept and the intervention is logged."""
        before = self.alpha.copy()
        self.alpha = self.system.Pi @ np.asarray(alpha, dtype=complex)
        self.interventions.append({"label": label, "time": self.time, "z": float(self.z[0]),
                                   "field_change": float(np.linalg.norm(self.alpha - before))})

    def reset_tracking(self) -> None:
        self.z_min = self.z_max = float(self.z[0])
        self.sup_energy = self.energy
        self.first_zero_time = None


def sample_preparation(system: ConstitutiveMemorySystem, prep: FieldPreparation,
                       rng: np.random.Generator) -> np.ndarray:
    """Draw alpha from a declared Gaussian preparation (mean, P_cl)."""
    P = np.asarray(prep.P_cl, dtype=float)
    w, v = np.linalg.eigh(0.5 * (P + P.T))
    xi = to_quadratures(np.asarray(prep.mean, dtype=complex)) + v @ (np.sqrt(np.clip(w, 0.0, None))
                                                                     * rng.standard_normal(P.shape[0]))
    return system.Pi @ from_quadratures(xi)
