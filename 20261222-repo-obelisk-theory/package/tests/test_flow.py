# SPDX-License-Identifier: MIT
"""The flow (obelisk.flow): a declared synthetic law for test worlds only. Pure Python.

Will adopted the law only as a declared synthetic law for driving test worlds
(W-030, 2026-10-24); it is not a claim about real systems. These tests
check that the software computes the declared law, and reproduce the numbers
of archive/records/runs/20261023-where-cells-go (#20, branch claude/research-packet-905ad9)
at a finer setting than that run's (48-gon discs, 80 slices, Euler path steps
of 0.02, finite-difference step 0.02 on two-cell volumes): exact sections, the
closed forms for lone cells, explicit midpoint steps of at most 0.005 and a
finite-difference step of 1e-4 (1e-6 on closed forms). Set OBELISK_LONG=1 for
the two-cell descents to the floor.
"""
import json
import math
import os
import re
import unittest
from pathlib import Path

from obelisk import flow as F
from obelisk import regions as R

LONG = bool(os.environ.get("OBELISK_LONG"))
STARTS = [(0.25, 0.875), (0.8, 0.8), (2.0, 0.6), (0.9, 0.3), (3.0, 0.5)]
# #20 W1 table / flow-output.txt part A: velocity angle off "toward the surface" (degrees)
PACKET_ANGLE = {
    "tent": [5.4, 8.7, 9.4, 2.2, 9.9],
    "sector": [14.6, 15.4, 14.1, 7.1, 27.2],
    "sweep": [7.7, 17.5, 26.7, 6.3, 31.1],
}
# #20 flow2-output.txt part E: landing heights (0.0 = the floor's rim), rows h, columns r
MAP_H = [0.9, 0.7, 0.5, 0.3, 0.1]
MAP_R = [0.3, 0.6, 1.0, 1.5, 2.0, 3.0]
PACKET_MAP = {
    "tent": [[0.779, 0.622, 0.389, 0.121, 0, 0], [None, 0.537, 0.321, 0.041, 0, 0], [None, 0.442, 0.233, 0, 0, 0],
             [None, None, 0.140, 0, 0, 0], [None, None, 0.043, 0, 0, 0]],
    "sweep": [[0.776, 0.606, 0.343, 0, 0, 0], [None, 0.529, 0.274, 0, 0, 0], [None, 0.441, 0.214, 0, 0, 0],
              [None, None, 0.132, 0, 0, 0], [None, None, 0.042, 0, 0, 0]],
}


def angle_deg(a, b):
    na, nb = math.hypot(*a), math.hypot(*b)
    return math.degrees(math.acos(max(-1.0, min(1.0, (a[0] * b[0] + a[1] * b[1]) / (na * nb)))))


def lone_velocity(r, h, drawing):
    (vx, _, vh), = F.velocity([F.FlowCell("x", r, 0.0, h)], F.FlowSetting(drawing=drawing))
    return vx, vh


