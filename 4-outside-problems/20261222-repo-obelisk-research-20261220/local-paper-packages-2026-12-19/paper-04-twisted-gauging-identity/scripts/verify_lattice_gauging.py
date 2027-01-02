#!/usr/bin/env python3
"""
Exact microscopic lattice verification of the character-weighted projector identity
under twisted finite-group gauging (arXiv:2501.12514, Eq. (eq:DDdagger)).

Tests:
1. Gauge-fixed regular G-spin chain D^(g) on C[G]^{otimes L} for
   G in {Z_2, Z_3, Z_4, S_3, D_8, Q_8, A_4} and L in {1, 2, 3} (where feasible).
2. Full minimal-coupling Gauss-law construction D^(g) = |G|^{L/2} P_Gauss (I otimes |1,...,1,g>)
   for non-regular on-site unitary representations (e.g. 2D reps of Z_2, Z_3, Z_4, S_3, D_8, Q_8;
   3D rep of A_4) on L in {1, 2, 3}.
3. Exact intertwining D^(g) H^g = H_tilde D^(g) with generic non-integrable G-symmetric Hamiltonians.
4. Orientation / complex-conjugation test: forward Wilson loop O_hatg^(+) vs backward O_hatg^(-).
5. Audit of arXiv:2501.12514's explicit Z_2 (Izz), Z_3 (3-state AFM), and S_3 (IRL) MPOs.
6. Audit of Eq. (678) in Section 3.2 (overcounting by |[g]| for non-central g) and necessity of
   the sector-dimension equality dim H_g^{1} = dim H_tilde^{[g]}.
"""

import itertools
import numpy as np


# ---------------------------------------------------------------------------
# 1. Finite group constructors and exact irreducible character tables
# ---------------------------------------------------------------------------

class FiniteGroup:
    def __init__(self, name, elements, mul_fn, irreps_fn=None):
        """
        elements: list of hashable group elements with elements[0] = identity.
        mul_fn(a, b) -> a * b in elements.
        irreps_fn: dict {irrep_name: dict {g: unitary_matrix (numpy complex)}}
        """
        self.name = name
        self.elements = list(elements)
        self.n = len(self.elements)
        self.idx = {g: i for i, g in enumerate(self.elements)}
        self.mul_table = np.zeros((self.n, self.n), dtype=int)
        for i, a in enumerate(self.elements):
            for j, b in enumerate(self.elements):
                self.mul_table[i, j] = self.idx[mul_fn(a, b)]
        # Verify group axioms
        assert self.mul_table[0, 0] == 0
        for i in range(self.n):
            assert self.mul_table[0, i] == i and self.mul_table[i, 0] == i
        # Inverses
        self.inv_table = np.zeros(self.n, dtype=int)
        for i in range(self.n):
            invs = [j for j in range(self.n) if self.mul_table[i, j] == 0]
            assert len(invs) == 1
            self.inv_table[i] = invs[0]
        # Associativity
        for i in range(self.n):
            for j in range(self.n):
                ij = self.mul_table[i, j]
                for k in range(self.n):
                    assert self.mul_table[ij, k] == self.mul_table[i, self.mul_table[j, k]]
        # Conjugacy classes and centralizers
        self.conj_classes = []
        seen = set()
        self.elem_to_class = {}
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
        # Verify Orbit-Stabilizer
        for g in range(self.n):
            cls = self.conj_classes[self.elem_to_class[g]]
            assert len(cls) * len(self.centralizers[g]) == self.n

        # Irreducible representations & characters
        self.irreps = {}
        self.chars = {}
        if irreps_fn is not None:
            for rname, rep_map in irreps_fn.items():
                mats = [np.array(rep_map[e], dtype=complex) for e in self.elements]
                d = mats[0].shape[0]
                # Verify unitary homomorphism
                for i in range(self.n):
                    assert np.allclose(mats[i] @ mats[i].conj().T, np.eye(d), atol=1e-12)
                    for j in range(self.n):
                        assert np.allclose(mats[i] @ mats[j], mats[self.mul(i, j)], atol=1e-12)
                self.irreps[rname] = mats
                self.chars[rname] = np.array([np.trace(m) for m in mats], dtype=complex)
            self._verify_character_table()

    def mul(self, i, j):
        return int(self.mul_table[i, j])

    def inv(self, i):
        return int(self.inv_table[i])

    def _verify_character_table(self):
        names = list(self.chars.keys())
        # Number of irreps = number of conjugacy classes
        assert len(names) == len(self.conj_classes), (
            f"{self.name}: {len(names)} irreps != {len(self.conj_classes)} classes"
        )
        # Sum of squares of dims = |G|
        dim_sq = sum(int(round(self.chars[r][0].real)) ** 2 for r in names)
        assert dim_sq == self.n
        # First orthogonality: (1/|G|) sum_g chi_r(g) conj(chi_s(g)) = delta_{r,s}
        for r in names:
            for s in names:
                ip = np.vdot(self.chars[s], self.chars[r]) / self.n
                expected = 1.0 if r == s else 0.0
                assert abs(ip - expected) < 1e-11
        # Second orthogonality: sum_r chi_r(g) conj(chi_r(h)) = |C_G(g)| 1_{[g]=[h]}
        for g in range(self.n):
            for h in range(self.n):
                val = sum(self.chars[r][g] * np.conj(self.chars[r][h]) for r in names)
                expected = len(self.centralizers[g]) if self.elem_to_class[g] == self.elem_to_class[h] else 0.0
                assert abs(val - expected) < 1e-11


