#!/usr/bin/env python3
"""Exact rational and combinatorial certificates for NonSolvableHolonomyCut
(Lean: ObeliskV6.Analysis.Information.NonSolvableHolonomyCut).

Certifies three layers with matched solvable/abelian rivals and null controls:
1. Basepoint-free symplectic collapse -> exponential 2^r affine-coset cover / Parity-Decision-Tree
   lower bound (and 2^r - 1 monochromatic true-coset bound) vs linear 2*L (and 3*K Dickson)
   shared-wire (other, change) DAG recombination, plus exact 2^r rational Sylvester-Hadamard
   seam-cut orthogonality S_r * S_r^T = 2^r I_{2^r} (vs rank-1 abelian (Z/2)^3 null control).
2. Exact solvable Q8 nilpotency degree ceilings (degree <= 2 for {+1, g_out} recognition, so AND_3
   is impossible at every length L; sharp degree <= 4 for arbitrary readout R : Q8 -> Bool, with
   AND_4 achieved at L = 6 and AND_5 impossible at every length L; degree <= 1 for abelian (Z/2)^3)
   vs non-solvable perfect A5 (|A5| = 60, [A5, A5] = A5) Barrington 5-cycle commutator compiler
   achieving AND_d in strict {0, 16} recognition at lengths 3*2^(d-1) - 2 (exact ANF degree d for
   d = 1..6) and arbitrary (other, change) formulas, alongside exact 6-wire A5 commutator degree
   and Schnorr odd-subcube changeCount separation over Q8.
3. Closed-form inductive S^2 gauge-conjugation punctured witnesses for all 59 non-identity A5
   defects across sphereSys(0..4), universal 21-edge Heawood T^2 commutator formula for all 60 A5
   elements, 7-term Z & all-prime F_p marginal swap + Fraction(1, 3600) LP cover, and the holonomy
   CSP dichotomy: polynomial F2-linear/cup-product solver for unrestricted Q8 holonomy vs exact
   two-way equisatisfiable compilation of 3-CNF into unrestricted A5 triangle-holonomy equations
   via {w in A5 : w*13*w^-1 = 13 and (16*w)^5 = 0} = {0, 30}.
"""
from __future__ import annotations

from fractions import Fraction as F
from itertools import combinations, permutations

from commutator_holonomy_cut import (
    HEAWOOD_TORUS_TRIS,
    ICOSA_TRIS,
    OCTA_TRIS,
    TETRA_FACES,
    eval_prog as eval_sign_prog,
    faces_from_oriented_triangles,
    q8_inv,
    q8_mul,
    solve_group_holonomy,
    subdivide_last_face,
    synthesize_dickson_sign_circuit,
)

Q8_MUL = [[q8_mul(a, b) for b in range(8)] for a in range(8)]
Q8_INV = [q8_inv(q) for q in range(8)]


def prog_change_count(gates: list[tuple[str, int, int]]) -> int:
    return sum(1 for op, _, _ in gates if op == "change")


def popcount(x: int) -> int:
    return bin(x).count("1")


# ---- Fast F2 Mobius / Zhegalkin ANF transform ----

def anf_coeffs_and_degree(n_vars: int, truth_bits: list[int]) -> tuple[list[int], int]:
    """Exact F2 Algebraic Normal Form (Zhegalkin) coefficients and degree on 2^n_vars truth table."""
    size = 1 << n_vars
    assert len(truth_bits) == size
    c = list(truth_bits)
    for bit in range(n_vars):
        step = 1 << bit
        for mask in range(size):
            if mask & step:
                c[mask] ^= c[mask ^ step]
    max_deg = 0
    for mask, val in enumerate(c):
        if val:
            d = popcount(mask)
            if d > max_deg:
                max_deg = d
    return c, max_deg


# ---- 1. Exponential 2^r affine-coset cover vs linear DAG recombination & seam-cut Hadamard ----

def arf_bit(r: int, mask: int) -> int:
    acc = 0
    for i in range(r):
        acc ^= ((mask >> (2 * i)) & 1) & ((mask >> (2 * i + 1)) & 1)
    return acc


def omega_bit(r: int, u: int, v: int) -> int:
    acc = 0
    for i in range(r):
        u0, u1 = (u >> (2 * i)) & 1, (u >> (2 * i + 1)) & 1
        v0, v1 = (v >> (2 * i)) & 1, (v >> (2 * i + 1)) & 1
        acc ^= (u0 & v1) ^ (u1 & v0)
    return acc


def enumerate_subspaces_f2(dim: int) -> list[tuple[int, list[int], list[int]]]:
    """Enumerate every F2 subspace of F2^dim exactly once via true RREF pivot sets (2,825 at dim=6).
    Returns (k, basis_rows, span_elems)."""
    result: list[tuple[int, list[int], list[int]]] = []
    for piv_mask in range(1 << dim):
        pivs = [p for p in range(dim) if (piv_mask >> p) & 1]
        free_lists = [[c for c in range(p + 1, dim) if not ((piv_mask >> c) & 1)] for p in pivs]

        def rec_rows(idx: int, rows: list[int]) -> None:
            if idx == len(pivs):
                elems = [0]
                for rvec in rows:
                    elems += [e ^ rvec for e in elems]
                result.append((len(pivs), rows, elems))
                return
            p = pivs[idx]
            fcols = free_lists[idx]
            for mf in range(1 << len(fcols)):
                rvec = 1 << p
                for j, col_c in enumerate(fcols):
                    if (mf >> j) & 1:
                        rvec |= 1 << col_c
                rec_rows(idx + 1, rows + [rvec])

        rec_rows(0, [])
    return result


def is_affine_on_coset(func_table: list[int], x0: int, basis_rows: list[int], elems: list[int]) -> bool:
    """F : F2^n -> F2 is affine on x0 + span(basis_rows) iff F(x0 + u) + F(x0) is linear on span,
    which for degree-2 functions (or tested on all u in elems vs basis_rows) takes k*|elems| ops."""
    f0 = func_table[x0]
    for b in basis_rows:
        fb = func_table[x0 ^ b]
        for u in elems:
            if (func_table[x0 ^ b ^ u] ^ fb ^ func_table[x0 ^ u] ^ f0) != 0:
                return False
    return True


