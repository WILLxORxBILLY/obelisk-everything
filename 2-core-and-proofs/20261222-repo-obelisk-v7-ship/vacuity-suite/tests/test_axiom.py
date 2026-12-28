# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import json
import tempfile
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit
from lean_vacuity_guard.detectors import TRACKED

ROOT = support.ROOT
BAD = ROOT / "fixtures" / "axiom-footprint" / "bad.lean"
CLEAN = ROOT / "fixtures" / "axiom-footprint" / "clean.lean"
BASE = ROOT / "fixtures" / "axiom-footprint" / "baseline.json"


class AxiomFootprintTest(unittest.TestCase):
    def test_bad_fixture_flagged(self):
        report = audit(BAD)
        self.assertEqual([item["id"] for item in report["findings"]], ["axiom-footprint"])
        self.assertIn("sorry 1 > 0", report["findings"][0]["message"])

    def test_clean_fixture_silent(self):
        recorded = json.loads(BASE.read_text(encoding="utf-8"))["uses"]
        self.assertEqual(recorded["axiom"], 1)
        self.assertEqual(recorded["sorry"], 0)
        self.assertIn("axiom recorded_marker", CLEAN.read_text(encoding="utf-8"))
        report = audit(CLEAN)
        self.assertEqual(report["findings"], [])

    def test_each_tracked_name_is_an_addition(self):
        samples = {
            "Classical.choice": "def marker : Unit := Classical.choice\n",
            "propext": "def marker : True := propext\n",
            "Quot.sound": "def marker : True := Quot.sound\n",
            "native_decide": "theorem marker : True := by\n  native_decide\n",
            "sorry": "theorem marker : True := by\n  sorry\n",
            "axiom": "axiom marker : True\n",
        }
        self.assertEqual(set(samples), set(TRACKED))
        for name, text in samples.items():
            with self.subTest(name=name):
                with tempfile.TemporaryDirectory() as tmp:
                    root = Path(tmp)
                    (root / "sample.lean").write_text(text, encoding="utf-8")
                    (root / "baseline.json").write_text(
                        json.dumps({"uses": {key: 0 for key in TRACKED}}),
                        encoding="utf-8",
                    )
                    report = audit(root)
                ids = [item["id"] for item in report["findings"]]
                self.assertIn("axiom-footprint", ids)
                self.assertIn(name, report["findings"][0]["message"])

    def test_decrease_is_not_an_addition(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "sample.lean").write_text("theorem marker : True := by\n  rfl\n", encoding="utf-8")
            (root / "baseline.json").write_text(
                json.dumps({"uses": {key: 1 for key in TRACKED}}),
                encoding="utf-8",
            )
            report = audit(root)
        self.assertEqual(report["findings"], [])
