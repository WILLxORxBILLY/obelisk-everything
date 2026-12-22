# SPDX-License-Identifier: MIT
"""The rival made-up dynamics of the rival-dynamics loop (obelisk.worlds.rivals; tracker #99,
protocol tracker #98, archive/records/runs/20261029-rival-dynamics/PROTOCOL.md v3). Pure Python.

Every dynamic here is made up, ours (rivals.STATUS); these tests check that the software computes
what the protocol declares, not anything about real systems or about which drawing is right.
"""
import math
import random
import unittest

from obelisk.cells import Configuration
from obelisk.flow import FlowCell
from obelisk.regions import drawing_gap
from obelisk.worlds import rivals as RV
from obelisk.worlds.flow_world import generate_flow_world


def lone(r, h, az=0.0, label="c1"):
    return FlowCell(label, r * math.cos(az), r * math.sin(az), h, 1.0)


class StartStreamTests(unittest.TestCase):
    def test_stream_layout_follows_section_4_1(self):
        for fam, half in (("F1", 75.0), ("F2", 30.0)):
            rng = random.Random(f"rival98-start|{fam}|5|3")
            theta1 = rng.uniform(0.0, 2.0 * math.pi)
            draws = [(rng.uniform(-math.radians(half), math.radians(half)), rng.uniform(0.2, 0.85),
                      rng.uniform(0.05, 0.8)) for _ in range(5)]
            states = RV.start_states(RV.start_key(fam, 5, 3), fam, 5)
            for i, ((lab, h, th, d), (off, h0, d0)) in enumerate(zip(states, draws), start=1):
                self.assertEqual(lab, f"c{i}")
                self.assertEqual((h, d), (h0, d0))
                if fam == "F1":
                    self.assertEqual(th, theta1 if i == 1 else theta1 + off)
                else:
                    self.assertEqual(th, theta1 + off if i % 2 == 1 else theta1 + math.pi + off)

    def test_f2_needs_three_cells_and_families_are_checked(self):
        with self.assertRaises(ValueError):
            RV.start_states("x", "F2", 2)
        with self.assertRaises(ValueError):
            RV.start_states("x", "F3", 3)

    def test_rival_start_places(self):
        cells = RV.rival_start("F1", 3, 7)
        for c, (lab, h, th, d) in zip(cells, RV.start_states(RV.start_key("F1", 3, 7), "F1", 3)):
            self.assertEqual((c.label, c.height, c.activation), (lab, h, 1.0))
            self.assertAlmostEqual(c.departure, d, places=14)
            self.assertAlmostEqual(math.atan2(c.y, c.x), RV.wrap_pi(th), places=14)
            self.assertTrue(0.2 <= c.height <= 0.85 and 0.05 <= d <= 0.8)

    def test_interacting_start_counts_of_section_4_2(self):
        # keys needed for S interacting starts (PROTOCOL §4.2; n = 6 from starscream's recheck of v2)
        want = {(0.3, 2, "F1", 60): 298, (0.3, 3, "F1", 30): 71, (0.3, 3, "F2", 30): 100,
                (0.3, 5, "F1", 12): 16, (0.3, 5, "F2", 12): 17, (0.3, 6, "F1", 5): 7, (0.3, 6, "F2", 5): 5,
                (0.7, 2, "F1", 60): 65, (0.7, 3, "F1", 30): 30, (0.7, 3, "F2", 30): 31,
                (0.7, 5, "F1", 12): 12, (0.7, 5, "F2", 12): 12, (0.7, 6, "F1", 5): 5, (0.7, 6, "F2", 5): 5}
        for (eps, n, fam, count), keys in want.items():
            ks = RV.interacting_keys(fam, n, eps, count)
            self.assertEqual(len(ks), count)
            self.assertEqual(ks[-1] + 1, keys, (eps, n, fam))
            self.assertTrue(all(RV.interacting(RV.rival_start(fam, n, k), eps) for k in ks))

    def test_still_start_counts_of_section_2_9(self):
        # starscream's counts of v1 (review.md finding 3): F1 n = 2, k < 60; n = 3 and 5 pooled over F1, F2
        self.assertEqual(sum(not RV.interacting(RV.rival_start("F1", 2, k), 0.3) for k in range(60)), 46)
        self.assertEqual(sum(not RV.interacting(RV.rival_start(f, 3, k), 0.3) for f in ("F1", "F2") for k in range(30)), 40)
        self.assertEqual(sum(not RV.interacting(RV.rival_start("F1", 2, k), 0.7) for k in range(60)), 4)
        self.assertEqual(sum(not RV.interacting(RV.rival_start(f, 3, k), 0.7) for f in ("F1", "F2") for k in range(30)), 1)


