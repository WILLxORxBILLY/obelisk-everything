"""Relay recognition, minimal obstruction and exact time/relay boundary."""
from itertools import combinations
from functools import lru_cache
from collections import Counter
from verify import Lift, E, matrix, d, a_all


def closure(C, target, algebra='live'):
    # Reachable from the same opening only. Ignore signs solely for the grade test.
    S = set()
    pending = set(range(C.n))
    while pending:
        ready = set()
        for j in sorted(pending):
            if algebra == 'linear':
                residual = sum(1 << i for i in pending) & target[j]
                okay = residual == 1 << j
            else:
                orbit = [C.init[j]]
                for x in orbit:
                    for i in S:
                        if C.B(C.init[i], x):
                            y = x ^ C.init[i]
                            if y not in orbit:
                                orbit.append(y)
                okay = (target[j] & C.mask) in orbit
            if okay:
                ready.add(j)
        if not ready:
            return sorted(pending)
        pending -= ready
        S.update(ready)
    return []


def small():
    total = 0
    for n in range(1, 4):
        for b in range(1 << (n*(n-1)//2)):
            C = Lift(matrix(n, combinations(range(n), 2), b))
            cases = [C.init]
            seen = set(cases)
            for g in cases:
                assert bool(closure(C, g)) == bool(closure(C, g, 'linear'))
                for a in C.edges:
                    h = tuple(x & C.mask for x in C.step(g, *a))
                    if h not in seen:
                        seen.add(h)
                        cases.append(h)
            total += len(cases)
    print('All labelled reachable grade endpoints summed over all opening tables through 3 slots:', total)


def relays(C, path):
    g = C.init
    changed = set()
    count = 0
    for i, j in path:
        h = C.step(g, i, j)
        if g != h:
            count += int(i in changed)
            changed.add(j)
        g = h
    return count


def histories(C, target, n, allowance):
    # Track which recipients were touched even if they have since been restored.
    @lru_cache(None)
    def visit(g, left, written, budget):
        dist = sum(x != y for x, y in zip(g, target))
        if dist > left:
            return 0
        if left == 0:
            return 1
        tally = 0
        for i, j in C.edges:
            cost = (written >> i) & 1
            if cost > budget or (dist == left and g[j] == target[j]):
                continue
            h = C.step(g, i, j)
            if h != g:
                tally += visit(h, left-1, written | (1 << j), budget-cost)
        return tally
    value = visit(C.init, n, 0, allowance)
    visit.cache_clear()
    return value


def obstruction():
    for rows, t, prep, block, count in [
        ((14, 1, 1, 1), 3, (), [0, 1], 2),
        (E, 4, ((1, 3), (1, 5)), [0, 1, 3, 5], 4)
    ]:
        C = Lift(rows)
        d0 = prep + ((0, 1), (2, 0), (t, 0), (0, 1), (1, 0))
        d1 = prep + ((0, 1), (2, 1), (t, 1), (0, 1), (1, 0), (2, 0), (t, 0))
        v = C.run(C.init, d0, True)
        assert C.run(C.init, d1, True) == v
        assert not closure(C, v, 'linear') and closure(C, v) == block
        assert relays(C, d0) == 2 and relays(C, d1) == 1
        n = len(d0)
        assert all(histories(C, v, k, k) == 0 for k in range(n))
        assert histories(C, v, n, n) == count == histories(C, v, n, 2)
        assert histories(C, v, n, 1) == histories(C, v, n+1, 1) == 0
        print(C.n, 'residents. Grade endpoint', tuple(x & C.mask for x in v),
              'blocked', block, 'minimum length', n, 'minimizers', count,
              'minimum length at most one relay', n+2)


def lower(path, order):
    """Compile signed forward words via the crossing rule, with no inverse instruction."""
    pos = {i: j for j, i in enumerate(order)}
    auto = {i: [] for i in order}
    for i, j in path:
        assert pos[i] < pos[j]
        w = auto[i]
        auto[j].extend([(k, -v) for k, v in reversed(w)] + [(i, 1)] + w)
    return tuple((i, j) for j in reversed(order) for i, power in auto[j]
                 for _ in range(1 if power == 1 else 3))


def compiler_tests():
    assert lower(d, range(3)) == a_all
    for word in [((0, 1), (1, 2), (2, 3)),
                 ((0, 1), (0, 2), (1, 3), (2, 3), (1, 2), (2, 3))]:
        q = lower(word, range(4))
        written = set()
        for i, j in q:
            assert i not in written
            written.add(j)
        for m in range(64):
            C = Lift(matrix(4, combinations(range(4), 2), m))
            for b in range(16):
                start = C.signs(C.init, b)
                assert C.run(start, q) == C.run(start, word)
        print('Acyclic compiler:', len(word), 'to', len(q), 'commands over 64 tables x 16 signs')


if __name__ == '__main__':
    small()
    obstruction()
    compiler_tests()
