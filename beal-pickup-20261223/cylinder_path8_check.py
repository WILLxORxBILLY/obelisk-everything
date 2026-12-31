"""Independent check (own code) of the published n = 8 path allocation on GF(2)^8, tau = 2/7.
Actors: A = transvection about e0 (toggles bit 0 iff bit 1), B = about e2 (toggles bit 2 iff bit 3);
law A 1/7, B 6/7.  Edge counts per path edge e = (k, k+1): h (2 x squares), a (A-only pairs), b (B-only pairs)."""
from fractions import Fraction as Fr
from itertools import combinations
h = [6, 6, 4, 4, 4, 4, 4]; a = [4, 4, 6, 6, 6, 6, 0]; b = [3, 3, 5, 5, 5, 5, 6]
N = 256; n = 8
def Bf(x, y):
    s = 0
    for i in range(4): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
T = lambda v, x: x ^ (v if Bf(v, x) else 0)
assert all(T(1, x) == (x ^ 1 if (x >> 1) & 1 else x) for x in range(N))
assert all(T(4, x) == (x ^ 4 if (x >> 3) & 1 else x) for x in range(N))
sq = sorted({min(x, x ^ 1, x ^ 4, x ^ 5) for x in range(N) if (x >> 1) & 1 and (x >> 3) & 1})
ap = sorted({min(x, x ^ 1) for x in range(N) if (x >> 1) & 1 and not (x >> 3) & 1})
bp = sorted({min(x, x ^ 4) for x in range(N) if not (x >> 1) & 1 and (x >> 3) & 1})
fx = [x for x in range(N) if not (x >> 1) & 1 and not (x >> 3) & 1]
assert (len(sq), len(ap), len(bp), len(fx)) == (16, 32, 32, 64)
site = {}
for e in range(7):
    u, v = e, e + 1
    for _ in range(h[e] // 2):
        x = sq.pop(); site[x] = site[x ^ 5] = u; site[x ^ 1] = site[x ^ 4] = v
    for _ in range(a[e]):
        x = ap.pop(); site[x] = u; site[x ^ 1] = v
    for _ in range(b[e]):
        x = bp.pop(); site[x] = u; site[x ^ 4] = v
assert not sq and not ap and not bp
for s in range(n):
    while sum(1 for x in site if site[x] == s) < 32: site[fx.pop()] = s
assert not fx and len(site) == N
law = [(1, Fr(1, 7)), (4, Fr(6, 7))]
ok = True
for s in range(n):
    xs = [x for x in range(N) if site[x] == s]
    row = [Fr(0)] * n
    for x in xs:
        for v, q in law: row[site[T(v, x)]] += q / len(xs)
    want = [Fr(2, 7) if abs(t - s) == 1 else Fr(0) for t in range(n)]
    want[s] = 1 - sum(want)
    ok &= row == want
def is_coset(xs):
    z = [x ^ xs[0] for x in xs]; S = set(z)
    return all((p ^ q) in S for p in z for q in z)
print("n = 8 path on GF(2)^8, tau = 2/7, from the published counts: every one-tick entry exact:", ok)
print("blocks that are cosets of a subspace:", sum(is_coset([x for x in range(N) if site[x] == s]) for s in range(n)), "of 8")
