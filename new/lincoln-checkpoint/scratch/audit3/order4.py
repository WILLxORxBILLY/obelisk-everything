"""Audit 3, part 2. Attack on my own statement: "on one pair from {is, isnt}, a law without names whose result does not depend on order makes everything".
Family: all laws that read only how the three counts (actor, target, third) compare: 13 patterns. Look for a law whose random runs all make the SAME
proper part of the first ten traces. None should exist."""
import itertools, random
from order1 import START, mean, depth, counts, canon, undone
rnd = random.Random(8)
def pat(a, t, o): r = sorted({a, t, o}); return (r.index(a), r.index(t), r.index(o))
pats = sorted({pat(a, t, o) for a in range(1, 4) for t in range(1, 4) for o in range(1, 4)})
D2 = START
for _ in range(2): D2 = D2 | set(undone(D2))
D2 = D2 - START
def go(T, cap):
    X = set(START); Q = [(1, 2), (2, 1)]; c = [1, 1, 0]; bias = rnd.random()
    while len(X) < cap:
        A = [k for k, (i, j) in enumerate(Q) if c[(mean(i) ^ mean(j)) - 1] == 0 or T[pat(*canon(c, mean(i), mean(j)))]]
        if not A: return frozenset(X & D2), True
        k = A[0] if rnd.random() < bias else rnd.choice(A)
        d = Q.pop(k)
        for y in list(X):
            if mean(y) != mean(d): Q += [(d, y), (y, d)]
        X.add(d); c[mean(d) - 1] += 1
    return frozenset(X & D2), False
flag = same_all = n = 0
free = [q for q in pats if q != (0, 0, 0)]
for bits in itertools.product((0, 1), repeat=len(free)):
    T = dict(zip(free, bits)); T[(0, 0, 0)] = 1; n += 1
    res = set(); part = False
    for r in range(14):
        s, stuck = go(T, 26); res.add(s)
        if len(res) > 1: break
    if len(res) == 1:
        if next(iter(res)) == frozenset(D2): same_all += 1
        else:                                       # look harder before calling it a counterexample
            for r in range(300):
                s, stuck = go(T, 40); res.add(s)
                if len(res) > 1: break
            if len(res) == 1: flag += 1; print('   candidate', T, len(next(iter(res))))
print(f'X. {len(pats)} patterns, {n} laws. Every run makes the same proper part: {flag}. Runs are short (26 to 40 items), so this only searches for a counterexample; it proves nothing.')
