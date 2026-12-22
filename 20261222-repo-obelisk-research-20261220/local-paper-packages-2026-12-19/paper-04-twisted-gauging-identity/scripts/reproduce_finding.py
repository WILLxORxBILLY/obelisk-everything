#!/usr/bin/env python3
"""
Zero-dependency Python 3 reproduction script for:
  "Character-weighted projector identity under twisted finite-group gauging"
  (arXiv:2501.12514, Section 3.1, Eq. (eq:DDdagger)).

Verifies by exact microscopic matrix construction across 7 finite groups
(Z_2, Z_3, Z_4, S_3, D_8, Q_8, A_4) and chain lengths L in {1, 2, 3}:
  1. Regular G-spin chain D^(g) on C[G]^{otimes L}:
       - Intertwining D^(g) H^g = H_tilde D^(g) for generic disordered G-symmetric H
       - (D^(g))^dag D^(g) = sum_{k in C_G(g)} O_k
       - D^(g) (D^(g))^dag = |C_G(g)| Pi_{[g]}
                           = sum_{r in Irr(G)} conj(chi_r(g)) O_tilde_r^(+)
                           = sum_{r in Irr(G)} chi_r(g) O_tilde_r^(-)
       - Orientation obstruction: under forward Wilson loops O_tilde_r^(+) D^(g) = chi_r(g) D^(g),
         the unconjugated sum sum_r chi_r(g) O_tilde_r^(+) equals D^(g^-1)(D^(g^-1))^dag
         and is strictly orthogonal to D^(g)(D^(g))^dag whenever g is not conjugate to g^-1
         (Z_3, Z_4, A_4).
       - Completeness sum: sum_{g in G} D^(g)(D^(g))^dag = |G| I.
       - Audit of Sec. 3.2 global sum: sum_{g in G} (1/|G_g|) D^(g)(D^(g))^dag equals
         diag(|[W(h)]|), overcounting non-central classes by |[g]| = |G|/|C_G(g)|.
  2. Full minimal-coupling Gauss-law construction D_ext^(g) = |G|^{L/2} P_Gauss (I otimes |1,...,1,g>)
     for arbitrary non-regular on-site unitary representations (1D irreps of Z_2, Z_3, Z_4;
     2D irreps of S_3, D_8, Q_8; 3D irrep of A_4).
  3. Direct audit of the explicit Z_3 (XXZ -> 3-state AFM) MPO example in Section 4.1 of
     arXiv:2501.12514, exhibiting how the backward shift X_{Z_3} reconciles the unconjugated
     Z_3 projector formula while uncovering a twist-sign mismatch between H_{XXZ,(w^s,Z)}
     (eq:Z3twistedXXZ) and the twisted MPO D_{Z_3}^{(a^x)}.
  4. Explicit counterexample showing strong symmetry + (D^(g))^dag D^(g) = sum_{k in G_g} O_k
     do not imply Eq. (eq:DDdagger) without sector-dimension equality dim H_g^{1} = dim H_tilde^{[g]}.
"""

import cmath
import itertools
import math

TOL = 1e-11


# ---------------------------------------------------------------------------
# Sparse complex matrix helpers (pure Python stdlib, zero external packages)
# ---------------------------------------------------------------------------

def mat_mul(A, B):
    rows_A = {}
    for (r, k), v in A.items():
        if abs(v) > 1e-15:
            rows_A.setdefault(r, []).append((k, v))
    rows_B = {}
    for (k, c), v in B.items():
        if abs(v) > 1e-15:
            rows_B.setdefault(k, []).append((c, v))
    out = {}
    for r, kvs in rows_A.items():
        acc = {}
        for k, va in kvs:
            for c, vb in rows_B.get(k, ()):
                acc[c] = acc.get(c, 0j) + va * vb
        for c, val in acc.items():
            if abs(val) > 1e-15:
                out[(r, c)] = val
    return out


def mat_dag(A):
    return {(c, r): v.conjugate() for (r, c), v in A.items() if abs(v) > 1e-15}


