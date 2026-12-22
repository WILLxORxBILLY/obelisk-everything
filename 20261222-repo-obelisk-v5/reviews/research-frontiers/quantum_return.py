"""Reproduce the two-mode return and ideal loss estimate using rational arithmetic."""

import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "arena" / "write_reset"))
from propagation import HOSTS, Walk

SOURCE_PAIRS = ((0, 2), (1, 3))  # cells 13 and 24
RECEIVER_PAIRS = ((0, 1), (2, 3))  # cells 12 and 34
WRITE_TICKS = 4


def transfer(host):
    walk = Walk(host, delayed=False)
    states = []
    for pair in SOURCE_PAIRS:
        state = [0] * walk.size
        state[walk.cells[0, pair]] = 1
        states.append(state)

    denominator = 1
    for _ in range(WRITE_TICKS):
        states, denominator = walk.advance(states, denominator)
    for state in states:
        state[:walk.exterior_size] = [0] * walk.exterior_size
    states, denominator = walk.advance(states, denominator)

    return tuple(
        Fraction(state[walk.cells[1, pair]], denominator)
        for pair in RECEIVER_PAIRS
        for state in states
    )


def witness(entries):
    a, b, c, d = entries
    determinant = a * d - b * c
    survival = sum(entry**2 for entry in entries) / 2
    rank = 2 if determinant else int(bool(survival))
    margin = abs(determinant) / 2
    variance = (survival - margin) / 2 - margin**2
    trials = 9 * variance / margin**2 if margin else None
    return rank, survival, margin, trials


def main():
    print(f"{'Host':<25} {'Rank':>4} {'Survival':>13} {'Margin':>13} {'3-SE trials':>13}")
    for make_host in HOSTS:
        host = make_host(4)
        rank, survival, margin, trials = witness(transfer(host))
        budget = f"{float(trials):.6g}" if trials is not None else "-"
        print(f"{host.name:<25} {rank:>4} {float(survival):>13.6g} "
              f"{float(margin):>13.6g} {budget:>13}")


if __name__ == "__main__":
    main()
