#!/usr/bin/env python3
"""Invisible differences after identifying even partner flips.

A difference is (p mod 4, w), with parity(w) = p mod 2. Doubling
an odd p gives the protected sign J = (2,0), so every admissible
subgroup lies in the binary part. Pack (2e,w) as (w << 1) | e.
Appending an unchanged spectator leaves this integer unchanged.
"""
from collections import Counter
from itertools import combinations

J = 1
ZERO = frozenset([0])


def parity(w):
    return bin(w).count("1") % 2


def common(n):
    return frozenset(w << 1 for w in range(1 << n) if not parity(w))


def subgroups(n):
    """Every binary subspace exactly once, by reduced row echelon basis."""
    # Independent coordinates are e and the first n-1 bits of w.
    unpack = [t | (parity(t >> 1) << n) for t in range(1 << n)]
    for k in range(n + 1):
        for pivots in combinations(range(n), k):
            free = [(i, j) for i, p in enumerate(pivots)
                    for j in range(p + 1, n) if j not in pivots]
            for mask in range(1 << len(free)):
                rows = [1 << p for p in pivots]
                for bit, (i, j) in enumerate(free):
                    if (mask >> bit) & 1:
                        rows[i] |= 1 << j
                space = [0]
                for v in rows:
                    space += [x ^ unpack[v] for x in space]
                yield frozenset(space)


def symmetric(H, n):
    # Adjacent swaps generate all permutations of w.
    for i in range(1, n):
        mask = 3 << i
        for t in H:
            if t & mask not in (0, mask) and t ^ mask not in H:
                return False
    return True


def spectator_closures(n):
    """Insert one spectator, then close under swaps and binary sums."""
    swaps = [3 << i for i in range(1, n + 1)]
    result = {}
    for h in common(n):
        for t in (h, h | J):
            orbit = [t]
            seen = {t}
            for x in orbit:
                for mask in swaps:
                    y = x ^ mask
                    if x & mask not in (0, mask) and y not in seen:
                        orbit.append(y)
                        seen.add(y)
            space = {0}
            for x in orbit:
                if x not in space:
                    space.update([v ^ x for v in space])
            result[t] = frozenset(space)
    return result


def level(n):
    C = common(n)
    next_C = common(n + 1)
    full = next_C | {t | J for t in next_C}
    closures = spectator_closures(n)
    counts = Counter()
    invariant, largest = set(), set()
    seen = set()
    for H in subgroups(n):
        if J in H:
            continue
        assert H not in seen and len(H) <= len(C)
        seen.add(H)
        if len(H) == len(C):
            largest.add(H)
        if symmetric(H, n):
            invariant.add(H)
        # For each individual nonzero generator, the measured closure
        # is either the common kernel or the full binary part. They
        # are nested, so their union for all generators is a subspace.
        closure = frozenset().union(*(closures[t] for t in H))
        predicted = ZERO if H == ZERO else (next_C if H <= C else full)
        assert closure == predicted
        counts['blocked' if J in closure else 'extendible'] += 1

    # Every orientation vector modulo global reversal has a unique
    # representative with last bit zero. Check the full graphs.
    graphs = {frozenset(t | parity((t >> 1) & s) for t in C)
              for s in range(1 << (n - 1))}
    assert largest == graphs and len(largest) == 1 << (n - 1)
    expected = {ZERO, C}
    if n % 2 == 0:
        diagonal = ((1 << n) - 1) << 1
        expected.update((frozenset([0, diagonal]), frozenset([0, diagonal | J])))
    assert invariant == expected
    print(f"n={n} admissible={len(seen)} largest={len(largest)} "
          f"symmetric={len(invariant)} extendible={counts['extendible']} "
          f"blocked={counts['blocked']}")
    return invariant


def families(limit):
    levels = [level(n) for n in range(1, limit + 1)]
    paths = {(ZERO,)}
    for n, candidates in enumerate(levels[1:], 1):
        paths = {path + (K,) for path in paths for K in candidates
                 if path[-1] <= K}
        # Remove all spectators. Check reflection of equality for every
        # pair of levels, including non-adjacent levels.
        cancelling = {path for path in paths if all(
            H == frozenset(t for t in K if t < (1 << (i + 2)))
            for i, H in enumerate(path) for K in path[i + 1:])}
        assert len(cancelling) == (2 if (n + 1) % 2 else (3 if n == 1 else 4))
        print(f"through n={n+1}: insertion families={len(paths)}, "
              f"with cancellation={len(cancelling)}")
    # An even final level could have diagonal branches that die one
    # step later. Stop at an odd level to exclude such truncations.
    assert limit >= 3 and limit % 2 == 1
    assert cancelling == {(ZERO,) * limit, tuple(common(n) for n in range(1, limit + 1))}


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    families(7)
    print("PASS invisible subgroups, spectator insertion and cancellation")
