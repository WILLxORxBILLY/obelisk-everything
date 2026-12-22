"""Bounded integer checks for the grouping results. Run with python3 verify.py."""
import re
from itertools import combinations, product
from pathlib import Path

HERE = Path(__file__).resolve().parent
UNITS = a, b, s, t = tuple(tuple(int(i == j) for i in range(4)) for j in range(4))
BAGS = tuple(product((-1, 0, 1), repeat=4))


def check_sources():
    def rhs(path, name):
        source = (HERE / path).read_text(encoding="utf8")
        match = re.search(r"^def " + name + r" \(.*?:=\s*([^\n]+)", source, re.M)
        assert match, (path, name)
        return "".join(match[1].split())

    for name in ("H", "flipPair", "dot_raw", "count"):
        new = "Orbit" if name == "H" else "CountFromContrast"
        old = "Copies" if name in ("H", "flipPair") else "Count"
        assert rhs(new + ".lean", name) == rhs("../reduction/" + old + ".lean", name), name
    print("Four definition bodies agree with reduction (whitespace ignored).")


def add(x, y):
    return tuple(i + j for i, j in zip(x, y))


def scale(n, x):
    return tuple(n * i for i in x)


def sub(x, y):
    return add(x, scale(-1, y))


def dot(x, y):
    return x[0]*y[0] + x[1]*y[1] + x[2]*y[2] + x[3]*y[3]


def H(x):
    i, j, k, l = x
    return -k-l, l-k, i+j, i-j


def flip(x):
    i, j, k, l = x
    return -j, i, -l, k


def swap(x):
    i, j, k, l = x
    return j, i, k, -l


def second(x):
    i, j, k, l = x
    return i, -j, l, k


def B(x, y):
    return dot(x, H(y))


def K(x, y):
    thin = (x[0] == y[0] == 0 or x[1] == y[1] == 0)
    return B(x, y) if thin else 2 * B(x, y)


def check_records():
    marks = {scale(n, u): scale(n, v) for n in (-1, 1)
             for u, v in zip(UNITS, ((1, 0), (0, 1), (1, 1), (1, -1)))}

    def hit(p, q):
        i, j = marks[p]
        return int(i != 0 and j != 0 and marks[q] in ((i, 0), (0, j)))

    def raw(p, q):
        return hit(p, q) - hit(q, p)

    for p, q in product(marks, repeat=2):
        r, u = scale(-1, p), scale(-1, q)
        assert swap(second(swap(second(p)))) == r
        assert hit(p, q) == hit(swap(p), swap(q)) == hit(second(p), second(q))
        assert raw(p, q) - raw(r, q) == B(p, q) == K(p, q)
        assert raw(p, q) - raw(r, q) - raw(p, u) + raw(r, u) == 2 * B(p, q)
    print("64 signed record pairs agree on incidence contrast, B and K.")


def determinant(matrix):
    if not matrix:
        return 1
    return sum((-1)**j * v * determinant([r[:j] + r[j+1:] for r in matrix[1:]])
               for j, v in enumerate(matrix[0]) if v)


def check_silence():
    # Six independent entries of a skew integer matrix, in upper triangle order.
    pairs = tuple(combinations(range(4), 2))
    silences = ((a, b), (s, t), (sub(s, t), a), (s, sub(a, b)), (t, add(a, b)))
    assert all(B(x, y) == 0 for x, y in silences)
    rows = [[x[i]*y[j] - x[j]*y[i] for i, j in pairs] for x, y in silences]
    minors = tuple((-1)**j * determinant([r[:j] + r[j+1:] for r in rows])
                   for j in range(6))
    upper = tuple(B(UNITS[i], UNITS[j]) for i, j in pairs)
    assert 1 in map(abs, minors) and minors in (upper, scale(-1, upper))
    assert all(sum(i*j for i, j in zip(row, minors)) == 0 for row in rows)
    print("Five silences have rank 5. Signed maximal minors:", minors)


def response(z, v):
    return dot(z, v), dot(H(z), v)


