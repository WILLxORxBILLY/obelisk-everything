"""Invariant checks for the minimal law (MINIMAL-LAW.md section 3). Agent-written 2026-11-09.
Standard library only. These check that the law is well defined and keeps R2, R3, R4, R7, R8 and R9;
they test nothing about data."""
import math
import unittest

from minimal_law import Cell, World, in_reality, mink, setpoint, upstream


def gap(x):
    return (math.hypot(x[1], x[2]) - x[0]) / math.sqrt(2)


class Invariants(unittest.TestCase):

    def test_M1_a_cell_that_keeps_its_upkeep_holds_its_level_and_its_gap_shrinks_as_exp_minus_tau_over_sigma(self):
        sigma, t0 = 0.8, 0.3
        c = Cell("K", sigma, t0, 1.0, activation=0.0, maintenance=1.0)
        w = World([c])
        g0 = gap(c.x)
        for _ in range(4000):
            w.step(0.002)
        self.assertTrue(c.alive)
        self.assertAlmostEqual(math.sqrt(mink(c.x, c.x)), sigma, places=6)       # stays on its level
        self.assertAlmostEqual(gap(c.x) / g0, math.exp(-c.tau / sigma), places=5)  # R9(d) with t = tau/sigma
        self.assertAlmostEqual(math.atan2(c.x[2], c.x[1]), 1.0, places=9)

    def test_M2_a_cell_whose_upkeep_stops_leaves_reality_and_its_content_is_registered(self):
        c = Cell("K", 0.8, 0.3, 2.0, activation=0.0, maintenance=0.0)
        w = World([c], w_exit=1.0)
        q0 = w.order_total()
        for _ in range(20000):
            w.step(0.002)
            if not c.alive:
                break
        self.assertFalse(c.alive)
        self.assertEqual(w.order_total(), q0 + 1.0)
        self.assertTrue(in_reality(w.deposits[-1].emit))          # emitted from its last place in reality

    def test_M3_worldlines_stay_timelike_and_the_order_only_gains(self):
        cells = [Cell("K%d" % i, 0.5 + 0.2 * i, 0.2 * i, 0.8 * i, activation=0.6 + 0.1 * i,
                      stance=(-1) ** i, rate=0.5, persuadability=0.5) for i in range(4)]
        w = World(cells, kappa_E=0.3, beta=0.4, gamma=0.3, kappa_P=0.5)
        last_total = w.order_total()
        prev = {c.name: tuple(c.x) for c in cells}
        for _ in range(1500):
            w.step(0.002)
            for c in cells:
                if c.alive:
                    self.assertAlmostEqual(mink(c.u, c.u), -1.0, places=9)
                    self.assertTrue(upstream(prev[c.name], c.x, tol=1e-9))
                    prev[c.name] = tuple(c.x)
            self.assertGreaterEqual(w.order_total(), last_total)
            last_total = w.order_total()
        for d in w.deposits:
            self.assertTrue(in_reality(d.emit))                  # every deposit is emitted from reality (R2(b))

    def test_M4_deposits_land_on_the_setpoint_by_light(self):
        c = Cell("K", 0.7, 0.4, 0.5, activation=1.0, rate=2.0)
        w = World([c])
        for _ in range(800):
            w.step(0.002)
        made = [d for d in w.deposits if d.who == "K"]
        self.assertGreater(len(made), 0)
        for d in made:
            self.assertAlmostEqual(mink(d.at, d.at), 0.0, places=9)                     # on the cone
            diff = [d.at[i] - d.emit[i] for i in range(3)]
            self.assertAlmostEqual(mink(diff, diff), 0.0, places=9)                     # by a light ray
            self.assertGreater(d.at[0], d.emit[0])

    def test_M5_no_signal_reaches_a_cell_before_its_cause_is_upstream_of_it(self):
        """Two runs differ only in whether J deposits. K, 0.6 rad round the cone, is identical in both runs
        at every step until J's first emission event is upstream of K."""
        def run(rate_j):
            K = Cell("K", 1.0, 0.1, 0.6, activation=1.0, stance=1.0, persuadability=0.5)
            J = Cell("J", 1.0, 0.1, 0.0, activation=1.0, stance=1.0, persuadability=0.5, rate=rate_j)
            w = World([K, J], kappa_E=0.5, beta=0.5, kappa_P=1.0, witnessing=True)
            out = []
            for _ in range(2500):
                w.step(0.002)
                first = next((d.emit for d in w.deposits if d.who == "J"), None)
                out.append((tuple(K.x), tuple(K.u), tuple(K.pic), first))
            return out
        a, b = run(3.0), run(0.0)
        reached = False
        differed_after = False
        for (xa, ua, pa, first), (xb, ub, pb, _) in zip(a, b):
            if first is not None and upstream(first, xa):
                reached = True
            if not reached:
                self.assertEqual((xa, ua, pa), (xb, ub, pb))
            elif (xa, ua, pa) != (xb, ub, pb):
                differed_after = True
        self.assertTrue(reached)
        self.assertTrue(differed_after)

    def test_M6_persuasion_needs_both_cells_persuadable(self):
        for pk, pj in ((0.0, 1.0), (1.0, 0.0)):
            K = Cell("K", 1.0, 0.5, 0.2, activation=1.0, persuadability=pk, picture=[0] * 8)
            J = Cell("J", 1.0, 0.5, 0.0, activation=1.0, persuadability=pj, picture=[5, 0, 0, 0, 0, 0, 0, 0])
            w = World([K, J], kappa_P=2.0)
            for _ in range(1500):
                w.step(0.002)
            self.assertEqual(K.pic, [0] * 8)
        K = Cell("K", 1.0, 0.5, 0.2, activation=1.0, persuadability=1.0, picture=[0] * 8)
        J = Cell("J", 1.0, 0.5, 0.0, activation=1.0, persuadability=1.0, picture=[5, 0, 0, 0, 0, 0, 0, 0])
        w = World([K, J], kappa_P=2.0)
        for _ in range(1500):
            w.step(0.002)
        self.assertGreater(K.pic[0], 0.5)

    def test_M7_cells_whose_windows_miss_each_other_cannot_persuade(self):
        """Opposite sides, narrow windows (close to the cone): no shared arc, no persuasion (R9 overlap)."""
        K = Cell("K", 0.3, 2.0, math.pi, activation=1.0, persuadability=1.0, picture=[0] * 8)
        J = Cell("J", 0.3, 2.0, 0.0, activation=1.0, persuadability=1.0, picture=[5, 0, 0, 0, 0, 0, 0, 0])
        w = World([K, J], kappa_P=2.0)
        for _ in range(1500):
            w.step(0.002)
        self.assertEqual(K.pic, [0] * 8)