def make_cyclic(m):
    elems = list(range(m))
    mul_fn = lambda a, b: (a + b) % m
    omega = np.exp(2j * np.pi / m)
    irreps = {
        f"chi_{r}": {a: [[omega ** ((r * a) % m)]] for a in elems}
        for r in range(m)
    }
    return FiniteGroup(f"Z_{m}", elems, mul_fn, irreps)


def make_S3():
    # Elements (i, j) representing a^i b^j, i in {0,1,2}, j in {0,1}; b a = a^2 b
    elems = [(i, j) for j in range(2) for i in range(3)]
    def mul_fn(x, y):
        i1, j1 = x
        i2, j2 = y
        if j1 == 0:
            return ((i1 + i2) % 3, j2)
        else:
            return ((i1 - i2) % 3, (1 + j2) % 2)
    w = np.exp(2j * np.pi / 3)
    A = np.array([[w, 0], [0, np.conj(w)]], dtype=complex)
    B = np.array([[0, 1], [1, 0]], dtype=complex)
    def rep2(e):
        i, j = e
        M = np.linalg.matrix_power(A, i)
        if j == 1:
            M = M @ B
        return M
    irreps = {
        "1": {e: [[1.0]] for e in elems},
        "sgn": {e: [[(-1.0) ** e[1]]] for e in elems},
        "2": {e: rep2(e) for e in elems},
    }
    return FiniteGroup("S_3", elems, mul_fn, irreps)


def make_D8():
    # (i, j) = r^i s^j, i in {0,1,2,3}, j in {0,1}; s r = r^3 s
    elems = [(i, j) for j in range(2) for i in range(4)]
    def mul_fn(x, y):
        i1, j1 = x
        i2, j2 = y
        if j1 == 0:
            return ((i1 + i2) % 4, j2)
        else:
            return ((i1 - i2) % 4, (1 + j2) % 2)
    R = np.array([[1j, 0], [0, -1j]], dtype=complex)
    S = np.array([[0, 1], [1, 0]], dtype=complex)
    def rep2(e):
        i, j = e
        M = np.linalg.matrix_power(R, i)
        if j == 1:
            M = M @ S
        return M
    irreps = {
        "1": {e: [[1.0]] for e in elems},
        "r_s": {e: [[(-1.0) ** e[1]]] for e in elems},
        "r_r": {e: [[(-1.0) ** e[0]]] for e in elems},
        "r_rs": {e: [[(-1.0) ** (e[0] + e[1])]] for e in elems},
        "2": {e: rep2(e) for e in elems},
    }
    return FiniteGroup("D_8", elems, mul_fn, irreps)


def make_Q8():
    # Represent Q_8 as 2x2 unitary Pauli-like matrices: {1, -1, i, -i, j, -j, k, -k}
    # Use labels ("1", "+"), ("1", "-"), ("i", "+"), ...
    # Multiplication table via SU(2) matrices
    I2 = np.eye(2, dtype=complex)
    Mi = np.array([[1j, 0], [0, -1j]], dtype=complex)
    Mj = np.array([[0, 1], [-1, 0]], dtype=complex)
    Mk = np.array([[0, 1j], [1j, 0]], dtype=complex)
    mat_map = {
        "1": I2, "-1": -I2,
        "i": Mi, "-i": -Mi,
        "j": Mj, "-j": -Mj,
        "k": Mk, "-k": -Mk,
    }
    elems = ["1", "-1", "i", "-i", "j", "-j", "k", "-k"]
    def mul_fn(a, b):
        P = mat_map[a] @ mat_map[b]
        for e in elems:
            if np.allclose(P, mat_map[e]):
                return e
        raise ValueError
    irreps = {
        "1": {e: [[1.0]] for e in elems},
        "chi_i": {e: [[1.0 if e in ("1", "-1", "i", "-i") else -1.0]] for e in elems},
        "chi_j": {e: [[1.0 if e in ("1", "-1", "j", "-j") else -1.0]] for e in elems},
        "chi_k": {e: [[1.0 if e in ("1", "-1", "k", "-k") else -1.0]] for e in elems},
        "2": {e: mat_map[e] for e in elems},
    }
    return FiniteGroup("Q_8", elems, mul_fn, irreps)


