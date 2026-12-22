"""Maintained unittest wrapper for the 5 ported turn-master-1 Bucket 2 checkers.

Verifies:
- check_shannon_binding.py (15 check groups; shannon-binding-and-interior-obstruction.md)
- check_shannon_selection.py (11 check groups; shannon-binding-and-interior-obstruction.md)
- check_operational_closure.py (8 exact-rational check groups; shannon-binding-and-interior-obstruction.md)
- check_boundary_response_discover.py (boundary-response-and-missing-observation.md)
- check_finite_acquisition.py (boundary-response-and-missing-observation.md)
"""
from __future__ import annotations

import json
from pathlib import Path
import subprocess
import sys
import unittest

HERE = Path(__file__).resolve().parent


def _run_checker(filename: str) -> dict:
    proc = subprocess.run(
        [sys.executable, "-B", str(HERE / filename)],
        cwd=str(HERE),
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
        check=False,
    )
    if proc.returncode != 0:
        raise AssertionError(
            f"{filename} exited with code {proc.returncode}:\n"
            f"STDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}"
        )
    return json.loads(proc.stdout)


class TurnMasterBucket2Checks(unittest.TestCase):
    def test_shannon_binding(self) -> None:
        data = _run_checker("check_shannon_binding.py")
        self.assertEqual(data["status"], "passed")
        self.assertEqual(data["check_groups"], 15)

    def test_shannon_selection(self) -> None:
        data = _run_checker("check_shannon_selection.py")
        self.assertEqual(data["status"], "passed")
        self.assertEqual(data["check_groups"], 11)

    def test_operational_closure(self) -> None:
        data = _run_checker("check_operational_closure.py")
        self.assertIn("checks", data)
        self.assertEqual(len(data["checks"]), 8)

    def test_boundary_response_discover(self) -> None:
        data = _run_checker("check_boundary_response_discover.py")
        self.assertEqual(data["reconstruction_and_finite_probe_exact_cases"], 100)
        self.assertEqual(data["exact_response_rank_supports"], 1023)
        self.assertIn("batch_sampling", data)
        self.assertLess(data["batch_sampling"]["max_joint_entry_error"], 0.01)

    def test_finite_acquisition(self) -> None:
        data = _run_checker("check_finite_acquisition.py")
        self.assertEqual(data["exact_pair_reconstruction_checks"], 225)
        self.assertTrue(data["simple_mark_inclusive_not_exclusive_check"])
        self.assertIn("same_odds_different_kappa", data)
        self.assertEqual(len(data["same_odds_different_kappa"]), 4)


if __name__ == "__main__":
    unittest.main()
