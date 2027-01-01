#!/usr/bin/env python3
"""Step 264 (Maldacena session, Jan 1, 2027). Any number of uses of x: is the register's count bounded by the acts, whatever the world?
The register is built as a circuit, gate by gate, and checked: every product's two inputs lie in the span (over F2) of the wires
made so far, and the output is the reading for every x. So each count is a register program that works.
A. The general construction (any number u of uses, any nesting). A thing carrying x is x, a meeting T_s(t) of two things carrying x,
   or a walk segment over one of these. A reading against a fixed thing goes down one level at a time: a segment costs one product
   (its "no failure" gate), a meeting one (beta times the reading of s). A reading between two things peels the left one, a fixed turn
   moving to the other side. Each program is checked, and its products are checked against the count proved on paper:
       products <= 8 u P + 5 u^2 + 3 u + floor(u^2 F / 4) <= (13 u + u^2/4)(turns + 1)
   (P: turns made by a thing carrying x; F: turns of a thing carrying x by a fixed thing; u <= turns + 2 by TwoUses.answers_used).
   So for each fixed number of uses the count is linear in the acts, whatever the world.
B. Adversarial shapes (meetings nested like a caterpillar, or balanced; long segments): the measured products stay near u times the turns.
C. Any program at all (things reused, several comparings, any uses): the table of every pair of things, one product per new pair
   (by turn_is): products <= turns x things. So every bill is at most quadratic in the acts, whatever the world.
D. The native file's reads. Prints OK lines; exits 1 on any failure."""
import os, random, re, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
# a register circuit builder with verification: every product's operands must lie in the span of the wires so far
class Reg:
    def __init__(self, npts, inputs):
        self.N = npts; self.full = (1 << npts) - 1; self.piv = {}; self.ands = 0
        for f in [self.full] + inputs: self._add(f)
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

# general construction: any number of uses of x; memoized readings; every gate checked
sys.setrecursionlimit(10000)
class W:
    def __init__(self, m):
        self.m, self.D, self.N = m, 2*m, 1 << (2*m); self.full = (1 << self.N) - 1
        self.inputs = [self.tt(lambda x, i=i: x >> i & 1) for i in range(self.D)]
    def B(self, u, v):
        sw = ((v & 0x55555555) << 1) | ((v >> 1) & 0x55555555); return bin(u & sw).count("1") & 1
    def turn(self, s, t): return t ^ s if self.B(s, t) else t
    def tt(self, fn): return sum(1 << x for x in range(self.N) if fn(x))
    def I(self): return tuple(1 << i for i in range(self.D))
    def apply(self, K, v):
        r = 0
        for i in range(self.D):
            if v >> i & 1: r ^= K[i]
        return r
    def comp(self, K, L): return tuple(self.apply(K, c) for c in L)       # K after L
    def T(self, s): return tuple(self.turn(s, 1 << i) for i in range(self.D))   # the transvection as a matrix
    def inv(self, K):
        # K is a product of transvections, so an isometry; invert by brute force on basis (solve)
        N = self.D; rows = list(K); inv = [0]*N
        # Gaussian elimination: find, for each basis vector e_i, v with K v = e_i
        cols = [(K[j], 1 << j) for j in range(N)]
        piv = []
        for c, tag in cols:
            for pc, pt in piv:
                if c ^ pc < c: c ^= pc; tag ^= pt
            if c: piv.append((c, tag))
        piv.sort(key=lambda t: -t[0])
        def solve(e):
            t = 0; r = e
            for pc, pt in sorted(piv, key=lambda t: -t[0]):
                if r ^ pc < r: r ^= pc; t ^= pt
            assert r == 0; return t
        return tuple(solve(1 << i) for i in range(N))
def nx(tr): return 1 if tr == "x" else (0 if tr[0] == "f" else nx(tr[1]) + nx(tr[2]))
def nturns(tr): return 0 if tr == "x" or tr[0] == "f" else nturns(tr[1]) + nturns(tr[2]) + 1
def ev(w, tr, x):
    if tr == "x": return x
    if tr[0] == "f": return tr[1]
    return w.turn(ev(w, tr[1], x), ev(w, tr[2], x))
