"""Own checks for ALGORITHM.md. Agent-written 2026-12-23.
Reimplements, from their source text, the pieces it tests. Runs no file from the collection.
Run: python3 -I algorithm_check.py  (stdlib only, fixed seed)."""
import itertools, random, math
random.seed(20261223)
OK = []; TESTED = []
def check(name, cond):
    OK.append((name, bool(cond))); print(f"{len(OK):2d} " + ("PASS " if cond else "FAIL ") + name)

# ---------- 1. The test (covers / recovery) and Force ----------
def covers_rust(R, q):   # dictionary.rs eval_covers: least i, then least j
    n = len(R)
    for i in range(n):
        for j in range(i+1, n):
            if R[i] == R[j] and q[i] != q[j]:
                K = max(len({q[b] for b in range(n) if R[b] == R[a]}) for a in range(n))
                return ('collision', (i, j), K)
    return ('determined', None, 1)
def covers_core(R, q):   # Finite.swift collision: arrival scan against first row of each class
    first = {}
    for row, r in enumerate(R):
        if r in first:
            if q[row] != q[first[r]]: return ('collision', (first[r], row))
        else: first[r] = row
    return ('determined', None)
def force(R, r, q):      # F16 / eval_force: set of compatible answers
    s = {q[i] for i in range(len(R)) if R[i] == r}
    return {frozenset(): 'Neither (Infeasible)', frozenset({0}): "Isn't (Forced false)",
            frozenset({1}): 'Is (Forced true)', frozenset({0, 1}): 'Both (Free)'}[frozenset(s)]
def recovers(R, q):      # recovery_iff_constant_on_fibres, as a definition
    return all(q[i] == q[j] for i in range(len(R)) for j in range(len(R)) if R[i] == R[j])

R, q = [0, 1, 1, 0], [0, 0, 1, 1]
check("engines disagree on least collision for R=[0,1,1,0], q=[0,0,1,1]: Rust (0,3), Core (1,2)",
      covers_rust(R, q)[1] == (0, 3) and covers_core(R, q)[1] == (1, 2))
agree = 0; diff = 0
for _ in range(3000):
    n = random.randint(2, 8); R = [random.randint(0, 2) for _ in range(n)]; q = [random.randint(0, 1) for _ in range(n)]
    a, b = covers_rust(R, q), covers_core(R, q)
    assert (a[0] == 'determined') == (b[0] == 'determined') == recovers(R, q)
    if a[0] == 'collision': (agree := agree + 1) if a[1] == b[1] else (diff := diff + 1)
check(f"verdicts always agree; witnesses differ in {diff} of {agree+diff} random collisions", diff > 0)
ok = True
for _ in range(3000):
    n = random.randint(1, 8); R = [random.randint(0, 2) for _ in range(n)]; q = [random.randint(0, 1) for _ in range(n)]
    ok &= recovers(R, q) == all(force(R, r, q) != 'Both (Free)' for r in set(R))
check("test = no attained record value is Both (F16 cell 30 restated)", ok)

# ---------- 2. Three meanings of 'minimum repair' ----------
def ceil_log2(m): return 0 if m <= 1 else math.ceil(math.log2(m))
def frozen_bits(R, q):  # F24 / covers supplement_labels: keep R, add ceil(log2 K)
    return ceil_log2(max(len({q[b] for b in range(len(R)) if R[b] == R[a]}) for a in range(len(R))))
def reencode_bits(R, q):  # F24 note: re-encode the joint record from scratch, minus old width
    return ceil_log2(len(set(zip(R, q)))) - ceil_log2(len(set(R)))
def core_probes(R, q, menu):  # Finite.swift protection: fewest probe columns from a menu
    for k in range(len(menu) + 1):
        for S in itertools.combinations(range(len(menu)), k):
            rec = [(R[i],) + tuple(menu[s][i] for s in S) for i in range(len(R))]
            if recovers(rec, q): return k
    return None
