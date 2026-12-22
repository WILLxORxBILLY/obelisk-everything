"""Exact finite decision-tree examples for adaptive-acquisition.md; stdlib only."""

from functools import lru_cache
from itertools import combinations, product
from math import inf


def query_masks(states, queries):
    return tuple(sum(1 << i for i, state in enumerate(states) if query(state))
                 for query in queries)


def complexities(targets, queries):
    whole = (1 << len(targets)) - 1
    # Complementary binary questions induce the same partition.
    queries = tuple(sorted({min(q, whole ^ q) for q in queries} - {0}))

    def resolved(mask):
        return len({target for i, target in enumerate(targets) if mask & (1 << i)}) <= 1

    @lru_cache(None)
    def depth(mask):
        if resolved(mask):
            return 0
        options = []
        for query in queries:
            yes, no = mask & query, mask & (whole ^ query)
            if yes and no:
                options.append(1 + max(depth(yes), depth(no)))
        return min(options, default=inf)

    fixed = inf
    for count in range(len(queries) + 1):
        for chosen in combinations(queries, count):
            signatures = {}
            for i, target in enumerate(targets):
                signature = tuple(bool(query & (1 << i)) for query in chosen)
                signatures.setdefault(signature, set()).add(target)
            if all(len(values) == 1 for values in signatures.values()):
                fixed = count
                break
        if fixed != inf:
            break
    return depth(whole), fixed


def main():
    for k in range(1, 5):
        n = 2 ** k
        states = tuple(range(n))
        queries = query_masks(states, [lambda x, j=j: (x-j) % n < n//2
                                      for j in range(n)])
        assert complexities(states, queries) == (k, n//2)

    # No permitted observation separates the two targets.
    assert complexities((0, 1), (0, 3)) == (inf, inf)

    for k in range(1, 5):
        states = tuple(product((0, 1), repeat=k))
        targets = tuple(sum(state) % 2 for state in states)
        queries = query_masks(states, [lambda x, j=j: x[j] for j in range(k)])
        assert complexities(targets, queries) == (k, k)

    # Addressing: 2 routing bits select one of 4 independent data bits.
    ell, m = 2, 4
    states = tuple((j, bits) for j in range(m) for bits in product((0, 1), repeat=m))
    targets = tuple(bits[j] for j, bits in states)
    queries = query_masks(states,
                         [lambda x, bit=bit: (x[0] >> bit) & 1 for bit in range(ell)]
                         + [lambda x, j=j: x[1][j] for j in range(m)])
    assert complexities(targets, queries) == (ell + 1, m + ell)
    # Every address prefix leaves a fair target, exactly, so its mutual information is zero.
    for prefix_length in range(ell + 1):
        for prefix in range(2 ** prefix_length):
            counts = [0, 0]
            for (j, bits), target in zip(states, targets):
                if j >> (ell-prefix_length) == prefix:
                    counts[target] += 1
            assert counts[0] == counts[1] > 0
    print('PASS: angular optima N=2,4,8,16; identifiability obstruction; '
          'parity k=1..4; 64-state addressing and zero-information routing.')


if __name__ == '__main__':
    main()
