"""Canonical unified ObeliskSystem wiring all Lean-proved bridge, profile, and interface modules.

Every future lab benchmark should import ObeliskSystem directly rather than re-implementing
partial stand-ins. ObeliskSystem enforces:
  1. Non-empty apex axiom A (R-001) and full-cone 3D smooth two-anchor profiles (including
     wide-span near-apex cells where D_v >= 2 D_r), with optional exterior quadrature weights
     w_j: each native column is scaled by sqrt(w_j), so G_ij = sqrt(w_i w_j) <phi_i, phi_j>.
  2. Real 3D cone-volume Gram G, stiffness A, active polar factors (S, S_pinv, Pi, L),
     orthonormal interior field basis F, and balanced paired encoder W = (F; I) / sqrt(2).
  3. A Gaussian coherent-state mixture over the logical modes supp(G): mean amplitude m and the
     full real covariance P_cl of xi = sqrt(2) (Re alpha, Im alpha). R = m m^H + C with
     C = R - m m^H >= 0, eta = Tr R, rho = R / eta. The physical quadrature covariance is
     V_phys = I/2 + P_cl >= I/2 identically (theory/dynamics/coherent-mixture-field-architecture.md).
     The sign and phase of m are carried explicitly; no eigenvector is ever chosen to recover them.
  4. State-derived activation (R-037): each cell's activation is I_i = Tr(R E_i), read from the
     state and moved by the bridge dynamics. Which cell fires at a one-particle reading is an
     instrument outcome (Born rule p_i = Tr(rho E_i)). No external gate exists. The passive port
     instrument gives R-026 silence exactly: a port with I_e = 0 neither updates nor disturbs
     the field, with no cutoff. d = 0 cells are structurally silent (R-008), not "unactivated".
  5. Coherent propagation via K_H (H_theta = f_theta(L_norm) + residual, with L_norm = L / L_scale on a
     refinement-stable low-mode scale and an optional antisymmetric residual i J and geometric azimuthal
     flow J_theta), passive beam-splitter port
     readings (exact Gaussian conditioning plus the contraction T_e), coherent displacement
     writes, the legacy reciprocal footprint write-back (R1-R3), and pairing-preserving instruments.
  6. Explicit 3D interior field evaluation x(q) = Q m at physical cone coordinates.
  7. Cross-overlap field transfer T = F_new^H F_old with explicit erasure accounting on
     adaptation; the mean is carried as T m and the covariance as T P T^T.
  8. Complete L1 / L2 / L3 diagnostics (departure, scale span, roughness, N_eff, C_rel)
     and a construction_audit() telemetry check so benchmarks cannot silently bypass Obelisk.
  9. A (R-001). Two configurations, kept explicitly apart:
     * reference=None -- "legacy_cell_span": the historical engine. The state is the cell span and the
       generator is the compression of the H^1 gradient form, i.e. the Friedrichs (alpha = inf) apex
       condition: a well-defined generator in which the apex has no effect. ``axiom`` is identity
       metadata only; such a run does not use the implemented A dynamics.
     * reference=ApexReference(apex_alpha, provenance, ...) -- "apex_extension" (the supported path for runs
       claiming this realization of A): the declared apex boundary parameter is installed in the principal
       operator H_A, the state is z = (c, y) with c the cell (Loewdin) coordinates and y interior-only
       directions (no exterior cells), every cell-space object is lifted by J = [I; 0], and intensity
       outside the cell span is reported separately (theory/dynamics/apex-reference-extension.md §6).
     ``dim`` is the state dimension (n_cells in the legacy configuration).
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, List, Optional, Sequence, Tuple

import numpy as np
from scipy.linalg import expm, solve_continuous_lyapunov

from engine.coherent_bridge.apex_engine import ApexInterior, ApexReference, build_apex_interior, interior_transfer
from engine.coherent_bridge.code_interface import (
    cell_effects,
    cell_probabilities,
    field_basis,
    field_transfer,
    instrument_branch,
    pairing_leakage,
    validate_instrument,
)
from engine.coherent_bridge.l3_mpc import center_hamiltonian
from engine.coherent_bridge.roughness import pairing_generator, roughness
from engine.coherent_bridge.smooth_profiles import (
    SmoothCell,
    SmoothOperators,
    cone_quadrature,
    normalized_values,
    profile_and_gradient,
    smooth_operators,
)

ROUGHNESS_SCALES = ("low_mode", "median", "none")
# Where the system's cells came from. The default is "declared": nothing counts as learned ([R-027])
# unless the caller fitted the cell locations to data and says so.
PLACEMENT_SOURCES = ("declared", "learned")
RESIDUAL_MODES = ("hermitian", "antisymmetric")


def _von_neumann_entropy(mat: np.ndarray, tol: float = 1e-14) -> float:
    """Von Neumann entropy S(rho) = -Tr(rho log rho) in nats for Hermitian PSD rho."""
    h = 0.5 * (mat + mat.conj().T)
    eigs = np.linalg.eigvalsh(h)
    eigs = eigs[eigs > tol]
    if eigs.size == 0:
        return 0.0
    return float(-np.sum(eigs * np.log(eigs)))


# ----------------------------------------------------------------------
# Real quadrature representation of the coherent-mixture state
# ----------------------------------------------------------------------
# xi = sqrt(2) (Re alpha, Im alpha) in R^{2n}. A complex-linear map alpha -> L alpha acts on xi
# by its real representation [[Re L, -Im L], [Im L, Re L]].


def real_rep(mat: np.ndarray) -> np.ndarray:
    """Real 2n x 2n representation of a complex n x n matrix acting on (Re z, Im z)."""
    mr, mi = np.real(mat), np.imag(mat)
    return np.block([[mr, -mi], [mi, mr]])


def to_quadratures(z: np.ndarray) -> np.ndarray:
    """xi = sqrt(2) (Re z, Im z)."""
    z = np.asarray(z, dtype=complex)
    return math.sqrt(2.0) * np.concatenate([z.real, z.imag])


def from_quadratures(xi: np.ndarray) -> np.ndarray:
    """Inverse of to_quadratures."""
    xi = np.asarray(xi, dtype=float)
    n = xi.size // 2
    return (xi[:n] + 1j * xi[n:]) / math.sqrt(2.0)


def complex_covariance(p_cl: np.ndarray) -> np.ndarray:
    """C = E[(alpha - m)(alpha - m)^H] from the real covariance P_cl of xi."""
    n = p_cl.shape[0] // 2
    puu, puw, pwu, pww = p_cl[:n, :n], p_cl[:n, n:], p_cl[n:, :n], p_cl[n:, n:]
    return 0.5 * (puu + pww) + 0.5j * (pwu - puw)


def anomalous_covariance(p_cl: np.ndarray) -> np.ndarray:
    """Z = E[(alpha - m)(alpha - m)^T]; C alone does not determine it."""
    n = p_cl.shape[0] // 2
    puu, puw, pwu, pww = p_cl[:n, :n], p_cl[:n, n:], p_cl[n:, :n], p_cl[n:, n:]
    return 0.5 * (puu - pww) + 0.5j * (puw + pwu)


def circular_covariance(c: np.ndarray) -> np.ndarray:
    """The unique P_cl with complex covariance C and Z = 0: its real representation."""
    c = 0.5 * (np.asarray(c, dtype=complex) + np.asarray(c, dtype=complex).conj().T)
    return real_rep(c)


@dataclass(frozen=True)
class ProcessNoise:
    """Declared continuous-time innovation diffusion on supp(G) (complex or block-real PSD).

    Constructors:
      - ``ProcessNoise.from_sources(B_in, rates)``: complex diffusion D = B_in diag(q) B_in^H, q >= 0.
      - ``ProcessNoise.distributed(q)``: distributed innovation prior D = q Re(G), the all-native-sources
        weighted limit sum_j q w_j b_j b_j^H (labeled ``distributed_innovation_prior``).
      - ``ProcessNoise.from_complex_diffusion(D_complex)`` / ``from_real_diffusion(D_real)``.
    """

    source_kind: str
    B_in: Optional[np.ndarray] = None
    rates: Optional[np.ndarray] = None
    scalar_q: Optional[float] = None
    D_complex: Optional[np.ndarray] = None
    D_real: Optional[np.ndarray] = None
    label: str = ""

    @classmethod
    def from_sources(
        cls,
        B_in: np.ndarray,
        rates: Sequence[float] | float,
        label: str = "declared_sources",
    ) -> "ProcessNoise":
        b = np.asarray(B_in, dtype=complex)
        if b.ndim == 1:
            b = b[:, None]
        if b.ndim != 2 or b.shape[1] == 0:
            raise ValueError("B_in must have shape (n_cells, p) with p >= 1")
        if not np.all(np.isfinite(b)):
            raise ValueError("B_in must be finite")
        q = np.asarray(rates, dtype=float)
        if q.ndim == 0:
            q = np.full(b.shape[1], float(q), dtype=float)
        if q.shape != (b.shape[1],) or not np.all(np.isfinite(q)) or np.any(q < 0.0):
            raise ValueError(f"rates must be {b.shape[1]} finite nonnegative numbers")
        return cls(source_kind="declared_sources", B_in=b, rates=q, label=str(label))

    @classmethod
    def distributed(cls, q: float, label: str = "distributed_innovation_prior") -> "ProcessNoise":
        qf = float(q)
        if not math.isfinite(qf) or qf < 0.0:
            raise ValueError("distributed noise rate q must be finite and nonnegative")
        return cls(source_kind="distributed_innovation_prior", scalar_q=qf, label=str(label))

    @classmethod
    def from_complex_diffusion(
        cls, D_complex: np.ndarray, label: str = "complex_matrix"
    ) -> "ProcessNoise":
        d = np.asarray(D_complex, dtype=complex)
        if d.ndim != 2 or d.shape[0] != d.shape[1] or not np.all(np.isfinite(d)):
            raise ValueError("D_complex must be a finite square complex matrix")
        if float(np.linalg.norm(d - d.conj().T)) > 1e-10 * max(1.0, float(np.linalg.norm(d))):
            raise ValueError("D_complex must be Hermitian")
        return cls(source_kind="complex_matrix", D_complex=d, label=str(label))

    @classmethod
    def from_real_diffusion(
        cls, D_real: np.ndarray, label: str = "real_matrix"
    ) -> "ProcessNoise":
        d = np.asarray(D_real, dtype=float)
        if d.ndim != 2 or d.shape[0] != d.shape[1] or d.shape[0] % 2 != 0 or not np.all(np.isfinite(d)):
            raise ValueError("D_real must be a finite square 2n x 2n real matrix")
        if float(np.linalg.norm(d - d.T)) > 1e-10 * max(1.0, float(np.linalg.norm(d))):
            raise ValueError("D_real must be symmetric")
        return cls(source_kind="real_matrix", D_real=d, label=str(label))


@dataclass
class ConstructionTelemetry:
    """Tracks which parts of Obelisk's real construction were actually invoked."""

    propagations: int = 0
    process_noise_steps: int = 0
    last_process_noise_source: str = ""
    interior_queries: int = 0
    exterior_queries: int = 0
    reciprocal_updates: int = 0
    instrument_updates: int = 0
    passive_port_reads: int = 0
    unread_taps: int = 0
    classical_port_reads: int = 0
    coherent_writes: int = 0
    first_moment_resets: int = 0
    adaptations: int = 0
    l3_readouts: int = 0
    max_pairing_leakage: float = 0.0
    max_phase_imag_norm: float = 0.0
    max_vphys_violation: float = 0.0
    activation_reads: int = 0
    cell_firings: int = 0
    silent_writes_blocked: int = 0
    wide_span_cells: int = 0
    placement_source: str = "declared"
    a_realization: str = "legacy_cell_span"

    def is_valid_obelisk_run(self, require_learned_placement: bool = False,
                             require_apex: bool = False) -> Tuple[bool, List[str]]:
        """Check whether a benchmark actually invoked Obelisk's core construction.

        ``require_apex``: the run claims the implemented A dynamics, so the apex realization must be installed
        (an ``axiom`` string alone does not qualify).
        """
        missing: List[str] = []
        if require_apex and self.a_realization != "apex_extension":
            missing.append(f"a_realization={self.a_realization!r}: the apex reference is not installed "
                           "(an axiom label alone is metadata, not the A dynamics)")
        if self.propagations == 0:
            missing.append("no coherent propagation step executed")
        if self.interior_queries == 0:
            missing.append("interior field x(q) = Q m was never queried")
        if self.exterior_queries == 0:
            missing.append("exterior field at cell sites was never read")
        if (
            self.reciprocal_updates
            + self.instrument_updates
            + self.passive_port_reads
            + self.classical_port_reads
        ) == 0:
            missing.append("no observation was assimilated (passive port, classical port, instrument, or reciprocal update)")
        if self.activation_reads == 0:
            missing.append("cell activation I_i = Tr(R E_i) was never read from the state (R-037)")
        if self.max_pairing_leakage > 1e-9:
            missing.append(f"pairing leakage exceeded 1e-9 ({self.max_pairing_leakage:.2e})")
        if self.max_vphys_violation > 1e-9:
            missing.append(f"V_phys = I/2 + P_cl fell below I/2 ({self.max_vphys_violation:.2e})")
        if require_learned_placement and self.placement_source != "learned":
            missing.append(f"placement_source={self.placement_source!r} (R-027 requires learned placement)")
        return (len(missing) == 0, missing)


