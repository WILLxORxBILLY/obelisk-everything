#!/usr/bin/env python3
"""Finite checks for steps 10, 20, 26a, 26b and 28 (Pusey session, second pass, Dec 26, 2026).
Plain Python, no packages, about 15 seconds. Every printed fact is also asserted."""
import itertools, random
pc = lambda x: bin(x).count('1')

def cell(n):
    """Labels are ints x | z<<n. s(v,w) is the sign of P(v)P(w) = (-1)^s P(v^w) for silent Hermitian words."""
    X = lambda v: v & (2**n - 1); Z = lambda v: v >> n
    B = lambda v, w: (pc(X(v) & Z(w)) + pc(Z(v) & X(w))) % 2
    def s(v, w):
        p = (pc(X(v) & Z(v)) + pc(X(w) & Z(w)) + 2*pc(Z(v) & X(w)) - pc(X(v ^ w) & Z(v ^ w))) % 4
        assert p in (0, 2); return p // 2
    return list(range(1, 4**n)), B, s

# 26a. order-traces kept by every turn
for n in (1, 2, 3):
    V, B, _ = cell(n); E = [1 << i for i in range(2*n)]; pairs = list(itertools.combinations(range(2*n), 2))
    good = []
    for bits in itertools.product((0, 1), repeat=len(pairs)):
        M = [p for p, b in zip(pairs, bits) if b]
        w = lambda x, y: sum((x >> i & 1)*(y >> j & 1) + (x >> j & 1)*(y >> i & 1) for i, j in M) % 2
        T = lambda a, x: x ^ a if B(x, a) else x
        if all(w(T(a, x), T(a, y)) == w(x, y) for a in V for x, y in itertools.combinations(E, 2)):
            good.append('none' if not M else 'B' if all(w(x, y) == B(x, y) for x in E for y in E) else 'other')
    assert good == ['none', 'B']
    print(f'26a cells={n}: of {2**len(pairs)} candidate traces, every turn keeps {good}')

# 28. which words square to -1: the 4^n refinements q of B
for n in (1, 2):
    V, B, _ = cell(n); basis = [1 << i for i in range(2*n)]; kept = free = 0
    for l in range(4**n):
        q = [(pc((v & (2**n - 1)) & (v >> n)) + pc(l & v)) % 2 for v in range(4**n)]
        kept += all(q[v ^ a if B(v, a) else v] == q[v] for a in V for v in V)
        fixed = set(V)
        def rec(im):
            if len(im) == 2*n:
                ap = [0]*4**n
                for v in V:
                    for j in range(2*n):
                        if v >> j & 1: ap[v] ^= im[j]
                if all(q[ap[v]] == q[v] for v in V): fixed.difference_update([v for v in fixed if ap[v] != v])
                return
            k = len(im)
            for c in V:
                if q[c] == q[basis[k]] and all(B(c, im[j]) == B(basis[k], basis[j]) for j in range(k)): rec(im + [c])
        rec([]); free += not fixed
    assert (kept, free) == ((1, 1) if n == 1 else (0, 16))
    print(f'28  cells={n}: of {4**n} central-sign choices, {free} pass "no preferred axis" and {kept} are kept by every turn')

# 26b. menus: a value table exists iff silence is transitive off the words silent to the whole menu
def closure(S, B):
    S = set(S); todo = list(S)
    while todo:
        a = todo.pop()
        for b in list(S):
            if a != b and not B(a, b) and a ^ b not in S: S.add(a ^ b); todo.append(a | b)
    return S
def table(S, B, s):
    ix = {v: i for i, v in enumerate(sorted(S))}; piv = {}
    for a, b in itertools.combinations(sorted(S), 2):
        if not B(a, b) and a ^ b > b:
            r = 1 << ix[a] | 1 << ix[b] | 1 << ix[a ^ b]; c = s(a, b)
            while r:
                h = r.bit_length() - 1
                if h not in piv: piv[h] = (r, c); break
                r ^= piv[h][0]; c ^= piv[h][1]
            else:
                if c: return False
    return True
