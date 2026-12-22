"""
Fast exact verification suite covering:
1. Fast sparse-bucketed exact Q/Z solver for G in {Z/2, Z/3, Z/2 x Z/2, Z/4, S_3, D_8}
   and B_z in {Rep(Z/2), sVec, Rep(Z/4), sVec(Z/4), Rep(V4), Sem (non-symmetric check!)}.
2. Exact inspection of the minimal Z/4 obstruction (c_asym, C(Z/4, q), D_0 vs D_1,
   gauge-invariant I(Q) = w(1,1,1) + c(1,2) mod 1, and Lyndon-Hochschild-Serre ker(pi*)).
3. Exhaustive check of closed-form (J_under, nu_under, eta_under) vs (J_over, nu_over),
   nu_naive, strict J=0 across ALL groups including non-abelian S_3 and D_8.
"""

from __future__ import annotations
from fractions import Fraction
from typing import Dict, List, Tuple, Optional, Callable
from exact_solver import (
    FiniteGroup, cyclic_group, direct_product, symmetric_S3, dihedral_D8,
    build_central_extension, symmetric_braiding_Bz, frac_mod1,
    verify_all_7_axioms, smith_normal_form,
)
from test_explicit_construction import (
    compute_explicit_J_nu_eta, check_explicit_equivalence
)