class Gen:
    def __init__(self, w):
        self.w = w; self.reg = Reg(w.N, w.inputs); self.rmemo = {}; self.pmemo = {}; self.seg = {}
    def const(self, b): return self.w.full if b else 0
    def norm(self, tr):
        """('X',) | ('M', s, t) | ('S', base, steps) | ('C', value)"""
        w = self.w
        if nx(tr) == 0: return ("C", ev(w, tr, 0))
        if tr == "x": return ("X",)
        s, t = tr[1], tr[2]
        if nx(s) and nx(t): return ("M", s, t)
        steps = []; cur = tr
        while cur != "x" and not (nx(cur[1]) and nx(cur[2])):
            s, t = cur[1], cur[2]
            if nx(t): steps.append(("by", ev(w, s, 0))); cur = t
            else: steps.append(("turns", ev(w, t, 0))); cur = s
        return ("S", cur, tuple(reversed(steps)))
    def segment(self, base, steps):
        key = (id(base), base if isinstance(base, str) else None, steps)
        key = (repr(base), steps)
        if key in self.seg: return self.seg[key]
        w = self.w; F = w.I(); alpha = 0; conds, consts = [], []
        for idx, (k, s) in enumerate(steps):
            if k == "by": F = w.comp(w.T(s), F); alpha = w.turn(s, alpha)
            else:
                Fi = w.inv(F)
                conds.append(self.read(base, w.apply(Fi, s)) ^ self.const(w.B(alpha, s)))
                c = s
                for k2, s2 in steps[idx + 1:]: c = w.turn(s2, c) if k2 == "by" else w.turn(c, s2)
                consts.append(c); alpha ^= s
        info = {"F": F, "alpha": alpha, "conds": conds, "consts": consts, "ind": None}
        self.seg[key] = info; return info
    def indicators(self, info):
        if info["ind"] is None:
            rho = [self.w.full]
            for j, b in enumerate(info["conds"]): rho.append(b if j == 0 else self.reg.AND(rho[-1], b))
            info["ind"] = (rho[-1], [rho[j] ^ rho[j + 1] for j in range(len(info["conds"]))])
        return info["ind"]
    def mul(self, a, b):
        full = self.w.full
        if a in (0, full) or b in (0, full): return a & b
        return self.reg.AND(a, b)
    def read(self, tr, h):
        """B(tr(x), h) as a wire"""
        key = (repr(tr), h)
        if key in self.rmemo: return self.rmemo[key]
        w = self.w; n = self.norm(tr)
        if n[0] == "C": r = self.const(w.B(n[1], h))
        elif n[0] == "X": r = w.tt(lambda x: w.B(x, h))
        elif n[0] == "M":
            s, t = n[1], n[2]; beta = self.pair(s, t, w.I())
            r = self.read(t, h) ^ self.mul(beta, self.read(s, h))
        else:
            base, steps = n[1], n[2]; info = self.segment(base, steps)
            r = 0
            if info["conds"]:
                none, fail = self.indicators(info)
                for j, c in enumerate(info["consts"]):
                    if w.B(c, h): r ^= fail[j]
            else: none = w.full
            inner = self.read(base, w.apply(w.inv(info["F"]), h)) ^ self.const(w.B(info["alpha"], h))
            r ^= self.mul(none, inner)
        self.rmemo[key] = r; return r
    def pair(self, a, b, K):
        """B(a(x), K b(x)) as a wire"""
        key = (repr(a), repr(b), K)
        if key in self.pmemo: return self.pmemo[key]
        w = self.w; na, nb = self.norm(a), self.norm(b)
        Ki = w.inv(K)
        if na[0] == "C": r = self.read(b, w.apply(Ki, na[1]))
        elif nb[0] == "C": r = self.read(a, w.apply(K, nb[1]))
        elif na[0] == "M":
            s, t = na[1], na[2]; beta = self.pair(s, t, w.I())
            r = self.pair(t, b, K) ^ self.mul(beta, self.pair(s, b, K))
        elif na[0] == "S":
            base, steps = na[1], na[2]; info = self.segment(base, steps)
            G = [self.read(b, w.apply(Ki, c)) for c in info["consts"]]
            Fi = w.inv(info["F"])
            gn = self.pair(base, b, w.comp(Fi, K)) ^ self.read(b, w.apply(Ki, info["alpha"]))
            if not info["conds"]: r = gn
            else:
                H = G[-1] ^ gn
                for j in range(len(info["conds"]) - 1, 0, -1): H = G[j - 1] ^ G[j] ^ self.mul(info["conds"][j], H)
                r = G[0] ^ self.mul(info["conds"][0], H)
        else:   # a is x
            if nb[0] == "X":
                r = quad(w, self.reg, w.tt(lambda x: w.B(x, w.apply(K, x))))
            else:
                r = self.pair(b, "x", Ki)
        self.pmemo[key] = r; return r
