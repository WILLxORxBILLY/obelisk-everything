"""Finite checks for the Ellis comparison. Labels are bit vectors; one cell = two bits (x part, z part)."""
import itertools, math
from fractions import Fraction as F

def B(p, q, n):            # otherness on n cells; p = (x bits)<<n | z bits
    m = (1 << n) - 1
    return (bin((p >> n) & (q & m)).count('1') + bin((p & m) & (q >> n)).count('1')) & 1
def turn(a, x, n): return x ^ a if B(x, a, n) else x

def congruence(n, actors, pair):
    """smallest partition that merges `pair` and is respected by every actor's turn"""
    N = 1 << (2 * n); par = list(range(N))
    def find(i):
        while par[i] != i: par[i] = par[par[i]]; i = par[i]
        return i
    todo = [pair]
    while todo:
        u, v = todo.pop(); ru, rv = find(u), find(v)
        if ru == rv: continue
        par[ru] = rv
        for a in actors: todo.append((turn(a, u, n), turn(a, v, n)))
    return tuple(sorted(tuple(sorted(i for i in range(N) if find(i) == r)) for r in {find(i) for i in range(N)}))
def join(p, q, N):
    par = list(range(N))
    def find(i):
        while par[i] != i: i = par[i]
        return i
    for part in (p, q):
        for b in part:
            for i in b[1:]:
                a, c = find(b[0]), find(i)
                if a != c: par[a] = c
    return tuple(sorted(tuple(sorted(i for i in range(N) if find(i) == r)) for r in {find(i) for i in range(N)}))
def all_levels(n, actors, cap=20000):
    """every partition of the labels respected by all the actors: joins of the one-pair ones, plus the finest"""
    N = 1 << (2 * n)
    gens = {congruence(n, actors, (u, v)) for u in range(N) for v in range(u)}
    found = {tuple((i,) for i in range(N))} | set(gens); front = set(gens)
    while front:
        new = set()
        for p in front:
            for g in gens:
                j = join(p, g, N)
                if j not in found: found.add(j); new.add(j)
        front = new
        if len(found) > cap: return found, False
    return found, True

print("1. Coherent levels when every actor may act")
for n in (1, 2, 3):
    N = 1 << (2 * n)
    lv, done = all_levels(n, range(1, N))
    print(f"   {n} cell(s), {N} labels, {N-1} actors: {len(lv)} levels, complete={done}; block sizes",
          sorted(sorted(map(len, p)) for p in lv) if len(lv) < 8 and n < 3 else [sorted(map(len, p))[:3] + ['..'] for p in lv])

print("2. Levels made of whole sets of questions (subspaces W): kept by the actor a?")
def spans(n):
    N = 1 << (2 * n); S = {frozenset([0])}
    while True:
        new = {frozenset(w | {x ^ y for x in w for y in (0, v)}) for w in S for v in range(N)} | S
        if new == S: return S
        S = new
n = 2; N = 16; subs = spans(2); bad = 0
def coh(W, a):
    d = {}
    for x in range(N):
        k = tuple(B(x, w, n) for w in sorted(W)); v = tuple(B(turn(a, x, n), w, n) for w in sorted(W))
        if d.setdefault(k, v) != v: return False
    return True
for W in subs:
    for a in range(1, N):
        rule = all(B(a, w, n) == 0 for w in W) or a in W
        bad += rule != coh(W, a)
print(f"   {len(subs)} subspaces x 15 actors: rule 'silent to all of W, or in W' fails {bad} times")
allA = [W for W in subs if all(coh(W, a) for a in range(1, N))]
print("   kept by all 15 actors: sizes", sorted(len(W) for W in allA))
J = 0b0101 if False else 1            # one kept item
sil = [a for a in range(1, N) if B(a, J, n) == 0]
keep = [W for W in subs if all(coh(W, a) for a in sil)]
print(f"   only the {len(sil)} actors silent to a kept item J: subspace levels of sizes", sorted(len(W) for W in keep))
cell1 = [a for a in range(1, N) if (a & 0b0101) == 0]; cell2 = [a for a in range(1, N) if (a & 0b1010) == 0]
one = [W for W in subs if all(coh(W, a) for a in cell1 + cell2)]
print(f"   actors inside one cell only ({len(cell1)}+{len(cell2)}): sizes", sorted(len(W) for W in one))
joint = [a for a in range(1, N) if a not in cell1 and a not in cell2]
print("   add any one joint actor: sizes", {tuple(sorted(len(W) for W in one if coh(W, a))) for a in joint})

print("3. Averaging and the round do not commute (one pair, counts by meaning)")
def nxt(s, c): return tuple(s[i] + 2 * c[(i + 1) % 3] * c[(i + 2) % 3] for i in range(3))
def run(s, r):
    c = s
    for _ in range(r): c = nxt(s, c)
    return c
sh = lambda c: tuple(F(x, sum(c)) for x in c)
print("   start (1,1,0):", [run((1, 1, 0), r) for r in range(5)])
for s in ((1, 1, 0), (2, 2, 0), (3, 3, 0)): print("   start", s, "shares now", *sh(s), "| next", *sh(run(s, 1)))
print("   counts (1,1,2) as a start ->", nxt((1, 1, 2), (1, 1, 2)), "; as round 1 of (1,1,0) ->", nxt((1, 1, 0), (1, 1, 2)))
seen = {}
for s in itertools.product(range(5), repeat=3):
    for r in range(1, 4):
        c = run(s, r); seen.setdefault(c, set()).add((s, r))
amb = [c for c, v in seen.items() if len({nxt(s, c) for s, r in v}) > 1]
print(f"   starts up to 4 of each, rounds 1-3: {len(seen)} count triples, {len(amb)} with more than one possible next; e.g.", amb[:1], [sorted(seen[c]) for c in amb[:1]])

print("4. Isotropy about one point and about every point (reflections y -> 2c - y), two colours on a ring of m")
for m in range(3, 13):
    one = every = const = 0
    for col in itertools.product((0, 1), repeat=m):
        iso = [all(col[y] == col[(2 * c - y) % m] for y in range(m)) for c in range(m)]
        one += iso[0]; every += all(iso); const += len(set(col)) == 1
    print(f"   m={m:2d}: about point 0: {one:3d}, about every point: {every}, uniform: {const}")

print("5. Averaging a growing patchwork: new average - old average = Cov(growth, value)/mean growth (exact)")
import random; random.seed(1); ok = 0
for _ in range(2000):
    k = random.randint(2, 6); w = [F(random.randint(1, 9)) for _ in range(k)]; g = [F(random.randint(1, 9)) for _ in range(k)]; v = [F(random.randint(-9, 9)) for _ in range(k)]
    W = sum(w); av = lambda f: sum(a * b for a, b in zip(w, f)) / W
    new = sum(a * b * c for a, b, c in zip(w, g, v)) / sum(a * b for a, b in zip(w, g))
    ok += new - av(v) == (av([a * b for a, b in zip(g, v)]) - av(g) * av(v)) / av(g)
print(f"   {ok}/2000 exact")
