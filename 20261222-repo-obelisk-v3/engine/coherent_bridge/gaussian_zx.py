"""Typed monoidal string diagrams and Continuous-Variable Gaussian ZX rewriter on ObeliskSystem.

Combines three ideas cleanly:
  1. `DisCoPy` typed monoidal composition (`WireType`, `GaussianBox`, sequential `>>`, tensor `@`)
     separating the compositional program of writes/evolutions/taps/questions from execution.
  2. `PyZX` rewrite architecture (`RewriteRule(name, find_matches, apply)` + `RewriteStats`)
     adapted from qubit Clifford+T spiders to Obelisk's Continuous-Variable Gaussian fragment
     (displacements, `H_A` evolutions, passive beam-splitter taps, phase shifts, homodyne effects).
  3. GPT section 5 observable-family pullback (`O_A = span{Phi_{A,u}^*(E_{A,q})}`):
     `observable_subspace` pulls terminal homodyne questions backward through all linear channels,
     and `prune_dead_displacements` strips write components orthogonal to `O_A`, reducing
     preparation energy while preserving every declared terminal homodyne law to machine precision.
"""
from __future__ import annotations

from dataclasses import dataclass, field
import math
from typing import Callable, Dict, List, Optional, Sequence, Tuple

import numpy as np

from engine.coherent_bridge.obelisk_system import ObeliskSystem, real_rep, to_quadratures


@dataclass(frozen=True)
class WireType:
    """Monoidal object: tuple of wire kinds (`'field'` of dim d, or `'homodyne'` classical scalar)."""

    wires: Tuple[Tuple[str, int], ...] = ()

    @classmethod
    def field(cls, dim: int) -> "WireType":
        if int(dim) <= 0:
            raise ValueError("field dimension must be positive")
        return cls((("field", int(dim)),))

    @classmethod
    def homodyne(cls, count: int = 1) -> "WireType":
        return cls(tuple(("homodyne", 1) for _ in range(int(count))))

    def __matmul__(self, other: "WireType") -> "WireType":
        return WireType(self.wires + other.wires)


@dataclass(frozen=True)
class GaussianBox:
    """Primitive CV Gaussian spider / box on an Obelisk field wire."""

    kind: str  # 'displace', 'evolve', 'tap', 'phase', 'homodyne'
    dim: int
    delta: Optional[np.ndarray] = None
    tau: float = 0.0
    gamma: float = 0.0
    port: Optional[np.ndarray] = None
    zeta: float = 1.0
    phase: float = 0.0

    @property
    def dom(self) -> WireType:
        return WireType.field(self.dim)

    @property
    def cod(self) -> WireType:
        if self.kind == "homodyne":
            return WireType.homodyne(1)
        return WireType.field(self.dim)

    @classmethod
    def displace(cls, delta: np.ndarray) -> "GaussianBox":
        v = np.asarray(delta, dtype=complex).copy()
        v.setflags(write=False)
        return cls(kind="displace", dim=int(v.size), delta=v)

    @classmethod
    def evolve(cls, dim: int, tau: float, gamma: float = 0.0) -> "GaussianBox":
        if float(tau) < 0.0 or float(gamma) < 0.0:
            raise ValueError("tau and gamma must be nonnegative")
        return cls(kind="evolve", dim=int(dim), tau=float(tau), gamma=float(gamma))

    @classmethod
    def tap(cls, port: np.ndarray, zeta: float) -> "GaussianBox":
        if not 0.0 <= float(zeta) <= 1.0:
            raise ValueError("zeta must lie in [0, 1]")
        b = np.asarray(port, dtype=complex)
        b = (b / np.linalg.norm(b)).copy()
        b.setflags(write=False)
        return cls(kind="tap", dim=int(b.size), port=b, zeta=float(zeta))

    @classmethod
    def phase_shift(cls, dim: int, phase: float) -> "GaussianBox":
        return cls(kind="phase", dim=int(dim), phase=float(phase))

    @classmethod
    def homodyne(cls, port: np.ndarray, phase: float = 0.0, zeta: float = 0.0) -> "GaussianBox":
        if not 0.0 <= float(zeta) < 1.0:
            raise ValueError("terminal homodyne requires zeta in [0, 1)")
        b = np.asarray(port, dtype=complex)
        b = (b / np.linalg.norm(b)).copy()
        b.setflags(write=False)
        return cls(kind="homodyne", dim=int(b.size), port=b, phase=float(phase), zeta=float(zeta))

    def to_diagram(self) -> "GaussianDiagram":
        return GaussianDiagram(self.dom, self.cod, (self,))

    def __rshift__(self, other: "GaussianBox | GaussianDiagram") -> "GaussianDiagram":
        rhs = other.to_diagram() if isinstance(other, GaussianBox) else other
        return self.to_diagram() >> rhs


