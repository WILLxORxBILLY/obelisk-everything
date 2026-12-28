"""Bounded stages of the search in Asymptotic/README. No caller-authored program or code."""

from itertools import product
from math import isqrt

from .boundary import Invalid
from .orthogonal import panel
from .snapshot import schema


def unpair(z):
    w = (isqrt(8 * z + 1) - 1) // 2
    b = z - w * (w + 1) // 2
    return w - b, b


def table(rank):
    # Fair enumeration with repetitions. Three tape symbols, two directions,
    # two terminal states. Any finite transition table has a radix expansion.
    spec, clock = unpair(rank)
    size, digits = unpair(spec)
    n = size + 1
    coeff, degree = unpair(clock)
    rows = []
    for _ in range(3 * n):
        digits, k = divmod(digits, 6 * (n + 2))
        rows.append((k // 6, (k // 2) % 3, (-1, 1)[k % 2]))
    return n, rows, coeff + 1, degree


def test(machine, bits, budget):
    n, rows, c, d = machine
    clock = c * (1 + len(bits)) ** d
    tape = dict(enumerate(bits))
    i = state = 0
    for t in range(clock):
        budget[0] -= 1
        if budget[0] < 0 or t >= 65536:
            raise Invalid("Stage simulation budget exhausted. Reduce page size. No decision.")
        state, tape[i], step = rows[3 * state + tape.get(i, 2)]
        if state >= n:
            return int(state == n + 1)
        i += step
    return 0


def formula_at(index, n):
    radix = 2 * n
    index -= 1
    literals = []
    while index >= 0:
        for _ in range(3):
            index, digit = divmod(index, radix)
            literals.append((1 + digit // 2) * (-1 if digit % 2 else 1))
        index -= 1
    return [literals[i : i + 3] for i in range(0, len(literals), 3)]


def stage(data):
    n = data["variables"]
    offset = data.get("offset", 0)
    width = data["stage"]
    cases = [formula_at(i, n) for i in range(offset, offset + data.get("limit", 128))]
    start = data.get("test_offset", 0)
    machines = {j: table(j // 2) for j in range(start, start + width) if j % 2}
    budget = [2_000_000]
    columns = [[] for _ in range(width)]
    labels = []
    for f in cases:
        # Signed literals start with a sign and end with a zero after |x| ones.
        bits = [b for c in f for x in c for b in (int(x < 0), *([1] * abs(x)), 0)]
        for j, col in enumerate(columns, start):
            k = j // 2
            if j % 2:
                col.append(test(machines[j], bits, budget))
            else:
                col.append(bits[k] if k < len(bits) else 0)
        labels.append(
            int(
                any(
                    all(any(row[abs(x) - 1] == (x > 0) for x in c) for c in f)
                    for row in product((0, 1), repeat=n)
                )
            )
        )
    result = panel(dict(tests=columns, target=labels))
    if "constant_escape" in result:
        result["formulas"] = [cases[i] for i in result["constant_escape"]]
    result.update(
        test_offset=start,
        offset=offset,
        next_offset=offset + len(cases),
        tests=columns,
        target=labels,
        transitions=2_000_000 - budget[0],
        scope="One finite page of ordered 3-CNFs. Even indices read encoding bits. Odd indices enumerate polynomial clocks and tape tables. Compare rows across pages too. A page with no opposing pair is inconclusive.",
    )
    return result


TOOLS = {
    "orthogonality_stage": (
        "Reproduce the paired-formula search over a finite page of ordered 3-CNFs, using a block of a fixed enumeration of polynomial tests. Zero-based formula offset and test_offset.",
        schema(
            {
                "variables": {"type": "integer", "minimum": 1, "maximum": 8},
                "stage": {"type": "integer", "minimum": 0, "maximum": 12},
                "test_offset": {"type": "integer", "minimum": 0, "maximum": 100000000},
                "offset": {"type": "integer", "minimum": 0, "maximum": 2**52},
                "limit": {"type": "integer", "minimum": 1, "maximum": 512},
            },
            "variables",
            "stage",
        ),
        stage,
    )
}
