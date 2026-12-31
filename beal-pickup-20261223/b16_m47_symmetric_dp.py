import numpy as np, sys
P = [1 + 2**(2*e) + 3**(2*e) for e in (1, 2, 3)]
T = [47 * 7**(2*e - 1) * P[e - 1] for e in (1, 2, 3)]
def reachable(p, E, nfree=20, core=(1, 2, 3)):
    q = p**E
    V = sorted({(y*y % q, pow(y, 4, q), pow(y, 6, q)) for y in range(q)})
    R = np.zeros((q, q, q), dtype=bool)
    c = [sum(pow(y, 2*e, q) for y in core) % q for e in (1, 2, 3)]
    R[c[0], c[1], c[2]] = True
    for _ in range(nfree):
        S = np.zeros_like(R)
        for a, b, d in V:
            S |= np.roll(np.roll(np.roll(R, a, 0), b, 1), d, 2)
        R = S
    t = [T[e] % q for e in range(3)]
    return R[t[0], t[1], t[2]], int(R.sum()), len(V)
for p, E in ((2, 5), (2, 6), (3, 2), (3, 3)):
    ok, n, nv = reachable(p, E)
    print(f"p={p} mod {p}^{E}: target reachable with core 1,2,3 + 20 free: {ok}   (reachable states {n}, distinct vectors {nv})", flush=True)