@dataclass(frozen=True)
class ParallelDiagram:
    """Monoidal tensor product `d_left @ d_right` across independent wires (`DisCoPy` `@`)."""

    factors: Tuple["GaussianDiagram", ...]

    @property
    def dom(self) -> WireType:
        out = WireType()
        for f in self.factors:
            out = out @ f.dom
        return out

    @property
    def cod(self) -> WireType:
        out = WireType()
        for f in self.factors:
            out = out @ f.cod
        return out

    def __matmul__(self, other: "GaussianDiagram | ParallelDiagram") -> "ParallelDiagram":
        if isinstance(other, ParallelDiagram):
            return ParallelDiagram(self.factors + other.factors)
        return ParallelDiagram(self.factors + (other,))


@dataclass(frozen=True)
class GaussianDiagram:
    """Typed sequential composition of CV Gaussian boxes on one Obelisk field wire."""

    dom: WireType
    cod: WireType
    boxes: Tuple[GaussianBox, ...]
    weyl_phase: float = 0.0

    def __rshift__(self, other: "GaussianBox | GaussianDiagram") -> "GaussianDiagram":
        rhs = other.to_diagram() if isinstance(other, GaussianBox) else other
        if self.cod != rhs.dom:
            raise TypeError(f"wire type mismatch in `>>`: {self.cod} != {rhs.dom}")
        return GaussianDiagram(
            dom=self.dom,
            cod=rhs.cod,
            boxes=self.boxes + rhs.boxes,
            weyl_phase=self.weyl_phase + rhs.weyl_phase,
        )

    def __matmul__(self, other: "GaussianBox | GaussianDiagram | ParallelDiagram") -> ParallelDiagram:
        if isinstance(other, GaussianBox):
            other = other.to_diagram()
        if isinstance(other, ParallelDiagram):
            return ParallelDiagram((self,) + other.factors)
        return ParallelDiagram((self, other))

    def preparation_energy(self) -> float:
        return float(
            sum(float(np.real(np.vdot(bx.delta, bx.delta))) for bx in self.boxes if bx.kind == "displace")
        )


@dataclass
class RewriteStats:
    """`PyZX`-style rewrite counter."""

    counts: Dict[str, int] = field(default_factory=dict)

    def record(self, rule_name: str, count: int = 1) -> None:
        self.counts[rule_name] = self.counts.get(rule_name, 0) + int(count)

    @property
    def total(self) -> int:
        return int(sum(self.counts.values()))


@dataclass(frozen=True)
class RewriteRule:
    """Local graph/diagram rewrite rule (`find_matches` + `apply`)."""

    name: str
    find_matches: Callable[[GaussianDiagram], List[int]]
    apply: Callable[[GaussianDiagram, int], GaussianDiagram]


def _find_identity_boxes(diag: GaussianDiagram) -> List[int]:
    hits: List[int] = []
    for idx, bx in enumerate(diag.boxes):
        if bx.kind == "displace" and float(np.linalg.norm(bx.delta)) <= 1e-14:
            hits.append(idx)
        elif bx.kind == "evolve" and bx.tau <= 1e-15:
            hits.append(idx)
        elif bx.kind == "tap" and bx.zeta >= 1.0 - 1e-15:
            hits.append(idx)
        elif bx.kind == "phase" and abs(math.remainder(bx.phase, 2.0 * math.pi)) <= 1e-14:
            hits.append(idx)
    return hits


def _apply_drop_box(diag: GaussianDiagram, idx: int) -> GaussianDiagram:
    kept = diag.boxes[:idx] + diag.boxes[idx + 1 :]
    return GaussianDiagram(diag.dom, diag.cod, kept, weyl_phase=diag.weyl_phase)


