"""Many readings at once, in the full family, under its own weight (uniform on the nonzero meanings). For k probes
that are independent (none a sum of others), count the reading patterns of a uniform nonzero w: each of the 2^k
patterns should occur N/2^k times, except the all-silent pattern, which occurs N/2^k - 1 times. For dependent probes
the patterns obey the same sums as the probes. Own code, Python 3, exhaustive over every independent set of k probes
at N = 16 (k = 1..4) and over random independent sets at N = 64 (k = 1..6)."""
import random
from itertools import combinations
random.seed(20261226)
def space(k):
    def B(u, v):
        s = 0
        for i in range(k):
            a, b = (u >> 2 * i) & 1, (u >> 2 * i + 1) & 1
            c, d = (v >> 2 * i) & 1, (v >> 2 * i + 1) & 1
            s ^= (a & d) ^ (b & c)
        return s
    return list(range(2 ** (2 * k))), B
def rank(vs):
    sp = {0}
    for x in vs: sp |= {y ^ x for y in sp}
    return len(sp)
ok = True
def check(name, c):
    global ok
    ok &= c; print(('PASS ' if c else 'FAIL ') + name)
for kk, exhaustive in ((2, True), (3, False)):
    P, B = space(kk); N = len(P); nz = P[1:]
    for k in range(1, 2 * kk + 1):
        sets = [s for s in combinations(nz, k) if rank(s) == 2 ** k] if exhaustive else \
               [s for s in (tuple(random.sample(nz, k)) for _ in range(200)) if rank(s) == 2 ** k][:40]
        good = True
        for s in sets:
            cnt = {}
            for w in nz:
                pat = tuple(B(p, w) for p in s); cnt[pat] = cnt.get(pat, 0) + 1
            zero = tuple([0] * k)
            from itertools import product as _pr
            good &= all(cnt.get(pat, 0) == N // 2 ** k - (1 if pat == zero else 0) for pat in _pr((0, 1), repeat=k))
        check(' N = %d, %d independent probes (%d sets): every reading pattern occurs N/2^k = %d times, the all-silent one once fewer (with a full set of probes: never)'
              % (N, k, len(sets), N // 2 ** k), good and len(sets) > 0)
    # dependent probes: the reading of p + q is the sum of the readings of p and q
    good = all((B(p ^ q, w)) == (B(p, w) ^ B(q, w)) for p in nz for q in nz for w in nz)
    check(' N = %d: for dependent probes the readings obey the same sums (reading of p + q = reading of p + reading of q)' % N, good)
print('ALL PASS' if ok else 'SOME FAIL')
