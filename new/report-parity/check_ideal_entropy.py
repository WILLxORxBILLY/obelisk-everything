"""Independent finite check of the Obelisk order-ideal example.

Run with Python 3.10 or later. No third-party dependencies. All arithmetic
used for the assertions is integral.

The model uses independent fair switches indexed by a finite poset. The
reported state is the downward closure of the on-set. Encoder width means
the smallest number of binary affine functions on the state coordinates
that distinguish all reported states.

The recovered portfolio claim is in
5-conversations/20261223-drive-recovery-syntheses/
Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip
in sources/SRC-7083744415b69071-portfolio.md, lines 1926 onward.
The earlier model is in 3-studies/exchange-and-witnesses/exponential-29199/Read.md.
This script reads no files and executes no archived code.
"""
from collections import Counter
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Use Python without -O. The checks rely on assertions.")


def posets(n, rows=()):
    """Enumerate orders consistent with the numbering, as principal down-sets."""
    j = len(rows)
    if j == n:
        yield rows
        return
    for lower in range(1 << j):
        # The predecessors of the new point must be a down-set.
        if all(not (row & ~lower) for i, row in enumerate(rows) if lower >> i & 1):
            yield from posets(n, rows + (lower | (1 << j),))


def kernels(n):
    """Enumerate every subspace of F₂^n as a bit mask over vectors and its dimension."""
    spaces = [(1, 0)]  # Only vector 0 belongs to the zero subspace.
    for i in range(n):
        new = []
        for space, dim in spaces:
            # A subspace meeting the previous hyperplane in 'space' either
            # lies in that hyperplane, or adds one coset with new bit set.
            unseen = (1 << (1 << i)) - 1
            while unseen:
                a = (unseen & -unseen).bit_length() - 1
                coset = sum(1 << (a ^ j) for j in range(1 << i) if space >> j & 1)
                unseen &= ~coset
                new.append((space | (coset << (1 << i)), dim + 1))
        spaces += new
    return sorted(spaces, key=lambda item: -item[1])


def close_downward(mask, rows):
    image = 0
    for i, row in enumerate(rows):
        if mask >> i & 1:
            image |= row
    return image


def check(rows, spaces):
    n = len(rows)
    size = 1 << n
    records = Counter(close_downward(mask, rows) for mask in range(size))

    # The fibre counts are powers of two. Compute size * H, in bits.
    numerator = 0
    for count in records.values():
        assert count & (count - 1) == 0
        numerator += count * (n - (count.bit_length() - 1))
    above = [sum((row >> i) & 1 for row in rows) - 1 for i in range(n)]
    assert numerator == sum(size >> number for number in above)
    chain = all(row == (1 << (i + 1)) - 1 for i, row in enumerate(rows))
    assert (numerator < 2 * size) == chain

    # An affine encoder is injective on records iff its linear part has
    # kernel disjoint from the nonzero differences. Sorting spaces largest
    # first gives the greatest allowable kernel dimension.
    gaps = Counter()
    for x, a in records.items():
        for y, b in records.items():
            gaps[x ^ y] += a * b
    assert sum(gaps.values()) == size**2
    differences = set(gaps) - {0}
    # The induced law uses ordered IID switch settings, including equal
    # closures for the moment. Missing directions count as zero mass.
    flat = len({gaps[x] for x in range(1, size)}) == 1
    assert flat == all(h == 0 for h in above)
    if rows == (1, 2, 7, 11):
        assert len(records) == 7 and gaps[0] == 52
        assert len(differences) == 15
        print("Two levels, 2+2, ordered pair counts by gap:",
              [gaps[x] for x in range(size)])
        for bit in (1, 4):
            odd = sum(gaps[x] for x in differences if x & bit)
            print("  bit mask", bit, "odd probability given distinct ideals",
                  Fraction(odd, size**2 - gaps[0]))
    mask = sum(1 << vector for vector in differences)
    d = n - next(dim for space, dim in spaces if not (space & mask))
    entropy = Fraction(numerator, size)
    assert 2 - Fraction(2, 1 << (1 << (d - 1))) <= entropy <= d
    return d, entropy


def main():
    count = 0
    minima = {}
    for n in range(1, 7):
        spaces = kernels(n)
        widths = Counter()
        for rows in posets(n):
            d, entropy = check(rows, spaces)
            widths[d] += 1
            minima[d] = min(minima.get(d, entropy), entropy)
        count += widths.total()
        print(f"n={n}  posets={widths.total()}  kernels={len(spaces)}  "
              f"counts by width={dict(sorted(widths.items()))}")
    assert count == 5231
    print(f"Checked {count} nonempty naturally labelled orders.")
    for d, value in sorted(minima.items()):
        print(f"d={d}  smallest entropy through n=6 is {value} bits")


if __name__ == "__main__":
    main()