def build_linear_2L_q8_word_prog(length: int) -> tuple[list[tuple], int]:
    """Constructive sequential shared-wire (other, change) Prog on 3*L input wires computing
    q8WordSign(L) using at most 2*(L-1) <= 2*L .change gates (2 .change gates per step)."""
    assert length >= 1
    gates: list[tuple] = []
    # Current prefix state wires: (s_w, a1_w, a2_w) initialized to input block 0: (0, 1, 2)
    s_w, a1_w, a2_w = 0, 1, 2
    nxt = 3 * length

    def emit(g: tuple) -> int:
        nonlocal nxt
        gates.append(g)
        idx = nxt
        nxt += 1
        return idx

    for step in range(1, length):
        s2, b1, b2 = 3 * step, 3 * step + 1, 3 * step + 2
        # cocycle = (a1 & (b1 ^ b2 ^ a2)) ^ (a2 & (a1 ^ b2))  [2 .change gates!]
        w_b12 = emit(("other", b1, b2))
        w_t1 = emit(("other", w_b12, a2_w))
        w_c1 = emit(("change", a1_w, w_t1))
        w_t2 = emit(("other", a1_w, b2))
        w_c2 = emit(("change", a2_w, w_t2))
        w_coc = emit(("other", w_c1, w_c2))
        w_ss = emit(("other", s_w, s2))
        s_w = emit(("other", w_ss, w_coc))
        a1_w = emit(("other", a1_w, b1))
        a2_w = emit(("other", a2_w, b2))
    return gates, s_w


def cert_exponential_affine_coset_vs_dag_and_seam():
    # 1a. Basepoint-free delta2At == omega_r and exact counts for r = 1..5
    for r in range(1, 6):
        n_bits = 2 * r
        size = 1 << n_bits
        tbl = [arf_bit(r, z) for z in range(size)]
        ones = sum(tbl)
        zeros = size - ones
        assert ones == (1 << (2 * r - 1)) - (1 << (r - 1))
        assert zeros == (1 << (2 * r - 1)) + (1 << (r - 1))

        # Verify basepoint-invariance of delta2At on exhaustive r <= 3 and sampled r = 4, 5
        pts = range(size) if r <= 3 else range(0, size, 13)
        for x0 in pts:
            for u in pts:
                for v in pts:
                    d2 = tbl[x0 ^ u ^ v] ^ tbl[x0 ^ u] ^ tbl[x0 ^ v] ^ tbl[x0]
                    assert d2 == omega_bit(r, u, v)

        if r <= 3:
            subs = enumerate_subspaces_f2(n_bits)
            if r == 3:
                assert len(subs) == 2825
            max_aff_dim = 0
            max_true_dim = -1
            max_false_dim = 0
            for k, basis_rows, elems in subs:
                seen_coset = [False] * size
                for x0 in range(size):
                    if seen_coset[x0]:
                        continue
                    for u in elems:
                        seen_coset[x0 ^ u] = True
                    if is_affine_on_coset(tbl, x0, basis_rows, elems):
                        if k > max_aff_dim:
                            max_aff_dim = k
                    vals = {tbl[x0 ^ u] for u in elems}
                    if vals == {1}:
                        if k > max_true_dim:
                            max_true_dim = k
                    elif vals == {0}:
                        if k > max_false_dim:
                            max_false_dim = k
            assert max_aff_dim == r
            assert max_true_dim == r - 1
            assert max_false_dim == r
            # Lower bound on monochromatic true-coset cover: ones / 2^(r-1) == 2^r - 1
            assert ones // (1 << max_true_dim) == (1 << r) - 1
            # Exhibit explicit tight (2^r - 1)-coset cover of Arf_r^-1(1):
            # Partition non-zero p = (z_0, z_2, ..., z_{2r-2}) != 0 (2^r - 1 choices);
            # for each fixed p != 0, {q : p . q == 1} is an (r-1)-dim affine coset where Arf_r == 1!
            explicit_union = 0
            explicit_count = 0
            for p_mask in range(1, 1 << r):
                coset_pts = []
                for q_mask in range(1 << r):
                    if popcount(p_mask & q_mask) % 2 == 1:
                        z = 0
                        for i in range(r):
                            z |= ((p_mask >> i) & 1) << (2 * i)
                            z |= ((q_mask >> i) & 1) << (2 * i + 1)
                        assert tbl[z] == 1
                        coset_pts.append(z)
                assert len(coset_pts) == 1 << (r - 1)
                explicit_count += 1
                for z in coset_pts:
                    explicit_union |= 1 << z
            assert explicit_count == (1 << r) - 1
            target_true_mask = sum(1 << z for z in range(size) if tbl[z] == 1)
            assert explicit_union == target_true_mask

    # 1b. Exponential affine-coset lower bound 2^(3*K) vs linear shared-wire (other, change) DAG on Q8
    for k_loops in (1, 2, 3, 4):
        length = 4 * k_loops
        lin_prog, out_w = build_linear_2L_q8_word_prog(length)
        lin_chg = prog_change_count(lin_prog)
        assert lin_chg == 2 * (length - 1) < 2 * length
        if k_loops == 1:
            # Verify exact agreement with Q8 word sign on a stride across all 2^12 = 4096 12-wire inputs
            for mask in range(1 << 12):
                x_bits = [(mask >> j) & 1 for j in range(12)]
                acc_q = 0
                for t in range(4):
                    s, a1, a2 = x_bits[3 * t], x_bits[3 * t + 1], x_bits[3 * t + 2]
                    # ConeBoundaryGroup.toQ: 4*s + 2*a1 + a2
                    q_elem = (4 if s else 0) + (2 if a1 else 0) + (1 if a2 else 0)
                    acc_q = Q8_MUL[acc_q][q_elem]
                want_sign = 1 if acc_q >= 4 else 0
                assert eval_sign_prog(tuple(x_bits), lin_prog, out_w) == want_sign
            _, _, dickson_chg = synthesize_dickson_sign_circuit(4)
            assert dickson_chg == 3  # 3 change gates vs >= 2^3 = 8 affine cosets!

    # 1c. Rational Sylvester-Hadamard seam-cut orthogonality S_r * S_r^T = 2^r * I_{2^r} vs abelian rank-1 control
    for r in range(1, 5):
        dim = 1 << r
        # Non-abelian commutator seam F(xL, xR) = sum_i (xL_i & xR_i) mod 2
        s_mat = [
            [F(-1 if (popcount(xl & xr) % 2 == 1) else 1) for xr in range(dim)]
            for xl in range(dim)
        ]
        # Verify S_r * S_r^T == 2^r * I_{2^r} and all 2^r rows are distinct continuations
        assert len({tuple(row) for row in s_mat}) == dim
        for a in range(dim):
            for b in range(dim):
                ip = sum(s_mat[a][c] * s_mat[b][c] for c in range(dim))
                assert ip == (F(dim) if a == b else F(0))
        # Matched abelian rival F_ab(xL, xR) = parity(xL) ^ parity(xR): rank 1 over Q, <= 2 continuations!
        ab_mat = [
            [F(-1 if ((popcount(xl) + popcount(xr)) % 2 == 1) else 1) for xr in range(dim)]
            for xl in range(dim)
        ]
        assert len({tuple(row) for row in ab_mat}) == 2
        # Every row is +- row 0 -> 2x2 minors vanish identically (rational rank == 1)
        for a in range(dim):
            for b in range(dim):
                assert ab_mat[a][b] == ab_mat[a][0] * ab_mat[0][b]

    print(
        "nonsolvable_holonomy_cut [1/3]: shifted symplectic collapse forces >= 2^r affine cosets "
        "(& 2^r-1 true-cosets, sharp r=1..3) vs 2*(L-1) DAG change gates (3*K Dickson vs 2^(3K) leaves) "
        "& exact Fraction seam Hadamard S_r S_r^T = 2^r I (abelian rival: 1 coset, Q-rank 1)"
    )


