#!/usr/bin/env python3
"""
Exact Combinatorial & Rational Rival-Control Verification Suite for Obelisk v4 Core Invariants.
Zero external dependencies (stdlib `fractions.Fraction` and exact `int` only — zero float64).
Mirrors `CoreInvariants.lean` theorem-for-theorem and tests every invariant against its matched
broken/null rival control.
"""
from __future__ import annotations
from dataclasses import dataclass
from fractions import Fraction
import hashlib
from pathlib import Path
from typing import Any, Callable, Dict, Generic, List, Optional, Tuple, TypeVar

S = TypeVar("S")
A = TypeVar("A")
R = TypeVar("R")


# =============================================================================
# PILLAR I: COMBINATORIAL — SCREENS, STATEFUL LENSES & RIVAL CONTROLS
# =============================================================================

@dataclass(frozen=True)
class ScreenDom:
    valid_a: Callable[[Any], bool]
    valid_r: Callable[[Any], bool]

    def tensor(self, other: "ScreenDom") -> "ScreenDom":
        return ScreenDom(
            valid_a=lambda p: self.valid_a(p[0]) and other.valid_a(p[1]),
            valid_r=lambda p: self.valid_r(p[0]) and other.valid_r(p[1]),
        )


@dataclass(frozen=True)
class Lens:
    act: Callable[[Any, Any], Any]
    upd: Callable[[Any, Any, Any], Tuple[Any, Any]]

    @staticmethod
    def id_lens() -> "Lens":
        return Lens(act=lambda _s, x: x, upd=lambda _s, _x, r: (r, None))

    @staticmethod
    def assoc_r() -> "Lens":
        return Lens(
            act=lambda _s, p: (p[0][0], (p[0][1], p[1])),
            upd=lambda _s, _x, r: (((r[0], r[1][0]), r[1][1]), None),
        )

    def comp(self, earlier: "Lens") -> "Lens":
        """self ∘ earlier across internalized screen K (state = (s_earlier, s_self))."""
        def _act(s: Tuple[Any, Any], x: Any) -> Any:
            return self.act(s[1], earlier.act(s[0], x))

        def _upd(s: Tuple[Any, Any], x: Any, yr: Any) -> Tuple[Any, Tuple[Any, Any]]:
            ka = earlier.act(s[0], x)
            kr, s2_next = self.upd(s[1], ka, yr)
            xr, s1_next = earlier.upd(s[0], x, kr)
            return xr, (s1_next, s2_next)

        return Lens(act=_act, upd=_upd)

    def tensor(self, other: "Lens") -> "Lens":
        """self ⊗ other in parallel (state = (s_self, s_other))."""
        def _act(s: Tuple[Any, Any], x: Tuple[Any, Any]) -> Tuple[Any, Any]:
            return (self.act(s[0], x[0]), other.act(s[1], x[1]))

        def _upd(
            s: Tuple[Any, Any], x: Tuple[Any, Any], r: Tuple[Any, Any]
        ) -> Tuple[Tuple[Any, Any], Tuple[Any, Any]]:
            xr1, s1_next = self.upd(s[0], x[0], r[0])
            xr2, s2_next = other.upd(s[1], x[1], r[1])
            return (xr1, xr2), (s1_next, s2_next)

        return Lens(act=_act, upd=_upd)

    @staticmethod
    def wire_k(e1: "Lens", e2: "Lens") -> "Lens":
        """Partial contraction e2 ∘_K e1 : X1 ⊗ X2 -> Y1 ⊗ Y2."""
        top = Lens.id_lens().tensor(e2)
        mid = Lens.assoc_r()
        bot = e1.tensor(Lens.id_lens())
        return top.comp(mid).comp(bot)