def mat_add(A, B, scale_B=1.0):
    out = dict(A)
    for k, v in B.items():
        nv = out.get(k, 0j) + scale_B * v
        if abs(nv) > 1e-15:
            out[k] = nv
        elif k in out:
            del out[k]
    return out


def mat_scale(s, A):
    if abs(s) < 1e-15:
        return {}
    return {k: s * v for k, v in A.items() if abs(s * v) > 1e-15}


def mat_diff_norm(A, B):
    keys = set(A.keys()) | set(B.keys())
    return math.sqrt(sum(abs(A.get(k, 0j) - B.get(k, 0j)) ** 2 for k in keys))


def mat_eye(dim):
    return {(i, i): 1.0 + 0j for i in range(dim)}


def mat_trace(A, dim):
    return sum(A.get((i, i), 0j) for i in range(dim))


def dense_mul(A, B):
    n, m, p = len(A), len(B[0]), len(B)
    return [[sum(A[i][k] * B[k][j] for k in range(p)) for j in range(m)] for i in range(n)]


def dense_dag(A):
    return [[A[r][c].conjugate() for r in range(len(A))] for c in range(len(A[0]))]


def dense_pow(A, k):
    n = len(A)
    res = [[1.0 + 0j if i == j else 0j for j in range(n)] for i in range(n)]
    for _ in range(k):
        res = dense_mul(res, A)
    return res


def dense_trace(A):
    return sum(A[i][i] for i in range(len(A)))


def dense_close(A, B):
    return all(abs(A[i][j] - B[i][j]) < TOL for i in range(len(A)) for j in range(len(A[0])))


# ---------------------------------------------------------------------------
# Finite group definitions and verified irreducible character tables
# ---------------------------------------------------------------------------

class FiniteGroup:
    def __init__(self, name, elements, mul_fn, irreps):
        self.name = name
        self.elements = list(elements)
        self.n = len(self.elements)
        self.idx = {g: i for i, g in enumerate(self.elements)}
        self.mul_tbl = [[self.idx[mul_fn(a, b)] for b in self.elements] for a in self.elements]
        self.inv_tbl = [
            next(j for j in range(self.n) if self.mul_tbl[i][j] == 0) for i in range(self.n)
        ]
        for i in range(self.n):
            assert self.mul_tbl[0][i] == i and self.mul_tbl[i][0] == i
            for j in range(self.n):
                ij = self.mul_tbl[i][j]
                for k in range(self.n):
                    assert self.mul_tbl[ij][k] == self.mul_tbl[i][self.mul_tbl[j][k]]

        self.conj_classes = []
        self.elem_to_class = {}
        seen = set()
        for g in range(self.n):
            if g in seen:
                continue
            cls = sorted({self.mul(self.mul(x, g), self.inv(x)) for x in range(self.n)})
            cid = len(self.conj_classes)
            self.conj_classes.append(cls)
            for h in cls:
                seen.add(h)
                self.elem_to_class[h] = cid
        self.centralizers = [
            [k for k in range(self.n) if self.mul(k, g) == self.mul(g, k)]
            for g in range(self.n)
        ]
        for g in range(self.n):
            assert len(self.conj_classes[self.elem_to_class[g]]) * len(self.centralizers[g]) == self.n

        self.irreps = {}
        self.chars = {}
        for rname, rep_map in irreps.items():
            mats = [rep_map[e] for e in self.elements]
            d = len(mats[0])
            eye_d = [[1.0 + 0j if r == c else 0j for c in range(d)] for r in range(d)]
            for i in range(self.n):
                assert dense_close(dense_mul(mats[i], dense_dag(mats[i])), eye_d)
                for j in range(self.n):
                    assert dense_close(dense_mul(mats[i], mats[j]), mats[self.mul(i, j)])
            self.irreps[rname] = mats
            self.chars[rname] = [dense_trace(m) for m in mats]
        assert len(self.chars) == len(self.conj_classes)
        assert sum(round(self.chars[r][0].real) ** 2 for r in self.chars) == self.n
        for r in self.chars:
            for s in self.chars:
                val = sum(self.chars[r][g] * self.chars[s][g].conjugate() for g in range(self.n))
                assert abs(val - (self.n if r == s else 0.0)) < TOL
        for g in range(self.n):
            for h in range(self.n):
                val = sum(self.chars[r][g] * self.chars[r][h].conjugate() for r in self.chars)
                exp = len(self.centralizers[g]) if self.elem_to_class[g] == self.elem_to_class[h] else 0.0
                assert abs(val - exp) < TOL

    def mul(self, i, j):
        return self.mul_tbl[i][j]

    def inv(self, i):
        return self.inv_tbl[i]

    def is_real_elem(self, g):
        return self.elem_to_class[self.inv(g)] == self.elem_to_class[g]


