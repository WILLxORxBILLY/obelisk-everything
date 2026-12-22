"""Build punctured simplex-pair witnesses directly from their binary columns."""

from itertools import combinations, product


def rank(rows):
    pivots = {}
    for row in rows:
        while row:
            column = row.bit_length() - 1
            if column not in pivots:
                pivots[column] = row
                break
            row ^= pivots[column]
    return len(pivots)


def binary_dot(a, b):
    return bin(a & b).count('1') % 2


for t in range(2, 8):
    missing = 1 << t
    points = tuple(point for point in range(1, 2 * missing) if point != missing)
    positions = {point: i for i, point in enumerate(points)}
    triples = (
        (1 << positions[a]) ^ (1 << positions[b]) ^ (1 << positions[a ^ b])
        for a, b in combinations(points, 2) if a ^ b in positions
    )
    assert rank(triples) == len(points) - (t + 1)
    assert all(sum(binary_dot(check, point) for point in points) == missing
               for check in range(1, missing))
    assert min(sum(binary_dot(label, point) for point in points)
               for label in range(missing, 2 * missing)) == missing - 1
    assert all(point & (missing - 1) for point in points)
    assert (1 ^ (1 | missing)) == missing
    for label, signed in product(range(2 * missing), (False, True)):
        phase = sum((-1 if signed and point & missing else 1)
                    * binary_dot(label, point) for point in points)
        target = (1 if signed else -1) * (label >> t)
        assert (phase - target) % missing == 0
    print(f't={t} n={len(points)} dX={missing - 1} dZ=2 wX={missing} wZ=3')