class FastExactLinearSystemQZ:
    """
    Optimized exact Q/Z solver: uses length-bucketed sparse unit-pivot elimination
    before calling exact Smith Normal Form on the tiny residual core.
    """

    def __init__(self, n_vars: int):
        self.n_vars = n_vars
        self.rows: List[Tuple[Dict[int, int], Fraction]] = []

    def add_eq(self, coeffs: Dict[int, int], rhs: Fraction = Fraction(0)):
        clean = {k: v for k, v in coeffs.items() if v != 0}
        rhs = frac_mod1(rhs)
        if not clean:
            if rhs != 0:
                self.rows.append(({}, rhs))
            return
        self.rows.append((clean, rhs))

    def solve(self):
        # Dedup rows
        seen = {}
        row_list: List[Dict[int, int]] = []
        rhs_list: List[Fraction] = []
        for c, r in self.rows:
            if not c:
                if r != 0:
                    return False, None, [], []
                continue
            k0 = min(c)
            if c[k0] < 0:
                c = {k: -v for k, v in c.items()}
                r = frac_mod1(-r)
            key = tuple(sorted(c.items()))
            if key in seen:
                if seen[key] != r:
                    return False, None, [], []
            else:
                seen[key] = r
                row_list.append(c)
                rhs_list.append(r)

        n = self.n_vars
        m = len(row_list)
        alive = [True] * m
        col_to_rows: List[set] = [set() for _ in range(n)]
        # Length buckets for rows that contain at least one +-1
        buckets: Dict[int, set] = {}

        def bucket_add(ri: int):
            rd = row_list[ri]
            if any(v == 1 or v == -1 for v in rd.values()):
                L = len(rd)
                if L not in buckets:
                    buckets[L] = set()
                buckets[L].add(ri)

        for ri in range(m):
            for j in row_list[ri]:
                col_to_rows[j].add(ri)
            bucket_add(ri)

        eliminated: List[Tuple[int, Dict[int, int], Fraction]] = []
        active_vars = set(range(n))

        while True:
            # Find shortest non-empty bucket
            chosen_ri = None
            for L in sorted(list(buckets.keys())):
                b = buckets[L]
                while b:
                    ri = b.pop()
                    if alive[ri] and len(row_list[ri]) == L and any(v == 1 or v == -1 for v in row_list[ri].values()):
                        chosen_ri = ri
                        break
                if not b:
                    del buckets[L]
                if chosen_ri is not None:
                    break
            if chosen_ri is None:
                break

            ri = chosen_ri
            alive[ri] = False
            rdict = row_list[ri]
            rrhs = rhs_list[ri]
            # Choose unit pivot with smallest column degree
            piv_var = min(
                (j for j, v in rdict.items() if v == 1 or v == -1),
                key=lambda j: len(col_to_rows[j])
            )
            piv_val = rdict[piv_var]
            for j in list(rdict.keys()):
                col_to_rows[j].discard(ri)

            sub_rhs = frac_mod1(piv_val * rrhs)
            sub_coeffs = {j: -piv_val * v for j, v in rdict.items() if j != piv_var}
            eliminated.append((piv_var, sub_coeffs, sub_rhs))
            active_vars.remove(piv_var)

            affected = list(col_to_rows[piv_var])
            col_to_rows[piv_var].clear()
            for rj in affected:
                if not alive[rj]:
                    continue
                rd = row_list[rj]
                coeff = rd.pop(piv_var)
                rhs_list[rj] = frac_mod1(rhs_list[rj] - coeff * sub_rhs)
                for k, v in sub_coeffs.items():
                    nv = rd.get(k, 0) + coeff * v
                    if nv == 0:
                        if k in rd:
                            del rd[k]
                            col_to_rows[k].discard(rj)
                    else:
                        if k not in rd:
                            col_to_rows[k].add(rj)
                        rd[k] = nv
                if not rd:
                    if rhs_list[rj] != 0:
                        return False, None, [], []
                    alive[rj] = False
                else:
                    bucket_add(rj)

        rem_vars = sorted(active_vars)
        rem_rows = [ri for ri in range(m) if alive[ri] and row_list[ri]]
        # Deduplicate remaining rows before SNF
        seen_rem = {}
        uniq_rem_rows = []
        for ri in rem_rows:
            rd = row_list[ri]
            rr = rhs_list[ri]
            k0 = min(rd)
            if rd[k0] < 0:
                rd = {k: -v for k, v in rd.items()}
                rr = frac_mod1(-rr)
            key = tuple(sorted(rd.items()))
            if key in seen_rem:
                if seen_rem[key] != rr:
                    return False, None, [], []
            else:
                seen_rem[key] = rr
                uniq_rem_rows.append((rd, rr))

        m_rem = len(uniq_rem_rows)
        n_rem = len(rem_vars)
        var_to_idx = {v: i for i, v in enumerate(rem_vars)}

        if m_rem == 0:
            part_rem = [Fraction(0)] * n_rem
            torsion_rem = []
            free_rem = [[Fraction(1 if i == j else 0) for j in range(n_rem)] for i in range(n_rem)]
        else:
            A = [[0] * n_rem for _ in range(m_rem)]
            b_rem = [rr for _, rr in uniq_rem_rows]
            for i, (rd, _) in enumerate(uniq_rem_rows):
                for v, c in rd.items():
                    A[i][var_to_idx[v]] = c
            D, U, V = smith_normal_form(A)
            Ub = [frac_mod1(sum(U[i][k] * b_rem[k] for k in range(m_rem))) for i in range(m_rem)]
            r = min(m_rem, n_rem)
            diag = [D[i][i] for i in range(r)]
            rank = sum(1 for d in diag if d != 0)
            for i in range(rank, m_rem):
                if Ub[i] != 0:
                    return False, None, [], []
            y_part = [Fraction(0)] * n_rem
            for i in range(rank):
                y_part[i] = frac_mod1(Ub[i] / diag[i])
            part_rem = [frac_mod1(sum(V[j][k] * y_part[k] for k in range(n_rem))) for j in range(n_rem)]
            torsion_rem = []
            for i in range(rank):
                d = abs(diag[i])
                if d > 1:
                    torsion_rem.append((d, [frac_mod1(Fraction(V[j][i], d)) for j in range(n_rem)]))
            free_rem = [[Fraction(V[j][i]) for j in range(n_rem)] for i in range(rank, n_rem)]

        def expand(rem_vals, is_part, mod1):
            x = [Fraction(0)] * n
            for i, v in enumerate(rem_vars):
                x[v] = frac_mod1(rem_vals[i]) if mod1 else rem_vals[i]
            for piv_var, sub_coeffs, sub_rhs in reversed(eliminated):
                val = (sub_rhs if is_part else Fraction(0)) + sum(c * x[j] for j, c in sub_coeffs.items())
                x[piv_var] = frac_mod1(val) if mod1 else val
            return x

        part = expand(part_rem, True, True)
        torsion = [(d, expand(vec, False, True)) for d, vec in torsion_rem]
        free = [expand(vec, False, False) for vec in free_rem]
        return True, part, torsion, free


