#!/usr/bin/env python3
"""Exact rational and numerical checks for cell-density-contrasts-and-acquisition.md.

Python stdlib + obelisk_canon only.
Run: python3 -B 2031/check_cell_density_contrasts.py

These finite-model checks verify the algebraic, rank, invariance, and
information identities in cell-density-contrasts-and-acquisition.md.
"""

import cmath
import itertools
import math
import random
import sys
import unittest
from fractions import Fraction
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "math" / "py"))

from obelisk_canon.canon_model import (  # noqa: E402
    Point,
    is_cell,
    radial_setpoint,
    vertical_setpoint,
)


def _rank_exact(matrix):
    """Exact Gaussian elimination rank over Q (list of lists of Fraction)."""
    m = [[Fraction(v) for v in row] for row in matrix]
    if not m or not m[0]:
        return 0
    rows, cols = len(m), len(m[0])
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if m[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        pv = m[r][c]
        for i in range(rows):
            if i != r and m[i][c] != 0:
                fac = m[i][c] / pv
                row_r = m[r]
                row_i = m[i]
                for k in range(c, cols):
                    row_i[k] -= fac * row_r[k]
        r += 1
    return r


def _det2(m):
    return m[0][0] * m[1][1] - m[0][1] * m[1][0]


def _entropy_bits(probs):
    return -sum(p * math.log2(p) for p in probs if p > 0.0)


def _kl_bits(p_list, q_list):
    tot = 0.0
    for p, q in zip(p_list, q_list):
        if p > 0.0:
            tot += p * math.log2(p / q)
    return tot


def _js_bits(p_list, q_list):
    m = [0.5 * (p + q) for p, q in zip(p_list, q_list)]
    return 0.5 * _kl_bits(p_list, m) + 0.5 * _kl_bits(q_list, m)


class CellDensityContrastsChecks(unittest.TestCase):
    def test_v1_canonical_pairing_and_jacobian_weight(self):
        # Independent check matching obelisk_canon setpoint definitions + Jacobian 1 - b
        rng = random.Random(20261116)
        checked = 0
        max_b_err = 0.0
        wrong_max_err = 0.0
        while checked < 250:
            r0 = rng.random()
            h0 = rng.random() * 0.999
            if 1.0 - h0 <= r0 <= 1.0:
                # Numerical bisection matching vertical_setpoint on cone boundary r = 1 - h'
                lo, hi = 0.0, h0
                for _ in range(80):
                    mid = 0.5 * (lo + hi)
                    if r0 < 1.0 - mid:
                        lo = mid
                    else:
                        hi = mid
                b_num = 0.5 * (lo + hi)
                pt = Point(Fraction(round(r0 * 10**9), 10**9), 0.5, Fraction(round(h0 * 10**9), 10**9))
                if 1 - pt.h < pt.r <= 1:
                    self.assertTrue(is_cell(pt))
                    self.assertEqual(radial_setpoint(pt).h, pt.h)
                    self.assertEqual(vertical_setpoint(pt).h, 1 - pt.r)
                max_b_err = max(max_b_err, abs(b_num - (1.0 - r0)))
                wrong_max_err = max(wrong_max_err, abs(b_num - r0))
                checked += 1
        self.assertLess(max_b_err, 1e-12)
        self.assertGreater(wrong_max_err, 0.1)

        # Pullback Jacobian r dr dh -> |det d(r,h)/d(a,b)| * r = 1 - b
        eps = 1e-5
        mixed_of = lambda f, x1, x2, e=1e-3: (
            f(x1 + e, x2 + e) - f(x1 + e, x2 - e) - f(x1 - e, x2 + e) + f(x1 - e, x2 - e)
        ) / (4.0 * e * e)

        def vol_weight(a, b):
            inv = lambda x, y: (1.0 - y, x)
            r1, h1 = inv(a + eps, b)
            r2, h2 = inv(a - eps, b)
            r3, h3 = inv(a, b + eps)
            r4, h4 = inv(a, b - eps)
            jm = [[(r1 - r2) / (2.0 * eps), (r3 - r4) / (2.0 * eps)],
                  [(h1 - h2) / (2.0 * eps), (h3 - h4) / (2.0 * eps)]]
            return inv(a, b)[0] * abs(_det2(jm))

        for _ in range(40):
            a = 0.3 + 0.6 * rng.random()
            b = 0.25 * rng.random()
            self.assertAlmostEqual(vol_weight(a, b), 1.0 - b, places=8)
            self.assertLess(abs(mixed_of(lambda u, v: math.log(vol_weight(u, v)), a, b)), 1e-4)
            self.assertAlmostEqual(mixed_of(lambda u, v: u * v, a, b), 1.0, places=6)

    def test_v2_gain_invariance_classes_and_canon_volume_shift(self):
        n = 9
        # 1) Strict off-boundary triangle b < a: 36 cells -> gauge 15 + mixed 21; arm-free -> 27
        strict_cells = [(i, j) for i in range(n) for j in range(n) if j < i]
        idx_s = {c: k for k, c in enumerate(strict_cells)}

        G_arm_s = [[Fraction(0) for _ in range(2 * n)] for _ in strict_cells]
        G_sym_s = [[Fraction(0) for _ in range(n)] for _ in strict_cells]
        for (i, j), k in idx_s.items():
            G_arm_s[k][i] = Fraction(1)
            G_arm_s[k][n + j] = Fraction(1)
            G_sym_s[k][i] += Fraction(1)
            G_sym_s[k][j] += Fraction(1)

        X_rows = []
        for i, m in itertools.combinations(range(n), 2):
            for j, l in itertools.combinations(range(n), 2):
                quad = [(m, l), (m, j), (i, l), (i, j)]
                if all(q in idx_s for q in quad):
                    row = [Fraction(0)] * len(strict_cells)
                    row[idx_s[(m, l)]] += 1
                    row[idx_s[(i, j)]] += 1
                    row[idx_s[(m, j)]] -= 1
                    row[idx_s[(i, l)]] -= 1
                    X_rows.append(row)

        arm_gauge_rank = _rank_exact(G_arm_s)
        sym_gauge_rank = _rank_exact(G_sym_s)
        mixed_rank = _rank_exact(X_rows)
        self.assertEqual(len(strict_cells), 36)
        self.assertEqual(arm_gauge_rank, 15)
        self.assertEqual(mixed_rank, 21)
        self.assertEqual(arm_gauge_rank + mixed_rank, len(strict_cells))
        self.assertEqual(sym_gauge_rank, 9)
        self.assertEqual(len(strict_cells) - sym_gauge_rank, 27)
        # Verify X_rows @ G_arm_s == 0
        for row in X_rows:
            for col in range(2 * n):
                dot = sum(row[k] * G_arm_s[k][col] for k in range(len(strict_cells)))
                self.assertEqual(dot, 0)

        # 2) Including diagonal b <= a: 45 cells -> gauge 17 + mixed 28; arm-free -> 36
        diag_cells = [(i, j) for i in range(n) for j in range(n) if j <= i]
        idx_d = {c: k for k, c in enumerate(diag_cells)}
        G_arm_d = [[Fraction(0) for _ in range(2 * n)] for _ in diag_cells]
        G_sym_d = [[Fraction(0) for _ in range(n)] for _ in diag_cells]
        for (i, j), k in idx_d.items():
            G_arm_d[k][i] = Fraction(1)
            G_arm_d[k][n + j] = Fraction(1)
            G_sym_d[k][i] += Fraction(1)
            G_sym_d[k][j] += Fraction(1)
        arm_d_rank = _rank_exact(G_arm_d)
        sym_d_rank = _rank_exact(G_sym_d)
        self.assertEqual(len(diag_cells), 45)
        self.assertEqual(arm_d_rank, 17)
        self.assertEqual(len(diag_cells) - arm_d_rank, 28)
        self.assertEqual(len(diag_cells) - sym_d_rank, 36)

        # 3) Multi-meridian angle-independent gain count: 6 heights, 4 meridians -> 60 strict cells
        nh, nmer = 6, 4
        cells_h = [(i, j) for i in range(nh) for j in range(nh) if j < i]
        self.assertEqual(len(cells_h) * nmer, 60)
        self.assertEqual(len(cells_h) * nmer - (2 * nh - 3), 51)
        self.assertEqual(len(cells_h) * nmer - nh, 54)
        self.assertEqual((len(cells_h) - (2 * nh - 3)) * nmer, 24)

        # 4) Crossed contrast separation and Canon volume (1 - b) shift
        xg = [0.1 + 0.1 * i for i in range(n)]
        K1 = {c: 1.0 for c in strict_cells}
        K2 = {c: math.exp(xg[c[0]]) for c in strict_cells}
        rng = random.Random(31116)
        ys = [0.3 + 2.7 * rng.random() for _ in range(n)]
        K2_sym = {c: ys[c[0]] * ys[c[1]] * K2[c] for c in strict_cells}

        def mixed_vec(K):
            lk = [math.log(K[c]) for c in strict_cells]
            return [sum(int(row[m]) * lk[m] for m in range(len(strict_cells))) for row in X_rows]

        crossed = lambda K: math.log(K[(4, 3)] * K[(2, 1)] / (K[(4, 2)] * K[(3, 1)]))
        self.assertLess(max(abs(a - b) for a, b in zip(mixed_vec(K1), mixed_vec(K2))), 1e-12)
        self.assertGreater(abs(crossed(K1) - crossed(K2)), 0.05)
        self.assertAlmostEqual(crossed(K2_sym), crossed(K2), places=12)

        # Multiplying by Canon volume weight (1 - x_b) preserves mixed differences, shifts crossed contrast
        heights4 = [0.2, 0.4, 0.6, 0.8]  # b_lo=0.2, b_mid=0.4, c=0.6, a=0.8
        K_canon = {c: (1.0 - xg[c[1]]) * K1[c] for c in strict_cells}
        self.assertLess(max(abs(a - b) for a, b in zip(mixed_vec(K1), mixed_vec(K_canon))), 1e-12)
        expected_shift = math.log((1.0 - xg[3]) * (1.0 - xg[1]) / ((1.0 - xg[2]) * (1.0 - xg[1])))
        self.assertAlmostEqual(crossed(K_canon) - crossed(K1), expected_shift, places=12)
        # Check exact example shift at heights (0.8, 0.6, 0.4, 0.2): log((1 - 0.4)/(1 - 0.6)) = log(1.5) ~ 0.405465
        shift_example = math.log(((1.0 - heights4[1]) * (1.0 - heights4[0])) / ((1.0 - heights4[2]) * (1.0 - heights4[0])))
        self.assertAlmostEqual(shift_example, math.log(0.6 / 0.4), places=12)
        self.assertAlmostEqual(shift_example, 0.4054651081081644, places=12)

    def test_v3_mutual_information_not_gain_invariant(self):
        rng = random.Random(20261116)
        P = [[rng.random() + 0.2 for _ in range(4)] for _ in range(4)]
        totP = sum(sum(row) for row in P)
        P = [[v / totP for v in row] for row in P]
        y1 = [0.3 + 2.7 * rng.random() for _ in range(4)]
        y2 = [0.3 + 2.7 * rng.random() for _ in range(4)]
        Q = [[y1[i] * P[i][j] * y2[j] for j in range(4)] for i in range(4)]
        totQ = sum(sum(row) for row in Q)
        Q = [[v / totQ for v in row] for row in Q]

        def mi(M):
            pa = [sum(M[i]) for i in range(4)]
            pb = [sum(M[i][j] for i in range(4)) for j in range(4)]
            return sum(
                M[i][j] * math.log(M[i][j] / (pa[i] * pb[j]))
                for i in range(4) for j in range(4)
            )

        def cross_ratios(M):
            return [
                math.log(M[i][j] * M[k][l] / (M[i][l] * M[k][j]))
                for i, k in itertools.combinations(range(4), 2)
                for j, l in itertools.combinations(range(4), 2)
            ]

        max_diff = max(abs(a - b) for a, b in zip(cross_ratios(P), cross_ratios(Q)))
        self.assertLess(max_diff, 1e-12)
        self.assertGreater(abs(mi(P) - mi(Q)), 1e-3)

    def test_v4_two_field_boundary_odds(self):
        rng = random.Random(77)
        n = 8
        tri = [(i, j) for i in range(n) for j in range(n) if j < i]
        pE = {c: 0.2 + 1.8 * rng.random() for c in tri}
        pI = {c: 0.2 + 1.8 * rng.random() for c in tri}
        gH = [0.3 + 2.7 * rng.random() for _ in range(n)]
        gV = [0.3 + 2.7 * rng.random() for _ in range(n)]
        lamE, lamI = 1.7, 0.6

        L_true = {c: math.log(pI[c] / pE[c]) for c in tri}

        def obs(gh, gv, lE, lI, exchange=True):
            if exchange:
                return {
                    c: math.log((lI * gv[c[0]] * gh[c[1]] * pI[c]) / (lE * gh[c[0]] * gv[c[1]] * pE[c]))
                    for c in tri
                }
            return {
                c: math.log((lI * gh[c[0]] * gv[c[1]] * pI[c]) / (lE * gh[c[0]] * gv[c[1]] * pE[c]))
                for c in tri
            }

        LA = obs(gH, gH, lamE, lamE)
        LB = obs(gH, gH, lamE, lamI)
        LC = obs(gH, gV, lamE, lamE)
        LC_noex = obs(gH, gV, lamE, lamE, exchange=False)
        LD = obs(gH, gV, lamE, lamI)

        worst = lambda gen: max(abs(x) for x in gen)
        c0 = tri[0]
        triples = [(i, j, k) for i in range(n) for j in range(n) for k in range(n) if i > j > k]
        quads = [
            (i, ip, j, jp)
            for i, ip in itertools.combinations(range(n), 2)
            for j, jp in itertools.combinations(range(n), 2)
            if ip > jp and i > j and ip > j and i > jp
        ]
        defect = lambda L, t: L[(t[0], t[1])] + L[(t[1], t[2])] - L[(t[0], t[2])]
        mixed2 = lambda L, q: L[(q[1], q[3])] - L[(q[1], q[2])] - L[(q[0], q[3])] + L[(q[0], q[2])]

        self.assertLess(worst(LA[c] - L_true[c] for c in tri), 1e-12)
        self.assertGreater(worst(LB[c] - L_true[c] for c in tri), 0.1)
        self.assertLess(worst((LB[c] - LB[c0]) - (L_true[c] - L_true[c0]) for c in tri), 1e-12)
        self.assertGreater(worst(LC[c] - L_true[c] for c in tri), 0.1)
        self.assertLess(worst(LC_noex[c] - L_true[c] for c in tri), 1e-12)
        self.assertLess(worst(defect(LC, t) - defect(L_true, t) for t in triples), 1e-12)
        self.assertAlmostEqual(
            worst(defect(LD, t) - defect(L_true, t) for t in triples),
            abs(math.log(lamI / lamE)),
            places=12,
        )
        t0 = triples[0]
        self.assertLess(worst((defect(LD, t) - defect(LD, t0)) - (defect(L_true, t) - defect(L_true, t0)) for t in triples), 1e-12)
        self.assertLess(worst(mixed2(LD, q) - mixed2(L_true, q) for q in quads), 1e-12)

    def test_v5_polynomial_rank_and_two_arm_identifiability(self):
        rng = random.Random(20261116)
        n = 14
        seen = set()
        xs = []
        while len(xs) < n:
            v = Fraction(rng.randint(1, 10**6 - 1), 10**6)
            if v not in seen:
                seen.add(v)
                xs.append(v)
        xs.sort()

        for k in range(1, 8):
            mat_sym = [[abs(u - w) ** k for w in xs] for u in xs]
            mat_ord = [[(u - w) ** k for w in xs] for u in xs]
            rs = _rank_exact(mat_sym)
            ro = _rank_exact(mat_ord)
            self.assertEqual(ro, k + 1)
            if k % 2 == 0:
                self.assertEqual(rs, k + 1)
            else:
                self.assertEqual(rs, n)

        # Two-arm routed paired-Poisson masks: exact quadratic log_empty & distinct pair-law moment
        n2 = 10
        xf = sorted(0.02 + 0.96 * rng.random() for _ in range(n2))
        Jo = [[rng.random() if j <= i else 0.0 for j in range(n2)] for i in range(n2)]
        sJ = sum(sum(row) for row in Jo)
        Jo = [[v / sJ for v in row] for row in Jo]
        lam = 2.3
        etaH = [0.2 + 0.7 * rng.random() for _ in range(n2)]
        etaV = [0.2 + 0.7 * rng.random() for _ in range(n2)]
        betH = [3.0 * rng.random() for _ in range(n2)]
        betV = [3.0 * rng.random() for _ in range(n2)]

        def log_empty_fn(J_m, lam_m, eH, eV, bH, bV, gh, gv):
            tot = 0.0
            for i in range(n2):
                tot += bH[i] * (-eH[i] * gh[i]) + bV[i] * (-eV[i] * gv[i])
                for j in range(n2):
                    miss = (1.0 - eH[i] * gh[i]) * (1.0 - eV[j] * gv[j])
                    tot += lam_m * J_m[i][j] * (miss - 1.0)
            return tot

        Kd = [[lam * Jo[i][j] * etaH[i] * etaV[j] for j in range(n2)] for i in range(n2)]
        zero = [0.0] * n2
        for k in range(1, 8):
            target = sum(Kd[i][j] * ((xf[i] - xf[j]) ** k) for i in range(n2) for j in range(n2))
            one = [(1.0 - x) ** k for x in xf]
            est_k3 = sum(
                math.comb(k, m) * ((-1) ** (k - m))
                * log_empty_fn(Jo, lam, etaH, etaV, betH, betV, [x ** m for x in xf], [x ** (k - m) for x in xf])
                for m in range(k + 1)
            )
            est_k3 -= ((-1) ** k) * log_empty_fn(Jo, lam, etaH, etaV, betH, betV, one, zero)
            est_k3 -= log_empty_fn(Jo, lam, etaH, etaV, betH, betV, zero, one)
            settings = {(tuple(x ** m for x in xf), tuple(x ** (k - m) for x in xf)) for m in range(k + 1)} | {
                (tuple(one), tuple(zero)),
                (tuple(zero), tuple(one)),
            }
            self.assertEqual(len(settings), k + 3)
            self.assertLess(abs(est_k3 - target), 1e-11 * max(1.0, abs(target)))

        # Second admissible model matching all two-arm settings with distinct J second moment
        yH = [0.9 + 0.1 * rng.random() for _ in range(n2)]
        zV = [0.9 + 0.1 * rng.random() for _ in range(n2)]
        etaH2 = [etaH[i] * yH[i] for i in range(n2)]
        etaV2 = [etaV[j] * zV[j] for j in range(n2)]
        J2_raw = [[Jo[i][j] / (yH[i] * zV[j]) for j in range(n2)] for i in range(n2)]
        S2 = sum(sum(row) for row in J2_raw)
        J2 = [[v / S2 for v in row] for row in J2_raw]
        lam2 = lam * S2
        rowSumJo = [sum(Jo[i]) for i in range(n2)]
        colSumJo = [sum(Jo[i][j] for i in range(n2)) for j in range(n2)]
        rowSumJ2 = [sum(J2[i]) for i in range(n2)]
        colSumJ2 = [sum(J2[i][j] for i in range(n2)) for j in range(n2)]
        betH2 = [etaH[i] * (lam * rowSumJo[i] + betH[i]) / etaH2[i] - lam2 * rowSumJ2[i] for i in range(n2)]
        betV2 = [etaV[j] * (lam * colSumJo[j] + betV[j]) / etaV2[j] - lam2 * colSumJ2[j] for j in range(n2)]
        self.assertTrue(all(v >= 0.0 for v in betH2 + betV2))
        for _ in range(250):
            gh = [rng.random() for _ in range(n2)]
            gv = [rng.random() for _ in range(n2)]
            d = abs(
                log_empty_fn(Jo, lam, etaH, etaV, betH, betV, gh, gv)
                - log_empty_fn(J2, lam2, etaH2, etaV2, betH2, betV2, gh, gv)
            )
            self.assertLess(d, 1e-12)
        m2_1 = sum(Jo[i][j] * ((xf[i] - xf[j]) ** 2) for i in range(n2) for j in range(n2))
        m2_2 = sum(J2[i][j] * ((xf[i] - xf[j]) ** 2) for i in range(n2) for j in range(n2))
        self.assertGreater(abs(m2_1 - m2_2), 1e-4)

    def test_v6_v8_v9_arcs_and_motion(self):
        # Exact analytical / discrete DFT checks for arc width w = 2*pi * m / M
        M = 72
        two_pi = 2.0 * math.pi

        def dft(seq):
            return [
                sum(seq[j] * cmath.exp(-1j * two_pi * k * j / M) for j in range(M))
                for k in range(M)
            ]

        # Half circle (36 bins = pi) annihilates every even nonzero Fourier harmonic k = 2, 4, 6
        half_mask = [1.0 if j < M // 2 else 0.0 for j in range(M)]
        ft_half = dft(half_mask)
        for k in (2, 4, 6):
            self.assertLess(abs(ft_half[k]), 1e-11)
        for k in (1, 3, 5):
            self.assertGreater(abs(ft_half[k]), 1.0)

        # Quarter circle (18 bins = pi/2) sees k = 2 and misses k = 4, 8
        quarter_mask = [1.0 if j < M // 4 else 0.0 for j in range(M)]
        ft_quarter = dft(quarter_mask)
        self.assertGreater(abs(ft_quarter[2]), 1.0)
        self.assertLess(abs(ft_quarter[4]), 1e-11)
        self.assertLess(abs(ft_quarter[8]), 1e-11)

        # Turned 100-degree arc (20 bins) cancels unknown g_arc and recovers c_2 / c_1
        dens = [
            1.0 + 0.4 * math.cos(two_pi * j / M - 0.7) + 0.25 * math.cos(2.0 * two_pi * j / M + 0.3)
            for j in range(M)
        ]
        tot_d = sum(dens)
        dens = [d / tot_d for d in dens]
        g_arc, w_bins = 0.63, 20
        reads = [g_arc * sum(dens[(j + s) % M] for j in range(w_bins)) for s in range(M)]
        ft_r = dft(reads)
        ft_d = dft(dens)
        mult = dft([1.0 if j < w_bins else 0.0 for j in range(M)])
        rec = [ft_r[k] / mult[k].conjugate() if abs(mult[k]) > 1e-10 else 0j for k in range(M)]
        self.assertLess(abs((rec[2] / rec[1]) - (ft_d[2] / ft_d[1])), 1e-11)

        # Moved detector pair (V9) preserves second moment identically up to constant scalar
        rng = random.Random(55)
        n = 7
        xs = [0.05 + 0.90 * i / (n - 1) for i in range(n)]
        J = [[0.0] * n for _ in range(n)]
        for i in range(n):
            for j in range(i + 1):
                v = rng.random() + 0.1
                J[i][j] = v
                J[j][i] = v
        sJ = sum(sum(row) for row in J)
        J = [[v / sJ for v in row] for row in J]
        K_probe = [[3.0 * 0.42 * 0.77 * J[i][j] for j in range(n)] for i in range(n)]
        m2_true = sum(J[i][j] * ((xs[i] - xs[j]) ** 2) for i in range(n) for j in range(n))
        m2_probe = sum(K_probe[i][j] * ((xs[i] - xs[j]) ** 2) for i in range(n) for j in range(n)) / sum(
            sum(row) for row in K_probe
        )
        self.assertAlmostEqual(m2_probe, m2_true, places=12)

    def test_v7_fold_entropy_js_and_profile_blindness(self):
        rng = random.Random(20261116)
        m = 32
        w = []
        for _ in range(m):
            row = [(rng.random() ** 3) * (1.7 if j < m else 1.0) for j in range(2 * m)]
            w.append(row)
        sW = sum(sum(row) for row in w)
        p = [v / sW for row in w for v in row]
        pT = [w[r][(j + m) % (2 * m)] / sW for r in range(m) for j in range(2 * m)]
        p_even = [0.5 * (a + b) for a, b in zip(p, pT)]
        js = _js_bits(p, pT)
        lhs = _entropy_bits(p)
        rhs = _entropy_bits(p_even) - js
        self.assertAlmostEqual(lhs, rhs, places=10)

        h_bit_given_fold = 0.0
        half_mass = 0.0
        for r in range(m):
            for j in range(m):
                a = w[r][j] / sW
                b = w[r][j + m] / sW
                half_mass += a
                f = a + b
                if f > 0.0:
                    if a > 0.0:
                        h_bit_given_fold -= a * math.log2(a / f)
                    if b > 0.0:
                        h_bit_given_fold -= b * math.log2(b / f)
        shortfall = 1.0 - h_bit_given_fold
        h_bit = -(half_mass * math.log2(half_mass) + (1.0 - half_mass) * math.log2(1.0 - half_mass))
        I_p = h_bit - h_bit_given_fold
        self.assertAlmostEqual(js, shortfall, places=10)
        self.assertGreater(abs(js - I_p), 1e-3)

        # Seam with atom breaks the identity (review-fold-in R7 analogue)
        p_seam = [0.506, 0.406, 0.088]  # half A, half B, fixed seam point
        pT_seam = [0.406, 0.506, 0.088]
        js_seam = _js_bits(p_seam, pT_seam)
        h_seam_fold = -(0.506 * math.log2(0.506 / 0.912) + 0.406 * math.log2(0.406 / 0.912))
        self.assertGreater(abs(js_seam - (1.0 - h_seam_fold)), 0.05)

        # Profile-preserving rearrangement changes JS (review-fold-in-2 Q6)
        q1 = [0.4, 0.4, 0.1, 0.1]
        q1T = [0.1, 0.1, 0.4, 0.4]
        q2 = [0.4, 0.1, 0.4, 0.1]
        q2T = [0.4, 0.1, 0.4, 0.1]
        self.assertAlmostEqual(_js_bits(q1, q1T), 0.2780719051126377, places=9)
        self.assertAlmostEqual(_js_bits(q2, q2T), 0.0, places=12)

    def test_v10_scale_gap_pickands_and_self_similarity(self):
        grid = [0.25 * i for i in range(16)]
        f_u = lambda u: math.sin(1.3 * u) + 0.4 * (u ** 2)
        logp = lambda sa, sb: f_u(sa - sb) + 0.7 * sa
        rng = random.Random(101)
        phi = [rng.gauss(0.0, 1.0) for _ in grid]
        psi = [rng.gauss(0.0, 1.0) for _ in grid]

        by_gap = {}
        for i in range(len(grid) - 1):
            for j in range(i):
                if j + 1 <= i:
                    c_val = (
                        logp(grid[i + 1], grid[j + 1])
                        - logp(grid[i + 1], grid[j])
                        - logp(grid[i], grid[j + 1])
                        + logp(grid[i], grid[j])
                    )
                    g_val = (
                        (logp(grid[i + 1], grid[j + 1]) + phi[i + 1] + psi[j + 1])
                        - (logp(grid[i + 1], grid[j]) + phi[i + 1] + psi[j])
                        - (logp(grid[i], grid[j + 1]) + phi[i] + psi[j + 1])
                        + (logp(grid[i], grid[j]) + phi[i] + psi[j])
                    )
                    self.assertAlmostEqual(c_val, g_val, places=12)
                    by_gap.setdefault(i - j, []).append(c_val)
        max_spread = max(max(vals) - min(vals) for vals in by_gap.values())
        self.assertLess(max_spread, 1e-12)

        # Pickands coordinate identity w = (1 - a) / ((1 - a) + (1 - b)) = 1 / (1 + e^u) <= 1/2
        for b in (0.0, 0.15, 0.4):
            for a in (b, b + 0.2, 0.85):
                if a < 1.0:
                    sa = -math.log(1.0 - a)
                    sb = -math.log(1.0 - b)
                    u = sa - sb
                    w = (1.0 - a) / ((1.0 - a) + (1.0 - b))
                    self.assertAlmostEqual(w, 1.0 / (1.0 + math.exp(u)), places=12)
                    self.assertLessEqual(w, 0.5 + 1e-15)


if __name__ == "__main__":
    unittest.main()