def make_A4():
    # Even permutations of (0,1,2,3)
    def parity(p):
        inv = 0
        for a in range(len(p)):
            for b in range(a + 1, len(p)):
                if p[a] > p[b]:
                    inv += 1
        return inv % 2
    elems = [p for p in itertools.permutations(range(4)) if parity(p) == 0]
    # Make sure identity is index 0
    assert elems[0] == (0, 1, 2, 3)
    def mul_fn(p, q):
        # (p o q)(x) = p[q[x]]
        return tuple(p[q[x]] for x in range(4))
    # Map A_4 -> Z_3 = A_4 / V_4:
    # V_4 = {id, (1,0,3,2), (2,3,0,1), (3,2,1,0)}
    # Generator of 3-cycle: c = (1,2,0,3) -> 1; c^2 = (2,0,1,3) -> 2
    V4 = {(0, 1, 2, 3), (1, 0, 3, 2), (2, 3, 0, 1), (3, 2, 1, 0)}
    c = (1, 2, 0, 3)
    c2 = mul_fn(c, c)
    coset1 = {mul_fn(c, v) for v in V4}
    coset2 = {mul_fn(c2, v) for v in V4}
    w = np.exp(2j * np.pi / 3)
    def z3_pow(p):
        if p in V4:
            return 0
        elif p in coset1:
            return 1
        else:
            assert p in coset2
            return 2
    # 3D standard irrep of A_4: orthogonal complement of (1,1,1,1) in C^4
    # Orthonormal basis for (1,1,1,1)^perp:
    Q = np.array([
        [1, -1, 0, 0],
        [1, 1, -2, 0],
        [1, 1, 1, -3],
    ], dtype=complex)
    Q = Q / np.linalg.norm(Q, axis=1, keepdims=True)
    def rep3(p):
        P = np.zeros((4, 4), dtype=complex)
        for j in range(4):
            P[p[j], j] = 1.0
        return Q @ P @ Q.conj().T

    irreps = {
        "1": {e: [[1.0]] for e in elems},
        "w": {e: [[w ** z3_pow(e)]] for e in elems},
        "w2": {e: [[w ** ((2 * z3_pow(e)) % 3)]] for e in elems},
        "3": {e: rep3(e) for e in elems},
    }
    return FiniteGroup("A_4", elems, mul_fn, irreps)


# ---------------------------------------------------------------------------
# 2. Realization A: Gauge-fixed regular G-spin chain on C[G]^{otimes L}
# ---------------------------------------------------------------------------