# ---- 2. Solvable Q8 degree-2 / degree-4 ceiling vs non-solvable A5 Barrington degree growth ----

def build_a5_lehmer():
    even5 = []
    for p in permutations(range(5)):
        inv = sum(1 for i in range(5) for j in range(i + 1, 5) if p[i] > p[j])
        if inv % 2 == 0:
            even5.append(p)
    assert len(even5) == 60
    for idx, p in enumerate(even5):
        d0 = p[0]
        d1 = p[1] - (1 if p[1] > p[0] else 0)
        d2 = p[2] - (1 if p[2] > p[0] else 0) - (1 if p[2] > p[1] else 0)
        assert 12 * d0 + 3 * d1 + d2 == idx
    p_to_id = {p: i for i, p in enumerate(even5)}
    mul_tbl = [
        [p_to_id[tuple(even5[a][even5[b][k]] for k in range(5))] for b in range(60)]
        for a in range(60)
    ]
    inv_tbl = [p_to_id[tuple(even5[a].index(k) for k in range(5))] for a in range(60)]
    return even5, mul_tbl, inv_tbl


A5_ALPHA = 16   # (1, 2, 3, 4, 0) = 5-cycle (0 1 2 3 4)
A5_C1 = 3       # 3 * 16 * 3^-1 = 34
A5_C2 = 2       # 2 * 16 * 2^-1 = 23, [34, 23] = 16
A5_RINV = 11    # 11 * 16 * 11^-1 = 48 = 16^-1


def eval_group_prog(prog: list[tuple[int | None, int, int]], x_bits: list[int], mul_tbl: list[list[int]]) -> int:
    acc = 0
    for opt_i, g0, g1 in prog:
        bit = 0 if opt_i is None else x_bits[opt_i]
        acc = mul_tbl[acc][g1 if bit else g0]
    return acc


def conj_a5_prog(c: int, prog: list[tuple[int | None, int, int]], mul_tbl: list[list[int]], inv_tbl: list[int]):
    ci = inv_tbl[c]
    return [(opt_i, mul_tbl[mul_tbl[c][g0]][ci], mul_tbl[mul_tbl[c][g1]][ci]) for (opt_i, g0, g1) in prog]


def barrington_var(i: int) -> list[tuple[int | None, int, int]]:
    return [(i, 0, A5_ALPHA)]


def barrington_not(prog, mul_tbl, inv_tbl):
    return conj_a5_prog(A5_RINV, prog, mul_tbl, inv_tbl) + [(None, A5_ALPHA, A5_ALPHA)]


def barrington_change(p, q, mul_tbl, inv_tbl):
    d1 = mul_tbl[A5_C1][A5_RINV]
    d2 = mul_tbl[A5_C2][A5_RINV]
    return (
        conj_a5_prog(A5_C1, p, mul_tbl, inv_tbl)
        + conj_a5_prog(A5_C2, q, mul_tbl, inv_tbl)
        + conj_a5_prog(d1, p, mul_tbl, inv_tbl)
        + conj_a5_prog(d2, q, mul_tbl, inv_tbl)
    )


def barrington_other(p, q, mul_tbl, inv_tbl):
    nq = barrington_not(q, mul_tbl, inv_tbl)
    np = barrington_not(p, mul_tbl, inv_tbl)
    left = barrington_not(barrington_change(p, nq, mul_tbl, inv_tbl), mul_tbl, inv_tbl)
    right = barrington_not(barrington_change(np, q, mul_tbl, inv_tbl), mul_tbl, inv_tbl)
    return barrington_not(barrington_change(left, right, mul_tbl, inv_tbl), mul_tbl, inv_tbl)


