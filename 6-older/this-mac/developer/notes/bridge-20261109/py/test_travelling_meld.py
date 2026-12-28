"""Checks for TRAVELLING-MELD.md (G1 to G5). Agent-written 2026-11-09.
Run: cd notes/bridge-20261109/py && /Users/wrm/Developer/boyd-jeff/.venv/bin/python -B -m unittest test_travelling_meld -v
Everything is simulated; nothing is fitted."""
import math
import random
import sys
import unittest

import numpy as np

import travelling_meld as tm

sys.path.insert(0, "/Users/wrm/Developer/billy/notes/model-update-20261109/py")


def settle(m, moments):
    for _ in range(moments):
        m.step()


class G1UnpersuadableStaysSo(unittest.TestCase):
    def test_G1_a_cell_with_no_persuadability_never_opens_and_stops_the_block(self):
        m = tm.GatedMeld(beta=None, dead=(4,))
        m.seed_block([10, 9])
        settle(m, 60)
        self.assertTrue(all(c[4] == 0 for _, c in m.history))             # its gate never opens
        self.assertTrue(all(a[3] == 0 for a, _ in m.history))             # nothing passes it
        self.assertEqual(m.lit(), [])                                      # the block has ended

    def test_G1_noise_firing_of_a_dead_cell_reaches_no_one(self):
        m = tm.GatedMeld(beta=5.0, dead=(4,))
        _, base = m.margins()
        m.a[4] = 1                                                         # it fires, as noise
        us, lit = m.margins()
        self.assertEqual(base, lit)                                        # no margin anywhere changes
        self.assertEqual(us[4], 0.0)                                       # and it takes nothing up

    def test_G1_information_bound_holds_at_each_moment(self):
        from integrated_law import binary_channel_mi
        m = tm.GatedMeld(beta=6.0)
        m.seed_block([10, 9])
        rng = random.Random(0)
        for _ in range(30):
            m.step()
            p = m.pi()
            for i in range(m.n):
                j = (i + 1) % m.n
                g = min(p[i], p[j])                                        # the product is at most the minimum
                bound = (m.beta * m.wf * g) ** 2 / 8
                for _ in range(3):
                    mi = binary_channel_mi(rng.random(), rng.uniform(-6, 6), m.beta * p[i] * p[j] * m.wf)
                    self.assertLessEqual(mi, bound + 1e-12)


class G2ReducesToTheLaw(unittest.TestCase):
    def test_G2_one_front_with_h1_is_the_field_laws_front(self):
        from field_law import ThresholdField
        f = ThresholdField(chi=0.5, load=0.0, kappa_E=0.0, kappa_K=0.0, phi=0.0, trigger=(1, 0, 2.0))
        m = tm.GatedMeld(G=0.0, h=1, q=3, pi_r=1.0, pi_o=1.0, pi_c=0.0, beta=None)
        for s in range(80):
            f.step()
            m.step({0: 2.0} if s == 1 else None)
            self.assertEqual(f.history["M"][-1], m.a)

    def test_G2_static_persuadability_does_not_travel(self):
        patch = [1.0 if 8 <= i <= 11 else 0.1 for i in range(24)]
        m = tm.GatedMeld(beta=None, static_pi=patch)
        m.a[10] = m.a[9] = 1
        settle(m, 100)
        self.assertEqual(m.lit(), [8, 9, 10, 11])                          # the meld fills its patch and stays there
        flood = tm.GatedMeld(beta=None, static_pi=[1.0] * 24)
        flood.a[10] = flood.a[9] = 1
        settle(flood, 100)
        self.assertEqual(len(flood.lit()), 24)                             # with no gate at all it floods the ring


class G3TravellingBlock(unittest.TestCase):
    def check_travels(self, m, h, q, n, moments):
        m.seed_block([10, 9])
        settle(m, h + q + 3)
        front = min(m.open_cells(), key=lambda i: (i - m.open_cells()[0]) % n) if m.open_cells() else None
        op = m.open_cells()
        front = next(i for i in op if (i - 1) % n not in op)
        for k in range(moments):
            want_open = sorted((front + j) % n for j in range(h))
            want_closed = sorted((front + h + j) % n for j in range(q))
            self.assertEqual(sorted(m.open_cells()), want_open)
            self.assertEqual(sorted(m.closed_cells()), want_closed)
            # lit: the open cells, and (when h >= 2) the cell that closed this moment, still lit from its last decision
            self.assertEqual(sorted(m.lit()), sorted(want_open + ([(front + h) % n] if h >= 2 else [])))
            m.step()
            front = (front - 1) % n

    def test_G3_declared_weights_with_load(self):
        self.assertTrue(all(v > 0 for v in tm.conditions().values()))
        self.check_travels(tm.GatedMeld(beta=None), 3, 4, 24, 200)        # eight turns of the ring

    def test_G3_any_parameters_meeting_the_inequalities(self):
        rng = random.Random(1)
        done = 0
        while done < 60:
            kw = dict(wS=rng.uniform(0.6, 1.4), wK=rng.uniform(0.0, 0.8), theta=rng.uniform(0.5, 1.2),
                      G=rng.uniform(0.0, 0.9), pi_r=rng.uniform(0.1, 0.9), pi_c=rng.uniform(0.0, 0.2))
            h, q = rng.randint(1, 5), rng.randint(1, 6)
            cond = tm.conditions(h=h, q=q, **kw)
            if min(cond.values()) <= 0.01:
                continue
            self.check_travels(tm.GatedMeld(beta=None, h=h, q=q, **kw), h, q, 24, 80)
            done += 1

    def test_G3_voltage_match_gate_gives_the_same_block(self):
        kw = dict(pi_r=0.7, v_diff=0.5)                                    # junctions between unlike cells half closed
        self.assertTrue(all(v > 0 for v in tm.conditions(**kw).values()))
        self.check_travels(tm.GatedMeld(beta=None, **kw), 3, 4, 24, 120)

    def test_G3_each_inequality_matters(self):
        m = tm.GatedMeld(beta=None, pi_r=0.2)                              # F fails
        self.assertLess(tm.conditions(pi_r=0.2)["F  front lights the resting cell ahead"], 0)
        m.seed_block([10, 9])
        settle(m, 30)
        self.assertEqual(m.lit(), [])
        m = tm.GatedMeld(beta=None)                                        # N: a noise firing lights no one
        m.a[5] = 1
        m.step()
        self.assertEqual(m.lit(), [])
        m = tm.GatedMeld(beta=None, G=0.0, pi_r=0.7)                       # H2 fails: the block keeps the seed's width
        m.seed_block([10, 9])
        settle(m, 40)
        self.assertEqual(len(m.lit()), 2)
        self.assertEqual(len(m.open_cells()), 3)


