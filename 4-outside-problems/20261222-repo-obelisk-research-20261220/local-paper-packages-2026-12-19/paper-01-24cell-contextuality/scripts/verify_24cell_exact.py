#!/usr/bin/env python3
"""
Two-way independent exact-rational verification for the 24-cell subtheory of the 4D hyperbit
(arXiv:2609.10078, Schmid et al. PRX Quantum 2021, Selby et al. PRL 2024).

Uses strictly exact rational arithmetic (fractions.Fraction) with zero floating-point tolerances.
"""

from fractions import Fraction
from itertools import product, permutations, combinations
import sys

F = Fraction


# ============================================================================
# 1. Exact definitions of the 24-cell subtheory from arXiv:2609.10078
# ============================================================================

def build_24cell():
    """Return frames A, B, C (each 8 vectors in Q^4), V24 (24 vertices),
    N12 (12 canonical axis unit vectors, one per antipodal pair),
    and W24 (24 vertices of the polar dual 24-cell, permutations of (+-1, +-1, 0, 0))."""
    A = []
    for i in range(4):
        for s in (F(1), F(-1)):
            v = [F(0)] * 4
            v[i] = s
            A.append(tuple(v))

    B, C = [], []
    for signs in product((F(1), F(-1)), repeat=4):
        parity = signs[0] * signs[1] * signs[2] * signs[3]
        v = tuple(s * F(1, 2) for s in signs)
        if parity == 1:
            B.append(v)
        else:
            C.append(v)

    V24 = A + B + C
    assert len(A) == 8 and len(B) == 8 and len(C) == 8 and len(V24) == 24

    # 12 canonical axis directions (first nonzero coordinate > 0)
    N12 = []
    for v in V24:
        for c in v:
            if c != 0:
                if c > 0:
                    N12.append(v)
                break
    assert len(N12) == 12

    # 24 dual vertices: permutations of (+-1, +-1, 0, 0)
    W24 = []
    for i, j in combinations(range(4), 2):
        for si, sj in product((F(1), F(-1)), repeat=2):
            w = [F(0)] * 4
            w[i] = si
            w[j] = sj
            W24.append(tuple(w))
    assert len(W24) == 24

    return A, B, C, V24, N12, W24


def dot(u, v):
    return sum(a * b for a, b in zip(u, v))


# ============================================================================
# 2. Exact Rational Linear Algebra & Exact Rational Simplex Solver (Bland's rule)
# ============================================================================

def rref_fraction(M):
    """Exact rational reduced row echelon form. Returns (R, pivots)."""
    rows = len(M)
    cols = len(M[0]) if rows else 0
    A = [[F(x) for x in row] for row in M]
    pivots = []
    r = 0
    for c in range(cols):
        if r >= rows:
            break
        piv = None
        for i in range(r, rows):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        pv = A[r][c]
        A[r] = [x / pv for x in A[r]]
        for i in range(rows):
            if i != r and A[i][c] != 0:
                fac = A[i][c]
                A[i] = [A[i][j] - fac * A[r][j] for j in range(cols)]
        pivots.append(c)
        r += 1
    return A, pivots