def quad(w, reg, f):
    a = [(f >> x) & 1 for x in range(w.N)]
    for i in range(w.D):
        for x in range(w.N):
            if x >> i & 1: a[x] ^= a[x ^ (1 << i)]
    mons = [x for x in range(w.N) if a[x]]
    assert all(bin(x).count("1") <= 2 for x in mons)
    Q = {x for x in mons if bin(x).count("1") == 2}; wire = 0
    for x in mons:
        if bin(x).count("1") < 2: wire ^= (w.full if x == 0 else w.tt(lambda y, x=x: (y & x) != 0))
    while Q:
        mon = min(Q); i, j = [k for k in range(w.D) if mon >> k & 1]
        Li = {k for k in range(w.D) if k not in (i, j) and ((1 << i) | (1 << k)) in Q}
        Lj = {k for k in range(w.D) if k not in (i, j) and ((1 << j) | (1 << k)) in Q}
        u = w.tt(lambda y: ((y >> i) & 1) ^ (sum((y >> k) & 1 for k in Lj) & 1))
        v = w.tt(lambda y: ((y >> j) & 1) ^ (sum((y >> k) & 1 for k in Li) & 1))
        wire ^= reg.AND(u, v)
        for k in Li: Q ^= {(1 << i) | (1 << k)}
        for k in Lj: Q ^= {(1 << j) | (1 << k)}
        Q ^= {mon}
        for k in Li:
            for l in Lj:
                if k != l: Q ^= {(1 << k) | (1 << l)}
                else: wire ^= w.tt(lambda y, k=k: (y >> k) & 1)
    return wire
def rand_tree(w, rng, k, u):
    items = ["x"] * u + [("f", rng.randrange(1, w.N)) for _ in range(max(k, 1 - u))]
    while len(items) > 1:
        i, j = rng.sample(range(len(items)), 2); a, b = items[i], items[j]
        items = [it for q, it in enumerate(items) if q not in (i, j)] + [("t", a, b)]
    return items[0]

def stats(tr):
    if nx(tr) == 0 or tr == "x": return 0, 0
    s, t = tr[1], tr[2]; Ps, Fs = stats(s); Pt, Ft = stats(t)
    if nx(s) and nx(t): return Ps + Pt, Fs + Ft
    if nx(s): return Ps + 1, Fs
    return Pt, Ft + 1
