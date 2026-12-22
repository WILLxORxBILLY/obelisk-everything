#!/usr/bin/env python3
"""Check diagrams and the three-helper obstruction. Standard library, Python 3.8+.

The independent small-graph check uses truth assignments and actual edge sets.
It does not use the witness-column search. The local edge list alone is
imported from that search. See Computation.md for diagram links and the proof.
"""
from itertools import combinations, permutations, product
from pathlib import Path
from runpy import run_path

F, T, B = COLORS = (0, 1, 2)
BITS = F, T
PINS = dict(zip("FTB", COLORS))
SOURCE = Path(__file__).resolve().parents[1] / "forcing/computation/search.py"


def edges(pairs):
    if isinstance(pairs, str):
        pairs = pairs.split()
    return frozenset("".join(sorted(e)) for e in pairs)


def rename(graph, before, after):
    table = str.maketrans(before, after)
    return edges(e.translate(table) for e in graph)


FRAME = edges("FT FB TB")
FIXED = FRAME | edges("Bx By Bz")
# Doerner, unwrapped OR, N=B. Complete the common reference triangle.
DOERNER = FIXED | edges("Fa Tb ab ax bx bz bc cz cy")
# Carnegie Mellon, Theorem 11.8. l,r are the unlabeled vertices, p,q=d1,d2,
# u,v=s1,s2, a=x AND y. The additional final SAT acceptance edge is excluded.
CMU = FIXED | edges("Tl xl lp Fp pa Tr yr rq Fq qa xu yv uv ua va Ba az")
# Güngör, Figure 7. a,b,c are the white vertices from left to right.
SINGLE = edges("Fa ax ab xb xz bc zc zy cy")
NAND = {(0,0,1), (0,1,1), (1,0,1), (1,1,0)}
OR = {(0,0,0), (0,1,1), (1,0,1), (1,1,1)}


def extensions(graph, fixed, hidden):
    for values in product(COLORS, repeat=len(hidden)):
        coloring = dict(fixed, **dict(zip(hidden, values)))
        if all(coloring[u] != coloring[v] for u, v in graph):
            yield tuple(coloring[v] for v in hidden)


def check_framed(name, graph, hidden, target):
    assert set("".join(graph)) == set("FTBxyz" + hidden)
    rows = list(extensions(graph, PINS, "xyz" + hidden))
    assert {row[:3] for row in rows} == target
    counts = [sum(row[:2] == xy for row in rows) for xy in product(BITS, repeat=2)]
    print(f"{name} | {len(hidden)} private | {len(graph)} edges | extensions {counts}")
    return rows


def check_diagrams():
    local = run_path(str(SOURCE))
    assert edges(local["GUARDS"]) | FRAME == FIXED
    gate = FIXED | edges(local["EXPECTED"])
    dual = rename(DOERNER, "FTabcz", "TFcbda")
    assert dual == edges(e for e in gate if "z" not in e)
    assert dual | edges("Bz az") == gate
    print("Doerner OR after Boolean duality and one complement = local NAND, all 17 edges.")
    check_framed("Doerner OR", DOERNER, "abc", OR)
    check_framed("CMU NAND", CMU, "alrpquv", NAND)
    rows = check_framed("Obelisk NAND", gate, "abcd", NAND)
    assert len(rows) == 4
    # A coloring of a graph minus one edge witnesses failure for any
    # subgraph missing that edge. Input terminals and output stay Boolean.
    print("Wrong xyz | abcd after deleting one edge, in F,T,B notation")
    for edge in sorted(gate - FIXED):
        bad = next(row for row in extensions(gate - {edge}, PINS, "xyzabcd")
                   if row[:3] not in NAND)
        assert set(bad[:3]) <= set(BITS)
        word = "".join("FTB"[n] for n in bad)
        print(f"  {edge}   {word[:3]} | {word[3:]}")
    single = list(extensions(SINGLE, {"F": F}, "xyzabc"))
    for x, y in product(COLORS, repeat=2):
        outputs = {r[2] for r in single if r[:2] == (x, y)}
        assert outputs and {bool(z) for z in outputs} == {not (x and y)}
        if (x, y) == (T, F):
            assert outputs == {B}
    print("Güngör Fig. 7 works on all 9 input color pairs with 2 true colors.")
    print("With x=T, y=F it forces z=B, which violates the Obelisk guard.")


def graph_masks(k):
    """Bit i corresponds to the graph including precisely the edges in i.

    Every edge touching a helper is optional. For each row, OR over hidden
    assignments. Each assignment accepts just the subsets of edges that join
    unequal colors. Precompute the mask for omitting each individual edge.
    """
    hidden = "abc"[:k]
    pairs = [u + v for u, v in combinations("FTBxyz" + hidden, 2) if v in hidden]
    count = 1 << len(pairs)
    all_graphs = (1 << count) - 1
    # Runs of 2**i ones alternating with 2**i zeros from the low end.
    absent = [all_graphs // ((1 << (1 << i)) + 1) for i in range(len(pairs))]
    accepted = {}
    for row in product(BITS, repeat=3):
        ok = 0
        for tail in product(COLORS, repeat=k):
            colors = dict(zip("FTBxyz" + hidden, COLORS + row + tail))
            possible = all_graphs
            for (u, v), mask in zip(pairs, absent):
                if colors[u] == colors[v]:
                    possible &= mask
            ok |= possible
        accepted[row] = ok
    return pairs, count, all_graphs, accepted


def count_set_bits(x):
    return bin(x).count("1")


def check_obstruction():
    print("Full labeled edge subsets with frame and Boolean guards fixed")
    total = 0
    for k in range(4):
        pairs, count, all_graphs, rel = graph_masks(k)
        total += count
        candidates = rel[1,1,0] & rel[1,0,1] & rel[0,1,1] & ~rel[1,1,1]
        a, b, c = rel[1,0,0], rel[0,1,0], rel[0,0,1]
        two_or_more = (a & b) | (b & c) | (a & c)
        assert not candidates & ~two_or_more
        if k < 3:
            assert not candidates
        def exact(target):
            found = all_graphs
            for row, mask in rel.items():
                found &= mask if row in target else ~mask
            return found
        assert not exact(NAND)
        ors = exact(OR)
        print(f"  k={k} | {count:,} graphs | {count_set_bits(candidates)} satisfy premise"
              f" | 0 violate conclusion | {count_set_bits(ors)} exact OR | 0 exact NAND")
        if k < 3:
            assert not ors
        else:
            copies = {rename(DOERNER, "xyabc", inputs + "".join(helpers))
                      for inputs in ("xy", "yx") for helpers in permutations("abc")}
            actual = set()
            while ors:
                bit = ors & -ors
                index = bit.bit_length() - 1
                actual.add(FIXED | edges(p for i, p in enumerate(pairs) if index >> i & 1))
                ors ^= bit
            assert actual == copies and len(copies) == 12
    print(f"Checked {total:,} graphs. All 12 labeled minimum ORs are relabelings of Doerner.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Please enable assertions.")
    check_diagrams()
    check_obstruction()