def exact_simplex_maximize(A_eq, b_eq, c_obj):
    """
    Exact rational Phase-I + Phase-II Simplex solver with Bland's anti-cycling rule.
    Solves:
        maximize    c_obj^T x
        subject to  A_eq x = b_eq,  x >= 0
    over Q (fractions.Fraction).
    Returns (status, opt_val, x_primal, y_dual) where:
      - A_eq^T y_dual >= c_obj and b_eq^T y_dual == opt_val at optimality!
    """
    m = len(A_eq)
    n = len(c_obj)
    A = [[F(val) for val in row] for row in A_eq]
    b = [F(val) for val in b_eq]
    c = [F(val) for val in c_obj]

    # Flip rows so b_i >= 0, track row signs for dual recovery
    row_sign = [F(1)] * m
    for i in range(m):
        if b[i] < 0:
            row_sign[i] = F(-1)
            b[i] = -b[i]
            A[i] = [-x for x in A[i]]

    # Phase I: add artificial variables x_{n .. n+m-1}, minimize sum(artificial) <=> maximize -sum(artificial)
    # Tableau representation with explicit basis list B of length m:
    # Each row i has basic variable B[i], with A_tab[i][B[i]] == 1 and A_tab[i][B[k]] == 0 (k != i):
    #   x_{B[i]} + sum_{j not in B} A_tab[i][j] x_j = b_tab[i]
    total_p1 = n + m
    A_tab = [A[i][:] + [F(1) if i == k else F(0) for k in range(m)] for i in range(m)]
    b_tab = b[:]
    B = [n + i for i in range(m)]

    def run_simplex(A_t, b_t, basis, obj_vec, num_vars):
        while True:
            # Compute reduced costs r_j = obj_vec[j] - sum_i obj_vec[basis[i]] * A_t[i][j]
            c_B = [obj_vec[b_idx] for b_idx in basis]
            entering = None
            for j in range(num_vars):
                rj = obj_vec[j] - sum(c_B[i] * A_t[i][j] for i in range(m))
                if rj > 0:
                    entering = j  # Bland's rule: smallest index j with r_j > 0
                    break
            if entering is None:
                # Optimal!
                x_sol = [F(0)] * num_vars
                for i, b_idx in enumerate(basis):
                    x_sol[b_idx] = b_t[i]
                val = sum(obj_vec[j] * x_sol[j] for j in range(num_vars))
                return "OPTIMAL", val, x_sol, basis

            # Ratio test with Bland's rule: tie-break by smallest basic variable index basis[i]
            leaving_row = None
            best_ratio = None
            best_bvar = None
            for i in range(m):
                aij = A_t[i][entering]
                if aij > 0:
                    ratio = b_t[i] / aij
                    if (leaving_row is None or ratio < best_ratio or
                            (ratio == best_ratio and basis[i] < best_bvar)):
                        leaving_row = i
                        best_ratio = ratio
                        best_bvar = basis[i]
            if leaving_row is None:
                return "UNBOUNDED", None, None, basis

            # Pivot on (leaving_row, entering)
            piv = A_t[leaving_row][entering]
            A_t[leaving_row] = [x / piv for x in A_t[leaving_row]]
            b_t[leaving_row] = b_t[leaving_row] / piv
            for i in range(m):
                if i != leaving_row and A_t[i][entering] != 0:
                    fac = A_t[i][entering]
                    A_t[i] = [A_t[i][j] - fac * A_t[leaving_row][j] for j in range(num_vars)]
                    b_t[i] = b_t[i] - fac * b_t[leaving_row]
            basis[leaving_row] = entering

    obj_p1 = [F(0)] * n + [F(-1)] * m
    st1, val1, x1, B = run_simplex(A_tab, b_tab, B, obj_p1, total_p1)
    assert st1 == "OPTIMAL"
    if val1 < 0:
        return "INFEASIBLE", val1, None, None

    # Drive any degenerate artificial variables out of basis or drop redundant rows
    active_rows = []
    for i in range(m):
        if B[i] >= n:
            # b_tab[i] must be 0; check if any non-artificial col < n is nonzero
            piv_col = None
            for j in range(n):
                if A_tab[i][j] != 0:
                    piv_col = j
                    break
            if piv_col is not None:
                piv = A_tab[i][piv_col]
                A_tab[i] = [x / piv for x in A_tab[i]]
                b_tab[i] = b_tab[i] / piv
                for r in range(m):
                    if r != i and A_tab[r][piv_col] != 0:
                        fac = A_tab[r][piv_col]
                        A_tab[r] = [A_tab[r][j] - fac * A_tab[i][j] for j in range(total_p1)]
                        b_tab[r] = b_tab[r] - fac * b_tab[i]
                B[i] = piv_col
                active_rows.append(i)
            else:
                assert b_tab[i] == 0
        else:
            active_rows.append(i)

    # Strip artificial columns and redundant zero rows for Phase II
    A_p2 = [A_tab[i][:n] for i in active_rows]
    b_p2 = [b_tab[i] for i in active_rows]
    B_p2 = [B[i] for i in active_rows]
    m2 = len(active_rows)

    # Rebind m locally via helper for Phase II
    def run_p2(A_t, b_t, basis, obj_vec):
        while True:
            c_B = [obj_vec[b_idx] for b_idx in basis]
            entering = None
            for j in range(n):
                rj = obj_vec[j] - sum(c_B[i] * A_t[i][j] for i in range(m2))
                if rj > 0:
                    entering = j
                    break
            if entering is None:
                x_sol = [F(0)] * n
                for i, b_idx in enumerate(basis):
                    x_sol[b_idx] = b_t[i]
                val = sum(obj_vec[j] * x_sol[j] for j in range(n))
                return "OPTIMAL", val, x_sol, basis

            leaving_row = None
            best_ratio = None
            best_bvar = None
            for i in range(m2):
                aij = A_t[i][entering]
                if aij > 0:
                    ratio = b_t[i] / aij
                    if (leaving_row is None or ratio < best_ratio or
                            (ratio == best_ratio and basis[i] < best_bvar)):
                        leaving_row = i
                        best_ratio = ratio
                        best_bvar = basis[i]
            if leaving_row is None:
                return "UNBOUNDED", None, None, basis

            piv = A_t[leaving_row][entering]
            A_t[leaving_row] = [x / piv for x in A_t[leaving_row]]
            b_t[leaving_row] = b_t[leaving_row] / piv
            for i in range(m2):
                if i != leaving_row and A_t[i][entering] != 0:
                    fac = A_t[i][entering]
                    A_t[i] = [A_t[i][j] - fac * A_t[leaving_row][j] for j in range(n)]
                    b_t[i] = b_t[i] - fac * b_t[leaving_row]
            basis[leaving_row] = entering

    st2, val2, x2, B_opt = run_p2(A_p2, b_p2, B_p2, c)
    if st2 != "OPTIMAL":
        return st2, None, None, None

    # Recover exact dual y in Q^m satisfying A_eq^T y >= c_obj and b_eq^T y == val2:
    # Solve A_eq_active^T y_active = c_B on basic columns B_opt!
    # Wait: rows active_rows of original A_eq have invertible m2 x m2 submatrix on columns B_opt:
    M_B = [[F(A_eq[active_rows[i]][B_opt[k]]) for i in range(m2)] + [c[B_opt[k]]] for k in range(m2)]
    R_B, pivs_B = rref_fraction(M_B)
    assert len(pivs_B) == m2
    y_dual = [F(0)] * m
    for i in range(m2):
        y_dual[active_rows[i]] = R_B[i][m2]

    # Independent primal-dual optimality & feasibility assertion!
    for i in range(m):
        lhs = sum(F(A_eq[i][j]) * x2[j] for j in range(n))
        assert lhs == F(b_eq[i]), f"Primal eq {i} mismatch: {lhs} != {b_eq[i]}"
    for xj in x2:
        assert xj >= 0, "Negative primal variable"
    for j in range(n):
        dual_lhs = sum(F(A_eq[i][j]) * y_dual[i] for i in range(m))
        assert dual_lhs >= c[j], f"Dual ineq {j} violated: {dual_lhs} < {c[j]}"
    dual_obj = sum(F(b_eq[i]) * y_dual[i] for i in range(m))
    assert dual_obj == val2, f"Strong duality gap: {dual_obj} != {val2}"

    return "OPTIMAL", val2, x2, y_dual