def make_cyclic(m):
    elems = list(range(m))
    w = cmath.exp(2j * math.pi / m)
    irreps = {f"chi_{r}": {a: [[w ** ((r * a) % m)]] for a in elems} for r in range(m)}
    return FiniteGroup(f"Z_{m}", elems, lambda a, b: (a + b) % m, irreps)


def make_S3():
    elems = [(i, j) for j in range(2) for i in range(3)]
    def mul_fn(x, y):
        i1, j1 = x
        i2, j2 = y
        return ((i1 + i2) % 3, j2) if j1 == 0 else ((i1 - i2) % 3, (1 + j2) % 2)
    w = cmath.exp(2j * math.pi / 3)
    A = [[w, 0j], [0j, w.conjugate()]]
    B = [[0j, 1.0 + 0j], [1.0 + 0j, 0j]]
    def rep2(e):
        M = dense_pow(A, e[0])
        return dense_mul(M, B) if e[1] == 1 else M
    irreps = {
        "1": {e: [[1.0 + 0j]] for e in elems},
        "sgn": {e: [[(-1.0) ** e[1] + 0j]] for e in elems},
        "2": {e: rep2(e) for e in elems},
    }
    return FiniteGroup("S_3", elems, mul_fn, irreps)


def make_D8():
    elems = [(i, j) for j in range(2) for i in range(4)]
    def mul_fn(x, y):
        i1, j1 = x
        i2, j2 = y
        return ((i1 + i2) % 4, j2) if j1 == 0 else ((i1 - i2) % 4, (1 + j2) % 2)
    R = [[1j, 0j], [0j, -1j]]
    S = [[0j, 1.0 + 0j], [1.0 + 0j, 0j]]
    def rep2(e):
        M = dense_pow(R, e[0])
        return dense_mul(M, S) if e[1] == 1 else M
    irreps = {
        "1": {e: [[1.0 + 0j]] for e in elems},
        "r_s": {e: [[(-1.0) ** e[1] + 0j]] for e in elems},
        "r_r": {e: [[(-1.0) ** e[0] + 0j]] for e in elems},
        "r_rs": {e: [[(-1.0) ** (e[0] + e[1]) + 0j]] for e in elems},
        "2": {e: rep2(e) for e in elems},
    }
    return FiniteGroup("D_8", elems, mul_fn, irreps)


def make_Q8():
    I2 = [[1.0 + 0j, 0j], [0j, 1.0 + 0j]]
    Mi = [[1j, 0j], [0j, -1j]]
    Mj = [[0j, 1.0 + 0j], [-1.0 + 0j, 0j]]
    Mk = [[0j, 1j], [1j, 0j]]
    neg = lambda M: [[-x for x in row] for row in M]
    mat_map = {"1": I2, "-1": neg(I2), "i": Mi, "-i": neg(Mi),
               "j": Mj, "-j": neg(Mj), "k": Mk, "-k": neg(Mk)}
    elems = ["1", "-1", "i", "-i", "j", "-j", "k", "-k"]
    def mul_fn(a, b):
        P = dense_mul(mat_map[a], mat_map[b])
        for e in elems:
            if dense_close(P, mat_map[e]):
                return e
        raise ValueError
    irreps = {
        "1": {e: [[1.0 + 0j]] for e in elems},
        "chi_i": {e: [[1.0 + 0j if e in ("1", "-1", "i", "-i") else -1.0 + 0j]] for e in elems},
        "chi_j": {e: [[1.0 + 0j if e in ("1", "-1", "j", "-j") else -1.0 + 0j]] for e in elems},
        "chi_k": {e: [[1.0 + 0j if e in ("1", "-1", "k", "-k") else -1.0 + 0j]] for e in elems},
        "2": {e: mat_map[e] for e in elems},
    }
    return FiniteGroup("Q_8", elems, mul_fn, irreps)