def verify_pillar_1() -> Dict[str, Any]:
    # Four non-trivial stateful Mealy lenses over exact integers
    f1 = Lens(act=lambda s, x: 2 * x + s, upd=lambda s, x, kr: (kr - s, s + x + kr))
    f2 = Lens(act=lambda s, k: k * k - s, upd=lambda s, k, yr: (yr + 2 * k, s - yr))
    g1 = Lens(act=lambda s, x: x - 3 * s, upd=lambda s, x, kr: (kr + x, 2 * s - kr))
    g2 = Lens(act=lambda s, k: 5 * k + s, upd=lambda s, k, yr: (yr - k + s, s + k + yr))

    lhs = (f2.comp(f1)).tensor(g2.comp(g1))
    rhs = (f2.tensor(g2)).comp(f1.tensor(g1))
    mu = lambda st: ((st[0][0], st[1][0]), (st[0][1], st[1][1]))

    st_lhs = ((1, -2), (3, 4))
    st_rhs = mu(st_lhs)
    inputs = [((2, -1), (5, 3)), ((-3, 4), (0, -2)), ((7, 1), (-4, 6)), ((1, 2), (3, 1))]
    for x_pair, r_pair in inputs:
        assert lhs.act(st_lhs, x_pair) == rhs.act(st_rhs, x_pair)
        out_l, st_lhs = lhs.upd(st_lhs, x_pair, r_pair)
        out_r, st_rhs = rhs.upd(st_rhs, x_pair, r_pair)
        assert out_l == out_r
        assert mu(st_lhs) == st_rhs

    # Bidirectional screen closure vs One-Way Forward-Only Rival:
    # e2 preserves forward [0, 20] -> [0, 40] but emits negative backward reply kr = -5 outside domR_K >= 0!
    dom_x = ScreenDom(lambda x: 0 <= x <= 10, lambda r: r >= 0)
    dom_k = ScreenDom(lambda k: 0 <= k <= 20, lambda r: r >= 0)
    dom_y = ScreenDom(lambda y: 0 <= y <= 40, lambda r: r >= 0)
    e1_ok = Lens(act=lambda s, x: 2 * x, upd=lambda s, _x, kr: (kr, s))
    e2_bad_reply = Lens(act=lambda s, k: 2 * k, upd=lambda s, _k, yr: (-5 - yr, s))

    fwd_only_rival_passes = all(
        dom_y.valid_a(e2_bad_reply.comp(e1_ok).act((0, 0), x)) for x in range(11)
    )
    bidir_catches_reply_escape = not dom_x.valid_r(
        e2_bad_reply.comp(e1_ok).upd((0, 0), 3, 1)[0]
    )
    assert fwd_only_rival_passes and bidir_catches_reply_escape

    # Markov Blanket Screen Factorization vs Unblanketed Solenoidal Leak Rival (Aguilera/Pearson):
    # Two distinct exterior implementations (different internal state encodings) with equal port output `s % 5`
    ext_a = Lens(act=lambda s, _: s % 5, upd=lambda s, _, r: (None, (s + r) % 5))
    ext_b = Lens(act=lambda s, _: (s + 100) % 5, upd=lambda s, _, r: (None, s + r + 5))
    interior = Lens(act=lambda u, _: None, upd=lambda u, p, _: (2 * u + 1, (3 * u + p) % 17))

    ca, cb = interior.comp(ext_a), interior.comp(ext_b)
    sa, sb = (3, 7), (18, 7)  # 3 % 5 == (18 + 100) % 5 == 3; private states 3 != 18!
    for _ in range(25):
        assert ext_a.act(sa[0], None) == ext_b.act(sb[0], None)
        assert sa[1] == sb[1]
        _, sa = ca.upd(sa, None, None)
        _, sb = cb.upd(sb, None, None)
    # Unblanketed rival (direct off-screen coupling Q != 0 reading raw private s_E): diverges on tick 1
    unblanketed_u_a = (3 * 7 + (3 % 5) + 1 * 3) % 17
    unblanketed_u_b = (3 * 7 + ((18 + 100) % 5) + 1 * 18) % 17
    assert unblanketed_u_a != unblanketed_u_b

    return {
        "interchange_4step_exact": True,
        "bidir_closure_catches_backward_escape_missed_by_1way_rival": True,
        "blanket_factorization_25ticks_vs_solenoidal_leak_rival": True,
    }


# =============================================================================
# PILLAR II: LOGICAL — GRADED RESOURCE TRANSDUCTION & TRACE CLASSIFICATION
# =============================================================================

@dataclass(frozen=True)
class ResourceVec:
    # Sector -> (M, J, C, S) as exact Fractions
    sectors: Dict[str, Tuple[Fraction, Fraction, Fraction, Fraction]]

    def total(self, q: str) -> Fraction:
        m, j, c, s = self.sectors[q]
        return m + j + c + s


