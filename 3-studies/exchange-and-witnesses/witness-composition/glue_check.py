#!/usr/bin/env python3
"""Exhaust signed and phase identifications for pairs and triples.

All comparisons and ranks are binary. A witness has bits k,1,x,y,
data bit x and cyclic phase y+2k. Probe tuples range independently
over the full witness family, including repeated labels.
"""
from collections import defaultdict
from itertools import combinations, product


def B(a, b):
    """Pair successive bits in the alternating binary form."""
    value = 0
    while a and b:
        value ^= (a & (b >> 1) & 1) ^ (b & (a >> 1) & 1)
        a >>= 2
        b >>= 2
    return value


d = 8
F = tuple(t for t in range(16) if B(d, t))
assert F == (4, 5, 6, 7, 12, 13, 14, 15)


def phase(t):
    return (t & 1) + 2 * (t >> 3)


def turn(t, amount):
    value = (phase(t) + amount) % 4
    return (t & 6) | (value & 1) | ((value >> 1) << 3)


def total(r):
    return tuple((t >> 1) & 1 for t in r), sum(map(phase, r)) % 4


def signed(r):
    """Bits of the conjectured rank-(2n+2) witness."""
    result = 1 | ((sum(t >> 3 for t in r) & 1) << 1)
    for t in r:
        result = (result << 2) | (t & 3)
    return result


def compare(r, p):
    return sum(B(t, u) for t, u in zip(r, p)) & 1


def packed(bits):
    return sum(b << j for j, b in enumerate(bits))


def partition(items, key):
    classes = defaultdict(set)
    for t in items:
        classes[key(t)].add(t)
    return {frozenset(group) for group in classes.values()}


def orbits(items, amount):
    """Generate simultaneous flips or opposite turns on adjacent factors."""
    available = set(items)
    result = set()
    while available:
        queue = [available.pop()]
        for r in queue:
            for i in range(len(r) - 1):
                s = list(r)
                s[i] = turn(s[i], amount)
                s[i + 1] = turn(s[i + 1], -amount)
                t = tuple(s)
                if t in available:
                    available.remove(t)
                    queue.append(t)
        result.add(frozenset(queue))
    return result


def rank(rows):
    basis = {}
    for row in rows:
        while row:
            p = row.bit_length() - 1
            if p not in basis:
                basis[p] = row
                break
            row ^= basis[p]
    return len(basis)


def check(n, expected):
    items = tuple(product(F, repeat=n))
    rows = {r: packed(compare(r, p) for p in items) for r in items}
    classes = partition(items, rows.get)
    assert classes == orbits(items, 2) == partition(items, signed)
    assert all(len(group) == 2 ** (n - 1) for group in classes)
    phases = orbits(items, 1)
    assert phases == partition(items, total)
    assert all(len({total(r) for r in group}) == 1 for group in classes)
    assert all(len({rows[r] for r in group}) == 2 ** (n - 1) for group in phases)
    assert (len(items), len(classes), len(phases)) == expected
    for r in items:
        carry = sum((s & 1) * (t & 1) for s, t in combinations(r, 2)) & 1
        high = signed(r) >> (2 * n + 1)
        assert total(r)[1] >> 1 == high ^ carry

    # Check every table entry under the signed encoding. Compute the
    # binary span of the observed packed rows independently as well.
    size = 2 * n + 2
    D = 1 << (size - 1)
    codes = tuple(map(signed, items))
    witnesses = {s for s in range(1 << size) if B(D, s)}
    assert set(codes) == witnesses
    all_rows = {s: packed(B(s, q) for q in codes) for s in range(1 << size)}
    assert all(rows[r] == all_rows[signed(r)] for r in items)
    observed = set(rows.values())
    completion = {0}
    for row in observed:
        if row not in completion:
            completion.update([x ^ row for x in completion])
    assert rank(observed) == size
    assert set(all_rows.values()) == completion
    assert len(completion) == 1 << size
    assert all(B(s, s) == 0 for s in all_rows)

    # Which completed probes give the same reply everywhere in each
    # phase class? This includes all XORs of the original probes.
    masks = [sum(1 << i for i, r in enumerate(items) if r in group)
             for group in phases]
    surviving = {s for s, row in all_rows.items()
                 if all(row & mask in (0, mask) for mask in masks)}
    assert not surviving & witnesses
    assert len(surviving) == 2 ** (n + 2)
    assert rank(all_rows[s] for s in surviving) == n + 2
    profile = lambda r: tuple(B(signed(r), s) for s in sorted(surviving))
    assert partition(items, profile) == partition(items, lambda r: (total(r)[0], total(r)[1] % 2))

    print(f"{n} factors: {len(items)} tuples -> {len(classes)} signed rows "
          f"-> {len(phases)} phase classes")
    print(f"  {len(items)**2:,} comparisons, binary rank {rank(observed)}, "
          f"{len(completion)} completed rows, {len(witnesses)} witnesses")
    print(f"  Phase-invariant probes: 0 original, {len(surviving)} completed "
          f"(data and total phase parity only)")


def counterexample():
    # Same data 00 and phase totals 0+0 and 1+3. The original probe
    # below gives different answers despite equality of total phase.
    r, s = (4, 4), (5, 13)
    p = (4, 4)
    assert total(r) == total(s) == ((0, 0), 0)
    assert (compare(r, p), compare(s, p)) == (0, 1)
    print("Pair probe (0100,0100): (0100,0100) -> 0, (0101,1101) -> 1 "
          "at the same data 00 and phase 0")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    assert all(turn(t, 2) == (t ^ d) for t in F)
    check(2, (64, 32, 16))
    check(3, (512, 128, 32))
    counterexample()
    print("PASS signed and phase composition")