class BoundedConfidenceTests(unittest.TestCase):
    def test_within_eps_pair_moves_toward_its_mean_by_kappa(self):
        a, b = [0.5, 0.0, 0.3], [0.55, 0.2, 0.35]
        new = RV.hk_substep([a, b], 0.3)
        self.assertAlmostEqual(new[0][0], 0.5 + 0.25 * 0.025, places=14)
        self.assertAlmostEqual(new[0][1], 0.25 * 0.1, places=14)
        self.assertAlmostEqual(new[0][2], 0.3 + 0.25 * 0.025, places=14)
        self.assertAlmostEqual(new[1][1], 0.2 - 0.25 * 0.1, places=14)

    def test_beyond_eps_pair_holds(self):
        a, b = [0.5, 0.0, 0.3], [0.3, 2.5, 0.7]
        self.assertGreater(RV.hk_distance(a, b), 0.7)
        self.assertEqual(RV.hk_substep([a, b], 0.7), [a, b])

    def test_consequence_1_opposed_cells_are_never_neighbours(self):
        a, b = [0.5, 0.0, 0.3], [0.5, math.pi, 0.3]
        self.assertGreaterEqual(RV.hk_distance(a, b), 1.0)
        start = [lone(0.8, 0.5, 0.0), lone(0.8, 0.5, math.pi, "c2")]
        recs = RV.records_places(RV.hk_world(start, 0.7))
        self.assertTrue(all(r == recs[0] for r in recs))

    def test_consequence_2_mean_departure_of_a_full_cluster_is_conserved(self):
        start = [lone(0.6, 0.5, 0.0), lone(0.9, 0.45, 0.2, "c2"), lone(0.75, 0.55, -0.1, "c3")]
        st = [RV.state_of(c) for c in start]
        self.assertTrue(all(RV.hk_distance(x, y) <= 0.7 for x in st for y in st))
        mean0 = sum(s[2] for s in st) / 3
        for _ in range(8):
            st = RV.hk_substep(st, 0.7)
            self.assertTrue(all(RV.hk_distance(x, y) <= 0.7 for x in st for y in st))
            self.assertAlmostEqual(sum(s[2] for s in st) / 3, mean0, places=14)

    def test_consequence_3_cells_stay_outside_the_cone_and_below_a(self):
        for k in RV.interacting_keys("F2", 5, 0.7, 4):
            for rec in RV.hk_world(RV.rival_start("F2", 5, k), 0.7):
                for c in rec.cells():
                    self.assertGreaterEqual(c.departure, 0.05 - 1e-12)
                    self.assertTrue(0.0 <= c.height <= 0.999)

    def test_isolated_pair_never_separates(self):
        for k in RV.interacting_keys("F1", 2, 0.3, 5):
            recs = RV.hk_world(RV.rival_start("F1", 2, k), 0.3)
            ds = [RV.hk_distance(*[[c.height, c.azimuth, c.departure] for c in r.cells()]) for r in recs]
            self.assertTrue(all(b <= a + 1e-12 for a, b in zip(ds, ds[1:])), ds)


