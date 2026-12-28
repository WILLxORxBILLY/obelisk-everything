"""Hash-verified launcher for `run.py --phase test` (added after the sealed run; run.py is untouched).

run.py is sealed (seal.sha256), so the check lives here rather than inside it. Refuses to start the test phase
unless run.py, prepare.py and grid.npz match the recorded hashes (seal.sha256 for run.py, data_hashes.json for
the rest). Does not change any dev/test logic.
Usage:  .venv/bin/python lab/intel_port_forecast/run_test_checked.py
"""
import hashlib
import json
import runpy
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent


def sha(name):
    p = HERE / name
    if not p.is_file():
        raise SystemExit(f"{name} is missing (grid.npz is not in git: regenerate it with prepare.py, see README)")
    return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    rec = json.loads((HERE / "data_hashes.json").read_text())["sha256"]
    seal = (HERE / "seal.sha256").read_text().split()[0]
    bad = [f"{n}: {sha(n)} != recorded {rec[n]}" for n in ("grid.npz", "prepare.py", "run.py") if sha(n) != rec[n]]
    if sha("run.py") != seal:
        bad.append(f"run.py: {sha('run.py')} != seal.sha256 {seal}")
    if bad:
        raise SystemExit("refusing to run the test phase, hash mismatch:\n  " + "\n  ".join(bad))
    sys.argv = [str(HERE / "run.py"), "--phase", "test"]
    runpy.run_path(str(HERE / "run.py"), run_name="__main__")


if __name__ == "__main__":
    main()
