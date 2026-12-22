"""Finite checks of the minimum-cover bound. Run with python3 -B verify.py."""
from collections import Counter
from functools import reduce
from itertools import combinations, product
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Run without -O so assertions are enabled.")
sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "inevitability"))
from paired import stars  # Same incidence rows as inevitability/binary.py.


def parity_kernel(step):
    checks = [sum(1 << j for j in row) for row in stars(step)]
    return {x for x in range(1 << 15)
            if all(bin(x & m).count("1") % 2 == 0 for m in checks)}


def cuts(n, edges):
    # Only differences on edges are required. Vertex 0 can be fixed by translation.
    return {sum((bits[i] ^ bits[j]) << p for p, (i, j) in enumerate(edges))
            for tail in product(range(2), repeat=n - 1) for bits in [(0,) + tail]}


def reports(rows, n):
    return Counter(sum(((x >> j) & 1) << b for b, x in enumerate(rows))
                   for j in range(n))


def check(name, words, n, expected):
    """W has n coordinates. Exhaust all ordered tuples through the first cover."""
    full = (1 << n) - 1
    assert 0 in words and all(a ^ b in words for a, b in product(words, repeat=2))
    missed = n  # Empty tuple
    for k in range(1, expected[0] + 1):
        previous, missed = missed, n
        profiles = Counter()
        for rows in product(words, repeat=k):
            missing = full ^ reduce(int.__or__, rows)
            if missing:
                missed = min(missed, bin(missing).count("1"))
                continue
            missed = 0
            hist = reports(rows, n)
            assert set(hist) == set(range(1, 1 << k))
            assert min(hist.values()) >= previous > 0
            profiles[tuple(sorted(hist.values()))] += 1
        if profiles:
            assert (k, sum(profiles.values())) == expected
            print(f"{name}: |W|={n}, markings={len(words)}, d={k}, "
                  f"minimum missed at d-1={previous}")
            for profile, count in sorted(profiles.items()):
                print(f"  {count} ordered covers with sorted multiplicities {profile}")
            return
    raise AssertionError(f"No cover found for {name}")


def anchors():
    # A K4 uses four distinct colors, so fix its labels to 0,1,2,3 by symmetry.
    # x,y,z each miss just their corresponding anchor. No edges join x,y,z.
    for k, drop, expected in [(2, False, (1, 1)), (3, False, (125, 73)),
                              (2, True, (2, 1))]:
        edges = [(i, a) for i in range(3) for a in range(4) if i != a
                 and not (drop and (i, a) == (0, 1))]
        valid = [t for t in product(range(1 << k), repeat=3)
                 if all(t[i] != a for i, a in edges)]
        distinct = sum(len(set(t)) == 3 for t in valid)
        assert (len(valid), distinct) == expected
        print(f"K4 fixed, k={k}, drop xb={drop}: "
              f"{distinct}/{len(valid)} assignments have x,y,z all distinct")


def cutoff():
    # K_c with t pairs at a common C. Identifying all pairs gives K_(c+t).
    for c in range(3, 10):
        for t in range(1, 19):
            edges = set(combinations(range(c), 2))
            project = list(range(c))
            colors = list(range(c))
            for i in range(t):
                x, y = c + 2*i, c + 2*i + 1
                project.extend([c+i, c+i])
                colors.extend([0, 1])
                edges.update((x, a) for a in range(1, c))
                edges.update([(y, 0), (y, 2)])
                edges.update((x, c + 2*j + 1) for j in range(i))
            assert all(colors[u] != colors[v] for u, v in edges)
            q = c+t
            assert len(edges) == q*(q-1)//2+t
            assert {tuple(sorted((project[u], project[v]))) for u, v in edges} == (
                set(combinations(range(q), 2)))
    print("126 sharp constructions, c=3..9, t=1..18: proper, quotient K_(c+t), edge count exact")
    for k in [2, 3]:
        choices = [(x, y) for x, y in product(range(2**k), repeat=2)
                   if x not in (1, 2, 3) and y not in (0, 2)]
        same = [p for p in choices if p[0] == p[1]]
        assert len(same) == 2**k - 4
        print(f"Six positions with anchors fixed, k={k}: {len(same)}/{len(choices)} avoid the third")


if __name__ == "__main__":
    check("Prism", parity_kernel(1), 15, (2, 30))
    check("Petersen", parity_kernel(2), 15, (3, 28560))
    for name, n, expected in [("C4", 4, (1, 1)), ("C5", 5, (2, 60)),
                              ("K3", 3, (2, 6)), ("K4", 4, (2, 6))]:
        edges = ([(i, (i+1) % n) for i in range(n)] if name[0] == "C"
                 else list(combinations(range(n), 2)))
        check(name, cuts(n, edges), len(edges), expected)
    # On a path, one alternating bit suffices. Two cuts can still use all reports.
    path = cuts(4, [(0, 1), (1, 2), (2, 3)])
    assert {0b101, 0b110, 0b111} <= path
    assert reports((0b101, 0b110), 3) == {1: 1, 2: 1, 3: 1}
    print("P4: reports 01,10,11 occur together even though d=1.")
    anchors()
    cutoff()
