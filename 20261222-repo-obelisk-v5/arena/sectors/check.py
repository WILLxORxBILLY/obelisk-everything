"""Fast gate check for the sector hosts (standard library only).

1. Exact: the radial stencil with centre radii annihilates rhat^m for m = 0, 1, 2 at every bin
   before the outer wall, the axis bin included, and fails for m = 3.
2. Exact: the two diagonal conventions used in this directory are the arena's. Equal halves give
   (2k+1)/(4n) on both sheets; integrated triangle volumes give (3k+2)/(6n) exterior and
   (3k+1)/(6n) interior.
3. Frozen records: the verdicts in exponents.txt, exponents_area.txt and fold_residual.txt are the
   recorded ones, including the expected failures, and the two conventions differ by at most
   3.1e-5 in any sector m >= 1 exponent at 2048 bins.

The deep replay (replay.py, NumPy and SciPy) recomputes those files and compares them line by line.
"""
import re
import sys
from fractions import Fraction as F
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import hosts as H  # noqa: E402


def radial_stencil():
    for m in range(4):
        N = 12
        u = [F(2 * i + 1, 2) ** m for i in range(N)]
        bad = []
        for i in range(N - 1):
            r = F(2 * i + 1, 2)
            row = (i + 1) * (u[i] - u[i + 1]) + (i * (u[i] - u[i - 1]) if i else 0) + m * m * r * u[i] / r ** 2
            if row != 0:
                bad.append(i)
        assert (not bad) == (m <= 2), (m, bad)
    print("exact: the centre-radius stencil annihilates rhat^m at every interior bin, axis included, "
          "for m = 0, 1, 2 and not for m = 3")


def diagonal_volumes():
    for n in (2, 4, 8, 16):
        half, tri = H.Cone3D(n), H.Cone3DExactArea(n)
        for k in range(n):
            assert half.vol[("E", k, k)] == half.vol[("I", k, k)] == F(2 * k + 1, 4 * n)
            assert tri.vol[("E", k, k)] == F(3 * k + 2, 6 * n)
            assert tri.vol[("I", k, k)] == F(3 * k + 1, 6 * n)
    print("exact: diagonal volumes are (2k+1)/(4n) with equal halves and (3k+2)/(6n), (3k+1)/(6n) "
          "with integrated areas, n = 2, 4, 8, 16")


def verdicts(path, pattern):
    rows = {}
    for line in (HERE / path).read_text().splitlines():
        m = re.match(pattern, line)
        if m:
            rows[(m.group(1).strip(), int(m.group(2)))] = m.groups()[2:]
    return rows


def finest(path):
    values, current = {}, None
    for line in (HERE / path).read_text().splitlines():
        m = re.match(r"## (.+?)\s+m=(\d)", line)
        if m:
            current = (m.group(1).strip(), int(m.group(2)))
            continue
        m = re.match(r"n= *2048\s+nu=([\d.]+)", line)
        if m and current:
            values[current] = float(m.group(1))
    return values


def frozen_records():
    half = verdicts("exponents.txt", r"^(\S+(?: \S+)?)\s+m=(\d)\s+forecast \S+\s+nu\(2048\) \S+\s+F1 (\S+)\s+F2 (conv|NOT CONVERGED)")
    assert len(half) == 26, len(half)
    f1_fail = {k for k, v in half.items() if v[0] == "FAIL"}
    f2_flag = {k for k, v in half.items() if v[1] != "conv"}
    assert f1_fail == {("slope30 ext", 1), ("slope40 ext", 1), ("cylinder", 0), ("cylinder", 1)}, f1_fail
    assert f2_flag == {("slope50 ext", 1), ("slope60 int", 0)}, f2_flag
    text = (HERE / "exponents.txt").read_text()
    assert len(re.findall(r"cone45 (?:ext|int) m=\d: nu \S+  F3 PASS", text)) == 6
    fine = dict(re.findall(r"(cone45 (?:ext|int) m=\d): nu \S+  F3 PASS  F3' (resolved|not resolved)", text))
    assert fine == {"cone45 ext m=0": "resolved", "cone45 ext m=1": "not resolved", "cone45 ext m=2": "not resolved",
                    "cone45 int m=0": "resolved", "cone45 int m=1": "resolved", "cone45 int m=2": "resolved"}, fine
    assert len(re.findall(r"forecast (?:increasing|decreasing): PASS", text)) == 4
    assert len(re.findall(r"for k>=8: PASS", text)) == 3

    tri = verdicts("exponents_area.txt", r"^(\S+(?: \S+)?)\s+m=(\d)\s+forecast \S+\s+nu\(2048\) \S+\s+F1 (\S+)\s+F2 (conv|NOT CONVERGED)")
    assert len(tri) == 12, len(tri)
    assert {k for k, v in tri.items() if v[0] == "FAIL"} == {("slope30 ext", 1), ("slope40 ext", 1)}
    assert {k for k, v in tri.items() if v[1] != "conv"} == {("cone45 ext", 1)}
    a, b = finest("exponents.txt"), finest("exponents_area.txt")
    shift = max(abs(b[k] - a[k]) for k in b)
    assert shift <= 3.1e-5, shift

    fold = (HERE / "fold_residual.txt").read_text().splitlines()
    graded = [line for line in fold if re.match(r"E2\.\d", line)]
    assert len(graded) == 18, len(graded)
    assert all(line.endswith("PASS") for line in graded if not line.startswith("E2.4")), graded
    e24 = [line for line in graded if line.startswith("E2.4")]
    assert len(e24) == 3 and all(line.count("[PASS]") == 3 and line.endswith("bulk-all exponent 2.0000 [FAIL]")
                                 for line in e24), e24
    print("frozen records: 6 of 6 cone rows pass with the recorded F3 and F3' verdicts; the four F1 misses (30 and 40 degree exterior m=1, cylinder "
          "m=0, 1) and two F2 flags (50 degree exterior m=1, 60 degree interior m=0) are as recorded")
    print(f"frozen records: with integrated areas the 45 degree exterior m=1 row fails F2, the 50 degree row "
          f"converges, and no sector m>=1 exponent moves by more than {shift:.1e} at 2048 bins")
    print("frozen records: the fold residual passes E2.1-E2.3 and E2.5; the bulk-all rows fail E2.4 in all "
          "three sectors, as recorded (18 graded lines)")


if __name__ == "__main__":
    radial_stencil()
    diagonal_volumes()
    frozen_records()
