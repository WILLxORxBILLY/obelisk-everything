#!/usr/bin/env python3
"""Half-linear search on the unsettled both-pay comparings: each product's first input is any affine function of the inputs
alone; its second input is any affine function of the inputs and earlier products. k = turns. Usage: half.py IN.json OUT.json
BUDGET i,j,... (indices into IN's records). Writes one record per index."""
import json, sys, time
from pysat.solvers import Cadical153
from pysat.formula import IDPool
def synth_h(N, tt, k, budget):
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
    def lin(name, i, r, gates=True):
        terms = [v('c', name)] + [v('s', name, 'x', j) for j in range(N) if (r >> j) & 1]
        if gates:
            for g in range(i):
                p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
                cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for i in range(k):   # the first input is not constant and uses at least one input
        cl.append([v('s', ('A', i), 'x', j) for j in range(N)])
    for i in range(k - 1):   # order the first inputs' masks weakly (a symmetry break only among gates that do not use each other: skipped)
        pass
    for r in range(R):
        for i in range(k):
            a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
            xor_chain(lin(('A', i), i, r, gates=False), a); xor_chain(lin(('B', i), i, r), b)
            cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o); cl.append([o] if (tt >> r) & 1 else [-o])
    with Cadical153(bootstrap_with=cl) as s:
        s.conf_budget(budget); ok = s.solve_limited()
        if ok is None: return "unknown"
        if not ok: return None
        mdl = set(l for l in s.get_model() if l > 0)
    def rd(name, ng): return [int(v('c', name) in mdl), [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(ng) if v('s', name, 'g', g) in mdl]]
    return [[rd(('A', i), 0), rd(('B', i), i)] for i in range(k)], rd(('O',), k)
src, out, budget, idx = sys.argv[1], sys.argv[2], int(sys.argv[3]), [int(x) for x in sys.argv[4].split(",")]
recs = json.load(open(src)); res = []
for i in idx:
    r = recs[i]; t0 = time.time(); g = synth_h(r["N"], r["tt"], r["turns"], budget)
    res.append({"index": i, "seed": r["seed"], "n": r["n"], "result": "unknown" if g == "unknown" else ("unsat" if g is None else "found"),
                "circuit": g[0] if isinstance(g, tuple) else None, "out": g[1] if isinstance(g, tuple) else None, "secs": round(time.time() - t0, 1)})
    json.dump(res, open(out, "w")); print(i, r["p"], r["q"], res[-1]["result"], res[-1]["secs"], flush=True)
