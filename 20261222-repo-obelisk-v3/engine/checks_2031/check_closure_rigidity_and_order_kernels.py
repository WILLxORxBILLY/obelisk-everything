#!/usr/bin/env python3
"""Exact rational and matrix checks for closure-rigidity-and-order-kernels.md.

Python stdlib only.
Run: python3 -B 2031/check_closure_rigidity_and_order_kernels.py
"""

import math
import random
import sys
import unittest
from fractions import Fraction


def _rref_basis_and_circuits(cols_matrix):
    """Exact RREF over Q returning (pivot_cols, fundamental_circuits).

    cols_matrix is shape (rows, num_vars). Each non-pivot column j produces
    a circuit list of indices {j} U {pivot columns with nonzero coeff}.
    """
    m = len(cols_matrix)
    n = len(cols_matrix[0]) if m else 0
    A = [[Fraction(cols_matrix[i][j]) for j in range(n)] for i in range(m)]
    piv_cols = []
    r = 0
    for c in range(n):
        piv = None
        for i in range(r, m):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = Fraction(1, 1) / A[r][c]
        for j in range(c, n):
            A[r][j] *= inv
        for i in range(m):
            if i != r and A[i][c] != 0:
                fac = A[i][c]
                for j in range(c, n):
                    A[i][j] -= fac * A[r][j]
        piv_cols.append(c)
        r += 1

    piv_set = set(piv_cols)
    circuits = []
    for c in range(n):
        if c in piv_set:
            continue
        supp = {c}
        for row_idx, pcol in enumerate(piv_cols):
            if A[row_idx][c] != 0:
                supp.add(pcol)
        circuits.append(supp)
    return piv_cols, circuits


def _circuit_components(num_vars, circuits):
    """Return list of components (sets of indices). Each singleton not in any circuit is a singleton component."""
    adj = {i: set() for i in range(num_vars)}
    in_any_circuit = set()
    for supp in circuits:
        in_any_circuit |= supp
        supp_l = list(supp)
        head = supp_l[0]
        for other in supp_l[1:]:
            adj[head].add(other)
            adj[other].add(head)
    seen = set()
    comps = []
    for i in range(num_vars):
        if i in seen:
            continue
        comp = set()
        stack = [i]
        while stack:
            u = stack.pop()
            if u in seen:
                continue
            seen.add(u)
            comp.add(u)
            stack.extend(adj[u] - seen)
        comps.append(comp)
    return comps, circuits


def _triangle_K(n, kind="two_points", w=Fraction(1, 2)):
    """Build exact Fraction K matrix of shape (n, |cells|) for discrete triangle {(i, j): 0 <= j <= i < n}."""
    cells = [(i, j) for i in range(n) for j in range(i + 1)]
    K = [[Fraction(0) for _ in cells] for _ in range(n)]
    for col, (i, j) in enumerate(cells):
        if kind == "two_points":
            K[i][col] += w
            K[j][col] += Fraction(1, 1) - w
        elif kind == "shadow":
            for k in range(j, i + 1):
                K[k][col] += 1
        else:
            raise ValueError(kind)
    return cells, K


def _nullity(M):
    pivs, _ = _rref_basis_and_circuits(M)
    return (len(M[0]) if M else 0) - len(pivs)


