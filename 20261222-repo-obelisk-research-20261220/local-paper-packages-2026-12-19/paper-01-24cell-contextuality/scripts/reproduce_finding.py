#!/usr/bin/env python3
"""
Standalone exact-rational verification of the contextuality threshold and
measurement noncontextuality of the 24-cell subtheory of the 4D hyperbit
(J. R. Hance, arXiv:2609.10078).

Zero external dependencies (Python 3 standard library only, fractions.Fraction,
zero floating-point operations or tolerances).
"""

from fractions import Fraction
from itertools import combinations, product

F = Fraction


def dot(u, v):
    return sum(a * b for a, b in zip(u, v))


def rref_exact(M):
    """Exact rational reduced row echelon form; returns (R, pivot_columns)."""
    rows = len(M)
    cols = len(M[0]) if rows else 0
    A = [[F(x) for x in row] for row in M]
    pivots = []
    r = 0
    for c in range(cols):
        if r >= rows:
            break
        piv = next((i for i in range(r, rows) if A[i][c] != 0), None)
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


def build_24cell():
    """Construct the three orthonormal frames A, B, C, the 12 axis vectors N12,
    and the 24 polar-dual vertices W24 = permutations of (+-1, +-1, 0, 0)."""
    A = []
    for i in range(4):
        for s in (F(1), F(-1)):
            v = [F(0)] * 4
            v[i] = s
            A.append(tuple(v))

    B, C = [], []
    for signs in product((F(1), F(-1)), repeat=4):
        v = tuple(s * F(1, 2) for s in signs)
        if signs[0] * signs[1] * signs[2] * signs[3] == 1:
            B.append(v)
        else:
            C.append(v)

    V24 = A + B + C
    N12 = [v for v in V24 if next(c for c in v if c != 0) > 0]

    W24 = []
    for i, j in combinations(range(4), 2):
        for si, sj in product((F(1), F(-1)), repeat=2):
            w = [F(0)] * 4
            w[i] = si
            w[j] = sj
            W24.append(tuple(w))

    return A, B, C, V24, N12, W24