class ObeliskSystem:
    """Unified, invariant-checked candidate realization on the 45-degree canon cone.

    Status: candidate-model dynamics & measurement layer (Gaussian coherent-state mixture
    (m, P_cl), R = m m^H + C, Parseval POVM, passive port instrument, pairing-preserving
    instruments, L2/L3 candidates, K_H) built strictly on top of canon geometry (two setpoints,
    d=0 silent default R-008). Activation is read from the state, I_i = Tr(R E_i) (R-037);
    there is no caller-supplied activation gate.
    """

    def __init__(
        self,
        axiom: str,
        cells: Sequence[SmoothCell],
        orders: Tuple[int, int, int] = (28, 24, 56),
        coalesced_policy: str = "silent",
        placement_source: str = "declared",
        tol: float = 1e-10,
        activation_tol: float = 1e-9,
        cell_weights: Optional[Sequence[float]] = None,
        roughness_scale: object = "low_mode",
        reference: Optional[ApexReference] = None,
        excitation_capacity: Optional[float] = None,
    ) -> None:
        if reference is not None and not isinstance(reference, ApexReference):
            raise TypeError("reference must be an ApexReference or None (legacy cell span)")
        if reference is not None and isinstance(roughness_scale, str) and roughness_scale != "none":
            raise ValueError("the apex realization needs fixed units: roughness_scale='none' or a positive number "
                             "(a scale read off H_A's own spectrum would divide out the declared reference)")
        if not isinstance(axiom, str) or not axiom.strip():
            raise ValueError("ObeliskSystem requires a non-empty apex axiom A (R-001).")
        if len(cells) == 0:
            raise ValueError("ObeliskSystem requires at least one SmoothCell.")
        if placement_source not in PLACEMENT_SOURCES:
            raise ValueError(
                f"placement_source must be one of {PLACEMENT_SOURCES}: 'learned' only when the cells' "
                "locations were fitted to data ([R-027]); hand-laid or rule-based cells are 'declared'"
            )
        if isinstance(roughness_scale, str):
            if roughness_scale not in ROUGHNESS_SCALES:
                raise ValueError(f"roughness_scale must be one of {ROUGHNESS_SCALES} or a positive number")
        elif not (isinstance(roughness_scale, (int, float)) and math.isfinite(roughness_scale) and roughness_scale > 0):
            raise ValueError("a numeric roughness_scale must be a finite positive reference scale")
        if excitation_capacity is not None:
            q_star = float(excitation_capacity)
            if not (math.isfinite(q_star) and q_star > 0.0):
                raise ValueError("excitation_capacity must be a finite positive Q* (canon 3.3 / R-046)")
            self.excitation_capacity: Optional[float] = q_star
        else:
            self.excitation_capacity = None

        self.axiom: str = axiom.strip()
        self.cells: Tuple[SmoothCell, ...] = tuple(cells)
        self.n_cells: int = len(self.cells)
        self.orders: Tuple[int, int, int] = orders
        self.coalesced_policy: str = coalesced_policy
        self.placement_source: str = placement_source
        self.tol: float = tol
        # Legacy one-particle reading: a cell counts as activated iff its share p_i = I_i / eta
        # exceeds activation_tol. The passive port instrument does not use it.
        self.activation_tol: float = float(activation_tol)

        # 0. Exterior quadrature weights w_j = nu(E_j): the column for region E_j is sqrt(w_j) phi_j.
        if cell_weights is None:
            w = np.ones(self.n_cells, dtype=float)
        else:
            w = np.asarray(cell_weights, dtype=float)
            if w.shape != (self.n_cells,) or not np.all(np.isfinite(w)) or np.any(w <= 0.0):
                raise ValueError(f"cell_weights must be {self.n_cells} finite positive numbers")
        self.cell_weights: np.ndarray = w
        sqrt_w = np.sqrt(w)
        D_w = np.diag(sqrt_w)

        # 1. Real 3D cone-volume smooth profiles (supports wide-span near-apex cells!)
        self.ops: SmoothOperators = smooth_operators(
            self.cells, orders=orders, coalesced_policy=coalesced_policy
        )
        self.points, self.weights = cone_quadrature(*orders)
        self.raw_values: np.ndarray = normalized_values(self.points, self.ops) * sqrt_w[None, :]

        # 2. Structural silence only: coalesced d = 0 cells (R-008, coalesced_policy="silent") carry
        #    no footprint. This is geometry, not activation; activation is read from the state (R-037).
        self.structural_mask: np.ndarray = np.array(
            [1.0 if flag else 0.0 for flag in self.ops.active], dtype=float
        )
        D_s = np.diag(self.structural_mask)
        self.G_raw: np.ndarray = D_w @ self.ops.G @ D_w
        self.A_raw: np.ndarray = D_w @ self.ops.A @ D_w
        self.G: np.ndarray = D_s @ self.G_raw @ D_s
        self.A: np.ndarray = D_s @ self.A_raw @ D_s
        self.gated_values: np.ndarray = self.raw_values * self.structural_mask[None, :]  # (N_quad, m)

        # 3. Active polar factors & whitened roughness L = S^+ A S^+
        self.reference: Optional[ApexReference] = reference
        self.apex: Optional[ApexInterior] = None
        if reference is not None:
            # The apex realization recomputes the cell block on its own (single) quadrature, so the whole
            # enriched Gram is one exact quadrature Gram; the cell block is the same construction as below.
            self.apex = build_apex_interior(self.cells, w, self.structural_mask, reference, tol=tol)
            self.G = self.apex.G_cell
            self.A = self.apex.A_cell
        r_data = roughness(self.G, self.A, tol=tol)
        self.S: np.ndarray = r_data["S"]
        self.S_pinv: np.ndarray = r_data["S_pinv"]
        self.Pi_cell: np.ndarray = r_data["Pi"]
        L_cell = r_data["L"]
        self.rank: int = int(r_data["rank"])
        self.eigvals_G: np.ndarray = r_data["eigvals_G"]
        # State space: z = (c, y). Legacy: y is empty and every object below equals its cell version.
        self.n_interior: int = 0 if self.apex is None else int(self.apex.n_interior)
        self.dim: int = self.n_cells + self.n_interior
        self.J: np.ndarray = np.vstack([np.eye(self.n_cells), np.zeros((self.n_interior, self.n_cells))])
        self.Pi: np.ndarray = self.J @ self.Pi_cell @ self.J.T
        self.P_c: np.ndarray = self.Pi.copy()                       # projector on the cell span
        if self.n_interior:
            self.Pi[self.n_cells:, self.n_cells:] = np.eye(self.n_interior)
        self.L: np.ndarray = L_cell if self.apex is None else self.apex.H_state
        self.G_state: np.ndarray = self.J @ self.G @ self.J.T       # sum_j b_j b_j^H lifted (native noise prior)
        self.state_rank: int = self.rank + self.n_interior
        self._Pi_real: np.ndarray = np.kron(np.eye(2), np.real(self.Pi))

        # self.L is the raw roughness in canon units (unit-height cone, [R-001]). L_norm = L / L_scale.
        #   "low_mode" (default): L_scale = the lowest positive Rayleigh-Ritz value of the gradient-energy
        #     form on supp(G). Ritz values converge from above under refinement of the span, so this scale
        #     is refinement-stable (ring 12 -> 24 -> 48: 22.362, 22.355, 22.355), whereas the median of the
        #     spectrum grows with the cell count (67.6, 143.3, 276.2): the top of the Ritz spectrum diverges.
        #     Caveat: the gradient form has no boundary condition, so a layout whose span approaches the
        #     constant field drives this value toward 0; check L_scale when the layout covers the cone.
        #   "median": the legacy scale (reproduces runs made before this change; not refinement-stable).
        #   "none": L_scale = 1, canon units (exactly invariant; the coefficient carries the scale).
        #   a positive number: a fixed declared reference scale, reused across refinements and hosts.
        # Any scale read off the model's own spectrum ("low_mode", "median") divides out absolute geometric
        # scale: for profiles contracted self-similarly toward the apex by c, G_c = G and L_c = L / c^2, and
        # the c^-2 cancels. Use "none" or a fixed number for any claim about absolute scale or across hosts.
        eigs_L = np.linalg.eigvalsh(self.L)
        pos_L = eigs_L[eigs_L > tol * max(1.0, float(np.max(np.abs(eigs_L))) if eigs_L.size else 1.0)]
        self.median_L: float = float(np.median(pos_L)) if pos_L.size > 0 else 1.0
        self.low_mode_L: float = float(np.min(pos_L)) if pos_L.size > 0 else 1.0
        self.roughness_scale: object = roughness_scale
        if isinstance(roughness_scale, str):
            self.L_scale: float = {"low_mode": self.low_mode_L, "median": self.median_L, "none": 1.0}[roughness_scale]
        else:
            self.L_scale = float(roughness_scale)
        self.L_norm: np.ndarray = self.L / self.L_scale
        self._J_theta: Optional[np.ndarray] = None
        self.azimuthal_symmetric_defect: Optional[float] = None

        # 4. Orthonormal interior field basis F (N_quad, dim) and compact paired encoder W
        # Legacy: Q acts as Pi on the interior subspace spanned by F = gated_values @ S_pinv, so
        # W = [Pi; Pi] / sqrt(2) on C^{2m} (interior rows, then exterior rows). Apex realization: the interior
        # rows carry the whole state (cells balanced, interior-only directions entirely interior) and the
        # exterior rows carry only the cell block: W = [diag(Pi_cell, I) / (sqrt2, 1); [Pi_cell / sqrt2, 0]].
        # W^H W = Pi in both cases.
        if self.apex is None:
            self.F: np.ndarray = field_basis(self.gated_values, self.G, tol=tol)
            self.W: np.ndarray = np.vstack([self.Pi, self.Pi]) / math.sqrt(2.0)
        else:
            self.F = self.apex.values(self.points)
            interior_rows = self.Pi.copy()
            interior_rows[: self.n_cells, : self.n_cells] /= math.sqrt(2.0)
            exterior_rows = np.hstack([self.Pi_cell / math.sqrt(2.0), np.zeros((self.n_cells, self.n_interior))])
            self.W = np.vstack([interior_rows, exterior_rows])

        # 5. Parseval-frame cell POVM effects {E_i}, lifted: sum_i E_i = P_c (the cell span), not Pi
        self.effects: List[np.ndarray] = [self.J @ e @ self.J.T for e in cell_effects(self.G, tol=tol)]

        # 6. Per-cell canonical geometric invariants (departure d and scale span Delta_s)
        self.departures: np.ndarray = np.array([c.a - c.b for c in self.cells], dtype=float)
        self.scale_spans: np.ndarray = np.array(
            [math.log((1.0 - c.b) / max(1.0 - c.a, 1e-12)) for c in self.cells], dtype=float
        )
        self.heights_a: np.ndarray = np.array([c.a for c in self.cells], dtype=float)
        self.heights_b: np.ndarray = np.array([c.b for c in self.cells], dtype=float)

        # 7. Telemetry & initial state (known coherent amplitude on supp(G))
        self.telemetry = ConstructionTelemetry(
            wide_span_cells=int(np.sum(self.scale_spans > math.log(2.0) + 1e-9)),
            placement_source=placement_source,
            a_realization="legacy_cell_span" if self.apex is None else "apex_extension",
        )
        self.mean: np.ndarray = np.zeros(self.dim, dtype=complex)
        self.P_cl: np.ndarray = np.zeros((2 * self.dim, 2 * self.dim), dtype=float)
        self.eta: float = 0.0
        self.rho: np.ndarray = np.zeros((self.dim, self.dim), dtype=complex)
        # Running Hermitian generator for L3 motion (canon 3.4 / R-046): default bridge / H_A until evolve sets one.
        self._running_H: np.ndarray = (
            self.S.astype(complex) if self.apex is None else (self.L / self.L_scale).astype(complex)
        )
        if self.rank > 0:
            self.set_pure_state(self.Pi @ (self.J @ np.ones(self.n_cells, dtype=complex)), eta=1.0)

    # ------------------------------------------------------------------
    # State: Gaussian coherent-state mixture (m, P_cl); R = m m^H + C; rho = R / eta
    # ------------------------------------------------------------------

    @property
    def amplitude(self) -> np.ndarray:
        """The mean coherent amplitude m (signed, phase-bearing). Zero when no first moment is known."""
        return self.mean

    def _set_moments(self, mean: np.ndarray, p_cl: np.ndarray) -> None:
        """Store (m, P_cl) restricted to supp(G) and refresh the derived R, eta, rho."""
        m_vec = self.Pi @ np.asarray(mean, dtype=complex)
        p = np.asarray(p_cl, dtype=float)
        p = self._Pi_real @ p @ self._Pi_real
        self.mean = m_vec
        self.P_cl = 0.5 * (p + p.T)
        R = np.outer(m_vec, m_vec.conj()) + complex_covariance(self.P_cl)
        R = 0.5 * (R + R.conj().T)
        eta = float(np.trace(R).real)
        if eta <= 1e-24:
            self.eta = 0.0
            self.rho = np.zeros((self.dim, self.dim), dtype=complex)
        else:
            self.eta = eta
            self.rho = R / eta
        self._record_state_telemetry()

    def set_pure_state(self, a: np.ndarray, eta: Optional[float] = None) -> None:
        """Set a known coherent amplitude: m = sqrt(eta) a_hat, P_cl = 0, so R = eta |a_hat><a_hat|."""
        a_arr = self._as_state_vector(a)
        if not np.all(np.isfinite(a_arr)):
            raise ValueError("amplitude a must be finite")
        if eta is not None:
            if not math.isfinite(float(eta)) or float(eta) < 0.0:
                raise ValueError("eta must be finite and nonnegative")
        a_proj = self.Pi @ a_arr
        norm_sq = float(np.vdot(a_proj, a_proj).real)
        zero_p = np.zeros((2 * self.dim, 2 * self.dim), dtype=float)
        if norm_sq <= 1e-24:
            self._set_moments(np.zeros(self.dim, dtype=complex), zero_p)
            return
        a_hat = a_proj / math.sqrt(norm_sq)
        eta_val = norm_sq if eta is None else float(eta)
        self._set_moments(math.sqrt(eta_val) * a_hat, zero_p)

    def set_gaussian_state(self, mean: np.ndarray, p_cl: np.ndarray) -> None:
        """Set the coherent-mixture state directly from its mean m and real covariance P_cl >= 0."""
        p = np.asarray(p_cl, dtype=float)
        if p.shape != (2 * self.dim, 2 * self.dim):
            raise ValueError(f"P_cl must have shape ({2 * self.dim}, {2 * self.dim})")
        if not np.all(np.isfinite(p)):
            raise ValueError("P_cl must be finite")
        if not np.all(np.isfinite(np.asarray(mean, dtype=complex))):
            raise ValueError("mean must be finite")
        p = 0.5 * (p + p.T)
        if float(np.linalg.eigvalsh(p).min()) < -1e-10:
            raise ValueError("P_cl must be positive semidefinite")
        self._set_moments(mean, p)

    def set_density_state(self, rho: np.ndarray, eta: float = 1.0) -> None:
        """Set R = eta * rho with no first moment: m = 0 and P_cl circular (Z = 0).

        A density matrix alone carries no sign or phase reference, so none is invented: the state
        is the phase-averaged coherent mixture with C = R. No eigenvector is chosen.
        """
        rho_arr = np.asarray(rho, dtype=complex)
        if not np.all(np.isfinite(rho_arr)):
            raise ValueError("rho must be finite")
        if not math.isfinite(float(eta)) or float(eta) <= 0.0:
            raise ValueError("eta must be finite and positive")
        rho_proj = self.Pi @ rho_arr @ self.Pi
        rho_proj = 0.5 * (rho_proj + rho_proj.conj().T)
        tr = float(np.trace(rho_proj).real)
        if float(np.linalg.eigvalsh(rho_proj).min()) < -1e-10 * max(1.0, abs(tr)):
            raise ValueError("rho must be positive semidefinite on supp(G)")
        zero_m = np.zeros(self.dim, dtype=complex)
        if tr <= 1e-24:
            self._set_moments(zero_m, np.zeros((2 * self.dim, 2 * self.dim)))
            return
        self._set_moments(zero_m, circular_covariance(float(eta) * rho_proj / tr))

    @property
    def R(self) -> np.ndarray:
        """Unnormalized state matrix R = m m^H + C = eta * rho."""
        return self.eta * self.rho

    @property
    def C(self) -> np.ndarray:
        """Complex covariance C = R - m m^H >= 0."""
        return complex_covariance(self.P_cl)

    @property
    def Z(self) -> np.ndarray:
        """Anomalous covariance Z = E[(alpha - m)(alpha - m)^T]."""
        return anomalous_covariance(self.P_cl)

    @property
    def V_phys(self) -> np.ndarray:
        """Physical quadrature covariance of the coherent mixture, V_phys = I/2 + P_cl >= I/2."""
        return 0.5 * np.eye(2 * self.dim) + self.P_cl

    def joint_state(self) -> np.ndarray:
        """Paired interior-exterior joint state Omega = W R W^H (balanced eta/2 trace split)."""
        return self.W @ self.R @ self.W.conj().T

    def current_pairing_leakage(self) -> float:
        """Pairing leakage ||Omega - Pi_W Omega Pi_W||_F (identically 0 on the code)."""
        if self.eta <= 0.0:
            return 0.0
        return float(pairing_leakage(self.W @ self.rho @ self.W.conj().T, self.W))

    def _record_state_telemetry(self) -> None:
        leak = self.current_pairing_leakage()
        if leak > self.telemetry.max_pairing_leakage:
            self.telemetry.max_pairing_leakage = leak
        im_norm = max(float(np.linalg.norm(np.imag(self.mean))), float(np.linalg.norm(np.imag(self.rho))))
        if im_norm > self.telemetry.max_phase_imag_norm:
            self.telemetry.max_phase_imag_norm = im_norm
        violation = max(0.0, -float(np.linalg.eigvalsh(self.P_cl).min()))
        if violation > self.telemetry.max_vphys_violation:
            self.telemetry.max_vphys_violation = violation

    def _as_state_vector(self, v: np.ndarray) -> np.ndarray:
        """A state-space vector. A cell-coordinate vector (length n_cells) is lifted by J (exact)."""
        arr = np.asarray(v, dtype=complex)
        if arr.shape == (self.dim,):
            return arr
        if arr.shape == (self.n_cells,):
            return self.J @ arr
        raise ValueError(f"expected a vector of length {self.dim} (state) or {self.n_cells} (cells)")

    def a_status(self) -> Dict[str, object]:
        """The four stages of A kept apart: supplied, realization selected, installed, engaged by this state.

        ``engaged`` reports state readings of the installed channel, not a verdict: E|q|^2 (the mean squared
        coefficient of the apex singular mode g in the field) and the non-cell intensity. The canon L1 value
        (measurement 3.1, R-040) is reported by readout(), not here.
        """
        ref = self.reference
        out: Dict[str, object] = {
            "axiom_label": self.axiom,
            "reference_declared": None if ref is None else ref.as_dict(),
            "realization_selected": None if ref is None else ref.realization,
            "installed": self.apex is not None,
            "installed_condition": ("friedrichs_cell_span_compression" if ref is None
                                    else ("friedrichs_declared" if ref.friedrichs else "finite_apex_alpha")),
        }
        if self.apex is not None:
            row = self.apex.singular_coefficient_row()
            R = self.R
            out["engaged"] = {
                "singular_coefficient_sq": (0.0 if row is None
                                            else float(np.real(row @ R @ row))),
                "non_cell_intensity": float(np.real(np.trace((self.Pi - self.P_c) @ R))),
                "total_intensity": float(np.real(np.trace(R))),
            }
        return out

    def state_dict(self) -> Dict[str, object]:
        """Complete saved state (construction + full enriched moments); see state_io."""
        from engine.coherent_bridge import state_io
        return state_io.system_state(self)

    @classmethod
    def from_state_dict(cls, d: Dict[str, object]) -> "ObeliskSystem":
        from engine.coherent_bridge import state_io
        return state_io.load_system(d)

    def _apply_linear(self, lin: np.ndarray) -> None:
        """Push the coherent mixture through alpha -> lin alpha: m -> lin m, P_cl -> L P_cl L^T."""
        lr = real_rep(lin)
        self._set_moments(lin @ self.mean, lr @ self.P_cl @ lr.T)

    # ------------------------------------------------------------------
    # Soft geometric Hamiltonian H_theta = f_theta(L) + E_theta & evolution
    # ------------------------------------------------------------------

    def build_hamiltonian(
        self,
        poly_coeffs: Sequence[float] = (0.0, 1.0),
        residual: Optional[np.ndarray] = None,
        residual_mode: str = "hermitian",
        theta_flow: float = 0.0,
        residual_bound: Optional[float] = None,
    ) -> np.ndarray:
        """Hermitian H_theta = sum_k c_k L_norm^k + (residual term) + i theta_flow J_theta, on supp(G).

        residual_mode="hermitian" (legacy default): the residual's Hermitian part E is added. Its real
            symmetric part can cancel f(L), so with native cells (identical G on cone and cylinder twin)
            any H on one host can be copied onto the other.
        residual_mode="antisymmetric": the residual must be a real antisymmetric J, and i Pi J Pi is added.
            Then Re H = f(L) exactly (only roughness is real-symmetric), coupling between the real and
            imaginary quadratures comes from f(L) alone, and H = i J is a real orthogonal flow
            (theory/dynamics/pre-benchmark-engineering-spec.md section 2). A complex or non-antisymmetric
            residual is rejected rather than silently projected.
        theta_flow: coefficient of the geometric antisymmetric generator J_theta (azimuthal_generator), the
            compressed azimuthal derivative: i J_theta generates rotation of the field about the cone axis.
            J_theta is in raw canon units and is not divided by L_scale. Its bound is against the raw L:
            J_theta^T J_theta <= L, which in the normalized units used by f is
            J_theta^T J_theta <= L_scale * L_norm (equivalently (J_theta / sqrt(L_scale)) bounded by L_norm).
        """
        if residual_mode not in RESIDUAL_MODES:
            raise ValueError(f"residual_mode must be one of {RESIDUAL_MODES}")
        coeffs = [float(c) for c in poly_coeffs]
        if not all(math.isfinite(c) for c in coeffs):
            raise ValueError("poly_coeffs must be finite")
        if not math.isfinite(float(theta_flow)):
            raise ValueError("theta_flow must be finite")
        if residual is not None and not np.all(np.isfinite(np.asarray(residual))):
            raise ValueError("residual must be finite")
        if residual is not None and self.apex is not None:
            # Apex realization: a learned/internal term is a bounded operator lifted whole; its physical norm
            # (coordinates are orthonormal in L^2) must not exceed a declared bound (theory note, X5).
            if residual_bound is None or not (math.isfinite(residual_bound) and residual_bound >= 0.0):
                raise ValueError("with the apex realization a residual needs a declared physical norm bound")
            rnorm = float(np.linalg.norm(np.asarray(residual, dtype=complex), 2))
            if rnorm > float(residual_bound) * (1.0 + 1e-12):
                raise ValueError(f"residual exceeds its declared physical bound ({rnorm:.4g} > {residual_bound:.4g})")
        H = np.zeros((self.dim, self.dim), dtype=complex)
        L_pow = self.Pi.astype(complex)
        for k, c_k in enumerate(coeffs):
            if k == 0:
                H = H + float(c_k) * self.Pi
            else:
                L_pow = L_pow @ self.L_norm
                H = H + float(c_k) * L_pow
        if residual is not None:
            E = np.asarray(residual)
            if residual_mode == "hermitian":
                E = E.astype(complex)
                E_herm = 0.5 * (E + E.conj().T)
                H = H + self.Pi @ E_herm @ self.Pi
            else:
                if np.iscomplexobj(E) and float(np.max(np.abs(np.imag(E)), initial=0.0)) > 0.0:
                    raise ValueError("residual_mode='antisymmetric' needs a real matrix J")
                J = np.real(E).astype(float)
                if J.shape != (self.dim, self.dim):
                    raise ValueError(f"J must have shape ({self.dim}, {self.dim})")
                if float(np.linalg.norm(J + J.T)) > 1e-12 * max(1.0, float(np.linalg.norm(J))):
                    raise ValueError("residual_mode='antisymmetric' needs J^T = -J")
                H = H + 1j * (self.Pi @ (0.5 * (J - J.T)) @ self.Pi)
        if theta_flow != 0.0:
            H = H + 1j * float(theta_flow) * self.azimuthal_generator()
        H = 0.5 * (H + H.conj().T)
        return self.Pi @ H @ self.Pi

    def azimuthal_generator(self) -> np.ndarray:
        """Geometric real antisymmetric J_theta = S^+ M_theta S^+ on supp(G) (cached).

        (M_theta)_ij = sqrt(w_i w_j) <phi_i, d_theta phi_j> over the cone volume, with d_theta = x d_y - y d_x
        at fixed (r, h). d_theta is the cone's rotational Killing field, so integration by parts in the
        periodic angle makes it antisymmetric; it is real for real profiles. J_theta is its compression onto
        the represented field, the same construction as L = S^+ A S^+. Since (e^{-u d_theta} f)(theta) =
        f(theta - u), e^{-u J_theta} rotates the represented field by +u about the axis (approximately: the
        span need not be closed under rotation; a 12-ring maps b_0 onto b_1 with overlap 0.974), and the
        flow of H = i c J_theta, U = e^{-i t H} = e^{c t J_theta}, rotates by -c t. The quadrature's symmetric defect ||M + M^T|| / ||M|| is stored
        in azimuthal_symmetric_defect, and the antisymmetric part is used. Silent cells give zero columns.
        """
        if self._J_theta is not None:
            return self._J_theta
        if self.apex is not None:
            # <u_a, d_theta u_b> on the resolved basis (cells, angular modes, apex mode), compressed onto z.
            self.azimuthal_symmetric_defect = 0.0
            self._J_theta = self.apex.Jtheta_state.copy()
            return self._J_theta
        pts = self.points
        d_theta = np.zeros_like(self.gated_values)
        sqrt_w = np.sqrt(self.cell_weights)
        for i, cell in enumerate(self.cells):
            if not (self.ops.active[i] and self.structural_mask[i] > 0.0):
                continue
            _, grad = profile_and_gradient(pts, cell)
            d_theta[:, i] = (pts[:, 0] * grad[:, 1] - pts[:, 1] * grad[:, 0]) / self.ops.norms[i] * sqrt_w[i]
        M = self.gated_values.T @ (self.weights[:, None] * d_theta)
        norm_m = float(np.linalg.norm(M))
        self.azimuthal_symmetric_defect = float(np.linalg.norm(M + M.T)) / norm_m if norm_m > 0.0 else 0.0
        J = self.S_pinv @ (0.5 * (M - M.T)) @ self.S_pinv
        self._J_theta = 0.5 * (J - J.T)
        return self._J_theta

    def cylinder_twin_operators(self, radius: float = 1.0) -> Dict[str, np.ndarray]:
        """Matched-G control: (L_norm, J_theta) of the same cells on the volume-preserving cylinder twin.

        The map (r, D, theta) -> (r' = R r / D, z = D^3 / (3 R^2), theta) carries the 45-degree interior onto
        the solid cylinder of radius R and preserves volume (theory/dynamics/native-cell-profiles.md, N2), so
        G, S, Pi, F and every native port are identical. Only the metric changes. The twin stiffness is the
        pulled-back gradient energy on the same quadrature,
            |grad phi|^2_cyl = (D/R)^2 phi_r^2 + (R/D)^4 (phi_D + (r/D) phi_r)^2 + (D/(R r))^2 phi_theta^2,
        compressed exactly like L: L_cyl = S^+ A_cyl S^+, then divided by the twin's own scale under the same
        roughness_scale rule ("none" -> 1, a number -> that number). The map fixes theta and preserves the
        measure, so <phi_i, d_theta phi_j> is unchanged and J_theta_cyl equals J_theta exactly; it is
        returned so callers swap both operators explicitly and can check the identity.
        """
        if self.apex is not None:
            raise ValueError("cylinder_twin_operators is a legacy cell-span diagnostic; the twin has no apex, so "
                             "it is undefined for the apex realization")
        R = float(radius)
        if not (math.isfinite(R) and R > 0.0):
            raise ValueError("radius must be finite and positive")
        pts, w = self.points, self.weights
        x, y = pts[:, 0], pts[:, 1]
        depth = 1.0 - pts[:, 2]
        r = np.hypot(x, y)
        if np.any(r <= 0.0) or np.any(depth <= 0.0):
            raise ValueError("cone quadrature must avoid the axis and the apex")
        m = self.n_cells
        g_r = np.zeros((len(w), m))
        g_z = np.zeros((len(w), m))
        g_t = np.zeros((len(w), m))
        sqrt_w = np.sqrt(self.cell_weights)
        for i, cell in enumerate(self.cells):
            if not (self.ops.active[i] and self.structural_mask[i] > 0.0):
                continue
            _, grad = profile_and_gradient(pts, cell)
            grad = grad / self.ops.norms[i] * sqrt_w[i]
            phi_r = (x * grad[:, 0] + y * grad[:, 1]) / r
            phi_d = -grad[:, 2]
            phi_t = x * grad[:, 1] - y * grad[:, 0]
            g_r[:, i] = (depth / R) * phi_r
            g_z[:, i] = (R / depth) ** 2 * (phi_d + (r / depth) * phi_r)
            g_t[:, i] = (depth / (R * r)) * phi_t
        A_cyl = g_r.T @ (w[:, None] * g_r) + g_z.T @ (w[:, None] * g_z) + g_t.T @ (w[:, None] * g_t)
        A_cyl = 0.5 * (A_cyl + A_cyl.T)
        L_cyl = self.S_pinv @ A_cyl @ self.S_pinv
        L_cyl = 0.5 * (L_cyl + L_cyl.T)
        if isinstance(self.roughness_scale, str):
            eigs = np.linalg.eigvalsh(L_cyl)
            pos = eigs[eigs > self.tol * max(1.0, float(np.max(np.abs(eigs))))]
            scale = {"low_mode": float(np.min(pos)) if pos.size else 1.0,
                     "median": float(np.median(pos)) if pos.size else 1.0,
                     "none": 1.0}[self.roughness_scale]
        else:
            scale = float(self.roughness_scale)
        return {
            "A_cyl": A_cyl,
            "L_cyl": L_cyl,
            "L_norm_cyl": L_cyl / scale,
            "L_scale_cyl": np.array(scale),
            "J_theta_cyl": self.azimuthal_generator().copy(),
        }

    def joint_generator(self, H: np.ndarray) -> np.ndarray:
        """Return exact pairing-preserving joint generator K_H satisfying K_H W = W H."""
        if self.apex is not None:
            # K_H = W H W^H satisfies K_H W = W H (W^H W = Pi) and commutes with the code projector W W^H.
            Hs = self.Pi @ (0.5 * (np.asarray(H, dtype=complex) + np.asarray(H, dtype=complex).conj().T)) @ self.Pi
            return self.W @ Hs @ self.W.conj().T
        # In the compact orthonormal interior basis (where B_compact = S), Q = Pi
        pg = pairing_generator(self.S, H)
        return pg["K_H"]

    def resolve_process_diffusion(self, process_noise: ProcessNoise) -> np.ndarray:
        """Resolve a ProcessNoise spec into a symmetric PSD 2n x 2n quadrature rate D_r on supp(G)."""
        if not isinstance(process_noise, ProcessNoise):
            raise TypeError("process_noise must be a ProcessNoise instance or None")
        if process_noise.source_kind == "declared_sources":
            b = np.asarray(process_noise.B_in, dtype=complex)
            if b.ndim == 1:
                b = b[:, None]
            if b.shape[0] == self.n_cells and self.dim != self.n_cells:
                b = self.J @ b                                   # cell-coordinate sources, lifted exactly
            if b.shape[0] != self.dim:
                raise ValueError(f"B_in must have {self.dim} (state) or {self.n_cells} (cell) rows, got {b.shape[0]}")
            b_proj = self.Pi @ b
            d_c = (b_proj * process_noise.rates[None, :]) @ b_proj.conj().T
            d_c = 0.5 * (d_c + d_c.conj().T)
            d_r = real_rep(d_c)
        elif process_noise.source_kind == "distributed_innovation_prior":
            # q Re(G) = sum_j q w_j b_j b_j^H over active native ports (already quadrature-weighted).
            d_c = float(process_noise.scalar_q) * np.real(self.G_state).astype(complex)
            d_r = real_rep(self.Pi @ d_c @ self.Pi)
        elif process_noise.source_kind == "complex_matrix":
            d_c = np.asarray(process_noise.D_complex, dtype=complex)
            if d_c.shape == (self.n_cells, self.n_cells) and self.dim != self.n_cells:
                d_c = self.J @ d_c @ self.J.T
            if d_c.shape != (self.dim, self.dim):
                raise ValueError(f"D_complex must have shape ({self.dim}, {self.dim})")
            d_c = self.Pi @ d_c @ self.Pi
            d_c = 0.5 * (d_c + d_c.conj().T)
            tr_c = float(np.real(np.trace(d_c)))
            if float(np.linalg.eigvalsh(d_c).min()) < -1e-10 * max(1.0, abs(tr_c)):
                raise ValueError("D_complex must be positive semidefinite on supp(G)")
            d_r = real_rep(d_c)
        elif process_noise.source_kind == "real_matrix":
            d_r = np.asarray(process_noise.D_real, dtype=float)
            if d_r.shape != (2 * self.dim, 2 * self.dim):
                raise ValueError(f"D_real must have shape ({2 * self.dim}, {2 * self.dim})")
            d_r = self._Pi_real @ d_r @ self._Pi_real
            d_r = 0.5 * (d_r + d_r.T)
            tr_r = float(np.trace(d_r))
            if float(np.linalg.eigvalsh(d_r).min()) < -1e-10 * max(1.0, abs(tr_r)):
                raise ValueError("D_real must be positive semidefinite on supp(G)")
        else:
            raise ValueError(f"unknown ProcessNoise source_kind {process_noise.source_kind!r}")
        d_r = self._Pi_real @ (0.5 * (d_r + d_r.T)) @ self._Pi_real
        return 0.5 * (d_r + d_r.T)

    def van_loan_step(
        self,
        gen: np.ndarray,
        dt: float,
        process_noise: Optional[ProcessNoise] = None,
    ) -> Tuple[np.ndarray, np.ndarray]:
        """Exact Gaussian discrete step (X_c, Q_d) for drift -gen and optional ProcessNoise over dt.

        Uses Van Loan's 4n x 4n block exponential so Q_d = int_0^dt e^{F_r s} D_r e^{F_r^T s} ds >= 0
        with F_r = real_rep(-Pi gen Pi) and D_r restricted to supp(G).
        """
        dt_f = float(dt)
        gen_eff = self.Pi @ np.asarray(gen, dtype=complex) @ self.Pi
        if process_noise is not None and dt_f < 0.0:
            raise ValueError("step duration must be nonnegative when process_noise is supplied")

        X_c = self.Pi @ expm(-dt_f * gen_eff) @ self.Pi
        dim_r = 2 * self.dim
        if process_noise is None or dt_f == 0.0:
            if process_noise is not None:
                self.resolve_process_diffusion(process_noise)
            return X_c, np.zeros((dim_r, dim_r), dtype=float)

        D_r = self.resolve_process_diffusion(process_noise)
        if float(np.max(np.abs(D_r))) == 0.0:
            return X_c, np.zeros((dim_r, dim_r), dtype=float)

        F_r = real_rep(-gen_eff)
        block = np.zeros((2 * dim_r, 2 * dim_r), dtype=float)
        block[:dim_r, :dim_r] = -F_r * dt_f
        block[:dim_r, dim_r:] = D_r * dt_f
        block[dim_r:, dim_r:] = F_r.T * dt_f
        em = expm(block)
        e12 = em[:dim_r, dim_r:]
        e22 = em[dim_r:, dim_r:]
        Q_d = e22.T @ e12
        Q_d = self._Pi_real @ (0.5 * (Q_d + Q_d.T)) @ self._Pi_real
        Q_d = 0.5 * (Q_d + Q_d.T)
        # Clean tiny negative numerical roundoff from expm while rejecting genuine indefiniteness.
        w_q, v_q = np.linalg.eigh(Q_d)
        scale_q = max(1.0, float(np.max(np.abs(w_q))) if w_q.size else 1.0)
        if float(w_q.min()) < -1e-10 * scale_q:
            raise FloatingPointError(f"Van Loan covariance had negative eigenvalue {float(w_q.min()):.3e}")
        if float(w_q.min()) < 0.0:
            w_q = np.maximum(w_q, 0.0)
            Q_d = (v_q * w_q[None, :]) @ v_q.T
            Q_d = 0.5 * (Q_d + Q_d.T)
        return X_c, Q_d

    def _propagate_gaussian(
        self,
        gen: np.ndarray,
        dt: float,
        process_noise: Optional[ProcessNoise] = None,
    ) -> Tuple[np.ndarray, np.ndarray, np.ndarray]:
        """Shared Gaussian propagation step used by ObeliskSystem.evolve() and ConstitutiveMemorySystem.step()."""
        X_c, Q_d = self.van_loan_step(gen, dt, process_noise=process_noise)
        X_r = real_rep(X_c)
        self._set_moments(X_c @ self.mean, X_r @ self.P_cl @ X_r.T + Q_d)
        self.telemetry.propagations += 1
        if process_noise is not None:
            self.telemetry.process_noise_steps += 1
            self.telemetry.last_process_noise_source = process_noise.label or process_noise.source_kind
        return X_c, X_r, Q_d

    def stationary_covariance(
        self,
        H: np.ndarray,
        gamma: float = 0.0,
        process_noise: Optional[ProcessNoise] = None,
        K_loss: Optional[np.ndarray] = None,
    ) -> np.ndarray:
        """Stationary quadrature covariance P_inf >= 0 solving F_r P + P F_r^T + D_r = 0 on supp(G)."""
        dim_r = 2 * self.dim
        if process_noise is None or self.rank == 0:
            return np.zeros((dim_r, dim_r), dtype=float)
        D_r = self.resolve_process_diffusion(process_noise)
        if float(np.max(np.abs(D_r))) == 0.0:
            return np.zeros((dim_r, dim_r), dtype=float)
        H_eff = self.Pi @ (0.5 * (H + H.conj().T)) @ self.Pi
        if K_loss is None:
            gamma_f = float(gamma)
            if gamma_f <= 0.0:
                raise ValueError("stationary_covariance requires strictly positive loss gamma > 0 or K_loss > 0")
            K_eff = gamma_f * self.Pi.astype(complex)
        else:
            K_eff = self.Pi @ (0.5 * (K_loss + K_loss.conj().T)) @ self.Pi
        F_r = real_rep(-(K_eff + 1j * H_eff))
        ev, vec = np.linalg.eigh(self._Pi_real)
        U_r = vec[:, ev > 0.5]
        F_act = U_r.T @ F_r @ U_r
        D_act = U_r.T @ D_r @ U_r
        if float(np.max(np.real(np.linalg.eigvals(F_act)))) >= -1e-12:
            raise ValueError("drift is not strictly Hurwitz on supp(G); stationary covariance does not exist")
        P_act = solve_continuous_lyapunov(F_act, -0.5 * (D_act + D_act.T))
        P_act = 0.5 * (P_act + P_act.T)
        w_p, v_p = np.linalg.eigh(P_act)
        if float(w_p.min()) < -1e-10 * max(1.0, float(np.max(np.abs(w_p)))):
            raise FloatingPointError("Lyapunov solution was not positive semidefinite")
        if float(w_p.min()) < 0.0:
            P_act = (v_p * np.maximum(w_p, 0.0)[None, :]) @ v_p.T
        P_inf = U_r @ P_act @ U_r.T
        return 0.5 * (P_inf + P_inf.T)

    def _motion_hamiltonian(self, H: np.ndarray) -> np.ndarray:
        """Project the energy-shift-equivalent Hamiltonian used for L3."""
        h = center_hamiltonian(H)
        h = self.Pi @ (0.5 * (h + h.conj().T)) @ self.Pi
        if 0 < self.state_rank < self.dim:
            # Inactive zero modes must not set the resolution of the active spectrum.
            h -= (float(np.trace(h).real) / self.state_rank) * self.Pi
        return h

    def evolve(
        self,
        u: float,
        H: Optional[np.ndarray] = None,
        gamma: float = 0.0,
        process_noise: Optional[ProcessNoise] = None,
    ) -> None:
        """Propagate by step u under H, passive loss gamma >= 0, and optional declared ProcessNoise.

        Deterministic part: m -> e^{-gamma u} U m, P_cl -> e^{-2 gamma u} U_r P_cl U_r^T + Q_d,
        where Q_d is the Van Loan integrated covariance of ``process_noise``. Without
        ``process_noise``, pure loss adds no uncertainty.
        """
        if H is None:
            # Legacy default: the bridge generator sqrt(G) = S. Apex realization: the principal operator H_A.
            H_eff = self.S.astype(complex) if self.apex is None else (self.L / self.L_scale).astype(complex)
        else:
            H_eff = self.Pi @ (0.5 * (H + H.conj().T)) @ self.Pi
        u_f = float(u)
        if not (math.isfinite(u_f) and math.isfinite(float(gamma))):
            raise ValueError("u and gamma must be finite")
        H_motion = H_eff if H is None else self._motion_hamiltonian(H)
        loss_rate = max(float(gamma), 0.0) if u_f >= 0.0 else 0.0
        gen = loss_rate * self.Pi.astype(complex) + 1j * H_eff
        self._propagate_gaussian(gen, u_f, process_noise=process_noise)
        self._running_H = H_motion

    # ------------------------------------------------------------------
    # Activation (R-037): read from the state, never supplied by the caller
    # ------------------------------------------------------------------

    def activation(self) -> Dict[str, np.ndarray]:
        """Per-cell activation I_i = Tr(R E_i) = eta * p_i, read from the current state.

        A cell is activated iff p_i > activation_tol (legacy one-particle reading). The bridge
        dynamics move amplitude between cells, so activation changes with the state.
        """
        self.telemetry.activation_reads += 1
        if self.eta <= 0.0:
            p = np.zeros(self.n_cells, dtype=float)
        else:
            p = self.predict_cell_probabilities()
        intensities = self.eta * p
        active = p > self.activation_tol
        non_cell = float(self.eta - float(np.sum(intensities))) if self.n_interior else 0.0
        return {"eta": self.eta, "intensities": intensities, "probabilities": p, "active": active,
                "non_cell_intensity": max(non_cell, 0.0),
                "non_cell_fraction": (max(non_cell, 0.0) / self.eta) if self.eta > 0.0 else 0.0}

    def fire_cell(self, rng: Optional[np.random.Generator] = None, outcome: Optional[int] = None) -> Dict[str, object]:
        """Cell-resolved Lueders instrument {E_i^(1/2)}: which cell fires is decided by the Born rule.

        Outcome i occurs with probability p_i = Tr(rho E_i); the state becomes
        E_i^(1/2) rho E_i^(1/2) / p_i (pairing preserved, eta unchanged). Pass ``outcome`` to
        condition on an outcome the domain actually recorded; otherwise it is sampled with ``rng``.
        """
        if outcome is not None:
            if outcome == "interior" and self.n_interior:
                outcome = self.n_cells  # the declared non-cell outcome of the apex configuration
            if isinstance(outcome, (bool, np.bool_)) or not isinstance(outcome, (int, np.integer)):
                raise ValueError(f"outcome must be an integer cell index, got {outcome!r}")
            upper = self.n_cells + (1 if self.n_interior else 0)
            if not 0 <= int(outcome) < upper:
                raise ValueError(f"outcome {int(outcome)} out of range [0, {upper})")
        act = self.activation()
        p = act["probabilities"]
        if self.n_interior:
            # Complete instrument: the cell effects sum to P_c; the remaining effect Pi - P_c ("interior")
            # is an outcome of its own. Non-cell probability is never redistributed among cells.
            p_int = max(0.0, 1.0 - float(p.sum())) if self.eta > 0.0 else 0.0
            if outcome is None:
                gen = rng if rng is not None else np.random.default_rng()
                probs = np.append(p, p_int)
                outcome = int(gen.choice(self.n_cells + 1, p=probs / float(probs.sum())))
            if outcome == self.n_cells:
                res = self.apply_instrument([self.Pi - self.P_c])
                self.telemetry.cell_firings += 1
                return {"fired": None, "interior": True, "prob": res["prob"], "probabilities": p,
                        "interior_probability": p_int}
        if float(p.sum()) <= 0.0:
            return {"fired": None, "prob": 0.0, "probabilities": p}
        if outcome is None:
            gen = rng if rng is not None else np.random.default_rng()
            outcome = int(gen.choice(self.n_cells, p=p / float(p.sum())))
        e = self.effects[int(outcome)]
        norm = math.sqrt(max(float(np.real(np.trace(e))), 0.0))
        if norm <= 0.0:
            raise ValueError(f"cell {outcome} has no effect (structurally silent)")
        kraus = e / norm  # E_i = v v^H  =>  E_i^(1/2) = E_i / |v|
        res = self.apply_instrument([kraus])
        self.telemetry.cell_firings += 1
        return {"fired": int(outcome), "prob": res["prob"], "probabilities": p}

    def observe(self, likelihood: Sequence[float], noncell_likelihood: Optional[float] = None) -> Dict[str, object]:
        """Condition on an observed outcome y with cell likelihoods q_i = q(y | i) in [0, 1].

        Effect F_y = sum_i q_i E_i, Kraus F_y^(1/2); p(y) = Tr(rho F_y). The posterior activation
        is read from the conditioned state, so the data decide *what* was seen and the state decides
        *which cells* it came from. eta is unchanged (conditioning reshapes, it does not add amount).
        """
        q = np.asarray(likelihood, dtype=float)
        if q.shape != (self.n_cells,) or np.any(q < 0.0) or np.any(q > 1.0):
            raise ValueError(f"likelihood must have shape ({self.n_cells},) with entries in [0, 1]")
        F = sum(float(q[i]) * self.effects[i] for i in range(self.n_cells))
        if self.n_interior:
            # The cell effects sum to P_c, not Pi: the device's response to intensity outside the cell span must
            # be declared, not invented (noncell_likelihood = q(y | no cell)).
            if noncell_likelihood is None or not (0.0 <= float(noncell_likelihood) <= 1.0):
                raise ValueError("with interior-only directions, observe() needs noncell_likelihood in [0, 1]")
            F = F + float(noncell_likelihood) * (self.Pi - self.P_c)
        F = 0.5 * (F + F.conj().T)
        ev, vc = np.linalg.eigh(F)
        kraus = (vc * np.sqrt(np.clip(ev, 0.0, None))) @ vc.conj().T
        res = self.apply_instrument([kraus])
        post = self.activation()
        return {"prob": res["prob"], "model_mismatch": res["model_mismatch"], "posterior": post}

    # ------------------------------------------------------------------
    # Passive beam-splitter port: exact Gaussian conditioning + contraction T_e
    # ------------------------------------------------------------------

    def _port_direction(self, port_vec: np.ndarray) -> np.ndarray:
        pv = self._as_state_vector(port_vec)
        if not np.all(np.isfinite(pv)):
            raise ValueError("port direction must be finite")
        b = self.Pi @ pv
        nb = float(np.linalg.norm(b))
        if nb <= 1e-12:
            raise ValueError("port direction has no component on the active modes supp(G)")
        return b / nb

    def native_port(self, j: int) -> np.ndarray:
        """Normalized native footprint direction of cell j in logical coordinates, S e_j / |S e_j|."""
        return self._port_direction(self.J @ self.S[:, int(j)])

    def cell_port(self, j: int) -> np.ndarray:
        """Normalized whitened cell direction Pi e_j / |Pi e_j| (the Parseval effect's direction)."""
        return self._port_direction(self.J @ self.Pi_cell[:, int(j)])

    def port_intensity(self, port_vec: np.ndarray, zeta: float = 0.0) -> float:
        """Expected emitted count I_e = (1 - zeta) b^H R b at a passive port with retained power zeta."""
        b = self._port_direction(port_vec)
        return float((1.0 - float(zeta)) * np.real(np.vdot(b, self.R @ b)))

    def predict_port_reading(
        self,
        port_vec: np.ndarray,
        zeta: float,
        obs_var: float = 0.0,
        phase: float = 0.0,
    ) -> Dict[str, float]:
        """Predictive law of the next homodyne reading at a passive port, without changing the state.

        y ~ N(y_pred, predictive_var), y_pred = sqrt(2 (1 - zeta)) Re(e^{-i phase} b^H m),
        predictive_var = h P_cl h^T + 1/2 + obs_var (the same quantities passive_port_observe uses).
        """
        z = float(zeta)
        if not (math.isfinite(z) and 0.0 <= z <= 1.0):
            raise ValueError("zeta (retained power) must lie in [0, 1]")
        ov = float(obs_var)
        if not (math.isfinite(ov) and ov >= 0.0):
            raise ValueError("obs_var must be finite and nonnegative")
        if not math.isfinite(float(phase)):
            raise ValueError("phase must be finite")
        b = self._port_direction(port_vec)
        g = np.exp(1j * float(phase)) * b
        h = math.sqrt(1.0 - z) * np.concatenate([g.real, g.imag])
        mu = to_quadratures(self.mean)
        return {
            "y_pred": float(h @ mu),
            "predictive_var": float(h @ self.P_cl @ h) + 0.5 + ov,
        }

    def apply_unread_tap(self, port_vec: np.ndarray, zeta: float) -> Dict[str, float]:
        """Apply the unconditional passive beam-splitter channel alpha -> T_e alpha (output traced out)."""
        z = float(zeta)
        if not (math.isfinite(z) and 0.0 <= z <= 1.0):
            raise ValueError("zeta (retained power) must lie in [0, 1]")
        b = self._port_direction(port_vec)
        eta_before = self.eta
        T_e = np.eye(self.dim, dtype=complex) + (math.sqrt(z) - 1.0) * np.outer(b, b.conj())
        self._apply_linear(T_e)
        self.telemetry.unread_taps += 1
        return {"eta_before": eta_before, "eta_after": self.eta, "energy_extracted": eta_before - self.eta}

    def passive_port_observe(
        self,
        port_vec: np.ndarray,
        y_obs: float,
        zeta: float,
        obs_var: float = 0.0,
        phase: float = 0.0,
    ) -> Dict[str, object]:
        """Homodyne reading of a passive beam-splitter tap on port b, then the retained field.

        The tap |alpha>|0> -> |T_e alpha>|beta_e(alpha)> with T_e = I + (sqrt(zeta) - 1) b b^H and
        beta_e = sqrt(1 - zeta) b^H alpha. The output quadrature at reference phase ``phase`` gives
        y | alpha ~ N(sqrt(2) Re[e^{-i phase} beta_e], 1/2 + obs_var): the 1/2 is the output vacuum,
        obs_var any added classical detector noise. The coherent-mixture prior is conditioned exactly
        (linear-Gaussian), then pushed through T_e. If I_e = (1 - zeta) b^H R b = 0 the gain and the
        contraction both vanish identically: no update and no disturbance, with no cutoff.
        """
        z = float(zeta)
        if not (math.isfinite(z) and 0.0 <= z <= 1.0):
            raise ValueError("zeta (retained power) must lie in [0, 1]")
        ov = float(obs_var)
        if not (math.isfinite(ov) and ov >= 0.0):
            raise ValueError("obs_var must be finite and nonnegative")
        if y_obs is None:
            raise ValueError("y_obs must be a finite number (use apply_unread_tap for an unread tap)")
        y_val = float(y_obs)
        if not math.isfinite(y_val):
            raise ValueError("y_obs must be finite")
        if not math.isfinite(float(phase)):
            raise ValueError("phase must be finite")
        b = self._port_direction(port_vec)
        intensity_before = float((1.0 - z) * np.real(np.vdot(b, self.R @ b)))
        eta_before = self.eta

        g = np.exp(1j * float(phase)) * b  # Re(g^H alpha) = Re(e^{-i phase} b^H alpha)
        h = math.sqrt(1.0 - z) * np.concatenate([g.real, g.imag])
        mu = to_quadratures(self.mean)
        P = self.P_cl
        noise = 0.5 + float(obs_var)
        y_pred = float(h @ mu)
        s = float(h @ P @ h) + noise
        nu = float(y_obs) - y_pred
        K = (P @ h) / s
        mu_post = mu + K * nu
        I_K = np.eye(P.shape[0]) - np.outer(K, h)
        P_post = I_K @ P @ I_K.T + noise * np.outer(K, K)  # Joseph form: PSD by construction

        T_e = np.eye(self.dim, dtype=complex) + (math.sqrt(z) - 1.0) * np.outer(b, b.conj())
        T_r = real_rep(T_e)
        mean_before = self.mean.copy()
        P_before = P.copy()
        self._set_moments(from_quadratures(T_r @ mu_post), T_r @ P_post @ T_r.T)
        self.telemetry.passive_port_reads += 1
        return {
            "y_pred": y_pred,
            "innovation": nu,
            "predictive_var": s,
            "log_likelihood": float(-0.5 * (math.log(2.0 * math.pi * s) + nu * nu / s)),
            "port_intensity": intensity_before,
            "eta_before": eta_before,
            "eta_after": self.eta,
            "delta_mean_norm": float(np.linalg.norm(self.mean - mean_before)),
            "delta_P_norm": float(np.linalg.norm(self.P_cl - P_before)),
        }

    # ------------------------------------------------------------------
    # Classical nondestructive native-port observation (no T_e contraction)
    # ------------------------------------------------------------------

    def _classical_obs_vector(
        self,
        port_vec: np.ndarray,
        phase: float = 0.0,
        scale: float = 1.0,
    ) -> Tuple[np.ndarray, np.ndarray]:
        """Return (unit_port b, real observation row h) with h @ mu = scale * Re(e^{-i phase} b^H m)."""
        sc = float(scale)
        ph = float(phase)
        if not (math.isfinite(sc) and math.isfinite(ph)):
            raise ValueError("scale and phase must be finite")
        b = self._port_direction(port_vec)
        g = np.exp(1j * ph) * b
        h = (sc / math.sqrt(2.0)) * np.concatenate([g.real, g.imag])
        return b, h

    def predict_classical_port_reading(
        self,
        port_vec: np.ndarray,
        obs_var: float,
        phase: float = 0.0,
        scale: float = 1.0,
        offset: float = 0.0,
    ) -> Dict[str, float]:
        """Predictive law of a classical nondestructive native-port reading (no vacuum floor).

        ``obs_var`` is the required declared observation-noise variance R_obs = sigma_sensor^2
        (not standard deviation; >= 0, finite). Explicit 0.0 is allowed for an intentionally
        noiseless sensor when h P_cl h^T > 0. Classical sensor noise never adds the 1/2 optical
        homodyne vacuum floor.

        y ~ N(y_pred, predictive_var), y_pred = offset + scale * Re(e^{-i phase} b^H m),
        predictive_var = h P_cl h^T + obs_var, with h = (scale / sqrt(2)) (Re g, Im g).
        """
        ov = float(obs_var)
        off = float(offset)
        if not math.isfinite(ov) or ov < 0.0:
            raise ValueError("obs_var (sensor noise variance) must be finite and nonnegative")
        if not math.isfinite(off):
            raise ValueError("offset must be finite")
        _, h = self._classical_obs_vector(port_vec, phase=phase, scale=scale)
        mu = to_quadratures(self.mean)
        return {
            "y_pred": off + float(h @ mu),
            "predictive_var": float(h @ self.P_cl @ h) + ov,
        }

    def classical_port_observe(
        self,
        port_vec: np.ndarray,
        y_obs: Optional[float],
        obs_var: float,
        phase: float = 0.0,
        scale: float = 1.0,
        offset: float = 0.0,
    ) -> Dict[str, object]:
        """Classical nondestructive Gaussian conditioning at a native port (no T_e contraction).

        ``obs_var`` is the required declared observation-noise variance R_obs = sigma_sensor^2
        (not standard deviation; >= 0, finite). Updates (m, P_cl) by Joseph-form conditioning on
        y = offset + h mu + eps, eps ~ N(0, obs_var), without applying the quantum tap's
        retained-field contraction T_e and without adding a 1/2 output-vacuum floor. Explicit
        obs_var = 0.0 is supported whenever S = h P_cl h^T > 0; if S = 0, deterministic
        conditioning/NLL is rejected explicitly. Missing observations (y_obs is None or
        non-finite) skip conditioning without altering the state. Instantaneous R-026 silence
        holds: if b^H R b = 0 then P_cl h^T = 0, so gain k = 0 and the state is untouched.
        """
        ov = float(obs_var)
        off = float(offset)
        if not math.isfinite(ov) or ov < 0.0:
            raise ValueError("obs_var (sensor noise variance) must be finite and nonnegative")
        if not math.isfinite(off):
            raise ValueError("offset must be finite")
        b, h = self._classical_obs_vector(port_vec, phase=phase, scale=scale)
        intensity_before = float(np.real(np.vdot(b, self.R @ b)))
        eta_before = self.eta
        mu = to_quadratures(self.mean)
        P = self.P_cl
        y_pred = off + float(h @ mu)
        s = float(h @ P @ h) + ov

        if y_obs is None or not math.isfinite(float(y_obs)):
            return {
                "missing": True,
                "y_pred": y_pred,
                "innovation": None,
                "predictive_var": s,
                "log_likelihood": 0.0,
                "port_intensity": intensity_before,
                "eta_before": eta_before,
                "eta_after": self.eta,
                "delta_mean_norm": 0.0,
                "delta_P_norm": 0.0,
            }

        if s <= 1e-24:
            raise ValueError(
                "classical_port_observe requires strictly positive predictive variance "
                "S = h P_cl h^T + obs_var > 0 (deterministic S = 0 cannot evaluate Gaussian NLL)"
            )

        nu = float(y_obs) - y_pred
        K = (P @ h) / s
        mu_post = mu + K * nu
        I_K = np.eye(P.shape[0]) - np.outer(K, h)
        P_post = I_K @ P @ I_K.T + ov * np.outer(K, K)

        mean_before = self.mean.copy()
        P_before = P.copy()
        self._set_moments(from_quadratures(mu_post), P_post)
        self.telemetry.classical_port_reads += 1
        return {
            "missing": False,
            "y_pred": y_pred,
            "innovation": nu,
            "predictive_var": s,
            "log_likelihood": float(-0.5 * (math.log(2.0 * math.pi * s) + nu * nu / s)),
            "port_intensity": intensity_before,
            "eta_before": eta_before,
            "eta_after": self.eta,
            "delta_mean_norm": float(np.linalg.norm(self.mean - mean_before)),
            "delta_P_norm": float(np.linalg.norm(self.P_cl - P_before)),
        }

    # ------------------------------------------------------------------
    # Coherent displacement write D(f): m -> m + f, C unchanged
    # ------------------------------------------------------------------

    def coherent_write(self, f: np.ndarray) -> Dict[str, float]:
        """Coherent drive along f: m' = m + f, C' = C, eta' - eta = 2 Re<m, f> + ||f||^2.

        A phase-opposed drive lowers eta (destructive interference); the change is signed.
        """
        f_arr = self._as_state_vector(f)
        if not np.all(np.isfinite(f_arr)):
            raise ValueError("coherent write f must be finite")
        f_vec = self.Pi @ f_arr
        predicted = float(2.0 * np.real(np.vdot(self.mean, f_vec)) + np.real(np.vdot(f_vec, f_vec)))
        eta_before = self.eta
        self._set_moments(self.mean + f_vec, self.P_cl)
        self.telemetry.coherent_writes += 1
        return {"delta_eta": self.eta - eta_before, "predicted_delta_eta": predicted}

    # ------------------------------------------------------------------
    # Legacy reciprocal observer (frozen isotropic gain) + one-particle instruments
    # ------------------------------------------------------------------

    def reciprocal_update(
        self,
        obs_indices: Sequence[int],
        y_obs: Sequence[float],
        eta_step: float = 0.8,
        r_obs: float = 0.05,
    ) -> Dict[str, object]:
        """Reciprocal observer write-back (ReciprocalObserver.lean R1-R3), gated by activation.

        Legacy frozen-gain observer: its gain equals a Kalman gain with prior covariance eta_step * I
        reset at every reading. ``obs_indices`` say which cells a reading is read through (the domain
        placement, R-027); only cells the state has activated read and write; readings at unactivated
        cells are returned as ``silent``. The correction is applied to the mean m as a coherent
        displacement (C unchanged), so the sign of m is always the stored one.
        """
        idx_raw = np.asarray(obs_indices)
        if idx_raw.size == 0:
            idx_all = np.zeros(0, dtype=int)
        else:
            if idx_raw.ndim != 1 or idx_raw.dtype.kind not in "iu":
                raise ValueError("obs_indices must be a 1-D sequence of integers")
            idx_all = idx_raw.astype(int)
            if int(idx_all.min()) < 0 or int(idx_all.max()) >= self.n_cells:
                raise ValueError(f"obs_indices must lie in [0, {self.n_cells}); negative indices are not allowed")
        y_all = np.asarray(y_obs, dtype=float)
        if y_all.shape != idx_all.shape:
            raise ValueError("y_obs must have the same shape as obs_indices")
        if not np.all(np.isfinite(y_all)):
            raise ValueError("y_obs must be finite")
        if not (math.isfinite(float(eta_step)) and math.isfinite(float(r_obs))):
            raise ValueError("eta_step and r_obs must be finite")
        active = self.activation()["active"]
        keep = active[idx_all] if idx_all.size else np.zeros(0, dtype=bool)
        idx, y = idx_all[keep], y_all[keep]
        silent = idx_all[~keep]
        self.telemetry.silent_writes_blocked += int(silent.size)
        if idx.size == 0:
            return {"y_hat": np.array([]), "residual": np.array([]), "delta_a_norm": 0.0,
                    "written": idx, "silent": silent}

        M = np.zeros((idx.size, self.n_cells), dtype=float)
        for row, col in enumerate(idx):
            M[row, int(col)] = 1.0

        y_hat = M @ np.real(self.S @ self.mean[: self.n_cells])
        nu = y - y_hat
        R_mat = float(r_obs) * np.eye(idx.size, dtype=float)
        v = np.linalg.solve(R_mat + float(eta_step) * (M @ self.G @ M.T), nu)
        delta_a = self.Pi @ (self.J @ (float(eta_step) * (self.S @ M.T @ v)))

        self._set_moments(self.mean + delta_a, self.P_cl)
        self.telemetry.reciprocal_updates += 1
        return {
            "y_hat": y_hat,
            "residual": nu,
            "delta_a_norm": float(np.linalg.norm(delta_a)),
            "written": idx,
            "silent": silent,
        }

    def apply_instrument(
        self,
        branch_kraus: Sequence[np.ndarray],
        all_branches_to_validate: Optional[Sequence[Sequence[np.ndarray]]] = None,
    ) -> Dict[str, object]:
        """Apply a pairing-preserving one-particle instrument branch on the active state.

        One Kraus operator K: every coherent amplitude maps linearly, alpha -> K alpha / sqrt(p), so
        (m, P_cl) stay exact and R -> K R K^H / p (eta unchanged). Several Kraus operators: R is
        updated exactly, but their relative phases are not fixed by the instrument, so no first
        moment survives; the state becomes the phase-averaged mixture (m = 0, circular P_cl).

        A zero-likelihood branch (p < floor) is a model mismatch: ``instrument_branch`` raises
        ValueError before anything is touched, so the state and telemetry are unchanged and no
        result is returned. ``model_mismatch`` in the result is therefore always False.
        """
        if all_branches_to_validate is not None:
            validate_instrument(all_branches_to_validate, self.dim, pi=self.Pi)

        prob, rho_post = instrument_branch(self.rho, branch_kraus)

        if len(branch_kraus) == 1:
            self._apply_linear(np.asarray(branch_kraus[0], dtype=complex) / math.sqrt(prob))
            kept = True
        else:
            self.set_density_state(rho_post, eta=self.eta)
            self.telemetry.first_moment_resets += 1
            kept = False
        self.telemetry.instrument_updates += 1
        return {
            "prob": float(prob),
            "model_mismatch": False,
            "pairing_leakage": self.current_pairing_leakage(),
            "first_moment_kept": kept,
        }

    def predict_cell_probabilities(self) -> np.ndarray:
        """Parseval-frame POVM probabilities p_i = Tr(rho E_i). They sum to 1 in the legacy configuration and to
        1 - Tr(rho (Pi - P_c)) with interior-only directions (the rest is non-cell, reported by activation())."""
        if self.n_interior == 0:
            return cell_probabilities(self.rho, self.G, tol=self.tol)
        p = np.array([float(np.real(np.trace(self.rho @ e))) for e in self.effects])
        if p.min() < -1e-10 or float(p.sum()) > float(np.real(np.trace(self.rho))) + 1e-9:
            raise FloatingPointError("invalid readout: rho is not a state on the enriched support")
        return np.clip(p, 0.0, None)

    def predict_categorical(self, q_given_cell: np.ndarray, q_given_noncell: Optional[np.ndarray] = None) -> np.ndarray:
        """Trainable categorical readout p(y) = sum_i q(y | i) Tr(rho E_i) [+ q(y | no cell) Tr(rho (Pi - P_c))]."""
        p_cell = self.predict_cell_probabilities()
        Q_mat = np.asarray(q_given_cell, dtype=float)
        out = Q_mat @ p_cell
        if self.n_interior:
            if q_given_noncell is None:
                raise ValueError("with interior-only directions, predict_categorical needs q_given_noncell")
            out = out + np.asarray(q_given_noncell, dtype=float) * max(0.0, 1.0 - float(p_cell.sum()))
        return out

    # ------------------------------------------------------------------
    # Interior Field Evaluation at Physical 3D Cone Locations
    # ------------------------------------------------------------------

    def query_interior_field(self, query_points: np.ndarray) -> Dict[str, np.ndarray]:
        """Evaluate the 3D interior mean field x(q) = Q m and intensity I(q) at cone points.

        Parameters
        ----------
        query_points : np.ndarray of shape (N_q, 3)
            Cartesian 3D points (x, y, h) inside the canon cone.

        Returns
        -------
        dict with:
          - 'amplitude': complex mean field x(q) = sum_i (S^+ m)_i sqrt(w_i) phi_i(q)
          - 'intensity': real nonnegative field intensity I(q) = phi_q^T (S^+ R S^+) phi_q
        """
        pts = np.atleast_2d(np.asarray(query_points, dtype=float))
        if self.apex is not None:
            Phi_q = self.apex.values(pts)  # (N_q, dim): cell block then interior-only directions
        else:
            vals = normalized_values(pts, self.ops) * (np.sqrt(self.cell_weights) * self.structural_mask)[None, :]
            # Orthonormal field basis evaluated at query points: Phi_q = vals @ S_pinv
            Phi_q = vals @ self.S_pinv  # (N_q, m)

        amp_q = Phi_q @ self.mean

        # Intensity I(q) = sum_{j,k} Phi_q[q, j] R[j, k] Phi_q[q, k]
        R_Phi = Phi_q @ self.R
        intensity_q = np.real(np.sum(R_Phi * Phi_q.conj(), axis=1))
        intensity_q = np.maximum(intensity_q, 0.0)

        self.telemetry.interior_queries += 1
        return {"amplitude": amp_q, "intensity": intensity_q}

    def query_exterior_cells(self) -> Dict[str, np.ndarray]:
        """Read the exterior field at the actual exterior cell sites (a_i, b_i, theta_i)."""
        act = self.activation()
        p_cells = act["probabilities"]
        intensities = act["intensities"]
        native_return = self.S @ self.mean[: self.n_cells]
        self.telemetry.exterior_queries += 1
        return {
            "sites_ab_theta": np.array([[c.a, c.b, c.theta] for c in self.cells], dtype=float),
            "departures": self.departures.copy(),
            "scale_spans": self.scale_spans.copy(),
            "cell_weights": self.cell_weights.copy(),
            "cell_intensities": intensities,
            "cell_probabilities": p_cells,
            "native_return": native_return,
            "active": act["active"],
        }

    # ------------------------------------------------------------------
    # Adaptation with Cross-Overlap Field Transfer T = F_new^H F_old
    # ------------------------------------------------------------------

    def adapt(
        self,
        new_cells: Optional[Sequence[SmoothCell]] = None,
        new_cell_weights: Optional[Sequence[float]] = None,
        **spawn_kwargs,
    ) -> Tuple["ObeliskSystem", Dict[str, float]]:
        """Transfer the state to updated cells via the exact 3D cross-overlap T = F_new^H F_old.

        T is a contraction, so each coherent amplitude maps to T alpha: m -> T m and
        P_cl -> T_r P_cl T_r^T. The sign of m is carried, never re-chosen. The untransferred
        weight is reported as lost (erasure), not renormalized away. When ``new_cells`` is given and
        ``new_cell_weights`` is None, the weights default to uniform carrying the same total mass
        sum(w) as now (as in refine_cells); they are not reset to ones.
        """
        if new_cells is None:
            cells = self.cells
            weights = self.cell_weights if new_cell_weights is None else new_cell_weights
        else:
            cells = list(new_cells)
            if not cells:
                raise ValueError("new_cells must be non-empty")
            weights = new_cell_weights
            if weights is None:
                weights = np.full(len(cells), float(np.sum(self.cell_weights)) / len(cells))
        target, transfer = self._transfer_to(cells, weights, **spawn_kwargs)
        return target, {
            "retained_weight": float(transfer["retained"]),
            "lost_weight": float(transfer["lost"]),
            "new_pairing_leakage": target.current_pairing_leakage(),
        }

    def refine_cells(
        self,
        new_cells: Sequence[SmoothCell],
        new_weights: Optional[Sequence[float]] = None,
        **spawn_kwargs,
    ) -> Tuple["ObeliskSystem", Dict[str, float]]:
        """Cross-resolution transfer of (m, P_cl) to a different cell set (e.g. 12 -> 24 -> 48 cells).

        Uses the same exact 3D cross-overlap T = F_new^H diag(w_q) F_old as adapt: m -> T m,
        P_cl -> T_r P_cl T_r^T. T is a contraction, so V_phys = I/2 + P_cl stays >= I/2. The trace is
        accounted for, not renormalized: retained Tr(T R T^H) plus lost Tr((I - T^H T) R) equals eta.
        ``new_weights`` defaults to uniform weights carrying the same total mass sum(w) as now.
        """
        new_cells = list(new_cells)
        if not new_cells:
            raise ValueError("new_cells must be non-empty")
        if new_weights is None:
            new_weights = np.full(len(new_cells), float(np.sum(self.cell_weights)) / len(new_cells))
        target, transfer = self._transfer_to(new_cells, new_weights, **spawn_kwargs)
        T = np.asarray(transfer["T"], dtype=complex)
        R_old = self.R
        retained_trace = float(np.real(np.trace(T @ R_old @ T.conj().T)))
        erasure = self.Pi - T.conj().T @ T
        lost_trace = float(np.real(np.trace(erasure @ R_old)))
        Tm = T @ self.mean
        return target, {
            "old_cells": float(self.n_cells),
            "new_cells": float(target.n_cells),
            "eta_before": self.eta,
            "eta_after": target.eta,
            "retained_trace": retained_trace,
            "lost_trace": lost_trace,
            "retained_mean_trace": float(np.real(np.vdot(Tm, Tm))),
            "retained_fluctuation_trace": retained_trace - float(np.real(np.vdot(Tm, Tm))),
            "retained_fraction": float(transfer["retained"]),
            "contraction_defect_min": float(transfer["contraction_defect_min"]),
            "V_phys_min_eig": 0.5 + float(np.linalg.eigvalsh(target.P_cl).min()),
            "new_pairing_leakage": target.current_pairing_leakage(),
        }

    def _system_kwargs(self) -> Dict[str, object]:
        """Constructor settings a transferred system inherits."""
        return {"orders": self.orders, "coalesced_policy": self.coalesced_policy,
                "placement_source": self.placement_source, "tol": self.tol,
                "activation_tol": self.activation_tol, "roughness_scale": self.roughness_scale,
                "reference": self.reference}

    def _new_system(self, cells: Sequence[SmoothCell], weights: Optional[Sequence[float]]) -> "ObeliskSystem":
        """The empty target of a transfer. Subclasses carrying more state override this (and keep it)."""
        return ObeliskSystem(axiom=self.axiom, cells=cells, cell_weights=weights, **self._system_kwargs())

    def _transfer_to(
        self,
        cells: Sequence[SmoothCell],
        weights: Optional[Sequence[float]],
        **spawn_kwargs,
    ) -> Tuple["ObeliskSystem", Dict[str, object]]:
        """Build the target system and carry (m, P_cl) into it through T = F_new^H diag(w_q) F_old.

        The target comes from _new_system, so a subclass's own state (for example the constitutive z of
        ConstitutiveMemorySystem) is carried too, not silently dropped.
        """
        if len(list(cells)) == 0:
            raise ValueError("cells must be non-empty")
        target = self._new_system(cells, weights, **spawn_kwargs)
        if (self.apex is None) != (target.apex is None):
            raise ValueError("a transfer cannot switch between the legacy cell span and the apex realization")
        if self.apex is None:
            transfer = field_transfer(
                old_values=self.gated_values,
                g_old=self.G,
                new_values=target.gated_values,
                g_new=target.G,
                weights=self.weights,
                rho=self.rho,
                tol=self.tol,
            )
        else:
            # Whole enriched state (cells + interior-only directions) in the physical L^2 metric, from one joint
            # resolved Gram of old cells, new cells and the shared interior basis. A is fixed: same reference.
            Tm = interior_transfer(self.apex, target.apex).astype(complex)
            Tm = target.Pi @ Tm @ self.Pi
            defect = float(np.linalg.eigvalsh(0.5 * (self.Pi - Tm.conj().T @ Tm
                                                     + (self.Pi - Tm.conj().T @ Tm).conj().T)).min())
            if defect < -1e-6:
                raise FloatingPointError(f"enriched transfer is not contractive ({defect:.2e}); refine quadrature")
            kept = Tm @ self.rho @ Tm.conj().T
            retained = float(np.real(np.trace(kept)))
            transfer = {"T": Tm, "retained": retained, "lost": max(0.0, 1.0 - retained),
                        "contraction_defect_min": defect}
        T = np.asarray(transfer["T"], dtype=complex)
        T_r = real_rep(T)
        target._set_moments(T @ self.mean, T_r @ self.P_cl @ T_r.T)

        for name in ("propagations", "process_noise_steps", "last_process_noise_source",
                     "interior_queries", "exterior_queries", "reciprocal_updates",
                     "instrument_updates", "passive_port_reads", "unread_taps", "classical_port_reads",
                     "coherent_writes", "first_moment_resets",
                     "activation_reads", "cell_firings", "silent_writes_blocked"):
            setattr(target.telemetry, name, getattr(self.telemetry, name))
        target.telemetry.max_vphys_violation = max(target.telemetry.max_vphys_violation,
                                                   self.telemetry.max_vphys_violation)
        target.telemetry.adaptations = self.telemetry.adaptations + 1
        return target, transfer

    # ------------------------------------------------------------------
    # Mori-Zwanzig memory of unresolved logical modes (inside the paired code W)
    # ------------------------------------------------------------------

    def memory_kernel(
        self,
        resolved_idx: Sequence[int],
        taus: Sequence[float],
        H: Optional[np.ndarray] = None,
    ) -> Dict[str, object]:
        """Exact unresolved-mode memory kernel K(tau) = V exp(-i K_m tau) V^H of a logical generator H.

        The active logical space supp(G) is split into resolved modes, spanned by the whitened cell
        directions Pi e_j of ``resolved_idx``, and the unresolved orthogonal complement inside
        supp(G). In those orthonormal bases H = [[K_o, V], [V^H, K_m]], and with z(0) = 0 the resolved
        coordinates obey x' = -i K_o x - int_0^tau K(tau - s) x(s) ds. Both parts are encoded by the
        same W, so pairing is untouched (K_H W = W H is reported). ``H`` defaults to the bridge
        generator sqrt(G) = S. Nothing is deleted or created: z is a subspace of the existing state.
        """
        if H is None:
            H_eff = (self.S.astype(complex) if self.apex is None
                     else (self.L / self.L_scale).astype(complex))
            H_eff = self.Pi @ (self.J @ H_eff @ self.J.T if H_eff.shape[0] == self.n_cells else H_eff) @ self.Pi
        else:
            H_eff = self.Pi @ (0.5 * (H + H.conj().T)) @ self.Pi
        idx = [int(j) for j in resolved_idx]
        if not idx:
            raise ValueError("resolved_idx must name at least one cell")
        cols = self.Pi[:, idx]
        if float(np.min(np.linalg.norm(cols, axis=0))) <= self.tol:
            raise ValueError("a resolved cell has no direction on supp(G) (structurally silent)")

        # Orthonormal basis of supp(G), then of the resolved span and its complement within supp(G)
        ev, vec = np.linalg.eigh(0.5 * (self.Pi + self.Pi.T))
        U_act = vec[:, ev > 0.5].astype(complex)
        u_res, s_res, _ = np.linalg.svd(cols.astype(complex), full_matrices=False)
        U_o = u_res[:, s_res > self.tol * max(1.0, float(s_res.max()))]
        proj_o = U_o @ U_o.conj().T
        resid = U_act - proj_o @ U_act
        u_c, s_c, _ = np.linalg.svd(resid, full_matrices=False)
        U_m = u_c[:, s_c > 1e-8]

        K_o = U_o.conj().T @ H_eff @ U_o
        V = U_o.conj().T @ H_eff @ U_m
        K_m = U_m.conj().T @ H_eff @ U_m
        d_o = U_o.shape[1]
        tau_arr = np.asarray(taus, dtype=float)
        kernel = np.zeros((tau_arr.size, d_o, d_o), dtype=complex)
        if U_m.shape[1] > 0:
            w_m, X_m = np.linalg.eigh(0.5 * (K_m + K_m.conj().T))
            VX = V @ X_m
            for t_i, tau in enumerate(tau_arr):
                kernel[t_i] = (VX * np.exp(-1j * w_m * tau)[None, :]) @ VX.conj().T

        K_H = self.joint_generator(H_eff)
        return {
            "taus": tau_arr,
            "kernel": kernel,
            "K_o": K_o,
            "K_m": K_m,
            "V": V,
            "basis_resolved": U_o,
            "basis_unresolved": U_m,
            "pairing_intertwine_error": float(np.linalg.norm(K_H @ self.W - self.W @ H_eff)),
        }

    # ------------------------------------------------------------------
    # Readout (canon L1 / L2 / L3 kept apart from candidate readings) & Construction Audit
    # ------------------------------------------------------------------

    def _l3_conn_basis(self):
        """Cached angular–radial Galerkin trial space for κ_conn (built once per system)."""
        cached = getattr(self, "_l3_conn_basis_cache", None)
        if cached is None:
            from engine.coherent_bridge.l3_mpc import build_cylindrical_basis
            cached = build_cylindrical_basis(self.points)
            self._l3_conn_basis_cache = cached
        return cached

    def _l3_mpc_basis(self):
        """Alias kept for older call sites."""
        return self._l3_conn_basis()

    def _l3_factors_readout(self, include_connectivity: Optional[bool] = None) -> Dict[str, object]:
        """Adopted L3 factors (canon 3.4 / R-046). Motion vs the running generator.

        Connectivity (Galerkin κ_conn) is the expensive factor. Default: compute it when a
        declared excitation_capacity unlocks L2/D; otherwise report motion/purity only.
        """
        from engine.coherent_bridge.l3_mpc import energy_coherence, l3_mpc_factors, motion_factor, purity_factor
        if include_connectivity is None:
            include_connectivity = self.excitation_capacity is not None
        if self.eta <= 0.0 or float(np.real(np.trace(self.rho))) <= 1e-14:
            return {
                "status": "adopted",
                "generator_basis": "running_H",
                "motion": 0.0,
                "purity": 1.0,
                "connectivity": 0.0 if include_connectivity else None,
                "mu1": 0.0 if include_connectivity else None,
                "lambda_max_cov": 0.0 if include_connectivity else None,
                "C_H": 0.0,
                "one_minus_L3": 0.0 if include_connectivity else None,
                "L3": 1.0 if include_connectivity else None,
                "one_minus_L3_mpc": 0.0 if include_connectivity else None,
                "L3_mpc": 1.0 if include_connectivity else None,
                "note": "no excitation; L3 has no value when L2=0",
            }
        if include_connectivity:
            return l3_mpc_factors(
                self.rho,
                self._running_H,
                self.F,
                self.points,
                self.weights,
                basis=self._l3_conn_basis(),
                generator_basis="running_H",
            )
        m_dyn = motion_factor(self.rho, self._running_H)
        p_pur = purity_factor(self.rho)
        return {
            "status": "adopted",
            "generator_basis": "running_H",
            "motion": m_dyn,
            "purity": p_pur,
            "connectivity": None,
            "mu1": None,
            "lambda_max_cov": None,
            "C_H": energy_coherence(self.rho, self._running_H),
            "one_minus_L3": None,
            "L3": None,
            "one_minus_L3_mpc": None,
            "L3_mpc": None,
            "note": "connectivity deferred; pass include_connectivity=True or declare excitation_capacity",
        }

    def _l3_mpc_readout(self, include_connectivity: Optional[bool] = None) -> Dict[str, object]:
        """Alias kept for older call sites."""
        return self._l3_factors_readout(include_connectivity=include_connectivity)

    def _canon_dynamism(self, l3_factors: Dict[str, object]) -> Dict[str, object]:
        """Canon L2 / L3 / D when Q* is declared (R-046)."""
        if self.excitation_capacity is None:
            return {
                "status": "awaiting_declared_capacity",
                "L2": None,
                "L3": None,
                "D": None,
                "basis": "declare excitation_capacity=Q* > 0 (canon 3.3 / R-046)",
            }
        q_star = float(self.excitation_capacity)
        q_used = min(float(self.eta), q_star)
        l2 = max(0.0, q_used / q_star)
        if l2 <= 0.0:
            return {
                "status": "adopted",
                "Q_capacity": q_star,
                "Q_used": float(self.eta),
                "L2": 0.0,
                "L3": None,
                "D": 0.0,
                "basis": "L2=0 at rest; L3 has no value when L2=0 (canon 3.4)",
            }
        l3 = float(l3_factors["L3"])
        d = l2 * (1.0 - l3)
        return {
            "status": "adopted",
            "Q_capacity": q_star,
            "Q_used": q_used,
            "L2": l2,
            "L3": l3,
            "D": d,
            "generator_basis": l3_factors.get("generator_basis"),
            "basis": "Q_used=eta, Q*=declared; L3=m_dyn·p_pur·κ_conn vs running H (canon 3.3–3.5 / R-046)",
        }

    def _working_dynamism(self, l3_mpc: Dict[str, object]) -> Dict[str, object]:
        """Backward-compatible alias: same as adopted canon dynamism."""
        return self._canon_dynamism(l3_mpc)

    def readout(self) -> Dict[str, object]:
        """Return canon L1 / L2 / L3 / D, plus factor detail and historical candidates.

        Canon (measurement 3.1-3.5, R-040–R-042, R-046):
          * L1 is 1 when A fixes the condition at the apex that defines the system's states.
          * L2 = eta / Q* when excitation_capacity=Q* is declared; else Underspecified.
          * L3 = 1 - m_dyn · p_pur · κ_conn against the running generator (when L2 > 0).
          * D = L2 · (1 - L3) whenever L2 is valued.
        """
        self.telemetry.l3_readouts += 1
        act = self.activation()
        p_cells = act["probabilities"]
        intensities = act["intensities"]
        l3_factors = self._l3_factors_readout()
        dynamism = self._canon_dynamism(l3_factors)

        if self.eta > 0.0 and float(np.sum(p_cells)) > 1e-14:
            p_norm = p_cells / float(np.sum(p_cells))
            mean_dep = float(np.dot(p_norm, self.departures))
            mean_span = float(np.dot(p_norm, self.scale_spans))
            rough_val = float(np.real(np.trace(self.L @ self.rho)))
            n_eff = float(1.0 / max(float(np.sum(p_norm ** 2)), 1e-14))
            diag_rho = np.diag(np.real(np.diag(self.rho)))
            c_rel = max(0.0, _von_neumann_entropy(diag_rho) - _von_neumann_entropy(self.rho))
        else:
            mean_dep = 0.0
            mean_span = 0.0
            rough_val = 0.0
            n_eff = 0.0
            c_rel = 0.0

        Omega = self.joint_state()
        m = self.dim
        tr_int = float(np.real(np.trace(Omega[:m, :m])))
        tr_ext = float(np.real(np.trace(Omega[m:, m:])))
        p_min = float(np.linalg.eigvalsh(self.P_cl).min())

        if self.reference is not None:
            apex_condition = f"declared ApexReference, apex_alpha = {self.reference.apex_alpha} (R-038)"
        else:
            apex_condition = "legacy cell span: alpha = inf (the Friedrichs condition of its H^1 construction)"

        if dynamism["status"] == "awaiting_declared_capacity":
            l2_block = {
                "value": None,
                "validity": "Underspecified",
                "basis": "Q* not declared (canon 3.3 / R-046); pass excitation_capacity=Q* > 0",
            }
            l3_block = {
                "value": None,
                "validity": "Underspecified",
                "basis": "primary L3 waits on valued L2; factors under L3_factors",
                "factors": l3_factors,
            }
            d_block = {
                "value": None,
                "validity": "Underspecified",
                "basis": "D = L2 · (1 − L3) needs declared Q* (canon 3.5 / R-046)",
            }
        elif dynamism["L2"] == 0.0:
            l2_block = {
                "value": 0.0,
                "validity": "Valid",
                "Q_used": dynamism["Q_used"],
                "Q_capacity": dynamism["Q_capacity"],
                "basis": dynamism["basis"],
            }
            l3_block = {
                "value": None,
                "validity": "Valid",
                "basis": "L3 has no value when L2 = 0 (canon 3.4)",
                "factors": l3_factors,
            }
            d_block = {"value": 0.0, "validity": "Valid", "basis": "D = 0 when L2 = 0 (canon 3.5)"}
        else:
            l2_block = {
                "value": dynamism["L2"],
                "validity": "Valid",
                "Q_used": dynamism["Q_used"],
                "Q_capacity": dynamism["Q_capacity"],
                "basis": dynamism["basis"],
            }
            l3_block = {
                "value": dynamism["L3"],
                "validity": "Valid",
                "basis": dynamism["basis"],
                "factors": l3_factors,
            }
            d_block = {
                "value": dynamism["D"],
                "validity": "Valid",
                "basis": "D = L2 · (1 − L3) (canon 3.5 / R-046)",
            }

        return {
            "status": "candidate-dynamics-over-canon-geometry",
            "validity": "Valid",
            "L1": {"value": 1, "basis": apex_condition, "axiom": self.axiom},
            "L2": l2_block,
            "L3": l3_block,
            "D": d_block,
            "working": dynamism,  # same numbers; kept for R-045 call sites
            "activity": {
                "eta": self.eta,
                "cell_intensities": intensities,
                "cell_probabilities": p_cells,
                "active_cells": np.flatnonzero(act["active"]),
                "active_rank": self.rank,
                "n_cells": self.n_cells,
            },
            "L3_factors": l3_factors,
            "L3_candidates": {
                "mean_departure": mean_dep,
                "mean_scale_span": mean_span,
                "roughness": rough_val,
                "n_eff": n_eff,
                "coherence_rel_entropy": c_rel,
                "L3_mpc": l3_factors,  # adopted; alias retained
            },
            "A": self.a_status(),
            "non_cell": {"intensity": act["non_cell_intensity"], "fraction": act["non_cell_fraction"]},
            "pairing": {
                "leakage": self.current_pairing_leakage(),
                "interior_trace": tr_int,
                "exterior_trace": tr_ext,
                "total_trace": tr_int + tr_ext,
            },
            "field": {
                "mean_norm_sq": float(np.real(np.vdot(self.mean, self.mean))),
                "fluctuation_trace": float(np.real(np.trace(self.C))),
                "anomalous_norm": float(np.linalg.norm(self.Z)),
                "P_cl_min_eig": p_min,
                "V_phys_min_eig": 0.5 + p_min,
            },
        }

    def construction_audit(self, require_learned_placement: bool = False,
                           require_apex: bool = False) -> Dict[str, object]:
        """Return telemetry verifying whether Obelisk's real construction was actually invoked."""
        valid, missing = self.telemetry.is_valid_obelisk_run(
            require_learned_placement=require_learned_placement, require_apex=require_apex
        )
        return {
            "valid_obelisk_run": valid,
            "missing": missing,
            "a_realization": self.telemetry.a_realization,
            "uses_apex_dynamics": self.apex is not None,
            "a_status": self.a_status(),
            "state_dim": self.dim,
            "n_interior": self.n_interior,
            "placement_source": self.telemetry.placement_source,
            "propagations": self.telemetry.propagations,
            "process_noise_steps": self.telemetry.process_noise_steps,
            "last_process_noise_source": self.telemetry.last_process_noise_source,
            "interior_queries": self.telemetry.interior_queries,
            "exterior_queries": self.telemetry.exterior_queries,
            "reciprocal_updates": self.telemetry.reciprocal_updates,
            "instrument_updates": self.telemetry.instrument_updates,
            "passive_port_reads": self.telemetry.passive_port_reads,
            "unread_taps": self.telemetry.unread_taps,
            "classical_port_reads": self.telemetry.classical_port_reads,
            "coherent_writes": self.telemetry.coherent_writes,
            "first_moment_resets": self.telemetry.first_moment_resets,
            "adaptations": self.telemetry.adaptations,
            "l3_readouts": self.telemetry.l3_readouts,
            "wide_span_cells": self.telemetry.wide_span_cells,
            "activation_reads": self.telemetry.activation_reads,
            "cell_firings": self.telemetry.cell_firings,
            "silent_writes_blocked": self.telemetry.silent_writes_blocked,
            "max_pairing_leakage": self.telemetry.max_pairing_leakage,
            "max_phase_imag_norm": self.telemetry.max_phase_imag_norm,
            "max_vphys_violation": self.telemetry.max_vphys_violation,
        }
