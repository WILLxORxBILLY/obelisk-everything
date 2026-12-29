"""Partner known only by comparisons. Run python -B partner_audit.py.

Enumerate every subspace by testing each subset containing zero for XOR
closure. For each nonzero x in S, the ordered domain is all y with B(x,y)=1.
The target is the indicator y outside S. A supplement means extra fixed
linear comparison probes, with unrestricted processing of the answers.
"""
import json
from collections import Counter, defaultdict
from itertools import combinations


def pairing(x, y):
    """Canonical alternating form. Adjacent bits are the paired ports."""
    result = 0
    while x and y:
        result ^= ((x & 1) & ((y >> 1) & 1)) ^ ((y & 1) & ((x >> 1) & 1))
        x >>= 2
        y >>= 2
    return result


def all_subspaces(n):
    for mask in range(1 << ((1 << n) - 1)):
        subset = frozenset([0] + [i for i in range(1, 1 << n) if mask & (1 << (i - 1))])
        if all(i ^ j in subset for i, j in combinations(subset, 2)):
            yield subset


def dim(space):
    width = len(space).bit_length() - 1
    assert (1 << width) == len(space)
    return width


def check(n):
    V = range(1 << n)
    B = [[pairing(i, j) for j in V] for i in V]
    spaces = list(all_subspaces(n))
    histogram = [sum(dim(S) == s for S in spaces) for s in range(n + 1)]
    assert histogram == {2: [1, 3, 1], 4: [1, 15, 35, 15, 1]}[n]
    perp = {S: frozenset(v for v in V if not any(B[a][v] for a in S)) for S in spaces}
    assert all(perp[perp[S]] == S for S in spaces)
    record = {S: [tuple(B[a][y] for a in sorted(S)) for y in V] for S in spaces}

    def covers(S, partners, probes):
        # F15 directly. Check the two inputs of every collision candidate.
        return all((u in S) == (v in S) or
                   record[S][u] != record[S][v] or
                   record[probes][u] != record[probes][v]
                   for u, v in combinations(partners, 2))

    stats = Counter()
    price = Counter()
    for S in spaces:
        R = S & perp[S]
        delta = n - dim(S) - dim(R)
        assert delta >= 0 and delta % 2 == 0
        for y in V:
            if y in S:
                continue
            T = S | {y ^ u for u in S}
            newR = T & perp[T]
            hits_radical = any(B[r][y] for r in R)
            assert dim(T) == dim(S) + 1
            null = {r for r in R if not B[r][y]}
            assert (newR & S) == null
            if hits_radical:
                assert newR == null and dim(newR) == dim(R) - 1
                stats['extensions_removing_one_radical_dimension'] += 1
            else:
                assert dim(newR) == dim(R) + 1
                aliases = {u for u in S if record[S][y] == record[S][u]}
                assert len(aliases) == len(R)
                assert {y ^ u for u in aliases} == newR - R
                for u in aliases:
                    z = y ^ u
                    assert any(B[z][v] for v in V)
                    assert all(v not in T for v in V if B[z][v])
                stats['extensions_adding_one_radical_dimension'] += 1
        for x in sorted(S - {0}):
            stats['active_origins'] += 1
            partners = [y for y in V if B[x][y]]
            stats['positive_partners'] += len(partners)
            internal = [y for y in partners if y in S]
            assert bool(internal) == (x not in R)
            if x in R:
                stats['all_positive_partners_outside'] += 1
                # Even when an outside partner is necessary, its mate
                # is a different positive choice with the same record.
                assert all((x ^ y) in partners and y != (x ^ y) and
                           record[S][x ^ y] == record[S][y] for y in partners)
            fibres = defaultdict(list)
            for y in partners:
                fibres[record[S][y]].append(y)
            for fibre in fibres.values():
                assert len(fibre) == len(perp[S])
                hits_radical = any(B[r][fibre[0]] for r in R)
                inside = [y for y in fibre if y in S]
                assert len(inside) == (0 if hits_radical else len(R))
                forced = len({y in S for y in fibre}) == 1
                assert forced == (hits_radical or perp[S] <= S)
                stats['forced_fibres' if forced else 'ambiguous_fibres'] += 1

            # Each set of probes has the same fibres as its span D.
            # A basis of D is the cheapest way to supply D in isolation.
            # The independent extra dimension after S is checked as well.
            successful = []
            for D in spaces:
                extended = frozenset(s ^ a for s in S for a in D)
                ok = covers(S, partners, D)
                assert ok == (not internal or perp[extended] <= S)
                assert ok == (not internal or perp[S] <= extended)
                if ok:
                    successful.append((dim(D), dim(extended) - dim(S)))
                stats['supplement_span_tests'] += 1
            expected = delta if internal else 0
            assert min(a for a, _ in successful) == expected
            assert min(b for _, b in successful) == expected
            if internal:
                price[expected] += 1
    return dict(n=n, spaces_by_dimension=histogram, counts=dict(sorted(stats.items())),
                min_fixed_probe_histogram_with_internal_hit=dict(sorted(price.items())))


if __name__ == '__main__':
    if not __debug__:
        raise RuntimeError('Run without -O')
    results = [check(n) for n in (2, 4)]
    print(json.dumps(dict(status='PASS',
                          scope='All subspaces S and supplement spans in the two canonical binary symplectic spaces. All nonzero x in S and all y with B(x,y)=1. Extension checks include every y outside S, even when S is zero.',
                          runs=results), indent=2))
