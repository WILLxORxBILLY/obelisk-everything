#!/usr/bin/env python3
"""Step 284 bundle: how checks/BothPayCircuits.json was found. Agent-written, Jan 2, 2027 (Maldacena session). Needs python-sat
(pip install python-sat); it is NOT part of the replay: the scan checks every stored circuit by itself. Usage:
python3 find_circuits.py SEED COUNT OUT.json. Runs stored: seeds 8401 to 8404 (see the file: each record has its seed and position).
Two walks with paid turns on each side (p, q as listed; fixed turns fill up to 7 answers), in the world of seven pairs. For each
comparing: the shaped search (every product's first input is one paid step's own question, four orders; second inputs free), then the
unconstrained one, each with a budget of conflicts; a comparing neither settles is kept with no circuit."""
import json, random, sys, time
from pysat.solvers import Cadical153
from pysat.formula import IDPool
def synth(N, tt, k, budget=None):
    R = 1 << N; pool = IDPool(); cl = []
    v = lambda *a: pool.id(a)
    T, F = v('T'), None
    cl.append([T])
    def xor_chain(terms, out):
        # out <-> XOR(terms); terms are literals (ints) or constants True/False
        lits = []; par = 0
        for t in terms:
            if t is True: par ^= 1
            elif t is False: pass
            else: lits.append(t)
        if not lits:
            cl.append([out] if par else [-out]); return
        cur = lits[0]
        for l in lits[1:]:
            n = pool.id(('x', len(cl), cur, l))
            cl.extend([[-n, cur, l], [-n, -cur, -l], [n, -cur, l], [n, cur, -l]]); cur = n
        if par: cl.extend([[out, cur], [-out, -cur]])
        else: cl.extend([[-out, cur], [out, -cur]])
    def lin(name, i, r):
        # affine function: constant c plus selected inputs and selected earlier gates (gates < i)
        terms = [v('c', name)]
        for j in range(N):
            if (r >> j) & 1: terms.append(v('s', name, 'x', j))
        for g in range(i):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(R):
        for i in range(k):
            a = pool.id(('a', i, r)); b = pool.id(('b', i, r)); gv = v('g', i, r)
            xor_chain(lin(('A', i), i, r), a); xor_chain(lin(('B', i), i, r), b)
            cl.extend([[-gv, a], [-gv, b], [gv, -a, -b]])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o)
        cl.append([o] if (tt >> r) & 1 else [-o])
    # symmetry breaking (sound): gate i's A input is not the zero function is implied by minimality; skip
    with Cadical153(bootstrap_with=cl) as s:
        if budget is None: ok = s.solve()
        else:
            s.conf_budget(budget); ok = s.solve_limited()
            if ok is None: return "unknown"
        if not ok: return None
        m = set(l for l in s.get_model() if l > 0)
    sel = lambda name: (v('c', name) in m, [j for j in range(N) if v('s', name, 'x', j) in m], [g for g in range(k) if pool.id(('s', name, 'g', g)) in m and True])
    circ = []
    for i in range(k):
        A = (v('c', ('A', i)) in m, [j for j in range(N) if v('s', ('A', i), 'x', j) in m], [g for g in range(i) if v('s', ('A', i), 'g', g) in m])
        Bq = (v('c', ('B', i)) in m, [j for j in range(N) if v('s', ('B', i), 'x', j) in m], [g for g in range(i) if v('s', ('B', i), 'g', g) in m])
        circ.append((A, Bq))
    O = (v('c', ('O',)) in m, [j for j in range(N) if v('s', ('O',), 'x', j) in m], [g for g in range(k) if v('s', ('O',), 'g', g) in m])
    # verify by evaluation
    for r in range(R):
        gv = []
        ev = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(gv[g] for g in L[2])) & 1
        for A, Bq in circ: gv.append(ev(A) & ev(Bq))
        assert ev(O) == (tt >> r) & 1, "circuit check failed"
    return circ, O

def synth_t(N, tt, firsts, budget=None, chain=False):
    k = len(firsts); R = 1 << N; pool = IDPool(); cl = []; v = lambda *a: pool.id(a)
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
        for g in (range(i) if (not chain or name == ('O',)) else range(max(i - 1, 0), i)):
            p = pool.id(('p', name, g, r)); s = v('s', name, 'g', g); gv = v('g', g, r)
            cl.extend([[-p, s], [-p, gv], [p, -s, -gv]]); terms.append(p)
        return terms
    for r in range(R):
        for i, (c0, xs) in enumerate(firsts):
            a = (c0 + sum((r >> j) & 1 for j in xs)) & 1
            b = pool.id(('b', i, r)); gv = v('g', i, r); xor_chain(lin(('B', i), i, r), b)
            if a: cl.extend([[-gv, b], [gv, -b]])
            else: cl.append([-gv])
        o = pool.id(('o', r)); xor_chain(lin(('O',), k, r), o); cl.append([o] if (tt >> r) & 1 else [-o])
    with Cadical153(bootstrap_with=cl) as s:
        if budget: s.conf_budget(budget); ok = s.solve_limited()
        else: ok = s.solve()
        if ok is None: return "unknown"
        if not ok: return None
        mdl = set(l for l in s.get_model() if l > 0)
    sec = []
    for i in range(k):
        name = ('B', i); sec.append((v('c', name) in mdl, [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(i) if v('s', name, 'g', g) in mdl]))
    name = ('O',); out = (v('c', name) in mdl, [j for j in range(N) if v('s', name, 'x', j) in mdl], [g for g in range(k) if v('s', name, 'g', g) in mdl])
    return sec, out

