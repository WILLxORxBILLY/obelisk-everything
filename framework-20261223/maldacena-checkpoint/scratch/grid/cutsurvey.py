import json, itertools
old = json.load(open("<repo>/framework-20261223/checks/BothPayCircuits.json"))
N = 7; R = 1 << N
def anf_deg(vals, n):
    a = vals[:]
    for i in range(n):
        for r in range(1 << n):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << n) if a[r]), default=-1)
def basis_ker(l):
    vs = [v for v in range(1, R) if bin(v & l).count("1") % 2 == 0]
    bs = []
    for v in vs:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
        if len(bs) == 6: break
    return bs
done = {4, 7, 10, 51}
for i, c in enumerate(old):
    if c["circuit"] is not None or i in done: continue
    tt = c["tt"]; f = lambda x: (tt >> x) & 1
    best = []
    for l in range(1, R):
        bs = basis_ker(l)
        pts = [0] * 64
        for y in range(64):
            x = 0
            for j in range(6):
                if (y >> j) & 1: x ^= bs[j]
            pts[y] = x
        f0 = [f(x) for x in pts]; d0 = anf_deg(f0, 6)
        a = next(v for v in range(1, R) if bin(v & l).count("1") % 2)
        D = [f(x) ^ f(x ^ a) for x in pts]; dD = anf_deg(D, 6)
        best.append((d0, dD, l))
    best.sort()
    print(i, c["p"], c["q"], "lowest deg f0 over hyperplanes:", best[0][:2], "count with deg f0 <= 2:", sum(1 for b in best if b[0] <= 2))