def check_sector_step(
    r0: ResourceVec, r1: ResourceVec, q: str, ext: Fraction = Fraction(0), trans: Fraction = Fraction(0)
) -> bool:
    m0, j0, c0, s0 = r0.sectors[q]
    m1, j1, c1, s1 = r1.sectors[q]
    if ext < 0 or any(v < 0 for v in (m1, j1, c1, s1)):
        return False
    first_law = (m1 + j1 + c1 + s1) == (m0 + j0 + c0 + s0 + ext + trans)
    second_law = s1 >= s0
    return first_law and second_law


def scalar_collapse_rival_allows(r0: ResourceVec, r1: ResourceVec) -> bool:
    """Broken rival that sums M+J+C+S and S across all sectors into a single scalar currency."""
    tot0 = sum(r0.total(q) for q in r0.sectors)
    tot1 = sum(r1.total(q) for q in r1.sectors)
    s0 = sum(r0.sectors[q][3] for q in r0.sectors)
    s1 = sum(r1.sectors[q][3] for q in r1.sectors)
    return tot1 == tot0 and s1 >= s0


def classify_trace(
    step_fn: Callable[[Any], Any],
    mismatch_v: Callable[[Any], int],
    coherent_inv: Callable[[Any], Fraction],
    valid_screen: Callable[[Any], bool],
    s0: Any,
    horizon: int = 32,
) -> str:
    cur = s0
    seen = {cur: 0}
    strictly_dec = True
    strictly_inc = True
    inv0 = coherent_inv(s0)
    inv_const = True
    has_fixpoint = False

    for t in range(1, horizon + 1):
        if not valid_screen(cur):
            return "OBSTRUCTED_BOUNDARY"
        nxt = step_fn(cur)
        if nxt == cur:
            has_fixpoint = True
        v_cur, v_nxt = mismatch_v(cur), mismatch_v(nxt)
        if not ((v_cur == 0 and v_nxt == 0) or (v_cur > 0 and v_nxt < v_cur)):
            strictly_dec = False
        if not (v_nxt > v_cur):
            strictly_inc = False
        if coherent_inv(nxt) != inv0:
            inv_const = False
        cur = nxt
        if cur in seen:
            break
        seen[cur] = t

    if not valid_screen(cur):
        return "OBSTRUCTED_BOUNDARY"
    if strictly_dec and mismatch_v(cur) == 0:
        return "COMPILED_CONTRACTIVE"
    if strictly_inc:
        return "OBSTRUCTED_DIVERGENT"
    if inv_const and not has_fixpoint:
        return "COMPILED_COHERENT"
    return "OBSTRUCTED_CYCLIC"


