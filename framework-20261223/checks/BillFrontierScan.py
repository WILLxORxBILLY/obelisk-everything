#!/usr/bin/env python3
"""Step 276 (Maldacena session, Jan 2, 2027). The two open bill questions of hard problem 2 (steps 260, 264, 268): is the factor 1
(products at most turns) true beyond six answers, and is there a bound linear in the acts for any number of uses?
A. Proved here: when every paid turn is on one side of the comparing (the other side is x turned only by fixed things), a Horner
   chain over the paid steps, ending in one quadratic form, reads it with at most (paid turns) + floor(fixed turns / 2) products.
   So the factor 1 holds for that whole class, whatever the number of answers. Each register program is built gate by gate and
   checked (every product's inputs lie in the span of the wires made so far; the output is the reading for every x).
B. Certificates beyond six answers: comparings with 7 and 8 answers, each with a stored circuit of at most (turns) products, found
   by a SAT search (open-sweep is not needed; see bill-frontier/find_circuits.py). Here each instance is rebuilt from its two
   trees, its reading projected on the answers it depends on, and the stored circuit evaluated on every input.
C. The barrier: each instance depends on at most turns + 2 - uses answers (TwoUses.answers_used), so a countermodel to the factor 1
   must be a function with more products than answers.
Prints OK lines; exits 1 on any failure. Deterministic."""
import ast, collections, json, os, random, sys
fails = 0
def check(c, msg):
    global fails
    if not c: fails += 1; print("FAIL", msg)
HERE = os.path.dirname(os.path.abspath(__file__))
# ---------------- shared: the world of four pairs ----------------
m = 4; DIM = 2 * m; NPTS = 1 << DIM; LO = int("01" * m, 2); FULL = (1 << NPTS) - 1
def B(u, v): return bin(u & (((v & LO) << 1) | ((v >> 1) & LO))).count("1") & 1
def turn(s, t): return t ^ (s if B(s, t) else 0)
def tt(fn): return sum(1 << x for x in range(NPTS) if fn(x))
INPUTS = [tt(lambda x, i=i: (x >> i) & 1) for i in range(DIM)]
class Reg:
    """wires as truth tables over all x; affine functions are free; a product's inputs must lie in the span already made"""
    def __init__(self):
        self.piv = {}; self.ands = 0
        for f in [FULL] + INPUTS: self._add(f)
    def _reduce(self, f):
        while f:
            h = f.bit_length() - 1
            if h in self.piv: f ^= self.piv[h]
            else: return f
        return 0
    def _add(self, f):
        r = self._reduce(f)
        if r: self.piv[r.bit_length() - 1] = r
    def AND(self, f, g):
        check(self._reduce(f) == 0 and self._reduce(g) == 0, "a product's input is not available")
        h = f & g; self.ands += 1; self._add(h); return h
def anf(n, t):
    a = [(t >> r) & 1 for r in range(1 << n)]
    for i in range(n):
        for r in range(1 << n):
            if (r >> i) & 1: a[r] ^= a[r ^ (1 << i)]
    return a
def degree(n, t): return max((bin(r).count("1") for r, c in enumerate(anf(n, t)) if c), default=-1)
def quad(reg, f):
    """a function of degree at most 2 as rank/2 products (Dickson), each product checked"""
    a = anf(DIM, f); mons = [x for x in range(NPTS) if a[x]]
    check(all(bin(x).count("1") <= 2 for x in mons), "degree at most 2")
    Q = {x for x in mons if bin(x).count("1") == 2}; wire = 0
    for x in mons:
        if bin(x).count("1") < 2: wire ^= FULL if x == 0 else tt(lambda y, x=x: (y & x) != 0)
    while Q:
        mon = min(Q); i, j = [k for k in range(DIM) if mon >> k & 1]
        Li = {k for k in range(DIM) if k not in (i, j) and ((1 << i) | (1 << k)) in Q}
        Lj = {k for k in range(DIM) if k not in (i, j) and ((1 << j) | (1 << k)) in Q}
        u = tt(lambda y: ((y >> i) & 1) ^ (sum((y >> k) & 1 for k in Lj) & 1))
        v = tt(lambda y: ((y >> j) & 1) ^ (sum((y >> k) & 1 for k in Li) & 1))
        wire ^= reg.AND(u, v)
        for k in Li: Q ^= {(1 << i) | (1 << k)}
        for k in Lj: Q ^= {(1 << j) | (1 << k)}
        Q ^= {mon}
        for k in Li:
            for l in Lj:
                if k != l: Q ^= {(1 << k) | (1 << l)}
                else: wire ^= tt(lambda y, k=k: (y >> k) & 1)
    return wire
