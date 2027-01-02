#!/usr/bin/env python3
"""Permutation search: each product's first input is one of the paid steps' own questions (any order, repeats allowed); the second
input is any affine function of the inputs and earlier products. k = turns. Usage: perm.py IN.json OUT.json BUDGET i,j,..."""
import json, sys, time
from pysat.solvers import Cadical153
from pysat.formula import IDPool
m = 7; DIM = 2 * m; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def basis_of(vs):
    bs = []
    for v in vs:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
    return bs
def cands(P, Q, N):
    bas = basis_of([s for _, s in P + Q]); xs = {}
    for x in range(1 << DIM):
        y = sum(B(b, x) << i for i, b in enumerate(bas)); xs.setdefault(y, x)
        if len(xs) == 1 << N: break
    out = []
    for W in (P, Q):
        for i, (kd, s) in enumerate(W):
            if kd != "paid": continue
            def f(x, i=i, W=W):
                node = x
                for kind, t in W[:i]: node = T(t, node) if kind == "fix" else node ^ t
                return B(node, W[i][1])
            out.append(sum(f(xs[y]) << y for y in range(1 << N)))
    return out
def synth_p(N, tt, k, cand, budget):
    R = 1 << N; pool = IDPool(); cl = []; v = lambda *a: pool.id(a)
    def xor_chain(terms, out):
        lits = []; par = 0
        for t in terms:
            if t is True: par ^= 1
            elif t is False: pass
            else: lits.append(t)
        if not lits: cl.append([out] if par else [-out]); return
        cur = lits[0]
        for l in lits[1:]:
            n = pool.id(('x', len(cl), cur, l)); cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
        if par: cl.extend([[out, cur], [-out, -cur]])
        else: cl.extend([[-out, cur], [out, -cur]])
    def lin(name, i, r):
        terms = [v('c', name)] + [v('s', name, 'x', j) for j in range(N) if (r >> j) & 1]
        for g in range(i):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    C = len(cand)
    for i in range(k):
        cl.append([v('u', i, c) for c in range(C)])
        for c in range(C):
            for d in range(c + 1, C): cl.append([-v('u', i, c), -v('u', i, d)])
    for r in range(R):
        for i in range(k):
            a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
            for c in range(C): cl.append([-v('u', i, c), a if (cand[c] >> r) & 1 else -a])
            xor_chain(lin(('B', i), i, r), b); cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o); cl.append([o] if (tt >> r) & 1 else [-o])
    with Cadical153(bootstrap_with=cl) as s:
        s.conf_budget(budget); ok = s.solve_limited()
        if ok is None: return "unknown"
        if not ok: return None
        mdl = set(l for l in s.get_model() if l > 0)
    def rd(name, ng): return [int(v('c', name) in mdl), [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(ng) if v('s', name, 'g', g) in mdl]]
    circ = []
    for i in range(k):
        c = next(c for c in range(C) if v('u', i, c) in mdl); f = cand[c]
        c0 = f & 1; xs = [j for j in range(N) if ((f >> (1 << j)) & 1) ^ c0]   # an affine function: its value at 0 and at each unit
        assert all(((c0 + sum((r >> j) & 1 for j in xs)) & 1) == (f >> r) & 1 for r in range(R))
        circ.append([[c0, xs, []], rd(('B', i), i)])
    return circ, rd(('O',), k)
src, out, budget, idx = sys.argv[1], sys.argv[2], int(sys.argv[3]), [int(x) for x in sys.argv[4].split(",")]
recs = json.load(open(src)); res = []
for i in idx:
    r = recs[i]; P = [tuple(s) for s in r["P"]]; Q = [tuple(s) for s in r["Q"]]; t0 = time.time()
    g = synth_p(r["N"], r["tt"], r["turns"], cands(P, Q, r["N"]), budget)
    res.append({"index": i, "seed": r["seed"], "n": r["n"], "result": "unknown" if g == "unknown" else ("unsat" if g is None else "found"),
                "circuit": g[0] if isinstance(g, tuple) else None, "out": g[1] if isinstance(g, tuple) else None, "secs": round(time.time() - t0, 1)})
    json.dump(res, open(out, "w")); print(i, r["p"], r["q"], res[-1]["result"], res[-1]["secs"], flush=True)