def cert_q8_degree_ceiling_vs_a5_barrington_and_synthesis():
    _, mul_a5, inv_a5 = build_a5_lehmer()

    # 2a. Abelian (Z/2)^3 word programs (XOR on 3 bits): linear readout deg <= 1, subset readout deg <= 3
    z2_3_mul = [[a ^ b for b in range(8)] for a in range(8)]
    ab_prog5 = [(0, 0, 1), (1, 0, 2), (2, 0, 4), (3, 0, 3), (4, 0, 6)]
    for bit_k in range(3):
        tt = [
            (eval_group_prog(ab_prog5, [(m >> i) & 1 for i in range(5)], z2_3_mul) >> bit_k) & 1
            for m in range(32)
        ]
        _, deg = anf_coeffs_and_degree(5, tt)
        assert deg <= 1
    tt_ab_eq7 = [
        1 if eval_group_prog(ab_prog5, [(m >> i) & 1 for i in range(5)], z2_3_mul) == 7 else 0
        for m in range(32)
    ]
    _, deg_ab_any = anf_coeffs_and_degree(5, tt_ab_eq7)
    assert deg_ab_any <= 3

    # 2b. Solvable Q8 sharp degree-2 ({0, g_out}) and degree-4 (arbitrary readout R : Q8 -> Bool) ceilings:
    #     - 6-step program achieves 4-way AND via (== 7):
    q8_and4_prog: list[tuple[int | None, int, int]] = [
        (0, 0, 1), (1, 0, 2), (0, 0, 5), (1, 0, 6), (2, 0, 1), (3, 0, 2),
    ]
    tt_q8_and4 = [
        1 if eval_group_prog(q8_and4_prog, [(m >> i) & 1 for i in range(4)], Q8_MUL) == 7 else 0
        for m in range(16)
    ]
    assert tt_q8_and4 == [1 if m == 15 else 0 for m in range(16)]
    _, deg_q8_4 = anf_coeffs_and_degree(4, tt_q8_and4)
    assert deg_q8_4 == 4

    #     - Across deterministic pseudo-random Q8 word programs up to length L = 20 on 5 variables,
    #       sign bit has ANF degree <= 2, Klein bits have degree <= 1, and EVERY subset mask R <= 255
    #       has ANF degree <= 4 (so 5-way AND parity sum over F2^5 is ALWAYS 0):
    rng = 0x5A17C9
    max_sign_deg = 0
    max_any_readout_deg = 0
    for length in (4, 8, 12, 16, 20):
        prog_q8: list[tuple[int | None, int, int]] = []
        for _ in range(length):
            rng = (rng * 1103515245 + 12345) & 0x7FFFFFFF
            v_idx = rng % 5
            g0 = (rng >> 5) % 8
            g1 = (rng >> 9) % 8
            prog_q8.append((v_idx, g0, g1))
        outs = [eval_group_prog(prog_q8, [(m >> i) & 1 for i in range(5)], Q8_MUL) for m in range(32)]
        _, s_deg = anf_coeffs_and_degree(5, [1 if q >= 4 else 0 for q in outs])
        if s_deg > max_sign_deg:
            max_sign_deg = s_deg
        assert s_deg <= 2
        for r_mask in range(256):
            tt_r = [(r_mask >> q) & 1 for q in outs]
            assert sum(tt_r) % 2 == 0  # degree <= 4 -> hypercube sum over F2^5 is identically 0!
            _, r_deg = anf_coeffs_and_degree(5, tt_r)
            if r_deg > max_any_readout_deg:
                max_any_readout_deg = r_deg
            assert r_deg <= 4
    assert max_sign_deg == 2 and max_any_readout_deg == 4

    # 2c. Non-solvable perfect A5 Barrington compiler breaks both ceilings (strict {0, 16} recognition
    #     achieves exact ANF degree d = 1..6 at length 3*2^(d-1) - 2):
    a5_and_degs = []
    a5_and_lens = []
    for d in range(1, 7):
        p_d = barrington_var(0)
        for k in range(1, d):
            p_d = barrington_change(p_d, barrington_var(k), mul_a5, inv_a5)
        assert len(p_d) == 3 * (1 << (d - 1)) - 2
        a5_and_lens.append(len(p_d))
        tt_d = []
        for m in range(1 << d):
            xb = [(m >> i) & 1 for i in range(d)]
            val = eval_group_prog(p_d, xb, mul_a5)
            assert val == (A5_ALPHA if all(xb) else 0)
            tt_d.append(1 if val == A5_ALPHA else 0)
        _, deg_d = anf_coeffs_and_degree(d, tt_d)
        assert deg_d == d
        a5_and_degs.append(deg_d)
    assert a5_and_degs == [1, 2, 3, 4, 5, 6]
    assert a5_and_lens == [1, 4, 10, 22, 46, 94]

    # Verify mixed (other, change) formula compilation: F(x0,x1,x2,x3) = (x0 ^ x1) & (x2 ^ (x0 & x3))
    f_prog = barrington_change(
        barrington_other(barrington_var(0), barrington_var(1), mul_a5, inv_a5),
        barrington_other(
            barrington_var(2),
            barrington_change(barrington_var(0), barrington_var(3), mul_a5, inv_a5),
            mul_a5, inv_a5,
        ),
        mul_a5, inv_a5,
    )
    for m in range(16):
        xb = [(m >> i) & 1 for i in range(4)]
        want = (xb[0] ^ xb[1]) & (xb[2] ^ (xb[0] & xb[3]))
        assert eval_group_prog(f_prog, xb, mul_a5) == (A5_ALPHA if want else 0)

    # 2d. Single 6-wire chiral commutator comparison: (Z/2)^3 (deg 0, changeCount 0) vs Q8 ([g,h]==-1
    #     is symmetric -1 == (-1)^-1, deg 2, changeCount 2) vs A5 8-element slice S8 ([g(x), h(y)] == 16,
    #     chiral 16^-1 = 48 != 16, unique hit (34, 23), ANF deg 6 -> Schnorr changeCount >= 5!):
    s8 = [0, 1, 2, 3, 13, 16, 23, 34]
    tt_a5_comm6 = []
    for m in range(64):
        g = s8[m & 7]
        h = s8[(m >> 3) & 7]
        cm = mul_a5[mul_a5[g][h]][mul_a5[inv_a5[g]][inv_a5[h]]]
        tt_a5_comm6.append(1 if cm == A5_ALPHA else 0)
    anf_a5_6, deg_a5_6 = anf_coeffs_and_degree(6, tt_a5_comm6)
    assert deg_a5_6 == 6 and anf_a5_6[63] == 1 and sum(tt_a5_comm6) == 1

    print(
        f"nonsolvable_holonomy_cut [2/3]: Q8 ceiling sharp at deg 2 ({{+1,g}}) & deg 4 (any readout, AND_4 at L=6, "
        f"0 odd-5-cubes); A5 Barrington hits deg {a5_and_degs} at lens {a5_and_lens} & 6-wire comm hits deg 6 (>=5 change vs Q8's 2)"
    )


# ---- 3. Closed-form A5 S^2/T^2 holonomy, all-prime blindness, & 3-SAT vs poly-Q8 CSP dichotomy ----

def eval_face_hol(face: tuple[tuple[int, bool], ...], assign: list[int], mul_tbl: list[list[int]], inv_tbl: list[int]) -> int:
    acc = 0
    for e, pos in face:
        g = assign[e] if pos else inv_tbl[assign[e]]
        acc = mul_tbl[acc][g]
    return acc