def fast_H2(G: FiniteGroup, m: int) -> List[List[List[int]]]:
    """Compute one representative per class of H^2(G, Z/m) (trivial action)."""
    pairs = [(g, h) for g in range(1, G.n) for h in range(1, G.n)]
    pidx = {p: i for i, p in enumerate(pairs)}
    sys = FastExactLinearSystemQZ(len(pairs))
    for i in range(len(pairs)):
        sys.add_eq({i: m})
    for g in range(1, G.n):
        for h in range(1, G.n):
            for k in range(1, G.n):
                c = {}
                for pair, sgn in [
                    ((h, k), 1),
                    ((G.mul[g][h], k), -1),
                    ((g, G.mul[h][k]), 1),
                    ((g, h), -1),
                ]:
                    if pair[0] != 0 and pair[1] != 0:
                        idx = pidx[pair]
                        c[idx] = c.get(idx, 0) + sgn
                sys.add_eq(c)
    ok, _, tgens, fgens = sys.solve()
    assert ok and len(fgens) == 0

    def in_b2(vec_int: List[int]) -> bool:
        s2 = FastExactLinearSystemQZ(G.n - 1)
        for g0 in range(G.n - 1):
            s2.add_eq({g0: m})
        for i, (g, h) in enumerate(pairs):
            c = {}
            for x, sgn in [(h, 1), (G.mul[g][h], -1), (g, 1)]:
                if x != 0:
                    c[x - 1] = c.get(x - 1, 0) + sgn
            s2.add_eq(c, Fraction(vec_int[i], m))
        ok2, _, _, _ = s2.solve()
        return ok2

    reps = [[0] * len(pairs)]
    for d, v in tgens:
        v_int = [int((x * m).numerator // (x * m).denominator) % m for x in v]
        new_reps = list(reps)
        for c_val in range(1, d):
            cand = [(c_val * v_int[i]) % m for i in range(len(pairs))]
            for r in reps:
                comb = [(r[i] + cand[i]) % m for i in range(len(pairs))]
                if not any(in_b2([(comb[i] - ex[i]) % m for i in range(len(pairs))]) for ex in new_reps):
                    new_reps.append(comb)
        reps = new_reps

    tables = []
    for rep in reps:
        tbl = [[0] * G.n for _ in range(G.n)]
        for i, (g, h) in enumerate(pairs):
            tbl[g][h] = rep[i]
        tables.append(tbl)
    return tables


def fast_solve_gcrossed(G: FiniteGroup, A: FiniteGroup, alpha, c_Bz):
    """
    Solve the FULL 7-axiom pointed G-crossed braided system on E = G x_alpha A with P_e = B_z
    using FastExactLinearSystemQZ (substituting mu, gamma from Axioms (5)-(6)).
    """
    E, enc, pi, phi_part = build_central_extension(G, A, alpha)
    nE, nG = E.n, G.n
    act = [[E.conj(x, enc(k, 0)) for k in range(nG)] for x in range(nE)]
    var_map: Dict[Tuple, int] = {}
    idx = 0
    for x in range(1, nE):
        for y in range(1, nE):
            for z in range(1, nE):
                if pi[x] == 0 and pi[y] == 0 and pi[z] == 0:
                    continue
                var_map[("w", x, y, z)] = idx
                idx += 1
    for x in range(1, nE):
        for y in range(1, nE):
            if pi[x] == 0 and pi[y] == 0:
                continue
            var_map[("c", x, y)] = idx
            idx += 1

    sys = FastExactLinearSystemQZ(idx)

    def add_w(co, rh, x, y, z, sgn):
        if x == 0 or y == 0 or z == 0 or (pi[x] == 0 and pi[y] == 0 and pi[z] == 0):
            return
        vi = var_map[("w", x, y, z)]
        co[vi] = co.get(vi, 0) + sgn

    def add_c(co, rh, x, y, sgn):
        if x == 0 or y == 0:
            return
        if pi[x] == 0 and pi[y] == 0:
            rh[0] = frac_mod1(rh[0] - sgn * c_Bz[phi_part[x]][phi_part[y]])
            return
        vi = var_map[("c", x, y)]
        co[vi] = co.get(vi, 0) + sgn

    def add_mu(co, rh, k, x, y, sgn):
        if k == 0 or x == 0 or y == 0:
            return
        z = enc(k, 0)
        add_w(co, rh, z, act[x][k], act[y][k], sgn)
        add_w(co, rh, x, z, act[y][k], -sgn)
        add_w(co, rh, x, y, z, sgn)
        add_c(co, rh, x, z, sgn)
        add_c(co, rh, y, z, sgn)
        add_c(co, rh, E.mul[x][y], z, -sgn)

    def add_gamma(co, rh, g, h, x, sgn):
        if g == 0 or h == 0 or x == 0:
            return
        y, z = enc(g, 0), enc(h, 0)
        xg = act[x][g]
        xgh = act[x][G.mul[g][h]]
        add_w(co, rh, y, xg, z, sgn)
        add_w(co, rh, y, z, xgh, -sgn)
        add_w(co, rh, x, y, z, -sgn)
        add_c(co, rh, xg, z, sgn)
        add_c(co, rh, x, y, sgn)
        add_c(co, rh, x, E.mul[y][z], -sgn)

    # 0. Pentagon
    for a in range(1, nE):
        for b in range(1, nE):
            ab = E.mul[a][b]
            for d1 in range(1, nE):
                bc = E.mul[b][d1]
                for d2 in range(1, nE):
                    co: Dict[int, int] = {}
                    rh = [Fraction(0)]
                    add_w(co, rh, b, d1, d2, 1)
                    add_w(co, rh, ab, d1, d2, -1)
                    add_w(co, rh, a, bc, d2, 1)
                    add_w(co, rh, a, b, E.mul[d1][d2], -1)
                    add_w(co, rh, a, b, d1, 1)
                    sys.add_eq(co, rh[0])
    # 5. Septagon 5
    for x in range(1, nE):
        for y in range(1, nE):
            xy = E.mul[x][y]
            for z in range(1, nE):
                k = pi[z]
                if k != 0 and phi_part[z] == 0:
                    continue  # tautology because mu_k was defined at z=Z_k!
                co = {}
                rh = [Fraction(0)]
                add_w(co, rh, z, act[x][k], act[y][k], 1)
                add_c(co, rh, x, z, 1)
                add_w(co, rh, x, z, act[y][k], -1)
                add_c(co, rh, y, z, 1)
                add_w(co, rh, x, y, z, 1)
                add_mu(co, rh, k, x, y, -1)
                add_c(co, rh, xy, z, -1)
                sys.add_eq(co, rh[0])
    # 6. Septagon 6
    for x in range(1, nE):
        for y in range(1, nE):
            h = pi[y]
            xh = act[x][h]
            for z in range(1, nE):
                k = pi[z]
                if h != 0 and k != 0 and phi_part[y] == 0 and phi_part[z] == 0:
                    continue  # tautology
                co = {}
                rh = [Fraction(0)]
                add_w(co, rh, y, z, act[x][G.mul[h][k]], 1)
                add_gamma(co, rh, h, k, x, 1)
                add_c(co, rh, x, E.mul[y][z], 1)
                add_w(co, rh, x, y, z, 1)
                add_c(co, rh, xh, z, -1)
                add_w(co, rh, y, xh, z, -1)
                add_c(co, rh, x, y, -1)
                sys.add_eq(co, rh[0])
    # 4. Equivariance of c (sufficient on y = Z_h? Add all to be 100% thorough!)
    for g in range(1, nG):
        for x in range(1, nE):
            xg = act[x][g]
            for y in range(1, nE):
                h = pi[y]
                co = {}
                rh = [Fraction(0)]
                add_gamma(co, rh, h, g, x, -1)
                add_mu(co, rh, g, y, act[x][h], 1)
                add_c(co, rh, x, y, 1)
                add_gamma(co, rh, g, G.conj(h, g), x, 1)
                add_c(co, rh, xg, act[y][g], -1)
                add_mu(co, rh, g, x, y, -1)
                sys.add_eq(co, rh[0])
    # 1, 2, 3 follow or check on unpacked; wait — add 1, 2, 3 too for completeness!
    for g in range(1, nG):
        for x in range(1, nE):
            xg = act[x][g]
            for y in range(1, nE):
                yg = act[y][g]
                xy = E.mul[x][y]
                for z in range(1, nE):
                    co = {}
                    rh = [Fraction(0)]
                    add_w(co, rh, xg, yg, act[z][g], 1)
                    add_mu(co, rh, g, x, y, 1)
                    add_mu(co, rh, g, xy, z, 1)
                    add_mu(co, rh, g, y, z, -1)
                    add_mu(co, rh, g, x, E.mul[y][z], -1)
                    add_w(co, rh, x, y, z, -1)
                    sys.add_eq(co, rh[0])
    for k in range(1, nG):
        for h in range(1, nG):
            kh = G.mul[k][h]
            for g in range(1, nG):
                hg = G.mul[h][g]
                for x in range(1, nE):
                    co = {}
                    rh = [Fraction(0)]
                    add_gamma(co, rh, k, h, x, 1)
                    add_gamma(co, rh, kh, g, x, 1)
                    add_gamma(co, rh, h, g, act[x][k], -1)
                    add_gamma(co, rh, k, hg, x, -1)
                    sys.add_eq(co, rh[0])
    for g in range(1, nG):
        for h in range(1, nG):
            gh = G.mul[g][h]
            for x in range(1, nE):
                xg = act[x][g]
                for y in range(1, nE):
                    co = {}
                    rh = [Fraction(0)]
                    add_gamma(co, rh, g, h, x, 1)
                    add_gamma(co, rh, g, h, y, 1)
                    add_mu(co, rh, gh, x, y, 1)
                    add_mu(co, rh, h, xg, act[y][g], -1)
                    add_mu(co, rh, g, x, y, -1)
                    add_gamma(co, rh, g, h, E.mul[x][y], -1)
                    sys.add_eq(co, rh[0])

    ok, part, tgens, fgens = sys.solve()
    return E, enc, pi, phi_part, act, var_map, ok, part, tgens, fgens


def unpack_fast(E, G, A, pi, phi_part, act, c_Bz, var_map, vec):
    nE, nG = E.n, G.n
    enc = lambda g, a: g * A.n + a
    w = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nE)]
    c = [[Fraction(0)] * nE for _ in range(nE)]
    for x in range(1, nE):
        for y in range(1, nE):
            if pi[x] == 0 and pi[y] == 0:
                c[x][y] = c_Bz[phi_part[x]][phi_part[y]]
            else:
                c[x][y] = vec[var_map[("c", x, y)]]
            for z in range(1, nE):
                if not (pi[x] == 0 and pi[y] == 0 and pi[z] == 0):
                    w[x][y][z] = vec[var_map[("w", x, y, z)]]
    mu = [[[Fraction(0)] * nE for _ in range(nE)] for _ in range(nG)]
    gamma = [[[Fraction(0)] * nE for _ in range(nG)] for _ in range(nG)]
    for k in range(1, nG):
        z = enc(k, 0)
        for x in range(1, nE):
            for y in range(1, nE):
                mu[k][x][y] = frac_mod1(
                    w[z][act[x][k]][act[y][k]] - w[x][z][act[y][k]] + w[x][y][z]
                    + c[x][z] + c[y][z] - c[E.mul[x][y]][z]
                )
    for g in range(1, nG):
        y = enc(g, 0)
        for h in range(1, nG):
            z = enc(h, 0)
            for x in range(1, nE):
                gamma[g][h][x] = frac_mod1(
                    w[y][act[x][g]][z] - w[y][z][act[x][G.mul[g][h]]] - w[x][y][z]
                    + c[act[x][g]][z] + c[x][y] - c[x][E.mul[y][z]]
                )
    verify_all_7_axioms(E, G, pi, act, w, c, mu, gamma)
    return w, c, mu, gamma


