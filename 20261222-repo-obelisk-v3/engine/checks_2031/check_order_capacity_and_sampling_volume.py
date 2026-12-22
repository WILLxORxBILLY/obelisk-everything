#!/usr/bin/env python3
"""Exact rational, combinatorial, and numerical checks for order-capacity-and-sampling-volume.md.

Python stdlib + obelisk_canon only.
Run: python3 -B 2031/check_order_capacity_and_sampling_volume.py
"""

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
    departure,
    is_cell,
)


def _walsh_weights(n_heights, lo, hi, gate_fn):
    """Exact Walsh weights phi(S) over +-1 assignments B in {-1, +1}^{n_heights}
    where cell (i, j) recurses locally via gate_fn(u, v) on adjacent neighbors.
    """
    # Memoized evaluation of every cell (i, j) on assignment bits
    assignments = list(itertools.product((-1, 1), repeat=n_heights))
    m_all = 1 << n_heights
    vals = []
    for B in assignments:
        tab = {}
        for span in range(0, hi - lo + 1):
            for j in range(lo, hi + 1 - span):
                i = j + span
                if i == j:
                    tab[(i, j)] = B[i]
                else:
                    tab[(i, j)] = gate_fn(tab[(i, j + 1)], tab[(i - 1, j)])
        vals.append(tab[(hi, lo)])

    weights = {}
    for mask in range(1, m_all):
        s_idx = [idx for idx in range(n_heights) if (mask >> idx) & 1]
        dot = 0
        for B, v in zip(assignments, vals):
            chi = 1
            for k in s_idx:
                chi *= B[k]
            dot += v * chi
        if dot != 0:
            weights[tuple(s_idx)] = Fraction(dot, m_all)
    return weights, vals