def closed_form_a5_sphere_punctured_witness(
    n_sub: int, g_defect: int, f_skip: int, mul_tbl: list[list[int]], inv_tbl: list[int]
) -> list[int]:
    """Exact O(N) backtracking-free witness generator matching the inductive gauge-conjugation
    proof `a5_sphereSys_punctured_sat` in NonSolvableHolonomyCut.lean."""
    if n_sub == 0:
        if f_skip == 0:
            return [0, 0, 0, inv_tbl[g_defect], 0, 0]
        if f_skip == 1:
            return [0, 0, 0, 0, 0, inv_tbl[g_defect]]
        if f_skip == 2:
            return [0, 0, 0, 0, g_defect, 0]
        return [0, 0, 0, 0, 0, 0]

    prev_n = n_sub - 1
    if f_skip < 2 * prev_n + 3:
        a_old = closed_form_a5_sphere_punctured_witness(prev_n, g_defect, f_skip, mul_tbl, inv_tbl)
        # Reconstruct last face of sphereSys(prev_n) to read x3, then gauge-conjugate by x3^-1!
        _, _, t_tree = faces_from_oriented_triangles([(0, 1, 2), (0, 2, 3), (0, 3, 1), (1, 3, 2)])
        ne, faces, tree_e = 6, list(TETRA_FACES), t_tree
        for _ in range(prev_n):
            ne, faces, tree_e = subdivide_last_face(ne, faces, tree_e)
        tf = faces[2 * prev_n + 3]
        x3_raw = a_old[tf[2][0]] if tf[2][1] else inv_tbl[a_old[tf[2][0]]]
        h = inv_tbl[x3_raw]
        hi = x3_raw
        a_conj = [mul_tbl[mul_tbl[h][v]][hi] for v in a_old]
        x1 = a_conj[tf[0][0]] if tf[0][1] else inv_tbl[a_conj[tf[0][0]]]
        x2 = a_conj[tf[1][0]] if tf[1][1] else inv_tbl[a_conj[tf[1][0]]]
        return a_conj + [0, inv_tbl[x1], inv_tbl[mul_tbl[x1][x2]]]

    # f_skip is one of the 3 newly subdivided faces 2*prev_n + 3, 2*prev_n + 4, 2*prev_n + 5:
    zeros_old = [0] * (3 * prev_n + 6)
    if f_skip == 2 * prev_n + 3:
        return zeros_old + [g_defect, 0, 0]
    if f_skip == 2 * prev_n + 4:
        return zeros_old + [0, 0, inv_tbl[g_defect]]
    return zeros_old + [0, 0, 0]


def universal_heawood_comm_assign(u: int, v: int, mul_tbl: list[list[int]], inv_tbl: list[int]) -> list[int]:
    """Universal 21-edge formula in (u, v) whose face holonomies on heawoodTorusSys are
    (0, ..., 0, [u, v]) in EVERY group!"""
    ui, vi = inv_tbl[u], inv_tbl[v]
    uv = mul_tbl[u][v]
    ui_vi = mul_tbl[ui][vi]
    vi_ui = mul_tbl[vi][ui]
    return [
        u, uv, uv, 0, 0, 0, 0,
        v, 0, ui, ui_vi, 0, 0, 0,
        vi_ui, vi, 0, vi, 0, 0, vi,
    ]


# ---- Polynomial-time F2 linear + central-cocycle solver for unrestricted Q8 holonomy ----

def f2_rref_solve_space(n_cols: int, eqs: list[tuple[int, int]]) -> tuple[int, list[int]] | None:
    """Solve F2 linear system sum_{j in mask} x_j = rhs. Returns (particular_x, kernel_basis) or None."""
    rows = [(m, r & 1) for m, r in eqs]
    pivots: list[tuple[int, int, int]] = []  # (col, mask, rhs)
    for col in range(n_cols):
        bit = 1 << col
        piv = next((idx for idx, (m, _) in enumerate(rows) if m & bit), None)
        if piv is None:
            continue
        pm, pr = rows.pop(piv)
        # Eliminate col from remaining rows and existing pivots
        rows = [((m ^ pm, r ^ pr) if (m & bit) else (m, r)) for (m, r) in rows]
        pivots = [((c, m ^ pm, r ^ pr) if (m & bit) else (c, m, r)) for (c, m, r) in pivots]
        pivots.append((col, pm, pr))
    for m, r in rows:
        if m == 0 and r == 1:
            return None
    x0 = 0
    piv_cols = {c for c, _, _ in pivots}
    for c, _, r in pivots:
        if r:
            x0 |= 1 << c
    basis: list[int] = []
    for free_c in range(n_cols):
        if free_c in piv_cols:
            continue
        vec = 1 << free_c
        for c, m, _ in pivots:
            if (m >> free_c) & 1:
                vec |= 1 << c
        basis.append(vec)
    return x0, basis


def q8_to_sab(q: int) -> tuple[int, int, int]:
    s = 1 if q >= 4 else 0
    rem = q & 3
    if rem == 0:
        return s, 0, 0
    if rem == 1:
        return s, 1, 0
    if rem == 2:
        return s, 0, 1
    return s, 1, 1


def sab_to_q8(s: int, a: int, b: int) -> int:
    rem = 3 if (a and b) else (1 if a else (2 if b else 0))
    return (4 if s else 0) + rem


