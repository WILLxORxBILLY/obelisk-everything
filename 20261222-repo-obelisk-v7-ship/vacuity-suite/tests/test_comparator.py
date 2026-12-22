# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import json
import tempfile
import unittest
from pathlib import Path

import support

from lean_vacuity_guard.cli import main

ROOT = support.ROOT


class ComparatorTest(unittest.TestCase):
    def test_output_shape_and_determinism(self):
        with tempfile.TemporaryDirectory() as tmp:
            first = Path(tmp) / "one"
            second = Path(tmp) / "two"
            self.assertEqual(main(["comparator", "--out", str(first), "--name", "Sample"]), 0)
            self.assertEqual(main(["comparator", "--out", str(second), "--name", "Sample"]), 0)
            challenge = (first / "challenge" / "Challenge.lean").read_text(encoding="utf-8")
            solution = (first / "solution" / "Solution.lean").read_text(encoding="utf-8")
            payload = json.loads((first / "comparator.json").read_text(encoding="utf-8"))
            self.assertIn("sorry", challenge)
            self.assertNotIn("PLACEHOLDER", challenge)
            self.assertIn("PLACEHOLDER", solution)
            self.assertNotIn("sorry", solution)
            self.assertEqual(payload["name"], "Sample")
            self.assertGreaterEqual(len(payload["declarations"]), 1)
            for row in payload["declarations"]:
                self.assertIn("name", row)
                self.assertIn("type", row)
                self.assertIn(row["name"], challenge)
                self.assertIn(row["name"], solution)
                self.assertIn(row["type"], challenge)
            self.assertEqual(
                challenge,
                (second / "challenge" / "Challenge.lean").read_text(encoding="utf-8"),
            )
            self.assertEqual(
                solution,
                (second / "solution" / "Solution.lean").read_text(encoding="utf-8"),
            )
            self.assertEqual(
                (first / "comparator.json").read_bytes(),
                (second / "comparator.json").read_bytes(),
            )
            lake = (first / "lakefile.toml").read_text(encoding="utf-8")
            self.assertIn('name = "Challenge"', lake)
            self.assertIn('srcDir = "challenge"', lake)
            self.assertIn('name = "Solution"', lake)
            self.assertIn('srcDir = "solution"', lake)
            self.assertEqual(
                (first / "lean-toolchain").read_text(encoding="utf-8"),
                "leanprover/lean4:v4.36.0\n",
            )
            self.assertEqual(payload["challenge_module"], "Challenge")
            self.assertEqual(payload["solution_module"], "Solution")
            self.assertEqual(
                payload["permitted_axioms"],
                ["propext", "Quot.sound", "Classical.choice"],
            )
            self.assertEqual(
                payload["theorem_names"],
                [f"Sample.{row['name']}" for row in payload["declarations"]],
            )
            self.assertEqual(
                (first / "lakefile.toml").read_bytes(),
                (second / "lakefile.toml").read_bytes(),
            )

    def test_bad_name_is_a_usage_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            code = main(["comparator", "--out", tmp, "--name", "not a name"])
        self.assertEqual(code, 2)
