"""Track 3 runner: runs Part A (what binds a field; what empties A) and Part B (a turning absorber and the switch)
one after the other with the same interpreter and the -B flag, prints their output, and ends with
"SUMMARY Track 3: <passed>/<total> checks passed". Exits non-zero if either part fails.
Candidate mathematics; nothing here is adopted theory.
Run: /Users/will/Developer/obelisk/package/.venv/bin/python -B track3_verify.py   (from any directory)
"""
import os
import re
import subprocess
import sys
import time

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
PARTS = ["track3_partA_binding.py", "track3_partB_rotation.py"]


def main():
    t0 = time.time()
    passed = total = 0
    codes = []
    for name in PARTS:
        print("=" * 30 + " " + name + " " + "=" * 30, flush=True)
        proc = subprocess.run([sys.executable, "-B", os.path.join(HERE, name)], cwd=HERE,
                              stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        sys.stdout.write(proc.stdout)
        sys.stdout.flush()
        m = re.findall(r"SUMMARY Track 3 Part [AB]: (\d+)/(\d+) checks passed", proc.stdout)
        if m:
            passed += int(m[-1][0]); total += int(m[-1][1])
        else:
            print("runner: no summary line from %s" % name)
            codes.append(1)
        codes.append(proc.returncode)
        print("runner: %s exit code %d" % (name, proc.returncode), flush=True)
    print("runner: total runtime %.1f s" % (time.time() - t0))
    print("SUMMARY Track 3: %d/%d checks passed" % (passed, total))
    ok = all(c == 0 for c in codes) and passed == total and total > 0
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
