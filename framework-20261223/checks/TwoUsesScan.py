#!/usr/bin/env python3
"""Step 260 (Maldacena session, Jan 1, 2027). Step 240's open item: a comparing that uses x two or more times.
The register is built here as a circuit, gate by gate, and checked: every product's two inputs must lie in the span (over F2) of
the wires made so far (the constant, x's bits, earlier products), and the output must be the reading, for every x. So each count
below is a register program that works, not an estimate.
A. x used once on each side: B(P(x), Q(x)), P and Q walks (step 240). Products <= 2 (pP + pQ) + floor((fP + fQ) / 2) <= 2 turns.
B. both uses in one compared thing: products <= 3 pS + 2 pT + 4 p_up + floor(f / 2) + 3 <= 4 turns - 1.
C. any number of uses, any nesting: the coordinates of every thing, turn by turn: products <= 2m (2 turns + 1) in a world of m pairs.
D. the barrier (TwoUses.few_answers): with two uses, the reading depends only on the answers to at most turns fixed things.
E. the native file's reads. (p: turns made by the thing that carries x; f: turns by fixed things.) Prints OK lines; exits 1 on any failure."""
import os, random, re, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
class Reg:
    def __init__(self, full, inputs):
        self.full = full; self.piv = {}; self.ands = 0
        for f in [full] + inputs: self._add(f)
    def _reduce(self, f):
        while f:
            h = f.bit_length() - 1
            if h in self.piv: f ^= self.piv[h]
            else: return f
        return 0
    def _add(self, f):
        r = self._reduce(f)
        if r: self.piv[r.bit_length() - 1] = r
    def inspan(self, f): return self._reduce(f) == 0
    def AND(self, f, g):
        check(self.inspan(f) and self.inspan(g), "a product's input is not available")
        h = f & g; self.ands += 1; self._add(h); return h
class World:
    def __init__(self, m):
        self.m, self.D, self.N = m, 2 * m, 1 << (2 * m); self.full = (1 << self.N) - 1
        self.inputs = [self.tt(lambda x, i=i: x >> i & 1) for i in range(self.D)]
    def B(self, u, v):
        sw = ((v & 0x55555555) << 1) | ((v >> 1) & 0x55555555)
        return bin(u & sw).count("1") & 1
    def turn(self, s, t): return t ^ s if self.B(s, t) else t
    def tt(self, fn): return sum(1 << x for x in range(self.N) if fn(x))
    def lin(self, A, x):
        r = 0
        for i in range(self.D):
            if x >> i & 1: r ^= A[i]
        return r
def analyse(W, steps):
    """first-failure form of a walk: conditions (functions of x), failure constants, and the carrier A x + alpha if none fails"""
    A = [1 << i for i in range(W.D)]; alpha = 0; conds, consts, nby = [], [], 0
    for idx, (k, s) in enumerate(steps):
        if k == "by": A = [W.turn(s, a) for a in A]; alpha = W.turn(s, alpha); nby += 1
        else:
            A0, al0 = list(A), alpha
            conds.append(lambda x, A0=A0, al0=al0, s=s: W.B(W.lin(A0, x) ^ al0, s))
            c = s
            for k2, s2 in steps[idx + 1:]: c = W.turn(s2, c) if k2 == "by" else W.turn(c, s2)
            consts.append(c); alpha ^= s
    return conds, consts, A, alpha, nby
def quad(W, reg, f):
    """a function of degree at most 2 in x's bits, as a sum of products of plain questions (Dickson)"""
    a = [(f >> x) & 1 for x in range(W.N)]
    for i in range(W.D):
        for x in range(W.N):
            if x >> i & 1: a[x] ^= a[x ^ (1 << i)]
    mons = [x for x in range(W.N) if a[x]]
    check(all(bin(x).count("1") <= 2 for x in mons), "degree above 2")
    Q = {x for x in mons if bin(x).count("1") == 2}; wire = 0
    for x in mons:
        if bin(x).count("1") < 2: wire ^= (W.full if x == 0 else W.tt(lambda y, x=x: (y & x) != 0))
    while Q:
        mon = min(Q); i, j = [k for k in range(W.D) if mon >> k & 1]
        Li = {k for k in range(W.D) if k not in (i, j) and ((1 << i) | (1 << k)) in Q}
        Lj = {k for k in range(W.D) if k not in (i, j) and ((1 << j) | (1 << k)) in Q}
        u = W.tt(lambda y: ((y >> i) & 1) ^ (sum((y >> k) & 1 for k in Lj) & 1))
        v = W.tt(lambda y: ((y >> j) & 1) ^ (sum((y >> k) & 1 for k in Li) & 1))
        wire ^= reg.AND(u, v)
        for k in Li: Q ^= {(1 << i) | (1 << k)}
        for k in Lj: Q ^= {(1 << j) | (1 << k)}
        Q ^= {mon}
        for k in Li:
            for l in Lj:
                if k != l: Q ^= {(1 << k) | (1 << l)}
                else: wire ^= W.tt(lambda y, k=k: (y >> k) & 1)
    return wire