class NullDriftTests(unittest.TestCase):
    def test_reflect(self):
        self.assertEqual(RV.reflect(-0.1, 0.0, 0.999), 0.1)
        self.assertAlmostEqual(RV.reflect(1.1, 0.0, 0.999), 0.898, places=12)
        self.assertAlmostEqual(RV.reflect(-2.5, 0.0, 0.999), 2.5 - 2 * 0.999, places=12)
        self.assertEqual(RV.reflect(0.4, 0.0, 0.999), 0.4)

    def test_null_world_follows_its_key_stream_and_stays_in_the_domain(self):
        start = RV.rival_start("F2", 3, 2)
        recs = RV.null_world(start, "F2", 3, 2)
        rng = random.Random("rival98-null|F2|3|2")
        st = [RV.state_of(c) for c in start]
        for rec in recs[1:]:
            nxt = []
            for h, th, d in st:
                g1, g2, g3 = rng.gauss(0.0, 1.0), rng.gauss(0.0, 1.0), rng.gauss(0.0, 1.0)
                nxt.append([RV.reflect(h + 0.05 * g1, 0.0, 0.999), th + math.pi * 0.05 * g3, abs(d + 0.05 * g2)])
            st = nxt
            for c, (h, th, d) in zip(rec.cells(), st):
                self.assertEqual(c.height, h)
                self.assertAlmostEqual(c.departure, d, places=15)
                self.assertAlmostEqual(RV.wrap_pi(c.azimuth - th), 0.0, places=12)
                self.assertTrue(0.0 <= c.height <= 0.999 and c.departure >= 0.0)

    def test_reflection_keeps_a_cell_at_the_floor_inside(self):
        start = [lone(1.0 - 0.001 + 0.3, 0.001)]
        for k in range(20):
            for rec in RV.null_world(start, "F1", 1, k):
                self.assertTrue(0.0 <= rec["c1"].height <= 0.999)


class KeyStreamTests(unittest.TestCase):
    def test_shuffle_order(self):
        perm = RV.shuffle_order("hk0.3", "F1", 2, 5)
        self.assertEqual(sorted(perm), list(range(6)))
        self.assertNotIn(perm, ([0, 1, 2, 3, 4, 5], [5, 4, 3, 2, 1, 0]))
        rng = random.Random("rival98-shuffle|hk0.3|F1|2|5")
        while True:
            p = list(range(6))
            rng.shuffle(p)
            if p not in ([0, 1, 2, 3, 4, 5], [5, 4, 3, 2, 1, 0]):
                break
        self.assertEqual(perm, p)
        with self.assertRaises(ValueError):
            RV.shuffle_order("tent", "F1", 2, 0)

    def test_shuffle_never_identity_or_reversal(self):
        for k in range(400):
            self.assertNotIn(RV.shuffle_order("null", "F1", 3, k), ([0, 1, 2, 3, 4, 5], [5, 4, 3, 2, 1, 0]))

    def test_blur_key_has_the_dynamic_and_never_the_drawing(self):
        self.assertEqual(RV.blur_key("ours", "F1", 2, 3, 0.01, 7), "rival98-blur|ours|F1|2|3|0.01|7")
        self.assertEqual(RV.blur_key("ours", "F1", 2, 3, 0.1, 0, "|mlook|tent"), "rival98-blur|ours|F1|2|3|0.1|0|mlook|tent")
        self.assertEqual(RV.null_key("F2", 6, 1), "rival98-null|F2|6|1")
        self.assertEqual(RV.start_key("F2", 6, 1), "rival98-start|F2|6|1")

    def test_blur_consumes_record_cell_coordinate(self):
        recs = [[(1.0, 0.0, 0.5), (0.0, 1.2, 0.3)], [(1.1, 0.0, 0.5), (0.0, 1.0, 0.3)]]
        out = RV.blur(recs, 0.03, "k")
        rng = random.Random("k")
        for rec, brec in zip(recs, out):
            for (x, y, h), (bx, by, bh) in zip(rec, brec):
                self.assertEqual((bx, by, bh), (x + 0.03 * rng.gauss(0.0, 1.0), y + 0.03 * rng.gauss(0.0, 1.0),
                                                h + 0.03 * rng.gauss(0.0, 1.0)))
        self.assertEqual(RV.blur(recs, 0.0, "k"), recs)

    def test_project_for_reading(self):
        p = RV.project_for_reading(0.1, 0.0, 0.5)
        self.assertAlmostEqual(p.x, 0.5)
        self.assertEqual(p.y, 0.0)
        p = RV.project_for_reading(0.0, 0.0, 1.2)
        self.assertEqual((p.x, p.y, p.height), (1.0 - 0.999, 0.0, 0.999))
        p = RV.project_for_reading(2.0, 1.0, -0.2)
        self.assertEqual((p.x, p.y, p.height), (2.0, 1.0, 0.0))

    def test_wrap_pi(self):
        self.assertEqual(RV.wrap_pi(math.pi), math.pi)
        self.assertEqual(RV.wrap_pi(-math.pi), math.pi)
        self.assertAlmostEqual(RV.wrap_pi(3 * math.pi / 2), -math.pi / 2)


