"""Replay Timing.md with exact integers. Python 3.9+, standard library only.

Run python3 -B bounds.py. Word coordinates are read from left to right.
The correction subroutine is used through its proved input/output rule.
"""
from collections import Counter, defaultdict
from hashlib import sha256
from itertools import count, islice, product
from math import gcd, isqrt, prod

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def ceildiv(n, d):
    return (n + d - 1) // d


def bits(n):
    return (n - 1).bit_length()


def masks(r):
    return [1 << j for j in reversed(range(r))]


def partition(r, U, k, mode):
    """Map (preferred word, layer) to distinct (word, copy) pairs."""
    W = 1 << r
    t = ceildiv(U, k)
    flips = masks(r)
    cells = defaultdict(list)
    if mode == "dropped":
        # Put the alternating word last, giving both correction directions at r=5.
        last = sum(flips[1::2])
        order = [w for w in range(W) if w != last] + [last]
        J = ceildiv(W * U, U + k)
        assert (W - J) * U <= J * k
        for i, w in enumerate(order):
            for b in range(U):
                center = w if i < J else order[((i - J) * U + b) % J]
                cells[center, 0].append((w, b))
        assert len(cells) == J
        assert all(sum(w != c for w, _ in rows) <= k for (c, _), rows in cells.items())
    elif mode == "parity":
        assert U <= k * r
        for w, b in product(range(W), range(U)):
            c = w if bin(w).count("1") % 2 == 0 else w ^ flips[b % r]
            cells[c, 0].append((w, b))
        assert len(cells) == W // 2 and all(bin(c).count("1") % 2 == 0 for c, _ in cells)
    else:
        assert mode in ("layered", "repeated")
        copies = 1 if mode == "layered" else t
        d = (1 + r // copies).bit_length() - 1
        columns = list(range(1, 1 << d)) * copies
        columns.extend([0] * (r - len(columns)))
        assert len(columns) == r
        syndrome = []
        for w in range(W):
            s = 0
            for m, col in zip(flips, columns):
                if w & m:
                    s ^= col
            syndrome.append(s)
        for w, s in enumerate(syndrome):
            choices = [m for m, col in zip(flips, columns) if col == s] if s else [0]
            assert len(choices) == (copies if s else 1)
            for b in range(U):
                c = w ^ choices[b % len(choices)]
                assert syndrome[c] == 0
                cells[c, b // k if mode == "layered" else 0].append((w, b))
        assert len(cells) == (W >> d) * (t if mode == "layered" else 1)
    return cells


def replay_placements():
    totals = Counter()
    for r, L in product(range(1, 8), range(3, 11)):
        k = (L - 1) // 2
        for U in sorted(set(range(1, 13)) | {k * r, k * ((1 << r) - 1)}):
            starts = set(product(range(1 << r), range(U)))
            for mode in ("dropped", "parity", "layered", "repeated"):
                if mode == "parity" and U > k * r:
                    continue
                cells = partition(r, U, k, mode)
                seen = [row for rows in cells.values() for row in rows]
                assert len(seen) == len(starts) and set(seen) == starts
                for (c, _), rows in cells.items():
                    for mask in masks(r):
                        changes = sum(bool((w ^ c) & mask) for w, _ in rows)
                        assert changes <= k and int(bool(c & mask)) + 2 * changes <= L
                totals[mode] += 1
    print("Placement inputs: r=1..7, L=3..10, U=1..12 plus kr and k(2^r-1), deduplicated.")
    print("Exact partitions and gate budgets:", dict(totals), "(parity when U<=kr).")


def arithmetic():
    cases = 0
    for h, L in product(range(1, 33), range(1, 17)):
        B = 2 * L * h + 1
        for r in range(h + 1):
            U = B << (h - r)
            assert U > 2 * L * r
            assert bits(ceildiv(U << r, U + 2 * L * r)) == r
            cases += 1
    print("Full-price arithmetic: h=1..32, L=1..16, B=2Lh+1, 0<=r<=h.", cases, "cases.")
    cases = dense = 0
    for L, r, U in product(range(3, 19), range(1, 25), range(1, 101)):
        k = (L - 1) // 2
        W = 1 << r
        t = ceildiv(U, k)
        P = 1 << ((r + 1).bit_length() - 1)
        Q = 1 << ((1 + r // t).bit_length() - 1)
        lower = ceildiv(W * U, U + 2 * L * r)
        # A missing preferred word gives a second, independent lower bound.
        missing = min(W, ceildiv(U, 2 * L))
        dropped = ceildiv(W * U, U + k)
        layered = min(W, t * (W // P))
        repeated = W // Q
        assert 2 * L <= 8 * k and 1 + 2 * k <= L
        assert (dropped < W) == (U <= k * (W - 1))
        assert (lower > W // 2) == (U > 2 * L * r)
        assert (missing == W) == (U > 2 * L * (W - 1))
        assert max(lower, missing) <= min(dropped, layered, repeated)
        saved = (1 + r // t).bit_length() - 1
        limit = min(r, (1 + 2 * L * r // U).bit_length() - 1)
        assert saved == r - bits(repeated) <= limit == r - bits(lower)
        if U >= k:
            assert 2 * L * t <= 8 * U and r < t * (2 * Q - 1)
            assert layered * (U + 2 * L * r) < 17 * W * U
            assert repeated * (U + 2 * L * r) < 16 * W * U
            assert bits(layered) <= bits(lower) + 5
            assert limit - saved <= 3
            dense += 1
        cases += 1
    print("Thresholds: L=3..18, r=1..24, U=1..100.", cases, "cases.")
    print("For U>=k, layered gap <=5 bits and repeated-column gap <=3 bits:", dense, "cases.")


def admissible_primes(M):
    for p in count(3, 2):
        if all(p % d for d in range(3, isqrt(p) + 1, 2)) and 3**p > 2 * M**2 + 1:
            yield p


def witness():
    L, h, B = 3, 5, 31
    s, H = 2 * L + 1, 3**L
    D = 4 * H
    M = D**s * (s * H)**(s - 1)
    assert D**s * (s * H * M + 1)**(s - 1) < (M + 1)**s
    starts = list(product(range(1 << h), range(B)))
    primes = list(islice(admissible_primes(M), len(starts)))
    moduli = [(3**p - 1) // 2 for p in primes]
    assert len(set(primes)) == len(set(moduli)) == len(starts) == 992
    for p, m in zip(primes, moduli):
        assert m > M**2 and gcd(m, 6) == 1 and pow(3, p, m) == 1
    print("Full witness: L=3, h=r=5, B=31, k=1. Words 00000..11111, copies 1..31 in order.")
    print("s, H, D, M =", s, H, D, M)
    print("First 992 odd primes p with 3^p>2M^2+1. First and last:", primes[0], primes[-1])
    print("m=(3^p-1)/2. All 992 distinct, odd, coprime to 3, m>M^2. Angles v=pi/m, x=3pi/m.")

    # Construct the actual least positive even CRT representatives, then recover
    # their residues independently from the resulting large integers.
    modulus = 2 * prod(primes)
    basis = []
    for p in primes:
        q = modulus // p
        basis.append(q * pow(q, -1, p))
    times = [(-sum(a for (w, _), a in zip(starts, basis) if w & mask)) % modulus or modulus
             for mask in masks(h)]
    assert len(set(times)) == h and all(0 < n <= modulus and n % 2 == 0 for n in times)
    print("Least positive even CRT times n with n=-bit mod p. Coordinates left to right.")
    print("Time bit lengths:", [n.bit_length() for n in times])
    print("SHA256 of comma-separated lowercase hexadecimal times, no prefixes or newline:",
          sha256(",".join(format(n, "x") for n in times).encode("ascii")).hexdigest())

    cells = partition(h, B, 1, "dropped")
    assert len(cells) == 31 and all(len(rows) == 32 for rows in cells.values())
    assert set(cells) == {(c, 0) for c in range(32) if c != 0b01010}
    assert sorted(row for rows in cells.values() for row in rows) == starts
    for j, (c, layer) in enumerate(sorted(cells)):
        assert cells[c, layer] == [(c, b) for b in range(B)] + [(0b01010, j)]
    print("Drop 01010. Copy j joins the j-th remaining word in ascending order.")
    print("One shared partition: 31 labels, each with 31 own starts and one extra.")
    gates = Counter()
    checks = patches = 0
    for mask, n in zip(masks(h), times):
        records = {}
        for row, p, m in zip(starts, primes, moduli):
            bit = int(bool(row[0] & mask))
            assert n % p == (-bit) % p
            # Units pi/(2m) give integer numerators for all four live wires.
            u = 6 * pow(3, n % p, m) % (2 * m)
            assert u == (2 if bit else 6)
            wires = tuple(a % (2 * m) for a in (u, u + m, -u, -u + m))
            assert len(set(wires)) == 4 and (wires[1] - wires[0]) % (2 * m) == m
            # The partner exchange on wires 0,1,2 gives 2u-(-u).
            triple = (2 * wires[0] - wires[2]) % (2 * m)
            assert (triple if bit else u) == 6 and (u if bit else triple) != 6
            records[row] = (u, triple, m)
        for (center, _), rows in cells.items():
            base = int(bool(center & mask))
            changes = [row for row in rows if (row[0] ^ center) & mask]
            assert len(changes) <= 1
            cost = base + 2 * len(changes)
            assert cost <= L
            gates[cost] += 1
            # Store reduced angle fractions. The rule a->b applies identically
            # to every member of this label at this time.
            values = {}
            for row in rows:
                m = records[row][2]
                raw = records[row][base]
                assert gcd(raw, 2 * m) == 2
                values[row] = (raw // 2, m)
            correction = None
            if changes:
                outlier = changes[0]
                a = values[outlier]
                b = (3, records[outlier][2])
                assert a != b and list(values.values()).count(a) == 1
                correction = (a, b)
                patches += 1
            for row, z in values.items():
                # Evaluate the two-gate lemma's stated effect on reduced fractions.
                answer = correction[1] if correction and z == correction[0] else z
                assert answer == (3, records[row][2])
                checks += 1
    assert checks == 4960 and patches == 80 and sum(gates.values()) == 155
    print("Verified", checks, "CRT congruences, four-wire records, and corrected answers.")
    print("Programs by gate count:", dict(sorted(gates.items())), "corrections:", patches)
    menu_counts = Counter()
    for menu in range(1 << h):
        r = bin(menu).count("1")
        U = B << (h - r)
        sizes = Counter(w & menu for w, _ in starts)
        assert len(sizes) == 1 << r and set(sizes.values()) == {U}
        for budget in range(1, L + 1):
            lower = ceildiv(len(starts), U + 2 * budget * r)
            assert bits(lower) == r
        menu_counts[r] += 1
    assert ceildiv(992, 31 + 30) == 17 and bits(17) == bits(len(cells)) == 5
    print("Menus checked by size:", dict(sorted(menu_counts.items())), "budgets 1..3.")
    print("Conditional on the written lower bound, all menus of size r cost r bits.")
    print("Full menu at L=3: 17 <= optimum labels <= 31. Both endpoints cost five bits.")


if __name__ == "__main__":
    print("Timing.md replay. Run python3 -B bounds.py with Python 3.9+ and no dependencies.")
    replay_placements()
    arithmetic()
    witness()
    print("Scope: finite placements, integer inequalities and modular decoding using the correction rule.")
    print("Excluded: the general two-exchange correction lemma, cyclotomic independence,")
    print("the written lower proof, and any exhaustive search over real-constant programs.")
