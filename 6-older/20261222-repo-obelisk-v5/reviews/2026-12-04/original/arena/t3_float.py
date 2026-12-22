"""Independent float64 check (numpy, symmetrised eigendecomposition); own host builders, no evaluate.py."""
import sys, numpy as np
def cone(n, ring=True, whole_diag=False, exact_halves=False):
    r = (lambda k: (2*k+1)/(2*n)) if ring else (lambda k: 1.0)
    face = (lambda k: (k+1)/n) if ring else (lambda k: 1.0)
    sites, vol = [], {}
    for i in range(n):
        for j in range(n):
            if i > j: vol[("E", i, j)] = r(i)
            elif i < j: vol[("I", i, j)] = r(i)
            else:
                if exact_halves and ring:
                    vol[("E", i, i)] = (3*i+2)/(6*n); vol[("I", i, i)] = (3*i+1)/(6*n)
                else:
                    vol[("E", i, i)] = r(i)/2; vol[("I", i, i)] = r(i)/2
    cond = {}
    own = lambda i, j, d: "E" if i > j else "I" if i < j else {"right": "E", "down": "E", "left": "I", "up": "I"}[d]
    for i in range(n):
        for j in range(n):
            if i+1 < n: cond[(own(i,j,"right"), i, j), (own(i+1,j,"left"), i+1, j)] = face(i)
            if j+1 < n: cond[(own(i,j,"up"), i, j), (own(i,j+1,"down"), i, j+1)] = r(i)
    return list(vol), vol, cond
def table_from_cone(n):
    sites, vol, cond = cone(n)
    key = lambda s: (max(s[1], s[2]), min(s[1], s[2]))
    tv, tc = {}, {}
    for s, v in vol.items(): tv[key(s)] = tv.get(key(s), 0) + v
    for (a, b), c in cond.items(): tc[key(a), key(b)] = tc.get((key(a), key(b)), 0) + c
    return list(tv), tv, tc
def plain_table(n, diag=1.0):
    vol = {(i, j): (diag if i == j else 1.0) for i in range(n) for j in range(i+1)}
    cond = {}
    for (i, j) in vol:
        if i+1 < n: cond[(i, j), (i+1, j)] = 1.0
        if j+1 <= i: cond[(i, j), (i, j+1)] = 1.0
    return list(vol), vol, cond
def xy(s): return (s[-1], s[-2])           # x = depth idx j, y = radius idx i
def gap(sites, vol, cond, n, t, g=0.0, seed=None, partner=None, prepIE=None):
    ix = {s: a for a, s in enumerate(sites)}; N = len(sites)
    V = np.array([vol[s] for s in sites]); C = np.zeros((N, N))
    for (a, b), c in cond.items(): C[ix[a], ix[b]] += c; C[ix[b], ix[a]] += c
    if g:
        for s in sites:
            if s[0] == "E":
                p = ("I", s[2], s[1]); c = g*(vol[s]+vol[p])/2; C[ix[s], ix[p]] += c; C[ix[p], ix[s]] += c
    K = np.diag(C.sum(0)) - C                       # du/dt = -K (u/V)
    Sm = K / np.sqrt(V)[:, None] / np.sqrt(V)[None, :]
    w, U = np.linalg.eigh(Sm)
    m = n // 4
    seed = seed or vol
    def prep(cells):
        u = np.zeros(N)
        for (a, b) in cells:
            blk = [s for s in sites if xy(s)[0]//m == a and xy(s)[1]//m == b and (len(s) == 2 or s[0] == "E")]
            tot = sum(seed[s] for s in blk)
            for s in blk: u[ix[s]] += 0.5*seed[s]/tot
        return u
    d = prep([(0, 2), (1, 3)]) - prep([(0, 3), (1, 2)])
    if prepIE is not None: d = prepIE(d, sites, vol, ix)
    ut = np.sqrt(V) * (U @ (np.exp(-w*t) * (U.T @ (d/np.sqrt(V)))))
    Q = np.zeros((4, N))
    for s in sites: Q[xy(s)[0]//m, ix[s]] += .5; Q[xy(s)[1]//m, ix[s]] += .5
    return 0.5*np.abs(Q @ ut).sum()
if __name__ == "__main__":
    print("bins | sealed cone | cone g=1 | cone g=4 | cone g=64 | cone g=4096 | weighted table (seed=r_i) | weighted table (seed=vol) | plain table | plain table, half diagonal | flat exterior | cone exact halves")
    for n in (4, 8, 16, 32):
        t = (n/4)**2; sc = (n/4)**2
        c = cone(n); tb = table_from_cone(n)
        seed_r = {s: (2*s[0]+1)/(2*n) for s in tb[0]}
        row = [gap(*c, n, t), gap(*c, n, t, g=1/sc), gap(*c, n, t, g=4/sc), gap(*c, n, t, g=64/sc), gap(*c, n, t, g=4096/sc),
               gap(*tb, n, t, seed=seed_r), gap(*tb, n, t), gap(*plain_table(n), n, t), gap(*plain_table(n, 0.5), n, t),
               gap(*cone(n, ring=False), n, t), gap(*cone(n, exact_halves=True), n, t)]
        print(n, " | ".join("%.10f" % x for x in row))