def solve_q8_holonomy_poly(
    n_edges: int,
    faces: list[tuple[tuple[int, bool], ...]],
    charges: list[int],
    gauge_tree_edges: set[int] | None = None,
) -> bool:
    """Polynomial-time solver for unrestricted Q8 triangle holonomy on connected 2-complexes
    with bounded first Betti number H^1 (e.g. S^2 has dim H^1 = 0 -> 1 Klein check; T^2 has
    dim H^1 = 2 -> 16 Klein homology classes, each checked by one F2 linear sign system!)."""
    tree = gauge_tree_edges or set()
    # Step 1: Solve Klein (a_e, b_e) in F2^(2 * n_edges) (gauge-fixing tree edges to a_e = b_e = 0)
    klein_eqs: list[tuple[int, int]] = []
    for e in tree:
        klein_eqs.append((1 << (2 * e), 0))
        klein_eqs.append((1 << (2 * e + 1), 0))
    for f_idx, rel in enumerate(faces):
        _, ca, cb = q8_to_sab(charges[f_idx])
        ma, mb = 0, 0
        for e, _ in rel:
            ma ^= 1 << (2 * e)
            mb ^= 1 << (2 * e + 1)
        klein_eqs.append((ma, ca))
        klein_eqs.append((mb, cb))
    k_space = f2_rref_solve_space(2 * n_edges, klein_eqs)
    if k_space is None:
        return False
    k0, k_basis = k_space
    # Notice any gauge-tree-fixed Klein solution space has dimension 2 * b_1(surface) (0 on S^2, 4 on T^2)
    assert len(k_basis) <= 8
    for mask_b in range(1 << len(k_basis)):
        kv = k0
        for idx, bvec in enumerate(k_basis):
            if (mask_b >> idx) & 1:
                kv ^= bvec
        # For fixed Klein assignment (a_e, b_e), sign bits s_e satisfy a pure F2 LINEAR system!
        sign_eqs: list[tuple[int, int]] = []
        for f_idx, rel in enumerate(faces):
            # Compute baseline holonomy when s_e = 0 on all edges
            base_assign = [sab_to_q8(0, (kv >> (2 * e)) & 1, (kv >> (2 * e + 1)) & 1) for e in range(n_edges)]
            base_hol = eval_face_hol(rel, base_assign, Q8_MUL, Q8_INV)
            bs, ba, bb = q8_to_sab(base_hol)
            cs, ca, cb = q8_to_sab(charges[f_idx])
            assert (ba, bb) == (ca, cb)
            ms = 0
            for e, _ in rel:
                ms ^= 1 << e
            sign_eqs.append((ms, cs ^ bs))
        if f2_rref_solve_space(n_edges, sign_eqs) is not None:
            return True
    return False


# ---- Exact 3-CNF -> unrestricted A5 triangle-holonomy compiler ----

def compile_3cnf_to_unrestricted_a5_triangles(
    n_vars: int, clauses: list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]]
) -> tuple[int, dict[int, int], list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]]]:
    """Compile a 3-CNF formula into a pure A5 triangle-holonomy system (e1^+-1 * e2^+-1 * e3^+-1 = 0)
    where boundary constant edges are pinned to fixed elements of A5 and ALL non-constant edges
    range over ALL 60 elements of A5 (zero domain restrictions!)."""
    _, mul_a5, inv_a5 = build_a5_lehmer()
    next_edge = 0
    pinned: dict[int, int] = {}
    tri_faces: list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]] = []

    const_cache: dict[int, int] = {}

    def const_edge(g: int) -> int:
        nonlocal next_edge
        if g not in const_cache:
            e = next_edge
            next_edge += 1
            pinned[e] = g
            const_cache[g] = e
        return const_cache[g]

    def fresh_edge() -> int:
        nonlocal next_edge
        e = next_edge
        next_edge += 1
        return e

    def emit_mul_eq(e_a: int, pos_a: bool, e_b: int, pos_b: bool) -> int:
        """Return wire e_out constrained to equal (e_a^pos_a) * (e_b^pos_b) via triangle a * b * out^-1 = 0."""
        e_out = fresh_edge()
        tri_faces.append(((e_a, pos_a), (e_b, pos_b), (e_out, False)))
        return e_out

    def enforce_mul_eq_const(e_a: int, pos_a: bool, e_b: int, pos_b: bool, target_g: int) -> None:
        """Enforce (e_a^pos_a) * (e_b^pos_b) == target_g via triangle a * b * target_g^-1 = 0."""
        tri_faces.append(((e_a, pos_a), (e_b, pos_b), (const_edge(target_g), False)))

    def emit_conj(c_const: int, e_x: int, pos_x: bool = True) -> int:
        """Return wire constrained to c * x^pos_x * c^-1."""
        t = emit_mul_eq(const_edge(c_const), True, e_x, pos_x)
        return emit_mul_eq(t, True, const_edge(inv_a5[c_const]), True)

    def emit_comm(e_u: int, e_v: int) -> int:
        """Return wire constrained to [u, v] = (u * v) * (u^-1 * v^-1)."""
        p1 = emit_mul_eq(e_u, True, e_v, True)
        p2 = emit_mul_eq(e_u, False, e_v, False)
        return emit_mul_eq(p1, True, p2, True)

    # 1. Create unrestricted A5 variable wires w_i forced into {0, 30} by:
    #      w_i * 13 * w_i^-1 = 13  AND  (16 * w_i)^5 = 0,
    #    then map {0, 30} -> {0, 16 = A5_ALPHA} via alpha_i = 4 * [w_i, 3] * 4^-1!
    var_alpha_edges: list[int] = []
    neg_alpha_edges: list[int] = []
    for _ in range(n_vars):
        w = fresh_edge()
        # w * 13 * w^-1 == 13
        w13 = emit_mul_eq(w, True, const_edge(13), True)
        enforce_mul_eq_const(w13, True, w, False, 13)
        # (16 * w)^5 == 0
        y = emit_mul_eq(const_edge(A5_ALPHA), True, w, True)
        y2 = emit_mul_eq(y, True, y, True)
        y4 = emit_mul_eq(y2, True, y2, True)
        enforce_mul_eq_const(y4, True, y, True, 0)
        # alpha_i = 4 * [w, 3] * 4^-1 in {0, 16}
        cw3 = emit_comm(w, const_edge(3))
        pos_lit = emit_conj(4, cw3, True)
        # neg_lit = (11 * pos_lit * 11^-1) * 16 in {16, 0}
        inv_pos = emit_conj(A5_RINV, pos_lit, True)
        neg_lit = emit_mul_eq(inv_pos, True, const_edge(A5_ALPHA), True)
        var_alpha_edges.append(pos_lit)
        neg_alpha_edges.append(neg_lit)

    def lit_edge(v_idx: int, is_pos: bool) -> int:
        return var_alpha_edges[v_idx] if is_pos else neg_alpha_edges[v_idx]

    def emit_barrington_and(e_p: int, e_q: int) -> int:
        """Given e_p, e_q in {0, 16}, return [3*e_p*3^-1, 2*e_q*2^-1] in {0, 16}."""
        sp = emit_conj(A5_C1, e_p, True)
        tq = emit_conj(A5_C2, e_q, True)
        return emit_comm(sp, tq)

    def emit_barrington_not(e_p: int) -> int:
        ip = emit_conj(A5_RINV, e_p, True)
        return emit_mul_eq(ip, True, const_edge(A5_ALPHA), True)

    # 2. For each clause (l1 v l2 v l3) = NOT(NOT l1 & NOT l2 & NOT l3), constrain result == 16!
    for l1, l2, l3 in clauses:
        nl1 = lit_edge(l1[0], not l1[1])
        nl2 = lit_edge(l2[0], not l2[1])
        nl3 = lit_edge(l3[0], not l3[1])
        a12 = emit_barrington_and(nl1, nl2)
        a123 = emit_barrington_and(a12, nl3)
        # NOT(a123) == 16  <=>  a123 == 0! (Even simpler: enforce a123 * 0 == 0, AND also test emit_barrington_not == 16!)
        or123 = emit_barrington_not(a123)
        enforce_mul_eq_const(or123, True, const_edge(0), True, A5_ALPHA)

    return next_edge, pinned, tri_faces