class OursAndReversedTests(unittest.TestCase):
    def test_ours_world_equals_generate_flow_world_bit_for_bit(self):
        # two cells half a turn apart: disjoint wedges, closed forms, cheap (V0's comparison)
        start = [lone(0.9, 0.4, 0.3), lone(0.7, 0.6, 0.3 + math.pi, "c2")]
        for X in RV.DRAWINGS:
            recs, statuses, ex = RV.ours_world(start, X)
            world = generate_flow_world(seed=0, start=Configuration([c.to_cell() for c in start]), n_records=6,
                                        interval=0.25, setting=RV.ours_setting(X), l2=[0.5] * 5)
            self.assertEqual([[(c.label, c.height, c.azimuth, c.departure) for c in r.cells()] for r in recs],
                             [[(c.label, c.height, c.azimuth, c.departure) for c in r.cells()] for r in world.configurations])
            self.assertEqual(len(statuses), 5)
            self.assertNotIn("steps", statuses)
            self.assertGreaterEqual(ex, 0)

    def test_ours_lowers_its_own_gap(self):
        start = [lone(0.9, 0.4, 0.3), lone(0.7, 0.6, 0.3 + math.pi, "c2")]
        for X in RV.DRAWINGS:
            recs, _s, _e = RV.ours_world(start, X)
            gaps = [drawing_gap(r.places(), X) for r in recs]
            self.assertTrue(all(b <= a + 1e-12 for a, b in zip(gaps, gaps[1:])), (X, gaps))

    def test_reversed_raises_a_lone_cells_gap_and_climbs(self):
        for X in RV.DRAWINGS:
            detail = {}
            recs, statuses = RV.reversed_world([lone(0.75, 0.45)], X, detail=detail)
            gaps = [drawing_gap(r.places(), X) for r in recs]
            heights = [r["c1"].height for r in recs]
            self.assertTrue(all(b > a for a, b in zip(gaps, gaps[1:])), (X, gaps))
            self.assertGreater(heights[-1], heights[0], X)
            self.assertTrue(all(h <= 0.999 for h in heights))
            self.assertEqual(statuses, ["time"] * 5)
            self.assertTrue(all(row[0][3] > 0.0 for row in detail["raw"]))

    def test_reversed_velocity_is_the_negative_of_ours_off_the_bounds(self):
        from obelisk.flow import velocity
        cells = [lone(0.8, 0.5, 0.0), lone(0.9, 0.4, 0.4, "c2")]
        for X in RV.DRAWINGS:
            s = RV.ours_setting(X)
            for a, b in zip(velocity(cells, s), RV.reversed_velocity(cells, s)):
                for u, v in zip(a, b):
                    self.assertEqual(u, -v)

    def test_reversed_drops_upward_motion_at_the_ceiling(self):
        cell = lone(0.5, 0.999)
        v = RV.reversed_velocity([cell], RV.ours_setting("tent"))[0]
        self.assertEqual(v[2], 0.0)

    def test_status_names_the_scope(self):
        for phrase in ("W-030", "made up, ours", "not a claim about real systems", "selects a drawing"):
            self.assertIn(phrase, RV.STATUS)


if __name__ == "__main__":
    unittest.main()