cnt = {'frozen>reencode': 0, 'probes>frozen': 0, 'total': 0}
for _ in range(1500):
    n = random.randint(3, 7); R = [random.randint(0, 2) for _ in range(n)]; q = [random.randint(0, 3) for _ in range(n)]
    menu = [[random.randint(0, 1) for _ in range(n)] for _ in range(4)]
    f, r, p = frozen_bits(R, q), reencode_bits(R, q), core_probes(R, q, menu)
    cnt['total'] += 1; cnt['frozen>reencode'] += f > r
    if p is not None and p > f: cnt['probes>frozen'] += 1
check(f"the three repair measures differ: frozen > re-encoded in {cnt['frozen>reencode']}, "
      f"menu-probe count > frozen bits in {cnt['probes>frozen']}, of {cnt['total']} random cases",
      cnt['frozen>reencode'] > 0 and cnt['probes>frozen'] > 0)

# ---------- 3. 'Two structures': fibre factorization and the commutation radical ----------
def rand_alt(n):
    B = [[0]*n for _ in range(n)]
    for i in range(n):
        for j in range(i+1, n): B[i][j] = B[j][i] = random.randint(0, 1)
    return B
def form(B, u, v): return sum(u[i]*B[i][j]*v[j] for i in range(len(u)) for j in range(len(v))) % 2
def rank2(rows):
    rows = [int(''.join(map(str, r)), 2) for r in rows]; r = 0
    for bit in reversed(range(64)):
        piv = next((x for x in rows if x >> bit & 1), None)
        if piv is None: continue
        rows = [x ^ piv if x >> bit & 1 else x for x in rows if x != piv]; r += 1
    return r
ok1 = ok2 = True
for _ in range(200):
    n = random.randint(1, 6); B = rand_alt(n); V = list(itertools.product([0, 1], repeat=n))
    rad = n - rank2(B)
    records = {tuple(form(B, s, v) for s in V) for v in V}         # read every case by commutation with all of V
    ok1 &= len(records) == 2 ** (n - rad)                           # number of fibres = radical index
    S = random.sample(V, random.randint(0, len(V)))
    rec = [tuple(form(B, s, v) for s in S) for v in V]
    span_rad = {tuple(sum(c*x for c, x in zip(coef, col)) % 2 for col in zip(*(list(S) + [r for r in V if all(form(B, r, x) == 0 for x in V)])))
                for coef in itertools.product([0, 1], repeat=len(S) + 2 ** rad)} if (len(S) + 2 ** rad) <= 12 else None
    if span_rad is None: continue
    TESTED.append(1)
    for w in V:  # linear target t(v) = B(w, v): recoverable iff w in span(S) + rad(B)
        t = [form(B, w, v) for v in V]
        ok2 &= recovers(rec, t) == (w in span_rad)
check("commutation record over all of V has exactly 2^(dim V - dim rad B) fibres (the 'radical index')", ok1)
check(f"a commutation target B(w,.) passes the test from probes S iff w is in span(S) + rad(B) ({len(TESTED)} random forms, every w)", ok2 and len(TESTED) > 0)

# ---------- 4. Force to SAT (switch) ----------
ok = True
for _ in range(400):
    nv = 3; cl = [[random.choice([1, -1]) * random.randint(1, nv) for _ in range(3)] for _ in range(random.randint(1, 9))]
    sat = lambda m: all(any((m >> (abs(l)-1) & 1) == (l > 0) for l in c) for c in cl)
    cases = [(m, s) for m in range(2 ** nv) for s in (0, 1) if s == 0 or sat(m)]  # Extend(F,s) iff s=0 or SAT
    f = force([0]*len(cases), 0, [s for _, s in cases])
    ok &= (f == "Isn't (Forced false)") == (not any(sat(m) for m in range(2 ** nv)))
check("switch is forced false exactly when the 3-CNF is unsatisfiable (400 random formulas)", ok)

# ---------- 5. Worked example from main.md 00:11 UTC: who turns whom on A-B-C-D ----------
P = ['A', 'B', 'C', 'D']; E0 = {frozenset('AB'), frozenset('BC'), frozenset('CD')}
def turn(G, i, j):  # i acts on j: G'_jk = G_jk xor G_ik for k not in {i,j}
    G = set(G)
    for k in P:
        if k in (i, j): continue
        if (frozenset((i, k)) in G): G ^= {frozenset((j, k))}
    return G
