"""Run the four checkers of the third part and print one summary.  tracker #226 (third part).

Agent-written 2026-11-14.  Candidate mathematics about the records' encoding; adopts nothing.

Run:  python -B run_all.py            (about 15 seconds; exit code 0 only if every checker passes)
The computed tables are made separately:  python -B compare_states.py   (about a minute and a half; writes tables.txt)
"""
import os
import subprocess
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
CHECKERS = ("check_horizon.py", "check_delay.py", "check_encoding.py", "audit_paired.py")


def main():
    results = []
    for name in CHECKERS:
        print(f"==== {name}", flush=True)
        done = subprocess.run([sys.executable, "-B", os.path.join(HERE, name)], cwd=HERE, capture_output=True, text=True)
        print(done.stdout, end="")
        if done.stderr.strip():
            print(done.stderr, end="")
        last = done.stdout.strip().splitlines()[-1] if done.stdout.strip() else "(no output)"
        results.append((name, done.returncode, last))
    print("==== summary")
    for name, code, last in results:
        print(f"  {'pass' if code == 0 else 'FAIL'}  {last}")
    ok = all(code == 0 for _, code, _ in results)
    print("run_all:", "ALL PASS" if ok else "FAILED")
    return 0 if ok else 1


if __name__ == '__main__':
    sys.exit(main())