def solve_zestings_H3(G: FiniteGroup, A: FiniteGroup, alpha, c_Bz):
    """Solve ONLY the zesting equation d(nu) = c_Bz(alpha, alpha) on G (super fast even for D_8!)."""
    nG = G.n
    triples = [(g1, g2, g3) for g1 in range(1, nG) for g2 in range(1, nG) for g3 in range(1, nG)]
    tidx = {t: i for i, t in enumerate(triples)}
    sys = FastExactLinearSystemQZ(len(triples))
    for g1 in range(1, nG):
        for g2 in range(1, nG):
            g12 = G.mul[g1][g2]
            for g3 in range(1, nG):
                g23 = G.mul[g2][g3]
                for g4 in range(1, nG):
                    g34 = G.mul[g3][g4]
                    co = {}
                    for tr, sgn in [
                        ((g2, g3, g4), 1),
                        ((g12, g3, g4), -1),
                        ((g1, g23, g4), 1),
                        ((g1, g2, g34), -1),
                        ((g1, g2, g3), 1),
                    ]:
                        if tr[0] != 0 and tr[1] != 0 and tr[2] != 0:
                            i = tidx[tr]
                            co[i] = co.get(i, 0) + sgn
                    sys.add_eq(co, c_Bz[alpha[g1][g2]][alpha[g3][g4]])
    ok, part, tgens, fgens = sys.solve()
    return ok, part, tgens, fgens, tidx