def bound(u, P, F): return 8 * u * P + 5 * u * u + 3 * u + (u * u * F) // 4
def run(w, a, b, tag):
    g = Gen(w); out = g.pair(a, b, w.I())
    check(g.reg.inspan(out) and out == w.tt(lambda x: w.B(ev(w, a, x), ev(w, b, x))), tag + " output")
    u = nx(a) + nx(b); Pa, Fa = stats(a); Pb, Fb = stats(b); t = nturns(a) + nturns(b); uu = max(u, 1)
    bd = bound(uu, Pa + Pb, Fa + Fb)
    check(g.reg.ands <= bd, f"{tag}: {g.reg.ands} products above the formula {bd}")
    check(bd <= (13 * uu + (uu * uu) // 4 + 1) * (t + 1), f"{tag}: formula above (13u + u^2/4)(turns + 1)")
    check(u <= t + 2, "uses at most turns + 2")
    DUMP.append([tag, u, t, g.reg.ands, bd])
    return u, t, g.reg.ands, bd
rng = random.Random(264)
DUMP = []
# ---------- A ----------
rows = []
for m, trials, kmax in ((3, 500, 20), (4, 120, 12)):
    w = W(m)
    for _ in range(trials):
        u = rng.randint(1, 10); ua = rng.randint(0, u)
        a = rand_tree(w, rng, rng.randint(0, kmax), ua); b = rand_tree(w, rng, rng.randint(0, kmax // 2), u - ua)
        rows.append(run(w, a, b, "A"))
print(f"OK A: {len(rows)} comparings with 1 to 10 uses of x, up to {max(r[1] for r in rows)} turns, worlds of 3 and 4 pairs: every register program"
      f" valid and exact; products within 8uP + 5u^2 + 3u + floor(u^2 F/4) (largest share of it used: {max(r[2] / r[3] for r in rows):.3f})")
# ---------- B ----------
w = W(3)
def walk(base, k, paid):
    t = base
    for _ in range(k):
        f = ("f", rng.randrange(1, w.N)); t = ("t", t, f) if rng.random() < paid else ("t", f, t)
    return t
ratios = {}
for shape in ("caterpillar", "balanced"):
    for paid in (1.0, 0.5, 0.2):
        for u in range(2, 11):
            for L in (1, 2, 3):
                if shape == "caterpillar":
                    cur = walk("x", L, paid)
                    for i in range(u - 1):
                        o = walk("x", L, paid); cur = ("t", cur, o) if rng.random() < 0.5 else ("t", o, cur); cur = walk(cur, L, paid)
                else:
                    items = [walk("x", L, paid) for _ in range(u)]
                    while len(items) > 1:
                        p, q = items.pop(0), items.pop(0); items.append(walk(("t", p, q), L, paid))
                    cur = items[0]
                uu, t, n, bd = run(w, cur, ("f", rng.randrange(1, w.N)), "B")
                ratios[u] = max(ratios.get(u, 0), n / (u * t))
print("OK B: caterpillar and balanced meetings, segments of 1 to 3 steps, paid shares 1, 0.5, 0.2: all valid and within the formula;"
      " largest products/(uses x turns) by uses: " + ", ".join(f"{u}: {r:.2f}" for u, r in sorted(ratios.items())))
# ---------- C ----------
def table_program(w, prog, comps):
    """prog: list of ('x',) | ('f', v) | ('t', i, j) meaning T_(node i)(node j); comps: list of (i, j). Builds the pair table."""
    reg = Reg(w.N, w.inputs); R = {}
    vals = []
    def mul(p, q):
        if p in (0, w.full) or q in (0, w.full): return p & q
        return reg.AND(p, q)
    for k, ins in enumerate(prog):
        if ins[0] == "x": vals.append(lambda x: x)
        elif ins[0] == "f": vals.append(lambda x, v=ins[1]: v)
        else: vals.append(lambda x, i=ins[1], j=ins[2]: w.turn(vals[i](x), vals[j](x)))
        for l in range(k + 1):
            if l == k: R[(k, k)] = 0; continue
            a, b = prog[k], prog[l]
            if ins[0] == "t":
                s, t = ins[1], ins[2]
                R[(k, l)] = R[key(t, l)] ^ mul(R[key(s, t)], R[key(s, l)])
            elif prog[l][0] == "t":   # cannot happen: l < k and k is a leaf only if all earlier were leaves or not; handle generally
                R[(k, l)] = None
            else:
                R[(k, l)] = leafpair(w, ins, prog[l])
        for l in range(k):   # pairs with earlier turn nodes when k is a leaf
            if R[(k, l)] is None:
                s, t = prog[l][1], prog[l][2]; R[(k, l)] = R[key(t, k)] ^ mul(R[key(s, t)], R[key(s, k)])
    out = 0
    for i, j in comps: out ^= R[key(i, j)]
    truth = w.tt(lambda x: sum(w.B(vals[i](x), vals[j](x)) for i, j in comps) % 2)
    check(reg.inspan(out) and out == truth, "C output")
    return reg.ands
def key(i, j): return (i, j) if i >= j else (j, i)
def leafpair(w, p, q):
    if p[0] == "x" and q[0] == "x": return 0
    if p[0] == "x": return w.tt(lambda x: w.B(x, q[1]))
    if q[0] == "x": return w.tt(lambda x: w.B(p[1], x))
    return w.full if w.B(p[1], q[1]) else 0
w = W(3); worstC = 0; nC = 0
for _ in range(300):
    prog = [("x",)] + [("f", rng.randrange(1, w.N)) for _ in range(rng.randint(1, 4))]
    for k in range(rng.randint(1, 12)):
        i, j = rng.randrange(len(prog)), rng.randrange(len(prog)); prog.append(("t", i, j))
        if rng.random() < 0.2: prog.append(("f", rng.randrange(1, w.N)))
    comps = [(rng.randrange(len(prog)), rng.randrange(len(prog))) for _ in range(rng.randint(1, 3))]
    n = table_program(w, prog, comps); T = sum(1 for p in prog if p[0] == "t")
    DUMP.append(["C", 0, T * (len(prog) - 1), n, T * (len(prog) - 1)]); check(n <= T * (len(prog) - 1), "C: products above turns x things"); worstC = max(worstC, n / max(T * (len(prog) - 1), 1)); nC += 1
print(f"OK C: {nC} programs with reuse, 1 to 3 comparings and any uses of x: the pair table is a valid register program with"
      f" products <= turns x things (largest share used {worstC:.2f}): every bill at most quadratic in the acts, whatever the world")
# ---------- D ----------
obl = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "obl", "85m_three_uses.obl")).read()
want = {mm.group(1): [int(v) for v in mm.group(2).split(",")] for mm in re.finditer(r"^read (\w+) = \[([0-9, ]+)\]", obl, re.M)}
w = W(2); a = ("t", ("t", "x", ("f", 1)), ("t", ("f", 4), "x")); b = "x"
got = {"p1": [], "p2": [], "plain": [], "product": [], "reading": []}
for p1, p2 in ((0, 0), (0, 1), (1, 0), (1, 1)):
    vs = {w.B(ev(w, a, x), ev(w, b, x)) for x in range(w.N) if w.B(1, x) == p1 and w.B(4, x) == p2}
    check(len(vs) == 1, "D: a function of the two answers")
    got["p1"].append(p1); got["p2"].append(p2); got["plain"].append(p1 ^ p2); got["product"].append(p1 & p2); got["reading"].append(vs.pop())
check(got == want, f"D reads {want} against {got}")
uD, tD, nD, bdD = run(w, a, b, "D")
check(uD == 3 and tD == 3 and got["reading"] == [p ^ q ^ (p & q) for p, q in zip(got["p1"], got["p2"])], "D: three uses, three turns, reading p1 + p2 + p1 p2")
print(f"OK D: the reads of checks/obl/85m_three_uses.obl ([[x, a1], [a2, x]] against x; three uses, three turns) are as written: one product is enough (p1 + p2 + p1 p2) and needed (degree 2); the general construction spends {nD}, within its bound {bdD}")
if os.environ.get("ALLUSES_DUMP"):
    import json; json.dump(DUMP, open(os.environ["ALLUSES_DUMP"], "w"))
if fails: print(f"{fails} FAILURES"); sys.exit(1)
print("ALL OK")
