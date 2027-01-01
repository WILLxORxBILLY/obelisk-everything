"""Independent checks of claims in OBL Report 19 (4c81047f, new/fork-beal/after/joint/REPORT.md) and Blueprint 20
(5bcfdd53, new/blueprint-lease/REPORT-20.md) that follow from their stated structure alone (my code, Jan 1 2027).
Claims that need the pinned packet, tape or native binary are not rechecked here; the ledger says which."""
import itertools, math
ok_all = True
def report(name, cond, extra=""):
    global ok_all
    ok_all &= bool(cond); print(f"{'PASS' if cond else 'FAIL'}  {name}{(': ' + extra) if extra else ''}")

# ---- Report 19, section 11.1 table: the 720 shortest words are the orderings of the six 5-edge stars of K6 ----
V6 = range(6); edges = [(i, j) for i in V6 for j in V6 if i < j]
stars = [frozenset(e for e in edges if v in e) for v in V6]
assert all(len(s) == 5 for s in stars) and all(len(a & b) == 1 for a, b in itertools.combinations(stars, 2)) and all(sum(e in s for s in stars) == 2 for e in edges)
words = [(v, o) for v in V6 for o in itertools.permutations(sorted(stars[v]))]
obs = {}
for v, o in words:
    for H in itertools.product((0, 1), repeat=5):
        r = tuple(a for a, h in zip(o, H) if h); obs.setdefault(r, set()).add((v, o, H))
table = {}
for r, hist in obs.items():
    k = len(r)
    slots = {H for (_, _, H) in hist}; remaining = {(v, o) for (v, o, _) in hist}
    table.setdefault(k, set()).add((len(slots), len(remaining)))
row_slots = [math.comb(5, k) for k in range(6)]
want_words = [720, 240, 60, 20, 5, 1]
report("Report 19 section 11.1: six stars meet pairwise in one actor, each actor in two; for k effective changes the consistent slot placements are C(5,k) and the issued words remaining are 720, 240, 60, 20, 5, 1",
       all(table[k] == {(row_slots[k], want_words[k])} for k in range(6)), str({k: sorted(v) for k, v in table.items()}))
report("Report 19 section 11.1: extra bits for slots ceil(log2 C(5,k)) = 0, 3, 4, 4, 3, 0",
       [math.ceil(math.log2(x)) for x in row_slots] == [0, 3, 4, 4, 3, 0])
# minimum effective turns to return the value with formed actors: model with mutually silent independent actors e_i,
# each with a hyperbolic partner f_i; start x hits exactly the actors whose f_i-bit is set
m = 5
def B(a, b):   # profiles as (e-bits, f-bits); B((e,f),(e',f')) = e.f' + f.e'
    return (bin(a[0] & b[1]).count('1') + bin(a[1] & b[0]).count('1')) % 2
def T(a, x): return (x[0] ^ a[0], x[1] ^ a[1]) if B(a, x) else x
mins = {}
for hmask in range(32):
    x = (0, hmask); y = x
    for i in range(m): y = T((1 << i, 0), y)
    r = [(1 << i, 0) for i in range(m) if hmask >> i & 1]; k = len(r)
    span = {(0, 0)}
    for a in r: span |= {(s[0] ^ a[0], s[1] ^ a[1]) for s in span}
    acts = [a for a in span if a != (0, 0)]
    best = 0 if y == x else 1 if any(T(a, y) == x for a in acts) else 2 if any(T(b, T(a, y)) == x for a in acts for b in acts) else None
    mins.setdefault(k, set()).add(best)
report("Report 19 section 11.1: minimum effective turns to return the value with formed actors 0, 1, 2, 1, 2, 1 (in a model with mutually silent independent actors)",
       all(mins[k] == {[0, 1, 2, 1, 2, 1][k]} for k in range(6)), str(mins))

# ---- Report 19 theorem 19.3: quotients of one cycle that update under the next step ----
def partitions(n):
    if n == 0: yield []; return
    for p in partitions(n - 1):
        for i in range(len(p)): yield p[:i] + [p[i] + [n - 1]] + p[i + 1:]
        yield p + [[n - 1]]
t193 = True
for n in range(1, 10):
    inv = []
    for p in partitions(n):
        lab = {x: i for i, b in enumerate(p) for x in b}
        if all((lab[x] == lab[y]) <= (lab[(x + 1) % n] == lab[(y + 1) % n]) for x in range(n) for y in range(n)): inv.append(lab)
    res = [{x: x % d for x in range(n)} for d in range(1, n + 1) if n % d == 0]
    same = lambda a, b: all((a[x] == a[y]) == (b[x] == b[y]) for x in range(n) for y in range(n))
    t193 &= len(inv) == len(res) and all(any(same(a, b) for b in res) for a in inv)
    primes = [p for p in range(2, n + 1) if n % p == 0 and all(p % q for q in range(2, p))]
    for S in itertools.product((1, -1), repeat=n):
        bal = any(len(set(a.values())) > 1 and all(sum(S[x] for x in range(n) if a[x] == c) == 0 for c in set(a.values())) for a in inv)
        crit = any(all(sum(S[x] for x in range(n) if x % p == c) == 0 for c in range(p)) for p in primes)
        t193 &= bal == crit