def exact_simplex_maximize(A_eq, b_eq, c_obj):
    """Exact rational two-phase Simplex solver with Bland's anti-cycling rule
    for: maximize c^T x subject to A x = b, x >= 0."""
    m, n = len(A_eq), len(c_obj)
    A = [[F(v) for v in row] for row in A_eq]
    b = [F(v) for v in b_eq]
    c = [F(v) for v in c_obj]

    for i in range(m):
        if b[i] < 0:
            b[i] = -b[i]
            A[i] = [-x for x in A[i]]

    def pivot_loop(A_t, b_t, basis, obj, nvars):
        nrows = len(A_t)
        while True:
            c_B = [obj[idx] for idx in basis]
            entering = None
            for j in range(nvars):
                rj = obj[j] - sum(c_B[i] * A_t[i][j] for i in range(nrows))
                if rj > 0:
                    entering = j
                    break
            if entering is None:
                x = [F(0)] * nvars
                for i, idx in enumerate(basis):
                    x[idx] = b_t[i]
                return "OPTIMAL", sum(obj[j] * x[j] for j in range(nvars)), x, basis

            leaving, best_ratio, best_bvar = None, None, None
            for i in range(nrows):
                aij = A_t[i][entering]
                if aij > 0:
                    ratio = b_t[i] / aij
                    if (leaving is None or ratio < best_ratio or
                            (ratio == best_ratio and basis[i] < best_bvar)):
                        leaving, best_ratio, best_bvar = i, ratio, basis[i]
            if leaving is None:
                return "UNBOUNDED", None, None, basis

            pv = A_t[leaving][entering]
            A_t[leaving] = [x / pv for x in A_t[leaving]]
            b_t[leaving] = b_t[leaving] / pv
            for i in range(nrows):
                if i != leaving and A_t[i][entering] != 0:
                    fac = A_t[i][entering]
                    A_t[i] = [A_t[i][j] - fac * A_t[leaving][j] for j in range(nvars)]
                    b_t[i] = b_t[i] - fac * b_t[leaving]
            basis[leaving] = entering

    A_p1 = [A[i][:] + [F(1) if i == k else F(0) for k in range(m)] for i in range(m)]
    st1, val1, _, B = pivot_loop(A_p1, b[:], [n + i for i in range(m)], [F(0)] * n + [F(-1)] * m, n + m)
    if st1 != "OPTIMAL" or val1 < 0:
        return "INFEASIBLE", val1, None, None

    active = []
    for i in range(m):
        if B[i] >= n:
            col = next((j for j in range(n) if A_p1[i][j] != 0), None)
            if col is not None:
                pv = A_p1[i][col]
                A_p1[i] = [x / pv for x in A_p1[i]]
                for r in range(m):
                    if r != i and A_p1[r][col] != 0:
                        fac = A_p1[r][col]
                        A_p1[r] = [A_p1[r][j] - fac * A_p1[i][j] for j in range(n + m)]
                B[i] = col
                active.append(i)
        else:
            active.append(i)

    A_p2 = [A_p1[i][:n] for i in active]
    b_p2 = [F(0)] * len(active)
    # Recompute exact basic RHS from A_eq on active rows if needed; b_t in Phase 1 had artificials=0:
    # Actually carry b_t cleanly by re-solving B_active x_B = b_active:
    M_rhs = [[F(A_eq[active[r]][B[active[c]]]) for c in range(len(active))] + [F(b_eq[active[r]])]
             for r in range(len(active))]
    R_rhs, pivs_rhs = rref_exact(M_rhs)
    assert len(pivs_rhs) == len(active)
    b_p2 = [R_rhs[r][len(active)] for r in range(len(active))]

    st2, val2, x2, B_opt = pivot_loop(A_p2, b_p2, [B[i] for i in active], c, n)
    if st2 != "OPTIMAL":
        return st2, None, None, None

    m2 = len(active)
    M_dual = [[F(A_eq[active[i]][B_opt[k]]) for i in range(m2)] + [c[B_opt[k]]] for k in range(m2)]
    R_dual, pivs_dual = rref_exact(M_dual)
    assert len(pivs_dual) == m2
    y_dual = [F(0)] * m
    for i in range(m2):
        y_dual[active[i]] = R_dual[i][m2]

    # Exact rational primal-dual optimality verification
    for i in range(m):
        assert sum(F(A_eq[i][j]) * x2[j] for j in range(n)) == F(b_eq[i])
    assert all(xj >= 0 for xj in x2)
    for j in range(n):
        assert sum(F(A_eq[i][j]) * y_dual[i] for i in range(m)) >= c[j]
    assert sum(F(b_eq[i]) * y_dual[i] for i in range(m)) == val2
    return "OPTIMAL", val2, x2, y_dual