g1, g2 = turn(E0, 'B', 'C'), turn(E0, 'C', 'B')
pairs = ['AB', 'AC', 'AD', 'BC', 'BD', 'CD']
row = lambda G: [int(frozenset(p) in G) for p in pairs]
check("B acts on C gives AC=1,BD=0; C acts on B gives AC=0,BD=1 (table in main.md)", row(g1) == [1,1,0,1,0,1] and row(g2) == [1,0,0,1,1,1])
Rec = [tuple(row(E0)), tuple(row(E0))]; ac = [row(g1)[1], row(g2)[1]]; bd = [row(g1)[4], row(g2)[4]]
check("covers(initial comparisons, AC) gives collision (0,1); force is Both", covers_rust(Rec, ac)[1] == (0, 1) and force(Rec, Rec[0], ac) == 'Both (Free)')
check("force(other(AC,BD)) is Is; force(change(AC,BD)) is Isn't",
      force(Rec, Rec[0], [a ^ b for a, b in zip(ac, bd)]) == 'Is (Forced true)' and force(Rec, Rec[0], [a & b for a, b in zip(ac, bd)]) == "Isn't (Forced false)")
check("minimum repair is one bit, by all three measures", frozen_bits(Rec, ac) == 1 and reencode_bits(Rec, ac) == 1 and core_probes(Rec, ac, [[0, 1]]) == 1)

# ---------- 6. Turn, three factorizations, quarter turn ----------
def T(B, a, x): return tuple((xi + form(B, a, x) * ai) % 2 for xi, ai in zip(x, a))
ok = True
for n in (2, 4):
    B = [[0]*n for _ in range(n)]
    for k in range(0, n, 2): B[k][k+1] = B[k+1][k] = 1
    V = list(itertools.product([0, 1], repeat=n))
    for a, x in itertools.product(V, V):
        if form(B, a, x) != 1: continue
        W = {v: T(B, a, T(B, x, v)) for v in V}
        facs = [(u, w) for u, w in itertools.product(V, V) if all(T(B, u, T(B, w, v)) == W[v] for v in V)]
        c = tuple((p + r) % 2 for p, r in zip(a, x))
        ok &= sorted(facs) == sorted([(a, x), (c, a), (x, c)])
check("exactly three ordered factorizations (a,x),(c,a),(x,c) of T_a T_x for every positive pair, n=2 and n=4", ok)
qt = lambda s: (s[1], 1 ^ s[0]); s0 = (0, 0); orb = [s0]
for _ in range(4): orb.append(qt(orb[-1]))
check("quarter turn T(a,b)=(b,1 xor a) has one 4-cycle through all four states", orb[4] == s0 and len(set(orb[:4])) == 4)

# ---------- 7. Archived Boundary.oneBit and boundary-29078 minimum labels (Drive, Dec 23) ----------
ok1 = ok2 = True
for _ in range(2000):
    n = random.randint(2, 7); q = [random.randint(0, 1) for _ in range(n)]
    if len(set(q)) < 2: continue
    for r in itertools.product([0, 1], repeat=n):
        ok1 &= recovers(list(r), q) == any(all(r[i] == q[i] ^ c for i in range(n)) for c in (0, 1))
for _ in range(400):  # least alphabet of an extra label w with (R, w) recovering T = max over r of distinct T rows
    n = random.randint(2, 6); R = [random.randint(0, 2) for _ in range(n)]; T = [random.randint(0, 2) for _ in range(n)]
    K = max(len({T[b] for b in range(n) if R[b] == R[a]}) for a in range(n))
    least = next(m for m in range(1, n + 1) if any(recovers(list(zip(R, w)), T) for w in itertools.product(range(m), repeat=n)))
    ok2 &= least == K
check("Boundary.oneBit: on a domain where q takes both values, r passes the test iff r = q xor c", ok1)
check("boundary-29078: least extra label alphabet = max over attained r of distinct T values (F24's K)", ok2)

print(f"\n{sum(o for _, o in OK)} of {len(OK)} checks pass")
