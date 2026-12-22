# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import tempfile
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit
from lean_vacuity_guard.rational import contradiction_reason

ROOT = support.ROOT
BAD = ROOT / "fixtures" / "contradictory-hypothesis" / "bad.lean"
CLEAN = ROOT / "fixtures" / "contradictory-hypothesis" / "clean.lean"


class ContradictoryHypothesisTest(unittest.TestCase):
    def test_bad_fixture_flagged(self):
        report = audit(BAD)
        ids = [item["id"] for item in report["findings"]]
        self.assertEqual(ids, ["contradictory-hypothesis"])
        self.assertIn("unsatisfiable rational inequalities", report["findings"][0]["message"])
        self.assertIn("boolean pair P and Not P", report["findings"][0]["message"])
        self.assertEqual(report["findings"][0]["decl"], "bad_bound")

    def test_clean_fixture_silent(self):
        text = CLEAN.read_text(encoding="utf-8")
        self.assertIn("A <= err", text)
        self.assertIn("err <= A + 1", text)
        self.assertNotIn("Not P", text)
        report = audit(CLEAN)
        self.assertEqual(report["findings"], [])

    def test_boolean_pair_alone(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "bool.lean"
            path.write_text(
                "theorem bad_bool (P : Prop) (h : P) (h' : Not P) : False := by\n  rfl\n",
                encoding="utf-8",
            )
            report = audit(path)
        self.assertEqual([item["id"] for item in report["findings"]], ["contradictory-hypothesis"])

    def test_unicode_not_and_le(self):
        self.assertEqual(
            contradiction_reason(["A ≤ err", "err < A"]),
            "unsatisfiable rational inequalities",
        )
        self.assertEqual(
            contradiction_reason(["P", "¬ P"]),
            "boolean pair P and Not P",
        )
        self.assertEqual(
            contradiction_reason(["P", "¬P"]),
            "boolean pair P and Not P",
        )

    def test_solver_is_not_a_keyword_grep(self):
        self.assertEqual(
            contradiction_reason(["A <= 1", "A >= 4"]),
            "unsatisfiable rational inequalities",
        )
        self.assertEqual(
            contradiction_reason(["A <= B", "B <= C", "C < A"]),
            "unsatisfiable rational inequalities",
        )
        self.assertIsNone(contradiction_reason(["A <= 1", "A >= 0"]))
        self.assertIsNone(contradiction_reason(["A <= err", "err <= A"]))
        self.assertIsNone(contradiction_reason(["P", "Not Q"]))
        self.assertIsNone(contradiction_reason(["A < A + 1"]))
