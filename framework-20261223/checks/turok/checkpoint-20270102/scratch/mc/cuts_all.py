"""All hyperplane cuts of a 7-input f: for each nonzero linear form l and each a with l(a) = 1, f0 = f on {l = 0} and
D = f(y) + f(y + a) on {l = 0}, both written as 6-input functions in a fixed basis of {l = 0}.  Prints the degree table and
writes the cuts sorted by (deg f0 + deg D), with the basis, so that circuits can be assembled."""
import sys, json, collections
N = 7
par = lambda v: bin(v).count('1') & 1
def deg(vals, n):
    a = list(vals)
    for i in range(n):
        for r in range(1 << n):
            if r >> i & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count('1') for r in range(1 << n) if a[r]), default=-1)
tt = int(sys.argv[1]); f = [(tt >> r) & 1 for r in range(1 << N)]; res = []
for l in range(1, 1 << N):
    H = [x for x in range(1 << N) if not par(l & x)]
    basis = []
    for x in H:
        r = x
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(x if True else r)
        if len(basis) == 6: break
    # recompute a proper basis (independent vectors of H)
    basis = []; span = {0}
    for x in H:
        if x not in span: basis.append(x); span |= {s ^ x for s in span}
        if len(basis) == 6: break
    pt = lambda z: 0 if z == 0 else 0
    def point(z):
        v = 0
        for j in range(6):
            if z >> j & 1: v ^= basis[j]
        return v
    f0 = [f[point(z)] for z in range(64)]; d0 = deg(f0, 6)
    for a in range(1 << N):
        if not par(l & a): continue
        D = [f[point(z)] ^ f[point(z) ^ a] for z in range(64)]
        res.append((d0, deg(D, 6), l, a, basis, sum(b << z for z, b in enumerate(f0)), sum(b << z for z, b in enumerate(D))))
print('degree of f:', deg(f, 7), '; cuts:', len(res), '; (deg f0, deg D):', dict(sorted(collections.Counter((r[0], r[1]) for r in res).items())))
res.sort(key=lambda r: (r[0] + r[1], r[1]))
json.dump([{'d0': r[0], 'dD': r[1], 'l': r[2], 'a': r[3], 'basis': r[4], 'f0': str(r[5]), 'D': str(r[6])} for r in res], open(sys.argv[2], 'w'))