class Side:
    """the wires for one walk: its failure indicators, and its readings against constants"""
    def __init__(self, W, reg, steps):
        self.W, self.reg = W, reg
        self.c, self.k, self.A, self.a, self.f = analyse(W, steps)
        self.b = [W.tt(c) for c in self.c]; self.memo = {}; self._ind = None
    def _indicators(self):   # the prefix products, made only when a reading needs them
        if self._ind is None:
            rho = [self.W.full]
            for j, b in enumerate(self.b): rho.append(b if j == 0 else self.reg.AND(rho[-1], b))
            self._ind = (rho[-1], [rho[j] ^ rho[j + 1] for j in range(len(self.b))])
        return self._ind
    @property
    def none(self): return self._indicators()[0]
    @property
    def fail(self): return self._indicators()[1]
    def carrier(self, x): return self.W.lin(self.A, x) ^ self.a
    def none_times(self, lam):
        W = self.W
        if not self.b or lam in (0, W.full): return lam
        if lam in self.memo: return self.memo[lam]
        if lam ^ W.full in self.memo: return self.memo[lam ^ W.full] ^ self.none
        p = self.reg.AND(self.none, lam); self.memo[lam] = p; return p
    def read(self, h):   # B(walk(x), h)
        W = self.W; w = 0
        for j, c in enumerate(self.k):
            if W.B(c, h): w ^= self.fail[j]
        return w ^ self.none_times(W.tt(lambda x: W.B(self.carrier(x), h)))
def two_sided(W, reg, P, Q):
    """B(P(x), Q(x)): Horner over P, with B(c, Q) and B(A x + alpha, Q)"""
    G = [Q.read(c) for c in P.k]; gn = 0
    for j, d in enumerate(Q.k):
        mu = W.tt(lambda x, d=d: W.B(P.carrier(x), d))
        if mu == W.full: gn ^= Q.fail[j]
        elif mu: gn ^= reg.AND(Q.fail[j], mu)
    q = quad(W, reg, W.tt(lambda x: W.B(P.carrier(x), Q.carrier(x))))
    gn ^= reg.AND(Q.none, q) if Q.b else q
    if not P.b: return gn
    H = G[-1] ^ gn
    for j in range(len(P.b) - 1, 0, -1): H = G[j - 1] ^ G[j] ^ reg.AND(P.b[j], H)
    return G[0] ^ reg.AND(P.b[0], H)
def walk_val(W, steps, x):
    u = x
    for k, s in steps: u = W.turn(s, u) if k == "by" else W.turn(u, s)
    return u
rng = random.Random(260)
DUMP = []
# ---------- A ----------
for m, trials, L in ((3, 400, 6), (4, 300, 8)):
    W = World(m); worst = -99
    for _ in range(trials):
        Pw = [(rng.choice(["by", "turns"]), rng.randrange(1, W.N)) for _ in range(rng.randint(0, L))]
        Qw = [(rng.choice(["by", "turns"]), rng.randrange(1, W.N)) for _ in range(rng.randint(0, L))]
        reg = Reg(W.full, W.inputs); P = Side(W, reg, Pw); Q = Side(W, reg, Qw)
        out = two_sided(W, reg, P, Q)
        check(reg.inspan(out) and out == W.tt(lambda x: W.B(walk_val(W, Pw, x), walk_val(W, Qw, x))), "A output")
        bound = 2 * (len(P.b) + len(Q.b)) + (P.f + Q.f) // 2
        check(reg.ands <= bound <= 2 * (len(Pw) + len(Qw)), f"A count {reg.ands} > {bound}")
        worst = max(worst, reg.ands - 2 * (len(Pw) + len(Qw))); DUMP.append(["A", len(Pw) + len(Qw), reg.ands])
    print(f"OK A (m = {m}): {trials} pairs of walks up to {L} steps each: the register program is valid and gives B(P(x), Q(x)) for all {W.N} x,"
          f" with products <= 2 (pP + pQ) + floor((fP + fQ) / 2) <= 2 turns (largest excess over 2 turns: {worst})")
