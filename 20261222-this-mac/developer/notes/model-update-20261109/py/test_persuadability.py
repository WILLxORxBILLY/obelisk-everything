"""Checks for LAW-AS-NETWORK.md §2: persuadability (R7) and the meld (W2-9) inside the law.
Agent-written 2026-11-09. Standard library only. No data; nothing fitted.
Pinned 2026-11-09 about 19:00 CST (agent-written), after Billy's rulings of 18:08 CST made the poles symmetric by
default: PU1 compares with StochasticThresholdField, whose counter is the only answering pole, and PU6 times one lone
front, so both pass RECORD (symmetric_poles=False). The 18:08 law's own form of PU1 is SP4 in test_rulings_1808.py."""
import cmath
import math
import random
import unittest

from field_law_stochastic import StochasticThresholdField
from integrated_law import IntegratedField, binary_channel_mi
from motion import lean, lean_correlation_exact, stationary

RECORD = dict(symmetric_poles=False)        # the law as it stood before Billy's rulings of 2026-11-09 18:08 CST


def sig(z):
    return 1 / (1 + math.exp(-z)) if z > -700 else 0.0


def gated_glauber(n, pis, wf, wb, beta, b):
    """Two-state cells, random-sequential heat bath, exchange through g_ij = pi_i pi_j."""
    S = 1 << n
    g = [pis[i] * pis[(i + 1) % n] for i in range(n)]
    P = [[0.0] * S for _ in range(S)]
    for x in range(S):
        for i in range(n):
            h = g[i] * wf * ((x >> ((i + 1) % n)) & 1) + g[(i - 1) % n] * wb * ((x >> ((i - 1) % n)) & 1) + b
            p1 = sig(beta * h)
            P[x][x | (1 << i)] += p1 / n
            P[x][x & ~(1 << i)] += (1 - p1) / n
    return P


