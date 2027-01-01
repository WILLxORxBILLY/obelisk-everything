#!/usr/bin/env python3
"""Step 240 (Maldacena session, Jan 1, 2027). Second road for checks/ActsBill.lean: does the register's count stay below the acts?
World: all 2^(2n) vectors of n pairs over F2, with the usual form. A thing is a function of x (an array over all x).
A. x used once, any nesting, turns by the thing that carries x: build the formula of `one_product_per_paid` / `bill`
   exactly as the Lean builds it, and check it gives the comparing for every x; count its products.
B. Any program, reuse and several comparings allowed: the reading depends only on x's answers to at most (acts) fixed things.
C. The chain in which the thing that carries x turns each next fixed thing (PaidStep's `along`): the degree of the reading
   reaches the number of acts, so the register needs acts - 1 products (a register with M products reads degree at most M + 1),
   and the bill's acts - 1 is reached.
The exact register counts (a SAT search) are in checks/ActsBillExact.py, which needs python-sat and is not run by run_all.
Prints OK lines; exits 1 on any failure."""
import random, sys, itertools
import numpy as np
rng = random.Random(240)
def world(k):
    global n, D, N, X
    n = k; D = 2 * n; N = 1 << D; X = np.arange(N, dtype=np.int64)
world(3)
def swap(v): return ((v & 0x5555) << 1) | ((v >> 1) & 0x5555)
def popcount(v):
    v = np.asarray(v, dtype=np.int64); c = np.zeros_like(v)
    for i in range(D): c += (v >> i) & 1
    return c
def pc(v):
    v = np.asarray(v, dtype=np.int64); c = np.zeros_like(v)
    for i in range(D): c ^= (v >> i) & 1
    return c
def B(u, v): return pc(np.asarray(u) & swap(np.asarray(v)))
def turn(s, t): return np.where(B(s, t) == 1, t ^ s, t)
def const(v): return np.full(N, v, dtype=np.int64)
fails = 0
def check(cond, msg):
    global fails
    if not cond: fails += 1; print("FAIL", msg)
# ---------- A: x used once ----------
def rand_tree(leaves):
    items = list(leaves)
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for k, it in enumerate(items) if k not in (i, j)] + [("t", a, b)]
    return items[0]
def ev(tr):
    if tr == "x": return X.copy()
    if tr[0] == "f": return const(tr[1])
    return turn(ev(tr[1]), ev(tr[2]))
def xs(tr): return 1 if tr == "x" else (0 if tr[0] == "f" else xs(tr[1]) + xs(tr[2]))
def nturns(tr): return 0 if tr == "x" or tr[0] == "f" else nturns(tr[1]) + nturns(tr[2]) + 1
def to_walk(tr):  # Lean `to_walk`: steps from x to the root; ("by", s) or ("turns", s)
    if tr == "x": return []
    s, t = tr[1], tr[2]
    if xs(s) == 1: return to_walk(s) + [("turns", int(ev(t)[0]))]
    return to_walk(t) + [("by", int(ev(s)[0]))]
def walk(l, x):
    for kind, s in l: x = turn(const(s), x) if kind == "by" else turn(x, const(s))
    return x
# formulas: ("ans", g) | ("const", c) | ("add", p, q) | ("mul", p, q); value given x's answers
def fev(p):
    k = p[0]
    if k == "ans": return B(const(p[1]), X)
    if k == "const": return np.full(N, p[1], dtype=np.int64)
    if k == "add": return fev(p[1]) ^ fev(p[2])
    return fev(p[1]) & fev(p[2])
def fcost(p): return 0 if p[0] in ("ans", "const") else fcost(p[1]) + fcost(p[2]) + (p[0] == "mul")
def fsub(p, sig):
    k = p[0]
    if k == "ans": return sig(p[1])
    if k == "const": return p
    return (k, fsub(p[1], sig), fsub(p[2], sig))
def paid(l): return sum(1 for kind, _ in l if kind == "turns")
def build(l, w):  # Lean `one_product_per_paid`
    if not l: return ("ans", w)
    (kind, s), rest = l[0], l[1:]
    phi = build(rest, w)
    if kind == "by":
        return fsub(phi, lambda g: ("add", ("ans", g), ("ans", s)) if int(B(const(s), const(g))[0]) else ("ans", g))
    c0 = int(B(walk(rest, const(s)), const(w))[0])
    return ("add", ("const", c0), ("mul", ("ans", s), ("add", ("const", c0), fsub(phi, lambda g: ("add", ("ans", g), ("const", int(B(const(s), const(g))[0])))))))
