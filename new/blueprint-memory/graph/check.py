"""Small exact checks on the two supplied checkpoint shapes. No history search."""
from fractions import Fraction
from itertools import combinations, product
import json
from pathlib import Path
import sys


def square():
    # Given a=0, ask k=0. Each cell lists the number of witnesses, all zero weight.
    force = {(True, False): "Is", (False, True): "Isnt",
             (True, True): "Both", (False, False): "Neither"}
    rows = []
    for t in range(3):
        counts = ((t, 2-t), (2-t, t))
        yes, no = counts[0]
        rows.append(dict(count=counts, mass=((0, 0), (0, 0)),
                         parity=[yes % 2, no % 2], force=force[yes > 0, no > 0]))
    assert [r["force"] for r in rows] == ["Isnt", "Both", "Is"]
    assert rows[0]["parity"] == rows[2]["parity"] == [0, 0]

    # New experiment, one witness per cell. Given a=k ask a=0.
    ratios = []
    for t in range(5):
        w = ((t, 4-t), (4-t, t))
        total = w[0][0] + w[1][1]
        ratio = str(Fraction(w[0][0], total)) if total else None
        ratios.append(dict(mass=w, yes=w[0][0], no=w[1][1], ratio=ratio))
    assert [r["ratio"] for r in ratios] == [None] + ["1/2"] * 4
    return dict(zero_weight=rows, diagonal_condition=ratios)


A = range(4)
I = tuple(tuple(int(i == j) for i in A) for j in A)
HIGH, LOW = (0, 0, 1, 1), (0, 1, 0, 1)
BITS = HIGH, LOW
CUTS = tuple(tuple(int(i <= j) for i in A) for j in range(3))


def answer(gate, x):
    # x contains stop-one entries. Stop zero follows from row sums.
    return sum(gate[i] * x[i] for i in A)


def rank(rows):
    # On sum(dx)=0 only three coordinates are free.
    basis = {}
    for r in rows:
        v = [Fraction(a-r[3]) for a in r[:3]]
        for i in range(3):
            if v[i]:
                if i not in basis:
                    basis[i] = [z / v[i] for z in v]
                    break
                v = [z - v[i]*b for z, b in zip(v, basis[i])]
    return len(basis)


def subsets(menu):
    return [s for n in range(len(menu)+1) for s in combinations(menu, n)]


def partitions():
    # Canonical labels in order of first occurrence.
    for p in product(A, repeat=4):
        if list(dict.fromkeys(p)) == list(range(max(p)+1)):
            yield p, tuple(tuple(int(x == c) for x in p) for c in range(max(p)+1))


def census():
    parts = list(partitions())
    separate = subsets([(0,) + b for b in product((0, 1), repeat=3) if any(b)])
    samples = [x for x in product((1, 2, 3), repeat=4) if sum(x) == 8]
    assert (len(parts), len(separate), len(samples)) == (15, 128, 19)
    # For row sum 4, read each event directly on both stops.
    events = list(product((0, 1), repeat=8))
    values = [[sum(e[2*i]*(4-x[i]) + e[2*i+1]*x[i] for i in A)
               for x in samples] for e in events]
    totals = {}
    for name, menus in (("joint", parts), ("separate", [(None, s) for s in separate])):
        passed = 0
        for p, gates in menus:
            obs = [tuple(answer(g, x) for g in gates) for x in samples]
            n, base = len(set(obs)), rank(gates)
            for e, results in zip(events, values):
                d = tuple(e[2*i+1]-e[2*i] for i in A)
                known = len(set(zip(obs, results))) == n
                assert known == (rank(gates+(d,)) == base)
                if p is not None:
                    assert known == all(p[i] != p[j] or d[i] == d[j]
                                        for i, j in combinations(A, 2))
                passed += known
        totals[name] = dict(menus=len(menus), events=len(events), determined=passed,
                            ambiguous=len(menus)*len(events)-passed)
    return dict(row_sum=4, stop_one=samples, census=totals)


