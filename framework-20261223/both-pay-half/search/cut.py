#!/usr/bin/env python3
"""Step 296 bundle (Maldacena session, Jan 2, 2027; needs python-sat). Cut search (after Turok's joint bill): f = f0(pi x) XOR l(x) D(pi x), pi x = x + l(x) a in ker l. Find k = 6 products computing f0 and
D together on the 6 coordinates of ker l; with l AND D that is 7. Candidates (l, a) with deg f0 + deg D <= 7 (else the joint search
still may work, but these go first). Usage: cut.py OUT.json BUDGET MAXPAIRS i,j,..."""
import json, os, sys, time
from pysat.solvers import Cadical153
from pysat.formula import IDPool
old = json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "checks", "BothPayCircuits.json")))
N = 7; R = 1 << N
par = lambda v: bin(v).count("1") & 1
def anf_deg(vals, n):
    a = vals[:]
    for i in range(n):
        for r in range(1 << n):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << n) if a[r]), default=-1)
def basis_ker(l):
    bs = []
    for v in range(1, R):
        if par(v & l): continue
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(v if False else r)
        if len(bs) == 6: break
    return bs
def synth2(n, t1, t2, k, budget):
    Rr = 1 << n; pool = IDPool(); cl = []; v = lambda *a: pool.id(a)
    def xor_chain(terms, out):
        lits = [t for t in terms]
        if not lits: cl.append([-out]); return
        cur = lits[0]
        for l in lits[1:]:
            nn = pool.id(('x', len(cl), cur, l)); cl.extend([[-nn, cur, l], [-nn, -cur, -l], [nn, -cur, l], [nn, cur, -l]]); cur = nn
        cl.extend([[-out, cur], [out, -cur]])
    def lin(name, i, r):
        terms = [v('c', name)] + [v('s', name, 'x', j) for j in range(n) if (r >> j) & 1]
        for g in range(i):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(Rr):
        for i in range(k):
            a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
            xor_chain(lin(('A', i), i, r), a); xor_chain(lin(('B', i), i, r), b); cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        for oi, t in ((0, t1), (1, t2)):
            o = pool.id(('o', oi, r)); xor_chain(lin(('O', oi), k, r), o); cl.append([o] if t[r] else [-o])
    with Cadical153(bootstrap_with=cl) as s:
        s.conf_budget(budget); ok = s.solve_limited()
        if ok is None: return "unknown"
        if not ok: return None
        mdl = set(l for l in s.get_model() if l > 0)
    rd = lambda name, ng: [int(v('c', name) in mdl), [j for j in range(n) if v('s', name, 'x', j) in mdl], [g for g in range(ng) if v('s', name, 'g', g) in mdl]]
    return [[rd(('A', i), i), rd(('B', i), i)] for i in range(k)], rd(('O', 0), k), rd(('O', 1), k)
out, budget, maxp, idx = sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), [int(x) for x in sys.argv[4].split(",")]
res = []
for i in idx:
    c = old[i]; tt = c["tt"]; f = lambda x: (tt >> x) & 1; t0 = time.time(); got = None; tried = 0; stat = "none"
    pairs = []
    for l in range(1, R):
        bs = basis_ker(l); pts = []
        for y in range(64):
            x = 0
            for j in range(6):
                if (y >> j) & 1: x ^= bs[j]
            pts.append(x)
        f0 = [f(x) for x in pts]; d0 = anf_deg(f0, 6)
        for a in range(1, R):
            if not par(a & l): continue
            D = [f(x) ^ f(x ^ a) for x in pts]; dD = anf_deg(D, 6)
            pairs.append((d0 + dD, d0, l, a, bs, pts, f0, D))
    pairs.sort(key=lambda z: z[:4])
    for sc, d0, l, a, bs, pts, f0, D in pairs[:maxp]:
        tried += 1; g = synth2(6, f0, D, 6, budget)
        if g in (None, "unknown"): stat = "unknown" if g == "unknown" or stat == "unknown" else "unsat"; continue
        # coordinates of pi(x) in bs, as linear forms of x: y_j(x) = lam_j . x
        lam = [0] * 6
        for xb in range(N):
            x = 1 << xb; px = x ^ (a if par(l & x) else 0)
            # solve px = sum y_j bs_j
            y = next(yy for yy in range(64) if pts[yy] == px)
            for j in range(6):
                if (y >> j) & 1: lam[j] |= 1 << xb
        def lift(L):
            m = 0
            for j in L[1]: m ^= lam[j]
            return [L[0], [b for b in range(N) if (m >> b) & 1], L[2]]
        circ6, o0, o1 = g
        circ = [[lift(A), lift(Bq)] for A, Bq in circ6] + [[[0, [b for b in range(N) if (l >> b) & 1], []], lift(o1)]]
        o = lift(o0); o = [o[0], o[1], o[2] + [6]]
        def run(r):
            gs = []
            val = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(gs[kk] for kk in L[2])) & 1
            for A, Bq in circ: gs.append(val(A) & val(Bq))
            return val(o)
        assert all(run(r) == f(r) for r in range(R)), "lifted circuit"
        got = {"circuit": circ, "out": o, "l": l, "a": a}; break
    res.append({"index": i, "seed": c["seed"], "n": c["n"], "result": "found" if got else stat, "tried": tried, "secs": round(time.time() - t0, 1),
                "circuit": got["circuit"] if got else None, "out": got["out"] if got else None, "cut": [got["l"], got["a"]] if got else None})
    json.dump(res, open(out, "w")); print(i, res[-1]["result"], tried, res[-1]["secs"], flush=True)