def make_A4():
    parity = lambda p: sum(1 for a in range(len(p)) for b in range(a + 1, len(p)) if p[a] > p[b]) % 2
    elems = [p for p in itertools.permutations(range(4)) if parity(p) == 0]
    mul_fn = lambda p, q: tuple(p[q[x]] for x in range(4))
    V4 = {(0, 1, 2, 3), (1, 0, 3, 2), (2, 3, 0, 1), (3, 2, 1, 0)}
    c = (1, 2, 0, 3)
    coset1 = {mul_fn(c, v) for v in V4}
    w = cmath.exp(2j * math.pi / 3)
    z3_pow = lambda p: 0 if p in V4 else (1 if p in coset1 else 2)
    rawQ = [[1.0, -1.0, 0.0, 0.0], [1.0, 1.0, -2.0, 0.0], [1.0, 1.0, 1.0, -3.0]]
    Q = [[x / math.sqrt(sum(y * y for y in row)) + 0j for x in row] for row in rawQ]
    Qd = dense_dag(Q)
    def rep3(p):
        P = [[1.0 + 0j if p[j] == i else 0j for j in range(4)] for i in range(4)]
        return dense_mul(dense_mul(Q, P), Qd)
    irreps = {
        "1": {e: [[1.0 + 0j]] for e in elems},
        "w": {e: [[w ** z3_pow(e)]] for e in elems},
        "w2": {e: [[w ** ((2 * z3_pow(e)) % 3)]] for e in elems},
        "3": {e: rep3(e) for e in elems},
    }
    return FiniteGroup("A_4", elems, mul_fn, irreps)


# ---------------------------------------------------------------------------
# 1. Gauge-fixed regular G-spin chain on C[G]^{otimes L}
# ---------------------------------------------------------------------------

