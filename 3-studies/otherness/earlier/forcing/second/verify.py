#!/usr/bin/env python3
"""Replay the finite examples, derive all products from composable endpoints,
and compare independent set, SQLite, bit and matrix calculations. Python 3.8+.
"""
from collections import Counter, defaultdict
from itertools import combinations, permutations, product
from pathlib import Path
import sqlite3

LABELS = "IOD"
EMPTY = frozenset()


def relation(p, q):
    if p == q:
        return "I"
    return "O" if p & q else "D"


def delta(r, s):
    return frozenset(t for t in LABELS if (t == r) != (t == s))


def code(x):
    return "".join("1" if k in x else "0" for k in LABELS)


def profile_checks():
    # Every possible outside result can follow overlap, overlap.
    a, b = map(frozenset, ("ab", "bc"))
    ends = list(map(frozenset, ("ab", "ac", "cd")))
    assert relation(a, b) == "O" and all(relation(b, t) == "O" for t in ends)
    assert {relation(a, t) for t in ends} == set(LABELS)
    # Additional ports do not add any profiles.
    for n in range(4, 11):
        pairs = [frozenset(pair) for pair in combinations(range(n), 2)]
        for ref in pairs:
            assert {relation(ref, x) for x in pairs} == set(LABELS)
    print("First comparison: O followed by O admits I, O or D.")


def build():
    # Infer the multiplication table without specifying an XOR operation.
    changes = {delta(i, j) for i, j in product(LABELS, repeat=2)}
    out = defaultdict(set)
    count = Counter()
    for i, j, k in product(LABELS, repeat=3):
        xy = delta(i, j), delta(j, k)
        out[xy].add(delta(i, k))
        count[xy] += 1
    assert len(changes) == 4 and set(out) == set(product(changes, repeat=2))
    assert all(len(v) == 1 for v in out.values())
    table = {k: next(iter(v)) for k, v in out.items()}
    assert all(z == x ^ y for (x, y), z in table.items())
    print("27 chains yield 16 ordered products with one output each.")
    print("Chains per product:", dict(sorted(Counter(count.values()).items())))
    with sqlite3.connect(":memory:") as db:
        rows = db.execute(Path(__file__).with_name("fusion.sql").read_text()).fetchall()
    expected = {(code(x), code(y), code(z), int(len(x & y) == 1), count[x, y])
                for (x, y), z in table.items()}
    assert set(rows) == expected and len(rows) == 16
    print("SQL joins match the set calculation, including witness multiplicities.")
    for a, b, c in product(changes, repeat=3):
        assert table[table[a,b],c] == table[a,table[b,c]]
    return changes, table


def binary(changes, table):
    for names in permutations(changes - {EMPTY}):
        enc = dict(zip((EMPTY,) + names, ((0,0), (0,1), (1,0), (1,1))))
        for (x, y), z in table.items():
            a, b = enc[x]
            c, d = enc[y]
            assert enc[z] == (a ^ c, b ^ d)
            assert (len(x & y) == 1) == ((a & d) ^ (b & c))
            assert bool(x) == ((a & b) ^ a ^ b)
    print("All six active labelings agree with v6 add, chiB and qCone.")
    accepted = []
    order = (EMPTY, delta("I","O"), delta("O","D"), delta("D","I"))
    for bits in product((0, 1), repeat=4):
        q = dict(zip(order, bits))
        if all(q[z] == (q[x] ^ q[y] ^ (len(x & y) == 1))
               for (x,y), z in table.items()):
            accepted.append(bits)
    assert len(accepted) == 4
    assert [b for b in accepted if b[1] == b[2] == b[3]] == [(0,1,1,1)]
    print("Refinements on (0,X,Z,XZ):", accepted)
    print("Only (0,1,1,1) gives all active changes equal values.")


def matrices(table):
    # Every entry and intermediate value is a Gaussian integer of small norm.
    def mm(A,B):
        a,b,c,d = A
        e,f,g,h = B
        return (a*e+b*g, a*f+b*h, c*e+d*g, c*f+d*h)

    def neg(A):
        return tuple(-i for i in A)

    lifts = {EMPTY: (1,0,0,1), delta("I","O"): (0,1j,1j,0),
             delta("O","D"): (1j,0,0,-1j), delta("D","I"): (0,1,-1,0)}
    assert len(set(lifts.values()) | {neg(m) for m in lifts.values()}) == 8
    for (x,y), z in table.items():
        a, b = lifts[x], lifts[y]
        f = (("I" in x and "I" in y) ^ ("D" in x and "D" in y)
             ^ ("D" in x and "I" in y))
        assert mm(a,b) == (neg(lifts[z]) if f else lifts[z])
        assert (mm(a,b) == neg(mm(b,a))) == (len(x & y) == 1)
        assert mm(a,a) == (neg(lifts[EMPTY]) if x else lifts[EMPTY])
    print("Matrix lift: 8 signed elements, all products, squares and commutation signs verified.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    profile_checks()
    universe, products = build()
    binary(universe, products)
    matrices(products)