def costs(samples):
    menus = dict(binary=[(0,) + b for b in product((0, 1), repeat=3) if any(b)],
                 singleton=I, threshold=CUTS, two_bits=BITS)
    # These are contrast rows. Include the inferred stop-zero cells in the table norm.
    table_rows = I + tuple(tuple(-v for v in row) for row in I)
    targets = dict(weighted=(tuple(A),), separate_bits=BITS, table=table_rows, one_cell=I[:1])
    # Pairwise changes, including inferred bins from both stops.
    differences = [tuple(a-b for a, b in zip(x, y)) for x, y in combinations(samples, 2)]
    table, stability = {}, {}
    for name, target in targets.items():
        def sufficient(g):
            return rank(g+target) == rank(g)
        row = dict(scalar=rank(target),
                   labels=min(len(g) for _, g in partitions() if sufficient(g)))
        for family, menu in menus.items():
            row[family] = min((len(g) for g in subsets(menu) if sufficient(g)), default=None)
        table[name] = row
        diameter = max(sum(abs(t[i]-t[j]) for t in target) for i, j in combinations(A, 2))
        sharp = Fraction(diameter, 4)
        for _, gates in partitions():
            ratios = []
            invisible = False
            for change in differences:
                output = sum(abs(answer(t, change)) for t in target)
                bins = 2 * sum(abs(answer(g, change)) for g in gates)
                if bins:
                    ratios.append(Fraction(output, bins))
                elif output:
                    invisible = True
            assert invisible == (not sufficient(gates))
            if not invisible:
                assert max(ratios, default=0) == sharp
        stability[name] = str(sharp)
    assert [list(t.values()) for t in table.values()] == [
        [1, 4, 2, 3, 3, 2], [2, 4, 2, 3, 3, 2],
        [3, 4, 3, 3, 3, None], [1, 2, 1, 1, 1, None]]

    plus, minus = (3, 1, 1, 3), (1, 3, 3, 1)
    assert all(answer(g, plus) == answer(g, minus) == 4 for g in BITS)
    assert answer(I[0], plus) != answer(I[0], minus)
    return dict(minima=table, collision=[plus, minus], sharp_when_sufficient=stability)


def discrete():
    # Each possible x is a row of I. Threshold j reads 1 iff i <= j.
    def outcome(j, i):
        return answer(CUTS[j], I[i])

    def trees(states):
        if len(states) == 1:
            yield 0, states[0]
            return
        for j in range(3):
            yes = [i for i in states if outcome(j, i)]
            no = [i for i in states if not outcome(j, i)]
            if yes and no:
                for h, left in trees(yes):
                    for k, right in trees(no):
                        yield 1 + max(h, k), dict(cut=j, yes=left, no=right)

    options = list(trees(A))
    best, tree = min(options, key=lambda t: t[0])
    fixed = [s for s in subsets(range(3)) if
             len({tuple(outcome(j, i) for j in s) for i in A}) == 4]
    assert fixed == [(0, 1, 2)] and sorted(h for h, _ in options) == [2, 3, 3, 3, 3]
    for _, root in options:
        for i in A:
            node = root
            while isinstance(node, dict):
                node = node["yes" if outcome(node["cut"], i) else "no"]
            assert node == i
    return dict(row_sum=1, stop_one=I, thresholds=CUTS, fixed=fixed,
                tree_depths=[h for h, _ in options], adaptive=best, tree=tree)


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Run with assertions enabled")
    records = census()
    result = dict(K22=square(), K42=dict(**records, **costs(records["stop_one"]), promise=discrete()))
    data = json.dumps(result, indent=2, sort_keys=True) + "\n"
    if sys.argv[1:] == ["--emit"]:
        sys.stdout.write(data)
    elif len(sys.argv) != 1:
        raise SystemExit("usage: python3 -B check.py [--emit]")
    elif data != Path(__file__).with_name("records.json").read_text():
        raise SystemExit("records.json differs. Recompute with --emit to inspect.")
    else:
        print("K2,2 and K4,2 verified. 36,608 event/menu tests, 5 threshold trees.")