if __name__ == "__main__":
    unittest.main()


class WindowIsTheAudience(unittest.TestCase):

    def test_M8_an_event_reaches_a_hovering_cell_iff_its_direction_is_inside_the_events_window(self):
        """Proposition L4: e is ever upstream of the hovering worldline sigma (sinh t, cosh t u_theta)
        iff |theta - theta_e| < alpha(e). Checked over many events and directions, t up to 40."""
        import random
        rng = random.Random(31)
        checked = 0
        for _ in range(400):
            de = rng.uniform(0.0, 2.0)
            re = de + rng.uniform(0.05, 2.0)
            th_e = rng.uniform(-math.pi, math.pi)
            e = (de, re * math.cos(th_e), re * math.sin(th_e))
            alpha = math.acos(de / re)
            sigma = rng.uniform(0.2, 2.0)
            th = rng.uniform(-math.pi, math.pi)
            dth = abs((th - th_e + math.pi) % (2 * math.pi) - math.pi)
            if abs(dth - alpha) < 0.02:
                continue                                   # stay off the boundary
            a, b = re * math.cos(dth), de
            sig_e2 = re * re - de * de

            def upstream_at(t):
                # <q - e, q - e> = sigma^2 + sigma_e^2 - 2 sigma (a cosh t - b sinh t), written stably,
                # and q must be at least as deep as e
                inner = (a - b) * math.exp(t) / 2 + (a + b) * math.exp(-t) / 2
                return sigma * sigma + sig_e2 - 2 * sigma * inner <= 0 and sigma * math.sinh(t) >= de
            reached = any(upstream_at(t / 10) for t in range(0, 600))
            # where floating point is still exact enough, the plain test agrees
            for t in range(0, 100):
                q = (sigma * math.sinh(t / 10), sigma * math.cosh(t / 10) * math.cos(th),
                     sigma * math.cosh(t / 10) * math.sin(th))
                if abs(sigma * sigma + sig_e2 - 2 * sigma * ((a - b) * math.exp(t / 10) / 2
                                                            + (a + b) * math.exp(-t / 10) / 2)) > 1e-6:
                    self.assertEqual(upstream(e, q, tol=0.0), upstream_at(t / 10))
            self.assertEqual(reached, dth < alpha)
            checked += 1
        self.assertGreater(checked, 300)