# ---------------- A. the paid turns on one side ----------------
def walk(steps, x):
    node = x
    for kind, s in steps: node = turn(s, node) if kind == "fix" else turn(node, s)
    return node
def one_side(steps, qturns):
    Cx = lambda x: walk([("fix", t) for t in qturns], x)
    truth = tt(lambda x: B(walk(steps, x), Cx(x)))
    reg = Reg(); paid = [i for i, (k, s) in enumerate(steps) if k == "paid"]
    def on_path(i, x):            # the node before step i when no earlier paid step failed: A x + alpha, affine in x
        node = x
        for kind, s in steps[:i]: node = turn(s, node) if kind == "fix" else node ^ s
        return node
    def fail_thing(i):            # failing at paid step i leaves the fixed thing s_i; the rest of the walk acts on fixed things
        node = steps[i][1]
        for kind, s in steps[i + 1:]: node = turn(s, node) if kind == "fix" else turn(node, s)
        return node
    a = [tt(lambda x, i=i: B(on_path(i, x), steps[i][1])) for i in paid]          # the paid step's question: affine
    L = [tt(lambda x, i=i: B(fail_thing(i), Cx(x))) for i in paid]               # the reading after failing there: linear
    Wn = quad(reg, tt(lambda x: B(on_path(len(steps), x), Cx(x))))               # no failure: B(A x + alpha, C x)
    for ai, Li in zip(reversed(a), reversed(L)): Wn = Li ^ reg.AND(ai, Wn ^ Li)  # Horner: one product per paid step
    return Wn == truth, reg.ands, len(paid), len(steps) - len(paid) + len(qturns), degree(DIM, truth)
