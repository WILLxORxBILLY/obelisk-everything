"""Tracker #221: checks for C-095 parts (2) and (3), the reading V as a shadow.

Agent-written 2026-11-14 (alpha-trion for the head session b7231f99). Standard library only.
Exact rational arithmetic where the statement is algebraic; floats (stated tolerance) only for
entropies, which are not rational. No Lean here: the full derivation and its Lean are being done
under tracker #225 (branch claude/stokes-hermitian-cone-c382c2, not merged, not touched here).

The is/isn't block of C-082 (Obelisk/ConeStateSpace.lean, blockM): B = 1/2 [[t+z, x],[x, t-z]] with
t = 1 - h (h the weight on "neither", t the depth below A), r^2 = x^2 + z^2.
Corrected 2026-11-14 (tracker #221, starscream's review findings 2 and 10): the normalised block B/(1 - h) is the
conditional block omega, not C-082's table rho; V3c and V3d now compute both V = 0 blocks; V3f and V3g added.
"""
from fractions import Fraction as Fr
import math, random, sys

fails = 0
def check(name, ok):
    global fails
    print(("PASS " if ok else "FAIL ") + name)
    if not ok:
        fails += 1

def det(t, z, x):
    return ((t + z) / 2) * ((t - z) / 2) - (x / 2) ** 2

rng = random.Random(221)
rat = lambda: Fr(rng.randint(-40, 40), rng.randint(1, 40))

# (2a) det B = (t^2 - r^2)/4, exactly.
ok = True
for _ in range(500):
    t, z, x = rat(), rat(), rat()
    ok &= det(t, z, x) == (t * t - (x * x + z * z)) / 4
check("V2a det B = ((1-h)^2 - r^2)/4, 500 exact rational cases", ok)

# (2b) eigenvalues (t +- r)/2: trace t and det (t^2-r^2)/4 fix them; on Pythagorean r check exactly that
# B - (t - r)/2 I is singular and B has no negative eigenvalue iff r <= t.
ok = True
for (a, b, c) in [(3, 4, 5), (5, 12, 13), (8, 15, 17), (7, 24, 25)]:
    for k in [Fr(1, 10), Fr(1, 3), Fr(1, 1)]:
        z, x, r = Fr(a) * k / c, Fr(b) * k / c, k
        for t in [Fr(1, 2), Fr(1, 1), Fr(1, 20), r]:
            lo, hi = (t - r) / 2, (t + r) / 2
            ok &= det(t - 2 * lo, z, x) == 0 and det(t - 2 * hi, z, x) == 0
            ok &= ((lo >= 0) == (r <= t))
check("V2b eigenvalues (t - r)/2 and (t + r)/2; no negative eigenvalue iff r <= 1 - h (exact)", ok)

# (2c) dividing by the trace: omega = B/t (the conditional block; the code below calls it rho) = 1/2 (I + s.sigma) with s = (x, z)/t; V = s.n = z/t, across = x/t.
ok = True
for _ in range(300):
    t = Fr(rng.randint(1, 40), 40)
    z, x = rat() * t / 50, rat() * t / 50
    if x * x + z * z > t * t:
        continue
    rho = [[(t + z) / 2 / t, x / 2 / t], [x / 2 / t, (t - z) / 2 / t]]
    sx, sz = x / t, z / t
    ok &= rho[0][0] == (1 + sz) / 2 and rho[1][1] == (1 - sz) / 2 and rho[0][1] == sx / 2
    ok &= sx * sx + sz * sz <= 1
check("V2c omega = B/(1-h) = 1/2 (I + s.sigma), |s| = r/(1-h) <= 1; V = z/(1-h), across = x/(1-h) (exact)", ok)

# (3) reading along unit axis m: weights (1 +- s.m)/2; along n = is-versus-isn't they are (1 +- V)/2.
def h2(p):
    return 0.0 if p in (0, 1) else -(p * math.log2(p) + (1 - p) * math.log2(1 - p))

ok = True
for _ in range(300):
    t = Fr(rng.randint(1, 40), 40)
    z, x = rat() * t / 50, rat() * t / 50
    if x * x + z * z > t * t:
        continue
    sz = z / t
    rho00 = (t + z) / 2 / t
    ok &= rho00 == (1 + sz) / 2 and 1 - rho00 == (1 - sz) / 2
check("V3a the is/isn't reading has weights (1 + V)/2, (1 - V)/2 (exact)", ok)