report("Report 19 theorem 19.3: for cycles of length 1..9, the quotients that update under the next step are exactly the residues mod divisors, and a nonconstant balanced one exists iff the signed sums vanish mod some prime divisor (all sign vectors)", t193)

# ---- Report 19 section 5: pairwise sufficiency fails in general ----
trip = list(itertools.product((0, 1), repeat=3)); sgn = lambda t: (-1) ** sum(t)
safe = lambda idx: all(sum(sgn(t) for t in trip if tuple(t[i] for i in idx) == key) == 0 for key in itertools.product((0, 1), repeat=len(idx)))
report("Report 19 section 5: on eight equally counted triples with parity sign, each pair of bit records is safe and the triple is not",
       all(safe(p) for p in itertools.combinations(range(3), 2)) and not safe((0, 1, 2)))

# ---- Blueprint 20 section 5: K M + 1 predictive states ----
def moore(states, letters, step, obs):
    part = {s: obs(s) for s in states}
    while True:
        new = {s: (part[s],) + tuple(part[step(s, a)] for a in letters) for s in states}
        lab = {v: i for i, v in enumerate(dict.fromkeys(new[s] for s in states))}
        new = {s: lab[new[s]] for s in states}
        if len(set(new.values())) == len(set(part.values())): return new
        part = new
kmok = True
for nin in (1, 2):
    funcs = list(itertools.product((0, 1), repeat=nin))
    for M in range(1, len(funcs) + 1):
        for K in range(1, 5):
            Fs = funcs[:M]; st = [(f, k) for f in range(M) for k in range(1, K + 1)] + ['END']
            def step(s, q):
                if s == 'END': return 'END'
                f, k = s; return (f, k - 1) if k > 1 else 'END'
            # observation on the next request: the reply, or refusal; encode via letters as outputs on transitions
            def out(s, q): return 'refuse' if s == 'END' else Fs[s[0]][q]
            part = {s: tuple(out(s, q) for q in range(nin)) for s in st}
            while True:
                new = {s: (part[s],) + tuple(part[step(s, q)] for q in range(nin)) for s in st}
                lab = {v: i for i, v in enumerate(dict.fromkeys(new[s] for s in st))}; new = {s: lab[new[s]] for s in st}
                if len(set(new.values())) == len(set(part.values())): break
                part = new
            kmok &= len(set(part.values())) == K * M + 1
report("Blueprint 20 section 5: a lease of M distinct scalar functions with up to K successful requests and sticky refusal needs exactly K M + 1 predictive states (M up to 4, K up to 4)", kmok)

# ---- Blueprint 20 section 3: the sticky monitor has 2^r + 1 residual states ----
stick = True
for r in range(1, 6):
    st = [frozenset(s) for k in range(r + 1) for s in itertools.combinations(range(r), k)] + ['DEAD']
    def step(s, a):
        if s == 'DEAD' or a in s: return 'DEAD'
        return s | {a}
    P = moore(st, range(r), step, lambda s: s != 'DEAD' and len(s) == r)
    stick &= len(set(P.values())) == 2 ** r + 1
report("Blueprint 20 section 3: accepting exactly the permutations of r required letters takes 2^r + 1 residual states (r = 1..5)", stick)

# ---- Blueprint 20 section 6.1: F_A = I + U A U^t and the triangular schedule T(e_2i, e_2i+1, e_2j) = A_ij ----
fa = True; count = 0
for mm in (3, 4):
    r = 2 * mm; pairs = [(i, j) for i in range(mm) for j in range(i + 1, mm)]
    for bits in itertools.product((0, 1), repeat=len(pairs)):
        A = [[0] * mm for _ in range(mm)]
        for (i, j), b in zip(pairs, bits): A[i][j] = A[j][i] = b
        U = [[int(row // 2 == col) for col in range(mm)] for row in range(r)]
        UAU = [[sum(U[a][i] * A[i][j] * U[b][j] for i in range(mm) for j in range(mm)) % 2 for b in range(r)] for a in range(r)]
        F = [[(int(a == b) + UAU[a][b]) % 2 for b in range(r)] for a in range(r)]
        orth = all(sum(F[k][a] * F[k][b] for k in range(r)) % 2 == int(a == b) for a in range(r) for b in range(r))
        v = [[F[k][l] for k in range(r)] for l in range(r)]          # frame: the columns of F_A
        g = lambda x, y: sum(p * q for p, q in zip(x, y)) % 2
        e = lambda i: [int(k == i) for k in range(r)]
        Tt = lambda X, Y, Z: sum(g(vl, X) * g(vl, Y) * g(vl, Z) for vl in v) % 2
        fa &= orth and all(Tt(e(2 * i), e(2 * i + 1), e(2 * j)) == A[i][j] for i, j in pairs); count += 1
report("Blueprint 20 section 6.1: for every zero-diagonal symmetric A at ranks six and eight (72 in all), F_A is orthogonal and T(e_2i, e_2i+1, e_2j) = A_ij on its column frame",
       fa and count == 72, f"{count} matrices")
print("PASS" if ok_all else "FAIL")