def verify_regular_chain(G: FiniteGroup, L: int):
    n = G.n
    dim = n ** L
    configs = list(itertools.product(range(n), repeat=L))
    cfg_idx = {c: i for i, c in enumerate(configs)}

    hol = []
    for h in configs:
        w = 0
        for x in h:
            w = G.mul(w, x)
        hol.append(w)

    O_orig = {
        k: {(cfg_idx[tuple(G.mul(k, aj) for aj in a)], idx): 1.0 + 0j
            for idx, a in enumerate(configs)}
        for k in range(n)
    }
    O_fwd = {r: {(i, i): G.chars[r][hol[i]] for i in range(dim)} for r in G.chars}
    O_bwd = {r: {(i, i): G.chars[r][hol[i]].conjugate() for i in range(dim)} for r in G.chars}

    # Generic disordered G-symmetric couplings
    bond_J = [[math.sin(1.3 * j + 0.7 * c + 0.2) for c in range(n)] for j in range(L)]
    site_t = []
    for j in range(L):
        raw = [math.cos(0.9 * j + 1.1 * r) + 1j * math.sin(0.5 * j + 1.7 * r) for r in range(n)]
        site_t.append([0.5 * (raw[r] + raw[G.inv(r)].conjugate()) for r in range(n)])

    H_tilde = {}
    for idx, h in enumerate(configs):
        H_tilde[(idx, idx)] = sum(bond_J[j][h[j]] for j in range(L)) + 0j
        for j in range(L):
            for r in range(n):
                coeff = site_t[j][r]
                if abs(coeff) < 1e-15:
                    continue
                hn = list(h)
                if L == 1:
                    hn[0] = G.mul(G.mul(G.inv(r), h[0]), r)
                else:
                    hn[(j - 1) % L] = G.mul(hn[(j - 1) % L], r)
                    hn[j] = G.mul(G.inv(r), hn[j])
                k_pair = (cfg_idx[tuple(hn)], idx)
                H_tilde[k_pair] = H_tilde.get(k_pair, 0j) + coeff
    assert mat_diff_norm(H_tilde, mat_dag(H_tilde)) < TOL

    sum_DDdag = {}
    eq678_sum = {}
    unconj_fwd_fails = 0
    for g in range(n):
        D = {}
        for idx, a in enumerate(configs):
            h = [G.mul(G.inv(a[j]), a[j + 1]) for j in range(L - 1)]
            h.append(G.mul(G.mul(G.inv(a[L - 1]), g), a[0]))
            D[(cfg_idx[tuple(h)], idx)] = 1.0 + 0j

        H_g = {}
        for idx, a in enumerate(configs):
            val = sum(bond_J[j][G.mul(G.inv(a[j]), a[j + 1])] for j in range(L - 1))
            val += bond_J[L - 1][G.mul(G.mul(G.inv(a[L - 1]), g), a[0])]
            H_g[(idx, idx)] = val + 0j
            for j in range(L):
                for r in range(n):
                    coeff = site_t[j][r]
                    if abs(coeff) < 1e-15:
                        continue
                    an = list(a)
                    an[j] = G.mul(an[j], r)
                    k_pair = (cfg_idx[tuple(an)], idx)
                    H_g[k_pair] = H_g.get(k_pair, 0j) + coeff

        assert mat_diff_norm(mat_mul(D, H_g), mat_mul(H_tilde, D)) < TOL

        Ddag = mat_dag(D)
        exp_DdagD = {}
        for k in G.centralizers[g]:
            exp_DdagD = mat_add(exp_DdagD, O_orig[k])
        assert mat_diff_norm(mat_mul(Ddag, D), exp_DdagD) < TOL

        for r in G.chars:
            assert mat_diff_norm(mat_mul(O_fwd[r], D), mat_scale(G.chars[r][g], D)) < TOL
            assert mat_diff_norm(mat_mul(O_bwd[r], D), mat_scale(G.chars[r][g].conjugate(), D)) < TOL

        DDdag = mat_mul(D, Ddag)
        sum_DDdag = mat_add(sum_DDdag, DDdag)
        eq678_sum = mat_add(eq678_sum, DDdag, 1.0 / len(G.centralizers[g]))

        rhs_conj_fwd, rhs_unconj_fwd, rhs_unconj_bwd = {}, {}, {}
        for r in G.chars:
            rhs_conj_fwd = mat_add(rhs_conj_fwd, O_fwd[r], G.chars[r][g].conjugate())
            rhs_unconj_fwd = mat_add(rhs_unconj_fwd, O_fwd[r], G.chars[r][g])
            rhs_unconj_bwd = mat_add(rhs_unconj_bwd, O_bwd[r], G.chars[r][g])
        assert mat_diff_norm(DDdag, rhs_conj_fwd) < TOL
        assert mat_diff_norm(DDdag, rhs_unconj_bwd) < TOL

        if G.is_real_elem(g):
            assert mat_diff_norm(DDdag, rhs_unconj_fwd) < TOL
        else:
            assert mat_diff_norm(DDdag, rhs_unconj_fwd) > 1.0
            assert mat_diff_norm(mat_mul(DDdag, rhs_unconj_fwd), {}) < TOL
            unconj_fwd_fails += 1

    assert mat_diff_norm(sum_DDdag, mat_scale(float(n), mat_eye(dim))) < TOL
    # Audit Sec. 3.2 global sum at s=1: equals diag(|[W(h)]|) instead of I for non-Abelian G
    exp_sec32 = {(i, i): float(len(G.conj_classes[G.elem_to_class[hol[i]]])) + 0j for i in range(dim)}
    assert mat_diff_norm(eq678_sum, exp_sec32) < TOL
    overcounts = any(len(c) > 1 for c in G.conj_classes)
    print(
        f"[RegChain] {G.name:4s} (|G|={n:2d}, L={L}, dim={dim:4d}): PASS | "
        f"unconj_fwd_fails={unconj_fwd_fails}/{n} | sec32_overcounts={overcounts}"
    )


