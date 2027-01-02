"""Exact static return with four pads and identical isolated cell submaps."""

from fractions import Fraction as F


def dot(left, right):
    return sum(x * y for x, y in zip(left, right))


def matvec(matrix, vector):
    return tuple(dot(row, vector) for row in matrix)


IDENTITY = tuple(tuple(F(i == j) for j in range(4)) for i in range(4))
G0 = IDENTITY
G1 = (
    (1, F(1, 2), 0, 0),
    (F(1, 2), 1, 0, 0),
    IDENTITY[2],
    IDENTITY[3],
)
GROUNDED = (
    (F(4, 3), F(-2, 3), 0, 0),
    (F(-2, 3), F(4, 3), 0, 0),
    IDENTITY[2],
    IDENTITY[3],
)
PAIRINGS = (((0, 2), (1, 3)), ((0, 3), (1, 2)))
DRIVE = IDENTITY[2]


def pad_one_current(matrix, pairing):
    first, second = (
        tuple(x - y for x, y in zip(IDENTITY[i], IDENTITY[j]))
        for i, j in pairing
    )
    first_response = matvec(matrix, first)
    second_response = matvec(matrix, second)
    diagonal_a = 1 + dot(first, first_response)
    diagonal_b = 1 + dot(second, second_response)
    cross = dot(first, second_response)
    assert cross == dot(second, first_response)
    rhs_a, rhs_b = dot(first, DRIVE), dot(second, DRIVE)
    # The first link is the only one incident to pad 1, with positive orientation.
    return (diagonal_b * rhs_a - cross * rhs_b) / (
        diagonal_a * diagonal_b - cross**2
    )


def main():
    assert tuple(matvec(GROUNDED, column) for column in zip(*G1)) == IDENTITY
    assert GROUNDED[0][1] == -F(2, 3)
    assert tuple(map(sum, GROUNDED)) == (F(2, 3), F(2, 3), 1, 1)

    # Equality of both restricted open matrices implies equality at every
    # isolated load by solving the same two-dimensional equation.
    for pairing in PAIRINGS:
        for cell in pairing:
            for matrix in (IDENTITY, G0, G1):
                assert tuple(tuple(matrix[i][j] for j in cell) for i in cell) == (
                    (1, 0), (0, 1)
                )

    baseline, coupled = (
        tuple(pad_one_current(matrix, pairing) for pairing in PAIRINGS)
        for matrix in (G0, G1)
    )
    assert baseline == (-F(1, 3), 0)
    assert coupled == (-F(12, 35), F(2, 35))
    assert baseline[0] - baseline[1] == -F(1, 3)
    assert coupled[0] - coupled[1] == -F(2, 5)
    print("Four isolated two-pad submaps agree for all loads.")
    print("Pad-1 current under the same pad-3 drive (I, II, I minus II):")
    for name, (first, second) in (("G0", baseline), ("G1", coupled)):
        print(name, first, second, first - second)


if __name__ == "__main__":
    main()
