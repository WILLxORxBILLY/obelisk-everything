#!/usr/bin/env python3
"""Unified pure-stdlib exact rational verification for paper-09."""
import pathlib
import subprocess
import sys
import tempfile

HERE = pathlib.Path(__file__).resolve().parent
SCRIPTS = [
    "reproduce_finding.py",
    "reproduce_multipartite.py",
    "reproduce_all_orders.py",
    "reproduce_single_copy.py",
]

def main() -> None:
    for name in SCRIPTS:
        script = HERE / name
        with tempfile.TemporaryDirectory() as tmp:
            proc = subprocess.run(
                [sys.executable, "-B", str(script)],
                cwd=tmp,
                capture_output=True,
                text=True,
                check=True,
            )
            assert not proc.stderr, f"Unexpected stderr in {name}: {proc.stderr}"
            print(f"[PASS] {name} ({len(proc.stdout.splitlines())} lines verified)")
    print("ALL PAPER-09 EXACT RATIONAL VERIFICATIONS PASSED")

if __name__ == "__main__":
    main()