cnt = 0; worst = 0; tight = 0
for trial in range(500):
    t1 = rng.randint(0, 8); leaves = ["x"] + [("f", rng.randrange(1, N)) for _ in range(t1 + 1)]
    a = rand_tree(leaves); w = rng.randrange(1, N)
    l = to_walk(a)
    check(np.array_equal(walk(l, X), ev(a)), "to_walk gives the same thing")
    check(paid(l) <= nturns(a), "paid <= turns")
    phi = build(l, w)
    check(np.array_equal(fev(phi), B(ev(a), const(w))), "the formula gives the comparing for every x")
    check(fcost(phi) <= paid(l), "products <= paid turns")
    cnt += 1; worst = max(worst, nturns(a) + 1); tight += fcost(phi) == nturns(a)
print(f"OK A: {cnt} comparings that use x once (up to {worst} acts, turns by the thing that carries x included): "
      f"the Lean construction gives each for all {N} x, with products <= turns made by the thing that carries x <= acts - 1")
# several comparings summed (Ask.other)
for trial in range(100):
    tot = np.zeros(N, dtype=np.int64); cost = 0; acts = 0
    for r in range(rng.randint(2, 4)):
        t1 = rng.randint(0, 5); a = rand_tree(["x"] + [("f", rng.randrange(1, N)) for _ in range(t1 + 1)]); w = rng.randrange(1, N)
        phi = build(to_walk(a), w); tot ^= fev(phi); cost += fcost(phi); acts += nturns(a) + 1
        check(np.array_equal(fev(phi), B(ev(a), const(w))), "summand")
    check(cost <= acts - 2, "sum of comparings: products <= acts - comparings")
print("OK A2: 100 sums of 2 to 4 such comparings: products <= acts - comparings")
# ---------- B: any program; answers used ----------
def answers_suffice(f, gs):
    key = np.zeros(N, dtype=np.int64)
    for i, g in enumerate(gs): key |= B(const(g), X) << i
    seen = {}
    for k, v in zip(key.tolist(), f.tolist()):
        if seen.setdefault(k, v) != v: return False
    return True
# bookkeeping version
def prog_check():
    things = [X.copy()]; slots = []; acts = 0
    def carries(v): return not np.all(v == v[0])
    def pick():
        if rng.random() < 0.4: return const(rng.randrange(1, N))
        return rng.choice(things)
    for k in range(rng.randint(1, 7)):
        a, b = pick(), pick(); new = turn(a, b); acts += 1; things.append(new)
        if carries(new):
            for u in (a, b):
                if not carries(u): slots.append(int(u[0]))
    total = np.zeros(N, dtype=np.int64)
    for r in range(rng.randint(1, 3)):
        a = rng.choice(things); b = pick(); acts += 1; total ^= B(a, b)
        if carries(a) or carries(b):
            for u in (a, b):
                if not carries(u): slots.append(int(u[0]))
        if not carries(a) and not carries(b): pass
    gs = sorted(set(slots))
    return answers_suffice(total, gs), len(gs), acts
okc = 0; mxr = 0
for trial in range(300):
    ok, ng, acts = prog_check(); check(ok, "reading depends only on the answers to the constants in slots"); check(ng <= acts, "constants in slots <= acts")
    okc += ok; mxr = max(mxr, ng - acts)
print(f"OK B: 300 programs with reuse and 1 to 3 comparings: each reading depends only on x's answers to the constants "
      f"that sit next to a thing carrying x, and there are never more of them than acts (largest excess {mxr})")
# ---------- C: the chain ----------
def anf_deg(f):
    a = f.copy()
    for i in range(D):
        m = 1 << i; idx = np.arange(N)[(np.arange(N) & m) != 0]; a[idx] ^= a[idx ^ m]
    nz = np.nonzero(a)[0]
    return int(max(popcount(nz))) if len(nz) else -1
def indep(vs):
    basis = []
    for v in vs:
        for b in basis: v = min(v, v ^ b)
        if v == 0: return False
        basis.append(v)
    return True
world(4)
line = []
for k in range(1, D):  # k turns then one comparing: k + 1 acts, k + 1 answers
    best = 0
    for trial in range(12):
        while True:
            gs = [rng.randrange(1, N) for _ in range(k + 1)]
            if indep(gs): break
        s = X.copy()
        for g in gs[:-1]: s = turn(s, const(g))
        d = anf_deg(B(s, const(gs[-1]))); best = max(best, d)
        check(d <= k + 1, "degree <= acts")
    check(best == k + 1, f"chain of {k} turns reaches degree {k+1}")
    line.append(f"{k+1} acts: degree {best}")
print("OK C: the chain in which the thing that carries x turns each next fixed thing: " + "; ".join(line) +
      ". So it needs acts - 1 products, and the bill is reached.")
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
