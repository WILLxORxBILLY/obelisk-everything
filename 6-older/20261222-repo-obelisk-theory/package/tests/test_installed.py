# SPDX-License-Identifier: MIT
"""Check the installed package from outside its checkout."""
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest


class InstalledPackageTests(unittest.TestCase):
    def test_module_help_explains_current_scope(self):
        with tempfile.TemporaryDirectory() as directory:
            result = subprocess.run(
                [sys.executable, "-I", "-m", "obelisk", "--help"],
                cwd=directory, capture_output=True, text=True, check=False,
            )
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("window", result.stdout)
        self.assertIn("supplied", result.stdout)
        self.assertIn("does not read or measure text", " ".join(result.stdout.split()))


    def test_console_and_module_versions_match_metadata(self):
        from importlib.metadata import version
        executable = Path(sys.executable).parent / ("obelisk.exe" if os.name == "nt" else "obelisk")
        for command in ([str(executable)], [sys.executable, "-I", "-m", "obelisk"]):
            with self.subTest(command=command), tempfile.TemporaryDirectory() as directory:
                result = subprocess.run(command + ["--version"], cwd=directory,
                                        capture_output=True, text=True, check=False)
            self.assertEqual(result.returncode, 0, result.stderr)
            self.assertEqual(result.stdout.strip(), f"obelisk {version('obelisk')}")


    def test_no_arguments_shows_help(self):
        with tempfile.TemporaryDirectory() as directory:
            result = subprocess.run([sys.executable, "-I", "-m", "obelisk"],
                                    cwd=directory, capture_output=True, text=True, check=False)
        self.assertEqual(result.returncode, 0, result.stderr)
        self.assertIn("window", result.stdout)


    def test_unknown_application_is_rejected(self):
        for argument in ("run", "fed", "--unknown"):
            with self.subTest(argument=argument), tempfile.TemporaryDirectory() as directory:
                result = subprocess.run([sys.executable, "-I", "-m", "obelisk", argument],
                                        cwd=directory, capture_output=True, text=True, check=False)
                self.assertEqual(result.returncode, 2)
                self.assertTrue(
                    "unrecognized arguments" in result.stderr or "invalid choice" in result.stderr,
                    result.stderr,
                )

    def test_package_has_no_runtime_dependencies(self):
        from importlib.metadata import metadata, requires
        # Only optional extras may declare requirements. The base install
        # (the State Law calculation) stays dependency-free.
        self.assertFalse([r for r in (requires("obelisk") or []) if "extra ==" not in r])
        self.assertEqual(
            sorted(r.split(";")[0].strip() for r in (requires("obelisk") or [])),
            ["numpy<3,>=2", "scipy<2,>=1.14"],
        )
        self.assertEqual(metadata("obelisk")["Requires-Python"], ">=3.12")
        self.assertEqual(metadata("obelisk")["License-Expression"], "MIT")


    def test_python_interface_reports_version_and_help(self):
        import contextlib
        import io
        import obelisk
        from obelisk.cli import main
        from importlib.metadata import version
        self.assertEqual(obelisk.__version__, version("obelisk"))
        output = io.StringIO()
        with contextlib.redirect_stdout(output):
            self.assertEqual(main([]), 0)
        self.assertIn("window", output.getvalue())


def supplied_window():
    return {
        "synthetic": True,
        "invocation": {
            "id": "installed-invocation",
            "axiom": {"fixed": True, "name": "installed-axiom"},
            "moment_start": 0,
            "moment_end": 2,
        },
        "window": {"start": 0, "end": 1, "within_invocation": True, "l1_constant": True},
        "l1": 1,
        "l2": 0.5,
        "endpoints": {"start": {"gap": 1.0}, "end": {"gap": 0.25}},
        "normalization": {
            "name": "signed_unit_fraction",
            "scale": 1,
            "scope": "Installed-package test selection only.",
            "assumptions": "Scale is one gap unit for this test.",
        },
    }


class InstalledWindowTests(unittest.TestCase):
    def test_console_example_writes_a_synthetic_reading(self):
        executable = Path(sys.executable).parent / ("obelisk.exe" if os.name == "nt" else "obelisk")
        with tempfile.TemporaryDirectory() as directory:
            destination = Path(directory) / "result.json"
            result = subprocess.run(
                [str(executable), "window", "--example", "--output", str(destination)],
                cwd=directory, capture_output=True, text=True, check=False,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            payload = json.loads(destination.read_text(encoding="utf-8"))
        self.assertEqual(payload["status"], "reading")
        self.assertTrue(payload["synthetic"])
        self.assertGreater(payload["v"], 0)
        self.assertFalse(payload["numeric_zero"])
        self.assertIsNone(payload["contradictory_pairing"])

    def test_contradictory_input_writes_no_verdict(self):
        observation = supplied_window()
        observation["l2"] = 0
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "input.json"
            destination = Path(directory) / "result.json"
            source.write_text(json.dumps(observation), encoding="utf-8")
            result = subprocess.run(
                [sys.executable, "-I", "-m", "obelisk", "window", "--input", str(source), "--output", str(destination)],
                cwd=directory, capture_output=True, text=True, check=False,
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            payload = json.loads(destination.read_text(encoding="utf-8"))
        self.assertEqual(payload["status"], "contradictory")
        self.assertIsNone(payload["verdict"])
        self.assertIsNone(payload["v"])
        self.assertFalse(payload["numeric_zero"])

    def test_invalid_input_exits_without_a_result(self):
        observation = supplied_window()
        observation["l2"] = 2
        with tempfile.TemporaryDirectory() as directory:
            source = Path(directory) / "input.json"
            destination = Path(directory) / "result.json"
            source.write_text(json.dumps(observation), encoding="utf-8")
            result = subprocess.run(
                [sys.executable, "-I", "-m", "obelisk", "window", "--input", str(source), "--output", str(destination)],
                cwd=directory, capture_output=True, text=True, check=False,
            )
            self.assertEqual(result.returncode, 1, result.stdout)
            self.assertFalse(destination.exists())
        payload = json.loads(result.stderr)
        self.assertEqual(payload["status"], "invalid")
        self.assertGreater(len(payload["errors"]), 0)

    def test_python_interface_calculates_a_supplied_window(self):
        from obelisk.window import assess
        result = assess(supplied_window())
        self.assertEqual(result["status"], "reading")
        self.assertGreater(result["v"], 0)
        self.assertIn("Null is not zero.", result["limits"])


if __name__ == "__main__":
    unittest.main()
