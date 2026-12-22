"""Replay the exact lower bounds for a fixed write/reset return."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "arena" / "write_reset"))
from propagation import HOSTS, N, WRITE_TICKS, Walk

PRIMES = (1_000_003, 1_000_033)
HANKEL_SIZE = 96
EXPECTED = {
    "OrderedTable": (42, 96),
    "FlatMeridian": (42, 96),
    "MatchedCylinder": (66, 96),
    "Cone3D": (42, 96),
    "MonotoneNull": (0, 0),
    "WeightedTable": (42, 96),
    "OrderedTableHalfDiagonal": (42, 96),
    "Cone3DExactArea": (42, 96),
}


def modular_rank(rows, prime):
    matrix = [list(row) for row in rows]
    pivot = 0
    for column in range(len(matrix[0])):
        found = next((i for i in range(pivot, len(matrix)) if matrix[i][column]), None)
        if found is None:
            continue
        matrix[pivot], matrix[found] = matrix[found], matrix[pivot]
        inverse = pow(matrix[pivot][column], -1, prime)
        basis_row = [value * inverse % prime for value in matrix[pivot]]
        for i in range(pivot + 1, len(matrix)):
            factor = matrix[i][column]
            if factor:
                matrix[i] = [(a - factor * b) % prime
                             for a, b in zip(matrix[i], basis_row)]
        pivot += 1
        if pivot == len(matrix):
            break
    return pivot


def return_trace(host, prime):
    walk = Walk(host, delayed=False)
    operators = [(operator, pow(operator.den, -1, prime))
                 for operator in (walk.contact, walk.scatter)]

    def step(state):
        for operator, inverse in operators:
            state = [value * inverse % prime for value in operator.apply(state)]
        return state

    state = [0] * walk.size
    state[walk.cells[0, (0, 2)]] = 1
    for _ in range(WRITE_TICKS):
        state = step(state)
    state[:walk.exterior_size] = [0] * walk.exterior_size
    receiver = walk.cells[1, (0, 1)]
    trace = []
    for _ in range(2 * HANKEL_SIZE - 1):
        state = step(state)
        trace.append(state[receiver])
    return trace


def hankel_rank(trace, prime):
    rows = [trace[i:i + HANKEL_SIZE] for i in range(HANKEL_SIZE)]
    return modular_rank(rows, prime)


if __name__ == "__main__":
    if N != 4 or WRITE_TICKS != 4:
        raise SystemExit("Replay needs the four-depth, four-tick write.")
    print("prime host signed_rank power_rank")
    for prime in PRIMES:
        observed = {}
        for constructor in HOSTS:
            host = constructor(N)
            amplitude = return_trace(host, prime)
            power = [value * value % prime for value in amplitude]
            ranks = hankel_rank(amplitude, prime), hankel_rank(power, prime)
            observed[host.name] = ranks
            print(prime, host.name, *ranks)
        if observed != EXPECTED:
            raise SystemExit(f"Hankel ranks changed modulo {prime}.")