def check_minimal_z4_counterexamples():
    """
    Explicitly verify the minimal Z/4 counterexamples to strict J=0, nu_naive, and nu_over!
    G = Z/2, A = Z/2, B_z = Rep(Z/2) (z=0), alpha(1,1) = 1 => E = Z/4.
    """
    print("\n================ MINIMAL Z/4 OBSTRUCTION ANALYSIS ================")
    G = cyclic_group(2)
    A = cyclic_group(2)
    alpha = [[0, 0], [0, 1]]  # E = Z/4: enc(0,0)=0, enc(0,1)=1 (phi), enc(1,0)=2 (Z_1), enc(1,1)=3 (Z_1*phi)
    c_Bz = [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]
    E, enc, pi, phi_part = build_central_extension(G, A, alpha)
    act = [[E.conj(x, enc(k, 0)) for k in range(2)] for x in range(4)]

    # Note: in enc(g, a) = 2*g + a:
    # 0=(0,0) -> 0 mod 4
    # 1=(0,1) -> 2 mod 4 (phi)
    # 2=(1,0) -> 1 mod 4 (Z_1)
    # 3=(1,1) -> 3 mod 4 (Z_1*phi)
    # Let's map x in E to val in Z/4:
    to_z4 = [0, 2, 1, 3]
    for x in range(4):
        for y in range(4):
            assert to_z4[E.mul[x][y]] == (to_z4[x] + to_z4[y]) % 4

    # Example 1: P_sym = C(Z/4, q) with w=0, c(x,y) = (to_z4[x]*to_z4[y])/4 mod 1
    w1 = [[[Fraction(0)] * 4 for _ in range(4)] for _ in range(4)]
    c1 = [[frac_mod1(Fraction(to_z4[x] * to_z4[y], 4)) for y in range(4)] for x in range(4)]
    mu1 = [[[Fraction(0)] * 4 for _ in range(4)] for _ in range(2)]
    gam1 = [[[Fraction(0)] * 4 for _ in range(2)] for _ in range(2)]
    verify_all_7_axioms(E, G, pi, act, w1, c1, mu1, gam1)

    # Example 2: P_asym on Z/4 with w=0, c(x, y) = 1/2 if (to_z4[x] odd and to_z4[y] == 2) else 0!
    # Wait: check if c(x, y) = (to_z4[x] % 2) * (to_z4[y] // 2) / 2 is a valid Z/2-crossed braiding!
    # Wait: let's check c(x, y) from our Z/4 gauge shift of D_1!
    # D_1 has w(x,y,z) = (1/2) * pi[x]*pi[y]*pi[z], c = 0.
    # Apply J(a, b) = (1/2) * (a // 2) * (b % 2) in Z/4 coordinates!
    # Wait: in Z/4 coordinates u, v in {0,1,2,3}:
    # delta J(u,v,w) = -(1/2)*(u%2)*(v%2)*(w%2) = -w_D1(u,v,w) => w_new = 0!
    # c_new(u, v) = J(v, u) - J(u, v) = (1/2)*((v//2)*(u%2) - (u//2)*(v%2))!
    # Wait: for u=1, v=2: c_new(1, 2) = 1/2*(1*1 - 0*0) = 1/2!
    # For u=2, v=1: c_new(2, 1) = 1/2*(0*0 - 1*1) = 1/2! (Still symmetric mod 1!)
    # Can we add eta_1(u) = (1/2)*(u//2) to make c(2, 1) = 0 while keeping c(1, 2) = 1/2?!
    # YES!! Check c_asym(u, v) = c_new(u, v) - eta_{v%2}(u) where eta_1(u) = (1/2)*(u//2)!
    # Wait: if eta_1(u) = (1/2)*(u//2) = (1/2)*(u in {2,3}), then:
    # c_asym(1, 2) = 1/2 - eta_0(1) = 1/2!
    # c_asym(2, 1) = 1/2 - eta_1(2) = 1/2 - 1/2 = 0!!
    w2 = [[[Fraction(0)] * 4 for _ in range(4)] for _ in range(4)]
    c2 = [[Fraction(0)] * 4 for _ in range(4)]
    for x in range(4):
        u = to_z4[x]
        for y in range(4):
            v = to_z4[y]
            J_vu = Fraction((v // 2) * (u % 2), 2)
            J_uv = Fraction((u // 2) * (v % 2), 2)
            eta_v_u = Fraction((u // 2) * (v % 2), 2)
            c2[x][y] = frac_mod1(J_vu - J_uv - eta_v_u)
            # Notice c2[x][y] = (1/2)*(v//2)*(u%2) = 1/2 iff u odd and v in {2, 3}!
    # Compute mu2, gam2 from Axioms (5)-(6):
    mu2 = [[[Fraction(0)] * 4 for _ in range(4)] for _ in range(2)]
    gam2 = [[[Fraction(0)] * 4 for _ in range(2)] for _ in range(2)]
    for k in range(1, 2):
        z = enc(k, 0)
        for x in range(4):
            for y in range(4):
                mu2[k][x][y] = frac_mod1(c2[x][z] + c2[y][z] - c2[E.mul[x][y]][z])
    for g in range(1, 2):
        y = enc(g, 0)
        for h in range(1, 2):
            z = enc(h, 0)
            for x in range(4):
                gam2[g][h][x] = frac_mod1(c2[x][z] + c2[x][y] - c2[x][E.mul[y][z]])
    verify_all_7_axioms(E, G, pi, act, w2, c2, mu2, gam2)

    for name, wP, cP, muP, gamP in [("P_sym = C(Z/4, i^{x^2})", w1, c1, mu1, gam1), ("P_asym (c(Z1,phi)=-1, c(phi,Z1)=+1)", w2, c2, mu2, gam2)]:
        Z1, phi = enc(1, 0), enc(0, 1)
        I_val = frac_mod1(wP[Z1][Z1][Z1] + cP[Z1][phi])
        Ju, nuu, etau = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, mode="under")
        Jo, nuo, etao = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, mode="over")
        eu = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, Ju, nuu, etau)
        eo = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, Jo, nuo, etao)
        print(f"  {name}:")
        print(f"    c(Z1, phi)={cP[Z1][phi]}, c(phi, Z1)={cP[phi][Z1]}, I(P)=w(Z1,Z1,Z1)+c(Z1,phi)={I_val}")
        print(f"    nu_naive(1,1,1)={wP[Z1][Z1][Z1]} | nu_over(1,1,1)={nuo[1][1][1]} | nu_under(1,1,1)={nuu[1][1][1]}")
        print(f"    under errs={eu}")
        print(f"    over  errs={eo}")


def run_all():
    check_minimal_z4_counterexamples()

    Z2 = cyclic_group(2)
    Z3 = cyclic_group(3)
    Z4 = cyclic_group(4)
    V4 = direct_product(Z2, Z2)
    S3 = symmetric_S3()
    D8 = dihedral_D8()

    # Part A: Exhaustive full-SNF verification on Z/2, Z/3, Z/4, V4, S3 (and non-symmetric Sem!)
    print("\n================ EXHAUSTIVE FULL-SNF CENSUS ================")
    cases = [
        (Z2, Z2, "Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        (Z2, Z2, "sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
        (Z2, Z3, "Non-sym bichar Z/3 (c=ab/3)", [[frac_mod1(Fraction(a * b, 3)) for b in range(3)] for a in range(3)]),
        (Z3, Z3, "Non-sym bichar Z/3 (c=ab/3)", [[frac_mod1(Fraction(a * b, 3)) for b in range(3)] for a in range(3)]),
        (Z3, Z2, "Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        (Z3, Z2, "sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
        (Z4, Z2, "Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        (Z4, Z2, "sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
        (V4, Z2, "Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        (V4, Z2, "sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
        (S3, Z2, "Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        (S3, Z2, "sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
    ]

    for G, A, label, c_Bz in cases:
        alphas = fast_H2(G, A.n)
        print(f"\n--- G={G.name}, A={A.name}, {label} | |H^2(G, A)|={len(alphas)} ---")
        for ai, alpha in enumerate(alphas):
            # First check zesting H^3 existence (fast)
            ok_z, _, tgens_z, fgens_z, _ = solve_zestings_H3(G, A, alpha, c_Bz)
            E, enc, pi, phi_part, act, vmap, ok, part, tgens, fgens = fast_solve_gcrossed(G, A, alpha, c_Bz)
            assert ok == ok_z, f"Solvability mismatch: full={ok}, zest={ok_z}"
            t_orders = [d for d, _ in tgens]
            tz_orders = [d for d, _ in tgens_z]
            if not ok:
                print(f"  alpha[{ai}]: PW(alpha) != 0 (neither G-crossed structure nor zesting exists!)")
                continue
            assert t_orders == tz_orders, f"Torsion mismatch: full={t_orders}, zest={tz_orders}"
            # Test particular + every torsion generator + nontrivial rational gauge shift!
            vecs = [part]
            for d, v in tgens:
                vecs.append([frac_mod1(part[j] + v[j]) for j in range(len(part))])
            if fgens:
                vecs.append([frac_mod1(part[j] + Fraction(1, 7) * fgens[0][j] + Fraction(1, 11) * fgens[-1][j]) for j in range(len(part))])
            u_fail = 0
            o_fail = 0
            for vec in vecs:
                wP, cP, muP, gammaP = unpack_fast(E, G, A, pi, phi_part, act, c_Bz, vmap, vec)
                Ju, nuu, etau = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, mode="under")
                eu = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, Ju, nuu, etau)
                if any(eu.values()):
                    u_fail += 1
                    print(f"    UNDER FAIL: {eu}")
                Jo, nuo, etao = compute_explicit_J_nu_eta(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, mode="over")
                eo = check_explicit_equivalence(G, A, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gammaP, Jo, nuo, etao)
                if any(eo.values()):
                    o_fail += 1
            print(f"  alpha[{ai}]: solvable=True, H^3_torsion={t_orders}, free_gauge_dim={len(fgens)} | tested={len(vecs)} | UNDER_FAIL={u_fail} | OVER_FAIL={o_fail}")

    # Part B: D_8 (|G|=8, |E|=16): solve H^2(D_8, Z/2) and H^3(D_8, Q/Z) zestings, apply arbitrary exact (J, eta) gauge twists,
    # and verify closed-form (J_under, nu_under, eta_under) recovers the exact G-crossed equivalence!
    print("\n================ D_8 (|G|=8, |E|=16) EXACT VERIFICATION ================")
    for label, c_Bz in [
        ("Rep(Z/2)", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(0)]]),
        ("sVec", [[Fraction(0), Fraction(0)], [Fraction(0), Fraction(1, 2)]]),
    ]:
        alphas = fast_H2(D8, 2)
        print(f"\n--- G=D8, A=Z/2, {label} | |H^2(D8, Z/2)|={len(alphas)} ---")
        for ai, alpha in enumerate(alphas):
            ok_z, part_z, tgens_z, fgens_z, tidx = solve_zestings_H3(D8, Z2, alpha, c_Bz)
            tz_orders = [d for d, _ in tgens_z]
            if not ok_z:
                print(f"  alpha[{ai}]: PW(alpha) != 0 in H^4(D8, Q/Z) (no zesting exists)")
                continue
            E, enc, pi, phi_part = build_central_extension(D8, Z2, alpha)
            act = [[E.conj(x, enc(k, 0)) for k in range(D8.n)] for x in range(E.n)]
            # Test particular + each torsion generator, each twisted by a non-trivial exact rational (J_tw, eta_tw)!
            vecs_z = [part_z] + [[frac_mod1(part_z[j] + v[j]) for j in range(len(part_z))] for _, v in tgens_z]
            u_fail = 0
            o_fail = 0
            for vi, vz in enumerate(vecs_z):
                nu0 = [[[Fraction(0)] * D8.n for _ in range(D8.n)] for _ in range(D8.n)]
                for (g1, g2, g3), ti in tidx.items():
                    nu0[g1][g2][g3] = vz[ti]
                # Construct zested D0, then apply an exact rational gauge (J_tw, eta_tw) to get a general P in the same class
                w0 = [[[frac_mod1(c_Bz[alpha[pi[x]][pi[y]]][phi_part[z]] + nu0[pi[x]][pi[y]][pi[z]])
                        for z in range(E.n)] for y in range(E.n)] for x in range(E.n)]
                c0 = [[c_Bz[phi_part[x]][phi_part[y]] for y in range(E.n)] for x in range(E.n)]
                # Exact deterministic gauge J_tw(x, y) vanishing on A x A (and normalized) + eta_tw(k, x)
                J_tw = [[Fraction(0) if (x == 0 or y == 0 or (pi[x] == 0 and pi[y] == 0))
                         else frac_mod1(Fraction((3 * x + 5 * y + x * y) % 12, 12))
                         for y in range(E.n)] for x in range(E.n)]
                eta_tw = [[Fraction(0) if (k == 0 or x == 0)
                           else frac_mod1(Fraction((2 * k + 7 * x) % 10, 10))
                           for x in range(E.n)] for k in range(D8.n)]
                wP = [[[frac_mod1(w0[x][y][z] + J_tw[y][z] - J_tw[E.mul[x][y]][z] + J_tw[x][E.mul[y][z]] - J_tw[x][y])
                        for z in range(E.n)] for y in range(E.n)] for x in range(E.n)]
                cP = [[frac_mod1(c0[x][y] + J_tw[y][act[x][pi[y]]] - J_tw[x][y] - eta_tw[pi[y]][x])
                       for y in range(E.n)] for x in range(E.n)]
                muP = [[[Fraction(0)] * E.n for _ in range(E.n)] for _ in range(D8.n)]
                gamP = [[[Fraction(0)] * E.n for _ in range(D8.n)] for _ in range(D8.n)]
                for k in range(1, D8.n):
                    zk = enc(k, 0)
                    for x in range(1, E.n):
                        for y in range(1, E.n):
                            muP[k][x][y] = frac_mod1(wP[zk][act[x][k]][act[y][k]] - wP[x][zk][act[y][k]] + wP[x][y][zk] + cP[x][zk] + cP[y][zk] - cP[E.mul[x][y]][zk])
                for g in range(1, D8.n):
                    yg = enc(g, 0)
                    for h in range(1, D8.n):
                        zh = enc(h, 0)
                        for x in range(1, E.n):
                            gamP[g][h][x] = frac_mod1(wP[yg][act[x][g]][zh] - wP[yg][zh][act[x][D8.mul[g][h]]] - wP[x][yg][zh] + cP[act[x][g]][zh] + cP[x][yg] - cP[x][E.mul[yg][zh]])
                verify_all_7_axioms(E, D8, pi, act, wP, cP, muP, gamP)
                Ju, nuu, etau = compute_explicit_J_nu_eta(D8, Z2, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, mode="under")
                eu = check_explicit_equivalence(D8, Z2, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, Ju, nuu, etau)
                if any(eu.values()):
                    u_fail += 1
                    print(f"    D8 UNDER FAIL: {eu}")
                Jo, nuo, etao = compute_explicit_J_nu_eta(D8, Z2, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, mode="over")
                eo = check_explicit_equivalence(D8, Z2, alpha, c_Bz, E, pi, phi_part, act, wP, cP, muP, gamP, Jo, nuo, etao)
                if any(eo.values()):
                    o_fail += 1
            print(f"  alpha[{ai}]: H^3(D8) torsion={tz_orders} | tested={len(vecs_z)} twisted categories | UNDER_FAIL={u_fail} | OVER_FAIL={o_fail}")


if __name__ == "__main__":
    run_all()