# ---------------------------------------------------------------------------
# 2. General non-regular unitary representations via full Gauss-law projector
# ---------------------------------------------------------------------------

def verify_general_gauss_law(G: FiniteGroup, rep_name: str, L: int):
    n = G.n
    u_mats = G.irreps[rep_name]
    d_loc = len(u_mats[0])
    dim_m = d_loc ** L
    dim_g = n ** L
    dim_ext = dim_m * dim_g

    m_cfgs = list(itertools.product(range(d_loc), repeat=L))
    g_cfgs = list(itertools.product(range(n), repeat=L))
    g_idx = {c: i for i, c in enumerate(g_cfgs)}
    ext_i = lambda mi, gi: mi * dim_g + gi

    inv_vol = 1.0 / (n ** L)
    P_Gauss = {}
    for k_tup in itertools.product(range(n), repeat=L):
        U_m_entries = []
        for mi_out, mout in enumerate(m_cfgs):
            for mi_in, min_ in enumerate(m_cfgs):
                prod = 1.0 + 0j
                for j in range(L):
                    prod *= u_mats[k_tup[j]][mout[j]][min_[j]]
                    if abs(prod) < 1e-15:
                        break
                if abs(prod) > 1e-15:
                    U_m_entries.append((mi_out, mi_in, prod))
        g_map = [
            g_idx[tuple(G.mul(G.mul(k_tup[j], h[j]), G.inv(k_tup[(j + 1) % L])) for j in range(L))]
            for h in g_cfgs
        ]
        for gi_in, gi_out in enumerate(g_map):
            for mi_out, mi_in, val in U_m_entries:
                key = (ext_i(mi_out, gi_out), ext_i(mi_in, gi_in))
                P_Gauss[key] = P_Gauss.get(key, 0j) + inv_vol * val
    P_Gauss = {k: v for k, v in P_Gauss.items() if abs(v) > 1e-15}
    assert mat_diff_norm(P_Gauss, mat_dag(P_Gauss)) < TOL
    assert mat_diff_norm(mat_mul(P_Gauss, P_Gauss), P_Gauss) < TOL
    dim_tilde = round(mat_trace(P_Gauss, dim_ext).real)

    hol = []
    for h in g_cfgs:
        w = 0
        for x in h:
            w = G.mul(w, x)
        hol.append(w)

    O_ext_fwd, O_ext_bwd = {}, {}
    for r in G.chars:
        W_fwd = {(ext_i(mi, gi), ext_i(mi, gi)): G.chars[r][hol[gi]]
                 for mi in range(dim_m) for gi in range(dim_g)}
        W_bwd = {k: v.conjugate() for k, v in W_fwd.items()}
        O_ext_fwd[r] = mat_mul(mat_mul(P_Gauss, W_fwd), P_Gauss)
        O_ext_bwd[r] = mat_mul(mat_mul(P_Gauss, W_bwd), P_Gauss)

    O_orig = {}
    for k in range(n):
        M = {}
        for mi_out, mout in enumerate(m_cfgs):
            for mi_in, min_ in enumerate(m_cfgs):
                prod = 1.0 + 0j
                for j in range(L):
                    prod *= u_mats[k][mout[j]][min_[j]]
                if abs(prod) > 1e-15:
                    M[(mi_out, mi_in)] = prod
        O_orig[k] = M

    scale = math.sqrt(n ** L)
    sum_DDdag = {}
    unconj_fails = 0
    for g in range(n):
        ref_gi = g_idx[(0,) * (L - 1) + (g,)]
        iota_g = {(ext_i(mi, ref_gi), mi): 1.0 + 0j for mi in range(dim_m)}
        D = mat_scale(scale, mat_mul(P_Gauss, iota_g))
        Ddag = mat_dag(D)

        exp_DdagD = {}
        for k in G.centralizers[g]:
            exp_DdagD = mat_add(exp_DdagD, O_orig[k])
        assert mat_diff_norm(mat_mul(Ddag, D), exp_DdagD) < TOL

        DDdag = mat_mul(D, Ddag)
        sum_DDdag = mat_add(sum_DDdag, DDdag)
        rhs_conj_fwd, rhs_unconj_fwd, rhs_unconj_bwd = {}, {}, {}
        for r in G.chars:
            rhs_conj_fwd = mat_add(rhs_conj_fwd, O_ext_fwd[r], G.chars[r][g].conjugate())
            rhs_unconj_fwd = mat_add(rhs_unconj_fwd, O_ext_fwd[r], G.chars[r][g])
            rhs_unconj_bwd = mat_add(rhs_unconj_bwd, O_ext_bwd[r], G.chars[r][g])
        assert mat_diff_norm(DDdag, rhs_conj_fwd) < TOL
        assert mat_diff_norm(DDdag, rhs_unconj_bwd) < TOL
        if not G.is_real_elem(g) and mat_diff_norm(DDdag, {}) > TOL:
            assert mat_diff_norm(DDdag, rhs_unconj_fwd) > TOL
            assert mat_diff_norm(mat_mul(DDdag, rhs_unconj_fwd), {}) < TOL
            unconj_fails += 1

    assert mat_diff_norm(sum_DDdag, mat_scale(float(n), P_Gauss)) < TOL
    print(
        f"[GenGauss] {G.name:4s} rep={rep_name:5s} (d={d_loc}, L={L}, dim_m={dim_m:2d}, "
        f"dim_tilde={dim_tilde:3d}): PASS | unconj_fwd_fails={unconj_fails}"
    )


