"""Exact checks of two population models. Run with python3 -B check.py."""

from collections import Counter
from fractions import Fraction as F
from itertools import product


a, b = F(1, 2), F(3, 4)
corners = {"A": (a, a), "B": (b, b), "C": (a, b), "I": (b, a)}
by_pair = {v: k for k, v in corners.items()}
half = F(1, 2)
directions = [(F(1), F(0), F(0)), (F(0), F(1), F(0)),
              (F(0), F(0), F(1)), (F(2, 3), F(-2, 3), F(1, 3))]
gain = (b - a)**2 / 12
base = half - (a*a + a*b + b*b) / 18


def require(ok, reason):
    if not ok:
        raise AssertionError(reason)


def other(u, v):
    return ((1 + u) * (1 - v) + (1 - u) * (1 + v)) / 4


def local(label, direction):
    x, y = corners[label]
    require(sum(z*z for z in direction) == 1, "unphysical direction")
    cross = linked = F(0)
    for z in direction:
        u, v = x*z, y*z
        cross += other(u, v) / 3
        linked += (half * other(u, v) + b / (2*(a+b)) * (1-other(u, u))
                   + a / (2*(a+b)) * (1-other(v, v))) / 3
    return cross, linked


rates = {(label, j): local(label, direction)
         for label in corners for j, direction in enumerate(directions)}


def stars(step):
    edges = ([(i, (i + 1) % 5) for i in range(5)]
             + [(5+i, 5+(i+step) % 5) for i in range(5)]
             + [(i, 5+i) for i in range(5)])
    return [tuple(i for i, e in enumerate(edges) if v in e) for v in range(10)]


def legal(n, rows):
    # Enumerate every binary assignment for one endpoint. The second endpoint
    # is independent and has the identical exact-cover condition.
    covers = [bits for bits in product((0, 1), repeat=n)
              if all(sum(bits[i] for i in row) == 1 for row in rows)]
    for r, v in product(covers, repeat=2):
        labels = "".join(by_pair[b if ri else a, a if vi else b]
                         for ri, vi in zip(r, v))
        for row in rows:
            xs, ys = zip(*(corners[labels[i]] for i in row))
            require(sorted(xs) == [a, a, b] and sorted(ys) == [a, b, b], "record")
        yield labels


def examine(rows):
    n = max(max(t) for t in rows) + 1
    degrees = [sum(i in t for t in rows) for i in range(n)]
    require(min(degrees) > 0, "unused name")
    table = {}
    for labels in legal(n, rows):
        readings = [rates[label, i % len(directions)] for i, label in enumerate(labels)]
        cross = sum(q for q, _ in readings) / n
        linked = sum(p for _, p in readings) / n
        occurrence = sum(readings[i][0] for t in rows for i in t) / (3*len(rows))
        weighted = sum(d for d, label in zip(degrees, labels) if label == "I")
        k = labels.count("I")
        require(linked == half + gain * k / n, "universal law")
        require(occurrence == base + 2 * gain * weighted / (3*len(rows)), "row law")
        if len(set(degrees)) == 1:
            require(cross == occurrence == base + 2 * gain * k / n, "regular law")
            require(cross - base == 2 * (linked - half), "double slope")
        table[labels] = (k, cross, linked, occurrence)
    return table


def matched(name, step, expected):
    table = examine(stars(step))
    hist = Counter(result[0] for result in table.values())
    require(hist == expected, "incomplete matching histogram")
    print(f"{name}   {len(table)} legal assignments")
    for k in sorted(hist):
        pairs = {(cross, linked) for j, cross, linked, _ in table.values() if j == k}
        require(len(pairs) == 1, "rates vary at fixed cost")
        cross, linked = pairs.pop()
        print(f"  K={k}   count={hist[k]}   cross={cross}   three-type={linked}")


def coefficients(labels, axis):
    # Joint setting probabilities ordered by axis, then xy, xx, yy.
    result = []
    for j in range(3):
        for kind in range(3):
            total = F(0)
            for label in labels:
                x, y = corners[label] if j == axis else (F(0), F(0))
                total += (other(x, y), 1-other(x, x), 1-other(y, y))[kind]
            result.append(total / len(labels))
    return result


def fan():
    rows = [(0, 1, 2), (0, 1, 3)]
    table = examine(rows)
    require(table["ICCC"][:2] == (1, F(7, 16)), "single common name")
    require(table["CCII"][:2] == (2, F(7, 16)), "two common names")
    print("Equal-cover pairs on the two-row fan   ICCC and CCII   K=1,2   cross=7/16")
    constraints = [[F(1)] * 10]  # nine masses sum to one
    for k in sorted({v[0] for v in table.values()}):
        readings = [coefficients(labels, axis)
                    for labels, data in table.items() if data[0] == k
                    for axis in range(3)]
        for row in readings[1:]:
            constraints.append([u - v for u, v in zip(row, readings[0])] + [F(0)])
    # Within-cost equalities are necessary for arbitrary real mixtures.
    # This solves that necessary system at the two specified rational depths.
    for col in range(9):
        pivot = next(i for i in range(col, len(constraints)) if constraints[i][col])
        constraints[col], constraints[pivot] = constraints[pivot], constraints[col]
        constraints[col] = [x / constraints[col][col] for x in constraints[col]]
        for i, row in enumerate(constraints):
            if i != col:
                constraints[i] = [x - row[col]*y for x, y in zip(row, constraints[col])]
    require(all(not any(row) for row in constraints[9:]), "inconsistent law")
    weights = [row[-1] for row in constraints[:9]]
    require(weights == [F(1, 6), F(1, 10), F(1, 15)] * 3, "joint weights")
    print(f"Two-row fan   {len(table)} legal assignments   normalized system rank 9")
    print("  Unique joint masses per axis (xy, xx, yy)   " + " ".join(map(str, weights[:3])))


if __name__ == "__main__":
    print(f"Cross intercept {base}   slope {2*gain}   three-type slope {gain}")
    matched("Pentagonal prism", 1, {0: 30, 1: 30, 2: 20, 3: 30, 5: 11})
    matched("Petersen", 2, {1: 30, 5: 6})
    mixed = examine([(0, 3, 5), (1, 4, 5), (2, 4, 5)])
    print("Nonregular collision")
    for labels in ("AAABBC", "CCCCCI"):
        k, cross, linked, occurrence = mixed[labels]
        require(cross == F(7, 16), "cross readings must coincide")
        print(f"  {labels}   K={k}   cross={cross}   three-type={linked}   occurrence={occurrence}")
    fan()
    print("All exact checks passed.")
