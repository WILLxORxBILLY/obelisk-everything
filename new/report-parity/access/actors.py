"""Exact single-actor decision costs on pairs of sites. Python 3.10+."""
from functools import cache
from itertools import combinations


def bits(values):
    return sum(v << i for i, v in enumerate(values))


def columns(m, a):
    pairs = [1 << i | 1 << j for i, j in combinations(range(m), 2)]

    def cut(mask):
        return bits((x & mask).bit_count() % 2 for x in pairs)

    return pairs, [cut(p) for p in pairs], cut((1 << a)-1)


def fixed(queries, target, full):
    # Every positive/negative pair of cases requires a separating question.
    # A question covers a bitset of such conflicts. Branch on one uncovered
    # conflict. Every solution contains at least one of its separating questions.
    n = full.bit_length()
    conflicts = [(i, j) for i in range(n) for j in range(i)
                 if (target >> i ^ target >> j) & 1]
    covers = [bits((p >> i ^ p >> j) & 1 for i, j in conflicts) for p in queries]
    choices = [[p for p in covers if (p >> i) & 1] for i in range(len(conflicts))]

    @cache
    def can(rem, depth):
        if not rem:
            return True
        if not depth:
            return False
        candidates = choices[rem.bit_length()-1]
        if depth == 1:
            return any(rem & ~p == 0 for p in candidates)
        return any(can(rem & ~p, depth-1) for p in candidates)

    return next(d for d in range(len(queries)+1) if can((1 << len(conflicts))-1, d))


def adaptive(queries, target, full):
    @cache
    def can(pool, depth):
        yes = pool & target
        if not yes or yes == pool:
            return True
        if not depth:
            return False
        if depth == 1:
            return any((p & pool) in (yes, pool ^ yes) for p in queries)
        for p in queries:
            left = pool & p
            if left and left != pool and can(left, depth-1) and can(pool ^ left, depth-1):
                return True
        return False

    return next(d for d in range(len(queries)+1) if can(full, d))


def construction(a, pairs, target):
    # One five-site component and disjoint pairs in the remaining minority.
    block = 5
    asks = [1 | (1 << i) for i in range(1, block)]
    asks += [3 << i for i in range(block, a, 2)]
    assert all(p in pairs for p in asks)
    outputs = {}
    for i, x in enumerate(pairs):
        answer = bits((x & p).bit_count() % 2 for p in asks)
        y = target >> i & 1
        assert outputs.setdefault(answer, y) == y
    return len(asks)


if __name__ == "__main__":
    print("sites minority majority fixed_search adaptive_search fixed_construction")
    for m in range(6, 31, 2):
        for a in range(1, m//2 + 1, 2):
            pairs, q, y = columns(m, a)
            full = (1 << len(pairs))-1
            build = construction(a, pairs, y)
            assert build == max(4, (a+3)//2)
            if m <= 14:
                f = fixed(q, y, full)
                d = adaptive(q, y, full)
                assert f == build and d == (3 if m == 6 else f)
            else:
                f = d = "-"
            print(m, a, m-a, f, d, build, flush=True)
    print("PASS")
