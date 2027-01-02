"""Track 4 runner (revised after review, 2026-11-14).

Runs Part A (agent as a connection on links) and Part B (collective memory from
memoryless places) one after the other with the same interpreter and the -B flag,
prints their output, and ends with "SUMMARY Track 4: <passed>/<total> checks passed".
Exits non-zero if either part fails.  Candidate mathematics only; nothing adopted.

Run:  /Users/will/Developer/obelisk/package/.venv/bin/python -B track4_verify.py
"""
import os
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
PARTS = ["track4_partA_agents.py", "track4_partB_memory.py"]

t0 = time.time()
passed = total = 0
codes = []
for part in PARTS:
    print(f"######## {part}", flush=True)
    proc = subprocess.run([sys.executable, "-B", os.path.join(HERE, part)], cwd=HERE,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
    sys.stdout.write(proc.stdout)
    sys.stdout.flush()
    m = re.findall(r"^SUMMARY T4[ab]: (\d+)/(\d+) checks passed", proc.stdout, re.M)
    if m:
        passed += int(m[-1][0]); total += int(m[-1][1])
    else:
        print(f"[runner] no summary line from {part}")
    codes.append(proc.returncode)
    print(f"######## {part}: exit code {proc.returncode}", flush=True)
print(f"runner wall time {time.time() - t0:.1f} s")
print(f"SUMMARY Track 4: {passed}/{total} checks passed")
sys.exit(0 if all(c == 0 for c in codes) and total > 0 and passed == total else 1)