m = 7; DIM = 2 * m; LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def walk(steps, x):
    node = x
    for kind, s in steps: node = T(s, node) if kind == "fix" else T(node, s)
    return node
def basis_of(vs):
    bs = []
    for v in vs:
        r = v
        for b in bs: r = min(r, r ^ b)
        if r: bs.append(r)
    return bs
def degree(N, tt):
    a = [(tt >> r) & 1 for r in range(1 << N)]
    for i in range(N):
        for r in range(1 << N):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << N) if a[r]), default=-1)
def make(p, q, fP, fQ, rng):
    while True:
        P = [("paid", rng.randrange(1, 1 << DIM)) for _ in range(p)] + [("fix", rng.randrange(1, 1 << DIM)) for _ in range(fP)]
        Q = [("paid", rng.randrange(1, 1 << DIM)) for _ in range(q)] + [("fix", rng.randrange(1, 1 << DIM)) for _ in range(fQ)]
        rng.shuffle(P); rng.shuffle(Q)
        fx = [s for _, s in P + Q]; bas = basis_of(fx); N = len(bas)
        if N != len(fx): continue
        g = {}
        for x in range(1 << DIM):
            y = sum(B(b, x) << i for i, b in enumerate(bas)); v = B(walk(P, x), walk(Q, x))
            assert g.setdefault(y, v) == v
        return P, Q, N, sum(g[r] << r for r in range(1 << N))

seed, count, out = int(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
rng = random.Random(seed); res = []
splits = [(4, 3), (5, 2), (3, 4), (2, 5), (4, 2), (3, 3)]
n = 0
while len(res) < count:
    p, q = splits[n % len(splits)]; n += 1
    fP = fQ = 0
    if p + q < 7: fP = 7 - p - q          # fill to 7 answers with fixed turns
    P, Q, N, tt = make(p, q, fP, fQ, rng); turns = p + q + fP + fQ
    bas = basis_of([s for _, s in P + Q]); xs = {}
    for x in range(1 << DIM):
        y = sum(B(b, x) << i for i, b in enumerate(bas)); xs.setdefault(y, x)
    def tab(fn): return sum(fn(xs[y]) << y for y in range(1 << N))
    def aff(fn):
        v0 = fn(xs[0]); co = [fn(xs[1 << k]) ^ v0 for k in range(N)]; return (v0, [k for k in range(N) if co[k]])
    def cond(W, idx):
        paid = [i for i, (kd, s) in enumerate(W) if kd == "paid"]; i = paid[idx]
        def f(x):
            node = x
            for kind, s in W[:i]: node = T(s, node) if kind == "fix" else node ^ s
            return B(node, W[i][1])
        return f
    a = [aff(cond(P, i)) for i in range(p)]; b = [aff(cond(Q, j)) for j in range(q)]
    orders = {"PQ": list(reversed(a)) + list(reversed(b)), "QP": list(reversed(b)) + list(reversed(a)),
              "P out-in, Q": a + list(reversed(b)), "Q out-in, P": b + list(reversed(a))}
    d = degree(N, tt); t0 = time.time(); got = None
    for name, firsts in orders.items():
        if len(firsts) < turns: firsts = firsts + [(0, [])] * 0
        r = synth_t(N, tt, firsts, budget=200000)
        if r not in (None, "unknown"):
            # as a full circuit: gate i = first_i * second_i; pad to turns with nothing
            circ = [[[int(f[0]), f[1], []], [int(s[0]), s[1], s[2]]] for f, s in zip(firsts, r[0])]
            got = {"how": "shaped " + name, "circuit": circ, "out": [int(r[1][0]), r[1][1], r[1][2]]}; break
    if got is None:
        r = synth(N, tt, turns, budget=400000)
        if r not in (None, "unknown"):
            got = {"how": "unconstrained", "circuit": [[[int(A[0]), A[1], A[2]], [int(B[0]), B[1], B[2]]] for A, B in r[0]], "out": [int(r[1][0]), r[1][1], r[1][2]]}
    res.append({"seed": seed, "n": len(res) + 1, "p": p, "q": q, "fP": fP, "fQ": fQ, "turns": turns, "N": N, "degree": d, "P": P, "Q": Q, "tt": tt,
                "circuit": got["circuit"] if got else None, "out": got["out"] if got else None, "how": got["how"] if got else "not settled", "secs": round(time.time() - t0, 1)})
    json.dump(res, open(out, "w")); print(len(res), p, q, d, res[-1]["how"], res[-1]["secs"], flush=True)
