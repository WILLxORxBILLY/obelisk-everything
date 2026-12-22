# SPDX-License-Identifier: MIT
"""Tests of the small synthetic geometry slice, not the legacy project."""
from copy import deepcopy
from decimal import Decimal
import json
import math
from pathlib import Path
import tempfile
import unittest

import run_geometry_example as runner
from obelisk_slice import geometry, render


class GeometryTests(unittest.TestCase):
    def setUp(self):
        self.data = json.loads((runner.EXAMPLE / "input.json").read_text(encoding="utf-8"))
        self.expected = json.loads((runner.EXAMPLE / "expected.json").read_text(encoding="utf-8"))

    def test_independent_fixed_arithmetic(self):
        report = geometry.analyse_pair(self.data)
        tolerance = self.expected["absolute_tolerance"]
        for point in report["positions"]:
            expected = self.expected[point["name"]]
            for key in ("surface_radius", "horizontal_clearance"):
                self.assertAlmostEqual(point[key], expected[key], delta=tolerance)
            self.assertAlmostEqual(point["distance_from_a"] ** 2,
                                   expected["distance_from_a_squared"], delta=tolerance)
            self.assertAlmostEqual(point["distance_from_a"],
                                   math.sqrt(expected["distance_from_a_squared"]), delta=tolerance)
        self.assertAlmostEqual(report["changes"]["horizontal_clearance"], -0.1, delta=tolerance)

    def test_boundary_decimal_coordinates_have_zero_clearance(self):
        for h, r in ((0, 1), (0.5, 0.5), (0.7, 0.3)):
            with self.subTest(h=h):
                self.assertEqual(geometry.measure_position(h, r)["horizontal_clearance"], 0)

    def test_inside_points_are_rejected_without_rounding_allowance(self):
        for h, r in ((0.5, 0.4), (Decimal("0.7"), Decimal("0.299999999999999999"))):
            with self.subTest(h=h), self.assertRaises(ValueError):
                geometry.measure_position(h, r)

    def test_height_domain(self):
        for h in (-0.1, 1, 1.1):
            with self.subTest(h=h), self.assertRaises(ValueError):
                geometry.measure_position(h, 1)

    def test_bad_numeric_inputs(self):
        for bad in (True, None, "0.3", float("nan"), float("inf"), Decimal("NaN")):
            with self.subTest(bad=str(bad)), self.assertRaises(ValueError):
                geometry.measure_position(bad, 1)
            with self.subTest(axis=str(bad)), self.assertRaises(ValueError):
                geometry.measure_position(0.3, bad)
        with self.assertRaises(ValueError):
            geometry.measure_position(0.3, -1)

    def test_input_schema_and_order_are_explicit(self):
        bad = deepcopy(self.data)
        bad["activation"] = 0.6
        with self.assertRaises(ValueError):
            geometry.analyse_pair(bad)
        for mutate in (lambda d: d.update(schema_version=True),
                       lambda d: d.update(frame="different-frame"),
                       lambda d: d["positions"].reverse()):
            bad = deepcopy(self.data)
            mutate(bad)
            with self.assertRaises(ValueError):
                geometry.analyse_pair(bad)

    def test_no_score_or_dynamics_is_inferred(self):
        report = geometry.analyse_pair(self.data)
        self.assertNotIn("L3", report)
        self.assertNotIn("activation", report)
        self.assertNotIn("progress", report)
        self.assertIn("motion law", report["not_computed"])
        self.assertIn("L3", report["not_computed"])

    def test_rendered_panels_have_equal_scales_and_no_trajectory_arrow(self):
        report = geometry.analyse_pair(self.data)
        report.update(reference_commit="f76ab34", fingerprint="a" * 64)
        html = render.render_offline(report)
        self.assertEqual(html.count('viewBox="0 0 440 365"'), 2)
        self.assertEqual(html.count('d="M 60 50 L 60 300 L 310 300 Z"'), 2)
        self.assertNotIn("marker-end", html)
        self.assertNotIn("http://", html)
        self.assertNotIn("https://", html)
        self.assertIn("0.200 → 0.100", html)
        self.assertIn("1.140 → 0.781", html)


class RunRecordTests(unittest.TestCase):
    def setUp(self):
        local = runner.ROOT / ".local"
        local.mkdir(exist_ok=True)
        self.temp = tempfile.TemporaryDirectory(prefix="geometry-test-", dir=str(local))
        self.addCleanup(self.temp.cleanup)
        self.base = Path(self.temp.name)

    def test_completed_record_is_reused_without_mutation(self):
        first = runner.run_example(output_root=self.base)
        folder = Path(first["run_directory"])
        before = {p.name: p.read_bytes() for p in folder.iterdir() if p.is_file()}
        second = runner.run_example(output_root=self.base)
        self.assertFalse(first["reused"])
        self.assertTrue(second["reused"])
        self.assertEqual(before, {p.name: p.read_bytes() for p in folder.iterdir() if p.is_file()})

    def test_tampered_output_is_not_silently_overwritten(self):
        result = runner.run_example(output_root=self.base)
        folder = Path(result["run_directory"])
        (folder / "view.html").write_text("tampered test fixture", encoding="utf-8")
        with self.assertRaises(RuntimeError):
            runner.run_example(output_root=self.base)
        self.assertEqual((folder / "view.html").read_text(), "tampered test fixture")

    def test_failed_domain_run_is_recorded_not_promoted(self):
        data = json.loads((runner.EXAMPLE / "input.json").read_text(encoding="utf-8"))
        data["positions"][0]["axis_distance"] = 0.1
        source = self.base / "invalid.json"
        source.write_text(json.dumps(data), encoding="utf-8")
        with self.assertRaises(ValueError):
            runner.run_example(source, self.base / "runs")
        statuses = list((self.base / "runs").glob("*/status.json"))
        self.assertEqual(len(statuses), 1)
        self.assertEqual(json.loads(statuses[0].read_text())["status"], "failed")

    def test_no_output_outside_ignored_local_root(self):
        with self.assertRaises(ValueError):
            runner.run_example(output_root=runner.ROOT / "research/not-an-output-location")


if __name__ == "__main__":
    unittest.main()