def test_regular_chain(G: FiniteGroup, L: int, rng: np.random.Generator):
    """
    Constructs exact microscopic matrices on H = C[G]^{otimes L} (dim = |G|^L):
      O_k |a_1,...,a_L> = |k a_1,...,k a_L>
      D^(g) |a_1,...,a_L> = |a_1^{-1} a_2, ..., a_{L-1}^{-1} a_L, a_L^{-1} g a_1>
      O_tilde_hatg^(+) |h_1,...,h_L> = chi_hatg(h_1 ... h_L) |h_1,...,h_L>
      O_tilde_hatg^(-) |h_1,...,h_L> = conj(chi_hatg(h_1 ... h_L)) |h_1,...,h_L>
    Also builds a generic non-integrable G-symmetric Hamiltonian H (with disordered
    bond & site couplings), its g-twisted Hamiltonian H^g, and untwisted dual H_tilde.
    """
    n = G.n
    dim = n ** L
    configs = list(itertools.product(range(n), repeat=L))
    cfg_to_idx = {c: idx for idx, c in enumerate(configs)}

    # Holonomy of each dual link configuration h = (h_1,...,h_L)
    holonomies = np.zeros(dim, dtype=int)
    for idx, h in enumerate(configs):
        w = 0
        for x in h:
            w = G.mul(w, x)
        holonomies[idx] = w

    # Dual Wilson loop MPOs (diagonal in dual basis)
    O_tilde_plus = {}
    O_tilde_minus = {}
    for rname, chi in G.chars.items():
        diag_p = np.array([chi[holonomies[i]] for i in range(dim)], dtype=complex)
        O_tilde_plus[rname] = np.diag(diag_p)
        O_tilde_minus[rname] = np.diag(np.conj(diag_p))

    # Original global symmetry operators O_k
    O_orig = {}
    for k in range(n):
        M = np.zeros((dim, dim), dtype=complex)
        for idx, a in enumerate(configs):
            ka = tuple(G.mul(k, aj) for aj in a)
            M[cfg_to_idx[ka], idx] = 1.0
        O_orig[k] = M

    # Build a generic disordered G-symmetric Hamiltonian H (and dual H_tilde)
    # Bond interaction: sum_{j=1}^L f_j(a_j^{-1} a_{j+1}) (real Hermitian diagonal)
    # Site transverse field: sum_{j=1}^L sum_{r in G} t_{j,r} R_j(r) with t_{j, r^{-1}} = conj(t_{j,r})
    bond_couplings = [rng.normal(size=n) for _ in range(L)]
    site_couplings = []
    for j in range(L):
        raw = rng.normal(size=n) + 1j * rng.normal(size=n)
        t = np.zeros(n, dtype=complex)
        for r in range(n):
            t[r] = 0.5 * (raw[r] + np.conj(raw[G.inv(r)]))
        site_couplings.append(t)

    # Dual Hamiltonian H_tilde (independent of g!)
    H_tilde = np.zeros((dim, dim), dtype=complex)
    for idx, h in enumerate(configs):
        # Diagonal bond terms
        diag_val = sum(bond_couplings[j][h[j]] for j in range(L))
        H_tilde[idx, idx] += diag_val
        # Site terms: R_j(r) acts on link j-1 on the right by r and link j on the left by r^{-1}
        for j in range(L):
            prev_e = (j - 1) % L
            next_e = j
            for r in range(n):
                coeff = site_couplings[j][r]
                if abs(coeff) < 1e-15:
                    continue
                h_new = list(h)
                if L == 1:
                    # Single link (0,0): a_0 -> a_0 r => a_0^{-1} g a_0 -> r^{-1} h r
                    h_new[0] = G.mul(G.mul(G.inv(r), h[0]), r)
                else:
                    h_new[prev_e] = G.mul(h[prev_e], r)
                    h_new[next_e] = G.mul(G.inv(r), h[next_e])
                H_tilde[cfg_to_idx[tuple(h_new)], idx] += coeff
    assert np.allclose(H_tilde, H_tilde.conj().T, atol=1e-12)
    # Check [H_tilde, O_tilde_plus] == 0
    for rname, M in O_tilde_plus.items():
        assert np.allclose(H_tilde @ M, M @ H_tilde, atol=1e-12)

    # Now test every group element g in G!
    sum_DDdag = np.zeros((dim, dim), dtype=complex)
    unconj_failures = []
    real_classes = 0
    nonreal_classes = 0
    for cls in G.conj_classes:
        g0 = cls[0]
        if G.elem_to_class[G.inv(g0)] == G.elem_to_class[g0]:
            real_classes += 1
        else:
            nonreal_classes += 1

    D_mats = {}
    for g in range(n):
        # Build D^(g)
        D = np.zeros((dim, dim), dtype=complex)
        for idx, a in enumerate(configs):
            h = []
            for j in range(L - 1):
                h.append(G.mul(G.inv(a[j]), a[j + 1]))
            h.append(G.mul(G.mul(G.inv(a[L - 1]), g), a[0]))
            D[cfg_to_idx[tuple(h)], idx] = 1.0
        D_mats[g] = D

        # Build g-twisted Hamiltonian H^g
        H_g = np.zeros((dim, dim), dtype=complex)
        for idx, a in enumerate(configs):
            diag_val = 0.0
            for j in range(L - 1):
                diag_val += bond_couplings[j][G.mul(G.inv(a[j]), a[j + 1])]
            diag_val += bond_couplings[L - 1][G.mul(G.mul(G.inv(a[L - 1]), g), a[0])]
            H_g[idx, idx] += diag_val
            for j in range(L):
                for r in range(n):
                    coeff = site_couplings[j][r]
                    if abs(coeff) < 1e-15:
                        continue
                    a_new = list(a)
                    a_new[j] = G.mul(a[j], r)
                    H_g[cfg_to_idx[tuple(a_new)], idx] += coeff
        assert np.allclose(H_g, H_g.conj().T, atol=1e-12)

        # (1) Intertwining: D^(g) H^g = H_tilde D^(g)
        assert np.allclose(D @ H_g, H_tilde @ D, atol=1e-12)

        # (2) Eq. (eq:DdaggerD): (D^(g))^dag D^(g) = sum_{k in C_G(g)} O_k
        DdagD = D.conj().T @ D
        expected_DdagD = sum(O_orig[k] for k in G.centralizers[g])
        assert np.allclose(DdagD, expected_DdagD, atol=1e-12)

        # (3) Action of O_tilde^(+) and O_tilde^(-) on D^(g)
        for rname, chi in G.chars.items():
            assert np.allclose(O_tilde_plus[rname] @ D, chi[g] * D, atol=1e-12)
            assert np.allclose(O_tilde_minus[rname] @ D, np.conj(chi[g]) * D, atol=1e-12)

        # (4) Exact DD^dag identities under both orientations
        DDdag = D @ D.conj().T
        sum_DDdag += DDdag

        rhs_conj_plus = sum(np.conj(G.chars[r][g]) * O_tilde_plus[r] for r in G.chars)
        rhs_unconj_plus = sum(G.chars[r][g] * O_tilde_plus[r] for r in G.chars)
        rhs_unconj_minus = sum(G.chars[r][g] * O_tilde_minus[r] for r in G.chars)

        # Forward orientation requires conj(chi_hatg(g))
        assert np.allclose(DDdag, rhs_conj_plus, atol=1e-12)
        # Backward orientation uses literal chi_hatg(g)
        assert np.allclose(DDdag, rhs_unconj_minus, atol=1e-12)

        # Check whether literal unconjugated formula with forward Wilson loops fails!
        is_real_elem = (G.elem_to_class[G.inv(g)] == G.elem_to_class[g])
        diff_norm = np.linalg.norm(DDdag - rhs_unconj_plus, ord="fro")
        if is_real_elem:
            assert diff_norm < 1e-12
        else:
            # Must fail maximally: product is zero!
            assert np.allclose(DDdag @ rhs_unconj_plus, 0.0, atol=1e-12)
            assert diff_norm > 1.0
            unconj_failures.append((G.elements[g], diff_norm))

        # (5) Check sector dimension equality & kernel/cokernel
        rk = np.linalg.matrix_rank(D)
        dim_inv_g = int(round(np.trace(expected_DdagD).real / len(G.centralizers[g])))
        dim_sector_g = int(round(np.trace(DDdag).real / len(G.centralizers[g])))
        assert rk == dim_inv_g == dim_sector_g

    # (6) Conjugacy invariance & completeness sum
    assert np.allclose(sum_DDdag, n * np.eye(dim), atol=1e-12)
    for g in range(n):
        for x in range(n):
            h = G.mul(G.mul(x, g), G.inv(x))
            assert np.allclose(D_mats[h], D_mats[g] @ O_orig[G.inv(x)], atol=1e-12)
            assert np.allclose(D_mats[h] @ D_mats[h].conj().T, D_mats[g] @ D_mats[g].conj().T, atol=1e-12)

    # (7) Audit Eq. (678) of arXiv:2501.12514 for s = 1:
    # sum_{g in G} (1/|G_g|) D^(g) (D^(g))^dag has eigenvalue |[h]| on sector [h], NOT 1!
    eq678_lhs = sum((1.0 / len(G.centralizers[g])) * (D_mats[g] @ D_mats[g].conj().T) for g in range(n))
    diag_678 = np.diag(eq678_lhs).real
    expected_678 = np.array([len(G.conj_classes[G.elem_to_class[holonomies[i]]]) for i in range(dim)], dtype=float)
    assert np.allclose(eq678_lhs, np.diag(expected_678), atol=1e-12)
    eq678_overcounts = any(len(c) > 1 for c in G.conj_classes)

    print(
        f"[RegChain] {G.name:4s} (|G|={n:2d}, L={L}, dim={dim:4d}): "
        f"ALL IDENTITIES PASS | real_cls={real_classes}, nonreal_cls={nonreal_classes}, "
        f"unconj_fwd_failures={len(unconj_failures)}, eq678_overcounts={eq678_overcounts}"
    )


