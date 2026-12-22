# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import json
import subprocess
import sys
import unittest

import support

ROOT = support.ROOT
CLASSES = [
    "axiom-footprint",
    "contradictory-hypothesis",
    "declaration-drift",
    "lookup-wrapper",
    "uninhabited-carrier",
]


def _run(*args: str) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [sys.executable, "-m", "lean_vacuity_guard", *args],
        cwd=ROOT,
        capture_output=True,
        text=True,
    )


class CliTest(unittest.TestCase):
    def test_fixtures_audit_one_finding_id_per_class(self):
        first = _run("audit", "fixtures")
        second = _run("audit", "fixtures")
        self.assertEqual(first.returncode, 1, first.stderr)
        self.assertEqual(first.stderr, "")
        self.assertEqual(first.stdout, second.stdout)
        report = json.loads(first.stdout)
        ids = [item["id"] for item in report["findings"]]
        self.assertEqual(ids, CLASSES)
        self.assertEqual(len(ids), len(set(ids)))

    def test_clean_file_exits_zero(self):
        proc = _run("audit", "fixtures/lookup-wrapper/clean.lean")
        self.assertEqual(proc.returncode, 0, proc.stderr)
        self.assertEqual(json.loads(proc.stdout)["findings"], [])

    def test_usage_errors_exit_two(self):
        self.assertEqual(_run().returncode, 2)
        self.assertEqual(_run("audit").returncode, 2)
        self.assertEqual(_run("audit", "missing-path").returncode, 2)
        self.assertEqual(_run("no-such-command").returncode, 2)
        self.assertEqual(_run("comparator", "--name", "Sample").returncode, 2)
        self.assertEqual(_run("comparator", "--out", "out").returncode, 2)
