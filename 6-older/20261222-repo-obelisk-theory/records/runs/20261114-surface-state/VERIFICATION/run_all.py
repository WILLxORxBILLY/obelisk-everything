"""Run every checker of tracker #226 and report.  Exit code 0 only if every check passes and
every planted error is caught.

    python -B run_all.py [nmax] [path to the filed trunk_model.py, optional]

nmax (default 7) is the largest number of bands for the exact classification checks.
"""
import subprocess
import sys

nmax = sys.argv[1] if len(sys.argv) > 1 else "7"
extra = sys.argv[2:3]
jobs = [["check_exchange.py", nmax], ["check_answer_only.py", str(min(int(nmax), 6))], ["check_landscape.py"] + extra,
        ["check_fold_identity.py"], ["check_table.py"], ["check_wider_moves.py"], ["check_whole_board.py", str(min(int(nmax), 6))],
        ["check_sides_apart.py", str(min(int(nmax), 6))], ["check_trade_and_answer.py", str(min(int(nmax), 6))]]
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