def _find_adjacent_kind(diag: GaussianDiagram, kind: str) -> List[int]:
    return [
        i
        for i in range(len(diag.boxes) - 1)
        if diag.boxes[i].kind == kind and diag.boxes[i + 1].kind == kind
    ]


def _apply_displace_fusion(diag: GaussianDiagram, i: int) -> GaussianDiagram:
    b1, b2 = diag.boxes[i], diag.boxes[i + 1]
    # Weyl relation D(d2) D(d1) = exp(i Im(d2^H d1)) D(d1 + d2)
    d_phase = float(np.imag(np.vdot(b2.delta, b1.delta)))
    fused = GaussianBox.displace(b1.delta + b2.delta)
    boxes = diag.boxes[:i] + (fused,) + diag.boxes[i + 2 :]
    return GaussianDiagram(diag.dom, diag.cod, boxes, weyl_phase=diag.weyl_phase + d_phase)


def _apply_evolve_fusion(diag: GaussianDiagram, i: int) -> GaussianDiagram:
    b1, b2 = diag.boxes[i], diag.boxes[i + 1]
    tau_tot = b1.tau + b2.tau
    gamma_eff = 0.0 if tau_tot <= 0.0 else (b1.gamma * b1.tau + b2.gamma * b2.tau) / tau_tot
    fused = GaussianBox.evolve(b1.dim, tau_tot, gamma_eff)
    boxes = diag.boxes[:i] + (fused,) + diag.boxes[i + 2 :]
    return GaussianDiagram(diag.dom, diag.cod, boxes, weyl_phase=diag.weyl_phase)


def _apply_phase_fusion(diag: GaussianDiagram, i: int) -> GaussianDiagram:
    b1, b2 = diag.boxes[i], diag.boxes[i + 1]
    fused = GaussianBox.phase_shift(b1.dim, b1.phase + b2.phase)
    boxes = diag.boxes[:i] + (fused,) + diag.boxes[i + 2 :]
    return GaussianDiagram(diag.dom, diag.cod, boxes, weyl_phase=diag.weyl_phase)


def _find_collinear_taps(diag: GaussianDiagram) -> List[int]:
    hits: List[int] = []
    for i in range(len(diag.boxes) - 1):
        b1, b2 = diag.boxes[i], diag.boxes[i + 1]
        if b1.kind == "tap" and b2.kind == "tap":
            # Same 1D ray |<b1, b2>| == 1 => T_b(z2) T_b(z1) = T_b(z1 * z2)
            if abs(abs(np.vdot(b1.port, b2.port)) - 1.0) <= 1e-12:
                hits.append(i)
    return hits


def _apply_collinear_tap_fusion(diag: GaussianDiagram, i: int) -> GaussianDiagram:
    b1, b2 = diag.boxes[i], diag.boxes[i + 1]
    fused = GaussianBox.tap(b1.port, b1.zeta * b2.zeta)
    boxes = diag.boxes[:i] + (fused,) + diag.boxes[i + 2 :]
    return GaussianDiagram(diag.dom, diag.cod, boxes, weyl_phase=diag.weyl_phase)


def _find_phase_before_homodyne(diag: GaussianDiagram) -> List[int]:
    return [
        i
        for i in range(len(diag.boxes) - 1)
        if diag.boxes[i].kind == "phase" and diag.boxes[i + 1].kind == "homodyne"
    ]


def _apply_phase_into_homodyne(diag: GaussianDiagram, i: int) -> GaussianDiagram:
    # PhaseShift(theta): m -> e^{-i theta} m, so Re(e^{-i phi} b^H (e^{-i theta} m)) = Re(e^{-i(phi+theta)} b^H m)
    ph, hm = diag.boxes[i], diag.boxes[i + 1]
    absorbed = GaussianBox.homodyne(hm.port, phase=hm.phase + ph.phase, zeta=hm.zeta)
    boxes = diag.boxes[:i] + (absorbed,) + diag.boxes[i + 2 :]
    return GaussianDiagram(diag.dom, diag.cod, boxes, weyl_phase=diag.weyl_phase)


