"""Run every checker of tracker #226 (interface closure) and report.  Exit code 0 only if every check passes and
every planted error is caught.

    python -B run_all.py [nmax]

nmax (default 7) is the largest number of bands for the exact checks on the board.  check_minimal_state.py is always
run up to 12 bands at least (it is cheap), and check_obstruction.py up to 7 at most.
"""
import subprocess
import sys

nmax = sys.argv[1] if len(sys.argv) > 1 else "7"
jobs = [["check_obstruction.py", str(min(int(nmax), 7))], ["check_depth.py"], ["check_lower_bound.py", nmax],
        ["check_band_resolved.py", nmax], ["check_minimal_state.py", str(max(int(nmax), 12))], ["check_equality.py"]]
bad = 0
lines = []
for job in jobs:
    r = subprocess.run([sys.executable, "-B"] + job, capture_output=True, text=True)
    last = [l for l in r.stdout.splitlines() if l.strip()][-1] if r.stdout.strip() else "(no output)"
    lines.append(f"{'PASS' if r.returncode == 0 else 'FAIL'}  {last}")
    if r.returncode != 0:
        bad += 1
        sys.stdout.write(r.stdout[-4000:])
        sys.stderr.write(r.stderr[-4000:])
print("\n".join(lines))
print("ALL PASS" if bad == 0 else f"{bad} checker(s) FAILED")
sys.exit(1 if bad else 0)
