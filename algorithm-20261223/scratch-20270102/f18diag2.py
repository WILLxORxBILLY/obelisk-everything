from fractions import Fraction as Fr
import math
exec(open('f18diag.py').read().split("tv = lambda")[0])
C = 1.0
for r in range(1, 300): C /= 1 + 2.0**-r
def pinf(j): return C / math.prod(2.0**r - 1 for r in range(1, j + 1))
def tvinf(d):
    m = len(d) - 1
    s = sum(abs(float(d[j]) - pinf(j)) for j in range(m + 1))
    tail = 1.0 - sum(pinf(j) for j in range(m + 1))
    return (s + tail) / 2
table = {1: (1, 0.322310), 2: (3, 0.253995), 3: (5, 0.192472), 4: (7, 0.184638), 5: (9, 0.173187), 6: (11, 0.187882),
         7: (13, 0.257955), 8: (15, 0.275645), 9: (18, 0.279834), 10: (20, 0.279691), 16: (32, 0.279615)}
for m, (bt, be) in table.items():
    D = dist_after(m, 2 * m, m)
    errs = {t: tvinf(D[t]) for t in range(0, 2 * m + 1)}
    tbest = min(errs, key=errs.get)
    mix = [Fr(1, 6) * x + Fr(1, 2) * y + Fr(1, 3) * z for x, y, z in zip(D[max(2 * m - 2, 0)], D[2 * m - 1], D[2 * m])]
    print(m, "best t", tbest, "(table", bt, ")", f"err*2^m {errs[tbest] * 2**m:.6f} (table {be})", f"mix*4^m/m {tvinf(mix) * 4**m / m:.3f}")
