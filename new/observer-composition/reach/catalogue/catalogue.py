"""Independent six-site trade. Python 3.10+ with the standard library."""
from collections import Counter
from itertools import combinations, permutations
from pathlib import Path
import json
import sys

I, S = range(8), range(6)
PAIRS = tuple(combinations(S, 2))
LABELS = tuple(permutations(I, 2))
BASE = (22, 41, 73, 134, 97, 146, 148, 104)
E = (1, 2, 4, 8, 16, 32, 64, 128)
U = (14, 13, 11, 7, 16, 32, 64, 128)
MARK = (6, 6, 9, 9, 9, 9)


def bit(x, i):
    return x >> i & 1


def B(x, y):
    return sum((row & y).bit_count() for k, row in enumerate(BASE) if bit(x, k)) % 2


def gram(g):
    return tuple(sum(B(x, y) << i for i, y in enumerate(g)) for x in g)


def hit(g, q):
    i, j = q
    assert B(g[i], g[j])
    return g[:j] + (g[i] ^ g[j],) + g[j + 1:]


def full(M):
    span = {0}
    for row in M:
        span |= {v ^ row for v in span}
    return len(span) == 1 << len(M)


def triangles(M):
    return tuple(sorted(sum(bit(M[i], j) ^ bit(M[k], i) ^ bit(M[k], j)
                            for i, j in PAIRS if k != i and k != j) for k in S))


def switch(M, h):
    return tuple(row ^ h ^ (63 if bit(h, k) else 0) for k, row in enumerate(M))


def flips(N):
    return [(s, t, N[s] ^ N[t]) for s, t in PAIRS
            if not bit(N[s], t) and (N[s] ^ N[t]).bit_count() % 2]


def restrict(M, r):
    return tuple(sum(bit(M[i], j) << k for k, j in enumerate(r)) for i in r)


def census():
    valid = set()
    marked = 0
    for n in range(1 << len(PAIRS)):
        N = [0] * 6
        for k, (i, j) in enumerate(PAIRS):
            if bit(n, k):
                N[i] |= 1 << j
                N[j] |= 1 << i
        N = tuple(N)
        if triangles(N) != MARK:
            continue
        marked += 1
        assert any(0 < row.bit_count() < 5 for row in N)
        if full(N):
            valid.add(N)
    assert (marked, len(valid)) == (480, 240)
    count = Counter()
    for N in valid:
        assert len(flips(N)) == 4
        count[tuple(sorted(r.bit_count() for r in N))] += 1
        for s, t, v in flips(N):
            Z = switch(N, v)
            assert Z in valid and (s, t, v) in flips(Z) and switch(Z, v) == N
    print('six-vertex graphs', 32768, 'marked', marked, 'full rank', len(valid))
    print('normalized degree signatures', sorted(count.items()))
    print('opposite-parity changes per full-rank marked graph', 4)
    return valid


def mark(M, q):
    i, j = q
    if M[i].bit_count() != 7:
        return None
    r = tuple(k for k in I if k not in q)
    L = restrict(M, r)
    if triangles(L) != MARK:
        return None
    h = sum(bit(M[j], a) << k for k, a in enumerate(r))
    return h.bit_count() % 2, r, L, h, switch(L, h)


def admitted(M, q, law):
    z = mark(M, q)
    return bool(bit(M[q[0]], q[1]) and (z is None or z[0] == law))


def replay(g, word, law):
    for q in word:
        assert admitted(gram(g), q, law)
        g = hit(g, q)
        assert admitted(gram(g), q, law)
    return g


def parse(w):
    return tuple(tuple(map(int, e)) for e in w.split())


def witness(name, start, w, q):
    word = parse(w)
    g = replay(start, word, 0)
    assert g == replay(start, word, 1)
    p, r, L, h, N = mark(gram(g), q)
    assert p == 0 and N in VALID
    i, j = q
    v = hit(g, q)
    assert mark(gram(v), q)[0] == p
    assert replay(v, (q,), 0) == g and not admitted(gram(g), q, 1)
    assert g[i] == g[j] ^ v[j]
    a, b = next((a, b) for a, b in permutations(S, 2)
                if bit(L[a], b) and L[a].bit_count() < 5)
    helper = r[a], r[b]
    bypass = (helper, q, helper)
    assert replay(g, bypass, 1) == v and replay(v, bypass, 1) == g
    assert replay(g, bypass, 0) == v
    for s in r:
        u = hit(g, (i, s))
        assert mark(gram(u), q)[0] == 1 and hit(u, q) == hit(v, (i, s))
    for s, t, x in flips(N):
        z = hit(g, q) if not bit(h, s) else g
        z = hit(hit(z, (r[s], j)), (r[t], j))
        alt = hit(z, q) if not bit(h, s) else z
        assert alt[j] == g[j] ^ g[r[s]] ^ g[r[t]]
        y, _, _, _, K = mark(gram(alt), q)
        assert y == 1 and K == switch(N, x)
    print(name, 'prefix', w, 'cut', g, 'label', q, 'after', v)
    print('h', h, 'N', N, 'even direct, odd bypass', bypass)
    return N


def generate(seed):
    seen, queue = {seed}, [seed]
    for N in queue:
        nxt = [switch(N, x) for s, t, x in flips(N)]
        for s, t in PAIRS:
            u = list(S)
            u[s], u[t] = u[t], u[s]
            nxt.append(restrict(N, u))
        for Z in nxt:
            if Z not in seen:
                seen.add(Z)
                queue.append(Z)
    assert seen == VALID


if __name__ == '__main__':
    assert __debug__ and gram(E) == BASE and full(BASE) and full(gram(U))
    VALID = census()
    for seed in [witness('E', E, '01 12 40 57', (7, 1)),
                 witness('U', U, '01 06', (2, 0))]:
        generate(seed)
    table_count = len(VALID) * 64
    print('changed ordered tables per label', table_count, 'per parity', table_count // 2)
    print('with Report 52 fibre count, changed labelled rows', table_count * 348364800 * 56)
    if '--history' in sys.argv:
        prior = Path(__file__).resolve().parents[2] / 'encounter/evidence/edge.json'
        states = json.loads(prior.read_text())['states']
        assert len(states) == 39
        assert not any(mark(M, e) for n, k, M, yes in states for e in LABELS)
        print('Report 51 shapes', len(states), 'all unmarked')
