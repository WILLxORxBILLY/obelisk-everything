"""Exact matched controls for the triple-incidence channel, Python 3.9+.

Run from this directory with python3 -B paired.py > paired.log

A row lists the three columns visible together in a branch. All examples
are connected and every column occurs. Color 0 on the first column removes
global phase. Colors 1 and 2 remain distinct, so conjugates count separately.
The two independent enumerations below must give the same complete sets.
"""

from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product


def require(condition, reason):
    if not condition:
        raise AssertionError(reason)


def directed_edges(step):
    """Outer pentagon, inner step 1 or step 2, and five matching spokes."""
    outer = [(i, (i + 1) % 5) for i in range(5)]
    inner = [(5 + i, 5 + (i + step) % 5) for i in range(5)]
    spokes = [(i, i + 5) for i in range(5)]
    edges = outer + inner + spokes
    require(len(set(map(frozenset, edges))) == 15, "not a simple graph")
    return edges


def stars(step):
    edges = directed_edges(step)
    return [tuple(i for i, edge in enumerate(edges) if v in edge)
            for v in range(10)]


def check_schur(step):
    """The ordered pair of columns per edge has endpoint signs ++ and +-."""
    columns = []
    for tail, head in directed_edges(step):
        for sign in (1, -1):
            columns.append(tuple(int(v == tail) + sign * int(v == head)
                                 for v in range(10)))
    # B is twice the Schur coefficient matrix C. Verify B^2 = 6 B in integers.
    twice = [[sum(a * b for a, b in zip(x, y)) for y in columns] for x in columns]
    for i, row in enumerate(twice):
        require(row[i] == 2, "Schur map must preserve the diagonal")
        for j, value in enumerate(row):
            require(sum(row[k] * twice[k][j] for k in range(len(row))) == 6 * value,
                    "Schur matrix identity failed")
    counts = Counter(Q(x, 2) for row in twice for x in row)
    require(counts == {Q(-1, 2): 100, 0: 630, Q(1, 2): 140, 1: 30},
            "unexpected Schur coefficient counts")
    print("  Schur C   30 x 30   C^2 = 3C   ordered entries including diagonal")
    print("  " + "   ".join(f"{x} occurs {counts[x]} times" for x in sorted(counts)))
    return counts


def reduced(rows, n):
    """Gauss-Jordan elimination over Q. The pivot count also gives complex rank."""
    matrix = [[Q(int(j in row)) for j in range(n)] for row in rows]
    pivots = []
    for col in range(n):
        k = len(pivots)
        pivot = next((i for i in range(k, len(rows)) if matrix[i][col]), None)
        if pivot is None:
            continue
        matrix[k], matrix[pivot] = matrix[pivot], matrix[k]
        scale = matrix[k][col]
        matrix[k] = [v / scale for v in matrix[k]]
        for i, row in enumerate(matrix):
            if i != k and row[col]:
                matrix[i] = [v - row[col] * w for v, w in zip(row, matrix[k])]
        pivots.append(col)
    free = [j for j in range(n) if j not in pivots]
    return matrix[:len(pivots)], pivots, free


# Coefficients of 1, w, w^2 in the basis (1,w), where 1+w+w^2=0.
ROOTS = ((1, 0), (0, 1), (-1, -1))


def kernel_solutions(n, matrix, pivots, free):
    """Solve the actual equations on cube roots, enumerating only free entries.

    A zero sum of three unit complex numbers forces ratios w and w^2.
    Connectivity therefore puts every root-normalized solution in this list.
    """
    solutions = set()
    for values in product(range(3), repeat=len(free)):
        colors = [None] * n
        for j, color in zip(free, values):
            colors[j] = color
        for row, pivot in zip(matrix, pivots):
            z = tuple(-sum(row[j] * ROOTS[colors[j]][k] for j in free)
                      for k in range(2))
            if z not in ROOTS:
                break
            colors[pivot] = ROOTS.index(z)
        else:
            if colors[0] == 0:
                solutions.add(tuple(colors))
    return solutions