LOCAL_GAUSSIAN_RULES: Tuple[RewriteRule, ...] = (
    RewriteRule("identity_drop", _find_identity_boxes, _apply_drop_box),
    RewriteRule("displace_spider_fusion", lambda d: _find_adjacent_kind(d, "displace"), _apply_displace_fusion),
    RewriteRule("evolve_semigroup_fusion", lambda d: _find_adjacent_kind(d, "evolve"), _apply_evolve_fusion),
    RewriteRule("phase_spider_fusion", lambda d: _find_adjacent_kind(d, "phase"), _apply_phase_fusion),
    RewriteRule("collinear_tap_fusion", _find_collinear_taps, _apply_collinear_tap_fusion),
    RewriteRule("phase_absorb_homodyne", _find_phase_before_homodyne, _apply_phase_into_homodyne),
)


def box_linear_map(bx: GaussianBox, system: ObeliskSystem) -> np.ndarray:
    """Exact complex linear mode map `m -> M m` on `ObeliskSystem` for linear boxes."""
    d = system.dim
    if bx.dim != d:
        raise ValueError(f"box dim {bx.dim} != system.dim {d}")
    if bx.kind == "evolve":
        if bx.tau <= 0.0:
            return np.eye(d, dtype=complex)
        h_eff = system.Pi @ (0.5 * (system.L + system.L.conj().T)) @ system.Pi
        gen = float(bx.gamma) * system.Pi.astype(complex) + 1j * h_eff
        x_c, _ = system.van_loan_step(gen, float(bx.tau))
        return x_c
    if bx.kind == "tap":
        b = system.Pi @ bx.port
        nrm = float(np.linalg.norm(b))
        if nrm <= 1e-15:
            return np.eye(d, dtype=complex)
        b = b / nrm
        return np.eye(d, dtype=complex) + (math.sqrt(bx.zeta) - 1.0) * np.outer(b, b.conj())
    if bx.kind == "phase":
        return np.exp(-1j * bx.phase) * np.eye(d, dtype=complex)
    raise ValueError(f"box kind {bx.kind!r} is not a homogeneous linear channel")


def observable_subspace(
    prefix: GaussianDiagram,
    terminal_questions: Sequence[GaussianBox],
    system: ObeliskSystem,
    rank_tol: float = 1e-12,
) -> np.ndarray:
    """Compute orthonormal basis of `O_A = span{Phi_{A,u}^*(v_q)}` at every cut or at input.

    Pulls each terminal `HomodyneEffect(b_q, phi_q, zeta_q)` backward through the linear
    channels of `prefix` (`M^H b_q`). Two inputs `m_1, m_2` satisfy `m_1 - m_2 perp O_A`
    iff every terminal homodyne in `terminal_questions` has the exact same law on both!
    """
    m_tot = np.eye(system.dim, dtype=complex)
    for bx in prefix.boxes:
        if bx.kind in ("evolve", "tap", "phase"):
            m_tot = box_linear_map(bx, system) @ m_tot
    pulled: List[np.ndarray] = []
    for q in terminal_questions:
        if q.kind != "homodyne":
            raise ValueError("terminal_questions must be homodyne boxes")
        b_proj = system.Pi @ q.port
        v_q = math.sqrt(1.0 - q.zeta) * np.exp(1j * q.phase) * b_proj
        pulled.append(m_tot.conj().T @ v_q)
    if not pulled:
        return np.zeros((system.dim, 0), dtype=complex)
    mat = np.column_stack(pulled)
    u, s, _ = np.linalg.svd(mat, full_matrices=False)
    cutoff = float(rank_tol) * max(1.0, float(s[0]) if s.size else 1.0)
    r = int(np.sum(s > cutoff))
    return u[:, :r]


