"""Candidate constitutive-memory layer on ObeliskSystem (N1 of mediated-relations Part 3).

Status: candidate-model. Not canon. This realizes candidate N1 of
theory/dynamics/mediated-relations-and-reflection-memory.md Part 3 (§3.4, handoff table §6).
The signed-area write dz = (κ/2)(a db − b da) and the involution count m_min = rank(I − Q²)
are stated there (§3.4, Theorem R1). This file implements N1's coactivity gradient, not that
two-form. Every modeling assumption keeps its E-label there:

* State (E1, interpretation II of §3.1): complete state X = (m, P_cl; z). The Gaussian coherent
  mixture (m, P_cl) is ObeliskSystem's paired field; z = (z_p) holds one constitutive scalar per declared
  native pair p = (e, f), outside the paired field. The admissible cell space is unchanged.
* Ports (§3.4): by default both write and read use native ports b_e = S e_e / |S e_e| (ObeliskSystem.native_port),
  never the normalized whitened cell_port. Native overlap gamma_p = b_e^H b_f (real for real profiles).
  port_basis="effect" uses the unnormalized R-037 Parseval vectors Pi e_e instead (see PORT_BASES); transfers that
  would change the vectors a memory was written on are refused unless declared (_check_relationship_transfer).
* Potential (§3.4): F(R, z) = 1/2 Tr[R K(z)] + sum_p U(z_p) with R = m m^H + C (the engine's R),
  K(z) = k0 Pi - sum_p g(z_p) T_p, T_p = b_e b_f^H + b_f b_e^H, g = alpha tanh, U(z) = (z^2 - 1)^2 / 4.
  The constitutive law is the gradient z_p' = -dF/dz_p = -U'(z_p) + g'(z_p) Re(b_e^H R b_f).
* Closure (E4): one common z is driven by the field moment R. Read as its own model (z a deterministic,
  observation-adapted controller), the Gaussian (m, P_cl) given that known z is exact. Read as the average
  of a sample-path memory driven by the realized coactivity alpha^H B alpha, it is exact only for a known
  coherent field (P_cl = 0) or z independent of the field fluctuations, and otherwise a declared moment
  approximation (E[g(z) a a^H] != g(E z) E[a a^H] in general). theory/dynamics/noisy-memory-contract.md §1.
* Passive evolution (E5) combined with the engine's Hamiltonian: m' = -(K(z) + i H) m, so each coherent
  amplitude maps linearly and P_cl -> L_r P_cl L_r^T. Stability used (holds for every Hermitian H):
  K(z) >= kappa Pi with kappa = k0 - |alpha| sum_p (1 + |gamma_p|) > 0 (N1.1; |g| <= |alpha| and T_p has
  eigenvalues gamma_p +- 1), hence
  d Tr R / dt = -2 Tr(K R) <= -2 kappa Tr R: the field contracts at rate >= kappa whatever H is, and z
  is driven by a force bounded by alpha Tr R(t). F is a Lyapunov function only when H = 0 (or [H, K] = 0);
  with H != 0 the term 1/2 Tr(i[H, K] R) is sign-indefinite, so that guarantee is not used.
* Controls (E8): the ideal clamp holds the native port amplitudes by coherent displacement writes
  (ObeliskSystem.coherent_write) after every step; the reset is a displacement to the declared
  reference mean. Nothing assigns z: it moves only through the common-potential gradient.

The read (§3.6, "native route available now"): a phase-locked coherent_write of the dual probe
f = eps (b_e - gamma b_f) / (1 - gamma^2) (b_e^H f = eps, b_f^H f = 0), passive evolution for t_read, then
phase-locked homodyne passive_port_observe on b_f at phase 0 with retained power zeta.

Centering of the learning statistic (theory/dynamics/noisy-memory-contract.md):
  "none"             (default)       z' = -U'(z) + g'(z) q(R),            q(X) = Re(b_e^H X b_f);
  "fixed_background" (R_bg given)    z' = -U'(z) + g'(z) [q(R) - q(R_bg)],  F_ref = 1/2 Tr[(R - R_bg) K] + U;
  "stationary_noise" (noise_reference given, one pair only)
                                     z' = -U'(z) + g'(z) [q(R) - q_bg(z)],  q_bg(z) = 1/2 Tr[T C_inf(z)],
  where C_inf(z) solves A_z C + C A_z^H = D on supp(G), A_z = K(z) + i H_ref, for the declared noise-only
  (D, H_ref). Its common potential is F_c = 1/2 Tr[R K(z)] + U(z) + Psi(z), Psi' = g' q_bg, i.e.
  Psi(z) = int_{g(-1)}^{g(z)} q(C_inf at coupling u) du. Substituting C_inf(z) into 1/2 Tr[(R - C) K] does NOT
  give this force: stationarity gives Tr[C_inf(z) K(z)] = Tr(D) / 2 for every z, so that subtraction is a
  constant and its full z-derivative leaves the uncentered force unchanged.
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np

from scipy.linalg import solve_continuous_lyapunov

from engine.coherent_bridge.obelisk_system import ObeliskSystem, ProcessNoise, complex_covariance
from engine.coherent_bridge.smooth_profiles import SmoothCell

BARRIER_FORCE = 2.0 / (3.0 * math.sqrt(3.0))  # max of z - z^3 on [0, 1], at z = 1/sqrt(3)
CENTERINGS = ("none", "fixed_background", "stationary_noise")
# Which vectors u_e a memory's pair is built from (theory/lenses/l2-l3-realization-audit.md §1). The write is
# silent exactly when the activity u_e^H R u_e of either endpoint is zero (Lemma S), for that u and no other.
#   "native" (default): u_e = b_e, the cell's own normalized footprint phi_e / ||phi_e||. Activity = native
#                       intensity b_e^H R b_e. Place-intrinsic: unchanged by other cells and by cell weights.
#   "effect":           u_e = Pi e_e, the unnormalized Parseval vector of the R-037 effect E_e = u_e u_e^H, so the
#                       activity is exactly Tr(R E_e) with the declared effect weight Tr E_e = Pi_ee kept
#                       (cell_port() would normalize it away). Layout-relative: other cells and weights move it.
PORT_BASES = ("native", "effect")


def resolve_port_basis(port_basis: Optional[str], reference: object) -> Tuple[str, bool]:
    """The one resolution rule for a memory's port basis; returns (resolved basis, declared).

    An explicit declaration always wins. Undeclared, the apex configuration (a new configuration claiming R-037
    silence, i.e. ``reference`` is not None) uses the unnormalized effect vectors; the legacy cell-span
    configuration keeps its historical native default. ConstitutiveMemorySystem and ConstitutivePortTrainer both
    call this, so fit geometry and replay cannot drift apart.
    """
    declared = port_basis is not None
    resolved = port_basis if declared else ("effect" if reference is not None else "native")
    if resolved not in PORT_BASES:
        raise ValueError(f"port_basis must be one of {PORT_BASES}")
    return resolved, declared


RELATIONSHIP_TOL = 1e-8
_GL_NODES, _GL_WEIGHTS = np.polynomial.legendre.leggauss(32)  # Psi(z) quadrature in the coupling u


@dataclass(frozen=True)
class NativePair:
    """A declared unordered pair of native ports (cells e and f)."""

    e: int
    f: int


def g_coupling(z: np.ndarray, alpha: float) -> np.ndarray:
    return alpha * np.tanh(z)


def g_prime(z: np.ndarray, alpha: float) -> np.ndarray:
    return alpha / np.cosh(z) ** 2


def well(z: np.ndarray) -> np.ndarray:
    """Double well U(z) = (z^2 - 1)^2 / 4; barrier U(0) - U(+-1) = 1/4."""
    return 0.25 * (z * z - 1.0) ** 2


def well_prime(z: np.ndarray) -> np.ndarray:
    return z ** 3 - z


def loop_product_force(z: np.ndarray, gamma: float) -> np.ndarray:
    """Quiet force γ sech²(z_i) tanh(z_j) tanh(z_k) on a triangle. Zero unless there are three memories."""
    zz = np.asarray(z, dtype=float)
    out = np.zeros(zz.shape, dtype=float)
    if gamma == 0.0 or zz.shape != (3,):
        return out
    th = np.tanh(zz)
    sech2 = 1.0 / np.cosh(zz) ** 2
    out[0] = gamma * sech2[0] * th[1] * th[2]
    out[1] = gamma * sech2[1] * th[2] * th[0]
    out[2] = gamma * sech2[2] * th[0] * th[1]
    return out


def loop_product_potential(z: np.ndarray, gamma: float) -> float:
    """−γ tanh z12 tanh z23 tanh z31. Zero unless there are three memories."""
    zz = np.asarray(z, dtype=float)
    if gamma == 0.0 or zz.shape != (3,):
        return 0.0
    return -float(gamma) * float(np.prod(np.tanh(zz)))


def closed_form_read(gamma: float, k0: float, g: float, eps: float, t: float, zeta: float) -> float:
    """Mathematical prediction (frozen z, H = 0, Theorem S2): mean homodyne reading on b_f.

    q_f(t) = eps e^{-k0 t} e^{gamma s} sinh s with s = g t, and y = sqrt(2 (1 - zeta)) q_f(t).
    """
    s = g * t
    return math.sqrt(2.0 * (1.0 - zeta)) * eps * math.exp(-k0 * t) * math.exp(gamma * s) * math.sinh(s)


def sequence_error(separation: float, sd: float) -> float:
    """Error of the midpoint test between two Gaussian sums whose means differ by ``separation``.

    Each sum has standard deviation ``sd``; the error is Phi(-|separation| / (2 sd)).
    """
    return 0.5 * math.erfc((abs(separation) / (2.0 * sd)) / math.sqrt(2.0))


def retention_floor(alpha: float, field_trace_bound: float) -> Optional[float]:
    """Mathematical prediction: a uniform-in-time retention floor for the written well.

    If the coactivity force obeys |g'(z) Re(b_e^H R b_f)| <= alpha Tr R(t) <= Fbar := alpha * bound for all
    t, and Fbar < 2/(3 sqrt 3), let z_lo in (0, 1/sqrt 3) solve z - z^3 = Fbar. Then z(0) >= z_lo implies
    z(t) >= z_lo for all t (at z = z_lo, z' >= z_lo - z_lo^3 - Fbar = 0), for any number of reads.
    Returns z_lo, or None when the bound gives no guarantee.
    """
    fbar = abs(alpha) * field_trace_bound
    if fbar >= BARRIER_FORCE:
        return None
    lo, hi = 0.0, 1.0 / math.sqrt(3.0)
    for _ in range(200):
        mid = 0.5 * (lo + hi)
        if mid - mid ** 3 < fbar:
            lo = mid
        else:
            hi = mid
    return hi


class ConstitutiveMemorySystem(ObeliskSystem):
    """ObeliskSystem plus a retained constitutive state z on declared native pairs (candidate N1)."""

    def __init__(
        self,
        axiom: str,
        cells: Sequence[SmoothCell],
        pairs: Sequence[Tuple[int, int]],
        k0: float = 1.6,
        alpha: Optional[float] = None,
        z0: float = -1.0,
        R_bg: Optional[np.ndarray] = None,
        noise_reference: Optional[ProcessNoise] = None,
        reference_H: Optional[np.ndarray] = None,
        port_basis: Optional[str] = None,
        memory_coupling: Optional[float] = None,
        k_perp: Optional[float] = None,
        loop_coupling: float = 0.0,
        **kwargs,
    ) -> None:
        """``R_bg`` selects fixed-background centering; ``noise_reference`` (with the Hamiltonian
        ``reference_H`` it is paired with, None meaning H = 0) selects stationary-noise centering.
        At most one may be given; with neither, the learning statistic is uncentered (the default).
        ``port_basis`` declares which activity the pair's write is aligned with (PORT_BASES).
        ``memory_coupling`` is the constitutive coupling amplitude a in g(z) = a tanh z (historical name
        ``alpha``; it is NOT the apex reference parameter ``ApexReference.apex_alpha``). Default 1.0.
        ``loop_coupling`` is γ in −γ tanh z12 tanh z23 tanh z31. It requires exactly three pairs.
        Zero leaves every pair an independent well.
        ``k_perp`` is the damping on the interior-only directions of the apex realization:
        K(z) = J K_cell(z) J^T + k_perp (Pi - P_c), so K >= min(kappa, k_perp) on the whole support. Default k0
        (then K(z) = k0 Pi - sum g T_p, the same formula as the legacy engine, where Pi = P_c).
        """
        if alpha is not None and memory_coupling is not None and float(alpha) != float(memory_coupling):
            raise ValueError("give the constitutive coupling once: memory_coupling (alpha is its legacy name)")
        coupling = 1.0 if (alpha is None and memory_coupling is None) else float(
            memory_coupling if memory_coupling is not None else alpha)
        # Memory basis: see resolve_port_basis (shared with ConstitutivePortTrainer).
        port_basis, self.port_basis_declared = resolve_port_basis(port_basis, kwargs.get("reference"))
        if R_bg is not None and noise_reference is not None:
            raise ValueError("choose one centering: R_bg (fixed background) or noise_reference (stationary noise)")
        if reference_H is not None and noise_reference is None:
            raise ValueError("reference_H is only used with noise_reference")
        super().__init__(axiom, cells, **kwargs)
        if len(pairs) == 0:
            raise ValueError("declare at least one native pair")
        self.pairs: Tuple[NativePair, ...] = tuple(NativePair(int(e), int(f)) for e, f in pairs)
        for p in self.pairs:
            if p.e == p.f:
                raise ValueError("a native pair needs two distinct cells")
        self.k0 = float(k0)
        self.memory_coupling = coupling
        self.loop_coupling = float(loop_coupling)
        if not math.isfinite(self.loop_coupling):
            raise ValueError("loop_coupling must be finite")
        if self.loop_coupling != 0.0 and len(self.pairs) != 3:
            raise ValueError("loop_coupling acts on exactly three relationship memories")
        self.k_perp = self.k0 if k_perp is None else float(k_perp)
        if not (math.isfinite(self.k_perp) and self.k_perp > 0.0):
            raise ValueError("k_perp must be a finite positive damping rate")
        self.port_basis: str = port_basis
        self.ports: List[Tuple[np.ndarray, np.ndarray]] = [
            (self.port_vector(p.e), self.port_vector(p.f)) for p in self.pairs
        ]
        self.gammas = np.array([float(np.real(np.vdot(be, bf))) for be, bf in self.ports])
        self.templates = [np.outer(be, bf.conj()) + np.outer(bf, be.conj()) for be, bf in self.ports]
        # ||T_p|| <= |u_e| |u_f| + |gamma_p| (T_p's eigenvalues are Re gamma +- sqrt(|u_e|^2|u_f|^2 - Im(gamma)^2)).
        if port_basis == "native":
            self.port_norms = np.ones((len(self.pairs), 2))
            self.kappa = self.k0 - abs(self.alpha) * float(np.sum(1.0 + np.abs(self.gammas)))
        else:
            self.port_norms = np.array([[np.linalg.norm(be), np.linalg.norm(bf)] for be, bf in self.ports])
            bound = self.port_norms[:, 0] * self.port_norms[:, 1] + np.abs(self.gammas)
            self.kappa = self.k0 - abs(self.alpha) * float(np.sum(bound))
        if self.kappa <= 0.0:
            raise ValueError(
                f"stability needs k0 > |alpha| * sum(|u_e||u_f| + |gamma|) (N1.1); kappa = {self.kappa:.4f}")
        # Damping floor on the whole support: K(z) is block-diagonal (cell block, interior block k_perp I).
        self.kappa_full = min(self.kappa, self.k_perp) if self.n_interior else self.kappa
        # Declared re-attachments of z to a different relationship (transfers that changed the measurement).
        self.reattachments: List[Dict[str, object]] = []
        self.last_transfer_relationship: Optional[Dict[str, object]] = None
        self.R_bg: Optional[np.ndarray] = self._validate_r_bg(R_bg)
        # Stationary-noise reference (opt-in). Set by set_noise_reference; never inferred from the run.
        self.noise_reference: Optional[ProcessNoise] = None
        self.reference_H: Optional[np.ndarray] = None
        self._ref_D_real: Optional[np.ndarray] = None
        self._ref_D_act: Optional[np.ndarray] = None
        self._ref_H_act: Optional[np.ndarray] = None
        self.reference_mismatch_steps = 0  # steps whose (H, process noise) differ from the declared reference
        ev_pi, vec_pi = np.linalg.eigh(self.Pi)
        self._U_act: np.ndarray = vec_pi[:, ev_pi > 0.5].astype(complex)  # orthonormal basis of supp(G)
        if noise_reference is not None:
            self.set_noise_reference(noise_reference, reference_H)
        # Declared field interventions that are not passive evolution (re-preparations), in order.
        self.interventions: List[Dict[str, object]] = []
        self.z = np.full(len(self.pairs), float(z0))
        self.constitutive_steps = 0
        self.z_min = self.z.copy()  # running extremes of z over every step (cumulative disturbance)
        self.z_max = self.z.copy()
        # Drive accounting. Three different quantities; none of them is a physical energy budget.
        #   drive_impulse = sum_k ||f_k||: total displacement variation, an operational control cost. For a
        #     regular control trajectory it converges as the step shrinks.
        #   drive_delta_eta = sum_k (2 Re<m, f_k> + ||f_k||^2): the signed change the drives made to the
        #     modeled field quantity eta = ||m||^2 + Tr C (negative for phase-opposed drives).
        #   drive_energy = sum_k ||f_k||^2: the legacy ledger. It depends on how a continuous clamp is
        #     partitioned into steps (it tends to 0 as dt -> 0), so it is kept only for existing runs.
        self.drive_energy = 0.0
        self.drive_impulse = 0.0
        self.drive_delta_eta = 0.0

    @property
    def alpha(self) -> float:
        """Legacy name of ``memory_coupling`` (kept for historical scripts; not the apex reference)."""
        return self.memory_coupling

    def state_dict(self) -> Dict[str, object]:
        """Complete saved state: field moments, z and its ledgers, construction and A reference (state_io)."""
        from engine.coherent_bridge import state_io
        return state_io.memory_state(self)

    @classmethod
    def from_state_dict(cls, d: Dict[str, object]) -> "ConstitutiveMemorySystem":
        from engine.coherent_bridge import state_io
        return state_io.load_memory(d)

    def _lift_square(self, arr: np.ndarray, name: str) -> np.ndarray:
        if arr.shape == (self.n_cells, self.n_cells) and self.dim != self.n_cells:
            return self.J @ arr @ self.J.T
        if arr.shape != (self.dim, self.dim):
            raise ValueError(f"{name} must be a finite ({self.dim}, {self.dim}) matrix "
                             f"(or ({self.n_cells}, {self.n_cells}) in cell coordinates)")
        return arr

    def _validate_r_bg(self, r_bg: Optional[np.ndarray]) -> Optional[np.ndarray]:
        if r_bg is None:
            return None
        arr = self._lift_square(np.asarray(r_bg, dtype=complex), "R_bg")
        if not np.all(np.isfinite(arr)):
            raise ValueError("R_bg must be finite")
        if float(np.linalg.norm(arr - arr.conj().T)) > 1e-10 * max(1.0, float(np.linalg.norm(arr))):
            raise ValueError("R_bg must be Hermitian")
        proj = self.Pi @ (0.5 * (arr + arr.conj().T)) @ self.Pi
        proj = 0.5 * (proj + proj.conj().T)
        tr = float(np.real(np.trace(proj)))
        if float(np.linalg.eigvalsh(proj).min()) < -1e-10 * max(1.0, abs(tr)):
            raise ValueError("R_bg must be positive semidefinite on supp(G)")
        return proj

    # ------------------------------------------------------------------
    # Centering of the learning statistic
    # ------------------------------------------------------------------

    @property
    def centering(self) -> str:
        if self.noise_reference is not None:
            return "stationary_noise"
        return "none" if self.R_bg is None else "fixed_background"

    def _hermitian_on_support(self, H: Optional[np.ndarray], *, for_motion: bool = False) -> np.ndarray:
        if H is None:
            return np.zeros((self.dim, self.dim), dtype=complex)
        Hc = self._lift_square(np.asarray(H, dtype=complex), "H")
        if not np.all(np.isfinite(Hc)):
            raise ValueError("H must be finite")
        if for_motion:
            return self._motion_hamiltonian(Hc)
        return self.Pi @ (0.5 * (Hc + Hc.conj().T)) @ self.Pi

    def set_noise_reference(self, process_noise: ProcessNoise, H: Optional[np.ndarray] = None) -> None:
        """Declare stationary-noise centering for the declared noise-only (D, H) (one native pair only).

        The reference is the noise-only stationary covariance C_inf(z) of the frozen field under
        A_z = K(z) + i H with this D. It is a declared constant of the model: it is not estimated from a
        write episode and it is not the driven second moment. A multi-pair system is rejected: a single
        scalar Psi per pair does not in general make a multi-variable reference integrable.
        """
        if self.R_bg is not None:
            raise ValueError("this system already uses fixed-background centering (R_bg)")
        if len(self.pairs) != 1:
            raise ValueError(
                "stationary-noise centering is implemented for exactly one declared native pair; a multi-pair "
                "reference potential is a separate (integrability) question")
        if not isinstance(process_noise, ProcessNoise):
            raise TypeError("noise_reference must be a ProcessNoise")
        D_r = self.resolve_process_diffusion(process_noise)
        U = self._U_act
        self.noise_reference = process_noise
        self.reference_H = self._hermitian_on_support(H)
        self._ref_D_real = D_r
        self._ref_D_act = U.conj().T @ complex_covariance(D_r) @ U
        self._ref_H_act = U.conj().T @ self.reference_H @ U

    def stationary_noise_covariance(self, z: Optional[np.ndarray] = None,
                                    coupling: Optional[float] = None) -> np.ndarray:
        """Noise-only C_inf: A C + C A^H = D on supp(G), A = k0 Pi - g T + i H_ref (complex, n x n).

        Evaluated at the constitutive state ``z`` (default: current) or directly at a scalar coupling g.
        C_inf depends on the complex covariance of the declared noise only: the drift is complex-linear,
        so C decouples from the anomalous covariance Z even for non-circular real noise.
        """
        if self.noise_reference is None:
            raise ValueError("no stationary-noise reference declared (noise_reference)")
        if coupling is None:
            zz = self.z if z is None else np.asarray(z, dtype=float).reshape(len(self.pairs))
            K = self.generator(zz)
        else:
            K = self.k0 * self.Pi.astype(complex) - float(coupling) * self.templates[0]
        U = self._U_act
        A = U.conj().T @ K @ U + 1j * self._ref_H_act
        C_act = solve_continuous_lyapunov(-A, -self._ref_D_act)
        C_act = 0.5 * (C_act + C_act.conj().T)
        return U @ C_act @ U.conj().T

    def _q_bg_at_coupling(self, u: float) -> float:
        C = self.stationary_noise_covariance(coupling=u)
        be, bf = self.ports[0]
        return float(np.real(np.vdot(be, C @ bf)))

    def reference_coactivity(self, z: Optional[np.ndarray] = None) -> np.ndarray:
        """The reference subtracted from the coactivity, per pair: 0, Re(b_e^H R_bg b_f), or q_bg(z)."""
        zz = self.z if z is None else np.asarray(z, dtype=float)
        if self.centering == "none":
            return np.zeros(len(self.pairs))
        if self.centering == "fixed_background":
            return self.coactivity(self.R_bg)
        return np.array([self._q_bg_at_coupling(float(g_coupling(zz, self.alpha)[0]))])

    def reference_potential(self, z: Optional[np.ndarray] = None) -> float:
        """Psi(z) = int_{g(-1)}^{g(z)} q_bg(u) du (stationary-noise centering only; Psi(-1) = 0).

        Gauss-Legendre in u; q_bg is analytic in u on |u| <= |alpha| < k0 / (1 + |gamma|).
        """
        if self.centering != "stationary_noise":
            raise ValueError("reference_potential is defined for stationary-noise centering only")
        zz = self.z if z is None else np.asarray(z, dtype=float)
        lo = float(g_coupling(np.array([-1.0]), self.alpha)[0])
        hi = float(g_coupling(zz, self.alpha)[0])
        if hi == lo:
            return 0.0
        half, mid = 0.5 * (hi - lo), 0.5 * (hi + lo)
        vals = np.array([self._q_bg_at_coupling(mid + half * x) for x in _GL_NODES])
        return float(half * np.dot(_GL_WEIGHTS, vals))

    def _reference_mismatch(self, H: Optional[np.ndarray], process_noise: Optional[ProcessNoise]) -> bool:
        """True if a step's (H, D) differ from the declared stationary-noise reference."""
        H_eff = self._hermitian_on_support(H)
        if float(np.linalg.norm(H_eff - self.reference_H)) > 1e-12 * max(1.0, float(np.linalg.norm(H_eff))):
            return True
        D_r = (np.zeros_like(self._ref_D_real) if process_noise is None
               else self.resolve_process_diffusion(process_noise))
        return float(np.linalg.norm(D_r - self._ref_D_real)) > 1e-12 * max(1.0, float(np.linalg.norm(D_r)))

    # ------------------------------------------------------------------
    # Constitutive state, potential, and forces
    # ------------------------------------------------------------------

    def generator(self, z: Optional[np.ndarray] = None) -> np.ndarray:
        """Passive generator K(z) = k0 P_c + k_perp (Pi - P_c) - sum_p g(z_p) T_p (legacy: Pi = P_c)."""
        zz = self.z if z is None else np.asarray(z, dtype=float)
        K = (self.k0 * self.P_c + self.k_perp * (self.Pi - self.P_c)).astype(complex)
        for gp, T in zip(g_coupling(zz, self.alpha), self.templates):
            K = K - gp * T
        return K

    def excess_state(self, R: Optional[np.ndarray] = None) -> np.ndarray:
        """State matrix entering the constitutive learning statistic: R if R_bg is None, else R - R_bg.

        Stationary-noise centering has a z-dependent scalar reference, so it returns R here and the
        reference enters through reference_coactivity(z) instead.
        """
        RR = self.R if R is None else R
        return RR if self.R_bg is None else (RR - self.R_bg)

    def coactivity(self, R: Optional[np.ndarray] = None) -> np.ndarray:
        """Second-order, phase-sensitive coactivity Re(b_e^H R b_f) per pair, R = m m^H + C uncentered."""
        RR = self.R if R is None else R
        return np.array([float(np.real(np.vdot(be, RR @ bf))) for be, bf in self.ports])

    # ------------------------------------------------------------------
    # Which activity the write is aligned with (port basis), and the force split
    # ------------------------------------------------------------------

    def port_vector(self, cell: int) -> np.ndarray:
        """The vector u_e this memory's pairs use for cell e (see PORT_BASES)."""
        if self.port_basis == "native":
            return self.native_port(cell)
        u = (self.Pi[:, int(cell)]).astype(complex)
        if float(np.linalg.norm(u)) <= 1e-12:
            raise ValueError(f"cell {cell} has no effect on supp(G) (structurally silent); it cannot be a port")
        return u

    def activities(self, R: Optional[np.ndarray] = None) -> np.ndarray:
        """Per pair (a_e, a_f) = (u_e^H R u_e, u_f^H R u_f): the activities the write is silent for.

        For port_basis="effect" these equal ObeliskSystem.activation()['intensities'] at e and f (R-037).
        By Cauchy-Schwarz |coactivity| <= sqrt(a_e a_f); a zero activity forces a zero coactivity, not the
        converse (two active cells can have zero coactivity).
        """
        RR = self.R if R is None else R
        return np.array([[float(np.real(np.vdot(be, RR @ be))), float(np.real(np.vdot(bf, RR @ bf)))]
                         for be, bf in self.ports])

    def autonomous_potential(self, z: Optional[np.ndarray] = None) -> float:
        """V_auto(z): the part of the declared potential that does not depend on the field.

        none: sum U; fixed_background: sum U + g(z) q(R_bg) (from -1/2 Tr[R_bg K(z)], constant dropped);
        stationary_noise: U + Psi(z).
        """
        zz = self.z if z is None else np.asarray(z, dtype=float)
        if self.centering == "stationary_noise":
            base = float(np.sum(well(zz)) + self.reference_potential(zz))
        elif self.centering == "fixed_background":
            base = float(np.sum(well(zz) + g_coupling(zz, self.alpha) * self.coactivity(self.R_bg)))
        else:
            base = float(np.sum(well(zz)))
        return base + loop_product_potential(zz, self.loop_coupling)

    def force_decomposition(self, z: Optional[np.ndarray] = None, R: Optional[np.ndarray] = None
                            ) -> Dict[str, np.ndarray]:
        """Split the constitutive force into an autonomous/reference part and a field-induced part.

        autonomous    = -U'(z) - g'(z) q_ref(z)   (no field enters; minus the gradient of autonomous_potential)
        field_induced = g'(z) q(R)                (the only part a cell's activity drives; silent per Lemma S)
        total         = constitutive_force(z, R)  (= autonomous + field_induced)
        """
        zz = self.z if z is None else np.asarray(z, dtype=float)
        RR = self.R if R is None else R
        gp = g_prime(zz, self.alpha)
        autonomous = (-well_prime(zz) - gp * self.reference_coactivity(zz)
                      + loop_product_force(zz, self.loop_coupling))
        field = gp * self.coactivity(RR)
        return {"autonomous": autonomous, "field_induced": field,
                "total": self.constitutive_force(zz, RR)}

    def constitutive_force(self, z: np.ndarray, R: np.ndarray) -> np.ndarray:
        """-dF_ref/dz = -U'(z) + g'(z) Re(b_e^H (R - R_bg) b_f) (total coactivity when R_bg is None).

        Stationary-noise centering: -dF_c/dz = -U'(z) + g'(z) [Re(b_e^H R b_f) - q_bg(z)].
        ``R`` may be any Hermitian state matrix: the engine's moment R, or a realized alpha alpha^H.
        """
        zz = np.asarray(z, dtype=float)
        product = loop_product_force(zz, self.loop_coupling)
        if self.centering == "stationary_noise":
            return (-well_prime(zz) + product
                    + g_prime(zz, self.alpha) * (self.coactivity(R) - self.reference_coactivity(zz)))
        return -well_prime(zz) + product + g_prime(zz, self.alpha) * self.coactivity(self.excess_state(R))

    def potential(self) -> float:
        """F_ref(R, z) = 1/2 Tr[(R - R_bg) K(z)] + sum_p U(z_p) (F(R, z) when R_bg is None).

        Stationary-noise centering: F_c(R, z) = 1/2 Tr[R K(z)] + U(z) + Psi(z) (reference_potential).
        """
        wells = float(np.sum(well(self.z))) + loop_product_potential(self.z, self.loop_coupling)
        if self.centering == "stationary_noise":
            return float(0.5 * np.real(np.trace(self.R @ self.generator())) + wells
                         + self.reference_potential())
        return float(0.5 * np.real(np.trace(self.excess_state() @ self.generator())) + wells)

    def port_amplitudes(self) -> np.ndarray:
        """Native port amplitudes (b_e^H m, b_f^H m) per pair."""
        return np.array([[np.vdot(be, self.mean), np.vdot(bf, self.mean)] for be, bf in self.ports])

    # ------------------------------------------------------------------
    # Combined passive + Hamiltonian evolution (shares ObeliskSystem propagation)
    # ------------------------------------------------------------------

    def _drift_generator(self, z: np.ndarray, H: Optional[np.ndarray]) -> np.ndarray:
        gen = self.generator(z)
        if H is not None:
            gen = gen + 1j * self._hermitian_on_support(H)
        return gen

    def step_with_transition(
        self,
        dt: float,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        process_noise: Optional[ProcessNoise] = None,
    ) -> Dict[str, np.ndarray]:
        """Execute one constitutive step and return the exact affine transition (X_c, X_r, Q_d) and z."""
        if self.centering == "stationary_noise" and self._reference_mismatch(H, process_noise):
            self.reference_mismatch_steps += 1
        z0 = self.z.copy()
        z_mid = z0
        if not freeze:
            f0 = self.constitutive_force(z0, self.R)
            z_pred = z0 + dt * f0
            z_mid = 0.5 * (z0 + z_pred)
        H_motion = self._hermitian_on_support(H, for_motion=True)
        X_c, X_r, Q_d = self._propagate_gaussian(
            self._drift_generator(z_mid, H), dt, process_noise=process_noise
        )
        self._running_H = H_motion
        if not freeze:
            f1 = self.constitutive_force(z_pred, self.R)
            self.z = z0 + 0.5 * dt * (f0 + f1)
            self.constitutive_steps += 1
        self.z_min = np.minimum(self.z_min, self.z)
        self.z_max = np.maximum(self.z_max, self.z)
        return {"X_c": X_c, "X_r": X_r, "Q_d": Q_d, "z": self.z.copy()}

    def step(
        self,
        dt: float,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        process_noise: Optional[ProcessNoise] = None,
    ) -> None:
        """One step: shared Gaussian propagation under K(z) + iH (plus optional ProcessNoise),
        and z by Heun on the gradient law.

        ``freeze=True`` keeps z fixed (the frozen-coupling control); the field still evolves under K(z).

        Semantics: z is driven by the engine's moment R = m m^H + C. With no observations R is the
        unconditional ensemble moment and z is a deterministic function of the fixed inputs (model B). After
        classical or passive port readings R is the observation-conditioned moment: z is deterministic given the
        record but random across records (model C), so the absence of a random draw here does not exclude
        chance switching. It is not a sample path of the realized coactivity alpha^H B alpha (model A; see
        noisy_memory.MicroscopicMemoryPath).
        """
        self.step_with_transition(dt, H=H, freeze=freeze, process_noise=process_noise)

    # ------------------------------------------------------------------
    # Transfer (adapt / refine_cells) carries the constitutive state
    # ------------------------------------------------------------------

    def _new_system(self, cells: Sequence[SmoothCell], weights: Optional[Sequence[float]],
                    pair_map: Optional[Sequence[Tuple[int, int]]] = None,
                    reattach_label: Optional[str] = None) -> "ConstitutiveMemorySystem":
        """Target of adapt / refine_cells: a ConstitutiveMemorySystem carrying z and the pairs' identities.

        A pair is a relationship between two physical places, so it is carried by place, not by index:
        each pair's two cells must each appear exactly once among the new cells (equal SmoothCell), or the
        caller declares the new index pairs with ``pair_map`` (one (e, f) per existing pair, same order).
        A duplicated or missing place raises instead of silently creating or dropping memories.
        """
        cells = list(cells)
        if pair_map is None:
            def locate(old_index: int) -> int:
                hits = [k for k, c in enumerate(cells) if c == self.cells[old_index]]
                if len(hits) != 1:
                    raise ValueError(
                        f"cell {old_index} of a native pair occurs {len(hits)} times in the new cell set; "
                        "declare pair_map to carry the constitutive state")
                return hits[0]
            new_pairs = [(locate(p.e), locate(p.f)) for p in self.pairs]
        else:
            new_pairs = [(int(e), int(f)) for e, f in pair_map]
            if len(new_pairs) != len(self.pairs):
                raise ValueError("pair_map needs one (e, f) per existing pair")
        target = ConstitutiveMemorySystem(self.axiom, cells, new_pairs, k0=self.k0,
                                          memory_coupling=self.memory_coupling, k_perp=self.k_perp,
                                          loop_coupling=self.loop_coupling,
                                          cell_weights=weights, port_basis=self.port_basis,
                                          **self._system_kwargs())
        target.port_basis_declared = self.port_basis_declared   # a transfer keeps the parent's declaration status
        target.z = self.z.copy()
        target.z_min = self.z_min.copy()
        target.z_max = self.z_max.copy()
        target.constitutive_steps = self.constitutive_steps
        target.drive_energy = self.drive_energy
        target.drive_impulse = self.drive_impulse
        target.drive_delta_eta = self.drive_delta_eta
        return target

    def _transfer_to(
        self,
        cells: Sequence[SmoothCell],
        weights: Optional[Sequence[float]],
        **spawn_kwargs,
    ) -> Tuple[ObeliskSystem, Dict[str, object]]:
        target, transfer = super()._transfer_to(cells, weights, **spawn_kwargs)
        if isinstance(target, ConstitutiveMemorySystem):
            self._check_relationship_transfer(target, np.asarray(transfer["T"], dtype=complex),
                                              declared_map=spawn_kwargs.get("pair_map") is not None,
                                              reattach_label=spawn_kwargs.get("reattach_label"))
        if isinstance(target, ConstitutiveMemorySystem) and self.R_bg is not None:
            T = np.asarray(transfer["T"], dtype=complex)
            proj = target.Pi @ (T @ self.R_bg @ T.conj().T) @ target.Pi
            target.R_bg = 0.5 * (proj + proj.conj().T)
        if isinstance(target, ConstitutiveMemorySystem) and self.noise_reference is not None:
            # The reference is a declared (D, H). A distributed q Re(G) source is basis-free and is re-resolved
            # on the new cells; any other source, and H, is carried by the field transfer T (compression).
            # If the run on the new cells declares a different (D, H), reference_mismatch_steps records it.
            T = np.asarray(transfer["T"], dtype=complex)
            pn = self.noise_reference
            if pn.source_kind != "distributed_innovation_prior":
                D_c = complex_covariance(self._ref_D_real)
                pn = ProcessNoise.from_complex_diffusion(T @ D_c @ T.conj().T,
                                                         label=f"transferred:{pn.label or pn.source_kind}")
            target.set_noise_reference(pn, T @ self.reference_H @ T.conj().T)
            target.reference_mismatch_steps = self.reference_mismatch_steps
        if isinstance(target, ConstitutiveMemorySystem):
            target.interventions = [dict(rec) for rec in self.interventions]
        return target, transfer

    def _check_relationship_transfer(self, target: "ConstitutiveMemorySystem", T: np.ndarray,
                                     declared_map: bool, reattach_label: Optional[str]) -> None:
        """Does each z keep the relationship it was written on? Raise rather than change it silently.

        A stored z_p belongs to the field-level pair (u_e, u_f): its activities u^H R u, its coactivity
        Re(u_e^H R u_f) and its transport T_p = u_e u_f^H + u_f u_e^H. A transfer is representation-only for
        that memory iff the carried vectors T u equal the new layout's own ports for the same places. Native
        ports always pass when both places are kept (phi_e / ||phi_e|| is in the new span). Effect ports pass
        for a permutation, not when an overlapping cell is added or relative weights change: then the R-037
        effects of the new layout are a different measurement. That needs a declared ``reattach_label`` (or an
        explicit ``pair_map``); the change is logged in ``target.reattachments``.
        """
        rows = []
        for k, ((ue, uf), (ve, vf)) in enumerate(zip(self.ports, target.ports)):
            scale = max(1.0, float(np.linalg.norm(ue)), float(np.linalg.norm(uf)))
            mismatch = max(float(np.linalg.norm(T @ ue - ve)), float(np.linalg.norm(T @ uf - vf))) / scale
            rows.append({"pair": k, "mismatch": mismatch,
                         "coactivity_before": float(self.coactivity()[k]),
                         "coactivity_after": float(target.coactivity()[k])})
        changed = [r for r in rows if r["mismatch"] > RELATIONSHIP_TOL]
        target.last_transfer_relationship = {"port_basis": self.port_basis, "pairs": rows,
                                             "representation_only": not changed}
        target.reattachments = [dict(r) for r in self.reattachments]
        if not changed:
            return
        if not (declared_map or (isinstance(reattach_label, str) and reattach_label.strip())):
            worst = max(r["mismatch"] for r in changed)
            raise ValueError(
                f"this transfer changes the measurement the memory is attached to (port_basis={self.port_basis!r}: "
                f"carried ports differ from the new layout's by {worst:.3e}). z would silently mean a different "
                "relationship. Keep the layout's effects (same cells and declared weights, e.g. a permutation), or "
                "declare reattach_label=... to re-attach z to the new layout's relationship.")
        label = reattach_label.strip() if isinstance(reattach_label, str) and reattach_label.strip() else "pair_map"
        for r in changed:
            target.reattachments.append({"label": label, **r})

    def reset_z_extremes(self) -> None:
        self.z_min = self.z.copy()
        self.z_max = self.z.copy()

    def drive(self, f: np.ndarray) -> Dict[str, float]:
        """A permitted field input: coherent displacement write, logged with its signed eta change."""
        res = self.coherent_write(f)
        f_vec = self.Pi @ np.asarray(f, dtype=complex)
        self.drive_energy += float(np.real(np.vdot(f_vec, f_vec)))
        self.drive_impulse += float(np.linalg.norm(f_vec))
        self.drive_delta_eta += res["delta_eta"]
        return res

    def clamp_correction(self, targets: np.ndarray) -> np.ndarray:
        """Minimal-norm displacement in the span of the declared ports that sets every port amplitude.

        ``targets`` has one row (t_e, t_f) per pair. A cell shared by two pairs is one port: its targets
        must agree (else ValueError), and it enters the solve once, so the system stays nonsingular.
        """
        want_by_cell: Dict[int, complex] = {}
        tg = np.asarray(targets, dtype=complex).reshape(len(self.pairs), 2)
        for p, row in zip(self.pairs, tg):
            for cell, t in ((p.e, row[0]), (p.f, row[1])):
                if cell in want_by_cell and abs(want_by_cell[cell] - t) > 1e-12 * max(1.0, abs(t)):
                    raise ValueError(f"conflicting clamp targets for shared cell {cell}")
                want_by_cell.setdefault(cell, t)
        cells = sorted(want_by_cell)
        B = np.stack([self.port_vector(c) for c in cells], axis=1)
        want = np.array([want_by_cell[c] for c in cells])
        have = B.conj().T @ self.mean
        coef, *_ = np.linalg.lstsq(B.conj().T @ B, want - have, rcond=None)
        f = B @ coef
        if float(np.max(np.abs(B.conj().T @ (self.mean + f) - want))) > 1e-8 * max(1.0, float(np.max(np.abs(want)))):
            raise ValueError("clamp targets are not reachable: the declared ports are linearly dependent")
        return f

    def evolve_for(
        self,
        duration: float,
        dt: float,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        clamp: Optional[np.ndarray] = None,
        process_noise: Optional[ProcessNoise] = None,
    ) -> None:
        """Evolve for exactly ``duration``; with ``clamp`` (per-pair port targets) hold the ports by drive writes (E8).

        ``duration`` must be finite and >= 0, ``dt`` finite and > 0 (ValueError otherwise; nothing changes).
        duration == 0 does nothing (no step, no clamp write). Otherwise ceil(duration/dt) steps are taken:
        full steps of ``dt`` and, when duration is not a multiple of dt, a final shortened step, so the
        elapsed time equals ``duration`` (a ratio within 1e-9 of an integer counts as a multiple).
        """
        dur, h = float(duration), float(dt)
        if not (math.isfinite(dur) and dur >= 0.0):
            raise ValueError("duration must be finite and >= 0")
        if not (math.isfinite(h) and h > 0.0):
            raise ValueError("dt must be finite and > 0")
        if dur == 0.0:
            return
        ratio = dur / h
        nearest = round(ratio)
        if nearest >= 1 and abs(ratio - nearest) <= 1e-9 * nearest:
            steps = [h] * nearest
        else:
            n_full = int(math.floor(ratio))
            steps = [h] * n_full + [dur - n_full * h]
        if clamp is not None:
            self.drive(self.clamp_correction(clamp))
        for step_dt in steps:
            self.step(step_dt, H=H, freeze=freeze, process_noise=process_noise)
            if clamp is not None:
                self.drive(self.clamp_correction(clamp))

    # ------------------------------------------------------------------
    # Return to the declared reference field state
    # ------------------------------------------------------------------

    def return_to_reference(
        self,
        m_ref: np.ndarray,
        P_ref: np.ndarray,
        wait: float,
        dt: float,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        reset_mean: bool = True,
        process_noise: Optional[ProcessNoise] = None,
    ) -> Dict[str, float]:
        """Wait under the passive evolution, then displace the mean back to m_ref, and check the whole field.

        The represented field is (m, P_cl). A displacement returns m but leaves C; the check therefore
        compares both the mean and the full covariance P_cl with the declared reference.
        """
        if wait > 0.0:
            self.evolve_for(wait, dt, H=H, freeze=freeze, process_noise=process_noise)
        if reset_mean:
            self.drive(np.asarray(m_ref, dtype=complex) - self.mean)
        return self.field_return_error(m_ref, P_ref)

    def reprepare_field(self, mean: np.ndarray, P_cl: np.ndarray, label: str) -> Dict[str, object]:
        """Declared field re-preparation: set (m, P_cl), keep z. Not passive evolution.

        A displacement returns only the mean; matching the covariance needs an operation like this one.
        It is logged in ``interventions`` (label, time index, z, and how far the field was moved), so a
        protocol that uses it cannot be reported as a passive return.
        """
        if not isinstance(label, str) or not label.strip():
            raise ValueError("a re-preparation needs a declared label")
        m_before, P_before = self.mean.copy(), self.P_cl.copy()
        self.set_gaussian_state(mean, P_cl)
        rec: Dict[str, object] = {
            "label": label.strip(),
            "constitutive_steps": self.constitutive_steps,
            "z": self.z.copy(),
            "mean_change": float(np.linalg.norm(self.mean - m_before)),
            "cov_change": float(np.linalg.norm(self.P_cl - P_before)),
        }
        self.interventions.append(rec)
        return rec

    def field_return_error(self, m_ref: np.ndarray, P_ref: np.ndarray) -> Dict[str, float]:
        mean_err = float(np.linalg.norm(self.mean - self.Pi @ np.asarray(m_ref, dtype=complex)))
        cov_err = float(np.linalg.norm(self.P_cl - np.asarray(P_ref, dtype=float)))
        return {"mean_error": mean_err, "cov_error": cov_err, "total": mean_err + cov_err,
                "fluctuation_trace": float(np.real(np.trace(self.C)))}

    # ------------------------------------------------------------------
    # Native probe and phase-locked homodyne read
    # ------------------------------------------------------------------

    def dual_probe(self, pair_index: int, eps: float) -> np.ndarray:
        """Dual preparation f with b_e^H f = eps and b_f^H f = 0 (||f||^2 = eps^2 / (1 - gamma^2))."""
        be, bf = self.ports[pair_index]
        gam = self.gammas[pair_index]
        if self.port_basis == "native":
            return eps * (be - gam * bf) / (1.0 - gam * gam)
        ne2, nf2 = (float(x) ** 2 for x in self.port_norms[pair_index])
        a = eps * nf2 / (ne2 * nf2 - gam * gam)  # u_e^H f = eps, u_f^H f = 0 (gamma real)
        return a * be - (a * gam / nf2) * bf

    def read_shot(
        self,
        pair_index: int,
        eps: float,
        t_read: float,
        zeta: float,
        dt: float,
        obs_var: float = 0.0,
        phase: float = 0.0,
        H: Optional[np.ndarray] = None,
        freeze: bool = False,
        rng: Optional[np.random.Generator] = None,
        process_noise: Optional[ProcessNoise] = None,
        observation_mode: str = "passive",
    ) -> Dict[str, float]:
        """Probe with the dual vector, evolve t_read, read b_f by passive homodyne or classical readout."""
        if observation_mode not in ("passive", "classical"):
            raise ValueError("observation_mode must be 'passive' or 'classical'")
        z_before = self.z.copy()
        self.drive(self.dual_probe(pair_index, eps))
        self.evolve_for(t_read, dt, H=H, freeze=freeze, process_noise=process_noise)
        bf = self.ports[pair_index][1]
        if observation_mode == "passive":
            pred = self.predict_port_reading(bf, zeta=zeta, obs_var=obs_var, phase=phase)
            y = pred["y_pred"] if rng is None else pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
            obs = self.passive_port_observe(bf, y_obs=y, zeta=zeta, obs_var=obs_var, phase=phase)
        else:
            pred = self.predict_classical_port_reading(bf, obs_var=obs_var, phase=phase)
            y = pred["y_pred"] if rng is None else pred["y_pred"] + math.sqrt(pred["predictive_var"]) * float(rng.normal())
            obs = self.classical_port_observe(bf, y_obs=y, obs_var=obs_var, phase=phase)
        return {
            "y": y,
            "y_pred": pred["y_pred"],
            "predictive_var": pred["predictive_var"],
            "z_before": float(z_before[pair_index]),
            "z_after": float(self.z[pair_index]),
            "gain_change_norm": obs["delta_P_norm"],
        }


def run_write_return_read(
    cells: Sequence[SmoothCell],
    pair: Tuple[int, int],
    *,
    k0: float = 1.6,
    alpha: float = 1.0,
    clamp_amplitude: float = 1.2,
    hold: float = 6.0,
    settle: float = 6.0,
    eps: float = 0.5,
    t_read: float = 0.7,
    rest: float = 1.0,
    zeta: float = 0.2,
    obs_var: float = 0.0,
    n_shots: int = 40,
    dt: float = 0.02,
    hamiltonian_scale: float = 0.0,
    orders: Tuple[int, int, int] = (16, 12, 32),
    seed: int = 2031,
    monte_carlo: int = 4000,
) -> Dict[str, object]:
    """The complete candidate sequence through the engine: write, return, common probe, readout, controls.

    Arms (same cells, ports, potential, probe and readout):
      written    : clamp the pair's native port amplitudes at (a, a) for ``hold`` (z moves by the gradient
                   law), release, wait ``settle``, displace the mean back to the reference;
      reference  : the same sequence with no drive (clamp at (0, 0) is the vacuum itself: nothing written);
      control    : frozen coupling, z held fixed throughout, with the written arm's drives;
      control_ref: frozen coupling, no drive;
      artifact   : frozen coupling with the written drives, no settling wait and no mean reset (a retained
                   field offset; its return check must fail).
    Then each arm reads the same retained relationship ``n_shots`` times; after every shot the field is
    returned to the reference by waiting ``rest`` and a displacement reset (except ``artifact``).
    The declared reference field state is the coherent vacuum m = 0, P_cl = 0 with z = -1 (unwritten).
    """
    def build(freeze: bool) -> ConstitutiveMemorySystem:
        s = ConstitutiveMemorySystem("Constitutive memory axiom A", cells, [pair], k0=k0, alpha=alpha,
                                     orders=orders)
        s.set_gaussian_state(np.zeros(s.n_cells), np.zeros((2 * s.n_cells, 2 * s.n_cells)))
        s._frozen = freeze  # type: ignore[attr-defined]
        return s

    arms = {name: build(name in ("control", "control_ref", "artifact"))
            for name in ("written", "reference", "control", "control_ref", "artifact")}
    first = arms["written"]
    n = first.n_cells
    m_ref = np.zeros(n, dtype=complex)
    P_ref = np.zeros((2 * n, 2 * n))
    H = None if hamiltonian_scale == 0.0 else hamiltonian_scale * first.S.astype(complex)
    gamma = float(first.gammas[0])

    # 1-3. Write (or not) through permitted field inputs, then return the whole field.
    write_target = np.array([[clamp_amplitude, clamp_amplitude]], dtype=complex)
    idle_target = np.array([[0.0, 0.0]], dtype=complex)
    returns: Dict[str, Dict[str, float]] = {}
    z_after_write: Dict[str, float] = {}
    potential_trace: List[float] = []
    for name, s in arms.items():
        frozen = s._frozen  # type: ignore[attr-defined]
        target = write_target if name in ("written", "control", "artifact") else idle_target
        s.evolve_for(hold, dt, H=H, freeze=frozen, clamp=target)
        z_after_write[name] = float(s.z[0])
        if name == "written" and H is None:
            for _ in range(int(round(settle / dt))):
                s.step(dt, H=H)
                potential_trace.append(s.potential())
            returns[name] = s.return_to_reference(m_ref, P_ref, wait=0.0, dt=dt, H=H)
        elif name == "artifact":
            returns[name] = s.return_to_reference(m_ref, P_ref, wait=0.0, dt=dt, H=H, freeze=frozen,
                                                  reset_mean=False)
        else:
            returns[name] = s.return_to_reference(m_ref, P_ref, wait=settle, dt=dt, H=H, freeze=frozen)

    # 4. Common native probe and readout, repeated on the same retained relationship.
    rngs = {name: np.random.default_rng(seed + i) for i, name in enumerate(arms)}
    shots: Dict[str, List[Dict[str, float]]] = {name: [] for name in arms}
    max_return_err: Dict[str, float] = {name: 0.0 for name in arms}
    z_start_reads = {name: float(s.z[0]) for name, s in arms.items()}
    for s in arms.values():
        s.reset_z_extremes()
    for k in range(n_shots):
        for name, s in arms.items():
            frozen = s._frozen  # type: ignore[attr-defined]
            shots[name].append(s.read_shot(0, eps, t_read, zeta, dt, obs_var=obs_var, H=H, freeze=frozen,
                                           rng=rngs[name]))
            err = s.return_to_reference(m_ref, P_ref, wait=rest, dt=dt, H=H, freeze=frozen,
                                        reset_mean=(name != "artifact"))
            if name != "artifact":
                max_return_err[name] = max(max_return_err[name], err["total"])

    def arr(name: str, key: str) -> np.ndarray:
        return np.array([sh[key] for sh in shots[name]])

    mu_w, mu_r = arr("written", "y_pred"), arr("reference", "y_pred")
    var_w, var_r = arr("written", "predictive_var"), arr("reference", "predictive_var")
    sep = float(np.sum(mu_w - mu_r))
    sd = math.sqrt(0.5 * float(np.sum(var_w) + np.sum(var_r)))
    threshold = 0.5 * float(np.sum(mu_w) + np.sum(mu_r))
    # Engine-derived (not a prediction): the Gaussian error formula applied to the per-shot means and
    # variances the engine produced for the two arms.
    engine_gaussian_error = sequence_error(sep, sd)
    # Engine fact used for Monte Carlo: with P_cl = 0 the passive-port gain is exactly zero, so the
    # state trajectory (hence every y_pred) does not depend on the sampled outcomes; resampling the
    # outcomes around the engine's per-shot law is therefore exact for these arms.
    mc_rng = np.random.default_rng(seed + 99)
    sum_w = np.sum(mu_w) + mc_rng.normal(size=monte_carlo) * math.sqrt(float(np.sum(var_w)))
    sum_r = np.sum(mu_r) + mc_rng.normal(size=monte_carlo) * math.sqrt(float(np.sum(var_r)))
    sign = 1.0 if sep >= 0.0 else -1.0
    mc_error = 0.5 * (float(np.mean(sign * (sum_w - threshold) <= 0.0))
                      + float(np.mean(sign * (sum_r - threshold) > 0.0)))
    actual_w = float(np.sum(arr("written", "y")))
    actual_r = float(np.sum(arr("reference", "y")))

    probe = first.dual_probe(0, eps)
    probe_energy = float(np.real(np.vdot(probe, probe)))
    z_lo = retention_floor(alpha, probe_energy)
    g_plus = float(g_coupling(np.array([1.0]), alpha)[0])
    closed_w = closed_form_read(gamma, k0, g_plus, eps, t_read, zeta)
    closed_r = closed_form_read(gamma, k0, -g_plus, eps, t_read, zeta)
    # Mathematical prediction: frozen z = +-1, H = 0 (Theorem S2) and a known coherent field (P_cl = 0, so
    # each shot's variance is the output vacuum 1/2 plus obs_var). No closed form exists for H != 0.
    closed_form_error = (sequence_error(n_shots * (closed_w - closed_r), math.sqrt(n_shots * (0.5 + obs_var)))
                         if hamiltonian_scale == 0.0 else None)
    return {
        "gamma": gamma,
        "kappa": first.kappa,
        "hamiltonian_scale": hamiltonian_scale,
        "write_threshold_eta": alpha * clamp_amplitude ** 2 / math.cosh(1.0) ** 2 - BARRIER_FORCE,
        "z_after_write": z_after_write,
        "z_at_read_start": z_start_reads,
        "return_error_after_write": returns,
        "max_return_error_during_reads": max_return_err,
        "potential_monotone_during_settle": bool(np.all(np.diff(potential_trace) <= 1e-12)) if potential_trace else None,
        "per_shot_mean": {"written_first": float(mu_w[0]), "reference_first": float(mu_r[0]),
                          "control_first": float(arr("control", "y_pred")[0]),
                          "control_ref_first": float(arr("control_ref", "y_pred")[0]),
                          "artifact_first": float(arr("artifact", "y_pred")[0])},
        "prediction_frozen_closed_form": {"written": closed_w, "reference": closed_r},
        "per_shot_separation_first": float(mu_w[0] - mu_r[0]),
        "per_shot_separation_last": float(mu_w[-1] - mu_r[-1]),
        "per_shot_sd": math.sqrt(float(var_w[0])),
        "control_contrast_max": float(np.max(np.abs(arr("control", "y_pred") - arr("control_ref", "y_pred")))),
        "artifact_contrast_first": float(arr("artifact", "y_pred")[0] - arr("control_ref", "y_pred")[0]),
        "artifact_return_error": returns["artifact"],
        "residual_field_bound": math.sqrt(2.0 * (1.0 - zeta)) * max(max_return_err["written"],
                                                                    max_return_err["reference"]),
        "z_written_min_during_reads": float(arms["written"].z_min[0]),
        "z_written_max_during_reads": float(arms["written"].z_max[0]),
        "z_written_end": float(arms["written"].z[0]),
        "z_reference_min_during_reads": float(arms["reference"].z_min[0]),
        "z_reference_max_during_reads": float(arms["reference"].z_max[0]),
        "z_reference_end": float(arms["reference"].z[0]),
        "retention_floor_prediction": z_lo,
        "n_shots": n_shots,
        "probe_energy_per_shot": probe_energy,
        "total_probe_energy": n_shots * probe_energy,  # probe drives only
        "total_drive_energy_written": arms["written"].drive_energy,  # write clamp + probes + resets
        "total_sequence_separation": sep,
        "total_sequence_sd": sd,
        "closed_form_sequence_error": closed_form_error,  # mathematical prediction (H = 0 only)
        "engine_gaussian_sequence_error": engine_gaussian_error,  # from engine per-shot laws
        "monte_carlo_sequence_error": mc_error,  # outcomes resampled around the engine laws
        "sampled_sequence_sums": {"written": actual_w, "reference": actual_r, "threshold": threshold},
        "arms": arms,
    }