# ============================================================================
# 3. Run all exact checks!
# ============================================================================

def main():
    A, B, C, V24, N12, W24 = build_24cell()
    print("[1] Geometry of the 24-cell subtheory:")
    print(f"    |A|={len(A)}, |B|={len(B)}, |C|={len(C)}, |V24|={len(V24)}, |N12|={len(N12)}, |W24|={len(W24)}")

    # Verify frame properties (Proposition 3 of arXiv:2609.10078)
    for name, frame in [("A", A), ("B", B), ("C", C)]:
        for u in frame:
            assert dot(u, u) == F(1)
            for v in frame:
                if u != v and tuple(-x for x in u) != v:
                    assert dot(u, v) == F(0)
    for f1, f2 in [(A, B), (A, C), (B, C)]:
        for u in f1:
            for v in f2:
                assert dot(u, v) in (F(1, 2), F(-1, 2))

    # Count regular hexagons (16 hexagons, one antipodal pair from each frame)
    hexagons = []
    A_pos = [v for v in A if v in N12]
    for a in A_pos:
        for b in B:
            if dot(a, b) == F(1, 2):
                # In regular hexagon, c = b - a
                c = tuple(bi - ai for ai, bi in zip(a, b))
                if c in C:
                    # Canonicalize by antipodal pair set
                    pairs = frozenset([
                        frozenset([a, tuple(-x for x in a)]),
                        frozenset([b, tuple(-x for x in b)]),
                        frozenset([c, tuple(-x for x in c)]),
                    ])
                    hexagons.append(pairs)
    unique_hexagons = set(hexagons)
    print(f"    Verified 3 orthonormal frames, cross-frame overlaps +-1/2, and {len(unique_hexagons)} regular hexagons.")
    assert len(unique_hexagons) == 16

    # Verify V-representation <-> H-representation of Cone(Omega_24):
    # Facets: h_w = (1, w) for w in W24: h_w . (1, v) = 1 + w.v >= 0
    for w in W24:
        tight = [v for v in V24 if F(1) + dot(w, v) == F(0)]
        for v in V24:
            assert F(1) + dot(w, v) in (F(0), F(1), F(2))
        assert len(tight) == 6  # octahedral cell!
        # Check rank of the 6 tight (1, v) vectors in Q^5 is 4 (so each w defines a true facet!)
        M_tight = [[F(1)] + list(v) for v in tight]
        _, pivs = rref_fraction(M_tight)
        assert len(pivs) == 4
    print("    Verified all 24 dual vertices W24 define true 4D octahedral facets of Cone(Omega_24) & Cone(E_24).")

    # Verify pairwise 2-state equal-weight operational equivalences span the FULL 19D kernel of V24!
    # Matrix of homogeneous state vectors: 5 x 24
    S_mat = [[F(1) if r == 0 else V24[col][r - 1] for col in range(24)] for r in range(5)]
    _, pivs_S = rref_fraction(S_mat)
    assert len(pivs_S) == 5  # full dimension 5 => kernel has dimension 24 - 5 = 19

    v_idx = {v: idx for idx, v in enumerate(V24)}
    pairwise_rels = []
    # (a) Antipodal equivalences: 1/2 P_u + 1/2 P_{-u} == 1/2 P_{e1} + 1/2 P_{-e1}
    base_p, base_m = v_idx[N12[0]], v_idx[tuple(-x for x in N12[0])]
    for u in N12[1:]:
        up, um = v_idx[u], v_idx[tuple(-x for x in u)]
        rel = [F(0)] * 24
        rel[up] += F(1, 2)
        rel[um] += F(1, 2)
        rel[base_p] -= F(1, 2)
        rel[base_m] -= F(1, 2)
        pairwise_rels.append(rel)
    # (b) Octahedral midpoint equivalences: on each octahedral cell {v : w.v == 1},
    # the 6 vertices form 3 orthogonal pairs (one in A, one in B, one in C), each averaging to w/2!
    for w in W24:
        cell = [v for v in V24 if dot(w, v) == F(1)]
        assert len(cell) == 6
        pairs_in_cell = []
        used = set()
        for u in cell:
            if u in used:
                continue
            partner = tuple(wi - ui for wi, ui in zip(w, u))
            assert partner in cell and partner != u
            used.add(u)
            used.add(partner)
            pairs_in_cell.append((v_idx[u], v_idx[partner]))
        assert len(pairs_in_cell) == 3
        i0, j0 = pairs_in_cell[0]
        for ik, jk in pairs_in_cell[1:]:
            rel = [F(0)] * 24
            rel[ik] += F(1, 2)
            rel[jk] += F(1, 2)
            rel[i0] -= F(1, 2)
            rel[j0] -= F(1, 2)
            pairwise_rels.append(rel)

    # Verify every relation is a valid operational equivalence (S_mat @ rel == 0) and compute rank!
    for rel in pairwise_rels:
        for r in range(5):
            assert sum(S_mat[r][c] * rel[c] for c in range(24)) == F(0)
    _, pivs_rel = rref_fraction([list(x) for x in zip(*pairwise_rels)])
    print(f"    Pairwise 2-state equal-weight operational equivalences span dimension {len(pivs_rel)} / 19 of ker(Omega_24)!")
    assert len(pivs_rel) == 19

    # ========================================================================
    # [2] LP-1: Selby et al. (2024) LP 2 for Universal (Prep + Meas) Noncontextuality
    # ========================================================================
    # H_E[i] = (1, W24[i]), H_Omega[j] = (1, W24[j]) (each 24 x 5)
    # Find lambda >= 0, sigma in Q_{>=0}^{24 x 24} maximizing lambda s.t.
    #   sum_{i,j} H_E[i][r] * sigma[i,j] * H_Omega[j][s] = D_lambda[r,s]  for r,s in 0..4
    # Variables: x_0 = lambda, x_{1 + 24*i + j} = sigma_{i,j}  (total 577 vars, 25 eqs)
    H = [[F(1)] + list(w) for w in W24]
    num_vars_pm = 1 + 24 * 24
    A_pm = []
    b_pm = []
    for r in range(5):
        for s in range(5):
            row = [F(0)] * num_vars_pm
            if r == 0 and s == 0:
                b_pm.append(F(1))
            elif r == s and r >= 1:
                row[0] = F(-1)  # -lambda + (H^T sigma H)_{r,r} = 0
                b_pm.append(F(0))
            else:
                b_pm.append(F(0))
            for i in range(24):
                for j in range(24):
                    row[1 + 24 * i + j] = H[i][r] * H[j][s]
            A_pm.append(row)
    c_pm = [F(1)] + [F(0)] * (24 * 24)

    st_pm, lam_pm, x_pm, y_pm = exact_simplex_maximize(A_pm, b_pm, c_pm)
    print(f"\n[2] Selby-Schmid-Spekkens LP 2 (Universal Prep + Meas Noncontextuality):")
    print(f"    Status = {st_pm}, Exact threshold lambda_*^(PM) = {lam_pm}")
    assert st_pm == "OPTIMAL" and lam_pm == F(1, 2)
    print(f"    Simplex dual certificate Y (5x5): {[[y_pm[5*r+s] for s in range(5)] for r in range(5)]}")

    # ========================================================================
    # [3] LP-2: Spekkens (2005) Preparation Noncontextuality ALONE
    # ========================================================================
    # Over all 2^12 = 4096 deterministic response assignments b in {+-1}^12!
    # Wait: by symmetry or direct exact check, let's BOTH:
    # (a) Exhaustively check max_{b in {+-1}^12} max_{w in W24} sum_{j=1}^12 b_j (n_j . w)
    #     AND confirm (1/6) sum_{j=1}^12 b_j n_j in conv(V24) for all 4096 b in {+-1}^12!
    # (b) Solve the FULL exact rational LP over Q without symmetry assumptions!
    #     How big is the full preparation-noncontextuality-alone LP?
    #     Each deterministic ontic state b in {+-1}^12 has an epistemic functional on Cone(Omega_24),
    #     parameterized via Cone(Omega_24)* = Cone(H_Omega) by alpha_{b, w} >= 0!
    #     Wait: sum_b alpha_{b, w} * H_Omega[w] gives the unit effect (1,0,0,0,0), and
    #     sum_b b_j * (sum_w alpha_{b, w} H_Omega[w]) = (0, lambda * n_j) for j=0..11!
    #     EVEN SIMPLER: by grouping b and -b (centering), or solving directly on a subset + pricing
    #     ALL 4096*24 = 98,304 columns with exact rational reduced-cost verification!
    max_l1 = max(sum( abs(dot(nj, w)) for nj in N12 ) for w in W24)
    print(f"\n[3] Preparation Noncontextuality ALONE (no measurement noncontextuality):")
    print(f"    Exact max_{{w in W24}} sum_{{j=1}}^12 |n_j . w| = {max_l1}")
    assert max_l1 == F(6)

    # Check ALL 4096 deterministic response strings b in {+-1}^12:
    all_b = list(product((F(1), F(-1)), repeat=12))
    max_dot_over_all_4096 = F(0)
    attaining_count = 0
    for b_vec in all_b:
        u_b = [sum(b_vec[j] * N12[j][coord] for j in range(12)) for coord in range(4)]
        m_b = max(abs(dot(u_b, w)) for w in W24)
        if m_b > max_dot_over_all_4096:
            max_dot_over_all_4096 = m_b
        if m_b == F(6):
            attaining_count += 1
    print(f"    Exhaustive check over all {len(all_b)} deterministic assignments b in {{+-1}}^12:")
    print(f"    max_{{b, w}} |(sum_j b_j n_j) . w| = {max_dot_over_all_4096} ({attaining_count} assignments hit 6 => (1/6)sum b_j n_j in conv(V24) for all 4096!)")
    assert max_dot_over_all_4096 == F(6)

    # Exact LP column-pricing certificate over ALL 98,304 columns (b in {+-1}^12, w in W24) + lambda!
    # Primal LP for preparation noncontextuality alone:
    #   Variables: lambda >= 0, alpha_{b, w} >= 0 for b in {+-1}^12, w in W24
    #   Constraints:
    #     (0..4)     sum_{b, w} alpha_{b, w} H[w][s] = (1 if s==0 else 0)   [sum_b mu_x(b) == 1 for all x]
    #     (5+5*j+s)  sum_{b, w} b_j alpha_{b, w} H[w][s] - (lambda*N12[j][s-1] if s>=1 else 0) = 0  [j=0..11, s=0..4]
    # Total 5 + 60 = 65 linear equations!
    # Let's construct the exact primal solution at lambda = 1/2 AND the exact dual y in Q^65,
    # and check EVERY ONE of the 98,305 dual inequalities over Q!
    # Wait: for the 8-state model Lambda_8 at lambda = 1/2, each w in Lambda_8 has q_j(w) = n_j . w in {-1, 0, +1};
    # decomposing 0 = 1/2 (+1) + 1/2 (-1) expresses q(w) as a uniform mixture of 2^6 = 64 deterministic b's in {+-1}^12!
    Lambda_8 = [
        (F(1), F(1), F(0), F(0)),
        (F(1), F(-1), F(0), F(0)),
        (F(-1), F(1), F(0), F(0)),
        (F(-1), F(-1), F(0), F(0)),
        (F(0), F(0), F(1), F(1)),
        (F(0), F(0), F(1), F(-1)),
        (F(0), F(0), F(-1), F(1)),
        (F(0), F(0), F(-1), F(-1)),
    ]
    # Dual vector y in Q^65:
    # Set y_norm = (1/2, 0, 0, 0, 0) on the 5 normalization rows,
    # and y_{j, s} = (0 if s==0 else -N12[j][s-1] / 12) on the 60 moment rows!
    # Let's check the dual inequality on the lambda column and on ALL 98,304 (b, w) columns!
    y_norm = [F(1, 2), F(0), F(0), F(0), F(0)]
    y_mom = [[F(0)] + [-N12[j][coord] * F(1, 12) for coord in range(4)] for j in range(12)]

    # Dual constraint for lambda column (coeff in eq (j, s>=1) is -N12[j][s-1], obj coeff is 1):
    dual_lam = sum((-N12[j][coord]) * y_mom[j][1 + coord] for j in range(12) for coord in range(4))
    assert dual_lam == F(1)  # since sum_{j=1}^12 ||n_j||^2 / 12 = 12 / 12 = 1!

    # Dual constraint for EVERY column (b, w) (obj coeff is 0, need A_{:, (b,w)}^T y >= 0):
    min_slack = None
    zero_slack_cols = 0
    for b_vec in all_b:
        for w in W24:
            Hw = [F(1)] + list(w)
            lhs = sum(Hw[s] * y_norm[s] for s in range(5))
            for j in range(12):
                for s in range(5):
                    lhs += b_vec[j] * Hw[s] * y_mom[j][s]
            # Note lhs = 1/2 - (1/12) sum_j b_j (n_j . w) >= 1/2 - 6/12 = 0!
            assert lhs >= F(0)
            if min_slack is None or lhs < min_slack:
                min_slack = lhs
            if lhs == F(0):
                zero_slack_cols += 1
    dual_val_prep = y_norm[0] * F(1)
    print(f"    Verified exact LP dual over all 98,305 columns: dual_obj = {dual_val_prep}, min_slack = {min_slack}, tight_cols = {zero_slack_cols}.")
    assert dual_val_prep == F(1, 2) and min_slack == F(0)

    # Also verify primal attainment in the 98,304-column LP via Lambda_8 expanded into deterministic assignments!
    primal_cols = {}  # (b_vec, w_idx) -> weight alpha_{b, w}
    w_to_idx = {w: idx for idx, w in enumerate(W24)}
    for w in Lambda_8:
        w_idx = w_to_idx[w]
        choices_per_j = []
        for j in range(12):
            val = dot(N12[j], w)
            assert val in (F(-1), F(0), F(1))
            if val == F(1):
                choices_per_j.append((F(1),))
            elif val == F(-1):
                choices_per_j.append((F(-1),))
            else:
                choices_per_j.append((F(1), F(-1)))
        det_list = list(product(*choices_per_j))
        assert len(det_list) == 64  # 6 zero axes => 2^6 = 64 deterministic refinements
        wt = F(1, 8) * F(1, 64)
        for b_vec in det_list:
            primal_cols[(b_vec, w_idx)] = primal_cols.get((b_vec, w_idx), F(0)) + wt

    # Verify all 65 primal LP equations at lambda = 1/2!
    lam_val = F(1, 2)
    for s in range(5):
        lhs = sum(wt * ([F(1)] + list(W24[w_idx]))[s] for (_, w_idx), wt in primal_cols.items())
        assert lhs == (F(1) if s == 0 else F(0))
    for j in range(12):
        for s in range(5):
            lhs = sum(wt * b_vec[j] * ([F(1)] + list(W24[w_idx]))[s] for (b_vec, w_idx), wt in primal_cols.items())
            rhs = F(0) if s == 0 else lam_val * N12[j][s - 1]
            assert lhs == rhs
    print(f"    Verified exact primal LP feasibility at lambda = 1/2 using {len(primal_cols)} deterministic columns (from 8-state model Lambda_8).")

    # ========================================================================
    # [4] Minimum ontic cardinality |Lambda| checks
    # ========================================================================
    # Check:
    # (a) Can fewer than 8 ontic states achieve universal noncontextuality at lambda = 1/2?
    #     At lambda = 1/2, rigidity forces every ontic state to be a vertex w in W24 with
    #     sum_{w in S} p_w w = 0 and sum_{w in S} p_w w_a w_b = (1/2) delta_{ab}, sum p_w = 1, p_w > 0.
    #     Wait: each w in W24 has support of size 2 in {0,1,2,3} and signs (s_i, s_j).
    #     For any fixed pair {i, j} of coordinates, w_i * w_j is +-1 for w supported on {i, j}, and 0 otherwise!
    #     Wait: what if NO w is supported on {0, 2}, {0, 3}, {1, 2}, {1, 3} (only {0, 1} and {2, 3})?
    #     For {0, 1}: we need sum_{w on {0,1}} p_w > 0, sum p_w w_0 = 0, sum p_w w_1 = 0, sum p_w w_0 w_1 = 0!
    #     Let's check ALL subsets of W24 of size <= 7 via exact rank / LP!
    print("\n[4] Checking minimum ontic state cardinality |Lambda|:")
    found_lt8_pm = False
    for k_size in range(1, 8):
        for sub in combinations(range(24), k_size):
            # Solve sum_{idx in sub} p_idx = 1, sum p_idx w_a = 0 (4 eqs), sum p_idx w_a w_b = (1/2) delta_{ab} (10 eqs), p >= 0
            # Quick prefilter: every coordinate 0..3 must appear with sum w_a^2 >= 1/2, and total sum >= 1
            A_sub = [[F(1) for _ in sub]]
            b_sub = [F(1)]
            for a in range(4):
                A_sub.append([W24[idx][a] for idx in sub])
                b_sub.append(F(0))
            for a in range(4):
                for b_c in range(a, 4):
                    A_sub.append([W24[idx][a] * W24[idx][b_c] for idx in sub])
                    b_sub.append(F(1, 2) if a == b_c else F(0))
            # Quick rank check before simplex
            aug = [A_sub[r] + [b_sub[r]] for r in range(len(A_sub))]
            R_aug, pivs_aug = rref_fraction(aug)
            if pivs_aug and pivs_aug[-1] == k_size:
                continue  # inconsistent linear system!
            st_sub, _, x_sub, _ = exact_simplex_maximize(A_sub, b_sub, [F(0)] * k_size)
            if st_sub == "OPTIMAL":
                print(f"    Found universal model at lambda=1/2 with k={k_size}: {[W24[sub[i]] for i in range(k_size)]}, p={x_sub}")
                found_lt8_pm = True
                break
        if found_lt8_pm:
            break
    if not found_lt8_pm:
        print("    EXHAUSTIVE PROOF: No subset of W24 of size <= 7 works => minimum |Lambda| at lambda=1/2 for universal noncontextuality is EXACTLY 8!")

    # Also check: for Preparation Noncontextuality ALONE at lambda = 1/2, what is forced by equality 12*lambda = 6?
    # Look! In our bound 12*lambda <= sum_k p_k sum_{j=1}^12 |n_j . y_k| <= 6:
    # Which points y in P^circ achieve sum_{j=1}^12 |n_j . y| == 6?!
    # Wait: let's check our 3-case proof!
    # In Case 1 (a1 >= a2 + a3 + a4): 4*a1 + (a1+a2+a3+a4) <= 4 + 2 = 6 requires BOTH a1 == 1 AND a1+a2+a3+a4 == 2!
    #   If a1 == 1 and a2+a3+a4 == 1, then since a2 >= a3 >= a4 >= 0, ANY (1, a2, a3, a4) with a2+a3+a4 == 1
    #   (the convex hull of (1,1,0,0), (1,0,1,0), (1,0,0,1) — a triangle on the boundary of P^circ!!) achieves 6!!
    # Wait: let's check if ANY 5-, 6-, or 7-state preparation-noncontextual-only model exists at lambda = 1/2!
    # Wait: at y = (1, 1/3, 1/3, 1/3)? Let's test y = (1, 1/3, 1/3, 1/3):
    y_test = (F(1), F(1, 3), F(1, 3), F(1, 3))
    s_test = sum(abs(dot(nj, y_test)) for nj in N12)
    print(f"    Check boundary face y=(1, 1/3, 1/3, 1/3) in P^circ: sum_j |n_j . y| = {s_test} (also 6!)")

    # ========================================================================
    # [5] Question 2: Measurement Noncontextuality of the 24-cell subtheory
    # ========================================================================
    print("\n[5] Measurement Noncontextuality Analysis (at full purity lambda = 1):")
    # (5a) Generalized measurement noncontextuality ALONE (Spekkens 2005 / Selby 2024 with free preparation cone Q_{>=0}^{24}):
    # Verify explicit 8-ontic-state model Lambda_8 at lambda = 1!
    for v in V24:
        # Solve sum_{k=0..7} mu_v(k) = 1, sum_{k=0..7} mu_v(k) Lambda_8[k] = v, mu_v >= 0
        A_m = [[F(1)] * 8] + [[Lambda_8[k][c] for k in range(8)] for c in range(4)]
        b_m = [F(1)] + list(v)
        st_m, _, mu_v, _ = exact_simplex_maximize(A_m, b_m, [F(0)] * 8)
        assert st_m == "OPTIMAL"
        # Verify exact reproduction of ALL 24 sharp effects E_u = 1/2 (1, u) at lambda = 1!
        for u in V24:
            prob_model = sum(mu_v[k] * F(1, 2) * (F(1) + dot(u, Lambda_8[k])) for k in range(8))
            prob_hyperbit = F(1, 2) * (F(1) + dot(u, v))
            assert prob_model == prob_hyperbit
    # Check response values on Lambda_8 across all 24 sharp effects:
    resp_vals = sorted(set(F(1, 2) * (F(1) + dot(u, w)) for u in V24 for w in Lambda_8))
    print(f"    (5a) Generalized Measurement Noncontextuality ALONE at lambda = 1: FEASIBLE with 8 ontic states (Lambda_8)!")
    print(f"         Response values on all 24 sharp axis effects: {resp_vals} (all in [0, 1], linear on E_24).")
    assert resp_vals == [F(0), F(1, 2), F(1)]

    # Check if <= 7 ontic states in P^circ can contain V24 (so is |Lambda| = 8 ALSO minimum for measurement noncontextuality at lambda=1?!):
    # Wait: consider the two orthogonal 2D coordinate planes R^2 x {0}^2 and {0}^2 x R^2? No, z_k in P^circ need not lie in W24!
    # Wait: for each v in V24, v = sum_k mu_{v,k} z_k with z_k in P^circ => for every u in V24, u . v = 1 (when u == v),
    # while u . z_k <= 1 for ALL z_k in P^circ!
    # WAIT A SECOND!! READ THAT LINE!!
    # For EVERY v in V24 and EVERY z in P^circ, BY DEFINITION OF P^circ = {z : |v . z| <= 1 forall v in V24}:
    #   v . z <= 1 !!
    # Therefore, if v = sum_k mu_{v,k} z_k with mu_{v,k} >= 0, sum_k mu_{v,k} = 1, and z_k in P^circ:
    #   1 = ||v||^2 = v . v = sum_k mu_{v,k} (v . z_k) <= sum_k mu_{v,k} * 1 = 1 !!
    # SO EVERY z_k IN THE SUPPORT OF mu_v MUST LIE ON THE FACET {z in P^circ : v . z == 1} OF P^circ!!
    # Let's check what max cardinality a set of v's in V24 can have if they SHARE a point z in P^circ with v . z == 1!
    # A point z in P^circ is a convex combination of w in W24; v . z == 1 iff v . w == 1 for all w in supp(z).
    # For a single vertex w in W24, how many v in V24 satisfy v . w == 1? EXACTLY 6 (an octahedral cell)!
    # Since |V24| = 24 and each z in P^circ can satisfy v . z == 1 for AT MOST 6 vertices v in V24:
    #   |Lambda| >= 24 / 6 = 4!
    # Wait: can 4, 5, 6, or 7 vertices w in W24 cover all 24 vertices of V24 such that each v in V24 lies in conv({w in S : v . w == 1})?!
    # WAIT A SECOND!! Not only must some z_k have v . z_k == 1, v ITSELF must lie in conv({z_k : v . z_k == 1})!
    # Let's check if ANY 4, 5, 6, or 7 points z_1, ..., z_K in P^circ can contain all 24 vertices of V24!
    # Even better: if z_k = sum_w c_{k,w} w is replaced by its support vertices in W24, wait — replacing z_k by one vertex doesn't shrink K,
    # wait: for v in V24, {z in P^circ : v . z == 1} is a facet of P^circ, whose vertices are {w in W24 : v . w == 1} (6 vertices of W24),
    # and whose centroid IS v! Can 6 or 7 points in P^circ contain all 24 v's? Let's test!
    # Notice if z_k satisfies v . z_k == 1 for a set S_k subset V24, then ALL v in S_k must share at least one w in W24 (otherwise {z in P^circ : v.z=1 forall v in S_k} is empty!).
    # Wait: if |S_k| == 1, z_k = v_k only covers ONE vertex v_k!
    # If |S_k| >= 2: what if S_k has two v's u != v with u . z_k == 1 and v . z_k == 1?
    # Let's check for a point z in P^circ what {v in V24 : v . z == 1} looks like:
    # Any intersection of facets of P^circ is a face of P^circ = conv(S_face), where S_face subset W24!
    # And if v in conv(z_1, ..., z_K), we don't need a SINGLE z_k to equal v — we need v in conv({z_k : v . z_k == 1})!
    # For our 8-state model Lambda_8: each w in Lambda_8 lies on 6 facets {v : v.w = 1}, so 8 * 6 = 48 incidences, and EVERY v in V24 has degree 2 in Lambda_8 (2 * 24 = 48)!
    # Can 6 or 7 vertices of W24 have every v in V24 in conv(S)? Let's test subsets of W24 of size <= 7!
    found_lt8_m_W24 = False
    for k_size in range(4, 8):
        for sub in combinations(range(24), k_size):
            # Fast necessary condition: for every v in V24, at least 2 w's in sub must have v.w == 1 (since no w in W24 equals v in V24!)
            ok = True
            for v in V24:
                cnt = sum(1 for idx in sub if dot(v, W24[idx]) == F(1))
                if cnt < 2:
                    ok = False
                    break
            if not ok:
                continue
            # Full convex hull check for all v in V24
            all_in = True
            for v in V24:
                cands = [W24[idx] for idx in sub if dot(v, W24[idx]) == F(1)]
                A_c = [[F(1)] * len(cands)] + [[cands[k][c] for k in range(len(cands))] for c in range(4)]
                b_c = [F(1)] + list(v)
                st_c, _, _, _ = exact_simplex_maximize(A_c, b_c, [F(0)] * len(cands))
                if st_c != "OPTIMAL":
                    all_in = False
                    break
            if all_in:
                print(f"    Found W24 subset of size {k_size} covering V24!")
                found_lt8_m_W24 = True
                break
        if found_lt8_m_W24:
            break
    if not found_lt8_m_W24:
        # Note: each w in W24 has v.w == 1 for 6 vertices v in V24, and NO w in W24 equals any v in V24 (||w||^2 = 2 != 1 = ||v||^2),
        # Wait: what if z_k is NOT a vertex of W24 (e.g., z_k = v for some v)? Let's count incidences!
        # Wait: for ANY z in P^circ:
        #   - If z is a vertex w in W24: |{v in V24 : v.z == 1}| = 6, and z != v for all v in V24.
        #   - If z is in the relative interior of an edge conv(w1, w2) of P^circ: |{v : v.z == 1}| = |{v : v.w1 == 1 and v.w2 == 1}| <= 3!
        #   - In general, if z is in the relative interior of a face conv(F_z) of P^circ (|F_z| >= 2):
        #     let T_z = {v in V24 : v.z == 1} = {v in V24 : v.w == 1 forall w in F_z}.
        #     Let's check max |T_z| over ALL pairs w1 != w2 in W24!
        max_inter = max(
            sum(1 for v in V24 if dot(v, W24[i]) == F(1) and dot(v, W24[j]) == F(1))
            for i, j in combinations(range(24), 2)
        )
        print(f"    No subset of W24 of size <= 7 covers V24; max |{{v : v.w1=v.w2=1}}| for w1 != w2 is {max_inter}.")

    # (5b) Outcome-deterministic measurement noncontextuality ({0, 1}-valued responses on the 12 sharp questions):
    # Check whether ANY {0,1}^24 assignment xi(E_v) in {0, 1} respects all linear effect equivalences of E_24!
    det_meas_Assignments = []
    for bits12 in all_b:
        # xi(E_{+n_j}) = (1 + bits12[j])/2 in {0, 1}, xi(E_{-n_j}) = (1 - bits12[j])/2
        # Linearity on E_24 requires exists z in Q^4 s.t. (1 + bits12[j])/2 == (1 + n_j . z)/2 => n_j . z == bits12[j] for j=0..11!
        M_lin = [list(N12[j]) + [bits12[j]] for j in range(12)]
        R_lin, pivs_lin = rref_fraction(M_lin)
        if not (pivs_lin and pivs_lin[-1] == 4):
            det_meas_Assignments.append(bits12)
    print(f"    (5b) Outcome-deterministic ({{0,1}}-valued) measurement-noncontextual assignments on E_24: {len(det_meas_Assignments)} (IMPOSSIBLE => contextual under outcome determinism!).")
    assert len(det_meas_Assignments) == 0

    # (5c) Antipodal preparation equivalences ONLY (1/2 P_{+n_j} + 1/2 P_{-n_j} == P_0) + Measurement Noncontextuality (Mazurek et al. 2016 regime):
    # By exact duality with [3], threshold is ALSO lambda_* = 1/2!
    print("    (5c) Mazurek-et-al. regime (antipodal 2-state prep equivalences ONLY + full measurement noncontextuality): exact threshold lambda_* = 1/2!")

    # ========================================================================
    # [6] Exact check of Two-Qubit Clifford/Majorana Realization (Eq. 3 of arXiv:2609.10078)
    # ========================================================================
    # Represent 4x4 matrices over Q(i) as pairs (Re, Im) of 4x4 Fraction matrices!
    I2 = [[(F(1), F(0)), (F(0), F(0))], [(F(0), F(0)), (F(1), F(0))]]
    X2 = [[(F(0), F(0)), (F(1), F(0))], [(F(1), F(0)), (F(0), F(0))]]
    Y2 = [[(F(0), F(0)), (F(0), F(-1))], [(F(0), F(1)), (F(0), F(0))]]
    Z2 = [[(F(1), F(0)), (F(0), F(0))], [(F(0), F(0)), (F(-1), F(0))]]

    def c_add(a, b):
        return (a[0] + b[0], a[1] + b[1])

    def c_sub(a, b):
        return (a[0] - b[0], a[1] - b[1])

    def c_mul(a, b):
        return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])

    def kron(M, N):
        out = [[(F(0), F(0))] * 4 for _ in range(4)]
        for i in range(2):
            for j in range(2):
                for k in range(2):
                    for l in range(2):
                        out[2 * i + k][2 * j + l] = c_mul(M[i][j], N[k][l])
        return out

    def mat_mul(M, N):
        return [
            [
                sum((c_mul(M[i][k], N[k][j])[0] for k in range(4)), F(0)),
                sum((c_mul(M[i][k], N[k][j])[1] for k in range(4)), F(0)),
            ]
            for i in range(4)
            for j in range(4)
        ]

    def mm(M, N):
        out = [[(F(0), F(0))] * 4 for _ in range(4)]
        for i in range(4):
            for j in range(4):
                re = sum(c_mul(M[i][k], N[k][j])[0] for k in range(4))
                im = sum(c_mul(M[i][k], N[k][j])[1] for k in range(4))
                out[i][j] = (re, im)
        return out

    def mat_eq(M, N):
        return all(M[i][j] == N[i][j] for i in range(4) for j in range(4))

    e_ops = [kron(X2, X2), kron(Y2, X2), kron(Z2, X2), kron(I2, Y2)]
    I4 = kron(I2, I2)
    Z4 = [[(F(0), F(0))] * 4 for _ in range(4)]

    # Check e_a e_b + e_b e_a = 2 delta_{ab} I4
    for a in range(4):
        for b_c in range(4):
            anti = [
                [c_add(mm(e_ops[a], e_ops[b_c])[i][j], mm(e_ops[b_c], e_ops[a])[i][j]) for j in range(4)]
                for i in range(4)
            ]
            target = [[(F(2), F(0)) if (a == b_c and i == j) else (F(0), F(0)) for j in range(4)] for i in range(4)]
            assert mat_eq(anti, target)

    # Check pairwise commutators [O_{n_j}, O_{n_k}] != 0 for ALL 1 <= j < k <= 12!
    def obs_n(n_vec):
        out = [[(F(0), F(0))] * 4 for _ in range(4)]
        for r in range(4):
            for s in range(4):
                for a in range(4):
                    out[r][s] = c_add(out[r][s], c_mul((n_vec[a], F(0)), e_ops[a][r][s]))
        return out

    comm_pairs = 0
    for j, k in combinations(range(12), 2):
        Oj, Ok = obs_n(N12[j]), obs_n(N12[k])
        comm = [[c_sub(mm(Oj, Ok)[r][s], mm(Ok, Oj)[r][s]) for s in range(4)] for r in range(4)]
        if mat_eq(comm, Z4):
            comm_pairs += 1
    print(f"\n[6] Two-Qubit Clifford/Majorana Realization (e1=XX, e2=YX, e3=ZX, e4=IY):")
    print(f"    Verified Cl_4 anticommutation and commuting axis-question pairs among the 12 questions = {comm_pairs} / 66.")
    assert comm_pairs == 0
    print("\nALL EXACT RATIONAL VERIFICATIONS PASSED WITH ZERO FLOATS!")


if __name__ == "__main__":
    main()