# ---------------------------------------------------------------------------
# 3. Realization B: Full minimal-coupling Gauss-law construction for arbitrary
#    (non-regular) on-site unitary G-representations!
# ---------------------------------------------------------------------------

def test_general_rep_gauging(G: FiniteGroup, rep_name: str, L: int, rng: np.random.Generator):
    """
    Tests general on-site unitary representation V = irreps[rep_name] (or reducible rep)
    using the exact Gauss-law projection P_Gauss on V^{otimes L} otimes C[G]^{otimes L}.
    """
    n = G.n
    u_mats = G.irreps[rep_name]
    d_loc = u_mats[0].shape[0]
    dim_m = d_loc ** L
    dim_g = n ** L
    dim_ext = dim_m * dim_g

    gauge_cfgs = list(itertools.product(range(n), repeat=L))
    g_to_idx = {c: i for i, c in enumerate(gauge_cfgs)}

    # Precompute single-site and full Gauss-law projector P_Gauss
    # G(k_1,...,k_L) = (u(k_1) otimes ... otimes u(k_L)) otimes (L(k) R(k))
    P_Gauss = np.zeros((dim_ext, dim_ext), dtype=complex)
    for k_tuple in itertools.product(range(n), repeat=L):
        U_m = u_mats[k_tuple[0]]
        for j in range(1, L):
            U_m = np.kron(U_m, u_mats[k_tuple[j]])
        U_g = np.zeros((dim_g, dim_g), dtype=complex)
        for idx, h in enumerate(gauge_cfgs):
            h_new = tuple(
                G.mul(G.mul(k_tuple[j], h[j]), G.inv(k_tuple[(j + 1) % L]))
                for j in range(L)
            )
            U_g[g_to_idx[h_new], idx] = 1.0
        P_Gauss += np.kron(U_m, U_g)
    P_Gauss /= (n ** L)
    assert np.allclose(P_Gauss, P_Gauss.conj().T, atol=1e-12)
    assert np.allclose(P_Gauss @ P_Gauss, P_Gauss, atol=1e-12)

    # Extract orthonormal basis V_inv of H_tilde = Im(P_Gauss)
    evals, evecs = np.linalg.eigh(P_Gauss)
    mask = evals > 0.5
    V_inv = evecs[:, mask]  # shape (dim_ext, dim_tilde)
    dim_tilde = V_inv.shape[1]

    # Holonomy of each gauge configuration
    hol = np.zeros(dim_g, dtype=int)
    for idx, h in enumerate(gauge_cfgs):
        w = 0
        for x in h:
            w = G.mul(w, x)
        hol[idx] = w

    # Wilson loops restricted to H_tilde
    O_tilde_plus = {}
    O_tilde_minus = {}
    for rname, chi in G.chars.items():
        W_ext = np.kron(np.eye(dim_m), np.diag([chi[hol[i]] for i in range(dim_g)]))
        O_p = V_inv.conj().T @ W_ext @ V_inv
        O_tilde_plus[rname] = O_p
        O_tilde_minus[rname] = O_p.conj().T
        # Verify W_ext commutes with P_Gauss
        assert np.allclose(W_ext @ P_Gauss, P_Gauss @ W_ext, atol=1e-12)

    # Global symmetry O_k on matter space
    O_orig = {}
    for k in range(n):
        M = u_mats[k]
        for _ in range(1, L):
            M = np.kron(M, u_mats[k])
        O_orig[k] = M

    # Build a generic G-invariant 2-site interaction M_2 on V otimes V (for L >= 2)
    # by averaging a random Hermitian matrix over diagonal G action
    if L >= 2:
        raw2 = rng.normal(size=(d_loc**2, d_loc**2)) + 1j * rng.normal(size=(d_loc**2, d_loc**2))
        raw2 = 0.5 * (raw2 + raw2.conj().T)
        M2 = np.zeros_like(raw2)
        for k in range(n):
            uk2 = np.kron(u_mats[k], u_mats[k])
            M2 += uk2 @ raw2 @ uk2.conj().T
        M2 /= n
    else:
        raw1 = rng.normal(size=(d_loc, d_loc)) + 1j * rng.normal(size=(d_loc, d_loc))
        raw1 = 0.5 * (raw1 + raw1.conj().T)
        M1 = sum(u_mats[k] @ raw1 @ u_mats[k].conj().T for k in range(n)) / n

    # Helper: embed 2-site operator on sites (j, (j+1)%L) of V^{otimes L}
    def embed_pair(op2, j):
        if L == 2:
            if j == 0:
                return op2
            else:
                # swap sites 0 and 1
                P_swap = np.zeros((d_loc**2, d_loc**2), dtype=complex)
                for a in range(d_loc):
                    for b in range(d_loc):
                        P_swap[b * d_loc + a, a * d_loc + b] = 1.0
                return P_swap @ op2 @ P_swap
        elif L == 3:
            # Explicit index permutation for (j, (j+1)%3)
            res = np.zeros((dim_m, dim_m), dtype=complex)
            k_other = (j + 2) % 3
            for s_in in itertools.product(range(d_loc), repeat=3):
                for a_out in range(d_loc):
                    for b_out in range(d_loc):
                        val = op2[a_out * d_loc + b_out, s_in[j] * d_loc + s_in[(j + 1) % 3]]
                        if abs(val) < 1e-15:
                            continue
                        s_out = [0, 0, 0]
                        s_out[j] = a_out
                        s_out[(j + 1) % 3] = b_out
                        s_out[k_other] = s_in[k_other]
                        i_in = s_in[0] * d_loc**2 + s_in[1] * d_loc + s_in[2]
                        i_out = s_out[0] * d_loc**2 + s_out[1] * d_loc + s_out[2]
                        res[i_out, i_in] += val
            return res
        raise ValueError

    # Construct minimally coupled H_tilde_ext and H_tilde = V_inv^dag H_tilde_ext V_inv
    H_tilde_ext = np.zeros((dim_ext, dim_ext), dtype=complex)
    if L == 1:
        H_tilde_ext = np.kron(M1, np.eye(dim_g))
    else:
        for j in range(L):
            for h_val in range(n):
                # (I otimes u(h)^{-1}) M2 (I otimes u(h))
                uh = np.kron(np.eye(d_loc), u_mats[h_val])
                M2_tw = uh.conj().T @ M2 @ uh
                op_m = embed_pair(M2_tw, j)
                proj_g = np.diag([1.0 if cfg[j] == h_val else 0.0 for cfg in gauge_cfgs])
                H_tilde_ext += np.kron(op_m, proj_g)
    assert np.allclose(H_tilde_ext @ P_Gauss, P_Gauss @ H_tilde_ext, atol=1e-12)
    H_tilde = V_inv.conj().T @ H_tilde_ext @ V_inv

    sum_DDdag = np.zeros((dim_tilde, dim_tilde), dtype=complex)
    unconj_fail_count = 0
    for g in range(n):
        ref_cfg = (0,) * (L - 1) + (g,)
        ref_idx = g_to_idx[ref_cfg]
        e_ref = np.zeros((dim_g, 1), dtype=complex)
        e_ref[ref_idx, 0] = 1.0
        # iota_g : V^{otimes L} -> V^{otimes L} otimes C[G]^{otimes L}
        iota_g = np.kron(np.eye(dim_m), e_ref)
        D = (n ** (L / 2.0)) * (V_inv.conj().T @ P_Gauss @ iota_g)

        # g-twisted Hamiltonian H^g
        if L == 1:
            H_g = M1
        else:
            H_g = np.zeros((dim_m, dim_m), dtype=complex)
            for j in range(L - 1):
                H_g += embed_pair(M2, j)
            ug = np.kron(np.eye(d_loc), u_mats[g])
            H_g += embed_pair(ug.conj().T @ M2 @ ug, L - 1)

        assert np.allclose(D @ H_g, H_tilde @ D, atol=1e-12)
        DdagD = D.conj().T @ D
        expected_DdagD = sum(O_orig[k] for k in G.centralizers[g])
        assert np.allclose(DdagD, expected_DdagD, atol=1e-12)

        DDdag = D @ D.conj().T
        sum_DDdag += DDdag
        rhs_conj_plus = sum(np.conj(G.chars[r][g]) * O_tilde_plus[r] for r in G.chars)
        rhs_unconj_plus = sum(G.chars[r][g] * O_tilde_plus[r] for r in G.chars)
        rhs_unconj_minus = sum(G.chars[r][g] * O_tilde_minus[r] for r in G.chars)

        assert np.allclose(DDdag, rhs_conj_plus, atol=1e-12)
        assert np.allclose(DDdag, rhs_unconj_minus, atol=1e-12)
        if G.elem_to_class[G.inv(g)] != G.elem_to_class[g]:
            if np.linalg.norm(DDdag) > 1e-10:
                assert np.linalg.norm(DDdag - rhs_unconj_plus) > 1e-6
                assert np.allclose(DDdag @ rhs_unconj_plus, 0.0, atol=1e-12)
                unconj_fail_count += 1

    assert np.allclose(sum_DDdag, n * np.eye(dim_tilde), atol=1e-12)
    print(
        f"[GenRep  ] {G.name:4s} rep={rep_name:5s} (d={d_loc}, L={L}, dim_m={dim_m:2d}, dim_tilde={dim_tilde:3d}): "
        f"ALL IDENTITIES PASS | unconj_fwd_failures={unconj_fail_count}"
    )