def rainbow_solutions(rows, n):
    """Independently enumerate proper colorings of the pairwise conflict graph."""
    neighbors = [set() for _ in range(n)]
    for row in rows:
        for i, j in combinations(row, 2):
            neighbors[i].add(j)
            neighbors[j].add(i)
    colors = [0] + [None] * (n - 1)
    solutions = set()

    def visit():
        if None not in colors:
            solutions.add(tuple(colors))
            return
        j = colors.index(None)
        for color in range(3):
            if all(colors[i] != color for i in neighbors[j]):
                colors[j] = color
                visit()
                colors[j] = None

    visit()
    return solutions


def check_code(rows, degrees, weights, phases):
    """Check traces, common old probabilities, and pairwise branch inner products.

    Each input amplitude has modulus sqrt(degree[x] * weights[x] / total).
    phases[j][x] is the exponent of exp(2 pi i / K) for message j. Splitting
    divides the amplitude by sqrt(degree[x]). The square roots thus cancel
    in the Gram entries. Computations take place in Q or Q[w].
    """
    k = len(phases)
    roots = ROOTS if k == 3 else ((1, 0), (-1, 0))
    total = sum(d * w for d, w in zip(degrees, weights))
    require(total > 0 and min(weights) >= 0, "invalid common weights")
    diagonal = tuple(Q(d * w, total) for d, w in zip(degrees, weights))
    require(sum(diagonal) == 1, "old trace")
    for j, l in product(range(k), repeat=2):
        trace = Q(0)
        for row in rows:
            gram = tuple(sum(diagonal[x] / degrees[x] *
                             roots[(phases[l][x] - phases[j][x]) % k][part]
                             for x in row) for part in range(2))
            if j == l:
                require(gram[1] == 0 and gram[0] >= 0, "invalid branch weight")
                trace += gram[0]
            else:
                require(gram == (0, 0), "nonorthogonal branch supports")
        if j == l:
            require(trace == 1, "output trace")


def verify(name, rows, n, z=None):
    require(all(len(set(row)) == len(row) == 3 for row in rows), "invalid triple")
    reached = {0}
    for _ in range(n):
        for row in rows:
            if reached.intersection(row):
                reached.update(row)
    require(reached == set(range(n)), "columns must be connected and covered")
    degrees = [sum(j in row for row in rows) for j in range(n)]
    matrix, pivots, free = reduced(rows, n)
    algebraic = kernel_solutions(n, matrix, pivots, free)
    combinatorial = rainbow_solutions(rows, n)
    require(algebraic == combinatorial, "independent solution sets disagree")
    print(name)
    print(f"  A = {len(rows)} x {n}   rank = {len(pivots)}   nullity = {len(free)}")
    print(f"  Normalized solutions   kernel = {len(algebraic)}"
          f"   rainbow = {len(combinatorial)}")
    if z is not None:
        require(len(z) == n and all(sum(z[x] for x in row) == 0 for row in rows),
                "shared signed certificate failed")
        check_code(rows, degrees, list(map(abs, z)),
                   [[0] * n, [int(v < 0) for v in z]])
        print("  Two-message witness   z =", z)
    for colors in algebraic:
        check_code(rows, degrees, [1] * n,
                   [[j * c % 3 for c in colors] for j in range(3)])
    if algebraic:
        print("  Three-message witness   c =", min(algebraic))
    k = 3 if algebraic else (2 if free else 1)
    print(f"  K = {k}")
    return k, len(free), len(algebraic)


if __name__ == "__main__":
    print("Graph columns in order   outer O0..O4, inner I0..I4, spokes S0..S4")
    print("The first column is fixed to color 0. Conjugates count separately.")
    signed = (1,) * 10 + (-2,) * 5
    prism = verify("Pentagonal prism", stars(1), 15, signed)
    prism_schur = check_schur(1)
    petersen = verify("Petersen", stars(2), 15, signed)
    petersen_schur = check_schur(2)
    require(prism_schur == petersen_schur, "Schur coefficient multisets differ")
    four = verify("All triples on four modes", list(combinations(range(4), 3)), 4)
    require(prism[:2] == (3, 5) and petersen == (2, 5, 0), "matched pair")
    require(four == (1, 0, 0), "full rank control")
    print("All exact checks passed.")
