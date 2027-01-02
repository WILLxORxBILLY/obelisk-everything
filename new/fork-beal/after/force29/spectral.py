"""Exact controls for Spectral.md. Python standard library, no installed tables."""
from collections import Counter
from itertools import combinations
import json

def bit(x):
    return x.bit_count() % 2

def rank(xs):
    basis = {}
    for x in xs:
        while x:
            d = x.bit_length()
            if d not in basis:
                basis[d] = x
                break
            x ^= basis[d]
    return len(basis)

def pairs(x):
    return bit(x & (x >> 1) & 0x5555)

def xor_selected(mask, rows):
    z = 0
    for k, r in enumerate(rows):
        if (mask >> k) & 1:
            z ^= r
    return z

def signed(x):
    return 1-2*x

def cube():
    # Low four coordinates are Z. Six high coordinates are S.
    gamma = {0, 1, 2, 4, 8, 15}
    f = [int((x & 15) in gamma-{0}) ^ pairs(x >> 4) for x in range(1024)]
    # Genuine tight nested example. Each operand has raw mask, gate mask and constant.
    raw = [4, 8, 5, 14, 14, 6] + [1 << i for i in range(4, 10)]
    masks = [0, 0, 1, 0, 1, 2] + [0]*6
    const = 11
    out = 62
    fix = 11
    assert rank(raw) == 10 and rank(masks) == 2
    assert rank(a | (b << 10) for a, b in zip(raw, masks)) == 12

    def execute(x):
        gates = 0
        for j in range(0, 12, 2):
            u, v = (bit(raw[k] & x) ^ bit(masks[k] & gates) ^ ((const >> k) & 1)
                    for k in (j, j+1))
            gates |= (u*v) << (j//2)
        return bit(out & gates) ^ bit(fix & x)

    assert [execute(x) for x in range(1024)] == f
    walsh = [sum(signed(y ^ bit(w & x)) for x, y in enumerate(f))
             for w in range(1024)]
    assert all(w % 16 == 0 for w in walsh)
    walsh = [w//16 for w in walsh]
    assert Counter(map(abs, walsh)) == {1: 640, 3: 384}
    assert all(w % 4 == (-signed(pairs(t >> 4))) % 4 for t, w in enumerate(walsh))
    terms = [[0]*1024 for _ in range(4)]
    for x in range(4096):
        skip = out ^ 63 ^ xor_selected(x, masks)
        w = fix ^ xor_selected(x, raw)
        if any((skip >> i) & 1 and ((x >> (2*i)) & 3) for i in range(6)):
            continue
        assert terms[skip][w] == 0
        terms[skip][w] = (1 << skip.bit_count()) * signed(pairs(x) ^ bit(const & x))
    assert all(terms[0])
    assert list(map(sum, zip(*terms))) == walsh
    # Deliberate dropped-skip reversal and impossible one-unit density limits.
    missed = sum(a != b for a, b in zip(terms[0], walsh))
    assert missed >= 384
    bounds = [256+64+16, 256+3*128//4, 256+32]
    assert max(bounds) < 384
    return dict(coefficient_histogram=dict(sorted(Counter(walsh).items())),
                skip_counts=[sum(bool(a) for a in t) for t in terms],
                full_path_alone_mismatches=missed, one_unit_upper_counts=bounds)

def polar():
    # Generate one reduced row basis per six-plane of F2^8.
    full = zero = count = trials = 0
    for pivots in combinations(range(8), 6):
        free = [(i, j) for i, p in enumerate(pivots)
                for j in range(p+1, 8) if j not in pivots]
        for mask in range(1 << len(free)):
            count += 1
            rows = [1 << p for p in pivots]
            for k, (i, j) in enumerate(free):
                rows[i] |= ((mask >> k) & 1) << j
            swapped = [((r & 85) << 1) | ((r & 170) >> 1) for r in rows]
            blocks = [[sum(bit(x & y & (3 << k)) << j for j, y in enumerate(rows))
                       for x in swapped] for k in range(0, 8, 2)]
            ranks = [rank(xor_selected(i, column) for column in zip(*blocks))
                     for i in range(16)]
            if ranks[15] != 6:
                continue
            full += 1
            null = [i for i, r in enumerate(ranks) if r == 0]
            zero += int(len(null) > 1)
            for a in null:
                for b in null:
                    assert (a | b).bit_count() <= 1
                    for c, r in enumerate(ranks):
                        if r <= 2:
                            trials += 1
                            assert (a | b | c).bit_count() <= 2
    assert count == 10795 and 0 < zero < full < count
    return dict(six_planes=count, nonsingular=full, with_zero_terminal=zero,
                admissible_mask_triples=trials)

if __name__ == "__main__":
    print(json.dumps(dict(walsh=cube(), terminals=polar()), indent=2))
