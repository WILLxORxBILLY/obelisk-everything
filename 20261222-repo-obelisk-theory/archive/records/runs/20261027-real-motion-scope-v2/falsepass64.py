# SPDX-License-Identifier: MIT
"""tracker #64, post-hoc (written while the pilot ran; not a pre-registered prediction beyond SCOPE-V2 §1's
4.1% / 4.7%): false-pass rates of the motion check M and the drift check G1, per stand, when the looks are
stationary (M) or a straight line at constant speed (G1), under the reader's blur (height and departure each
N(0, s^2), azimuth exact). A straight constant-speed path leaves only noise in the line fit, so both are
noise-only computations; no flow call. Compared: #43's form in (x, y, h) with chi-square(3) / chi-square(3L-6),
and SCOPE-V2 §3.6's form in (height, departure) with chi-square(2) / chi-square(2L-4); check sigma x1.0 and
x1.25. Also #29's isotropic (x, y, h) blur under #43's form, the case #43's thresholds were built for.
Usage: /usr/bin/python3 falsepass64.py [DRAWS]
"""
import math
import random
import sys

DRAWS = int(sys.argv[1]) if len(sys.argv) > 1 else 200000
CHI = {2: 9.210, 3: 11.345, 4: 13.277, 6: 16.812}


def line_sse(pts):
    n = len(pts)
    tm = (n - 1) / 2.0
    stt = sum((t - tm) ** 2 for t in range(n))
    s = 0.0
    for c in range(len(pts[0])):
        y = [p[c] for p in pts]
        ym = sum(y) / n
        b = sum((t - tm) * (v - ym) for t, v in enumerate(y)) / stt
        s += sum((v - ym - b * (t - tm)) ** 2 for t, v in enumerate(y))
    return s


def look(rng, blur):
    """Error of one look, in (x, y, h) with the stand at azimuth 0 (x radial), and in (h, d)."""
    if blur == "iso3":
        ex, ey, eh = rng.gauss(0, 1), rng.gauss(0, 1), rng.gauss(0, 1)
        return (ex, ey, eh), (eh, ex + eh)       # d = r - 1 + h, r error = ex to first order
    eh, ed = rng.gauss(0, 1), rng.gauss(0, 1)
    return (ed - eh, 0.0, eh), (eh, ed)           # r = d + 1 - h


rng = random.Random("falsepass64")
print(f"falsepass64 (tracker #64): {DRAWS} draws per row; rates in % (target 1%)")
print("blur    form   fac    M (first vs last look)              G1 (4 looks)")
for blur in ("iso3", "reader"):
    for form in ("xyz", "hd"):
        for fac in (1.0, 1.25):
            m = g = 0
            for _ in range(DRAWS):
                L = [look(rng, blur) for _ in range(4)]
                k = 0 if form == "xyz" else 1
                pts = [p[k] for p in L]
                dm = sum((pts[3][c] - pts[0][c]) ** 2 for c in range(len(pts[0]))) / (2 * fac * fac)
                m += dm > (CHI[3] if form == "xyz" else CHI[2])
                g += line_sse(pts) / (fac * fac) > (CHI[6] if form == "xyz" else CHI[4])
            print(f"{blur:7s} {form:5s}  x{fac:<4}  {100.0 * m / DRAWS:6.2f}                              {100.0 * g / DRAWS:6.2f}")
