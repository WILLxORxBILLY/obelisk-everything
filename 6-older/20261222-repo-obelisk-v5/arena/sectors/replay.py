"""Deep replay of the sector-host experiments against their frozen outputs (NumPy and SciPy).

Each script is rerun and its output compared line by line with the committed file. Words and
verdicts must match exactly, so a recorded failure that starts passing is also a deviation.
Integers must agree exactly and decimals to two units in their last printed digit; tiny refinement residuals (below
1e-10) only need to stay tiny. Timing lines are ignored. About 8 minutes and a few GB of memory.
"""
import re
import subprocess
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
RUNS = [("hosts_sector.py", "hosts_sector.txt"), ("fold_reference.py", "fold_reference.txt"),
        ("exponents.py", "exponents.txt"), ("exponents_area.py", "exponents_area.txt"),
        ("fold_residual.py", "fold_residual.txt")]
NUMBER = re.compile(r"[-+]?(?:\d+\.\d*|\.\d+|\d+)(?:[eE][-+]?\d+)?")


def tolerance(token):
    mantissa, _, exponent = token.lower().partition("e")
    if "." not in mantissa and not exponent:
        return 0.0                      # counts and indices compare exactly
    places = len(mantissa.split(".")[1]) if "." in mantissa else 0
    return 2 * 10.0 ** (-places + (int(exponent) if exponent else 0))


def same_line(old, new):
    if NUMBER.sub("#", old) != NUMBER.sub("#", new):
        return False
    for a, b in zip(NUMBER.findall(old), NUMBER.findall(new)):
        x, y = float(a), float(b)
        if abs(x) < 1e-10 and abs(y) < 1e-10:
            continue
        if abs(x - y) > tolerance(a):
            return False
    return True


def main():
    failures = []
    for script, frozen in RUNS:
        run = subprocess.run([sys.executable, "-I", "-B", script], cwd=HERE, capture_output=True, text=True)
        if run.returncode != 0:
            failures.append(f"{script}: exit {run.returncode}: {run.stderr[-400:]}")
            continue
        keep = lambda text: [line for line in text.splitlines() if "elapsed" not in line]
        old, new = keep((HERE / frozen).read_text()), keep(run.stdout)
        if len(old) != len(new):
            failures.append(f"{script}: {len(new)} lines against {len(old)} frozen")
            continue
        bad = [(i, o, n) for i, (o, n) in enumerate(zip(old, new)) if not same_line(o, n)]
        if bad:
            i, o, n = bad[0]
            failures.append(f"{script}: {len(bad)} lines differ; first at {i + 1}:\n  frozen {o}\n  now    {n}")
        else:
            print(f"{script} reproduces {frozen} ({len(old)} lines)")
    if failures:
        print("\n".join(failures))
        sys.exit(1)


if __name__ == "__main__":
    main()