class ComputedSalience(unittest.TestCase):

    def test_M9_salience_rises_only_when_a_deposit_becomes_upstream(self):
        """In the computed-activation rival, K's salience is at its baseline, bit for bit as in a run where J
        never deposits, until J's first emission is upstream of K."""
        def run(rate_j):
            K = Cell("K", 1.0, 0.1, 0.6, activation=0.05, stance=1.0, persuadability=0.5, rate=1.0)
            J = Cell("J", 1.0, 0.1, 0.0, activation=1.0, stance=1.0, persuadability=0.5, rate=rate_j)
            w = World([K, J], kappa_E=0.5, beta=0.5, kappa_P=1.0,
                      salience=dict(a0=0.05, tau_a=0.5, eta=0.15), events=[(0.3, "J", 1.0)])
            out = []
            for _ in range(2000):
                w.step(0.002)
                first = next((d.emit for d in w.deposits if d.who == "J"), None)
                out.append((K.a_val, tuple(K.x), first))
            return out
        a, b = run(3.0), run(0.0)
        reached = False
        rose = False
        for (sa, xa, first), (sb, xb, _) in zip(a, b):
            if first is not None and upstream(first, xa):
                reached = True
            if not reached:
                self.assertEqual((sa, xa), (sb, xb))
            elif sa > sb:
                rose = True
        self.assertTrue(reached)
        self.assertTrue(rose)


class StepsRoundTheLoop(unittest.TestCase):

    def test_M10_steady_cells_30_degrees_apart_cannot_relay_a_signal_two_hops_after_depth_0_6(self):
        """The simulation check's finding, as a theorem check: on the level sigma = 1, an emission at depth
        0.6 reaches the cell 30 degrees on at depth 1.80, where that cell's window is under 30 degrees, so
        nothing it sends can ever reach the next cell (Proposition L4)."""
        def reach(te, dth):
            a, b = math.cosh(te) * math.cos(dth), math.sinh(te)
            if a <= b:
                return None
            f = lambda t: 2 - 2 * ((a - b) * math.exp(t) / 2 + (a + b) * math.exp(-t) / 2) <= 0 and math.sinh(t) >= b
            lo, hi = te, te + 60.0
            for _ in range(200):
                mid = (lo + hi) / 2
                if f(mid):
                    hi = mid
                else:
                    lo = mid
            return hi
        te = math.asinh(0.6)
        t1 = reach(te, math.radians(30))
        self.assertAlmostEqual(math.sinh(t1), 1.80, places=2)
        e = (math.sinh(te), math.cosh(te), 0.0)
        q = lambda t: (math.sinh(t), math.cosh(t) * math.cos(math.radians(30)), math.cosh(t) * math.sin(math.radians(30)))
        self.assertFalse(upstream(e, q(t1 - 1e-6), tol=0.0))
        self.assertTrue(upstream(e, q(t1 + 1e-6), tol=0.0))
        self.assertLess(math.degrees(math.acos(math.tanh(t1))), 30.0)
        self.assertIsNone(reach(t1, math.radians(30)))
        self.assertIsNone(reach(te, math.radians(60)))
