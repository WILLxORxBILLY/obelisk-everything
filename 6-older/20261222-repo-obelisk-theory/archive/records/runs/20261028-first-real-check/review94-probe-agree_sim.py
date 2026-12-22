"""tracker #94 review probe (starscream): rebuild predictions94 S6's uncommitted desk simulation on made-up
steps only (no real read, no key). Two readers, two coordinates per step, standardised step changes correlated
at r between readers, independent between coordinates; a coordinate moves if |z| > c, c set so that about a
third of steps move under each reader; classes still / with (moved, nothing rises) / against (anything rises).
Also the same with the readers' moved shares unequal, and the S2.1 / S0.8 arithmetic."""
import random, math
from statistics import NormalDist
N = NormalDist()
def classes(z, c):
    rises = any(x > c for x in z); falls = any(x < -c for x in z)
    if not (rises or falls): return 0
    return 2 if rises else 1
def run(r, c1, c2, n=200000, seed=1):
    rng = random.Random(seed)
    t = [[0]*3 for _ in range(3)]
    s = math.sqrt(1 - r*r)
    for _ in range(n):
        a = [rng.gauss(0, 1) for _ in range(2)]
        b = [r*x + s*rng.gauss(0, 1) for x in a]
        t[classes(a, c1)][classes(b, c2)] += 1
    po = sum(t[i][i] for i in range(3)) / n
    r1 = [sum(t[i]) / n for i in range(3)]; r2 = [sum(t[i][j] for i in range(3)) / n for j in range(3)]
    pe = sum(r1[i]*r2[i] for i in range(3))
    k = (po - pe) / (1 - pe)
    union = n - t[0][0]; same = t[1][1] + t[2][2]
    return po, pe, k, same/union, r1, r2
p = 1 - math.sqrt(2/3); c = N.inv_cdf(1 - p/2)
print(f'c for one third moved: {c:.3f}')
for r in (0.3, 0.5, 0.7, 0.9):
    po, pe, k, sh, r1, r2 = run(r, c, c)
    print(f'r={r}: raw {po:.3f} chance {pe:.3f} kappa {k:.3f} same-class/union-moved {sh:.3f}  shares R1 {[round(x,3) for x in r1]}')
# R2 moving fewer steps (about 17 of 60) than R1 (19 of 60)
p2 = 1 - math.sqrt(1 - 17/60); c2 = N.inv_cdf(1 - p2/2)
for r in (0.35, 0.5, 0.65):
    po, pe, k, sh, r1, r2 = run(r, c, c2, seed=2)
    print(f'unequal shares r={r}: raw {po:.3f} chance {pe:.3f} kappa {k:.3f} same/union {sh:.3f}')
# shares of R1 (41 still, 6 with, 13 against)
print('chance at R1 shares, identical marginals:', round((41**2 + 6**2 + 13**2) / 3600, 4))
# predictions arithmetic
print('S2.1 central from its own formula:', round(1 - 0.94*0.72*0.98, 4))
for v, d, o in ((0.835, 0.95, 0.79),):
    print('S0.8 implied by S0.1/S0.2/S0.4 centrals (independent):', round(1 - v*d*o, 3))
# the 38 s threshold
print('time-projection threshold (s):', round(8640*4/913, 2), ' remaining-only:', round(8640*4/872, 2))