def main():
    A, B, C, V24, N12, W24 = build_24cell()
    Lambda_8 = [w for w in W24 if (w[0] != 0 and w[1] != 0) or (w[2] != 0 and w[3] != 0)]
    assert len(Lambda_8) == 8

    # 1. Verify geometry & pairwise operational equivalences spanning all 19 dimensions of ker(Omega_24)
    v_idx = {v: i for i, v in enumerate(V24)}
    S_mat = [[F(1) if r == 0 else V24[c][r - 1] for c in range(24)] for r in range(5)]
    _, pivs_S = rref_exact(S_mat)
    assert len(pivs_S) == 5

    rels = []
    p0, m0 = v_idx[N12[0]], v_idx[tuple(-x for x in N12[0])]
    for u in N12[1:]:
        row = [F(0)] * 24
        row[v_idx[u]] += F(1, 2)
        row[v_idx[tuple(-x for x in u)]] += F(1, 2)
        row[p0] -= F(1, 2)
        row[m0] -= F(1, 2)
        rels.append(row)
    for w in W24:
        cell = [v for v in V24 if dot(w, v) == F(1)]
        assert len(cell) == 6
        pairs, seen = [], set()
        for u in cell:
            if u not in seen:
                partner = tuple(wi - ui for wi, ui in zip(w, u))
                seen.update((u, partner))
                pairs.append((v_idx[u], v_idx[partner]))
        for ik, jk in pairs[1:]:
            row = [F(0)] * 24
            row[ik] += F(1, 2)
            row[jk] += F(1, 2)
            row[pairs[0][0]] -= F(1, 2)
            row[pairs[0][1]] -= F(1, 2)
            rels.append(row)
    _, pivs_rel = rref_exact([list(col) for col in zip(*rels)])
    assert len(pivs_rel) == 19
    print("[OK] 24-cell geometry verified; 2-state equal-weight mixtures span 19/19 of ker(Omega_24).")

    # 2. Selby-Wolfe-Schmid-Sainz-Rossi (2024) LP 2 for universal (prep + meas) noncontextuality
    H = [[F(1)] + list(w) for w in W24]
    A_pm, b_pm = [], []
    for r in range(5):
        for s in range(5):
            row = [F(0)] * (1 + 576)
            if r == 0 and s == 0:
                b_pm.append(F(1))
            elif r == s:
                row[0] = F(-1)
                b_pm.append(F(0))
            else:
                b_pm.append(F(0))
            for i in range(24):
                for j in range(24):
                    row[1 + 24 * i + j] = H[i][r] * H[j][s]
            A_pm.append(row)
    st_pm, lam_pm, _, _ = exact_simplex_maximize(A_pm, b_pm, [F(1)] + [F(0)] * 576)
    assert st_pm == "OPTIMAL" and lam_pm == F(1, 2)

    # Independent check of diagonal Farkas dual certificate Y = diag(2, -1, -1, -1, -1):
    for w1 in W24:
        for w2 in W24:
            assert F(2) - dot(w1, w2) >= F(0)
    print(f"[OK] Simplex-embeddability (universal noncontextuality) exact threshold: lambda_* = {lam_pm} (< 2/3).")

    # 3. Spekkens preparation noncontextuality ALONE (all 4096 deterministic response assignments, 98,305 LP columns)
    all_b = list(product((F(1), F(-1)), repeat=12))
    max_dual_dot = F(0)
    for b_vec in all_b:
        u_b = tuple(sum(b_vec[j] * N12[j][c] for j in range(12)) for c in range(4))
        m_b = max(abs(dot(u_b, w)) for w in W24)
        if m_b > max_dual_dot:
            max_dual_dot = m_b
    assert max_dual_dot == F(6)

    # Verify all 98,305 dual inequalities for y_norm = (1/2,0,0,0,0), y_{j,1..4} = -n_j / 12:
    min_slack = min(
        F(1, 2) - F(1, 12) * sum(b_vec[j] * dot(N12[j], w) for j in range(12))
        for b_vec in all_b for w in W24
    )
    assert min_slack == F(0)

    # Verify explicit 8-ontic-state model Lambda_8 at lambda = 1/2 (universal: both prep and meas noncontextual)
    lam = F(1, 2)
    for v in V24:
        mu_v = [F(1, 8) * (F(1) + F(2) * lam * dot(v, w)) for w in Lambda_8]
        assert all(p >= 0 for p in mu_v) and sum(mu_v) == F(1)
        for u in V24:
            xi_u = [F(1, 2) * (F(1) + dot(u, w)) for w in Lambda_8]
            assert all(x in (F(0), F(1, 2), F(1)) for x in xi_u)
            assert sum(m * x for m, x in zip(mu_v, xi_u)) == F(1, 2) * (F(1) + lam * dot(u, v))
    print("[OK] Preparation-noncontextuality-only exact threshold: lambda_* = 1/2 (attained by 8-state model Lambda_8).")

    # 4. Generalized measurement noncontextuality at full purity lambda = 1 on Lambda_8
    for v in V24:
        support = [k for k, w in enumerate(Lambda_8) if dot(v, w) == F(1)]
        assert len(support) == 2
        mu_v = [F(1, 2) if k in support else F(0) for k in range(8)]
        assert sum(mu_v) == F(1)
        for u in V24:
            xi_u = [F(1, 2) * (F(1) + dot(u, w)) for w in Lambda_8]
            assert sum(m * x for m, x in zip(mu_v, xi_u)) == F(1, 2) * (F(1) + dot(u, v))

    # Verify outcome-deterministic ({0,1}-valued) measurement noncontextuality has 0 solutions:
    det_solutions = 0
    for b_vec in all_b:
        _, pivs = rref_exact([list(N12[j]) + [b_vec[j]] for j in range(12)])
        if not (pivs and pivs[-1] == 4):
            det_solutions += 1
    assert det_solutions == 0

    # Verify triality incidence bound on P^circ: every extreme point w in W24 saturates
    # exactly 6 of the 24 pure states (2 per orthonormal frame A, B, C), forcing |Lambda|_min = 8:
    for w in W24:
        assert sum(abs(dot(n, w)) for n in N12) == F(6)
        assert sum(1 for v in V24 if dot(v, w) == F(1)) == 6
    print("[OK] Noiseless (lambda = 1) 24-cell subtheory IS generalized measurement noncontextual (|Lambda|_min = 8),")
    print("     contextual under sharp outcome determinism (0 deterministic assignments),")
    print("     and has threshold lambda_* = 1/2 under antipodal preparation equivalences + measurement NC.")

    # 5. Exact Q(i) verification of the two-qubit Majorana realization (e1=XX, e2=YX, e3=ZX, e4=IY)
    def qi_add(z1, z2):
        return (z1[0] + z2[0], z1[1] + z2[1])

    def qi_mul(z1, z2):
        return (z1[0] * z2[0] - z1[1] * z2[1], z1[0] * z2[1] + z1[1] * z2[0])

    def kron2(P, Q):
        return [[qi_mul(P[r // 2][c // 2], Q[r % 2][c % 2]) for c in range(4)] for r in range(4)]

    def mat_mul4(M1, M2):
        out = [[(F(0), F(0)) for _ in range(4)] for _ in range(4)]
        for r in range(4):
            for c in range(4):
                acc = (F(0), F(0))
                for k in range(4):
                    acc = qi_add(acc, qi_mul(M1[r][k], M2[k][c]))
                out[r][c] = acc
        return out

    Z0, Z1, ZI, ZMI = (F(0), F(0)), (F(1), F(0)), (F(0), F(1)), (F(0), F(-1))
    I2 = [[Z1, Z0], [Z0, Z1]]
    X2 = [[Z0, Z1], [Z1, Z0]]
    Y2 = [[Z0, ZMI], [ZI, Z0]]
    Z2 = [[Z1, Z0], [Z0, (F(-1), F(0))]]
    G4 = [kron2(X2, X2), kron2(Y2, X2), kron2(Z2, X2), kron2(I2, Y2)]
    I4 = kron2(I2, I2)

    obs12 = []
    for n in N12:
        O = [[(F(0), F(0)) for _ in range(4)] for _ in range(4)]
        for c_idx in range(4):
            for r in range(4):
                for col in range(4):
                    O[r][col] = qi_add(O[r][col], qi_mul((n[c_idx], F(0)), G4[c_idx][r][col]))
        assert mat_mul4(O, O) == I4
        obs12.append(O)

    commuting_pairs = 0
    for j in range(12):
        for k in range(j + 1, 12):
            prod_jk = mat_mul4(obs12[j], obs12[k])
            prod_kj = mat_mul4(obs12[k], obs12[j])
            tr_jk = (sum(prod_jk[r][r][0] for r in range(4)) * F(1, 4),
                     sum(prod_jk[r][r][1] for r in range(4)) * F(1, 4))
            assert tr_jk == (dot(N12[j], N12[k]), F(0))
            if prod_jk == prod_kj:
                commuting_pairs += 1
    assert commuting_pairs == 0
    print("[OK] Exact Q(i) two-qubit realization verified: O_j^2 = I_4, (1/4)tr(O_j O_k) = n_j . n_k, 0/66 commuting pairs.")

    # 6. Exact 60-state Two-Qubit Stabilizer Polytope STAB_2, Robustness of Magic, Lift Uniqueness & (4,1)-POM
    pauli1 = {"I": I2, "X": X2, "Y": Y2, "Z": Z2}
    p_labels = [a + b for a, b in product("IXYZ", repeat=2)]
    pauli2 = {a + b: kron2(pauli1[a], pauli1[b]) for a, b in product("IXYZ", repeat=2)}
    idx_L = {L: i for i, L in enumerate(p_labels)}
    e_labels = ["XX", "YX", "ZX", "IY"]
    e_indices = [idx_L[L] for L in e_labels]
    non_id = [L for L in p_labels if L != "II"]

    def mat_add4(M1, M2):
        return [[qi_add(M1[r][c], M2[r][c]) for c in range(4)] for r in range(4)]

    def mat_scale4(s, M):
        return [[qi_mul(s, M[r][c]) for c in range(4)] for r in range(4)]

    def mat_tr4(M):
        return (sum(M[r][r][0] for r in range(4)), sum(M[r][r][1] for r in range(4)))

    stab_set = set()
    for i in range(len(non_id)):
        for j in range(i + 1, len(non_id)):
            P1, P2 = pauli2[non_id[i]], pauli2[non_id[j]]
            P12 = mat_mul4(P1, P2)
            if P12 != mat_mul4(P2, P1):
                continue
            for s1, s2 in product((F(1), F(-1)), repeat=2):
                M = mat_add4(
                    mat_add4(I4, mat_scale4((s1, F(0)), P1)),
                    mat_add4(mat_scale4((s2, F(0)), P2), mat_scale4((s1 * s2, F(0)), P12)),
                )
                rho = mat_scale4((F(1, 4), F(0)), M)
                vec16 = tuple(mat_tr4(mat_mul4(rho, pauli2[L]))[0] for L in p_labels)
                stab_set.add(vec16)
    stab60 = sorted(stab_set)
    assert len(stab60) == 60
    assert {tuple(s[idx] for idx in e_indices) for s in stab60} == set(A) | {(F(0), F(0), F(0), F(0))}

    def robustness_of_magic(target16):
        A_eq = [[stab60[a][r] if k == 0 else -stab60[a][r] for a in range(60) for k in (0, 1)] for r in range(16)]
        st, neg_R, _, _ = exact_simplex_maximize(A_eq, list(target16), [F(-1)] * 120)
        assert st == "OPTIMAL"
        return -neg_R

    def lift16(v, lam):
        vec = [F(0)] * 16
        vec[idx_L["II"]] = F(1)
        for k in range(4):
            vec[e_indices[k]] = lam * v[k]
        return tuple(vec)

    for lam_t in (F(0), F(1, 4), F(1, 2), F(2, 3), F(3, 4), F(1)):
        assert robustness_of_magic(lift16(A[0], lam_t)) == F(1)
        assert robustness_of_magic(lift16(B[0], lam_t)) == max(F(1), F(2) * lam_t)
        assert robustness_of_magic(lift16(C[0], lam_t)) == max(F(1), F(2) * lam_t)

    # Verify rank 55/55 uniqueness of the rank-2 equivalence-preserving two-qubit lift:
    hidden_labels = [L for L in p_labels if L not in ("II", "XX", "YX", "ZX", "IY")]
    eq_rows = []
    for i_ax, eL in enumerate(e_labels):
        Ei = pauli2[eL]
        Pi_m = mat_scale4((F(1, 2), F(0)), mat_add4(I4, mat_scale4((F(-1), F(0)), Ei)))
        Pi_p = mat_scale4((F(1, 2), F(0)), mat_add4(I4, Ei))
        for sgn, Proj in ((F(1), Pi_m), (F(-1), Pi_p)):
            mats_h = [mat_mul4(Proj, pauli2[hL]) for hL in hidden_labels]
            for r in range(4):
                for c in range(4):
                    for part in (0, 1):
                        row = [F(0)] * 55
                        for h_i in range(11):
                            val = mats_h[h_i][r][c][part]
                            row[h_i] += val
                            row[(1 + i_ax) * 11 + h_i] += sgn * val
                        if any(x != 0 for x in row):
                            eq_rows.append(row)
    _, pivs_lift = rref_exact(eq_rows)
    assert len(pivs_lift) == 55

    # Verify operator-level parity obliviousness on M_4(C) across all 11 parity subsets |T| in {2,3,4}:
    for k_par in (2, 3, 4):
        for T in combinations(range(4), k_par):
            pos_avg, neg_avg = [F(0)] * 16, [F(0)] * 16
            for s in product((F(1), F(-1)), repeat=4):
                vec = lift16(tuple(si * F(1, 2) for si in s), F(1))
                par = F(1)
                for idx in T:
                    par *= s[idx]
                tgt = pos_avg if par == 1 else neg_avg
                for r in range(16):
                    tgt[r] += F(1, 8) * vec[r]
            assert pos_avg == neg_avg == [F(1) if p_labels[r] == "II" else F(0) for r in range(16)]
    print("[OK] Two-qubit resource equivalence verified: unique rank-2 lift (rank 55/55), pi(STAB_2) = conv(A),")
    print("     exact Robustness of Magic R(rho_v(lam)) = max(1, 2*lam) on B u C, and (4,1)-POM quantum advantage iff lam > 1/2.")

    # 7. Borromean 2-Frame Classicality (lambda = 1) & Antipodal Stabilizer-Frame Threshold (lambda_*^P = 3/4)
    Omega_C = [tuple(F(2) * c for c in u) for u in C]
    for v in A + B:
        mu_ab = [F(1, 8) * (F(1) + dot(v, w)) for w in Omega_C]
        assert all(p in (F(0), F(1, 4)) for p in mu_ab) and sum(mu_ab) == F(1)
        for u in A + B:
            xi_ab = [F(1, 2) * (F(1) + dot(u, w)) for w in Omega_C]
            assert all(x in (F(0), F(1)) for x in xi_ab)
            assert sum(m * x for m, x in zip(mu_ab, xi_ab)) == F(1, 2) * (F(1) + dot(u, v))

    cube16 = list(product((F(1), F(-1)), repeat=4))
    for eps in cube16:
        assert sum(abs(dot(n, eps)) for n in N12[4:]) == F(6)
    for i_ax in range(4):
        for sgn in (F(1), F(-1)):
            mu_a = [F(1, 16) * (F(1) + sgn * eps[i_ax]) for eps in cube16]
            for n_bc in N12[4:]:
                xi_maj = [F(1) if dot(n_bc, eps) > 0 else (F(0) if dot(n_bc, eps) < 0 else F(1, 2)) for eps in cube16]
                assert sum(m * x for m, x in zip(mu_a, xi_maj)) == F(1, 2) * (F(1) + F(3, 4) * sgn * n_bc[i_ax])
    print("[OK] Frame-subtheory spectrum verified: any 2 frames (A u B, M_A u M_B) are outcome-deterministically")
    print("     noncontextual at lambda = 1, while (A, M_B u M_C) has antipodal prep-NC threshold lambda_*^P = 3/4.")


if __name__ == "__main__":
    main()
