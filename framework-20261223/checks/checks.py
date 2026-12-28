# Agent-written, 2026-12-23. Own finite checks of claims in the collection. No collection code is run.
import itertools, random
from fractions import Fraction as Fr
import numpy as np
random.seed(7)
out = []
def rep(name, ok): out.append(f"{'PASS' if ok else 'FAIL'}  {name}"); print(out[-1])

# 1. D5: XOR + constants give exactly the 8 affine 2-input functions; one product gives all 16.
inputs = list(itertools.product((0, 1), repeat=2))
def tab(f): return tuple(f(x, y) for x, y in inputs)
aff = {tab(lambda x, y, a=a, b=b, c=c: (a & x) ^ (b & y) ^ c) for a in (0, 1) for b in (0, 1) for c in (0, 1)}
one_prod = {tab(lambda x, y, a=a, b=b, c=c: ((x ^ a) & (y ^ b)) ^ c) for a in (0, 1) for b in (0, 1) for c in (0, 1)}
rep("D5: 8 affine functions; adding one product reaches all 16", len(aff) == 8 and len(aff | one_prod) == 16)

# 2. F4: rank of a symmetric zero-diagonal binary matrix is even; constant 1 is in the row space of K_n iff n even.
def rank2(rows):
    rows = [r for r in rows]; r = 0
    ncol = len(rows[0]) if rows else 0
    for c in range(ncol):
        piv = next((i for i in range(r, len(rows)) if rows[i][c]), None)
        if piv is None: continue
        rows[r], rows[piv] = rows[piv], rows[r]
        for i in range(len(rows)):
            if i != r and rows[i][c]: rows[i] = [a ^ b for a, b in zip(rows[i], rows[r])]
        r += 1
    return r
ok = True
for _ in range(3000):
    n = random.randint(2, 8)
    D = [[0] * n for _ in range(n)]
    for i in range(n):
        for j in range(i):
            D[i][j] = D[j][i] = random.randint(0, 1)
    ok &= rank2([row[:] for row in D]) % 2 == 0
rep("F4: alternating binary rank is always even (3000 random tables)", ok)
def in_rowspace(D, v): return rank2([r[:] for r in D]) == rank2([r[:] for r in D] + [v[:]])
ok = all(in_rowspace([[int(i != j) for j in range(n)] for i in range(n)], [1] * n) == (n % 2 == 0) for n in range(2, 9))
rep("F4: constant 1 reachable for K_n exactly when n is even (n = 2..8)", ok)

# 3. F17: closure of S plus constant 1 under XOR and AND equals S-perp-perp; without 1 it can fall short.
def closure(gens, n):
    cur = set(gens)
    while True:
        new = set(cur)
        for a in cur:
            for b in cur:
                new.add(tuple(x ^ y for x, y in zip(a, b))); new.add(tuple(x & y for x, y in zip(a, b)))
        if new == cur: return cur
        cur = new
ok = True; short = 0; trials = 300
for _ in range(trials):
    n = 6; k = random.randint(1, 3)
    S = [tuple(random.randint(0, 1) for _ in range(n)) for _ in range(k)]
    perp = [(i, j) for i in range(n) for j in range(i + 1, n) if all(s[i] == s[j] for s in S)]
    pp = {q for q in itertools.product((0, 1), repeat=n) if all(q[i] == q[j] for i, j in perp)}
    ok &= closure(S + [tuple([1] * n)], n) == pp
    short += closure(S, n) != pp
rep(f"F17: closure(S + 1) = S-perp-perp in {trials} random cases; without 1 short in {short}", ok and short > 0)