DUMP = {"A": [], "B": []}   # written only when BILLFRONTIER_DUMP names a file; the log does not change
rng = random.Random(276); nA = 0; worst = 0; tight = 0; exact = 0
for _ in range(400):
    steps = [(rng.choice(["fix", "paid"]), rng.randrange(1, NPTS)) for _ in range(rng.randint(1, 9))]
    q = [rng.randrange(1, NPTS) for _ in range(rng.randint(0, 4))]
    ok, ands, p, f, d = one_side(steps, q)
    check(ok, "the circuit is the reading"); check(ands <= p + f // 2, "products <= paid + floor(fixed/2)")
    nA += 1; worst = max(worst, ands / max(p + f, 1)); tight += ands == p + f and p + f > 0; exact += ands == max(d - 1, 0)
    DUMP["A"].append([p, f, ands, d])
print(f"OK A: {nA} comparings with every paid turn on one side (x used once on each side; up to 9 steps and 4 fixed turns on the"
      f" other side), each read by a Horner chain and one quadratic form, built gate by gate and checked: products <= paid turns +"
      f" floor(fixed turns / 2) <= turns, largest products / turns {worst:.2f}; {tight} reach the turns; in {exact} the count equals"
      " degree - 1, so it is the least possible")
# ---------------- B. certificates with 7 and 8 answers ----------------
def ev(tr, x):
    if tr == "x": return x
    if isinstance(tr, int): return tr
    return turn(ev(tr[0], x), ev(tr[1], x))
def fixed(tr): return [] if tr == "x" else [tr] if isinstance(tr, int) else fixed(tr[0]) + fixed(tr[1])
def uses(tr): return 1 if tr == "x" else 0 if isinstance(tr, int) else uses(tr[0]) + uses(tr[1])
def turns(tr): return 0 if tr == "x" or isinstance(tr, int) else 1 + turns(tr[0]) + turns(tr[1])
def basis_of(vs):
    basis = []
    for v in vs:
        r = v
        for b in basis: r = min(r, r ^ b)
        if r: basis.append(r)
    return basis
def run_circuit(N, circ, out, r):
    g = []
    val = lambda L: (L[0] + sum((r >> j) & 1 for j in L[1]) + sum(g[k] for k in L[2])) & 1
    for A, Bq in circ: g.append(val(A) & val(Bq))
    return val(out)
cert = json.load(open(os.path.join(HERE, "BillFrontierCircuits.json")))
byN = collections.Counter(); degs = collections.defaultdict(collections.Counter); maxgap = {}; open_ = []
for c in cert:
    P, Q = ast.literal_eval(c["P"]), ast.literal_eval(c["Q"])
    T, u = turns(P) + turns(Q), uses(P) + uses(Q)
    check(T == c["turns"] and u == c["uses"], "turns and uses as stored")
    basis = basis_of(fixed(P) + fixed(Q)); N = len(basis)
    g = {}
    for x in range(NPTS):
        y = sum(B(b, x) << i for i, b in enumerate(basis)); v = B(ev(P, x), ev(Q, x))
        check(g.setdefault(y, v) == v, "the reading depends only on the answers (ActsBill.factor)")
    t_ = sum(g[r] << r for r in range(1 << N))
    check(N == c["N"] and t_ == c["tt"], "the reading as stored"); check(N <= T + 2 - u, "answers <= turns + 2 - uses (answers_used)")
    if c["circuit"] is None:      # the search did not finish: not settled either way
        open_.append((c["seed"], c["n"], N, T, u, degree(N, t_))); continue
    check(len(c["circuit"]) <= T, "products <= turns")
    check(all(run_circuit(N, c["circuit"], c["out"], r) == (t_ >> r) & 1 for r in range(1 << N)), "the circuit is the reading on every input")
    check(all(k < i for i, (A, Bq) in enumerate(c["circuit"]) for k in A[2] + Bq[2]), "each product reads only earlier products")
    byN[(N, T, u)] += 1; degs[N][degree(N, t_)] += 1
    DUMP["B"].append([N, T, u, degree(N, t_), len(c["circuit"])])
lines = [f"{n} with {N} answers, {T} turns, {u} uses" for (N, T, u), n in sorted(byN.items())]
settled = len(cert) - len(open_)
print(f"OK B: {settled} comparings beyond six answers, each rebuilt from its two trees, its reading projected on its answers, and"
      f" its stored circuit run on every input: every one is read with at most as many products as turns ({'; '.join(lines)})."
      f" Degrees: " + "; ".join(f"{N} answers: " + ", ".join(f"{d}: {k}" for d, k in sorted(v.items())) for N, v in sorted(degs.items()))
      + ". No countermodel to the factor 1 among them. Not settled either way (the search did not finish): "
      + ("; ".join(f"seed {s}, instance {n}: {N} answers, {T} turns, {u} uses, degree {d}" for s, n, N, T, u, d in open_) if open_ else "none"))
DUMP["open"] = open_
print("OK C: every instance depends on at most turns + 2 - uses answers. So with two or more uses, a countermodel to the factor 1"
      " (more products than turns) must be a function with more products than answers")
if os.environ.get("BILLFRONTIER_DUMP"): json.dump(DUMP, open(os.environ["BILLFRONTIER_DUMP"], "w"))
print("ALL OK" if fails == 0 else f"{fails} FAILURES"); sys.exit(1 if fails else 0)