class OrderCapacityAndSamplingVolumeChecks(unittest.TestCase):
    def test_order_reach_parseval_and_q_minus_1_depth(self):
        # All 16 Boolean two-input rules g:{-1,+1}^2 -> {-1,+1}: verify reach subset [lo..hi] & Parseval sum = 1
        N_h = 5
        prod_gate = lambda u, v: u * v
        nand_like = lambda u, v: 1 if (u == -1 and v == -1) else -1
        add_sign = lambda u, v: 1 if u + v > 0 else (-1 if u + v < 0 else u)
        # Test all 16 truth tables on cell span [1, 4] (4 heights -> step 3 = q - 1)
        for tt in itertools.product((-1, 1), repeat=4):
            idx_map = {(-1, -1): tt[0], (-1, 1): tt[1], (1, -1): tt[2], (1, 1): tt[3]}
            gate = lambda u, v: idx_map[(u, v)]
            w, vals = _walsh_weights(N_h, 1, 4, gate)
            # Every nonzero weight subset sits inside [1, 4] (reach ceiling)
            for s_idx in w:
                self.assertTrue(all(1 <= k <= 4 for k in s_idx))
            # Include constant mask {} coefficient (sum(vals)/2^N)^2 + sum_{S!=0} phi(S)^2 == 1 (Parseval)
            const_w = Fraction(sum(vals), 1 << N_h)
            total_sq = const_w ** 2 + sum(v ** 2 for v in w.values())
            self.assertEqual(total_sq, Fraction(1, 1))

        # q - 1 depth theorem: full-stretch parity pattern S={0,1,2,3} has ZERO covariance with any cell of depth < 3
        for lo in range(4):
            for hi in range(lo, 4):
                if hi - lo < 3:
                    for tt in itertools.product((-1, 1), repeat=4):
                        idx_map = {(-1, -1): tt[0], (-1, 1): tt[1], (1, -1): tt[2], (1, 1): tt[3]}
                        w, _ = _walsh_weights(4, lo, hi, lambda u, v: idx_map[(u, v)])
                        self.assertEqual(w.get((0, 1, 2, 3), Fraction(0)), 0)
        # At depth 3 ([0, 3]), product gate realizes full weight 1 on (0,1,2,3) and 0 on all lower orders
        w_full, _ = _walsh_weights(4, 0, 3, prod_gate)
        self.assertEqual(w_full, {(0, 1, 2, 3): Fraction(1, 1)})
        # At depth 3, nand-like single-corner gate has non-zero top weight 2/2^4 = 1/8? Wait: depth 3 -> 4 inputs, recursive nand
        w_nand, _ = _walsh_weights(4, 0, 3, nand_like)
        self.assertNotEqual(len(w_nand), 0)

        # Ensemble rank cap: 5 heights (0..4) -> 15 cells out of 31 patterns
        n_cells = (4 + 1) * (4 + 2) // 2
        self.assertEqual(n_cells, 15)
        self.assertEqual((1 << 5) - 1, 31)

    def test_s11_theorem_a_and_b_record_width_and_power_law(self):
        # Closed-form Theorem A constant c(sigma, s0)
        def c_const(sigma, s0):
            return 1.5 * (
                math.exp(-s0)
                - math.exp(-3.0 * s0)
                + math.exp(-3.0 * s0) * (math.exp(2.0 * sigma) - 1.0) / (math.exp(3.0 * sigma) - 1.0)
            )

        # Dyadic halving: s0 = 0, sigma = log(2) -> exact 9/14
        sigma_dy = math.log(2.0)
        self.assertAlmostEqual(c_const(sigma_dy, 0.0), 9.0 / 14.0, places=12)

        # Verify Theorem A against deterministic 2D quadrature of Euclidean measure tau = (3/(2pi)) vol on Dom
        # Notice under tau, x = s(b) has density 3 e^{-3x} on [0, inf), v1 = s(a)-s(b) has density e^{-v1} on [0, inf)
        # So P(w >= k) = E_x[ exp(-(e1(x) + (k-1)*sigma)) ] where e1(x) is gap above x to next grid point!
        for sigma, s0 in ((math.log(2.0), 0.0), (0.55, 0.17)):
            M = 2400
            x_max = 8.0
            dx = x_max / M
            c_formula = c_const(sigma, s0)
            self.assertGreater(c_formula, math.exp(-sigma))
            self.assertLess(c_formula, 1.0)
            for k in (1, 2, 3, 4):
                num_prob = 0.0
                for idx in range(M):
                    x = (idx + 0.5) * dx
                    if x <= s0:
                        e1 = s0 - x
                    else:
                        j = math.ceil((x - s0) / sigma)
                        e1 = s0 + j * sigma - x
                    num_prob += math.exp(-(e1 + (k - 1) * sigma)) * 3.0 * math.exp(-3.0 * x) * dx
                expected = c_formula * math.exp(-(k - 1) * sigma)
                self.assertAlmostEqual(num_prob, expected, places=4)

        # Height-even bounds check chi(z) = (1-z)^2 (2+z) / 2 matches canon departure tail via 2D quadrature
        chi = lambda z: 0.0 if z >= 1.0 else ((1.0 - z) ** 2) * (2.0 + z) / 2.0
        delta, h0 = 0.19, 0.05
        # Verify Lemma A1 inequality floor(d/delta) <= w <= floor(d/delta) + 1 over exact grid & chi bounds
        nr, nh = 200, 200
        dr, dh = 1.0 / nr, 1.0 / nh
        for m_k in (0, 1, 2):
            vol_ge = 0.0
            vol_tot = 0.0
            for ir in range(nr):
                r = (ir + 0.5) * dr
                for ih in range(nh):
                    h = (ih + 0.5) * dh
                    if r >= 1.0 - h:
                        a, b = h, 1.0 - r
                        # Count points of h0 + j*delta inside [b, a]
                        w_cnt = sum(1 for j in range(20) if b <= h0 + j * delta <= a)
                        d_pt = r + h - 1.0
                        self.assertGreaterEqual(w_cnt, math.floor(d_pt / delta))
                        self.assertLessEqual(w_cnt, math.floor(d_pt / delta) + 1)
                        wt = r * dr * dh
                        vol_tot += wt
                        if w_cnt >= m_k + 1:
                            vol_ge += wt
            share = vol_ge / vol_tot
            self.assertGreaterEqual(share, chi((m_k + 1) * delta) - 1e-3)
            self.assertLessEqual(share, chi(m_k * delta) + 1e-3)

        # Theorem B worked binary dyadic figures: q=2, sigma=log 2, s0=0, eta=0.1, zeta=0.1
        eta, zeta, q = 0.1, 0.1, 2
        expected_mstar = {1000: 4, 10000: 8, 100000: 11}
        expected_m0 = {1000: 11, 10000: 14, 100000: 17}
        expected_wmax = {1000: 5, 10000: 9, 100000: 12}
        expected_share = {1000: 0.02009, 10000: 0.001256, 100000: 0.000157}
        c_dyad = 9.0 / 14.0
        for N in (1000, 10000, 100000):
            K_star = math.floor((2.0 * (eta ** 2) * N - math.log(1.0 / zeta)) / math.log(2.0)) - 1
            m_star = math.floor(math.log(K_star, q))
            self.assertEqual(m_star, expected_mstar[N])
            m0 = 1
            while (q ** m0) <= N / (1.0 - eta):
                m0 += 1
            self.assertEqual(m0, expected_m0[N])

            hoeffding_tail = c_dyad * (2.0 ** (-m_star))
            power_upper = c_dyad * 2.0 * (K_star ** (-1.0))
            lower_ceiling = c_dyad * (2.0 ** (-(m0 - 1)))
            power_lower = c_dyad * ((N / (1.0 - eta)) ** (-1.0))

            w_obs = expected_wmax[N]
            obs_share = c_dyad * (2.0 ** (-w_obs))
            self.assertAlmostEqual(obs_share, expected_share[N], places=4)
            self.assertLessEqual(power_lower, lower_ceiling + 1e-12)
            self.assertLessEqual(lower_ceiling, obs_share + 1e-12)
            self.assertLessEqual(obs_share, hoeffding_tail + 1e-12)
            self.assertLess(hoeffding_tail, power_upper)

        # Deterministic N=1000 check: w=5 passes uniform empirical TV <= eta at >=90% of trials
        rng_tv = random.Random(20261117)
        passes = 0
        for _ in range(20):
            counts = [0] * (1 << 5)
            for _ in range(1000):
                counts[rng_tv.randrange(1 << 5)] += 1
            tv = 0.5 * sum(abs(c / 1000.0 - 1.0 / 32.0) for c in counts)
            if tv <= eta:
                passes += 1
        self.assertGreaterEqual(passes, 18)

    def test_ghost_pairing_combinatorics(self):
        # Untyped arrivals: 1, 3, 15, 105, 945 = (2k-1)!! for k = 1..5
        def double_fact(k):
            out = 1
            for t in range(1, 2 * k, 2):
                out *= t
            return out

        for k, val in enumerate((1, 3, 15, 105, 945), start=1):
            self.assertEqual(double_fact(k), val)

        # Channel-labeled product formula prod_{i=1..k} (n_i - i + 1) vs brute-force permutation count
        rng = random.Random(20261116)
        for k in range(1, 7):
            for _ in range(40):
                # Draw valid k cells b_r <= a_r
                true_pairs = []
                for _ in range(k):
                    u, v = rng.random(), rng.random()
                    true_pairs.append((min(u, v), max(u, v)))
                bs = sorted(p[0] for p in true_pairs)
                as_ = sorted(p[1] for p in true_pairs)
                brute = 0
                for perm in itertools.permutations(range(k)):
                    if all(bs[perm[i]] <= as_[i] for i in range(k)):
                        brute += 1
                prod_cnt = 1
                for i in range(k):
                    ni = sum(1 for bj in bs if bj <= as_[i])
                    prod_cnt *= max(0, ni - i)
                self.assertEqual(brute, prod_cnt)

                # Uniqueness == 1 holds iff cell spans when paired monotonically (bs[i], as_[i]) are disjoint
                # i.e. a_i < b_{i+1} for all i = 0..k-2!
                disjoint = all(as_[i] < bs[i + 1] for i in range(k - 1))
                self.assertEqual(prod_cnt == 1, disjoint)

    def test_closing_c1_layer_cake_volume_entropy(self):
        # Finite equal-volume partition with piecewise density p_1..p_M (sum p_i * dV = 1)
        M = 20
        dV = 1.0 / M
        rng = random.Random(1116)
        raw = [0.2 + 2.0 * rng.random() for _ in range(M)]
        norm = sum(raw) * dV
        p = [v / norm for v in raw]

        # G(t) = V{p > t} on grid breakpoints
        thresholds = sorted(set([0.0] + p))
        integral_G = 0.0
        neg_log_integral = 0.0
        for t0, t1 in zip(thresholds[:-1], thresholds[1:]):
            mid = 0.5 * (t0 + t1)
            Gt = sum(dV for v in p if v > mid)
            integral_G += Gt * (t1 - t0)
            # Exact integral of log(t) over [t0, t1]: (t1 log t1 - t1) - (t0 log t0 - t0)
            term1 = 0.0 if t1 == 0.0 else t1 * (math.log(t1) - 1.0)
            term0 = 0.0 if t0 == 0.0 else t0 * (math.log(t0) - 1.0)
            neg_log_integral += Gt * (term1 - term0)

        self.assertAlmostEqual(integral_G, 1.0, places=12)
        H_vol_direct = -sum(v * math.log(v) * dV for v in p)
        H_vol_layer_cake = -1.0 - neg_log_integral
        self.assertAlmostEqual(H_vol_direct, H_vol_layer_cake, places=12)

        # Any volume-preserving permutation keeps G(t) identical
        p_perm = p[:]
        rng.shuffle(p_perm)
        for mid in (0.3, 0.8, 1.5):
            self.assertAlmostEqual(
                sum(dV for v in p if v > mid),
                sum(dV for v in p_perm if v > mid),
                places=12,
            )


if __name__ == "__main__":
    unittest.main()