# 4. Overnight fusion theorem (finite form): readings f(a,h), g(b,h) that both depend on the shared h;
#    an informative bit k(f,g) independent of h must be XOR or its complement. Exhaustive, |A|=|B|=|H|=2.
funcs = list(itertools.product((0, 1), repeat=4))   # f[(a,h)] index 2a+h
ks = list(itertools.product((0, 1), repeat=4))      # k[(u,v)] index 2u+v
found = set(); ok = True
for f in funcs:
    if not any(f[2 * a] != f[2 * a + 1] for a in (0, 1)): continue
    for g in funcs:
        if not any(g[2 * b] != g[2 * b + 1] for b in (0, 1)): continue
        for k in ks:
            vals = {}
            good = True
            for a in (0, 1):
                for b in (0, 1):
                    outs = {k[2 * f[2 * a + h] + g[2 * b + h]] for h in (0, 1)}
                    if len(outs) > 1: good = False
                    vals[(a, b)] = outs.pop()
            if good and len(set(vals.values())) == 2:
                found.add(k)
rep("fusion: surviving informative decoders are exactly XOR and XNOR", found == {(0, 1, 1, 0), (1, 0, 0, 1)})

# 5. Overnight quarter turn: the shortest recurrent binary words in which both 00 and 11 occur (cyclically)
#    have period 4 and are rotations of 0011; successive pairs follow T(a,b) = (b, 1 xor a).
def cyc_has(w, s): return any(all(w[(i + j) % len(w)] == s[j] for j in range(len(s))) for i in range(len(w)))
best = None
for L in range(1, 8):
    ws = [w for w in itertools.product((0, 1), repeat=L) if cyc_has(w, (0, 0)) and cyc_has(w, (1, 1))]
    if ws: best = (L, ws); break
L, ws = best
rots = {tuple((0, 0, 1, 1)[(i + j) % 4] for j in range(4)) for i in range(4)}
pairs_ok = all(((w[(i + 1) % 4], w[(i + 2) % 4]) == (w[(i + 1) % 4], 1 ^ w[i % 4])) for w in ws for i in range(4))
rep("quarter turn: minimal period 4, words = rotations of 0011, step T(a,b)=(b,1 xor a)", L == 4 and set(ws) == rots and pairs_ok)

# 6. Compression defect: D_st = a_{s xor t} - a_s a_t has rank N - 1 for N words with positive weight.
ok = True
for _ in range(200):
    k = 3; words = random.sample(range(8), random.randint(1, 8)); w = np.random.rand(len(words)); w /= w.sum()
    a = {s: sum(wi * (-1) ** bin(s & x).count('1') for wi, x in zip(w, words)) for s in range(8)}
    Dm = np.array([[a[s ^ t] - a[s] * a[t] for t in range(8)] for s in range(8)])
    ok &= np.linalg.matrix_rank(Dm, tol=1e-9) == len(words) - 1
rep("compression defect: rank D = N - 1 (200 random supports on 3 bits)", ok)

# 7. Cone chart: 1 = d^2 + V + U for a signed bit and a record; hence 0 <= d <= r <= 1 with r^2 = d^2 + U.
ok = True
for _ in range(500):
    m = random.randint(1, 6); p_r = np.random.rand(m); p_r /= p_r.sum(); pr1 = np.random.rand(m)
    EX = sum(p_r * (2 * pr1 - 1)); d = abs(EX)
    V = sum(p_r * (2 * pr1 - 1) ** 2) - EX ** 2
    U = sum(p_r * (1 - (2 * pr1 - 1) ** 2))
    r = (d * d + U) ** 0.5
    ok &= abs(d * d + V + U - 1) < 1e-12 and -1e-12 <= d <= r + 1e-12 and r <= 1 + 1e-12
rep("cone chart: 1 = d^2 + V + U and 0 <= d <= r <= 1 (500 random records)", ok)

# 8. Metric study example: M = [[1,1],[-2,-1]] has M^2 = -I and preserves G = [[2,1],[1,1]];
#    echo matrix E has det 1 and trace 2(ad+bc)/(ad-bc); bounded iff ad/(bc) < 0.
M = np.array([[1, 1], [-2, -1]]); G = np.array([[2, 1], [1, 1]])
ok = (M @ M == -np.eye(2)).all() and (M.T @ G @ M == G).all()
def echo(a, b, c, d):
    Mm = np.array([[a, b], [c, d]], float); Dd = np.diag([1, -1.0]); E = Dd @ np.linalg.inv(Mm) @ Dd @ Mm
    return E
