# SPDX-License-Identifier: MIT
"""The planted cell world (obelisk.worlds.planted.generate_cells).

The sector and interior checks are pure Python; the shadow and hull checks
need the optional extra ``worlds`` (numpy, scipy) and are skipped without it.
"""
import math
import unittest

try:
    import numpy  # noqa: F401
    import scipy  # noqa: F401
    HAVE_WORLDS = True
except ImportError:  # pragma: no cover
    HAVE_WORLDS = False

from obelisk import polar
from obelisk.cells import Cell, Configuration
from obelisk.worlds import planted

# azimuth-grid noise of drawing.shadow_rule at n_phi = 720; worst seen 8.7e-7 on rigid turns (REVIEW.md F1)
SHADOW_RESOLUTION = 1e-5


def observed(delta, tol):
    return "holds" if abs(delta) <= tol else ("rises" if delta > 0 else "falls")


class PlantedCellWorldTests(unittest.TestCase):
    def test_every_move_kind_is_exercised(self):
        world = planted.generate_cells(seed=1, n_windows=len(planted.CELL_MOVES))
        self.assertEqual(world.move_types, list(planted.CELL_MOVES))
        self.assertEqual(world.n_records, world.n_windows + 1)
        moved = {k for row in world.moves for k in row.values()}
        self.assertTrue({"turn", "ray_out", "rise", "tilt_up"} <= moved)
        for conf in world.configurations:
            self.assertEqual(conf.labels, ["c1", "c2", "c3"])  # identity by label throughout

    def test_planted_changes_recovered_by_sector_rule_and_interior_share(self):
        planted_count = 0
        for seed in range(4):
            world = planted.generate_cells(seed=seed, n_cells=2 + seed % 2, n_windows=26)
            sector = [polar.sector_rule(world.places(r)).gap for r in range(world.n_records)]
            iota = [polar.interior_share(world.places(r)) for r in range(world.n_records)]
            for w in range(world.n_windows):
                for quantity, series in (("sector", sector), ("interior", iota)):
                    want = world.planted_change(w, quantity)
                    if want is None:
                        continue
                    planted_count += 1
                    delta = series[w + 1] - series[w]
                    if want != "holds" and abs(delta) <= 1e-6:
                        continue  # below the estimators' resolution (about 1e-7 where fans cross)
                    got = observed(delta, 1e-6)
                    self.assertEqual(got, want, (seed, w, world.move_types[w], quantity))
        self.assertGreater(planted_count, 100)

    def test_ray_moves_hold_the_interior_and_move_the_gaps(self):
        world = planted.generate_cells(seed=3, moves=("ray_out", "ray_in"), n_windows=4)
        for w in range(world.n_windows):
            truth = world.truth[w]
            self.assertEqual(truth["interior"].change, "holds")
            expected = "rises" if world.move_types[w] == "ray_out" else "falls"
            for rule in ("shadow", "sector"):
                self.assertEqual(truth[rule].change, expected, (w, rule))

    def test_one_move_can_be_out_for_the_interior_and_in_for_a_gap(self):
        found = False
        for seed in range(20):
            world = planted.generate_cells(seed=seed, n_cells=1, moves=("tilt_out_draw_in",), n_windows=3)
            for w in range(world.n_windows):
                t = world.truth[w]
                if t["interior"].change == "rises" and t["shadow"].change == "falls":
                    self.assertEqual(t["shadow"].source, "closed form")
                    self.assertEqual(world.planted_sign(w, "shadow"), 1)
                    found = True
        self.assertTrue(found)

    def test_rigid_turn_holds_everything(self):
        cells = [Cell.from_polar("a", math.radians(60.0), 0.0, 0.8), Cell.from_polar("b", math.radians(55.0), 2.0, 0.6)]
        before = Configuration(cells)
        after = Configuration(c.moved(azimuth=c.azimuth + 0.4) for c in cells)
        truth = planted.plant_changes(before, after)
        for quantity in ("shadow", "sector", "interior"):
            self.assertEqual(truth[quantity].change, "holds", quantity)

    def test_l2_is_a_supplied_scalar_per_window(self):
        world = planted.generate_cells(seed=2, n_windows=5, missing_l2_windows=(1,), inoperative_windows=(2,),
                                       contradictory_windows=(3,))
        self.assertIsNone(world.l2[1])
        self.assertIsNone(world.l2[2])
        self.assertEqual(world.l1, [1, 1, 0, 0, 1])
        self.assertTrue(all(c.activation is None for conf in world.configurations for c in conf.values()))

    @unittest.skipUnless(HAVE_WORLDS, "needs the 'worlds' extra")
    def test_planted_changes_recovered_by_shadow_and_hull(self):
        from obelisk import drawing

        for seed in range(2):
            world = planted.generate_cells(seed=seed, n_cells=2, n_windows=13)
            vols = [drawing.all_rules(world.places(r)) for r in range(world.n_records)]
            for w in range(world.n_windows):
                for rule in ("shadow", "hull"):
                    want = world.planted_change(w, rule)
                    if want is None:
                        continue
                    delta = vols[w + 1][rule].gap - vols[w][rule].gap
                    ctx = (seed, w, world.move_types[w], rule, delta)
                    if want == "holds":
                        self.assertLessEqual(abs(delta), SHADOW_RESOLUTION, ctx)
                    elif abs(delta) <= SHADOW_RESOLUTION:
                        continue  # below the quadrature's resolution; not a recovery test
                    else:
                        self.assertEqual("rises" if delta > 0 else "falls", want, ctx)


if __name__ == "__main__":
    unittest.main()