# ---------- B ----------
def ev(W, tr, x):
    if tr == "x": return x
    if tr[0] == "f": return tr[1]
    return W.turn(ev(W, tr[1], x), ev(W, tr[2], x))
def nx(tr): return 1 if tr == "x" else (0 if tr[0] == "f" else nx(tr[1]) + nx(tr[2]))
def nturns(tr): return 0 if tr == "x" or tr[0] == "f" else nturns(tr[1]) + nturns(tr[2]) + 1
def to_walk(W, tr):
    if tr == "x": return []
    s, t = tr[1], tr[2]
    if nx(s) == 1: return to_walk(W, s) + [("turns", ev(W, t, 0))]
    return to_walk(W, t) + [("by", ev(W, s, 0))]
def split(W, tr):
    s, t = tr[1], tr[2]
    if nx(s) == 1 and nx(t) == 1: return s, t, []
    if nx(s) == 2: S, T, up = split(W, s); return S, T, up + [("turns", ev(W, t, 0))]
    S, T, up = split(W, t); return S, T, up + [("by", ev(W, s, 0))]
def one_thing(W, tr, g):
    reg = Reg(W.full, W.inputs); S0, T0, up = split(W, tr)
    S = Side(W, reg, to_walk(W, S0)); T = Side(W, reg, to_walk(W, T0))
    beta = two_sided(W, reg, S, T)
    def readM(h):
        rs = S.read(h); rt = T.read(h)
        return rt ^ (reg.AND(beta, rs) if rs not in (0, W.full) else (beta if rs else 0))
    bys, alpha, conds, consts = [], 0, [], []
    def Finv(h):
        for s in reversed(bys): h = W.turn(s, h)
        return h
    for idx, (k, s) in enumerate(up):
        if k == "by": bys.append(s); alpha = W.turn(s, alpha)
        else:
            conds.append(readM(Finv(s)) ^ (W.full if W.B(alpha, s) else 0))
            c = s
            for k2, s2 in up[idx + 1:]: c = W.turn(s2, c) if k2 == "by" else W.turn(c, s2)
            consts.append(c); alpha ^= s
    Kn = readM(Finv(g)) ^ (W.full if W.B(alpha, g) else 0); K = [W.full if W.B(c, g) else 0 for c in consts]
    if not conds: out = Kn
    else:
        H = K[-1] ^ Kn
        for j in range(len(conds) - 1, 0, -1): H = K[j - 1] ^ K[j] ^ reg.AND(conds[j], H)
        out = K[0] ^ reg.AND(conds[0], H)
    check(reg.inspan(out) and out == W.tt(lambda x: W.B(ev(W, tr, x), g)), "B output")
    pup = sum(1 for k, _ in up if k == "turns")
    bound = 3 * len(S.b) + 2 * len(T.b) + 4 * pup + (S.f + T.f) // 2 + 3
    check(reg.ands <= bound and bound <= 4 * nturns(tr) - 1, f"B count {reg.ands} > {bound}")
    return reg.ands
def rand_tree(W, k):
    items = ["x", "x"] + [("f", rng.randrange(1, W.N)) for _ in range(k)]
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for q, it in enumerate(items) if q not in (i, j)] + [("t", a, b)]
    return items[0]
W = World(3); worst2 = worst4 = -99; n = 0
for _ in range(1500):
    tr = rand_tree(W, rng.randint(0, 12)); a = one_thing(W, tr, rng.randrange(1, W.N)); n += 1; DUMP.append(["B", nturns(tr), a])
    worst2 = max(worst2, a - 2 * nturns(tr)); worst4 = max(worst4, a - 4 * nturns(tr))
W4 = World(4)
for _ in range(300):   # all-paid: each walk is x turning fixed things, and the carrier turns fixed things above
    def chain(k):
        t = "x"
        for _ in range(k): t = ("t", t, ("f", rng.randrange(1, W4.N)))
        return t
    tr = ("t", chain(rng.randint(0, 4)), chain(rng.randint(0, 4)))
    for _ in range(rng.randint(0, 6)): tr = ("t", tr, ("f", rng.randrange(1, W4.N)))
    a = one_thing(W4, tr, rng.randrange(1, W4.N)); n += 1; DUMP.append(["B", nturns(tr), a])
    worst2 = max(worst2, a - 2 * nturns(tr)); worst4 = max(worst4, a - 4 * nturns(tr))
check(worst4 <= -1, "B over 4 turns - 1")
print(f"OK B: {n} things with both uses of x inside (random trees of up to 14 turns, and all-paid ones): valid register programs,"
      f" products <= 3 pS + 2 pT + 4 p_up + floor(f / 2) + 3 <= 4 turns - 1 (largest excess over 2 turns: {worst2}; over 4 turns: {worst4})")
