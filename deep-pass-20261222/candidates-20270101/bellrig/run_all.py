#!/usr/bin/env python3
"""run_all.py -- replay every check of the bellrig dossier in order (about one minute).
Run: python3 run_all.py [REPO]     (REPO defaults to /home/user/obelisk-everything; only pins.py reads it)
Writes run_all.log; each script writes its own .log / .json next to this file.
"""
import os
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
STEPS = ["selftest_core.py", "check_lemma.py", "check_pure.py", "check_mixed.py", "check_ideal.py",
         "protocol_reading.py", "draw_figure.py", "pins.py", "make_results.py"]
lines = []
ok = True
for s in STEPS:
    t0 = time.time()
    args = [sys.executable, os.path.join(HERE, s)] + (sys.argv[1:] if s == "pins.py" else [])
    r = subprocess.run(args, capture_output=True, text=True, cwd=HERE)
    tail = (r.stdout.strip().splitlines() or [""])[-1]
    lines.append(f"{'OK  ' if r.returncode == 0 else 'FAIL'} {s:22s} {time.time() - t0:6.1f}s  {tail[:110]}")
    ok &= r.returncode == 0
    print(lines[-1], flush=True)
lines.append("ALL OK" if ok else "SOME STEP FAILED")
print(lines[-1])
with open(os.path.join(HERE, "run_all.log"), "w") as fh:
    fh.write("\n".join(lines) + "\n")
sys.exit(0 if ok else 1)