def transitive(S, B):
    R = [a for a in S if any(B(a, b) for b in S)]
    return not any(not B(a, b) and not B(a, c) and B(b, c) for a in R for b, c in itertools.combinations(R, 2) if a != b and a != c)
V, B, s = cell(2); classical = big = 0
for m in range(1, 2**15):
    S = [V[i] for i in range(15) if m >> i & 1]; t = table(closure(S, B), B, s)
    assert t == transitive(S, B); classical += t; big = max(big, len(S)*t)
assert (classical, big) == (1571, 7)
print(f'26b two cells: the rule holds on all {2**15 - 1} menus; {classical} are classical; the largest has {big} words')
V, B, s = cell(3); random.seed(1); N = 6000
for _ in range(N):
    S = random.sample(V, random.choice([3, 4, 5, 6, 7, 8]))
    if random.random() < .5: z = random.choice(V); S = [z] + [v for v in S if not B(v, z)]
    assert table(closure(S, B), B, s) == transitive(S, B)
print(f'26b three cells: the rule holds on {N} sampled menus')

# 10, 20. how many pure word-states can one hidden state sit under? (two cells; possible/impossible only)
V, B, s = cell(2); states = []
for a, b in itertools.combinations(V, 2):
    if not B(a, b) and a ^ b > b:
        for x, y in itertools.product((0, 1), repeat=2): states.append({a: x, b: y, a ^ b: (x + y + s(a, b)) % 2})
key = lambda d: tuple(sorted(d.items())); ix = {key(d): i for i, d in enumerate(states)}; N = len(states)
def post(i, o, k):
    d = states[i]
    if o in d: return i if d[o] == k else None
    c = next(v for v in d if not B(v, o))
    return ix[key({o: k, c: d[c], o ^ c: (k + d[c] + s(o, c)) % 2})]
P = {(o, k): [post(i, o, k) for i in range(N)] for o in V for k in (0, 1)}
orth = [[any(states[j].get(v, x) != x for v, x in states[i].items()) for j in range(N)] for i in range(N)]
def image(F, o, k):
    im = {P[o, k][i] for i in F}; return None if None in im else frozenset(im)
clean = lambda F: not any(orth[i][j] for i, j in itertools.combinations(F, 2))
def shared(F): return all(any((im := image(F, o, k)) is not None and clean(im) for k in (0, 1)) for o in V)
level = [frozenset([i]) for i in range(N)]; fam = set(level); size = 1
while level:
    nxt = {F | {j} for F in level for j in range(max(F) + 1, N) if not any(orth[i][j] for i in F)}
    level = [G for G in nxt if all(G - {i} in fam for i in G) and shared(G)]; fam |= set(level); size += bool(level)
assert all(any(image(F, o, k) in fam for k in (0, 1)) for F in fam for o in V)   # 5 still stands after every further reading
assert (N, size) == (60, 5)
print(f'20  two cells, signed: {N} pure states; one hidden state sits under at most {size}; so at least {-(-N//size)} hidden states')
pts = range(16); toy = {frozenset(p for p in pts if pc(a & p) % 2 == x and pc(b & p) % 2 == y)
                        for a, b in itertools.combinations(V, 2) if not B(a, b) for x in (0, 1) for y in (0, 1)}
assert len(toy) == 60 and {sum(p in t for t in toy) for p in pts} == {15}
print('20  two cells, no sign: 60 pure states over 16 hidden points; each point sits under 15')
one = [(v, x) for v in (1, 2, 3) for x in (0, 1)]; spread = lambda v: (v & 1) | (v >> 1) << 2
def prod(a, b): return next(i for i, d in enumerate(states) if d.get(spread(a[0])) == a[1] and d.get(spread(b[0]) << 1) == b[1])
ok = [F for r in range(1, 7) for F in itertools.combinations(one, r) if frozenset(prod(a, b) for a in F for b in F) in fam]
assert len(ok) == 6 and all(len(F) == 1 for F in ok)
print('20  one cell, two independent copies: only the 6 single-state sets survive, so the cover is a partition')
print('ALL PASS')
