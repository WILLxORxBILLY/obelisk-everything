# SPDX-License-Identifier: MIT
"""Tent, sector and sweep (obelisk.regions): membership, N-cell volumes, reach. Pure Python.

Reference numbers are from archive/records/runs/20261022-shadow-vs-minkowski (#17) and
archive/records/runs/20261023-measurement-from-a (#19), on branch claude/research-packet-905ad9.
Those runs used 240-gon polygon sections, Monte Carlo and a 90 x 90 reach grid;
the tolerances below say how close the exact sections and the finer grid come.
Set OBELISK_LONG=1 for the full-resolution reach checks.
"""
import math
import os
import random
import unittest

from obelisk import polar, regions as R
from obelisk.geometry import Place

LONG = bool(os.environ.get("OBELISK_LONG"))
O, P, P2 = Place(3.0, 0.0, 0.9), Place(2.0, 0.0, 0.6), Place(2.0, 0.0, 0.3)   # #17 Example 1
O2 = Place(2.04, 0.0, 0.592)                                                  # #17 Example 2


class MembershipTests(unittest.TestCase):
    def test_sweep_hangs_straight_down(self):
        # #17 F1: the point straight below a cell is in its sweep, never in its tent.
        self.assertTrue(R.in_sweep_of(P2, P))
        self.assertFalse(R.in_tent_of(P2, P))
        self.assertTrue(R.in_sweep_of(P, O) and R.in_sweep_of(P2, O))
        self.assertTrue(R.in_tent_of(P, O) and not R.in_tent_of(P2, O))

    def test_sweep_contains_tent(self):
        rng = random.Random(4)
        for _ in range(400):
            p = Place(rng.uniform(0.5, 3), 0.0, rng.uniform(0, 0.95))
            if p.axis_distance <= 1 - p.height:
                continue
            q = Place(rng.uniform(-3, 3), rng.uniform(-3, 3), rng.uniform(0, 1))
            if R.in_tent_of(q, p):
                self.assertTrue(R.in_sweep_of(q, p))

    def test_drawing_names(self):
        self.assertEqual(R.DRAWINGS, ("tent", "sector", "sweep"))
        self.assertEqual(R.DEFAULT_DRAWING, "tent")
        with self.assertRaises(ValueError):
            R.check_drawing("hull")


class OneCellTests(unittest.TestCase):
    CELLS = [(0.8, 0.8), (2.0, 0.6), (3.0, 0.9), (1.6, 0.6), (3.0, 0.0), (0.25, 0.875), (0.9, 0.3), (1.05, 0.0)]

    def test_sections_match_closed_forms(self):
        for r, h in self.CELLS:
            for d in ("tent", "sweep"):
                gap, err = R.section_gap_estimate([Place(r, 0.0, h)], d)
                self.assertAlmostEqual(gap, R.gap_one_cell(r, h, d), delta=1e-10, msg=(d, r, h))
                self.assertLess(err, 1e-9)

    def test_closed_forms_from_the_record(self):
        # #17: {o} shadow 0.9482, Minkowski 2.5696; cells p, p' (verify-output.txt section 3).
        self.assertAlmostEqual(R.gap_one_cell(3.0, 0.9, "tent"), 0.9482, places=4)
        self.assertAlmostEqual(R.gap_one_cell(3.0, 0.9, "sweep"), 2.5696, places=4)
        self.assertAlmostEqual(R.gap_one_cell(2.0, 0.6, "sweep"), 0.9224, places=4)
        self.assertAlmostEqual(R.gap_one_cell(2.0, 0.3, "sweep"), 0.4746, places=4)
        self.assertAlmostEqual(R.sweep_gap_one_cell(0.6, 5.0), 0.9224, places=4)
        self.assertAlmostEqual(R.tent_gap_one_cell(0.6, 5.0), polar.shadow_gap_one_cell(0.6, 5.0), places=15)
        self.assertEqual(R.gap_one_cell(0.5, 0.5, "tent"), 0.0)   # on the surface

    def test_doubling_distance_from_a(self):
        # #17 F5: q1 = (0.8, 0, 0.8), q2 = A + 2 (q1 - A) = (1.6, 0, 0.6): ratios 2.000, 1.607, 7.153.
        ratio = {d: R.gap_one_cell(1.6, 0.6, d) / R.gap_one_cell(0.8, 0.8, d) for d in R.DRAWINGS}
        self.assertAlmostEqual(ratio["tent"], 2.0, places=12)
        self.assertAlmostEqual(ratio["sweep"], 1.607, places=3)
        self.assertAlmostEqual(ratio["sweep"], 2 * (3 - 6 * 0.2 + 4 * 0.04) / (3 - 3 * 0.2 + 0.04), places=12)
        self.assertAlmostEqual(ratio["sector"], 7.153, places=3)

    def test_wedge_is_arccos_one_over_r_at_every_height(self):
        p = Place(1.7, 0.4, 0.55)
        big_r = p.axis_distance / 0.45
        for d in ("tent", "sweep"):
            for z in (0.05, 0.3, 0.5, 0.7, 0.9):
                for s in R.sections_at([p], z, d):
                    self.assertAlmostEqual(s.beta, math.acos(1 / big_r), places=12)
        self.assertAlmostEqual(R.wedge_half_width(p), math.acos(1 / big_r), places=15)


