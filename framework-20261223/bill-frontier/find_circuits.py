#!/usr/bin/env python3
"""Step 276 bundle: how checks/BillFrontierCircuits.json was found. Agent-written, Jan 2, 2027 (Maldacena session).
Needs python-sat (pip install python-sat); it is NOT part of the replay: the scan checks every stored circuit by itself, with no
solver. Usage: python3 find_circuits.py SEED KIND COUNT OUT.json (KIND 7: 7 answers, with 7, 8, 9 turns and 2, 3, 4 uses; KIND 8: 8 answers,
8 turns, 2 uses). Runs stored: KIND 7 seed 2761 (instances 1-24; 25 did not finish), 2762 (1-13; 14 did not finish), 2763 (1-30),
2764 (1-14; 15 did not finish at 9 gates, and synth(N, tt, 8) found 8 gates after about 8 minutes); KIND 8 seed 2769 (1-12) and 2770
(1-24). The search asks a SAT solver
for an XOR-AND circuit with exactly as many AND gates as the comparing has turns; each circuit found is checked by evaluation."""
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

m = 4; DIM = 2 * m
LO = int("01" * m, 2)
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def T(s, t): return t ^ (s if B(s, t) else 0)
def shape(n, rng):            # random binary tree with n internal nodes: None = leaf, (s, t) = turned s t
    if n == 0: return None
    k = rng.randrange(n); return (shape(k, rng), shape(n - 1 - k, rng))
def leaves(tr): return 1 if tr is None else leaves(tr[0]) + leaves(tr[1])
def fill(tr, labs):
    if tr is None: return labs.pop()
    return (fill(tr[0], labs), fill(tr[1], labs))
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return T(ev(tr[0], x), ev(tr[1], x))
def fixed(tr): return [] if tr == "x" else [tr] if isinstance(tr, int) else fixed(tr[0]) + fixed(tr[1])
def rank_basis(vs):
    basis = []
    for v in vs:
        r = v
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(r)
    return basis
def make(T_total, u, rng):
    tp = rng.randrange(T_total + 1); P, Q = shape(tp, rng), shape(T_total - tp, rng)
    nl = leaves(P) + leaves(Q); labs = ["x"] * u + [rng.randrange(1, 1 << DIM) for _ in range(nl - u)]; rng.shuffle(labs)
    P, Q = fill(P, labs), fill(Q, labs)
    f = [B(ev(P, x), ev(Q, x)) for x in range(1 << DIM)]
    basis = rank_basis(fixed(P) + fixed(Q)); N = len(basis)
    y = [sum(B(b, x) << i for i, b in enumerate(basis)) for x in range(1 << DIM)]
    g = {}
    for x in range(1 << DIM):
        if y[x] in g: assert g[y[x]] == f[x], "the reading depends only on the answers (factor lemma)"
        g[y[x]] = f[x]
    assert len(g) == 1 << N
    return P, Q, N, sum(g[r] << r for r in range(1 << N))
def degree(N, tt):
    a = [(tt >> r) & 1 for r in range(1 << N)]
    for i in range(N):
        for r in range(1 << N):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return max((bin(r).count("1") for r in range(1 << N) if a[r]), default=-1)
seed, kind, count, out = int(sys.argv[1]), sys.argv[2], int(sys.argv[3]), sys.argv[4]
rng = random.Random(seed); res = []
plans = {"7": [(7, 2), (8, 3), (9, 4), (9, 2)], "8": [(8, 2)]}[kind]
want = 7 if kind == "7" else 8
tries = 0
while len(res) < count:
    T_total, u = plans[tries % len(plans)]; tries += 1
    st = rng.getstate()
    P, Q, N, tt = make(T_total, u, rng)
    if N != want or degree(N, tt) <= 1: continue
    t = time.time(); c = synth(N, tt, T_total, budget=None if kind == "7" else 2000000)
    res.append({"turns": T_total, "uses": u, "N": N, "P": repr(P), "Q": repr(Q), "tt": tt, "degree": degree(N, tt),
                "circuit": None if c in (None, "unknown") else [[list(map(lambda z: z if not isinstance(z, bool) else int(z), [A[0]])) + [A[1], A[2]], [int(Bq[0]), Bq[1], Bq[2]]] for A, Bq in c[0]],
                "out": None if c in (None, "unknown") else [int(c[1][0]), c[1][1], c[1][2]], "status": "found" if c not in (None, "unknown") else str(c), "secs": round(time.time() - t, 1)})
    json.dump(res, open(out, "w")); print(len(res), res[-1]["status"], res[-1]["degree"], res[-1]["secs"], flush=True)
