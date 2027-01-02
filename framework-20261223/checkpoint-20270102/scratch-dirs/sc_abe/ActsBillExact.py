#!/usr/bin/env python3
"""Step 240 (Maldacena session, Jan 1, 2027). Exact register counts by a SAT search, for checks/ActsBill.lean.
Needs python-sat (pip install python-sat); not run by tools/run_all.sh. About 1 s.
The chain in which the thing that carries x turns each next fixed thing: with 4 acts it is not read with 2 products, and is read with 3.
Random programs with reuse (x used any number of times), up to 6 acts, 5 answers: all read with at most acts - 1 products.
The register's inputs are x's answers (free); products cost one; sums and constants are free."""
import random, sys, itertools
rng = random.Random(240)
fails = 0
def check(cond, msg):
    global fails
    if not cond: fails += 1; print("FAIL", msg)
from pysat.solvers import Cadical153
have = True
if True:
    def mc_at_most(tt, nv, M):
        top = [0]; cl = []
        def new(): top[0] += 1; return top[0]
        T = new(); cl.append([T])
        def xor2(a, b):
            z = new(); cl.extend([[-z, a, b], [-z, -a, -b], [z, -a, b], [z, a, -b]]); return z
        def and2(a, b):
            z = new(); cl.extend([[-z, a], [-z, b], [z, -a, -b]]); return z
        A = [[new() for _ in range(nv + j + 1)] for j in range(M)]; Bs = [[new() for _ in range(nv + j + 1)] for j in range(M)]
        C = [new() for _ in range(nv + M + 1)]
        for r in range(1 << nv):
            sig = [T if (r >> i) & 1 else -T for i in range(nv)]
            def aff(sel, sig):
                acc = sel[0]
                for k2, s in enumerate(sig):
                    if s != -T: acc = xor2(acc, and2(sel[k2 + 1], s))
                return acc
            for j in range(M): sig = sig + [and2(aff(A[j], sig), aff(Bs[j], sig))]
            out = aff(C, sig); cl.append([out] if tt[r] else [-out])
        s = Cadical153(bootstrap_with=cl); res = s.solve(); s.delete(); return res
    # abstract answers: x with answers l_i to fixed f_i (random Gram), things = alpha x + sum sigma_i f_i
    def absworld(m):
        c = [[0] * m for _ in range(m)]
        for i, j in itertools.combinations(range(m), 2): c[i][j] = c[j][i] = rng.randint(0, 1)
        R = 1 << m; L = [[(r >> i) & 1 for r in range(R)] for i in range(m)]
        def G(u, v):
            (au, su), (av, sv) = u, v; out = []
            for r in range(R):
                t = 0
                for i in range(m):
                    t ^= (au[r] & sv[i][r] & L[i][r]) ^ (av[r] & su[i][r] & L[i][r])
                    for j in range(m):
                        if c[i][j]: t ^= su[i][r] & sv[j][r]
                out.append(t)
            return out
        def tn(a, t):
            b = G(a, t); (aa, sa), (at, st) = a, t
            return ([at[r] ^ (b[r] & aa[r]) for r in range(R)], [[st[i][r] ^ (b[r] & sa[i][r]) for r in range(R)] for i in range(m)])
        xv = ([1] * R, [[0] * R for _ in range(m)]); fv = lambda i: ([0] * R, [[1 if j == i else 0] * R for j in range(m)])
        return G, tn, xv, fv
    for k in (3,):  # k + 1 acts (5 acts takes minutes to refute with 3 products; the degree covers it)
        G, tn, xv, fv = absworld(k + 1); s = xv
        for i in range(k): s = tn(s, fv(i))
        tt = G(s, fv(k)); check(not mc_at_most(tt, k + 1, k - 1), "chain not read with acts - 2 products")
        check(mc_at_most(tt, k + 1, k), "chain read with acts - 1 products")
    tested = 0
    for trial in range(15):
        m = 5; G, tn, xv, fv = absworld(m); things = [xv]; used = 0
        for k in range(rng.randint(2, 5)):
            def pk():
                global used
                if rng.random() < 0.4 and used < m: used += 1; return fv(used - 1)
                return rng.choice(things)
            things.append(tn(pk(), pk()))
        acts = len(things)  # turns + 1 comparing
        tt = G(things[-1], rng.choice(things[:-1]))
        check(mc_at_most(tt, m, acts - 1), "random program read with acts - 1 products"); tested += 1
    print(f"OK: exact counts: the chain of 4 acts needs exactly 3 products; {tested} random programs with reuse "
          f"(x used any number of times), up to 6 acts: all read with at most acts - 1")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