def full_gaussian_reduce(
    diagram: GaussianDiagram,
    system: Optional[ObeliskSystem] = None,
    extra_questions: Sequence[GaussianBox] = (),
) -> Tuple[GaussianDiagram, RewriteStats]:
    """Exhaustively apply local CV-ZX rewrites, plus `O_A` dead-displacement pruning when `system` is given."""
    cur = diagram
    stats = RewriteStats()
    changed = True
    while changed:
        changed = False
        for rule in LOCAL_GAUSSIAN_RULES:
            matches = rule.find_matches(cur)
            if matches:
                cur = rule.apply(cur, matches[0])
                stats.record(rule.name, 1)
                changed = True
                break

    # Dead-displacement pruning against the declared terminal observables O_A
    if system is not None:
        terminals = [bx for bx in cur.boxes if bx.kind == "homodyne"] + list(extra_questions)
        if terminals:
            new_boxes: List[GaussianBox] = []
            pruned_any = False
            for idx, bx in enumerate(cur.boxes):
                if bx.kind != "displace":
                    new_boxes.append(bx)
                    continue
                # Suffix of linear channels after this displacement up to the terminal measurement
                suffix_linear = [
                    later for later in cur.boxes[idx + 1 :] if later.kind in ("evolve", "tap", "phase")
                ]
                suffix_diag = GaussianDiagram(
                    WireType.field(system.dim), WireType.field(system.dim), tuple(suffix_linear)
                )
                q_obs = observable_subspace(suffix_diag, terminals, system)
                delta_proj = q_obs @ (q_obs.conj().T @ (system.Pi @ bx.delta))
                diff_norm = float(np.linalg.norm(bx.delta - delta_proj))
                if diff_norm > 1e-10:
                    pruned_any = True
                    stats.record("dead_write_prune_O_A", 1)
                    if float(np.linalg.norm(delta_proj)) > 1e-14:
                        new_boxes.append(GaussianBox.displace(delta_proj))
                else:
                    new_boxes.append(bx)
            if pruned_any:
                cur = GaussianDiagram(cur.dom, cur.cod, tuple(new_boxes), weyl_phase=cur.weyl_phase)
                # Run one final pass to drop any newly emptied displacements
                for idx in reversed(_find_identity_boxes(cur)):
                    cur = _apply_drop_box(cur, idx)
                    stats.record("identity_drop", 1)
    return cur, stats


def evaluate_on_obelisk(
    diagram: GaussianDiagram,
    system: ObeliskSystem,
    initial_mean: Optional[np.ndarray] = None,
    initial_p_cl: Optional[np.ndarray] = None,
) -> Dict[str, object]:
    """Functor evaluation `F: GaussianDiagram -> ObeliskSystem` returning terminal state or homodyne law."""
    d = system.dim
    m0 = np.zeros(d, dtype=complex) if initial_mean is None else np.asarray(initial_mean, dtype=complex).copy()
    p0 = np.zeros((2 * d, 2 * d), dtype=float) if initial_p_cl is None else np.asarray(initial_p_cl, dtype=float).copy()
    system.set_gaussian_state(m0, p0)

    evolve_calls = 0
    for bx in diagram.boxes:
        if bx.kind == "displace":
            # Apply coherent displacement m -> m + Pi delta, leaving covariance unchanged
            system.set_gaussian_state(system.mean + (system.Pi @ bx.delta), system.P_cl)
        elif bx.kind == "evolve":
            if bx.tau > 0.0:
                system.evolve(bx.tau, H=system.L, gamma=bx.gamma)
                evolve_calls += 1
        elif bx.kind == "tap":
            if bx.zeta < 1.0 - 1e-15:
                t_mat = box_linear_map(bx, system)
                t_r = real_rep(t_mat)
                system.set_gaussian_state(t_mat @ system.mean, t_r @ system.P_cl @ t_r.T)
        elif bx.kind == "phase":
            ph_mat = box_linear_map(bx, system)
            ph_r = real_rep(ph_mat)
            system.set_gaussian_state(ph_mat @ system.mean, ph_r @ system.P_cl @ ph_r.T)
        elif bx.kind == "homodyne":
            b = system.Pi @ bx.port
            b = b / np.linalg.norm(b)
            g = np.exp(1j * bx.phase) * b
            h = math.sqrt(1.0 - bx.zeta) * np.concatenate([g.real, g.imag])
            xi = to_quadratures(system.mean)
            y_mean = float(h @ xi)
            y_var = float(h @ system.P_cl @ h) + 0.5
            return {
                "kind": "homodyne",
                "y_mean": y_mean,
                "y_var": y_var,
                "evolve_calls": evolve_calls,
                "box_count": len(diagram.boxes),
            }
    return {
        "kind": "state",
        "mean": system.mean.copy(),
        "P_cl": system.P_cl.copy(),
        "evolve_calls": evolve_calls,
        "box_count": len(diagram.boxes),
    }