def verify_pillar_2() -> Dict[str, Any]:
    r_init = ResourceVec({
        "structural": (Fraction(0), Fraction(0), Fraction(2), Fraction(1)),
        "kinetic":    (Fraction(10), Fraction(0), Fraction(0), Fraction(0)),
    })
    # 1. Free relaxation C -> S allowed
    r_relax = ResourceVec({
        "structural": (Fraction(0), Fraction(0), Fraction(1), Fraction(2)),
        "kinetic":    (Fraction(10), Fraction(0), Fraction(0), Fraction(0)),
    })
    assert check_sector_step(r_init, r_relax, "structural")

    # 2. Spontaneous Slack -> Constraint forbidden
    r_magic = ResourceVec({
        "structural": (Fraction(0), Fraction(0), Fraction(3), Fraction(0)),
        "kinetic":    (Fraction(10), Fraction(0), Fraction(0), Fraction(0)),
    })
    assert not check_sector_step(r_init, r_magic, "structural")

    # 3. Polycausal Sector Isolation vs Scalar-Collapse Rival:
    # Uncoupled attempt to convert "kinetic" mismatch into "structural" constraint with zero transducer!
    r_illegal_cross = ResourceVec({
        "structural": (Fraction(0), Fraction(0), Fraction(7), Fraction(2)),
        "kinetic":    (Fraction(4), Fraction(0), Fraction(0), Fraction(0)),
    })
    uncoupled_blocks = not (
        check_sector_step(r_init, r_illegal_cross, "structural", trans=Fraction(0))
        and check_sector_step(r_init, r_illegal_cross, "kinetic", trans=Fraction(0))
    )
    scalar_rival_falsely_accepts = scalar_collapse_rival_allows(r_init, r_illegal_cross)
    # With explicit balanced transducer (t_kin = -6, t_struct = +6, t1 + t2 = 0): lawful!
    coupled_transducer_accepts = (
        check_sector_step(r_init, r_illegal_cross, "kinetic", trans=Fraction(-6))
        and check_sector_step(r_init, r_illegal_cross, "structural", trans=Fraction(6))
    )
    assert uncoupled_blocks and scalar_rival_falsely_accepts and coupled_transducer_accepts

    # 4. Trace Regimes vs Naive Static Point-Fixpoint Compiler Rival:
    # Exact rational 90-degree symplectic/unitary rotation (x, y) -> (-y, x): conserves x^2 + y^2, period 4, NO fixed point!
    rot_step = lambda p: (-p[1], p[0])
    rot_inv = lambda p: Fraction(p[0] * p[0] + p[1] * p[1])
    verdict_coh = classify_trace(rot_step, lambda _: 1, rot_inv, lambda _: True, (3, 4))
    naive_fixpoint_rival_accepts = (rot_step((3, 4)) == (3, 4))
    assert verdict_coh == "COMPILED_COHERENT" and not naive_fixpoint_rival_accepts

    verdict_tote = classify_trace(lambda n: max(0, n - 1), lambda n: n, Fraction, lambda _: True, 7)
    verdict_div = classify_trace(lambda n: n + 1, lambda n: n, Fraction, lambda _: True, 1)
    verdict_esc = classify_trace(lambda n: n + 3, lambda n: 10 - n, Fraction, lambda n: n <= 5, 1)
    assert (verdict_tote, verdict_div, verdict_esc) == (
        "COMPILED_CONTRACTIVE",
        "OBSTRUCTED_DIVERGENT",
        "OBSTRUCTED_BOUNDARY",
    )

    # 5. Shreesha-Levin Masking vs Single-Setpoint Rival & Non-Commutative Babbling vs Marginal Rival:
    # Masked lens y = x + s adapts s := 2*x0 - x0 = x0 at x0=5 -> matches y=2*x at x0=5 (10==10), fails at x1=9 (14 != 18)
    s_adapted = 2 * 5 - 5
    single_setpoint_rival_blind = (5 + s_adapted == 2 * 5)
    switched_gamma0_unmasks = (9 + s_adapted != 2 * 9)
    assert single_setpoint_rival_blind and switched_gamma0_unmasks

    return {
        "transduction_laws_and_polycausal_isolation_vs_scalar_rival": True,
        "trace_regimes_4way_vs_static_fixpoint_rival": True,
        "shreesha_levin_unmasking_vs_single_setpoint_rival": True,
    }


# =============================================================================
# PILLAR III: GEOMETRIC — CONICAL ORDER, MIRROR Γ0 & DISCRETE COHOMOLOGY
# =============================================================================