class LabelTests(unittest.TestCase):
    # Tracker #34: the status strings state W-030 (Will, 2026-10-24, "okay agreed") exactly. The law is
    # adopted only as a declared synthetic law for test worlds; it is not a claim about real systems;
    # the speed law and whether activation enters stay unmade choices; activation is off by default.
    # The wording is pinned here so that a change to it is a visible, reviewed change.
    W030_LAW_STATUS = ("a declared synthetic law for test worlds only (Will, W-030, 2026-10-24); not a claim about "
                       "real systems; the speed law and whether activation enters are unmade choices; activation "
                       "off by default")
    W030_ACTIVATION_STATUS = {
        "ignored": ("activation carried, not used by the law (the default: off unless Will says otherwise, per "
                    "W-030's scope as recorded, not Will's words; whether and how activation enters motion is an "
                    "unmade choice)"),
        "speed_factor": ("activation as a speed factor: a declared choice Will has not made (W-030's scope as "
                         "recorded, not Will's words: activation off unless Will says otherwise)"),
    }

    def test_status_strings_state_w030(self):
        self.assertEqual(F.LAW_STATUS, self.W030_LAW_STATUS)
        self.assertEqual(F.ACTIVATION_STATUS, self.W030_ACTIVATION_STATUS)
        self.assertEqual(set(F.ACTIVATION_STATUS), set(F.ACTIVATION_MODES))
        for text in (F.LAW_STATUS, *F.ACTIVATION_STATUS.values()):
            self.assertIn("W-030", text)
            self.assertNotIn("not ruled by Will", text)
            self.assertNotIn("PLAN §", text)
        self.assertEqual(F.FlowSetting().activation, "ignored")
        self.assertEqual(F.run([F.FlowCell("x", 1.0, 0.0, 0.5)], F.FlowSetting(), max_steps=1).activation_status,
                         self.W030_ACTIVATION_STATUS["ignored"])

    def test_cited_approval_is_w030(self):
        # The key cited in the strings is the approval that scopes the law (skipped outside the repository).
        # Limit: this pins the one W-030 row. The latest Will approval governs each claim, so if a later
        # approval under a new key narrows or widens the law's scope, this test still passes while the strings
        # are stale: a new approval about the law should prompt an update of the strings and of this test.
        approvals = Path(__file__).resolve().parents[2] / "theory" / "APPROVALS.jsonl"
        if not approvals.is_file():
            self.skipTest("theory/APPROVALS.jsonl not present")
        rows = [json.loads(line) for line in approvals.read_text(encoding="utf-8").splitlines() if line.strip()]
        w030 = [r for r in rows if r.get("key") == "W-030"]
        self.assertEqual(len(w030), 1)
        self.assertEqual(w030[0]["date"], "2026-10-24")
        self.assertEqual(w030[0]["verbatim"], "okay agreed")
        self.assertIn("declared synthetic law", w030[0]["scope"])

    def test_viewer_echoes_the_same_law_status(self):
        # package/viewer/src/flow.js reports the law with its own copy of the string (skipped without the viewer).
        flow_js = Path(__file__).resolve().parents[1] / "viewer" / "src" / "flow.js"
        if not flow_js.is_file():
            self.skipTest("viewer not present")
        match = re.search(r"export const LAW_STATUS = '([^']*)';", flow_js.read_text(encoding="utf-8"))
        self.assertIsNotNone(match)
        self.assertEqual(match.group(1), F.LAW_STATUS)

    def test_the_law_is_declared_not_claimed(self):
        self.assertIn("declared synthetic law for test worlds only", F.LAW_STATUS)
        doc = " ".join(F.__doc__.split())
        self.assertIn("declared synthetic law for test worlds only", doc)
        self.assertIn("not Will's words", doc)
        self.assertIn("not a claim about real systems", doc)
        self.assertIn("W-030", doc)
        run = F.run([F.FlowCell("x", 1.0, 0.0, 0.5)], F.FlowSetting(), max_steps=2)
        self.assertEqual(run.law_status, F.LAW_STATUS)
        self.assertEqual(F.FlowSetting().drawing, "tent")
        with self.assertRaises(ValueError):
            F.FlowSetting(speed_law="something")