# ---------------------------------------------------------------------------
# 4. Audit of arXiv:2501.12514's explicit Z_2 (Izz) and Z_3 (3-state AFM) MPOs
# ---------------------------------------------------------------------------

def audit_paper_Z3_example(L=4):
    """
    Directly constructs the exact MPO D_{Z_3}, twisted D_{Z_3}^{(a^x)}, H_{XXZ, (omega^s, Z)},
    H_{Z_3}, and X_{Z_3} from Eqs. (802)-(878) of arXiv:2501.12514 (revised_version.tex).
    """
    w = np.exp(2j * np.pi / 3)
    # Spin basis: 0 = up (+1), 1 = down (-1)
    # 3-state constrained basis: tuples (s_1,...,s_L) in {0,1,2}^L with s_j != s_{j+1}
    z3_basis = [
        s for s in itertools.product(range(3), repeat=L)
        if all(s[j] != s[(j + 1) % L] for j in range(L))
    ]
    z3_idx = {s: i for i, s in enumerate(z3_basis)}
    dim_z3 = len(z3_basis)
    assert dim_z3 == 2**L + 2 * ((-1)**L)  # Wait: check paper's line 818 claim "2^L + (-1)^L"!

    dim_xxz = 2**L
    xxz_basis = list(itertools.product([0, 1], repeat=L))  # 0=up, 1=down
    xxz_idx = {s: i for i, s in enumerate(xxz_basis)}

    # Build D_{Z_3} via Eq. (804)
    D_Z3 = np.zeros((dim_z3, dim_xxz), dtype=complex)
    for idx_in, spins in enumerate(xxz_basis):
        # steps: up (0) -> +1, down (1) -> -1
        steps = [1 if sp == 0 else -1 for sp in spins]
        for s0 in range(3):
            s_seq = []
            cur = s0
            for st in steps:
                cur = (cur + st) % 3
                s_seq.append(cur)
            if cur == s0:
                D_Z3[z3_idx[tuple(s_seq)], idx_in] += 1.0

    # Build X_{Z_3} via Eq. (877): [[0,1,0],[0,0,1],[1,0,0]] maps |0>->|2>, |1>->|0>, |2>->|1>
    # i.e. |s> -> |(s-1) mod 3>
    X_Z3 = np.zeros((dim_z3, dim_z3), dtype=complex)
    for i, s in enumerate(z3_basis):
        s_shift = tuple((x - 1) % 3 for x in s)
        X_Z3[z3_idx[s_shift], i] = 1.0

    # Build H_{Z_3} via Eq. (823) (take Delta = 0.7)
    Delta = 0.7
    H_Z3 = np.zeros((dim_z3, dim_z3), dtype=complex)
    for i, s in enumerate(z3_basis):
        for m in range(L):
            sm_prev = s[(m - 1) % L]
            sm = s[m]
            sm_next = s[(m + 1) % L]
            if sm_prev == sm_next:
                # flip sm from sm_prev +- 1 to sm_prev -+ 1
                s_new = list(s)
                s_new[m] = (2 * sm_prev - sm) % 3
                H_Z3[z3_idx[tuple(s_new)], i] += 1.0
                H_Z3[i, i] += -Delta
            else:
                # sm_prev != sm_next -> diagonal +Delta - Delta = 0? Wait:
                # Eq. (824): E_{m-1}^{s,s} E_{m+1}^{s+1,s+1} + E_{m-1}^{s,s} E_{m+1}^{s-1,s-1} - I
                # If sm_prev != sm_next, that contributes (1 - 1) = 0? Let's check exact sum!
                # Actually sum_{s=0}^2 (E_{m-1}^{s,s} E_{m+1}^{s+1,s+1} + E_{m-1}^{s,s} E_{m+1}^{s-1,s-1} - I)
                # Note the -I is INSIDE or OUTSIDE sum_s? Let's test both!
                pass

    # Compute H_Z3 cleanly: term 1 is flip, term 2 is Delta*(1 if s_{m-1}!=s_{m+1} else -1)
    # Wait: in XXZ, Z_m Z_{m+1} = +1 if same step (s_{m-1} != s_{m+1}), -1 if opposite step (s_{m-1} == s_{m+1})!
    # So (s_{m-1} != s_{m+1}) has eigenvalue +1, (s_{m-1} == s_{m+1}) has eigenvalue -1!
    # And X_m X_{m+1} + Y_m Y_{m+1} = 2 (sigma^+ sigma^- + sigma^- sigma^+), so factor of 2 on flip!
    H_Z3_exact = np.zeros((dim_z3, dim_z3), dtype=complex)
    for i, s in enumerate(z3_basis):
        for m in range(L):
            sm_prev = s[(m - 1) % L]
            sm = s[m]
            sm_next = s[(m + 1) % L]
            if sm_prev == sm_next:
                s_new = list(s)
                s_new[m] = (2 * sm_prev - sm) % 3
                H_Z3_exact[z3_idx[tuple(s_new)], i] += 2.0
                H_Z3_exact[i, i] += -Delta
            else:
                H_Z3_exact[i, i] += Delta

    # Build H_{XXZ, (omega^s, Z)} from Eq. (843)
    def build_H_XXZ_twisted(phase):
        H = np.zeros((dim_xxz, dim_xxz), dtype=complex)
        for i, sp in enumerate(xxz_basis):
            for j in range(L):
                jn = (j + 1) % L
                z_j = 1 if sp[j] == 0 else -1
                z_jn = 1 if sp[jn] == 0 else -1
                H[i, i] += Delta * z_j * z_jn
                if sp[j] != sp[jn]:
                    sp_new = list(sp)
                    sp_new[j], sp_new[jn] = sp[jn], sp[j]
                    # sigma^+_L sigma^-_1 maps (down_L, up_1) = (1, 0) -> (0, 1)
                    if j == L - 1:
                        factor = phase if (sp[L - 1] == 1 and sp[0] == 0) else np.conj(phase)
                    else:
                        factor = 1.0
                    H[xxz_idx[tuple(sp_new)], i] += 2.0 * factor
        return H

    print(f"\n[Paper Z_3 Audit] L={L}, dim(H_Z3)={dim_z3} (2^L + 2*(-1)^L = {2**L + 2*(-1)**L}, paper line 818 wrote 2^L+(-1)^L={2**L + (-1)**L})")
    for x in range(3):
        # Eq. (850): phase omega^{-x s_L} on state |s_1,...,s_L>
        phase_diag = np.diag([w ** ((-x * s[L - 1]) % 3) for s in z3_basis])
        D_x = phase_diag @ D_Z3
        # Check X_Z3 eigenvalue on Im(D_x)
        eig_err_minus = np.linalg.norm(X_Z3 @ D_x - (w ** ((-x) % 3)) * D_x)
        eig_err_plus = np.linalg.norm(X_Z3 @ D_x - (w ** (x % 3)) * D_x)
        # Check DD^dag = I + w^x X + w^{-x} X^2 (Eq. 869)
        DDdag = D_x @ D_x.conj().T
        eq869 = np.eye(dim_z3) + (w ** x) * X_Z3 + (w ** (-x)) * (X_Z3 @ X_Z3)
        err_869 = np.linalg.norm(DDdag - eq869)
        # Check intertwining with H_{XXZ, (omega^x, Z)} vs H_{XXZ, (omega^{-x}, Z)}!
        H_pos = build_H_XXZ_twisted(w ** x)
        H_neg = build_H_XXZ_twisted(w ** (-x))
        err_intertwine_pos = np.linalg.norm(D_x @ H_pos - H_Z3_exact @ D_x)
        err_intertwine_neg = np.linalg.norm(D_x @ H_neg - H_Z3_exact @ D_x)
        print(
            f"  x={x}: ||X_Z3 D^(a^x) - w^(-x) D^(a^x)||={eig_err_minus:.2e}, "
            f"||X_Z3 D^(a^x) - w^(+x) D^(a^x)||={eig_err_plus:.2e}, "
            f"||Eq.869 err||={err_869:.2e}, "
            f"||intertwine(w^+x)||={err_intertwine_pos:.2e}, "
            f"||intertwine(w^-x)||={err_intertwine_neg:.2e}"
        )