# ---------- C ----------
def coords(W, tr, reg):
    """the 2m coordinate functions of a thing, built turn by turn"""
    if tr == "x": return list(W.inputs)
    if tr[0] == "f": return [W.full if tr[1] >> i & 1 else 0 for i in range(W.D)]
    s, t = coords(W, tr[1], reg), coords(W, tr[2], reg)
    b = bil(W, reg, s, t)
    return [t[i] ^ mul(reg, W, b, s[i]) for i in range(W.D)]
def mul(reg, W, a, b):
    if a in (0, W.full) or b in (0, W.full): return (a & b)
    return reg.AND(a, b)
def bil(W, reg, s, t):
    r = 0
    for i in range(W.m): r ^= mul(reg, W, s[2 * i], t[2 * i + 1]) ^ mul(reg, W, s[2 * i + 1], t[2 * i])
    return r
def rand_multi(W, k, u):
    items = ["x"] * u + [("f", rng.randrange(1, W.N)) for _ in range(max(k, 1 - u))]
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for q, it in enumerate(items) if q not in (i, j)] + [("t", a, b)]
    return items[0]
W = World(3); n = 0
for _ in range(300):
    u = rng.randint(3, 5); a = rand_multi(W, rng.randint(0, 6), u); b = rand_multi(W, rng.randint(0, 4), rng.randint(0, 2))
    reg = Reg(W.full, W.inputs); out = bil(W, reg, coords(W, a, reg), coords(W, b, reg))
    check(reg.inspan(out) and out == W.tt(lambda x: W.B(ev(W, a, x), ev(W, b, x))), "C output")
    check(reg.ands <= 2 * W.m * (2 * (nturns(a) + nturns(b)) + 1), "C count"); n += 1
print(f"OK C: {n} comparings with 3 to 7 uses of x in a world of 3 pairs: the coordinates turn by turn give a valid register program with"
      " products <= 2m (2 turns + 1): linear in the acts on a fixed world (the factor is the world's size)")
# ---------- D ----------
def fixeds(tr): return [] if tr == "x" else ([tr[1]] if tr[0] == "f" else fixeds(tr[1]) + fixeds(tr[2]))
W = World(3); n = 0
for _ in range(400):
    a = rand_tree(W, rng.randint(0, 6)); b = ("f", rng.randrange(1, W.N)) if rng.random() < 0.5 else rand_multi(W, rng.randint(0, 3), 0)
    F = fixeds(a) + fixeds(b); t = nturns(a) + nturns(b)
    check(len(F) <= t, "barrier count")
    R = [W.B(ev(W, a, x), ev(W, b, x)) for x in range(W.N)]; seen = {}
    for x in range(W.N):
        key = tuple(W.B(f, x) for f in F)
        check(seen.setdefault(key, R[x]) == R[x], "the reading depends only on the answers"); n += 1 if False else 0
    n += 1
print(f"OK D: {n} comparings with two uses of x: each uses at most as many fixed things as turns, and its reading depends only on x's answers to them")
# ---------- E ----------
obl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "84m_two_uses.obl")).read()
want = {mm.group(1): [int(v) for v in mm.group(2).split(",")] for mm in re.finditer(r"^read (\w+) = \[([0-9, ]+)\]", obl, re.M)}
W = World(2); a_, b_ = 1, 4   # P = [turns a], Q = [by b]: B(T_x a, T_b x) with a = a1, b = a2 (silent); answers pa, pb
got = {"pa": [], "pb": [], "reading": [], "product": []}
for x in sorted(range(W.N), key=lambda x: (W.B(a_, x), W.B(b_, x), x)):
    pass
cases = [(0, 0), (0, 1), (1, 0), (1, 1)]
for pa, pb in cases:
    xs = [x for x in range(W.N) if W.B(a_, x) == pa and W.B(b_, x) == pb]
    vals = {W.B(W.turn(x, a_), W.turn(b_, x)) for x in xs}
    check(len(vals) == 1, "E: the reading is a function of the two answers"); got["pa"].append(pa); got["pb"].append(pb)
    got["reading"].append(vals.pop()); got["product"].append(pa & pb)
check(got == want, f"E reads {want} against {got}")
print("OK E: the reads of checks/obl/84m_two_uses.obl (x turns a1; a2 turns x; compared), recomputed from the world of two pairs, are as written")
if os.environ.get("TWOUSES_DUMP"):
    import json; json.dump(DUMP, open(os.environ["TWOUSES_DUMP"], "w"))
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