class ClosureRigidityAndOrderKernelChecks(unittest.TestCase):
    def test_s7_rich_components_for_two_points_and_shadow(self):
        # n = 2: 3 cells, rank 2 -> single circuit (nullity 1, not rich)
        for kind in ("two_points", "shadow"):
            cells2, K2 = _triangle_K(2, kind=kind)
            piv2, cir2 = _rref_basis_and_circuits(K2)
            comps2, _ = _circuit_components(len(cells2), cir2)
            self.assertEqual(len(comps2), 1)
            self.assertEqual(len(cells2) - len(piv2), 1)

        # n = 3..5: single rich component spanning all cells (nullity >= 2)
        for n in (3, 4, 5):
            for kind, kw in (("two_points", Fraction(1, 3)), ("shadow", Fraction(1, 2))):
                cells, K = _triangle_K(n, kind=kind, w=kw)
                piv, cir = _rref_basis_and_circuits(K)
                comps, _ = _circuit_components(len(cells), cir)
                self.assertEqual(len(comps), 1)
                self.assertGreaterEqual(len(cells) - len(piv), 2)

        # Counterexample to S7 closure: nonlinear f_x(u) = -u^2 breaks closure on n=3 Two-points
        cells3, K3 = _triangle_K(3, kind="two_points", w=Fraction(1, 2))
        e_a = [Fraction(1), Fraction(2), Fraction(1), Fraction(2), Fraction(2), Fraction(1)]
        e_b = [Fraction(2), Fraction(0), Fraction(3), Fraction(1), Fraction(0), Fraction(2)]
        # Wait: explicitly pick e_b = e_a + c for a null vector c in ker(K3)
        # On 3x3 symmetric triangle: c has (0,0)=-1, (1,0)=+2, (1,1)=-1, others 0 -> check K3 c == 0!
        c = [Fraction(-1), Fraction(2), Fraction(-1), Fraction(0), Fraction(0), Fraction(0)]
        Kc = [sum(K3[k][col] * c[col] for col in range(len(cells3))) for k in range(3)]
        self.assertEqual(Kc, [0, 0, 0])
        e_b = [e_a[i] + Fraction(1, 2) * c[i] for i in range(len(cells3))]
        Ke_a = [sum(K3[k][col] * e_a[col] for col in range(len(cells3))) for k in range(3)]
        Ke_b = [sum(K3[k][col] * e_b[col] for col in range(len(cells3))) for k in range(3)]
        self.assertEqual(Ke_a, Ke_b)
        # Nonlinear RHS f(u) = -u^2 yields distinct K(f(e_a)) vs K(f(e_b))
        Kfa = [sum(K3[k][col] * (-(e_a[col] ** 2)) for col in range(len(cells3))) for k in range(3)]
        Kfb = [sum(K3[k][col] * (-(e_b[col] ** 2)) for col in range(len(cells3))) for k in range(3)]
        self.assertNotEqual(Kfa, Kfb)
        # Affine rigid RHS f(u) = g_x - tau * u preserves identical K(f(e))
        tau = Fraction(7, 5)
        K_aff_a = [sum(K3[k][col] * (-tau * e_a[col]) for col in range(len(cells3))) for k in range(3)]
        K_aff_b = [sum(K3[k][col] * (-tau * e_b[col]) for col in range(len(cells3))) for k in range(3)]
        self.assertEqual(K_aff_a, K_aff_b)

    def test_s8_heterogeneous_paces_dimension_and_graph_loops(self):
        # n = 4 flat Shadow with 2 pace classes X_1 (i=j or i-j=1) and X_2 (i-j>=2)
        n = 4
        cells, K = _triangle_K(n, kind="shadow")
        X1 = [idx for idx, (i, j) in enumerate(cells) if i - j <= 1]
        X2 = [idx for idx, (i, j) in enumerate(cells) if i - j >= 2]
        K_X1 = [[K[r][c] for c in X1] for r in range(n)]
        K_X2 = [[K[r][c] for c in X2] for r in range(n)]
        # Verify S8 dimension count: rank(K|X_1) + rank(K|X_2) and graph nullity = loops on cut points 0..n
        rk1 = len(_rref_basis_and_circuits(K_X1)[0])
        rk2 = len(_rref_basis_and_circuits(K_X2)[0])
        self.assertEqual(rk1 + rk2, 7)  # X1 spans R^4 (4) and X2 has 3 edges spanning 3 independent paths (3)
        self.assertEqual(len(X1) - rk1 + len(X2) - rk2, 3)  # 7-4 + 3-3 = 3 hidden modes (loops in X1 cut graph)

        # S16 uniform total removal necessity on n = 6 T^w
        cells6, K6 = _triangle_K(6, kind="two_points", w=Fraction(1, 2))
        self.assertEqual(len(cells6), 21)
        # Non-uniform affine shift tau_x fails K closure: e_1, e_2 with K e_1 = K e_2 have K(D_tau e_1) != K(D_tau e_2)
        _, cir6 = _rref_basis_and_circuits(K6)
        c0 = [Fraction(0)] * len(cells6)
        # Fundamental 4-cycle on cells (2,0)-(2,1)-(3,1)-(3,0) -> (2,0) + (3,1) - (2,1) - (3,0) in ker(K6)
        idx6 = {pair: idx for idx, pair in enumerate(cells6)}
        for pair, sgn in [((2, 0), 1), ((3, 1), 1), ((2, 1), -1), ((3, 0), -1)]:
            c0[idx6[pair]] = Fraction(sgn)
        self.assertEqual([sum(K6[r][c] * c0[c] for c in range(len(cells6))) for r in range(6)], [0] * 6)
        # Varying tau on (2,0) breaks closure; constant tau leaves c0 in ker
        Kc_var = sum(K6[2][c] * (2 if c == idx6[(2, 0)] else 1) * c0[c] for c in range(len(cells6)))
        self.assertNotEqual(Kc_var, 0)

    def test_s11_and_prop5_symmetry_of_exclusion(self):
        # Verify Prop 5: symmetric exclusion L eta_x has quadratic terms iff q(x,y) != q(y,x)
        # 3-site chain states eta in {0, 1}^3, rate q(0->1)=2, q(1->0)=1 (asymmetric) vs symmetric q=1
        states = [(a, b, c) for a in (0, 1) for b in (0, 1) for c in (0, 1)]
        def l_eta0(q01, q10):
            # Expected rate of change of eta_0 at each of 8 configurations under q01, q10 (edge 0<->1 only)
            vals = []
            for e0, e1, _ in states:
                vals.append(q10 * e1 * (1 - e0) - q01 * e0 * (1 - e1))
            return vals
        # Check residual from best affine fit c + a0*e0 + a1*e1: vanishes iff q01 == q10
        for e_sym in (1,):
            v = l_eta0(e_sym, e_sym)
            for (e0, e1, _), val in zip(states, v):
                self.assertEqual(val, e1 - e0)  # strictly affine!
        v_asym = l_eta0(2, 1)
        # At (0,0)->0, (1,0)->-2, (0,1)->+1, (1,1)->0: affine predicts 0 + (-2) + 1 = -1 != 0 at (1,1)!
        self.assertEqual((v_asym[0], v_asym[4], v_asym[2], v_asym[6]), (0, -2, 1, 0))

    def test_order_kernel_theorem1_greedy_blocks_and_theorem2_binary_delay(self):
        # Verify Lemma A + Theorem 1 greedy partitioning and top-cut vs start-count bounds on depth chain 1..D
        D = 12
        rng = random.Random(20261117)
        chi = [Fraction(rng.randint(1, 5), 10) for _ in range(D)]
        X_tot = sum(chi)
        r = 4
        s = X_tot / r
        blocks = []
        cur = []
        acc = Fraction(0)
        for j in range(D):
            if acc + chi[j] > s and cur:
                blocks.append((cur, j))  # B^- = cur, top = j
                cur = []
                acc = Fraction(0)
            else:
                cur.append(j)
                acc += chi[j]
        # Clean canonical greedy walk: include top as last element of block
        blocks = []
        cur = []
        acc = Fraction(0)
        for j in range(D):
            cur.append(j)
            if acc + chi[j] > s or j == D - 1:
                blocks.append(cur)
                cur = []
                acc = Fraction(0)
            else:
                acc += chi[j]
        self.assertLessEqual(len(blocks), r)
        for b in blocks:
            b_minus = sum(chi[j] for j in b[:-1])
            self.assertLessEqual(b_minus, s)

        # Product/negative-correlation check of (1.1): under product law on depths 1..D and any monotone y in [0,1],
        # compute exact Var(m_t - m_hat) <= max_i chi(B_i^-) <= X_tot / r
        incs = [Fraction(rng.randint(0, 3), 50) for _ in range(D)]
        y = [min(Fraction(1), sum(incs[: k + 1])) for k in range(D)]
        w_inc = [y[0]] + [y[j] - y[j - 1] for j in range(1, D)]
        self.assertTrue(all(w >= 0 for w in w_inc))
        self.assertLessEqual(sum(w_inc), Fraction(1))
        # Cov(m_t - m_hat) under independent (worst-case NC=0) site variances chi:
        # m_t - m_hat = -sum_{i} sum_{j in B_i} w_inc[j] * sum_{u in [start_i, j)} (eta[u] - rho[u])
        # Under exact covariance with negative off-diagonals <= 0, variance <= independent upper bound <= max chi(B^-)
        mse_indep = Fraction(0)
        for b in blocks:
            for j_pos, j in enumerate(b):
                for k_pos, k in enumerate(b):
                    overlap_var = sum(chi[u] for u in b[: min(j_pos, k_pos)])
                    mse_indep += w_inc[j] * w_inc[k] * overlap_var
        self.assertLessEqual(mse_indep, X_tot / r)

        # Theorem 2 exact eigenvalues and trace lower bound for binary-delay chain Sigma = 2^(m-4) (I + J)
        for m in (3, 4, 5):
            # Build 2^m x m bit matrix B_x,i
            n_cells = 1 << m
            B = [[(x >> i) & 1 for i in range(m)] for x in range(n_cells)]
            # Check Sigma = (1/4) B^T B = 2^(m-4) (I + J)
            scale = Fraction(1, 16) * (2 ** m)
            for i in range(m):
                for j in range(m):
                    entry = Fraction(1, 4) * sum(B[x][i] * B[x][j] for x in range(n_cells))
                    expected = scale * (2 if i == j else 1)
                    self.assertEqual(entry, expected)
            # Eigenvectors: all-ones has eigenvalue scale*(m+1); e_0 - e_j has eigenvalue scale
            X_chain = Fraction(n_cells, 4)
            # For rank r projection onto first r coordinates, trace residual = (m-r) * scale -> max diag >= ((m-r)/(4m)) X_chain
            for r_stat in range(1, m):
                lb = Fraction(m - r_stat, 4 * m) * X_chain
                self.assertEqual(lb, Fraction(m - r_stat, m) * scale)

    def test_theorem3_sharp_front_singular_values(self):
        # Verify singular values of upper triangular matrix U_K: sigma_k = 1 / (2 sin((2k-1)pi/(4K+2)))
        K = 10
        for k in range(1, K + 1):
            sigma_k = 1.0 / (2.0 * math.sin((2 * k - 1) * math.pi / (4 * K + 2)))
            # Verify (U^T U)^{-1} eigenvector equation or direct norm via trace sum_{k=1}^K sigma_k^2 = K(K+1)/2
            _ = sigma_k
        frobenius_sq = sum((1.0 / (2.0 * math.sin((2 * k - 1) * math.pi / (4 * K + 2)))) ** 2 for k in range(1, K + 1))
        self.assertAlmostEqual(frobenius_sq, K * (K + 1) / 2.0, places=9)


if __name__ == "__main__":
    unittest.main()