class Persuadability(unittest.TestCase):

    def test_PU1_full_persuadability_is_the_law_already_run(self):
        for beta in (None, 6.0):
            a = StochasticThresholdField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=11)
            b = IntegratedField(chi=0.5, load=0.3, trigger=(4, 7, 2.0), beta=beta, seed=11, **RECORD)
            for _ in range(150):
                a.step()
                b.step()
            self.assertEqual(a.history, b.history)

    def test_PU2_an_unpersuadable_cell_takes_up_nothing_and_passes_nothing_on(self):
        """(a), exact. With pi_j = 0: (i) j's margin is G - theta - F_j, a function of its own past only, so its
        firing is pure noise however often it fires; (ii) no neighbour's margin depends on j's activity."""
        pis = [1.0] * 24
        pis[9] = 0.0
        f = IntegratedField(chi=0.5, load=0.6, trigger=(4, 7, 2.0), beta=4.0, seed=3, pi=pis)
        lit_9 = 0
        for _ in range(200):
            s = f.s
            p, g = f.conductances(s)
            new = [float(k % 5) for k in range(24)]          # any reads at all
            for X in ("M", "K"):
                m9 = f.margin(X, 9, f.a[X], new, new, s, p, g)
                self.assertAlmostEqual(m9, f.G - f.theta - f.F[X][9], places=12)
                for nb in (8, 10):
                    a1 = list(f.a[X]); a1[9] = 1
                    a0 = list(f.a[X]); a0[9] = 0
                    self.assertEqual(f.margin(X, nb, a1, new, new, s, p, g), f.margin(X, nb, a0, new, new, s, p, g))
            f.step()
            lit_9 += f.a["M"][9]
        self.assertGreater(lit_9, 0)                         # it does light: by its own noise, at rate sigma(beta m9)

    def test_PU3_what_a_link_can_carry_is_bounded_by_both_ends_persuadability(self):
        """(a), quantitative. One moment's information from a neighbour's state to a cell's next state, through a
        link of conductance g, is at most (beta g w)^2 / 8 nats, and g <= min(pi_i, pi_j)."""
        for p in (0.1, 0.5, 0.9):
            for eta in (-3.0, 0.0, 2.0):
                self.assertAlmostEqual(binary_channel_mi(p, eta, 0.0), 0.0, places=15)
                for pi_i in (0.0, 0.2, 0.6, 1.0):
                    for pi_j in (0.0, 0.5, 1.0):
                        g = pi_i * pi_j
                        self.assertLessEqual(g, min(pi_i, pi_j) + 1e-15)
                        delta = 6.0 * g * 1.5                  # beta = 6, w_f = 1.5
                        mi = binary_channel_mi(p, eta, delta)
                        self.assertLessEqual(mi, delta ** 2 / 8 + 1e-12)
                        self.assertLessEqual(mi, (6.0 * 1.5 * min(pi_i, pi_j)) ** 2 / 8 + 1e-12)

    def test_PU4_symmetric_exchange_is_anonymous_and_the_chiral_part_labels_only_the_side(self):
        f0 = IntegratedField(chi=0.0, load=0.0, trigger=None)
        f1 = IntegratedField(chi=0.5, load=0.0, trigger=None)
        z = [0.0] * 24
        for f in (f0, f1):
            p, g = f.conductances(0)
            left = [0] * 24; left[4] = 1
            right = [0] * 24; right[6] = 1
            ml, mr = f.margin("M", 5, left, z, z, 0, p, g), f.margin("M", 5, right, z, z, 0, p, g)
            if f is f0:
                self.assertEqual(ml, mr)                     # who fired cannot be told from what arrives
            else:
                self.assertNotEqual(ml, mr)                  # only which side

    def test_PU5_a_persuadable_patch_melds_into_one_slow_metastable_unit(self):
        """(b). Six cells, a patch {0,1,2,3} at persuadability p, the rest at 0.1, symmetric exchange (w = 4,
        beta = 2), background at the patch's balance point. As p rises the patch locks all-on or all-off, its
        relaxation slows, and the slowest eigenvector is the patch's mean: a PCCA+ metastable unit."""
        n, patch = 6, [0, 1, 2, 3]
        out = {}
        for p in (0.2, 0.5, 0.8, 1.0):
            pis = [p if i in patch else 0.1 for i in range(n)]
            P = gated_glauber(n, pis, 4.0, 4.0, 2.0, -3 * p * p * 4.0 / 4)
            pi = stationary(P)
            sq = [math.sqrt(v) for v in pi]
            M = [[sq[i] * P[i][j] / sq[j] for j in range(64)] for i in range(64)]
            v = [random.Random(1).random() - .5 for _ in range(64)]
            lam = 0.0
            for _ in range(4000):
                d = sum(a * b for a, b in zip(v, sq))
                v = [a - d * b for a, b in zip(v, sq)]
                w = [sum(M[i][j] * v[j] for j in range(64)) for i in range(64)]
                lam = math.sqrt(sum(a * a for a in w))
                v = [a / lam for a in w]
            f = [v[x] / sq[x] for x in range(64)]
            m = [sum((x >> i) & 1 for i in patch) / 4 for x in range(64)]
            mf, mm = sum(pi[x] * f[x] for x in range(64)), sum(pi[x] * m[x] for x in range(64))
            cov = sum(pi[x] * (f[x] - mf) * (m[x] - mm) for x in range(64))
            r = cov / math.sqrt(sum(pi[x] * (f[x] - mf) ** 2 for x in range(64)) * sum(pi[x] * (m[x] - mm) ** 2 for x in range(64)))
            locked = sum(pi[x] for x in range(64) if all((x >> i) & 1 for i in patch) or not any((x >> i) & 1 for i in patch))
            out[p] = (1 / (1 - lam), abs(r), locked)
        times = [out[p][0] for p in (0.2, 0.5, 0.8, 1.0)]
        self.assertEqual(times, sorted(times))
        self.assertGreater(out[1.0][0], 500)
        self.assertLess(out[0.2][0], 10)
        self.assertGreater(out[1.0][2], 0.8)
        self.assertLess(out[0.2][2], 0.2)
        for p in out:
            self.assertGreater(out[p][1], 0.95)

    def test_PU6_persuasion_stops_at_an_unpersuadable_gap_and_the_record_crosses_a_thin_one(self):
        """(b), zero noise. Exchange alone (order drive off): a fresh front crosses into cell 12 iff g w_f >= theta,
        so a gap at persuadability 0.5 (g = 0.5, 0.75 < 0.9) stops the wave and 0.7 (1.05) lets it pass. With the
        declared order drive, the record (read by the persuadable cell beyond, whatever the gap) re-lights the far
        side of a one-cell unpersuadable gap two moments late, the gap cell never firing; two cells stop it."""
        def first_lit(gap_cells, gap_pi, kE, T=200):
            pis = [1.0] * 24
            for j in gap_cells:
                pis[j] = gap_pi
            f = IntegratedField(chi=0.5, load=0.0, trigger=(10, 0, 2.0), pi=pis, kappa_E=kE, **RECORD)
            for _ in range(T):
                f.step()
            M = f.history["M"]
            return lambda j: next((s for s in range(len(M)) if M[s][j]), None)
        open_ = first_lit([], 1.0, 0.0)
        self.assertEqual((open_(13), open_(12), open_(11)), (22, 23, 24))
        self.assertIsNone(first_lit([12], 0.5, 0.0)(11))
        self.assertEqual(first_lit([12], 0.7, 0.0)(11), 24)
        one = first_lit([12], 0.0, 0.05)
        self.assertIsNone(one(12))                          # the gap cell never fires
        self.assertEqual(one(11), 26)                       # the record lights the far side, two moments late
        two = first_lit([12, 11], 0.0, 0.05)
        self.assertIsNone(two(10))

    def test_PU7_rotation_grows_with_persuadability_and_vanishes_without_it(self):
        n = 6
        bits = lambda x: [(x >> j) & 1 for j in range(n)]
        rots = []
        for p in (0.0, 0.3, 0.6, 1.0):
            P = gated_glauber(n, [p] * n, 1.5, 0.5, 2.0, 0.3 - 0.9)
            pi = stationary(P)
            C = lean_correlation_exact(P, pi, [lean(bits(x), n) for x in range(1 << n)])
            rots.append(cmath.phase(C) if abs(C) > 1e-15 else 0.0)
        self.assertAlmostEqual(rots[0], 0.0, places=12)
        self.assertTrue(all(r < 0 for r in rots[1:]))
        self.assertEqual([abs(r) for r in rots], sorted(abs(r) for r in rots))


if __name__ == "__main__":
    unittest.main()
