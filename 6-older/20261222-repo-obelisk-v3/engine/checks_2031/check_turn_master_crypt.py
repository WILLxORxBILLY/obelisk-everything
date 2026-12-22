"""Maintained unittest wrapper for the 4 self-contained turn-master-1 crypt/2031 checkers.

Verifies:
- check_local_validation_certificate.py (65,536 learned/actual model pairs; 122,880 repair cases)
- check_observation_strategy_lens.py (address-first vs unpooled routing costs)
- check_organization_observation_bridge.py (GF(2) span & cyclic rules)
- check_shared_validation_economics.py (280 hypergeometric cases; 198 repair conservation cases)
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


class TurnMasterCryptChecks(unittest.TestCase):
    def test_local_validation_certificate(self) -> None:
        data = _run_checker("check_local_validation_certificate.py")
        self.assertTrue(data["status"].startswith("PASS"))
        self.assertEqual(data["learned_actual_model_pairs"], 65536)
        self.assertEqual(data["localized_repair_cases"], 122880)

    def test_observation_strategy_lens(self) -> None:
        data = _run_checker("check_observation_strategy_lens.py")
        self.assertIsInstance(data, dict)
        self.assertGreater(len(data), 0)

    def test_organization_observation_bridge(self) -> None:
        data = _run_checker("check_organization_observation_bridge.py")
        self.assertEqual(data["cyclic_rules_without_seed"], [])

    def test_shared_validation_economics(self) -> None:
        data = _run_checker("check_shared_validation_economics.py")
        self.assertTrue(data["status"].startswith("PASS"))
        self.assertEqual(data["checks"]["hypergeometric_counting_cases"], 280)
        self.assertEqual(data["checks"]["partial_probe_and_repair_conservation_cases"], 198)


if __name__ == "__main__":
    unittest.main()
