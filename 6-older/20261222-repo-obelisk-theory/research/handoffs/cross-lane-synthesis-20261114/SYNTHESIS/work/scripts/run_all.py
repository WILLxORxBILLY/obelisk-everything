"""Run every check of 07_NEW_INVESTIGATION/work/scripts. Exit code 0 only if all pass.
Usage: python -I run_all.py [quick]"""
import subprocess
import sys
import os
import time

HERE = os.path.dirname(os.path.abspath(__file__))
quick = sys.argv[1:] == ["quick"]
scripts = [("check_one_over_r.py", True), ("check_limits.py", True), ("check_theorem1_exact.py", False),
           ("check_separation.py", False), ("check_particles.py", False), ("check_quantile.py", False), ("check_b_corrected.py", False)]
bad = []
for name, has_quick in scripts:
    t0 = time.time()
    args = [sys.executable, "-I", os.path.join(HERE, name)] + (["quick"] if (quick and has_quick) else [])
    p = subprocess.run(args, capture_output=True, text=True)
    last = [l for l in p.stdout.splitlines() if l.startswith("RESULT")]
    print(f"{name:28s} {time.time()-t0:6.1f}s  {last[-1] if last else 'NO RESULT LINE'}  (exit {p.returncode})")
    if p.returncode != 0:
        bad.append(name)
print("ALL SCRIPTS PASS" if not bad else f"FAILED: {bad}")
sys.exit(1 if bad else 0)