class ManyCellTests(unittest.TestCase):
    def test_example_1_tucked_and_lowered(self):
        # #17 F2 table: sections {o} 0.9481, {o,p} 0.9481, {o,p'} 0.9744 (240-gon, 800 slices).
        g_o = R.drawing_gap([O], "tent")
        self.assertEqual(R.drawing_gap([O, P], "tent"), g_o)          # p is covered: exactly nothing
        g_low = R.drawing_gap([O, P2], "tent")
        self.assertAlmostEqual(g_low, 0.9744, delta=3e-4)
        self.assertAlmostEqual(g_low - g_o, 0.0262, delta=7e-4)        # targeted Monte Carlo 0.0262 +- 0.0007
        # The sweep: the three configurations have the same gap (F1).
        s_o = R.drawing_gap([O], "sweep")
        self.assertEqual(R.drawing_gap([O, P], "sweep"), s_o)
        self.assertEqual(R.drawing_gap([O, P2], "sweep"), s_o)
        # The sector is unchanged here too (quadrature 2.0958).
        for cells in ([O], [O, P], [O, P2]):
            self.assertAlmostEqual(R.drawing_gap(cells, "sector"), 2.0958, places=4)

    def test_example_2_neighbour_on_the_line_of_sight(self):
        # #17 F3: shadow 0.4799 -> 0.5253; sector 0.7694 -> 0.7745; sweep unchanged.
        self.assertAlmostEqual(R.drawing_gap([O2], "tent"), 0.4799, delta=2e-4)
        self.assertAlmostEqual(R.drawing_gap([O2, P2], "tent"), 0.5253, delta=3e-4)
        self.assertAlmostEqual(R.drawing_gap([O2, P2], "sector"), 0.7745, places=4)
        self.assertEqual(R.drawing_gap([O2, P2], "sweep"), R.drawing_gap([O2], "sweep"))

    def test_union_by_angle_rises_to_the_sum(self):
        # #20 W3: union volume of two cells at (2, 0.6), by angle; rising = coming together shrinks it.
        last = {d: 0.0 for d in R.DRAWINGS}
        for deg in (10, 30, 60, 90, 120, 150):
            a = math.radians(deg)
            cells = [Place(2.0, 0.0, 0.6), Place(2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
            for d in R.DRAWINGS:
                g = R.drawing_gap(cells, d)
                self.assertGreater(g, last[d], (d, deg))
                last[d] = g
        # The wedges are arccos(1/5) = 78.46 degrees each, so the regions separate at 156.9 degrees,
        # not "near 150" (#20 W3, from 48-gon sections): at 150 the union is still just below the sum.
        far = [Place(2.0, 0.0, 0.6), Place(-2.0, 0.0, 0.6)]
        for d in R.DRAWINGS:
            alone = 2 * R.gap_one_cell(2.0, 0.6, d)
            self.assertLess(last[d], alone, d)
            self.assertLess(alone - last[d], 1e-3, d)
            self.assertAlmostEqual(R.drawing_gap(far, d), alone, delta=1e-9, msg=d)

    def test_polygon_sections_agree(self):
        # Independent check: the #17 method (inscribed n-gons, Simpson) approaches the exact sections from below.
        for d in ("tent", "sweep"):
            exact = R.drawing_gap([O, P2], d)
            poly = R.polygon_section_gap([O, P2], d, n_gon=64, slices=20)
            self.assertLess(abs(poly - exact), 4e-3, d)

    def test_polygon_union_area(self):
        sq = [(-1.0, -1.0), (1.0, -1.0), (1.0, 1.0), (-1.0, 1.0)]
        shifted = [(x + 0.5, y + 0.25) for x, y in sq]
        self.assertAlmostEqual(R.polygon_union_area([sq, shifted]), 4 + 4 - 1.5 * 1.75, places=12)
        self.assertAlmostEqual(R.polygon_union_area([sq]), 4.0, places=12)

    def test_near_identical_cells_keep_one_region(self):
        # Review of #21, F2: two cells 1e-13 apart each covered the other and both were dropped.
        for eps in (0.0, 1e-13, 1e-11, 1e-9):
            cells = [Place(1.2, 0.0, 0.5), Place(1.2 + eps, 0.0, 0.5)]
            self.assertEqual(len(R.essential(cells, "tent")), 1)
            for d in R.DRAWINGS:
                self.assertAlmostEqual(R.drawing_gap(cells, d), R.gap_one_cell(1.2, 0.5, d), delta=1e-8, msg=(d, eps))

    def test_three_unequal_cells_converge(self):
        # Review of #21, F3: crossings missed at 8 probes. Default against a much finer setting,
        # and the polygon method as an independent check.
        cells = [Place(1.2, 0.0, 0.5), Place(1.0, 0.5, 0.7), Place(0.6, 1.0, 0.3)]
        for d in ("tent", "sweep"):
            gap, err = R.section_gap_estimate(cells, d)
            fine = R.section_gap_estimate(cells, d, z_sub=12, probes=128, with_error=False)[0]
            self.assertAlmostEqual(gap, fine, delta=2e-5, msg=d)
            self.assertLess(abs(gap - fine), max(err, 1e-7) * 5, d)
            self.assertAlmostEqual(R.polygon_section_gap(cells, d, n_gon=64, slices=20), fine, delta=4e-3, msg=d)

    def test_place_level_with_a_is_refused(self):
        for d in R.DRAWINGS:
            with self.assertRaises(ValueError):
                R.drawing_gap([Place(0.5, 0.0, 1.0)], d)

    def test_components_split_far_cells(self):
        far = [Place(1.2, 0.0, 0.5), Place(-1.2, 0.0, 0.5)]
        self.assertEqual(sorted(map(sorted, R.components(far))), [[0], [1]])
        near = [Place(1.2, 0.0, 0.5), Place(1.2 * math.cos(1.0), 1.2 * math.sin(1.0), 0.5)]
        self.assertEqual(len(R.components(near)), 1)
        for d in ("tent", "sweep"):
            self.assertAlmostEqual(R.drawing_gap(far, d), 2 * R.gap_one_cell(1.2, 0.5, d), delta=1e-12)


class ReachTests(unittest.TestCase):
    def test_sector_reach_is_exact(self):
        p = Place(0.8, 0.0, 0.8)
        u = (math.sin(1.2), 0.0, math.cos(1.2))   # tilt 69 deg, inside the fan (tilt of p is 76 deg)
        s = math.hypot(0.8, 0.2)
        self.assertAlmostEqual(R.cell_reach(p, u, "sector"), min(s, 1 / u[2]), places=15)
        # by bisection on membership, for comparison
        lo, hi = 0.0, 1 / u[2]
        for _ in range(60):
            mid = 0.5 * (lo + hi)
            if R.member(Place(mid * u[0], mid * u[1], 1 - mid * u[2]), p, "sector"):
                lo = mid
            else:
                hi = mid
        self.assertAlmostEqual(lo, s, places=9)

    def test_gap_by_reach_one_cell(self):
        # #19 R1 (90 x 90 over the whole hemisphere): tent 0.1693, sweep 0.4146, sector 0.0663 vs closed
        # 0.1703, 0.4156, 0.0665. Here the grid covers tilts 45-90 degrees only.
        n = 90 if LONG else 40
        p = Place(0.8, 0.0, 0.8)
        for d in R.DRAWINGS:
            by_reach = R.gap_by_reach([p], d, n, n)
            self.assertAlmostEqual(by_reach, R.gap_one_cell(0.8, 0.8, d), delta=(1.2e-3 if LONG else 3e-3) * (3 if d == "sweep" else 1), msg=d)

    def test_window_split_of_the_10_move(self):
        # #19 R2: p = (0.25,0,0.875) -> q = (0.625,0,0.4375). Tent: no direction gains, net -0.0223 (closed);
        # sector: gains and losses cancel to a net +0.0010 (closed). Packet grid: tent lost 0.0210;
        # sector gained 0.0023, lost 0.0011.
        n = 90 if LONG else 40
        a, b = Place(0.25, 0.0, 0.875), Place(0.625, 0.0, 0.4375)
        tent = R.window_split([a], [b], "tent", n, n)
        self.assertEqual(tent.gained, 0.0)
        self.assertAlmostEqual(tent.net, -0.0223, delta=1e-3 if LONG else 3e-3)
        sector = R.window_split([a], [b], "sector", n, n)
        self.assertGreater(sector.gained, 0.0015)
        self.assertGreater(sector.lost, 0.0008)
        self.assertGreater(sector.gained, sector.lost)
        self.assertAlmostEqual(sector.net, 0.00103, delta=1e-4 if LONG else 6e-4)
        sweep = R.window_split([a], [b], "sweep", n, n)
        self.assertEqual(sweep.gained, 0.0)
        self.assertLess(sweep.net, 0.0)

    def test_reach_is_star_shaped_union(self):
        u = (math.sin(1.3), 0.0, math.cos(1.3))
        both = R.reach([O2, P2], u, "tent")
        self.assertEqual(both, max(R.reach([O2], u, "tent"), R.reach([P2], u, "tent")))

    def test_cell_hovering_above_the_floor_is_cheap(self):
        # Tracker #26: a cell at height ~1e-4 gives sections at heights z << h that barely leave the
        # cone's disc; their branches tied with the disc to rounding and the theta splitter recursed
        # on the noise (126 994 pieces here, 9 s; 40-146 s per tent volume in a flow world). The
        # value is unchanged (the same digits as before the fix) and the pieces are few.
        a = math.radians(60)
        cells = [Place(0.95, 0.0, 0.45), Place(1.1 * math.cos(a), 1.1 * math.sin(a), 1.14e-4)]
        self.assertEqual(R.components(cells), [[0, 1]])
        calls = [0]
        piece = R._piece

        def counting(*args):
            calls[0] += 1
            return piece(*args)

        R._piece = counting
        try:
            gap = R.section_gap_estimate(cells, "tent", with_error=False)[0]
        finally:
            R._piece = piece
        self.assertAlmostEqual(gap, 0.092449253701172407, delta=1e-12)
        self.assertLess(calls[0], 5000)

    def test_rounding_ties_are_not_split(self):
        # On a nearly degenerate slice the area no longer depends on the probe count (before the
        # fix, 8 and 32 probes differed by 3.5e-14 from splitting on noise). Real crossings are
        # covered by the union-by-angle and #17 tests above, which are unchanged.
        cells = [Place(0.6493508874160115, -0.1081008176580267, 0.44681069478588287),
                 Place(-0.6688470591740531, -0.8361593765160353, 0.00011434401194914128)]
        secs = R.sections_at(cells, 3.7838476026231873e-07, "tent")
        self.assertEqual(len(secs), 2)
        coarse = R.slice_excess(secs, probes=8)
        fine = R.slice_excess(secs)
        self.assertAlmostEqual(coarse, fine, delta=1e-15)


class NearPointSectionTests(unittest.TestCase):
    """Tracker #28: two cells at equal height whose heights differ by rounding put z cuts 8e-11
    apart; between them one section's disc is nearly a point (radius ~1e-9), the ray-disc hit test
    cancelled to noise and the theta splitter recursed (164 000 pieces, 17 s per volume)."""

    def test_near_equal_heights_are_cheap_and_continuous(self):
        a = math.radians(35.4)
        h = 0.0751139037705
        pair = [Place(1.1684414663, 0.0, h), Place(1.1684414658 * math.cos(a), 1.1684414658 * math.sin(a), h + 7.8e-11)]
        calls = [0]
        piece = R._piece

        def counting(*args):
            calls[0] += 1
            return piece(*args)

        R._piece = counting
        try:
            gap = R.section_gap_estimate(pair, "tent", with_error=False)[0]
        finally:
            R._piece = piece
        self.assertLess(calls[0], 5000)
        level = [pair[0], Place(pair[1].x, pair[1].y, h)]
        self.assertAlmostEqual(gap, R.section_gap_estimate(level, "tent", with_error=False)[0], delta=1e-9)
        self.assertAlmostEqual(gap, 0.0658555121003588, delta=1e-13)   # the value before the fix


if __name__ == "__main__":
    unittest.main()