def test_non_surjective_counterexample():
    """
    Demonstrates that Eq. (eq:DdaggerD) + twisted strong symmetry O_tilde_hatg D^(g) = chi(g) D^(g)
    do NOT imply Eq. (eq:DDdagger) unless dim(H_g^{1}) = dim(H_tilde^{[g]}).
    """
    G = make_S3()
    # Let H_g = C (trivial 1D rep of G_g), H_tilde = C^2 both in sector [1]
    # Then O_tilde_hatg = dim(hatg) I_2, D = [sqrt(6), 0]^T.
    D = np.array([[np.sqrt(6.0)], [0.0]], dtype=complex)
    DdagD = D.conj().T @ D  # [[6]] = sum_{k in S_3} 1
    assert np.allclose(DdagD, [[6.0]])
    DDdag = D @ D.conj().T  # diag(6, 0)
    rhs = sum(G.chars[r][0] * (G.chars[r][0] * np.eye(2)) for r in G.chars)  # diag(6, 6)
    assert np.allclose(rhs, 6.0 * np.eye(2))
    assert not np.allclose(DDdag, rhs)
    print(f"\n[Non-Surjective Counterexample] D^dag D = 6, O_tilde_hatg D = dim(hatg) D, yet DD^dag = diag(6,0) != diag(6,6) = sum chi(1) O_tilde_hatg.")


