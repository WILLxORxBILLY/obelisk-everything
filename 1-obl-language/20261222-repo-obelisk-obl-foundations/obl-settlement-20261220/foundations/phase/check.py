from fractions import Fraction
from itertools import product
import json

# Each complex number is represented by its two integer coordinates.
ZERO = (0, 0)
ONE = (1, 0)
PHASES = (ONE, (0, 1), (-1, 0), (0, -1))


def add(a, b):
    return a[0] + b[0], a[1] + b[1]


def times(a, b):
    return a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0]


def conjugate(a):
    return a[0], -a[1]


def norm(state):
    return sum(real * real + imag * imag for real, imag in state)


def basis_output(word, basis):
    x, z, p = word
    return basis ^ x, PHASES[(p + 2 * z * basis) % 4]


def multiplication(left, right):
    x, z, p = left
    u, v, q = right
    return x ^ u, z ^ v, (p + q + 2 * z * u) % 4


def rephase(word, p):
    return word[0], word[1], (word[2] + p) % 4


def basis_channel(word, a, b):
    left, u = basis_output(word, a)
    right, v = basis_output(word, b)
    return left, right, times(u, conjugate(v))


def group(a, b):
    ab = multiplication(a, b)
    return {rephase(w, p) for w in [(0, 0, 0), a, b, ab] for p in [0, 2]}


def assert_group(rows):
    assert len(rows) == 8
    assert all(multiplication(a, b) in rows for a, b in product(rows, repeat=2))


def instruction(circuit, data_bit):
    # State order is |00>, |01>, |10>, |11>, with the reference bit first.
    # Represent H by its integer numerator, tracking the denominator separately.
    state = [ZERO] * 4
    state[data_bit] = ONE
    denominator = 1
    for gate in circuit:
        if gate == "H":
            previous = state.copy()
            for t in range(2):
                state[t] = add(previous[t], previous[t + 2])
                state[t + 2] = add(previous[t], times(PHASES[2], previous[t + 2]))
            denominator *= 2
        elif gate == "S":
            state[2:] = [times(PHASES[1], a) for a in state[2:]]
        elif gate == "CX":
            state[2], state[3] = state[3], state[2]
        else:
            raise ValueError(f"Unknown instruction {gate}")
    assert norm(state) == denominator
    return tuple(Fraction(norm(state[offset : offset + 2]), denominator) for offset in (0, 2))


def verify():
    words = list(product(range(2), range(2), range(4)))
    for u, v, b in product(words, words, range(2)):
        middle, a = basis_output(v, b)
        output, c = basis_output(u, middle)
        assert basis_output(multiplication(u, v), b) == (output, times(a, c))
    for w, phase, a, b in product(words, range(4), range(2), range(2)):
        assert basis_channel(w, a, b) == basis_channel(rephase(w, phase), a, b)

    x, z = (1, 0, 0), (0, 1, 0)
    ix, iz = rephase(x, 1), rephase(z, 1)
    d, q = group(x, z), group(ix, iz)
    assert_group(d)
    assert_group(q)
    assert {w[:2] for w in d} == {w[:2] for w in q} == set(product(range(2), repeat=2))
    assert [sum(multiplication(w, w) == (0, 0, 0) for w in rows) for rows in [d, q]] == [6, 2]
    for a, b in [(x, z), (ix, iz)]:
        assert multiplication(a, b) == rephase(multiplication(b, a), 2)

    d_circuit = ("H", "CX", "CX", "H")
    q_circuit = ("H", "S", "CX", "S", "CX", "H")
    return {
        "elements_squaring_to_identity": {"D8": 6, "Q8": 2},
        "normal_form_basis_actions_checked": len(words) ** 2 * 2,
        "uncontrolled_channel_matrix_unit_cases_checked": len(words) * 4 * 4,
        "reference_X_readout": {
            "D8": [list(map(str, instruction(d_circuit, b))) for b in (0, 1)],
            "Q8": [list(map(str, instruction(q_circuit, b))) for b in (0, 1)],
        },
    }


if __name__ == "__main__":
    report = verify()
    assert report["reference_X_readout"] == {
        "D8": [["1", "0"], ["1", "0"]],
        "Q8": [["0", "1"], ["0", "1"]],
    }
    print(json.dumps(report, sort_keys=True, indent=2))
