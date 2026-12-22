#!/usr/bin/env python3
"""tracker #214: undo simulate.py. Unstages and deletes the dummy files it created, and restores every tracked file it
or `make pins` changed to the committed version. Leaves the simulation's logs in place.

    python3 records/runs/20261113-stable-refs/revert.py [FOLDER]   # the simulation's folder; default simulation
"""
from __future__ import annotations

import json
import shutil
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
CREATED = Path(__file__).resolve().parent / (sys.argv[1] if len(sys.argv) > 1 else "simulation") / "created.json"
# simulate.py writes the names it took to simulation/created.json; run 1 (before that file) used these.
if CREATED.is_file():
    _names = json.loads(CREATED.read_text(encoding="utf-8"))
    NEW = [_names["record"], _names["run"] + "/RESULTS.md"]
    UNTRACKED = [_names["draft"]]
else:
    NEW = ["theory/conjectures/C-999-dummy-for-tracker-214.md", "records/runs/20261113-sim-214-dummy/RESULTS.md"]
    UNTRACKED = ["theory/conjectures/C-998-draft.md"]
RESTORE = ["theory/CURRENT-POSITION.md", "theory/THEORY.md", "theory/APPROVALS.jsonl", "theory/CLAIMS.jsonl",
           "theory/CLAIMS-refused.jsonl", "theory/conjectures/README.md", "records/runs/INDEX.md"]


def main() -> int:
    subprocess.run(["git", "rm", "-q", "--cached", "--ignore-unmatch", *NEW], cwd=ROOT, check=True)
    for rel in NEW + UNTRACKED:
        (ROOT / rel).unlink(missing_ok=True)
    shutil.rmtree(ROOT / "records/runs/20261113-sim-214-dummy", ignore_errors=True)
    subprocess.run(["git", "checkout", "--", *RESTORE], cwd=ROOT, check=True)
    print(subprocess.run(["git", "status", "--short"], cwd=ROOT, capture_output=True, text=True).stdout or "clean")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
