"""Invariant checks for the rebuilt field law (py/field_law.py). Agent-written 2026-11-09. Standard library only.
They use settings different from the declared runs of FIELD-SIMULATION-PLAN.md, so they reveal nothing about
the criteria."""
import math
import unittest

from field_law import DiracRing, Order, ThresholdField, ring_dist


class ThresholdInvariants(unittest.TestCase):

    def test_FC1_activity_spreads_at_most_one_cell_per_moment(self):
        f = ThresholdField(chi=0.0, load=0.0, trigger=(3, 5, 2.0))
        for _ in range(25):
            f.step()
        for X in ("M", "K"):
            for s, row in enumerate(f.history[X]):
                for i, a in enumerate(row):
                    if a:
                        self.assertGreaterEqual(s, 3 + 1 + ring_dist(i, 5, 24))

    def test_FC2_no_activity_without_a_trigger_below_threshold(self):
        f = ThresholdField(chi=0.3, load=0.6, trigger=None)
        for _ in range(60):
            f.step()
        self.assertEqual(sum(sum(r) for r in f.history["M"]), 0)
        self.assertEqual(sum(sum(r) for r in f.history["K"]), 0)

    def test_FC3_the_order_only_gains(self):
        f = ThresholdField(chi=0.3, load=0.0, trigger=(2, 7, 2.0))
        last = f.order.total()
        for _ in range(40):
            f.step()
            self.assertGreaterEqual(f.order.total(), last)
            last = f.order.total()


class OrderReading(unittest.TestCase):

    def test_FO1_a_deposit_is_read_only_after_its_distance_in_moments(self):
        o = Order(24, Q_A=1.0, tags=("all",))
        for s in range(30):
            o.add_moment()
            if s == 4:
                o.deposit(4, 7, 1.0, "all")
            o.close_moment(s)
        for i in range(24):
            d = ring_dist(i, 7, 24)
            for s in range(30):
                self.assertEqual(o.read(i, s), 1.0 + (1.0 if s >= 4 + d else 0.0))


class DiracInvariants(unittest.TestCase):

    def test_FP1_norm_is_kept_and_nothing_leaves_the_light_cone(self):
        w = DiracRing(start=2, spinor=(0.6, 0.8))
        for _ in range(40):
            w.step()
            if w.s > 3:
                self.assertAlmostEqual(sum(w.density()), 1.0, places=9)
        for s, dens in enumerate(w.history):
            for x, p in enumerate(dens):
                if s <= 2:
                    self.assertEqual(p, 0.0)
                elif ring_dist(x, 0, 24) > s - 2:
                    self.assertLess(p, 1e-24)


if __name__ == "__main__":
    unittest.main()