class OneCellTests(unittest.TestCase):
    def test_tent_gradient_is_the_closed_form_derivative(self):
        # #20 W1: dg/dr = sqrt(R^2 - 1) / (3R), dg/dh = arccos(1/R) / 3; at (0.8, 0.8): (0.3227, 0.4394).
        for r, h in ((0.8, 0.8), (2.0, 0.6), (1.2, 0.1)):
            (gx, gy, gh), = F.gradient([F.FlowCell("x", r, 0.0, h)], F.FlowSetting())
            big_r = r / (1 - h)
            self.assertAlmostEqual(gx, math.sqrt(big_r ** 2 - 1) / (3 * big_r), places=7)
            self.assertAlmostEqual(gh, math.acos(1 / big_r) / 3, places=7)
            self.assertEqual(gy, 0.0)
        (gx, _, gh), = F.gradient([F.FlowCell("x", 0.8, 0.0, 0.8)], F.FlowSetting())
        self.assertAlmostEqual(gx, 0.3227, places=4)
        self.assertAlmostEqual(gh, 0.4394, places=4)

    def test_lone_cell_heads_inward_and_down(self):
        for d in R.DRAWINGS:
            for (r, h), packet in zip(STARTS, PACKET_ANGLE[d]):
                vx, vh = lone_velocity(r, h, d)
                self.assertLess(vx, 0.0, (d, r, h))
                self.assertLess(vh, 0.0, (d, r, h))
                self.assertAlmostEqual(angle_deg((vx, vh), (-1.0, -1.0)), packet, delta=0.06, msg=(d, r, h))

    def test_landing_map_tent_and_sweep(self):
        # Lands a little higher than #20 (by up to 0.015): #20's Euler steps of 0.02 cut the corner.
        for d in ("tent", "sweep"):
            m = F.landing_map(MAP_H, MAP_R, F.FlowSetting(drawing=d))
            for i, h in enumerate(MAP_H):
                for j, r in enumerate(MAP_R):
                    ref, got = PACKET_MAP[d][i][j], m[i][j]
                    if ref is None:
                        self.assertIsNone(got)
                        continue
                    self.assertEqual(got["status"], "landed")
                    self.assertGreaterEqual(got["height"], ref - 1e-9, (d, h, r))
                    self.assertLess(got["height"] - ref, 0.016, (d, h, r))
                    if ref == 0:   # the floor's rim (sweep (1.5, 0.9) lands at height 0.001, just short of it)
                        self.assertLess(got["height"], 2e-3, (d, h, r))

    def test_sector_lands_higher_and_sweep_lower(self):
        for r in (0.6, 1.0):
            land = {d: F.one_cell_landing(r, 0.9, F.FlowSetting(drawing=d))["height"] for d in R.DRAWINGS}
            self.assertGreater(land["sector"], land["tent"])
            self.assertGreater(land["tent"], land["sweep"])

    def test_landing_converges_with_the_step(self):
        for r, h in ((0.25, 0.875), (0.8, 0.8), (0.9, 0.3)):
            a = F.one_cell_landing(r, h, F.FlowSetting(max_step=0.005))
            b = F.one_cell_landing(r, h, F.FlowSetting(max_step=0.001))
            self.assertAlmostEqual(a["height"], b["height"], delta=1e-4)
            self.assertAlmostEqual(a["time"], b["time"], delta=2e-3 * b["time"])

    def test_path_stays_outside_lowers_and_keeps_its_azimuth(self):
        theta = 1.0
        cell = F.FlowCell("x", 1.4 * math.cos(theta), 1.4 * math.sin(theta), 0.6)
        for d in ("tent", "sweep"):
            out = F.run([cell], F.FlowSetting(drawing=d))
            path = out.trajectory["x"]
            for (t0, x0, y0, h0, d0), (t1, x1, y1, h1, d1) in zip(path, path[1:]):
                self.assertGreaterEqual(d1, 0.0)
                self.assertLessEqual(h1, h0 + 1e-15)
                self.assertGreater(t1, t0 - 1e-15)
                self.assertAlmostEqual(math.atan2(y1, x1), theta, delta=1e-8)  # finite-difference roundoff
            self.assertIsNotNone(out.landed["x"])


