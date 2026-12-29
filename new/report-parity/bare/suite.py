"""Recompute comparisons.tsv and the binary perturbation checks in SUITE.md."""
from itertools import product
from pathlib import Path
import sys


def state(n, meaning, sign, first, made):
    return meaning, sign, first if n == 14 else None, made if n >= 8 else None


def leaf(n, i):
    return state(n, i, 0, i, False)


def fire(n, s, t):
    i, j = s[0], t[0]
    assert i != j
    return state(n, 3 - i - j, s[1] ^ t[1] ^ int(i == (j + 1) % 3), s[2], True)


def cells(states):
    return [(s, t) for s, t in product(states, repeat=2) if s[0] != t[0]]


def node(a, b):
    return "[" + a + "," + b + "]"


def size(a):
    return a.count("[")


def depth(a):
    d = peak = 0
    for ch in a:
        d += (ch == "[") - (ch == "]")
        peak = max(peak, d)
    return peak


def representatives(n):
    # Breadth first by the number of firings. Break ties by discovery order.
    rep = {leaf(n, 0): "x", leaf(n, 1): "y"}
    for budget in range(1, n + 1):
        for s, t in cells(rep):
            if size(rep[s]) + size(rep[t]) + 1 == budget:
                rep.setdefault(fire(n, s, t), node(rep[s], rep[t]))
        if len(rep) == n:
            break
    assert len(rep) == n
    # These local inequalities certify minimality by induction on any term.
    for s, t in cells(rep):
        r = rep[fire(n, s, t)]
        assert size(r) <= 1 + size(rep[s]) + size(rep[t])
        assert depth(r) <= 1 + max(depth(rep[s]), depth(rep[t]))
    return rep


def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            pivot = row.bit_length()
            if pivot not in pivots:
                pivots[pivot] = row
                break
            row ^= pivots[pivot]
    return len(pivots)


def evaluate(n, op, text):
    """Reparse an actual TSV tree and evaluate its extra bit symbolically."""
    def parse(i):
        if text[i] in "xy":
            return (leaf(n, "xy".index(text[i])), 0), i + 1
        assert text[i] == "["
        s, i = parse(i + 1)
        assert text[i] == ","
        t, i = parse(i + 1)
        assert text[i] == "]"
        return op(s, t), i + 1

    value, end = parse(0)
    assert end == len(text)
    return value


def carry(op, rep, left):
    rows, mismatches = [], 0
    for c in rep:
        def turn(s):
            if s[0][0] == c[0]:
                return s
            return op((c, 0), s) if left else op(s, (c, 0))

        for s, t in cells(rep):
            u, v = (s, 0), (t, 0)
            p, a = turn(op(u, v))
            q, b = op(turn(u), turn(v))
            mismatches += (p != q)
            rows.append(a ^ b)
    return mismatches, rank(rows)


def forced(n):
    """Derive necessary equalities on a finite set of raw trees.

    The 14 tags only choose the trees to include. Start with NO identified
    terms. Each merge follows from a premise applied to reached terms.
    """
    basis = representatives(14)
    rows = [(basis[s], basis[t], node(basis[s], basis[t])) for s, t in cells(basis)]
    meaning = {"x": 0, "y": 1}
    for s, t in cells(basis):
        meaning[node(basis[s], basis[t])] = 3 - s[0] - t[0]
    assert len(meaning) == 132 and set(basis.values()) <= set(meaning)
    classes = {term: term for term in meaning}

    def merge(x, y):
        assert meaning[x] == meaning[y]
        a, b = classes[x], classes[y]
        if a != b:
            for word in classes:
                if classes[word] == b:
                    classes[word] = a

    sizes = [len(classes)]
    while True:
        old = classes.copy()
        table, seconds = {}, {}
        for a, b, d in rows:
            x, y, z = old[a], old[b], old[d]
            merge(table.setdefault((x, y), z), z)  # congruence
            if n == 6:
                merge(seconds.setdefault((x, z), y), y)  # KeepsSecond
        for actor in basis.values():
            c = old[actor]
            for left in ([False, True] if n == 8 else [False]):
                def turn(x):
                    if meaning[x] == meaning[c]:
                        return x
                    return table.get((c, x) if left else (x, c))

                for (x, y), z in table.items():
                    a = turn(z)
                    b = table.get((turn(x), turn(y)))
                    if a is not None and b is not None:
                        merge(a, b)
        if classes == old:
            break
        sizes.append(len(set(classes.values())))
    assert sizes[-1] == n
    return classes, sizes


