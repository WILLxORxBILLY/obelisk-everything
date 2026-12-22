# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import tempfile
import textwrap
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit
from lean_vacuity_guard.graph import parse_export

ROOT = support.ROOT
BAD = ROOT / "fixtures" / "declaration-drift" / "bad.olean-export"
CLEAN = ROOT / "fixtures" / "declaration-drift" / "clean.olean-export"


class DeclarationDriftTest(unittest.TestCase):
    def test_bad_fixture_flagged(self):
        report = audit(BAD)
        self.assertEqual([item["id"] for item in report["findings"]], ["declaration-drift"])
        self.assertEqual(report["findings"][0]["decl"], "Drift.marker")
        self.assertIn("hash_a", report["findings"][0]["message"])
        self.assertIn("hash_b", report["findings"][0]["message"])

    def test_clean_fixture_silent(self):
        rows = parse_export(CLEAN.read_text(encoding="utf-8"), "clean")
        self.assertEqual(len(rows), 1)
        self.assertEqual(len({row.type_hash for row in rows}), 1)
        report = audit(CLEAN)
        self.assertEqual(report["findings"], [])

    def test_same_hash_is_not_drift(self):
        with tempfile.TemporaryDirectory() as tmp:
            path = Path(tmp) / "same.olean-export"
            path.write_text(
                "Same.name|theorem|aaaa|a.lean\nSame.name|theorem|aaaa|b.lean\n",
                encoding="utf-8",
            )
            report = audit(path)
        self.assertEqual(report["findings"], [])

    def test_carrier_in_another_component_is_flagged_until_imported(self):
        carrier = textwrap.dedent(
            """\
            structure SplitCarrier (a : Type) where
              val : a

            instance : Inhabited (SplitCarrier Nat) where
              default := { val := 0 }
            """
        )
        user = textwrap.dedent(
            """\
            theorem use_split (x : SplitCarrier Nat) : x = x := by
              rfl
            """
        )
        linked = "import SplitA\n" + user
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "SplitA.lean").write_text(carrier, encoding="utf-8")
            (root / "Use.lean").write_text(user, encoding="utf-8")
            split = audit(root)
            (root / "Use.lean").write_text(linked, encoding="utf-8")
            joined = audit(root)
        self.assertEqual([item["id"] for item in split["findings"]], ["declaration-drift"])
        self.assertIn("different import-graph component", split["findings"][0]["message"])
        self.assertEqual(joined["findings"], [])
