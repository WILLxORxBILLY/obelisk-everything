#!/usr/bin/env python3
"""Track 2 runner (agent-written scratch, 2026-11-14, unfiled, outside the repository).

Runs Part A (track2_partA_analysis.py) and then Part B (track2_partB_fixtures.py), each with the same
interpreter and the -B flag, prints their output, and ends with one line
    SUMMARY Track 2: <passed>/<total> checks passed
summed from the parts' own SUMMARY lines. Exits non-zero if either part fails or its summary is missing.
Candidate mathematics only; checked numbers show the arithmetic is right, not that any model is Will's theory.

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track2_verify.py
"""
import os
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
PARTS = [("Part A", "track2_partA_analysis.py"), ("Part B", "track2_partB_fixtures.py")]
PAT = re.compile(r"^SUMMARY Part [AB] \(T2[ab]\): (\d+)/(\d+) checks passed\s*$")


def main():
    t0 = time.time()
    passed = total = 0
    bad = False
    for label, fname in PARTS:
        path = os.path.join(HERE, fname)
        print(f"===== Track 2, {label}: {fname} =====", flush=True)
        proc = subprocess.Popen([sys.executable, "-B", path], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True)
        found = None
        for line in proc.stdout:
            print(line, end="", flush=True)
            m = PAT.match(line.strip())
            if m:
                found = (int(m.group(1)), int(m.group(2)))
        rc = proc.wait()
        if found is None:
            print(f"!! {label}: no summary line found (exit code {rc})", flush=True)
            bad = True
            continue
        passed += found[0]
        total += found[1]
        if rc != 0 or found[0] != found[1]:
            print(f"!! {label}: exit code {rc}, {found[0]}/{found[1]} passed", flush=True)
            bad = True
    print(f"runner wall time {time.time() - t0:.1f} s")
    print(f"SUMMARY Track 2: {passed}/{total} checks passed")
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
