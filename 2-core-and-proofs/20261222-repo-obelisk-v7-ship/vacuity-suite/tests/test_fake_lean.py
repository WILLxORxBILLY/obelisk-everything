# Copyright 2026 lean-vacuity-guard contributors
# SPDX-License-Identifier: Apache-2.0

import json
import os
import stat
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import support

ROOT = support.ROOT


class FakeLeanTest(unittest.TestCase):
    def test_olean_export_invokes_lean_on_path(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / "Sample.lean"
            source.write_text("theorem t (n : Nat) : n = n := by\n  rfl\n", encoding="utf-8")
            bindir = root / "bin"
            bindir.mkdir()
            marker = root / "argv.txt"
            fake = bindir / "lean"
            fake.write_text(
                "#!/bin/sh\n"
                "printf '%s\\n' \"$0\" \"$@\" > \"$LEAN_ARGV_OUT\"\n"
                "printf '%s\\n' 'Fake.decl|theorem|aaa|a.lean' 'Fake.decl|theorem|bbb|b.lean'\n"
                "exit 0\n",
                encoding="utf-8",
            )
            fake.chmod(fake.stat().st_mode | stat.S_IEXEC)
            env = os.environ.copy()
            env["PATH"] = str(bindir) + os.pathsep + env.get("PATH", "")
            env["LEAN_ARGV_OUT"] = str(marker)
            proc = subprocess.run(
                [sys.executable, "-m", "lean_vacuity_guard", "audit", "--olean-export", str(source)],
                cwd=ROOT,
                env=env,
                capture_output=True,
                text=True,
            )
            self.assertEqual(proc.returncode, 1, proc.stderr)
            self.assertTrue(marker.is_file())
            argv = marker.read_text(encoding="utf-8")
            self.assertIn("--run", argv)
            self.assertIn("ExportDecls.lean", argv)
            self.assertIn(str(source), argv)
            report = json.loads(proc.stdout)
            self.assertIn("declaration-drift", [item["id"] for item in report["findings"]])

            marker.unlink()
            quiet = subprocess.run(
                [sys.executable, "-m", "lean_vacuity_guard", "audit", str(source)],
                cwd=ROOT,
                env=env,
                capture_output=True,
                text=True,
            )
            self.assertEqual(quiet.returncode, 0, quiet.stderr)
            self.assertFalse(marker.exists())

    def test_missing_lean_is_a_usage_error(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source = root / "Sample.lean"
            source.write_text("theorem t : True := by\n  rfl\n", encoding="utf-8")
            empty = root / "empty-path"
            empty.mkdir()
            env = os.environ.copy()
            env["PATH"] = str(empty)
            proc = subprocess.run(
                [sys.executable, "-m", "lean_vacuity_guard", "audit", "--olean-export", str(source)],
                cwd=ROOT,
                env=env,
                capture_output=True,
                text=True,
            )
        self.assertEqual(proc.returncode, 2)
        self.assertIn("lean", proc.stderr)
