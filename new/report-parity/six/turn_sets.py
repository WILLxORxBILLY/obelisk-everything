"""Independent finite check of sets of directions carrying all active products.
For an elementary abelian central kernel, test one scalar component at a time.
See TRANSPORT.md for the group reduction. Only exact binary arithmetic is used.
"""
from collections import Counter
from itertools import combinations

V = range(16)
ALL = frozenset(range(1, 16))
SIX = frozenset((1, 2, 3, 4, 8, 12))
BASIS = (1, 2, 4, 8)
PAIRS = list(combinations(BASIS, 2))


def b(x, y):
    swap = ((x & 5) << 1) | ((x & 10) >> 1)
    return (swap & y).bit_count() % 2


def check(ok, detail):
    if not ok:
        raise ValueError(detail)


def scalar(cross, squares):
    # Normal ordered section. K is the alternating commutator, q the diagonal.
    def c(x, y):
        v = (x & y & squares).bit_count()
        for i, (a, d) in enumerate(PAIRS):
            if (cross >> i) & 1 and x & d and y & a:
                v += 1
        return v % 2
    table = [[c(x, y) for y in V] for x in V]
    q = [table[x][x] for x in V]
    k = [[table[x][y] ^ table[y][x] for y in V] for x in V]
    directions = set()
    for g in ALL:
        # For an active pair the return word is g x g, otherwise test g x = x g.
        literal = all((table[g][x] ^ table[g ^ x][g]) == 0 if b(g, x)
                      else table[g][x] == table[x][g] for x in V)
        formula = all(k[g][x] == b(g, x) * q[g] for x in V)
        check(literal == formula, (cross, squares, g))
        if literal:
            directions.add(g)
    if cross and len(directions) > 6:
        check(k == [[b(x, y) for y in V] for x in V], (cross, squares))
        check(len(directions) == 10, directions)
    if SIX <= directions and cross:
        check(directions == SIX, directions)
    return frozenset(directions)


def main():
    rows = [(bool(k), scalar(k, f)) for k in range(64) for f in V]
    print("1024 scalar square polynomials checked, 1008 with nonzero commutator.")
    print("Nonzero commutator scalar counts by number of carrying directions",
          dict(sorted(Counter(len(s) for nc, s in rows if nc).items())))
    check(sum(nc and SIX <= s for nc, s in rows) == 3, "six count")
    print("Exactly three noncommuting scalar choices carry the six named directions.")
    # A vector-valued cocycle carries a label iff every coordinate does.
    # Start with any one noncommuting coordinate, close under intersections.
    choices = set(s for _, s in rows)
    seen = {s for nc, s in rows if nc}
    todo = list(seen)
    while todo:
        x = todo.pop()
        for y in choices:
            z = x & y
            if z not in seen:
                seen.add(z)
                todo.append(z)
    print("Distinct sets in the noncommuting vector-valued case, by size",
          dict(sorted(Counter(map(len, seen)).items())))
    check({s for s in seen if SIX <= s} == {SIX}, "strict extension")
    check({len(s) for s in seen if len(s) > 6} == {10}, "large sets")
    print("PASS")


if __name__ == "__main__":
    main()