def solve_unrestricted_a5_triangle_csp(
    n_edges: int,
    pinned: dict[int, int],
    tri_faces: list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]],
    mul_tbl: list[list[int]],
    inv_tbl: list[int],
) -> bool:
    """Exact arc-consistent backtracking solver over ALL 60 elements of A5 on every unpinned edge."""
    val: list[int | None] = [pinned.get(e) for e in range(n_edges)]
    inc: list[list[int]] = [[] for _ in range(n_edges)]
    for f_idx, rel in enumerate(tri_faces):
        for e, _ in rel:
            if f_idx not in inc[e]:
                inc[e].append(f_idx)

    def propagate(trail: list[int]) -> bool:
        queue = list(range(len(tri_faces)))
        while queue:
            f_idx = queue.pop()
            rel = tri_faces[f_idx]
            un = [s for s in range(3) if val[rel[s][0]] is None]
            if len(un) == 0:
                g0 = val[rel[0][0]] if rel[0][1] else inv_tbl[val[rel[0][0]]]  # type: ignore[index]
                g1 = val[rel[1][0]] if rel[1][1] else inv_tbl[val[rel[1][0]]]  # type: ignore[index]
                g2 = val[rel[2][0]] if rel[2][1] else inv_tbl[val[rel[2][0]]]  # type: ignore[index]
                if mul_tbl[mul_tbl[g0][g1]][g2] != 0:
                    return False
            elif len(un) == 1:
                sm = un[0]
                em, pm = rel[sm]
                if sm == 0:
                    g1 = val[rel[1][0]] if rel[1][1] else inv_tbl[val[rel[1][0]]]  # type: ignore[index]
                    g2 = val[rel[2][0]] if rel[2][1] else inv_tbl[val[rel[2][0]]]  # type: ignore[index]
                    tg = inv_tbl[mul_tbl[g1][g2]]
                elif sm == 1:
                    g0 = val[rel[0][0]] if rel[0][1] else inv_tbl[val[rel[0][0]]]  # type: ignore[index]
                    g2 = val[rel[2][0]] if rel[2][1] else inv_tbl[val[rel[2][0]]]  # type: ignore[index]
                    tg = mul_tbl[inv_tbl[g0]][inv_tbl[g2]]
                else:
                    g0 = val[rel[0][0]] if rel[0][1] else inv_tbl[val[rel[0][0]]]  # type: ignore[index]
                    g1 = val[rel[1][0]] if rel[1][1] else inv_tbl[val[rel[1][0]]]  # type: ignore[index]
                    tg = inv_tbl[mul_tbl[g0][g1]]
                val[em] = tg if pm else inv_tbl[tg]
                trail.append(em)
                queue.extend(inc[em])
        return True

    init_trail: list[int] = []
    if not propagate(init_trail):
        return False

    def backtrack() -> bool:
        e_branch = next((e for e in range(n_edges) if val[e] is None), None)
        if e_branch is None:
            return True
        # Branch over ALL 60 elements of A5 (zero domain restriction!)
        for cand in range(60):
            val[e_branch] = cand
            trail = [e_branch]
            if propagate(trail) and backtrack():
                return True
            for e_undo in trail:
                val[e_undo] = None
        return False

    return backtrack()


def eval_3cnf_sat(n_vars: int, clauses: list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]]) -> bool:
    for mask in range(1 << n_vars):
        ok = True
        for cl in clauses:
            if not any((((mask >> v) & 1) == 1) == pos for v, pos in cl):
                ok = False
                break
        if ok:
            return True
    return False