class FiniteTimeTests(unittest.TestCase):
    def test_pull_goes_as_the_square_root_of_departure(self):
        # #20 W2 (flow2-output.txt F): ratios per tenfold of departure -> sqrt(10); tent asymptote (2/3) sqrt(d/t).
        for d in R.DRAWINGS:
            sizes = [F.pull_size(0.5 + dep, 0.5, d) for dep in (1e-3, 1e-4)]
            self.assertAlmostEqual(sizes[0] / sizes[1], math.sqrt(10), delta=0.02, msg=d)
        self.assertAlmostEqual(F.pull_size(0.501, 0.5, "tent"), 0.0298, places=4)
        self.assertAlmostEqual(F.tent_pull_asymptote(1e-3, 0.5), 0.0298, places=4)
        self.assertAlmostEqual(F.pull_size(0.5001, 0.5, "tent") / F.tent_pull_asymptote(1e-4, 0.5), 1.0, delta=3e-3)

    def test_gradient_speed_lands_in_finite_time(self):
        for d in ("tent", "sweep"):
            out = F.run([F.FlowCell("x", 0.8, 0.0, 0.8)], F.FlowSetting(drawing=d))
            self.assertEqual(out.status, "landed")
            self.assertTrue(0.0 < out.landed["x"] < 5.0)

    def test_departure_weighted_speed_never_lands(self):
        # The asymptotic alternative (#20 W2): same path, approached but never reached.
        lands = F.one_cell_landing(0.8, 0.8, F.FlowSetting())
        out = F.run([F.FlowCell("x", 0.8, 0.0, 0.8)], F.FlowSetting(speed_law="gradient_x_departure"), max_time=200.0)
        self.assertIsNone(out.landed["x"])
        deps = [row[4] for row in out.trajectory["x"]]
        self.assertTrue(all(b < a for a, b in zip(deps, deps[1:])))
        self.assertGreater(deps[-1], 0.0)
        self.assertLess(deps[-1], 0.01)
        self.assertAlmostEqual(out.end("x")[3], lands["height"], delta=0.01)

    def test_activation_is_ignored_by_default(self):
        # How activation would enter a law of motion is unspecified; W-030: off unless Will says otherwise.
        self.assertEqual(F.FlowSetting().activation, "ignored")
        a = F.run([F.FlowCell("x", 0.9, 0.0, 0.3, activation=1.0)], F.FlowSetting())
        b = F.run([F.FlowCell("x", 0.9, 0.0, 0.3, activation=0.2)], F.FlowSetting())
        self.assertEqual(a.end("x"), b.end("x"))
        self.assertIn("not used", a.activation_status)

    def test_activation_as_speed_factor_scales_time_only(self):
        # The declared alternative, a choice Will has not made (W-030); an analytic consequence
        # of dt scaling with 1/speed, checked here as software, not as evidence.
        s = F.FlowSetting(activation="speed_factor")
        self.assertIn("a declared choice Will has not made", F.ACTIVATION_STATUS["speed_factor"])
        a = F.run([F.FlowCell("x", 0.9, 0.0, 0.3, activation=1.0)], s)
        b = F.run([F.FlowCell("x", 0.9, 0.0, 0.3, activation=0.5)], s)
        self.assertEqual(a.end("x")[1:4], b.end("x")[1:4])
        self.assertAlmostEqual(b.landed["x"], 2.0 * a.landed["x"], places=12)
        c = F.run([F.FlowCell("x", 0.9, 0.0, 0.3, activation=0.0)], s)
        self.assertEqual(c.status, "still")
        self.assertEqual(c.end("x")[1:4], (0.9, 0.0, 0.3))

    def test_start_outside_the_domain_is_refused(self):
        with self.assertRaises(ValueError):
            F.run([F.FlowCell("x", 1.0, 0.0, 0.9995)], F.FlowSetting())