ok = True
worst = 0.0
for _ in range(2000):
    sn = rng.random()
    ang = rng.random() * 2 * math.pi
    sx, sz = sn * math.cos(ang), sn * math.sin(ang)
    own = h2((1 + sn) / 2)                       # spectral entropy: eigenvalues (1 +- |s|)/2
    V = sz
    read = h2((1 + V) / 2)
    ok &= read >= own - 1e-12                    # what one reading hides is >= 0
    best = min(h2((1 + (sx * math.cos(a) + sz * math.sin(a))) / 2) for a in
               [2 * math.pi * i / 3600 for i in range(3600)])
    worst = max(worst, abs(best - own))
ok &= worst < 1e-5
check(f"V3b the block's own entropy h2((1+|s|)/2) <= reading entropy h2((1+V)/2); it is the least over axes (grid of 3600 axes, worst gap {worst:.1e})", ok)

# The two V = 0 cases, built from (z, x, h) and computed, not asserted (tracker #221, starscream's review
# finding 10, 2026-11-14: V3c and V3d first compared constants with themselves, h2(1/2) == 1 and h2(1.0) == 0).
# omega = B/(1 - h) is the normalised is/isn't block (the state given that the answer is not "neither"); it is not
# C-082's 3x3 table rho (review finding 2).
def block(t, z, x):
    return [[(t + z) / 2, x / 2], [x / 2, (t - z) / 2]]

def eig2(m):                       # eigenvalues of a real symmetric 2x2 matrix
    a, b, d = float(m[0][0]), float(m[0][1]), float(m[1][1])
    mid, rad = (a + d) / 2, math.hypot((a - d) / 2, b)
    return [mid + rad, mid - rad]

def H(ws):                         # Shannon / spectral entropy in bits of a list of weights
    return 0.0 - sum(w * math.log2(w) for w in ws if w > 1e-15)

def v0_case(t, z, x):
    B = block(t, z, x)
    om = [[B[i][j] / t for j in range(2)] for i in range(2)]
    V = z / t
    reading = H([float(om[0][0]), float(om[1][1])])    # yes/no along n: weights (1 + V)/2, (1 - V)/2
    own = H(eig2(om))                                   # the block's spectral entropy
    return V, reading, own

h = Fr(2, 5); t = 1 - h
V, rd, own = v0_case(t, Fr(0), Fr(0))                   # centre line: r = 0
check(f"V3c centre line (z = x = 0, h = 2/5): V = {V}, reading {rd:.12f} bit, block's own {own:.12f} bit (both 1)",
      V == 0 and abs(rd - 1) < 1e-12 and abs(own - 1) < 1e-12)
V, rd, own = v0_case(t, Fr(0), t)                       # standing across on the boundary: x = 1 - h, r = 1 - h
check(f"V3d standing across on the boundary (z = 0, x = 1 - h): V = {V}, reading {rd:.12f} bit, block's own {own:.12f} bit (1 and 0)",
      V == 0 and abs(rd - 1) < 1e-12 and abs(own) < 1e-12)
rho = [[Fr(1, 2), Fr(1, 2)], [Fr(1, 2), Fr(1, 2)]]
check("V3e [[1,1],[1,1]]/2 has det 0 and trace 1 (pure; eigenvalues 1, 0)", rho[0][0] * rho[1][1] - rho[0][1] ** 2 == 0)

# (3.5) The table's own entropy is a different number (review finding 2). The 3x3 tables used here are block
# diagonal after swapping outcomes 1 and 2, so their eigenvalues come from eig2 and one diagonal entry.
def table_entropy(r00, r11, r22, r02):     # table [[r00, 0, r02], [0, r11, 0], [r02, 0, r22]]
    return H(eig2([[r00, r02], [r02, r22]]) + [float(r11)])

T1 = table_entropy(Fr(1, 4), Fr(1, 4), Fr(1, 2), Fr(0))
check(f"V3f the centre-line table diag(1/4, 1/4, 1/2) (z = x = 0, h = 1/2) has {T1:.12f} bits, not 1; its block omega = I/2 has {v0_case(Fr(1,2), Fr(0), Fr(0))[2]:.12f}",
      abs(T1 - 1.5) < 1e-12 and abs(v0_case(Fr(1, 2), Fr(0), Fr(0))[2] - 1) < 1e-12)
T2 = table_entropy(Fr(1, 4), Fr(1, 4), Fr(1, 2), Fr(1, 4))
ev = eig2([[Fr(1, 4), Fr(1, 4)], [Fr(1, 4), Fr(1, 2)]]) + [0.25]
check(f"V3g the same point with rho02 = 1/4 is still a table (eigenvalues {', '.join(f'{e:.6f}' for e in sorted(ev))}, all >= 0) and has {T2:.6f} bits: the point does not fix the table's entropy",
      min(ev) >= 0 and abs(sum(ev) - 1) < 1e-12 and abs(T2 - T1) > 0.1)

print(f"SUMMARY v_shadow_check: {fails} failed")
sys.exit(1 if fails else 0)
