# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import shutil
import tempfile
import unittest
from pathlib import Path

import support

from lean_vacuity_guard import audit

ROOT = support.ROOT
FIXTURES = ROOT / "fixtures"


def _clean_tree(dest: Path) -> None:
    for path in FIXTURES.rglob("*"):
        if not path.is_file():
            continue
        name = path.name
        if name.startswith("bad"):
            continue
        rel = path.relative_to(FIXTURES)
        target = dest / rel
        target.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(path, target)


class CleanCorpusTest(unittest.TestCase):
    def test_each_clean_control_is_silent(self):
        cleans = sorted(FIXTURES.rglob("clean.lean"))
        self.assertGreaterEqual(len(cleans), 5)
        for path in cleans:
            with self.subTest(path=path.name, parent=path.parent.name):
                report = audit(path)
                self.assertEqual(report["findings"], [], path)

    def test_clean_corpus_directory_is_silent(self):
        with tempfile.TemporaryDirectory() as tmp:
            dest = Path(tmp) / "corpus"
            _clean_tree(dest)
            names = {path.name for path in dest.rglob("*")}
            self.assertIn("clean.olean-export", names)
            self.assertIn("baseline.json", names)
            report = audit(dest)
            self.assertEqual(report["findings"], [])