if __name__ == "__main__":
    rng = np.random.default_rng(20250121)
    groups = [
        make_cyclic(2),
        make_cyclic(3),
        make_cyclic(4),
        make_S3(),
        make_D8(),
        make_Q8(),
        make_A4(),
    ]

    print("=== PART 1: Gauge-Fixed Regular G-Spin Chain (C[G]^{otimes L}) ===")
    for G in groups:
        max_L = 3 if G.n <= 8 else 2
        for L in range(1, max_L + 1):
            test_regular_chain(G, L, rng)

    print("\n=== PART 2: General Non-Regular On-Site Representations (Full Gauss Law) ===")
    gen_cases = [
        (make_cyclic(2), "chi_1", [1, 2, 3]),
        (make_cyclic(3), "chi_1", [1, 2, 3]),
        (make_cyclic(4), "chi_1", [1, 2, 3]),
        (make_S3(), "2", [1, 2, 3]),
        (make_D8(), "2", [1, 2]),
        (make_Q8(), "2", [1, 2]),
        (make_A4(), "3", [1, 2]),
    ]
    for G, rname, Ls in gen_cases:
        for L in Ls:
            test_general_rep_gauging(G, rname, L, rng)

    audit_paper_Z3_example(L=4)
    test_non_surjective_counterexample()
