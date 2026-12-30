"""Exact controls for a disjoint parser on correlated streams. No sampling."""
from fractions import Fraction as F
from itertools import product
from collections import Counter

if not __debug__:
    raise RuntimeError("Enable assertions")

BLANK = -1
slots = (BLANK, 0, 1)


def swap(q, a):
    return a if q == BLANK else BLANK if q == a else q


def lift(edges, pi):
    # rows are triples (name, next hidden state, conditional probability)
    assert sum(pi.values()) == 1
    states = set(product(pi, slots))
    flow = Counter()
    freq = Counter()
    adj = {}
    for (x, q) in states:
        assert pi[x] > 0 and sum(p for _, _, p in edges[x]) == 1
        adj[x, q] = set()
        for a, y, p in edges[x]:
            assert a in (0, 1) and p > 0
            adj[x, q].add((y, swap(q, a)))
            flow[y, swap(q, a)] += pi[x] * p
            if q == BLANK:
                freq[a] += pi[x] * p
    assert all(flow[x, q] == pi[x] for x, q in states)
    remain = states.copy()
    classes = []
    while remain:
        comp = {min(remain)}
        while True:
            larger = comp.union(*(adj[z] for z in comp))
            if larger == comp:
                break
            comp = larger
        assert comp <= remain
        remain -= comp
        fibers = {x: {q for z, q in comp if z == x} for x in pi}
        k = len(next(iter(fibers.values())))
        assert k > 0 and all(len(u) == k for u in fibers.values())
        for x in pi:
            for a, y, _ in edges[x]:
                assert {swap(q, a) for q in fibers[x]} == fibers[y]
        b = {q: sum(pi[x] for x, r in comp if r == q) for q in slots}
        z = [sum(pi[x] * p for x, q in comp if q == BLANK
                 for i, _, p in edges[x] if a == i) for a in (0, 1)]
        close = [sum(pi[x] * p for x, q in comp if q == a
                     for i, _, p in edges[x] if a == i) for a in (0, 1)]
        assert sum(b.values()) == k and b[BLANK] == sum(z) and close == z
        holds = tuple(b[i] / (k - b[BLANK]) for i in range(2))
        start = tuple(a/b[BLANK] for a in z)
        means = tuple(b[i]/t if t else None for i, t in enumerate(z))
        classes.append((k, holds, start, means))
    return tuple(freq[i] for i in (0, 1)), sorted(classes)


def cycle(w):
    n = len(w)
    edges = {i: [(int(c), (i + 1) % n, F(1))] for i, c in enumerate(w)}
    result = lift(edges, {i: F(1, n) for i in range(n)})
    # Independent pass at starts, by direct return-time search.
    left = set(range(n))
    hold = []
    while left:
        i = min(left)
        counts = [0, 0]
        while i in left:
            left.remove(i)
            t = next(h for h in range(1, n+1) if w[(i+h) % n] == w[i])
            counts[int(w[i])] += t
            i = (i+t+1) % n
        hold.append(tuple(F(x, sum(counts)) for x in counts))
    assert sorted(hold) == sorted(c[1] for c in result[1])
    return result


def fmt(row):
    return '(' + ', '.join(str(x) if x is not None else '-' for x in row) + ')'


def show(label, pair):
    print(label, "arrival", fmt(pair[0]))
    for k, hold, starts, duration in pair[1]:
        print(" width", k, "held", fmt(hold), "start", fmt(starts), "mean", fmt(duration))


def small():
    first_fail = first_split_balanced = None
    total = 0
    for n in range(2, 8):
        for w in map(''.join, product("01", repeat=n)):
            if len(set(w)) != 2 or any(w == w[:d]*(n//d) for d in range(1, n) if n % d == 0):
                continue
            total += 1
            classes = cycle(w)[1]
            if any(c[1][0] != F(1, 2) for c in classes):
                first_fail = first_fail or w
            elif len(classes) > 1:
                first_split_balanced = first_split_balanced or w
    assert first_fail == '001' and first_split_balanced == '0000101'
    print("Primitive binary words through length 7", total)
    ex = cycle(first_fail)
    assert [c[1][0] for c in ex[1]] == [1, F(1, 4)]
    show('cycle 001', ex)
    show('cycle 0000101', cycle(first_split_balanced))
    markov = {0: [(0, 0, F(1, 2)), (0, 1, F(1, 2))], 1: [(1, 0, F(1))]}
    pi = {0: F(2, 3), 1: F(1, 3)}
    pairs = Counter(zip('001', '010'))
    assert all(pi[i]*p == F(pairs[str(i), str(j)], 3)
               for i, row in markov.items() for _, j, p in row)
    cp = lift(markov, pi)
    assert cp[0] == ex[0] and cp[1] == [(3, (F(1, 2),)*2, cp[0], (F(3, 2), 3))]
    show('same adjacent counts, Markov', cp)
    probs = {BLANK: F(1, 2), 0: F(1, 2), 1: F(3, 4)}
    hidden = {x: [(0, swap(x, 0), p), (1, swap(x, 1), 1-p)] for x, p in probs.items()}
    hp = lift(hidden, {BLANK: F(1, 4), 0: F(1, 4), 1: F(1, 2)})
    assert hp[0] == (F(5, 8), F(3, 8))
    assert [c[1][0] for c in hp[1]] == [F(1, 3), F(3, 5)]
    assert [c[3] for c in hp[1]] == [(2, 4), (F(3, 2), 2)]
    show("mixing hidden source", hp)
    # Two observed consecutive extra names suffice to reach each slot.
    for n in range(2, 10):
        for q in range(-1, n):
            assert {swap(swap(q, a), b) for a, b in product(range(n), repeat=2)} == set(range(-1, n))
    for q in slots:
        visited = {q}
        for a in (0, 1, 0, 1):
            q = swap(q, a)
            visited.add(q)
        assert visited == set(slots)


def packet():
    # Naming and word signs from the actual early bank.
    n = 294
    banks = Counter(((u ^ (u >> 3) ^ (u >> 6)) & 7, (-1)**u.bit_count()) for u in range(4096))
    assert len(banks) == 16 and set(banks.values()) == {256}
    # q is the probability to hit a fixed OTHER target next step.
    q = F(1, 2*(n-1))
    assert (n-1)*q == F(1, 2)
    waits = [F(1), 1 + 1/q]
    assert sum(waits) == 2*n
    for eps in (F(0), F(1, 4), F(1, 2)):
        # Count occupation of every early word by first-step outcome and rank.
        weights = {}
        for v, x in banks:
            mass = sum(F(1, 2) * (1-eps if s == x else eps) for s in [1, -1])
            assert mass / banks[v, x] == F(1, 512)
            weights[v, x] = sum(F(1, 2) * t * (1-eps if s == x else eps)
                                for t, s in zip(waits, [1, -1])) / (n*n)
        assert all(weights[v, 1]+weights[v, -1] == F(1, n) for v in range(8))
        m = [F(1)]*269 + [F(-1)]*17 + [n*(weights[v, 1]-weights[v, -1]) for v in range(8)]
        assert set(m[-8:]) == {F(1-n, n)*(1-2*eps)}
        d = abs(sum(m)/n)
        u = 1 - sum(x*x for x in m)/n
        r2 = d*d + u
        gap = 64*u - 3*r2**2
        assert (gap == 0) == (eps == F(1, 2))
        print("rank noise", eps, "active m", m[-1], "d", d, "U", u, "r²", r2, "residual", gap)


small()
packet()
print("PASS")