class G4CoMovingFrame(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.n, cls.h, cls.q, cls.beta = 5, 2, 1, 20.0
        cls.P, cls.shift, cls.B, cls.L = tm.build_chain(cls.n, cls.h, cls.q, beta=cls.beta)
        cls.Q = cls.P[:, cls.shift]                                        # Q(y, y') = P(y, S y')

    def test_G4_the_law_commutes_with_the_shift(self):
        P, sh = self.P, self.shift
        self.assertLess(abs(P[sh, :][:, sh] - P).max(), 1e-14)

    def test_G4_moduli_agree_and_the_block_is_a_ring_of_rotating_modes(self):
        from scipy.sparse.linalg import eigs
        k = 16
        ep = eigs(self.P.T.tocsc(), k=k, which="LM", return_eigenvectors=False, tol=1e-10)
        eq = eigs(self.Q.T.tocsc(), k=k, which="LM", return_eigenvectors=False, tol=1e-10)
        mp, mq = np.sort(np.abs(ep))[::-1], np.sort(np.abs(eq))[::-1]
        self.assertTrue(np.allclose(mp[:11], mq[:11], atol=1e-7))          # same sizes in both frames
        slow_p = [z for z in ep if 0.5 < abs(z) < 0.99999]
        slow_q = [z for z in eq if 0.5 < abs(z) < 0.99999]
        self.assertEqual(len(slow_p), 10)                                  # two rings of n = 5 slow modes
        self.assertLess(mp[11], 0.3)                                       # and then a gap
        deg = lambda z: math.degrees(math.atan2(z.imag, z.real))
        # lab frame: the slow modes rotate, at multiples of 360 / n degrees; co-moving frame: they are real
        classes = sorted(round((deg(z) % 360) / 72) % 5 for z in slow_p)
        self.assertEqual(classes, [0, 0, 1, 1, 2, 2, 3, 3, 4, 4])
        for z in slow_p:
            self.assertLess(abs((deg(z) % 72 + 36) % 72 - 36), 1.5)
        for z in slow_q:
            self.assertLess(abs(deg(z)), 1.5)
        # the travelling configuration: it never stays put in the lab frame, and stays put in the co-moving frame
        a, c = [0] * self.n, [0] * self.n
        for j, (lit, ph) in enumerate(((1, 1), (1, 2), (1, 3))):
            a[(1 + j) % self.n], c[(1 + j) % self.n] = lit, ph
        x = tm.encode_state(a, c, self.L, self.B)
        self.assertEqual(self.P[x, x], 0.0)
        self.assertGreater(self.Q[x, x], 0.8)
        # started there, the mass on states with an open cell decays at the slow eigenvalue, not faster
        L, B, n = self.L, self.B, self.n
        size = self.P.shape[0]
        digits = (np.arange(size)[:, None] // (B ** np.arange(n))[None, :]) % B
        phase = digits % L
        alive = ((phase >= 1) & (phase <= self.h)).any(axis=1).astype(float)
        v = np.zeros(size)
        v[x] = 1.0
        mass = []
        QT = self.Q.T.tocsr()
        for s in range(80):
            v = QT @ v
            mass.append(float(v @ alive))
        rate = (mass[79] / mass[39]) ** (1 / 40)
        self.assertGreater(rate, min(abs(z) for z in slow_q) - 0.01)
        self.assertLess(rate, max(abs(z) for z in slow_q) + 0.01)
        print("\nG4 n=5 beta=%.0f: slow moduli %s; alive-mass decay per moment %.4f; Q[x*,x*] %.4f; next modulus %.3f"
              % (self.beta, np.round(np.sort(np.abs(slow_q))[::-1], 4).tolist(), rate, self.Q[x, x], mp[11]))

    def test_G4_rotation_orbits_lump_exactly(self):
        P, sh = self.P, self.shift
        size = P.shape[0]
        orbit = np.full(size, -1)
        k = 0
        for x in range(size):
            if orbit[x] < 0:
                y = x
                while orbit[y] < 0:
                    orbit[y] = k
                    y = sh[y]
                k += 1
        from scipy import sparse
        M = sparse.csr_matrix((np.ones(size), (np.arange(size), orbit)), shape=(size, k))
        PM = (P @ M).tocsr()
        rng = random.Random(0)
        for _ in range(300):
            x = rng.randrange(size)
            self.assertLess(abs(PM[x] - PM[sh[x]]).max(), 1e-13)           # same law of the next orbit from x and S x


if __name__ == "__main__":
    unittest.main()
