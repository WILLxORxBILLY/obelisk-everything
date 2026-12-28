# SPDX-License-Identifier: MIT
"""A planted world driven by the flow, read end to end (obelisk.worlds.flow_world). Pure Python.

The dynamics is a declared synthetic law for test worlds only (obelisk.flow; W-030). The planted
truth is the gradient-flow inequality: the driving drawing's gap cannot rise,
so its L3 is positive in every window where a cell moved. The other drawings
are reported without a planted sign. Set OBELISK_LONG=1 for a world whose
cells overlap (N-cell sections in every gradient).
"""
import math
import os
import unittest

from obelisk.cells import Cell, Configuration
from obelisk.flow import LAW_STATUS, FlowSetting
from obelisk.normalize import ADMISSIBLE
from obelisk.regions import DRAWINGS
from obelisk.worlds.flow_world import generate_flow_world, read_flow_world
from obelisk.worlds.reading import read_drawings_window

LONG = bool(os.environ.get("OBELISK_LONG"))


def apart(drawing="tent", speed_law="gradient"):
    """Two cells on opposite sides (wedges disjoint), one with half activation."""
    start = Configuration([Cell("c1", 0.6, 0.0, 0.5, 1.0), Cell("c2", 0.5, math.pi, 0.7, 0.5)])
    return generate_flow_world(seed=7, n_records=5, interval=0.3, start=start,
                               setting=FlowSetting(drawing=drawing, speed_law=speed_law))


class FlowWorldTests(unittest.TestCase):
    def check_world(self, world):
        gaps = world.driving_gaps()
        self.assertTrue(all(b <= a + 1e-12 for a, b in zip(gaps, gaps[1:])), gaps)
        readings = read_flow_world(world)
        self.assertEqual(len(readings), world.n_windows)
        for w, out in enumerate(readings):
            self.assertEqual(out["law_status"], LAW_STATUS)
            self.assertIn(world.setting.activation, ("ignored", "speed_factor"))
            self.assertTrue(out["activation_in_law"])
            self.assertEqual(out["default_drawing"], "tent")
            self.assertEqual(list(out["rules"]), list(DRAWINGS))
            for d in DRAWINGS:
                for name in ADMISSIBLE:
                    res = out["rules"][d]["state_law"][name]
                    self.assertEqual(res["status"], "reading")
                    self.assertAlmostEqual(res["v"], world.l2[w] * res["l3"], places=12)
            mine = out["rules"][world.setting.drawing]["state_law"]["signed_unit_fraction"]
            sign = world.planted_sign(w)
            self.assertEqual(out["planted_sign"][world.setting.drawing], sign)
            if sign == 1:
                self.assertGreater(mine["l3"], 0.0)
                self.assertGreater(mine["v"], 0.0)
            for d in DRAWINGS:
                if d != world.setting.drawing:
                    self.assertIsNone(out["planted_sign"][d])
        return readings

    def test_tent_driven_world_reads_end_to_end(self):
        world = apart()
        self.assertEqual(world.setting.drawing, "tent")
        self.assertEqual(world.law_status, LAW_STATUS)
        self.check_world(world)
        self.assertEqual(world.setting.activation, "ignored")   # activation carried, not used by default
        self.assertEqual(world.configurations[1]["c2"].activation, 0.5)
        c1 = [world.configurations[k]["c1"] for k in range(2)]
        c2 = [world.configurations[k]["c2"] for k in range(2)]
        self.assertLess(c1[1].height, c1[0].height)
        self.assertLess(c2[1].height, c2[0].height)
        self.assertAlmostEqual(c1[1].azimuth, 0.0, places=12)
        self.assertAlmostEqual(c2[1].azimuth, math.pi, places=12)

    def test_every_drawing_can_drive(self):
        for d in ("sector", "sweep"):
            self.check_world(apart(drawing=d))

    def test_asymptotic_speed_law_never_lands(self):
        world = apart(speed_law="gradient_x_departure")
        self.check_world(world)
        self.assertTrue(all(v is None for v in world.landed.values()))
        self.assertTrue(all(c.departure > 0.0 for c in world.configurations[-1].cells()))

    def test_inoperative_window_gives_no_reading(self):
        start = Configuration([Cell("c1", 0.6, 0.0, 0.5)])
        world = generate_flow_world(start=start, n_records=3, interval=0.2, inoperative_windows=(1,))
        out = read_flow_world(world)
        self.assertEqual(out[0]["rules"]["tent"]["state_law"]["signed_unit_fraction"]["status"], "reading")
        self.assertNotEqual(out[1]["rules"]["tent"]["state_law"]["signed_unit_fraction"]["status"], "reading")
        self.assertIsNone(out[1]["rules"]["tent"]["state_law"]["signed_unit_fraction"]["v"])

    def test_read_drawings_window_reports_all_three_tent_first(self):
        a = Configuration([Cell("c1", 0.6, 0.0, 0.5)])
        b = Configuration([Cell("c1", 0.5, 0.0, 0.3)])
        out = read_drawings_window(a, b, 1, 0.5, 0.2, "x", "A", 0, "test")
        self.assertEqual(list(out["rules"]), ["tent", "sector", "sweep"])
        self.assertIn("default selection for testing", out["rules"]["tent"]["status"])
        for d in DRAWINGS:
            self.assertGreater(out["rules"][d]["state_law"]["signed_unit_fraction"]["l3"], 0.0)

    @unittest.skipUnless(LONG, "overlapping cells: N-cell sections in every gradient; set OBELISK_LONG=1")
    def test_overlapping_world(self):
        world = generate_flow_world(seed=3, n_cells=3, n_records=4, interval=0.2, setting=FlowSetting(max_step=0.02))
        self.check_world(world)


if __name__ == "__main__":
    unittest.main()