def count(z, v):
    i, j = response(flip(z), v)
    return 2*i*i + j*j


def check_bags():
    probes = (add(a, b), sub(a, b), add(add(a, b), s), add(add(a, b), t))
    assert len({tuple(K(x, p) for p in probes) for x in BAGS}) == len(BAGS)
    assert (K(a, a), K(b, a), K(s, a), K(add(a, s), a), K(add(b, s), a)) == (0, 0, 1, 1, 2)
    assert count(a, s) == 1
    for x, y in product(BAGS, repeat=2):
        assert H(H(x)) == scale(-2, x)
        assert (K(x, y) > 0) == (B(x, y) > 0)
        assert (K(x, y) == 0) == (B(x, y) == 0)
        for form in (B, K):
            v = form(x, y)
            assert v == -form(y, x) == form(swap(x), swap(y)) == form(second(x), second(y))
            assert v == form(add(x, y), y) == form(x, add(x, y))
            for m, n in product((-2, 0, 1, 3), repeat=2):
                assert form(scale(m, x), scale(n, y)) == m*n*v
        i, j = response(flip(x), y)
        k, l = response(flip(x), H(y))
        assert (k, l) == (-j, 2*i)
        c = count(x, y)
        assert 0 <= c == i*l - j*k
        assert count(x, H(y)) == 2*c and count(x, add(x, y)) == c
        assert count(x, scale(-3, y)) == 9*c
        total = c + count(flip(x), y)
        assert total == 2*dot(x, x)*dot(y, y)
        assert (total > 0) == (any(x) and any(y))
    print("6,561 bag pairs checked. Fixed-probe collision gives 1 vs 2.")
    labels = UNITS + ((1, 1, 1, 1),)
    for z, x, y in product(labels, BAGS, BAGS):
        lhs = count(z, add(x, y)) + count(z, sub(x, y))
        assert lhs == 2*(count(z, x) + count(z, y))
        first = count(z, add(z, H(x)))
        assert lhs == first + count(z, H(y)) == first + count(z, add(z, H(y)))
    print("Both bracket conventions agree on 32,805 label and bag triples.")


def check_colors():
    src = (HERE / "Colors.lean").read_text(encoding="utf8")
    rows = [tuple(map(int, r.split(","))) for r in re.findall(r"#v\[([0-7,\s]+)\]", src)]
    assert len(rows) == 16 and all(len(r) == 16 for r in rows)
    inputs = range(16)
    assert len(set(rows)) == 16
    lines = {tuple(sorted((i, j, i ^ j))) for i, j in combinations(range(1, 16), 2)}
    assert len(lines) == 35
    for color in range(1, 8):
        points = [x for line in lines if rows[line[0]][line[1]] == color for x in line]
        assert sorted(points) == list(range(1, 16))
    tables = set()
    for p, row in enumerate(rows):
        assert row[0] == row[p] == 0
        assert set(row) == (set(range(8)) if p else {0})
        table = {}
        for i, j in product(inputs, repeat=2):
            assert row[i] == rows[i][p] == row[i ^ p]
            equal = row[i] == row[j]
            assert equal == (not p or i == j or i == j ^ p) == (row[i ^ j] == 0)
            if equal:
                assert all(row[i ^ x] == row[j ^ x] for x in inputs)
            assert table.setdefault((row[i], row[j]), row[i ^ j]) == row[i ^ j]
        if p:
            assert len(table) == 64
            tables.add(tuple(sorted(table.items())))
    for p, i, j, k, pair, triple in ((1, 2, 4, 6, 3, 0), (8, 4, 2, 5, 5, 7)):
        row = rows[p]
        assert (row[i], row[j], row[k]) == (1, 2, 3)
        assert (row[i ^ j], row[i ^ j ^ k]) == (pair, triple)
    print(f"4,096 probe and input pairs, {len(tables)} distinct local laws. "
          "Pair outputs 3 vs 5, triple outputs 0 vs 7.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O to enable assertions.")
    check_sources()
    check_records()
    check_silence()
    check_bags()
    check_colors()