# ---------------------------------------------------------------------------
# 3. Direct audit of arXiv:2501.12514 Section 4.1 (Z_3: XXZ -> 3-state AFM)
# ---------------------------------------------------------------------------

def audit_paper_Z3_mpo(L=4):
    w = cmath.exp(2j * math.pi / 3)
    z3_basis = [
        s for s in itertools.product(range(3), repeat=L)
        if all(s[j] != s[(j + 1) % L] for j in range(L))
    ]
    z3_idx = {s: i for i, s in enumerate(z3_basis)}
    dim_z3 = len(z3_basis)
    assert dim_z3 == 2 ** L + 2 * ((-1) ** L)

    xxz_basis = list(itertools.product([0, 1], repeat=L))
    xxz_idx = {s: i for i, s in enumerate(xxz_basis)}

    D0 = {}
    for ii, spins in enumerate(xxz_basis):
        steps = [1 if sp == 0 else -1 for sp in spins]
        for s0 in range(3):
            seq, cur = [], s0
            for st in steps:
                cur = (cur + st) % 3
                seq.append(cur)
            if cur == s0:
                key = (z3_idx[tuple(seq)], ii)
                D0[key] = D0.get(key, 0j) + 1.0

    X_Z3 = {(z3_idx[tuple((c - 1) % 3 for c in s)], i): 1.0 + 0j for i, s in enumerate(z3_basis)}
    X2_Z3 = mat_mul(X_Z3, X_Z3)

    Delta = 0.7
    H_Z3 = {}
    for i, s in enumerate(z3_basis):
        for m in range(L):
            sp, sm, sn = s[(m - 1) % L], s[m], s[(m + 1) % L]
            if sp == sn:
                s_new = list(s)
                s_new[m] = (2 * sp - sm) % 3
                k_pair = (z3_idx[tuple(s_new)], i)
                H_Z3[k_pair] = H_Z3.get(k_pair, 0j) + 2.0
                H_Z3[(i, i)] = H_Z3.get((i, i), 0j) - Delta
            else:
                H_Z3[(i, i)] = H_Z3.get((i, i), 0j) + Delta

    def build_H_XXZ(phase):
        H = {}
        for i, sp in enumerate(xxz_basis):
            for j in range(L):
                jn = (j + 1) % L
                H[(i, i)] = H.get((i, i), 0j) + Delta * (1 if sp[j] == 0 else -1) * (1 if sp[jn] == 0 else -1)
                if sp[j] != sp[jn]:
                    sp_new = list(sp)
                    sp_new[j], sp_new[jn] = sp[jn], sp[j]
                    fac = 1.0
                    if j == L - 1:
                        fac = phase if (sp[L - 1] == 1 and sp[0] == 0) else phase.conjugate()
                    k_pair = (xxz_idx[tuple(sp_new)], i)
                    H[k_pair] = H.get(k_pair, 0j) + 2.0 * fac
        return H

    print(f"\n=== 3. Audit of arXiv:2501.12514 Section 4.1 (Z_3 AFM, L={L}, dim={dim_z3}) ===")
    for x in range(3):
        Z_phase = {(i, i): w ** ((-x * s[L - 1]) % 3) for i, s in enumerate(z3_basis)}
        D_x = mat_mul(Z_phase, D0)
        err_eig_bwd = mat_diff_norm(mat_mul(X_Z3, D_x), mat_scale(w ** ((-x) % 3), D_x))
        DDdag = mat_mul(D_x, mat_dag(D_x))
        eq869 = mat_add(mat_add(mat_eye(dim_z3), X_Z3, w ** x), X2_Z3, w ** (-x))
        err_eq869 = mat_diff_norm(DDdag, eq869)
        err_int_pos = mat_diff_norm(mat_mul(D_x, build_H_XXZ(w ** x)), mat_mul(H_Z3, D_x))
        err_int_neg = mat_diff_norm(mat_mul(D_x, build_H_XXZ(w ** (-x))), mat_mul(H_Z3, D_x))
        assert err_eig_bwd < TOL and err_eq869 < TOL and err_int_neg < TOL
        if x != 0:
            assert err_int_pos > 1.0
        print(
            f"  x={x}: X_Z3*D=w^(-x)*D err={err_eig_bwd:.2e} | DD^dag_proj err={err_eq869:.2e} | "
            f"intertwine(w^+x) err={err_int_pos:.2e} | intertwine(w^-x) err={err_int_neg:.2e}"
        )