for _ in range(300):
    a, b, c, d = [random.choice([-3, -2, -1, 1, 2, 3]) * random.random() + 0.1 * random.choice([-1, 1]) for _ in range(4)]
    if abs(a * d - b * c) < 1e-3 or min(abs(a), abs(b), abs(c), abs(d)) < 1e-3: continue
    E = echo(a, b, c, d); t = np.trace(E)
    ok &= abs(np.linalg.det(E) - 1) < 1e-8 and abs(t - 2 * (a * d + b * c) / (a * d - b * c)) < 1e-6
    bounded = np.abs(np.linalg.matrix_power(E, 400)).max() < 1e6
    if abs(abs(t) - 2) > 1e-3: ok &= bounded == ((a * d) / (b * c) < 0)
ok &= abs(np.trace(echo(1, 1, -2, -1)) + 6) < 1e-9
rep("metric study: M^2=-I, G invariant; echo det 1, trace formula, bounded iff ad/(bc)<0, t=-6", ok)

# 9. Guarded crossing memory: recurrence 2^(n(n-1)/2) = sum over compositions prod f[a_i] 2^D(a) gives N(n).
def comps(n):
    if n == 0: yield (); return
    for first in range(1, n + 1):
        for rest in comps(n - first): yield (first,) + rest
f = {1: 1}; N = {}
for n in range(1, 11):
    total = 2 ** (n * (n - 1) // 2); s = 0; cnt = 0
    for a in comps(n):
        D = sum(a[i] * a[j] for i in range(len(a)) for j in range(i + 2, len(a)))
        if len(a) == 1: continue
        s += np.prod([f[x] for x in a], dtype=object) * 2 ** D
    if n > 1: f[n] = total - s
    N[n] = sum(np.prod([f[x] for x in a], dtype=object) for a in comps(n))
want = {3: (4, 7), 4: (37, 50), 5: (686, 788), 6: (24656, 26282), 7: (1717880, 1771437), 10: (32959753665332, 33085864561012)}
rep("crossing memory table: f(n), N(n) match the settlement table for n = 3..7 and 10", all((f[n], N[n]) == v for n, v in want.items()))

# 10. Critical cover: minimum width d covers of a graph's edges by XOR-closed cut markings use all 2^d - 1 nonzero words.
def cuts(n): return [tuple(b[i] ^ b[j] for i, j in E) for b in itertools.product((0, 1), repeat=n)]
ok = True
for _ in range(60):
    n = random.randint(3, 6); E = [e for e in itertools.combinations(range(n), 2) if random.random() < 0.6]
    if not E: continue
    C = list(set(cuts(n)))
    for d in range(1, 4):
        covers = [cv for cv in itertools.product(C, repeat=d) if all(any(c[e] for c in cv) for e in range(len(E)))]
        if covers:
            ok &= all(len({tuple(c[e] for c in cv) for e in range(len(E))}) == 2 ** d - 1 for cv in covers)
            break
rep("critical cover: every minimum-width cover shows all 2^d - 1 nonzero reports (60 random graphs)", ok)

# 11. F24 note: frozen-record supplement ceil(log2 K) versus joint re-encoding; count cases where re-encoding is smaller.
import math
def lg(x): return math.ceil(math.log2(x)) if x > 1 else 0
cnt = 0; T = 400
for _ in range(T):
    n = random.randint(2, 6); R = [random.randint(0, 2) for _ in range(n)]; q = [random.randint(0, 3) for _ in range(n)]
    K = max(len({q[i] for i in range(n) if R[i] == r}) for r in set(R))
    cnt += lg(len(set(R))) + lg(K) > lg(len(set(zip(R, q))))
rep(f"F24 note: re-encoding beats frozen supplement in {cnt}/{T} random cases (source reports 84/400)", 0 < cnt < T)

open('checks.log', 'w').write('\n'.join(out) + '\n')
