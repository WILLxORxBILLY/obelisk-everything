# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import tempfile
import textwrap
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit

ROOT = support.ROOT
BAD = ROOT / "fixtures" / "lookup-wrapper" / "bad.lean"
CLEAN = ROOT / "fixtures" / "lookup-wrapper" / "clean.lean"


def _audit_text(text: str):
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "sample.lean"
        path.write_text(text, encoding="utf-8")
        return audit(path)


class LookupWrapperTest(unittest.TestCase):
    def test_bad_fixture_flagged(self):
        text = BAD.read_text(encoding="utf-8")
        self.assertIn("decide", text)
        self.assertIn("Nat", text)
        report = audit(BAD)
        self.assertEqual([item["id"] for item in report["findings"]], ["lookup-wrapper"])
        self.assertIn("decide", report["findings"][0]["message"])

    def test_clean_fixture_silent(self):
        text = CLEAN.read_text(encoding="utf-8")
        self.assertIn("induction", text)
        self.assertIn("calc", text)
        report = audit(CLEAN)
        self.assertEqual(report["findings"], [])

    def test_native_decide_on_a_general_statement(self):
        report = _audit_text(
            "theorem fake (n : Nat) : n = n := by\n  native_decide\n"
        )
        self.assertEqual([item["id"] for item in report["findings"]], ["lookup-wrapper"])
        self.assertIn("native_decide", report["findings"][0]["message"])

    def test_exhaustive_finite_match_without_inductive_step(self):
        text = textwrap.dedent(
            """\
            inductive Color where
              | red
              | blue

            theorem lookup_nat (n : Nat) (c : Color) : n = n := by
              cases c with
              | red => rfl
              | blue => rfl
            """
        )
        report = _audit_text(text)
        self.assertEqual([item["id"] for item in report["findings"]], ["lookup-wrapper"])
        self.assertIn("finite type", report["findings"][0]["message"])

    def test_closed_decide_is_silent(self):
        report = _audit_text("theorem closed : 1 = 1 := by\n  decide\n")
        self.assertEqual(report["findings"], [])

    def test_bool_case_split_is_not_a_general_theorem(self):
        text = textwrap.dedent(
            """\
            theorem not_not (b : Bool) : b = b := by
              cases b with
              | true => rfl
              | false => rfl
            """
        )
        report = _audit_text(text)
        self.assertEqual(report["findings"], [])