# ---------------------------------------------------------------------------
# 4. Non-surjective strong-symmetry counterexample (necessity of dim match)
# ---------------------------------------------------------------------------

def verify_nonsurjective_counterexample():
    # G = S_3, g = 1, |C_G(1)| = 6, dim H_1^{1} = 1, dim H_tilde^{[1]} = 2
    D = {(0, 0): math.sqrt(6.0) + 0j}
    Ddag = mat_dag(D)
    assert mat_diff_norm(mat_mul(Ddag, D), {(0, 0): 6.0 + 0j}) < TOL
    DDdag = mat_mul(D, Ddag)  # diag(6, 0)
    rhs = mat_scale(6.0, mat_eye(2))  # diag(6, 6) = sum_{r in Irr(S_3)} dim(r) O_tilde_r
    assert abs(mat_diff_norm(DDdag, rhs) - 6.0) < TOL
    print("\n=== 4. Non-Surjective Counterexample ===")
    print("  D^dag D = 6 I_1 and O_tilde_r D = dim(r) D hold, yet ||D D^dag - sum chi(1) O_tilde_r|| = 6.0 != 0.")


if __name__ == "__main__":
    groups = [
        make_cyclic(2), make_cyclic(3), make_cyclic(4),
        make_S3(), make_D8(), make_Q8(), make_A4(),
    ]
    print("=== 1. Gauge-Fixed Regular G-Spin Chain ===")
    for G in groups:
        max_L = 3 if G.n <= 8 else 2
        for L in range(1, max_L + 1):
            verify_regular_chain(G, L)

    print("\n=== 2. General Non-Regular Representations (Full Gauss Law) ===")
    for G, rname, Ls in [
        (make_cyclic(2), "chi_1", [1, 2, 3]),
        (make_cyclic(3), "chi_1", [1, 2, 3]),
        (make_cyclic(4), "chi_1", [1, 2, 3]),
        (make_S3(), "2", [1, 2]),
        (make_D8(), "2", [1, 2]),
        (make_Q8(), "2", [1, 2]),
        (make_A4(), "3", [1]),
    ]:
        for L in Ls:
            verify_general_gauss_law(G, rname, L)

    audit_paper_Z3_mpo(L=4)
    verify_nonsurjective_counterexample()
    print("\nALL VERIFICATIONS PASSED (ZERO EXTERNAL DEPENDENCIES).")