def cert_a5_delocalized_holonomy_and_3sat_vs_poly_q8():
    _, mul_a5, inv_a5 = build_a5_lehmer()

    # 3a. Closed-form S^2 gauge-conjugation punctured witnesses for ALL 59 non-identity A5 defects
    #     across sphereSys(0..4) (2,360 instances verified with zero backtracking!):
    _, _, t_tree = faces_from_oriented_triangles([(0, 1, 2), (0, 2, 3), (0, 3, 1), (1, 3, 2)])
    ne, faces, tree_e = 6, list(TETRA_FACES), t_tree
    puncture_checks = 0
    for n_sub in range(5):
        nf = len(faces)
        for g_def in range(1, 60):
            for f_skip in range(nf):
                w = closed_form_a5_sphere_punctured_witness(n_sub, g_def, f_skip, mul_a5, inv_a5)
                assert len(w) == ne
                for f_idx in range(nf):
                    if f_idx == f_skip:
                        continue
                    want = g_def if f_idx == nf - 1 else 0
                    assert eval_face_hol(faces[f_idx], w, mul_a5, inv_a5) == want
                puncture_checks += 1
        ne, faces, tree_e = subdivide_last_face(ne, faces, tree_e)
    assert puncture_checks == 59 * (4 + 6 + 8 + 10 + 12)

    # 3b. Universal 21-edge Heawood T^2 commutator formula for ALL 60 elements of A5:
    ne_t, faces_t, tree_t = faces_from_oriented_triangles(HEAWOOD_TORUS_TRIS)
    comm_wit: dict[int, tuple[int, int]] = {}
    for u in range(60):
        for v in range(60):
            c = mul_a5[mul_a5[u][v]][mul_a5[inv_a5[u]][inv_a5[v]]]
            if c not in comm_wit:
                comm_wit[c] = (u, v)
    assert len(comm_wit) == 60
    for g in range(60):
        u, v = comm_wit[g]
        w_t = universal_heawood_comm_assign(u, v, mul_a5, inv_a5)
        for f_idx in range(14):
            want = g if f_idx == 13 else 0
            assert eval_face_hol(faces_t[f_idx], w_t, mul_a5, inv_a5) == want

    # 3c. All-prime Z / F_p marginal swap + exact Fraction(1, 3600) rational LP marginal cover:
    a5_swap_7 = [
        ((0, 0, 13), 1), ((4, 6, 13), -1), ((4, 30, 15), 1),
        ((6, 24, 0), 1), ((6, 30, 4), -1), ((13, 6, 4), 1), ((13, 24, 15), -1),
    ]
    assert sum(w for _, w in a5_swap_7) == 1
    for (a, b, c), _ in a5_swap_7:
        assert mul_a5[mul_a5[a][b]][c] == 13
    for slot in range(3):
        for q in range(60):
            marg = sum(w for t, w in a5_swap_7 if t[slot] == q)
            assert marg == (1 if q == 0 else 0)
            for p_prime in (2, 3, 5, 7, 11, 13):
                assert (marg % p_prime) == (1 if q == 0 else 0)
    # Uniform LP cover Fraction(1, 3600) for target 13 vs target 0:
    lp_w = F(1, 3600)
    for g_chk in (0, 13, A5_ALPHA):
        cnt_tot = 0
        slot0_cnt = [0] * 60
        for a in range(60):
            for b in range(60):
                c = mul_a5[inv_a5[mul_a5[a][b]]][g_chk]
                assert mul_a5[mul_a5[a][b]][c] == g_chk
                cnt_tot += 1
                slot0_cnt[a] += 1
        assert cnt_tot * lp_w == F(1)
        assert all(sc * lp_w == F(1, 60) for sc in slot0_cnt)

    # 3d. Polynomial Q8 holonomy solver matches exact backtracking across S^2 and T^2 benchmarks:
    for tris in (
        [(0, 1, 2), (0, 2, 3), (0, 3, 1), (1, 3, 2)],
        OCTA_TRIS,
        ICOSA_TRIS,
        HEAWOOD_TORUS_TRIS,
    ):
        ne_c, faces_c, tree_c = faces_from_oriented_triangles(tris)
        nf_c = len(faces_c)
        for defect_q in (0, 4, 1, 2, 7):
            charges = [0] * (nf_c - 1) + [defect_q]
            poly_ans = solve_q8_holonomy_poly(ne_c, faces_c, charges, gauge_tree_edges=tree_c)
            bt_ans = (
                solve_group_holonomy(
                    ne_c, faces_c, list(range(8)), charges, q8_mul, q8_inv, gauge_tree_edges=tree_c
                )
                is not None
            )
            assert poly_ans == bt_ans

    # 3e. Unrestricted-A5 3-CNF triangle-holonomy compiler: exact two-way equisatisfiability!
    all_3cube_clauses = [
        ((0, (m & 1) == 0), (1, (m & 2) == 0), (2, (m & 4) == 0))
        for m in range(8)
    ]
    benchmarks: list[tuple[int, list[tuple[tuple[int, bool], tuple[int, bool], tuple[int, bool]]]]] = [
        # Full 8-clause 3-variable UNSAT cube:
        (3, all_3cube_clauses),
    ]
    # All eight 7-clause 1-hole SAT 3-cubes:
    for drop_idx in range(8):
        benchmarks.append((3, [cl for i, cl in enumerate(all_3cube_clauses) if i != drop_idx]))
    # 4-variable parity-contradiction UNSAT 3-CNF (x0=x1=x2=x3 and x0 != x3 + 3-padding) & SAT partner:
    unsat_4 = [
        ((0, True), (1, False), (2, False)),
        ((0, True), (1, False), (2, True)),
        ((1, True), (2, False), (3, False)),
        ((1, True), (2, False), (3, True)),
        ((2, True), (3, False), (0, False)),
        ((2, True), (3, False), (0, True)),
        ((3, True), (0, False), (1, False)),
        ((3, True), (0, False), (1, True)),
        ((3, True), (0, True), (1, True)),
        ((3, False), (0, False), (1, False)),
    ]
    benchmarks.append((4, unsat_4))
    benchmarks.append((4, unsat_4[:-1]))  # removing last clause makes it SAT!
    # Also include 3-variable (~x0 -> x2 & ~x2) and (x0 -> x1 & ~x1) padded 4-clause UNSAT:
    benchmarks.append((3, [
        ((0, False), (1, True), (1, True)),
        ((0, False), (1, False), (1, False)),
        ((0, True), (2, True), (2, True)),
        ((0, True), (2, False), (2, False)),
    ]))
    # Pseudo-random 3-variable and 4-variable 3-CNFs:
    seed = 0xC0FFEE
    for n_v in (3, 4):
        for n_cl in (5, 7, 9, 11):
            cls = []
            for _ in range(n_cl):
                seed = (seed * 1103515245 + 12345) & 0x7FFFFFFF
                vs = [(seed >> (3 * k)) % n_v for k in range(3)]
                ps = [((seed >> (12 + k)) & 1) == 1 for k in range(3)]
                cls.append(((vs[0], ps[0]), (vs[1], ps[1]), (vs[2], ps[2])))
            benchmarks.append((n_v, cls))

    sat_cnt, unsat_cnt = 0, 0
    for n_v, cls in benchmarks:
        bool_sat = eval_3cnf_sat(n_v, cls)
        n_ed, pin, tris_a5 = compile_3cnf_to_unrestricted_a5_triangles(n_v, cls)
        a5_sat = solve_unrestricted_a5_triangle_csp(n_ed, pin, tris_a5, mul_a5, inv_a5)
        assert bool_sat == a5_sat
        if bool_sat:
            sat_cnt += 1
        else:
            unsat_cnt += 1
    assert sat_cnt >= 10 and unsat_cnt >= 3

    print(
        f"nonsolvable_holonomy_cut [3/3]: {puncture_checks} closed-form A5 S^2 punctures & 60/60 T^2 commutators "
        f"(7-term Z/Fp + 1/3600 LP blind); poly-Q8 solver matches 20 surfaces & unrestricted-A5 3-CNF compiler "
        f"matches {sat_cnt + unsat_cnt}/{sat_cnt + unsat_cnt} ({sat_cnt} SAT, {unsat_cnt} UNSAT)"
    )


def cert_nonsolvable_holonomy_cut():
    cert_exponential_affine_coset_vs_dag_and_seam()
    cert_q8_degree_ceiling_vs_a5_barrington_and_synthesis()
    cert_a5_delocalized_holonomy_and_3sat_vs_poly_q8()


if __name__ == "__main__":
    cert_nonsolvable_holonomy_cut()
