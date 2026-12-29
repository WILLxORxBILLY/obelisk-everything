"""Test actual reversible readings and exact restoration on the two examples."""
from functools import lru_cache
from itertools import product


def check(first):
    levels, size = (2, 4) if first else (3, 2)
    one, zero = (0, 0), (levels, 0)
    S = tuple(product(range(levels), range(size))) + (zero,)
    y = (levels-1, 0)

    def mul(a, b):
        i, j = a
        k, l = b
        if i == k:
            return i, j ^ l
        if first and a != zero and b != zero:
            return 1, j ^ l
        return max(a, b)

    def view(a):
        i, j = a
        return j == 1 if first and i == 0 else j != 0

    for a in S:
        assert mul(one, a) == a and mul(zero, a) == zero
        assert not view(mul(a, a))
        for b in S:
            assert mul(a, b) == mul(b, a)
            for c in S:
                assert mul(a, mul(b, c)) == mul(mul(a, b), c)

    def trace(x, tests):
        return tuple(view(mul(x, t)) for t in tests)

    assert len({trace(x, S) for x in S}) == len(S)
    right = {x: {mul(x, t) for t in S} for x in S}
    units = [u for u in S if one in right[u]]
    assert all(mul(u, u) == one for u in units)
    live = set(S)
    while True:
        kept = {x for x in live if (live & right[x]) - {x}}
        if kept == live:
            break
        live = kept
    assert live == set(S)-{zero} and all(mul(x, y) != zero for x in live)

    def groups(C, tests):
        out = {}
        for x in C:
            out.setdefault(trace(x, tests), set()).add(x)
        return list(out.values())

    global_blocks = groups(S, units)
    blocks = [set(S)]
    while True:
        smaller = []
        for block in blocks:
            safe = [w for w in S if all(right[mul(x, w)] == right[x] for x in block)]
            smaller.extend(groups(block, safe))
        if len(smaller) == len(blocks):
            break
        blocks = smaller

    def protocol(I):
        @lru_cache(None)
        def solve(node):
            if len({a for x, a in node}) < len(node):
                return False
            if any(x not in right[a] for x, a in node):
                return False
            pure = len({x in I for x, a in node}) == 1
            for w in S:
                after = tuple((x, mul(a, w)) for x, a in node)
                if pure and all(x == b for x, b in after):
                    return True
                children = [tuple((x, b) for x, b in after if view(b) == bit)
                            for bit in (False, True)]
                if all(children) and all(map(solve, children)):
                    return True
            return False
        return solve(tuple((x, x) for x in S))

    def decides(I, partition):
        return all(C <= I or C.isdisjoint(I) for C in partition)

    for x in S:
        assert protocol(right[x]) == decides(right[x], blocks)
    assert decides(right[y], global_blocks) == first and decides(right[y], blocks)
    assert len(blocks) == len(S)
    if first:
        assert len(global_blocks) == 9
        assert one not in right[y] and view(one) == view(y)
        assert all((mul(y, u) == y) == (mul(one, u) == one) for u in units)
        for x in S:
            assert sum(trace(x, units)) == (1, 3, 0)[x[0]]
    else:
        assert trace((1, 0), units) == trace(y, units)
        for x in S:
            detected = False
            for u in [(0, 1), (1, 1)]:
                z = mul(x, u)
                assert mul(z, u) == x
                if view(z) != view(x):
                    detected = True
                    break
            assert detected == (x not in right[y])
    print(len(S), 'rows,', len(units), 'units,', len(global_blocks),
          'unit records,', len(blocks), 'adaptive records, all source checks passed')


if __name__ == '__main__':
    check(True)
    check(False)