class TwoCellTests(unittest.TestCase):
    def test_a_tucked_cell_is_frozen(self):
        # #20 W4: o = (3,0,0.9) covers p = (2,0,0.6); p's gradient is exactly zero, o's is not.
        o, p = F.FlowCell("o", 3.0, 0.0, 0.9), F.FlowCell("p", 2.0, 0.0, 0.6)
        for d in R.DRAWINGS:
            go, gp = F.gradient([o, p], F.FlowSetting(drawing=d))
            self.assertEqual(gp, (0.0, 0.0, 0.0), d)
            self.assertGreater(go[0], 0.0)
            self.assertGreater(go[2], 0.0)
        # #20: on o, tent (0.33, 0, 0.52) at a 0.02 difference step; sector (0.94, 0, 2.55).
        go, _ = F.gradient([o, p], F.FlowSetting(drawing="sector"))
        self.assertAlmostEqual(go[0], 0.9357, places=3)
        self.assertAlmostEqual(go[2], 2.554, places=2)
        out = F.run([o, p], F.FlowSetting(), max_steps=10)
        self.assertEqual(out.end("p")[1:4], (2.0, 0.0, 0.6))
        self.assertLess(out.end("o")[3], 0.9)

    def test_neighbours_attract_around_the_axis(self):
        # #20 W3: azimuthal velocity of cell 2 toward cell 1, at 60 and 120 degrees.
        # #20 values (48-gon, step 0.02): tent -0.069, -0.008; sector -0.106, -0.009.
        expect = {("tent", 60): -0.0733, ("tent", 120): -0.0084, ("sector", 60): -0.1062, ("sector", 120): -0.0093,
                  ("sweep", 60): -0.1062, ("sweep", 120): -0.0093}
        for d in R.DRAWINGS:
            for deg in (60, 120):
                a = math.radians(deg)
                cells = [F.FlowCell("a", 2.0, 0.0, 0.6), F.FlowCell("b", 2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
                v = F.velocity(cells, F.FlowSetting(drawing=d))[1]
                az = -math.sin(a) * v[0] + math.cos(a) * v[1]
                self.assertLess(az, 0.0, (d, deg))
                self.assertAlmostEqual(az, expect[(d, deg)], delta=5e-4, msg=(d, deg))
                inward_down = math.hypot(math.cos(a) * v[0] + math.sin(a) * v[1], v[2])
                self.assertLess(abs(az), 0.3 * inward_down, (d, deg))   # weak beside the descent

    @unittest.skipUnless(LONG, "two-cell descent to the floor: set OBELISK_LONG=1")
    def test_two_cells_land_before_they_meet(self):
        # #20 W3 / flow2 G: from 60 degrees apart, separation 60 -> 53.4 (tent), 55.2 (sector); both on the rim.
        a = math.radians(60)
        for d in R.DRAWINGS:
            cells = [F.FlowCell("a", 2.0, 0.0, 0.6), F.FlowCell("b", 2.0 * math.cos(a), 2.0 * math.sin(a), 0.6)]
            out = F.run(cells, F.FlowSetting(drawing=d, max_step=0.01))
            self.assertEqual(out.status, "landed", d)
            sep = [math.degrees(math.atan2(rb[2], rb[1]) - math.atan2(ra[2], ra[1]))
                   for ra, rb in zip(out.trajectory["a"], out.trajectory["b"])]
            # Non-increasing to 1e-6 degrees: on the floor the separation plateaus and the sector
            # quadrature's gradient noise once let it tick up by 3e-8 degrees (run record, failures found).
            self.assertTrue(all(y <= x + 1e-6 for x, y in zip(sep, sep[1:])), d)
            self.assertGreater(sep[-1], 45.0, d)
            self.assertLess(sep[-1], 58.0, d)
            for label in "ab":
                _, x, y, h, dep = out.end(label)
                self.assertLess(h, 1e-6)
                self.assertAlmostEqual(math.hypot(x, y), 1.0, delta=1e-6)

    def test_reported_gap_is_the_flows_gap(self):
        # Tracker #26: regions.drawing_rule (the gap every reading reports) integrated all cells at
        # once, putting every wedge group's heights into every group's z cuts, while flow.drawn_gap
        # adds the groups (closed form for a lone cell); on this two-group start the tent differed by
        # 5.7e-9. Now one decomposition: they agree to rounding, under every drawing.
        from obelisk.geometry import Place
        two_groups = [Place(0.956838605252642, -0.15897455334578237, 0.6449031513831783),     # flow_world seed 3
                      Place(-0.3516932791063952, 0.5112210834201167, 0.42948798665791593),
                      Place(-0.9968663901823266, -1.2459293082739762, 0.5054489324710134)]
        self.assertEqual(R.components(two_groups), [[0, 2], [1]])
        one_group = [Place(1.2, 0.0, 0.5), Place(1.0, 0.5, 0.7), Place(0.6, 1.0, 0.3)]
        covered = [Place(3.0, 0.0, 0.9), Place(2.0, 0.0, 0.6)]
        for cells in (two_groups, one_group, covered):
            for d in R.DRAWINGS:
                rule = R.drawing_rule(cells, d)
                self.assertLess(abs(rule.gap - F.drawn_gap(cells, F.FlowSetting(drawing=d))), 1e-12, d)
                self.assertLessEqual(rule.lower, rule.volume)
                self.assertLessEqual(rule.volume, rule.upper)
                self.assertEqual(R.drawing_gap(cells, d), F.drawn_gap(cells, F.FlowSetting(drawing=d)))


class TrackerTwentyEightTests(unittest.TestCase):
    """Tracker #28: the three numerics defects found by the flow test (#26)."""

    def test_landed_sector_cell_reads_zero_in_both_paths(self):
        # A landed cell left at departure ~1e-16 (R = 1 + 4.4e-16): the sector closed form gave
        # -2.36e-9 in flow.drawn_gap while the reading clamped to 0 (R5).
        from obelisk.geometry import Place
        h = 0.358536
        for e in (0.0, 4.4e-16, 1e-14, 1e-10):
            cells = [Place((1.0 - h) * (1.0 + e), 0.0, h)]
            for d in R.DRAWINGS:
                g = F.drawn_gap(cells, F.FlowSetting(drawing=d))
                # All three one-cell forms are summed as series near R = 1 and are >= 0 (the tent and
                # sweep's E(R) cancelled too, to -1.2e-16 at R = 1 + 1e-10).
                self.assertGreaterEqual(g, 0.0, (d, e))
                self.assertEqual(g, R.drawing_gap(cells, d))
                self.assertLess(abs(R.drawing_rule(cells, d).gap - g), 1e-15, (d, e))

    def test_covered_cell_near_the_edge_has_zero_gradient(self):
        # p inside o's tent by less than the 1e-4 difference step: the central difference used to
        # straddle the edge and hand p part of its own pull (C10).
        o = F.FlowCell("o", 3.0, 0.0, 0.9)
        lo, hi = 1.0, 3.0   # outermost x at height 0.6 still covered by o's tent, by bisection
        for _ in range(60):
            mid = 0.5 * (lo + hi)
            if R.member(F.FlowCell("p", mid, 0.0, 0.6).place(), o.place(), "tent"):
                lo = mid
            else:
                hi = mid
        p = F.FlowCell("p", lo - 1e-6, 0.0, 0.6)   # the v3 package gave (-3.7e-7, 0, ...) here
        self.assertTrue(R.member(p.place(), o.place(), "tent"))
        self.assertEqual(F.gradient([o, p], F.FlowSetting(drawing="tent"))[1], (0.0, 0.0, 0.0))

    def test_every_moving_cell_respects_the_step_reach(self):
        # A cell still at the start of a step but pulled at its midpoint moved up to 1.3 max_step
        # (C10). Development pair, not a protocol start: o (2.6, 0, 0.85) tucks p (1.8, 0, 0.55).
        s = F.FlowSetting(drawing="sector", max_step=0.01)
        out = F.run([F.FlowCell("o", 2.6, 0.0, 0.85), F.FlowCell("p", 1.8, 0.0, 0.55)], s, max_time=0.4)
        worst = 0.0
        for label, rows in out.trajectory.items():
            for a, b in zip(rows, rows[1:]):
                if out.landed[label] is not None and b[0] >= out.landed[label]:
                    continue
                reach = min(s.max_step, max(s.surface_fraction * a[4], s.land_tol))
                worst = max(worst, math.dist(a[1:4], b[1:4]) / reach)
        self.assertLessEqual(worst, 1.0 + 1e-9)
        self.assertGreater(worst, 0.99)   # the bound is reached, not avoided
        self.assertEqual(out.bound_exhausted, 0)


if __name__ == "__main__":
    unittest.main()
