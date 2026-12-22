"""Automated CI runner for fast verified proof checkers in engine/coherent_bridge/.

Executes the 11 fast (< 5 s each) tracked proof-certificate scripts with assertions
enabled (`-B`, no `-O`) and verifies the SHA-256 manifest of `certificates/spacing_triangle/`.
Heavy multi-minute checkers (`verify_three_level_witness.py`, `verify_off_center_witness.py`,
`verify_four_level_witness.py`, `verify_four_level_spacing.py`, `verify_spacing_triangle.py`)
remain runnable standalone on demand.
"""
from __future__ import annotations

import hashlib
import os
from pathlib import Path
import subprocess
import sys
import unittest

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent

FAST_VERIFY_SCRIPTS = (
    "verify_critical_comparison_optimization.py",
    "verify_critical_comparison_slack.py",
    "verify_critical_majorant_obstruction.py",
    "verify_critical_profile_sectors.py",
    "verify_endpoint_coherence_witness.py",
    "verify_eta3_three_mode.py",
    "verify_quartic_projection_face.py",
    "verify_quartic_residual_dual.py",
    "verify_signed_tilt_witness.py",
    "verify_signed_two_level_transfer.py",
    "certificates/spacing_triangle/verify_boundary_comparison.py",
)


class VerifiedCertificatesTests(unittest.TestCase):
    def test_spacing_triangle_sha256sums(self) -> None:
        cert_dir = HERE / "certificates" / "spacing_triangle"
        sums_path = cert_dir / "SHA256SUMS"
        self.assertTrue(sums_path.is_file(), "Missing spacing_triangle/SHA256SUMS")
        checked = 0
        for raw in sums_path.read_text(encoding="utf-8").splitlines():
            line = raw.strip()
            if not line:
                continue
            expected, filename = line.split(None, 1)
            target = cert_dir / filename.strip()
            self.assertTrue(target.is_file(), f"Missing listed file: {filename}")
            digest = hashlib.sha256(target.read_bytes()).hexdigest()
            self.assertEqual(digest, expected, f"SHA-256 mismatch for {filename}")
            checked += 1
        self.assertGreaterEqual(checked, 3)

    def test_fast_verify_scripts(self) -> None:
        env = os.environ.copy()
        existing = env.get("PYTHONPATH", "")
        env["PYTHONPATH"] = f"{ROOT}:{HERE}:{existing}" if existing else f"{ROOT}:{HERE}"
        for rel in FAST_VERIFY_SCRIPTS:
            with self.subTest(script=rel):
                proc = subprocess.run(
                    [sys.executable, "-B", str(HERE / rel)],
                    cwd=str(ROOT),
                    env=env,
                    stdout=subprocess.PIPE,
                    stderr=subprocess.PIPE,
                    text=True,
                    check=False,
                )
                self.assertEqual(
                    proc.returncode,
                    0,
                    msg=f"{rel} failed (rc={proc.returncode}):\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}",
                )


if __name__ == "__main__":
    unittest.main()
