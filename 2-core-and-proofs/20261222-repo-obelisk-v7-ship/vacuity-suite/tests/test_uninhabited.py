# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import tempfile
import textwrap
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit

ROOT = support.ROOT
BAD = ROOT / "fixtures" / "uninhabited-carrier" / "bad.lean"
CLEAN = ROOT / "fixtures" / "uninhabited-carrier" / "clean.lean"


class UninhabitedCarrierTest(unittest.TestCase):
    def test_bad_fixture_flagged(self):
        report = audit(BAD)
        self.assertEqual([item["id"] for item in report["findings"]], ["uninhabited-carrier"])
        self.assertIn("VacuousCarrier", report["findings"][0]["message"])

    def test_clean_fixture_silent(self):
        text = CLEAN.read_text(encoding="utf-8")
        self.assertIn("Inhabited", text)
        self.assertIn("WitnessedCarrier", text)
        report = audit(CLEAN)
        self.assertEqual(report["findings"], [])

    def test_witness_in_another_file_silences_the_set(self):
        src = textwrap.dedent(
            """\
            structure RemoteCarrier (a : Type) where
              val : a

            theorem use_remote (x : RemoteCarrier Nat) : x = x := by
              rfl
            """
        )
        witness = "def remote_value : RemoteCarrier Nat := { val := 0 }\n"
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "carrier.lean").write_text(src, encoding="utf-8")
            alone = audit(root / "carrier.lean")
            self.assertEqual([item["id"] for item in alone["findings"]], ["uninhabited-carrier"])
            (root / "witness.lean").write_text(witness, encoding="utf-8")
            together = audit(root)
        self.assertEqual(together["findings"], [])

    def test_nonempty_example_and_class(self):
        bad = textwrap.dedent(
            """\
            class VacuousClass (a : Type) where
              op : a -> a

            theorem use_class [VacuousClass Nat] : True := by
              rfl
            """
        )
        good = textwrap.dedent(
            """\
            class HeldClass (a : Type) where
              op : a -> a

            example : Nonempty (HeldClass Nat) := by
              rfl

            theorem use_held [HeldClass Nat] : True := by
              rfl
            """
        )
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "bad.lean").write_text(bad, encoding="utf-8")
            (root / "good.lean").write_text(good, encoding="utf-8")
            report = audit(root)
        ids = [item["id"] for item in report["findings"]]
        self.assertEqual(ids, ["uninhabited-carrier"])
        self.assertIn("VacuousClass", report["findings"][0]["message"])
        self.assertNotIn("HeldClass", report["findings"][0]["message"])