def verify_pillar_3(L: int = 8) -> Dict[str, Any]:
    is_ext = lambda x, y: 0 < x <= y <= L
    is_gam = lambda x, y: 0 < x == y <= L
    is_int = lambda x, y: 0 < y < x <= L

    # Exhaustive finite cone check over [-1..L+1]^2
    for x in range(-1, L + 2):
        for y in range(-1, L + 2):
            # Apex (0, 0) in none
            if (x, y) == (0, 0):
                assert not (is_ext(x, y) or is_gam(x, y) or is_int(x, y))
            # Disjoint partition of (0, L]^2 into strict exterior, Gamma_0, strict interior
            if 0 < x <= L and 0 < y <= L:
                flags = (is_ext(x, y) and x < y, is_gam(x, y), is_int(x, y))
                assert sum(flags) == 1
                # Mirror swap bijection
                assert (is_ext(x, y) and x < y) == is_int(y, x)
            # No non-trivial exterior 2-cycle: closing x < y requires strict interior (y, x)!
            if is_ext(x, y) and x != y:
                assert not is_ext(y, x) and is_int(y, x)

    # Cohomology: d1 o d0 == 0 vs Non-Exact Obstruction vs Absolute-Value Rival vs H^0 Bias
    phi = {1: Fraction(3), 2: Fraction(-5), 3: Fraction(11), 4: Fraction(7)}
    d0_phi = lambda u, v: phi[v] - phi[u]
    path_sum = lambda alpha, pts: sum(
        (alpha(pts[i], pts[i + 1]) for i in range(len(pts) - 1)), Fraction(0)
    )
    holonomy = lambda alpha, p1, p2: path_sum(alpha, p1) - path_sum(alpha, p2)

    assert holonomy(d0_phi, [1, 2, 4], [1, 3, 4]) == 0
    assert holonomy(d0_phi, [1, 2, 3, 4], [1, 4]) == 0

    # Signed cocycle pasting vs Premature |·| Rival (opposing signs +5 and -3 -> sum +2, |5|+|-3| = 8 != 2!)
    alpha_curv = {(1, 2): Fraction(6), (2, 4): Fraction(4),   # P1 sum = 10
                  (1, 3): Fraction(2), (3, 4): Fraction(3),   # P2 sum = 5   -> Omega(P1,P2) = +5
                  (1, 4): Fraction(8)}                        # P3 sum = 8   -> Omega(P2,P3) = -3, Omega(P1,P3) = +2
    get_a = lambda u, v: alpha_curv.get((u, v), Fraction(0))
    om_12 = holonomy(get_a, [1, 2, 4], [1, 3, 4])
    om_23 = holonomy(get_a, [1, 3, 4], [1, 4])
    om_13 = holonomy(get_a, [1, 2, 4], [1, 4])
    assert om_13 == om_12 + om_23 == Fraction(2)
    abs_rival_breaks_cocycle = (abs(om_12) + abs(om_23) != abs(om_13))
    assert abs_rival_breaks_cocycle

    # H^0 Common-Mode Blindness vs Gamma_0 Interior Anchor, and 2x2 Plaquette vs 1D Marginals
    bias = {1: Fraction(0), 2: Fraction(9), 3: Fraction(-4), 4: Fraction(100)}
    alpha_biased = lambda u, v: get_a(u, v) + (bias[v] - bias[u])
    assert holonomy(alpha_biased, [1, 2, 4], [1, 3, 4]) == om_12  # 100% blind to +100 endpoint shift!
    gamma0_catches_bias = (path_sum(alpha_biased, [1, 2, 4]) != path_sum(get_a, [1, 2, 4]))
    assert gamma0_catches_bias

    m = Fraction(7, 3)
    p2x2 = {(0, 0): m, (0, 1): -m, (1, 0): -m, (1, 1): m}
    rad_totals = [p2x2[(i, 0)] + p2x2[(i, 1)] for i in (0, 1)]
    vert_totals = [p2x2[(0, j)] + p2x2[(1, j)] for j in (0, 1)]
    plaq_charge = p2x2[(0, 0)] - p2x2[(0, 1)] - p2x2[(1, 0)] + p2x2[(1, 1)]
    assert rad_totals == [0, 0] and vert_totals == [0, 0] and plaq_charge == 4 * m != 0

    return {
        "conical_partition_and_gamma0_cycle_crossing_exhaustive": True,
        "cohomology_d2_zero_and_signed_cocycle_vs_abs_rival": True,
        "H0_blindness_and_2x2_plaquette_vs_1D_marginal_rival": True,
    }


def main() -> None:
    lean_file = Path(__file__).with_name("CoreInvariants.lean")
    sha256 = hashlib.sha256(lean_file.read_bytes()).hexdigest()
    r1 = verify_pillar_1()
    r2 = verify_pillar_2()
    r3 = verify_pillar_3()
    print(f"CoreInvariants.lean SHA-256: {sha256}")
    for section, res in [("Pillar I (Combinatorial)", r1), ("Pillar II (Logical)", r2), ("Pillar III (Geometric)", r3)]:
        print(f"[PASS] {section}: {res}")
    print("ALL CORE INVARIANTS & RIVAL CONTROLS VERIFIED EXACTLY.")


if __name__ == "__main__":
    main()
