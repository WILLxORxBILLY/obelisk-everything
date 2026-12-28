"""Exact integers. Direct step-31 search versus the distance recurrence."""
from collections import Counter, defaultdict
from math import prod


def spheres(n):
    # Count k-subspaces by counting ordered independent bases.
    N = 1 << n
    weights = [0] * (n + 2)
    for k in range(n + 1):
        q = 1 << k
        count = prod(N - (1 << i) for i in range(k)) // prod(q - (1 << i) for i in range(k))
        count *= 1 << (k * (k - 1) // 2)
        weights[k] += q * count
        if k < n:
            weights[k+2] += (N - q) * count
    assert sum(weights) == N * prod(1 + (1 << i) for i in range(n))
    return weights


def advance(row):
    N = 1 << (len(row) - 2)
    return [m + c * row[max(0, j-1)] + (N-c) * row[min(j+1, len(row)-1)]
            for j, m in enumerate(row) for c in [(1 << j) // 2]]


def counts(n, steps):
    w = spheres(n)
    a = [1] + [0] * (n + 1)
    for _ in range(steps + 1):
        yield sum(m * s for m, s in zip(a, w))
        a = advance(a)


def graph(n):
    # Encode (x,z) by (z << n) | x. State = sorted signed support.
    N = 1 << n
    def beta(a, b):
        return ((a >> n) & b).bit_count() % 2
    questions = [c for c in range(1, N*N) if not beta(c, c)]
    start = tuple((z << n, 0) for z in range(N))
    states = [start]
    idx = {start: 0}
    incoming = defaultdict(lambda: defaultdict(list))
    level = []
    for i, state in enumerate(states):
        signs = dict(state)
        common = [r for v, r in state if v % N == 0]
        k = n - (len(common).bit_length() - 1)
        level.append(k + 2 * int(any(common)))
        for c in questions:
            for r in ([signs[c]] if c in signs else [0, 1]):
                out = {v: s for v, s in state if beta(v, c) == beta(c, v)}
                out.update({v ^ c: s ^ r ^ beta(v, c) for v, s in out.items()})
                assert len(out) == N and out[c] == r
                key = tuple(sorted(out.items()))
                if key not in idx:
                    idx[key] = len(states)
                    states.append(key)
                incoming[idx[key]][c, r].append(i)
    return states, incoming, level


def check(n):
    states, inc, level = graph(n)
    N = 1 << n
    assert Counter(level) == dict(enumerate(spheres(n)))
    for j in range(len(states)):
        assert len(inc[j]) == N-1
        for group in inc[j].values():
            assert j in group and len(set(group)) == len(group) == N+1
    m = [1] + [0]*(len(states)-1)
    a = [1] + [0]*(n+1)
    for t, total in enumerate(counts(n, 12)):
        assert m == [a[d] for d in level] and sum(m) == total
        assert all((x > 0) == (t >= d) for x, d in zip(m, level))
        m = [max([m[j]] + [sum(m[i] for i in group) for group in inc[j].values()])
             for j in range(len(states))]
        a = advance(a)
    print(n, len(states), 'shells', spheres(n), 'totals', list(counts(n, 6)))
    if n == 2:
        # Fibre with target start and question z on first wire, reply zero.
        print('two-wire sources in order of discovery', inc[0][4, 0])
        for i in inc[0][4, 0]:
            print(i, states[i])


if __name__ == '__main__':
    for n in range(1, 5):
        check(n)
