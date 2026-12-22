#!/usr/bin/env python3
"""Minimum size of a NAND constraint using the v6 otherness relation.

Fix F,T,B as three distinct active charges and x,y,z as distinct Boolean
terminals adjacent to B. Allowed gadgets are conjunctions of unordered
otherness constraints, with the remaining vertices existentially quantified.
The four desired rows are FF→T, FT→T, TF→T, TT→F.

Completeness of the search
--------------------------
Choose one witness for each of the four correct rows of a working gadget.
Each vertex then has a column in {F,T,B}^4. Equal columns can be identified:
there is no edge between them, all four rows survive, and any erroneous row
after identification would also lift to one before it. Thus a smallest
gadget has distinct columns, including those of the reference triangle and
terminals. Inactive (neutral) charges cannot be incident with an otherness
edge. Isolated vertices can be discarded.

For each unordered choice of fresh columns, add EVERY edge whose endpoints
differ in all four rows. This preserves the chosen witnesses and can only
remove erroneous rows. Apart from the fixed edges in the frame and Boolean
guards, every compatible edge touches a fresh vertex. Check the maximal graph
for erroneous rows by exhaustive enumeration of all active assignments. This
search is for the ordinary existential relation, without requiring unique
witnesses. After finding the minimum, test uniqueness and edge deletion.

Run with Python 3.8+ using only the standard library.
"""

from itertools import combinations, product
from math import comb

F, T, B = range(3)
ACTIVE = (F, T, B)
BOOL = (F, T)
ROWS = tuple((x, y, F if x == y == T else T) for x, y in product(BOOL, repeat=2))
FIXED = ("F", "T", "B", "x", "y", "z")
COLUMNS = ((F,) * 4, (T,) * 4, (B,) * 4) + tuple(zip(*ROWS))
OPTIONS = tuple(w for w in product(ACTIVE, repeat=4) if w not in COLUMNS)
ALL = COLUMNS + OPTIONS
COMPATIBLE = {
    p: {q for q in ALL if all(u != v for u, v in zip(p, q))}
    for p in ALL
}
EXPECTED = frozenset("Ba za Fb xb ab Tc xc bc yd ad bd".split())
GUARDS = frozenset(("Bx", "By", "Bz"))


def mask(bits):
    return sum(1 << j for j, good in enumerate(bits) if good)


def edge_masks(k):
    """Each bit indexes an assignment of x,y,z and the k internal vertices."""
    assignments = [
        ACTIVE + terminals + internal
        for terminals in product(BOOL, repeat=3)
        for internal in product(ACTIVE, repeat=k)
    ]
    bad = mask(a[3:6] not in ROWS for a in assignments)
    edges = [
        (i, j, mask(a[i] != a[j] for a in assignments))
        for j in range(6, 6 + k)
        for i in range(j)
    ]
    return assignments, bad, edges


def search(k):
    assignments, bad, edges = edge_masks(k)
    full = (1 << len(assignments)) - 1
    names = FIXED + tuple("abcd"[:k])
    solutions = []
    checked = 0
    for xs in combinations(OPTIONS, k):
        checked += 1
        cols = COLUMNS + xs
        allowed = full
        for i, j, valid in edges:
            if cols[i] in COMPATIBLE[cols[j]]:
                allowed &= valid
        if allowed & bad:
            continue
        present = frozenset(
            names[i] + names[j] for i, j, _ in edges
            if cols[i] in COMPATIBLE[cols[j]]
        )
        witnesses = [a[3:] for j, a in enumerate(assignments) if allowed & (1 << j)]
        assert set(a[:3] for a in witnesses) == set(ROWS)
        solutions.append((present, witnesses))
    assert checked == comb(len(OPTIONS), k)
    print(f"{k} internal vertices, {checked:,} column sets, "
          f"{len(solutions)} successful maximal graphs")
    return solutions


def check_essential(edges):
    """Even if terminals may take B, deleting any edge admits a wrong row."""
    names = FIXED + tuple("abcd")
    endpoints = [(names.index(e[0]), names.index(e[1])) for e in sorted(edges)]
    necessary = set()
    for tail in product(ACTIVE, repeat=7):
        if tail[:3] in ROWS:
            continue
        a = ACTIVE + tail
        violations = [ij for ij in endpoints if a[ij[0]] == a[ij[1]]]
        assert violations
        if len(violations) == 1:
            necessary.add(violations[0])
    assert necessary == set(endpoints)


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    fixed_edges = {
        FIXED[i] + FIXED[j] for i, j in combinations(range(6), 2)
        if COLUMNS[i] in COMPATIBLE[COLUMNS[j]]
    }
    assert fixed_edges == {"FT", "FB", "TB"} | GUARDS
    for k in range(4):
        if search(k):
            raise AssertionError("Unexpected smaller NAND gadget")
    solutions = search(4)
    swapped = frozenset(s.translate(str.maketrans("xy", "yx")) for s in EXPECTED)
    assert len(solutions) == 2
    assert {s for s, _ in solutions} == {EXPECTED, swapped}
    for edges, rows in solutions:
        assert len(rows) == len(ROWS)
        check_essential(edges | GUARDS)
        print("Edges after fixing the frame and guards:", " ".join(sorted(edges)))
        print("x y z | a b c d")
        for row in rows:
            values = ["FTB"[q] for q in row]
            print(*values[:3], "|", *values[3:])
    print("Minimum: four internal vertices. Both solutions have unique extensions.")
    print("All eleven inner constraints and three Boolean guards are essential.")


if __name__ == "__main__":
    main()
