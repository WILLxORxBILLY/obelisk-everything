#!/usr/bin/env python3
"""Transitive signed Weyl subgroups H and abelian commuting groups A.

Both contain the protected sign J. Count ordered choices (H,A), with
one count per subgroup, not per generator. E denotes elementary abelian,
Q denotes an abelian group containing a quarter-turn (a square root of J).
The threshold is |H| |A| <= number_of_witnesses ** 2.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import prod

from gates import GENERATORS, S, commutes, group, phase

J = phase(2)


def mul(f, g):
    return tuple(f[i] for i in g)


def subgroups(G):
    """Grow all subgroups from {1,J}, by actual permutation products."""
    base = frozenset([S, J])
    seen, queue = {base}, [base]
    for H in queue:
        for x in G - H:
            # G / <J> is elementary abelian, so a single new coset suffices.
            K = H | frozenset(mul(x, h) for h in H)
            if K not in seen:
                assert all(mul(f, g) in K for f in K for g in K)
                seen.add(K)
                queue.append(K)
    return seen


def permutation_centralizer(H):
    # A commuting permutation f with f(0)=t has f(h(0))=h(t) for every h.
    # Transitivity fixes all images. Test bijectivity and commutation.
    transporter = {h[0]: h for h in H}
    records = range(len(next(iter(H))))
    assert set(transporter) == set(records)
    result = set()
    for t in records:
        f = tuple(transporter[i][t] for i in records)
        if len(set(f)) == len(records) and all(
                all(f[h[i]] == h[f[i]] for i in records) for h in H):
            result.add(f)
    return result


def abelian(H):
    return all(commutes(f, g) for f, g in combinations(H, 2))


def classify(H):
    count = sum(mul(h, h) == J for h in H)
    if len(H) == 8:
        if abelian(H):
            return {0: 'C2^3', 4: 'C4xC2'}[count]
        return {2: 'D8', 6: 'Q8'}[count]
    if len(H) == 4:
        return {0: 'V4', 2: 'C4'}[count]
    assert H == {S, J}
    return 'C2'


def actual_permutations():
    G = group(GENERATORS[2])
    roots = {p for p in permutations(S) if mul(p, p) == J}
    assert len(roots) == 12 and roots <= G
    groups = subgroups(G)
    assert Counter(map(len, groups)) == {2: 1, 4: 15, 8: 35, 16: 15, 32: 1}
    abelian_groups = [A for A in groups if abelian(A)]
    types, failed, prices, hits = Counter(), Counter(), Counter(), Counter()
    for H in groups:
        if {h[0] for h in H} != set(S):
            failed[len(H)] += 1
            continue
        C = permutation_centralizer(H)
        assert C == {g for g in G if all(commutes(g, h) for h in H)}
        assert len(C) * len(H) == 64
        types[len(H), classify(C)] += 1
        hits.update(C & roots)
        for A in abelian_groups:
            if A <= C:
                assert len(H) * len(A) <= 64
                assert (len(H) * len(A) == 64) == (A == C)
                prices[len(H), len(A), bool(A & roots)] += 1
    assert failed == {2: 1, 4: 15, 8: 19, 16: 3}
    assert types == {(8, 'C2^3'): 2, (8, 'C4xC2'): 6, (8, 'D8'): 6,
                     (8, 'Q8'): 2, (16, 'C4'): 6, (16, 'V4'): 6, (32, 'C2'): 1}
    assert set(hits) == roots and set(hits.values()) == {5}
    for p in roots:
        max_H = frozenset(h for h in G if commutes(h, p))
        assert max_H in groups and len(max_H) == 16
        assert permutation_centralizer(max_H) == {S, J, p, mul(p, J)}
    print("Eight witnesses: 67 subgroups containing J, 29 transitive")
    print("  Nontransitive by order:", dict(sorted(failed.items())))
    print("  Transitive by (order, full permutation centralizer):", dict(sorted(types.items())))
    print("  All 12 roots commute with five transitive H each; unique largest has order 16")
    return prices


def bases(n):
    """Reduced row echelon bases of all subspaces in n binary coordinates."""
    for k in range(n + 1):
        for pivots in combinations(range(n), k):
            free = [(i, j) for i, p in enumerate(pivots)
                    for j in range(p + 1, n) if j not in pivots]
            for mask in range(1 << len(free)):
                rows = [1 << p for p in pivots]
                for bit, (i, j) in enumerate(free):
                    if mask & (1 << bit):
                        rows[i] |= 1 << j
                yield rows


def sums(basis):
    values = [0]
    for b in basis:
        values += [v ^ b for v in values]
    return values


def six_label_check():
    """Independent test of all 2,825 subspaces of six binary labels.

    This is the abstract three-data-bit action. It does not require a
    nondegenerate alternating witness space of odd dimension.
    """
    def act(v, j):
        x, z = v & 7, v >> 3
        return tuple(t ^ x ^ ((j ^ (bin(z & t).count("1") % 2)) << 3)
                     for t in range(16))

    ops = [[act(v, j) for j in (0, 1)] for v in range(64)]
    tested = transitive = 0
    for basis in bases(6):
        tested += 1
        H = {f for v in sums(basis) for f in ops[v]}
        if len({f[0] for f in H}) != 16:
            continue
        transitive += 1
        C = permutation_centralizer(H)
        inside = {f for pair in ops for f in pair if all(
            mul(f, ops[v][0]) == mul(ops[v][0], f) for v in basis)}
        assert C == inside and len(C) * len(H) == 16 ** 2
    assert (tested, transitive) == (2825, 1017)
    print("Six labels: 2825 subspaces, all 1017 transitive centralizers verified on 16 states")


def gaussian(n, k):
    return prod(2**n - 2**i for i in range(k)) // prod(2**k - 2**i for i in range(k))


def formula(m):
    # The a by a restriction of the control map must be symmetric.
    # The elementary case additionally has zero diagonal.
    prices = Counter()
    for k in range(m + 1):
        for a in range(k + 1):
            order, size = 2 << (2*m - k), 2 << a
            count = gaussian(m, k) * gaussian(k, a) * 2**(m*k - a*(a+1)//2)
            prices[order, size, False] = count
            if a:
                prices[order, size, True] = count * (2**a - 1)
    return prices


@lru_cache(None)
def isotropic_subgroups(k, square):
    # In L=H^perp, A/<J> is a subspace. The polar form of q vanishes
    # on it iff the preimage is abelian. Nonzero q gives a quarter-turn.
    counts = Counter()
    for basis in bases(k):
        if all(square[x ^ y] == square[x] ^ square[y]
               for x, y in combinations(basis, 2)):
            counts[2 << len(basis), any(square[x] for x in basis)] += 1
    return counts


def labels(m):
    """m data bits, m control bits. Test every admissible label subspace.

    Transitivity is surjectivity of the shifts of H. Equivalently its
    perpendicular L meets the pure controls trivially. Every such L is
    the graph of a unique linear map on its projected shift subspace.
    """
    prices, counts = Counter(), Counter()
    for basis in bases(m):
        k = len(basis)
        order = 2 << (2*m - k)
        shifts = sums(basis)
        for controls in product(range(1 << m), repeat=k):
            q = tuple(bin(x & z).count("1") % 2 for x, z in zip(shifts, sums(controls)))
            counts[order] += 1
            for (size, root), number in isotropic_subgroups(k, q).items():
                assert order * size <= (2 << m) ** 2
                prices[order, size, root] += number
    assert sum(counts.values()) == {2: 29, 3: 1017, 4: 136177}[m]
    assert prices == formula(m)
    print(f"Data bits {m}, label dimension {2*m}, {2<<m} states")
    print("  Transitive H by order:", dict(sorted(counts.items())))
    print("  Counts for each |H| and |A| shown as elementary / quarter-turn (* sharp)")
    sharp = 0
    for order in sorted(counts):
        line = []
        for size in sorted({a for h, a, _ in prices if h == order}):
            hit = order * size == (2 << m) ** 2
            e, q = prices[order, size, False], prices[order, size, True]
            if hit:
                sharp += e + q
            line.append(f"{size}{'*' if hit else ''}: {e}/{q}")
        print(f"  H={order}: " + ", ".join(line))
    print(f"  Total (H,A)={sum(prices.values())}, sharp={sharp}")
    return prices


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    actual = actual_permutations()
    assert actual == labels(2)
    six_label_check()
    labels(3)
    labels(4)
    print("PASS transitive Weyl centralizers and abelian choices")