def suite(name, n, count, lines, report):
    rep = representatives(n)
    active = cells(rep)
    free = [(s, t) for s, t in active if node(rep[s], rep[t]) != rep[fire(n, s, t)]]
    assert len(free) == len(active) - (n - 2) == count
    bits = {cell: 1 << i for i, cell in enumerate(free)}

    def op(x, y):
        s, a = x
        t, b = y
        return fire(n, s, t), a ^ b ^ bits.get((s, t), 0)

    for s, text in rep.items():
        assert evaluate(n, op, text) == (s, 0)
    classes, sizes = forced(n)
    tests = []
    for i, (s, t) in enumerate(free, 1):
        a = node(rep[s], rep[t])
        b = rep[fire(n, s, t)]
        p, u = evaluate(n, op, a)
        q, v = evaluate(n, op, b)
        assert p == q and u == 1 << (i - 1) and v == 0
        assert classes[a] == classes[b]
        tests.append((a, b))
        fields = (name, i, a, b, size(a), size(b), depth(a), depth(b))
        lines.append("\t".join(map(str, fields)))

    # Check the promises needed in each suite.
    if n == 6:
        for s in rep:
            partners = [t for t in rep if s[0] != t[0]]
            assert len({fire(n, s, t) for t in partners}) == len(partners)
            assert len({fire(n, t, s) for t in partners}) == len(partners)
    assert all(fire(n, s, t) != fire(n, t, s) for s, t in active)
    right_errors, right_rank = carry(op, rep, False)
    left_errors, _ = carry(op, rep, True)
    assert right_errors == 0 and right_rank == count
    assert (left_errors == 0) == (n != 14)

    # A doubled reading in the second slot doubles every possible output
    # of another meaning. Another such step reaches its own meaning as well.
    made = {fire(n, s, t) for s, t in active}
    for t in made:
        assert {fire(n, s, t) for s in rep if s[0] != t[0]} == {
            s for s in made if s[0] != t[0]}
    assert len(made) == (n if n == 6 else n - 2)
    if n != 6:
        def last(x, y):
            s, t = x[0], y[0]
            return fire(n, s, t), bits.get((s, t), 0)

        assert carry(last, rep, False) == (0, count)
    else:
        for s, t in active:
            u = fire(n, s, t)
            assert fire(n, t, u) == s and fire(n, u, s) == t

    width = max(size(w) for pair in tests for w in pair)
    height = max(depth(w) for pair in tests for w in pair)
    report.append(f"{name}  states {n}, active cells {len(active)}, defining {n-2}, probes {count}")
    report.append("forced class counts  " + " -> ".join(map(str, sizes)))
    report.append("representatives  " + " ".join(rep.values()))
    report.append(f"max firings {width}, max depth {height} per tree")
    costs = [size(a) + size(b) for a, b in tests]
    report.append(f"max firings {max(costs)} per pair, {sum(costs)} across suite")
    report.append(f"base carry failures R {right_errors}, L {left_errors} of {n*len(active)} each")
    report.append(f"additive bit  right defect rank {right_rank}, nonzero reached size {n+len(made)}")
    if n != 6:
        report.append(f"last product bit  right defect rank {count}, one split reached size {n+1}")


def main():
    lines = ["suite\ttest\tlhs\trhs\tfirings_lhs\tfirings_rhs\tdepth_lhs\tdepth_rhs"]
    report = []
    for args in (("keep_R", 6, 20), ("both", 8, 36), ("right", 14, 118)):
        suite(*args, lines, report)
    text = "\n".join(lines) + "\n"
    if sys.argv[1:] == ["--tsv"]:
        sys.stdout.write(text)
    else:
        assert len(sys.argv) == 1
        assert Path(__file__).with_name("comparisons.tsv").read_bytes() == text.encode()
        print("\n".join(report))
        print("comparisons.tsv verified", len(lines) - 1, "rows")


if __name__ == "__main__":
    main()
