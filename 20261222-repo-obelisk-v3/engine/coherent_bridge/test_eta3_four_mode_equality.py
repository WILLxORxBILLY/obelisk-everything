"""Automated replay test for the [R-048] four-mode equality proof (F_4(3) = F_3(3) = Q*).

Executes the 5 final replay scripts listed in
`engine/coherent_bridge/certificates/eta3_four_mode_equality/FINAL-REPLAY.txt`
with assertions enabled (-B, no -O).
"""
from __future__ import annotations

import hashlib
import os
from pathlib import Path
import subprocess
import sys
import unittest

HERE = Path(__file__).resolve().parent
CERT_DIR = HERE / "certificates" / "eta3_four_mode_equality"

FINAL_SCRIPTS = (
    "nonzero_curvature.py",
    "nonzero_tangent.py",
    "nonzero_signed.py",
    "negative_normalized.py",
    "negative_normalized_alt.py",
)


class Eta3FourModeEqualityReplayTests(unittest.TestCase):
    def test_certificate_sha256sums(self) -> None:
        sums_path = CERT_DIR / "SHA256SUMS"
        self.assertTrue(sums_path.is_file(), "Missing eta3_four_mode_equality/SHA256SUMS")
        checked = 0
        for raw in sums_path.read_text(encoding="utf-8").splitlines():
            line = raw.strip()
            if not line:
                continue
            expected, filename = line.split(None, 1)
            target = CERT_DIR / filename.strip()
            self.assertTrue(target.is_file(), f"Missing listed file: {filename}")
            digest = hashlib.sha256(target.read_bytes()).hexdigest()
            self.assertEqual(digest, expected, f"SHA-256 mismatch for {filename}")
            checked += 1
        self.assertEqual(checked, 56)

    def test_final_replay_chain(self) -> None:
        env = os.environ.copy()
        existing = env.get("PYTHONPATH", "")
        env["PYTHONPATH"] = f"{HERE}:{existing}" if existing else str(HERE)
        for script in FINAL_SCRIPTS:
            with self.subTest(script=script):
                proc = subprocess.run(
                    [sys.executable, "-B", str(CERT_DIR / script), str(CERT_DIR)],
                    cwd=str(HERE.parent.parent),
                    env=env,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.PIPE,
                    text=True,
                    check=False,
                )
                self.assertEqual(
                    proc.returncode,
                    0,
                    msg=f"{script} failed (rc={proc.returncode}):\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}",
                )


if __name__ == "__main__":
    unittest.main()
