"""Exact finite checks for 'What kind of memory does a charge require?'

Run python3 -B blocks.py. Optional argument is the path to a built or
unbuilt obelisk-v6 source tree for a comparison to its actual boundary list.
No numerical linear algebra, third-party dependencies, or files written.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from pathlib import Path
import re
import sys

if not __debug__:
    raise RuntimeError("Keep Python assertions enabled")

pop = getattr(int, "bit_count", lambda v: bin(v).count("1"))


def span(rows):
    out = {0}
    for v in rows:
        if v not in out:
            out |= {w ^ v for w in out}
    return out


def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            k = row.bit_length() - 1
            if k not in pivots:
                pivots[k] = row
                break
            row ^= pivots[k]
    return len(pivots)


def all_rref(n):
    """Unique reduced bases by pivots and nonpivot entries to their right."""
    for width in range(n + 1):
        for piv in combinations(range(n), width):
            entries = [(i, j) for i, p in enumerate(piv)
                       for j in range(p + 1, n) if j not in piv]
            for v in range(1 << len(entries)):
                rows = [1 << p for p in piv]
                for k, (i, j) in enumerate(entries):
                    if v >> k & 1:
                        rows[i] |= 1 << j
                yield rows


def pair(u, v, n):
    mask = (1 << n) - 1
    return pop(((u & mask) & (v >> n)) ^ ((v & mask) & (u >> n))) % 2


def blocks(rows, n):
    c = rank(sum(pair(u, v, n) << j for j, v in enumerate(rows))
             for u in rows)
    assert c % 2 == 0
    return c // 2, rank(rows) - c


def check_three_cells():
    seen = set()
    cases = Counter()
    best = {}
    optimal = {}
    vectors = set(range(64))
    targets = {x for x in vectors if pop((x & 7) & (x >> 3)) % 2}
    groups = {"exchange": targets, "split": vectors - targets - {0},
              "both": vectors - {0}}
    assert [len(x) for x in groups.values()] == [28, 35, 63]
    for basis in all_rref(6):
        U = span(basis)
        tag = frozenset(U)
        assert tag not in seen
        seen.add(tag)
        r, z = blocks(basis, 3)
        # Test commutation independently by the phases in actual monomial
        # products. Z(v)X(w) introduces (-1)^(v.w).
        def commutes(a, b):
            return (pop((a >> 3) & b) - pop((b >> 3) & a)) % 2 == 0
        K = frozenset(a for a in vectors if all(commutes(a, b) for b in basis))
        assert len(K) * len(U) == 64 and len(U & K) == 1 << z
        assert len(U) == (1 << z) * (1 << r) ** 2
        # A maximal commuting subgroup within U has binary rank z+r.
        # Its joint signs address the matrix units in the proof.
        W = {0}
        for x in sorted(U):
            if all(commutes(x, y) for y in W):
                W |= {v ^ x for v in W}
        assert len(W) == 1 << (z + r)
        assert (U & K) <= W
        for label, group in groups.items():
            if group & K:
                continue
            w = len(basis)
            cases[label, w, r, z] += 1
            if w < best.get(label, 7):
                best[label], optimal[label] = w, set()
            if w == best[label]:
                optimal[label].add(K)
    assert len(seen) == 2825
    assert best == dict(exchange=3, split=4, both=6)
    assert cases["exchange", 3, 0, 3] == len(optimal["exchange"]) == 30
    assert cases["split", 4, 2, 0] == len(optimal["split"]) == 56
    assert cases["both", 6, 3, 0] == len(optimal["both"]) == 1
    print("Three-cell spaces", len(seen))
    for g in groups:
        d = best[g]
        print(g, "minimum width", d, "(r,z,count)",
              [(r, z, c) for (k, w, r, z), c in cases.items() if k == g and w == d])
    if len(sys.argv) > 1:
        src = Path(sys.argv[1]) / "core/ObeliskV6/Bridges/Games/ThreeCellBoundaries.lean"
        section = src.read_text().split("def boundaries :", 1)[1].split("def words", 1)[0]
        rows = re.findall(r"\(\[([0-9, ]+)\],", section)
        assert len(rows) == 30
        assert {frozenset(map(int, x.split(","))) for x in rows} == optimal["exchange"]
        print("Source comparison passed for all 30 bosonic kernels")


def component_masks(n, edges):
    labs = [{i} for i in range(n)]
    for i, j in edges:
        u, v = labs[i], labs[j]
        if u != v:
            w = u | v
            for k in w:
                labs[k] = w
    return {sum(1 << i for i in c) for c in labs}


def check_graphs():
    total = 0
    for n in range(1, 7):
        edges = list(combinations(range(n), 2))
        histogram = Counter()
        for code in range(1 << len(edges)):
            used = [edge for j, edge in enumerate(edges) if code >> j & 1]
            moves = [(1 << i) | (1 << j) for i, j in used]
            comps = component_masks(n, used)
            g = len(comps)
            rows = [1 << i for i in range(n)] + [m << n for m in moves]
            assert blocks(rows, n) == (n - g, g)
            # Direct check on all X-basis addresses. A Z_i Z_j is a
            # permutation. Its reachable displacements should be exactly
            # those preserving the parities of all graph components.
            R = span(moves)
            assert R == {x for x in range(1 << n)
                         if all(pop(x & c) % 2 == 0 for c in comps)}
            assert len(R) == 1 << (n - g)
            assert len({frozenset(x ^ a for a in R) for x in range(1 << n)}) == (1 << g)
            histogram[g] += 1
            total += 1
        print("graphs", n, "by sector-bit count", dict(sorted(histogram.items())))
    print("All simple labeled graphs", total)


def check_packing():
    # Reachable whole sectors with each new flag. Explicitly try every
    # feasible added count. No division or floor used by the search.
    cases = 0
    failed = 0
    for size, count in product((1, 2, 4, 8, 16, 32, 64), repeat=2):
        for d in range(1, 34):
            choices = [k for k in range(count + 1) if k * size <= d]
            can = {0}
            for m in range(1, 18):
                can = {a + b for a in can for b in choices if a + b <= count}
                assert (count in can) == (m * (d // size) >= count)
                failed += int(d >= size and m * d >= size * count and count not in can)
                cases += 1
    print("Packing comparisons", cases, "product-only false positives with d >= block", failed)
    for count, size, m, d, ans in [(4, 2, 3, 3, False), (4, 2, 4, 3, True),
                                   (4, 2, 3, 4, True), (4, 4, 3, 7, False),
                                   (4, 4, 2, 8, True)]:
        assert (m * (d // size) >= count) == ans
        print("blocks, size, flags, d", count, size, m, d, ans)


def entropy_deficit(f):
    # log(2) = 2 atanh(1/3). Deficit in bits for h_2(1/2+sqrt(f(1-f))).
    # Bound omitted positive series geometrically. Exact rationals.
    ln = sum(F(2, (2*k + 1) * 3**(2*k+1)) for k in range(30))
    ln_high = ln + F(2, 61 * 3**61) / (1 - F(1, 9))
    b = 4 * f * (1 - f)
    a = sum(b**k / (2*k * (2*k-1)) for k in range(1, 8))
    return a / ln_high, (a + b**8 / (16 * 15 * (1-b))) / ln


def check_labels():
    # F4 multiplication by u on each pair, u^2 = u + 1.
    def move(x):
        a = x & 0x55
        b = (x >> 1) & 0x55
        return b | ((a ^ b) << 1)
    triples = {frozenset([x, move(x), move(move(x))]) for x in range(1, 256)}
    assert len(triples) == 85
    assert set().union(*triples) == set(range(1, 256))
    for tri in triples:
        x, y, z = tri
        assert x ^ y == z
    # Conditional on the source's directed beta bracket. The odd-majority
    # bisection and operator lower bound are not checked here.
    lo, hi = F("0.99999747149173637035"), F("0.99999747149173637036")
    intervals = []
    for beta in (lo, hi):
        eps = F(255, 256) * (1 - beta)
        fixed = 1 - eps / (1 + (F(4, 3) - F(256, 255)) * eps)
        a, b = entropy_deficit(1 - eps)
        c, d = entropy_deficit(fixed)
        intervals.append((a, b, c, d))
    # Deficits decrease with beta, so take opposing endpoints.
    low = intervals[1][0] - intervals[0][3]
    high = intervals[0][1] - intervals[1][2]
    assert F("6.0293671e-12") < low <= high < F("6.0293674e-12")
    print("85 triples partition the 255 nonzero errors")
    print("Extra bits per row, using supplied signal bracket, in (6.0293671, 6.0293674) x 10^-12")


if __name__ == "__main__":
    check_three_cells()
    check_graphs()
    check_packing()
    check_labels()
    print("All exact checks passed.")
