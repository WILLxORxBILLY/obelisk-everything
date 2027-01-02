"""Reconstruct the order-three port sweeps from the original comparison masks."""
import sys
from itertools import permutations
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from receivers import CUBE, cube_pair, cube_turn, cube_charge


def action(columns, value):
    answer = 0
    while value:
        bit = value & -value
        answer ^= columns[bit.bit_length() - 1]
        value ^= bit
    return answer


def sweep(order):
    cols = list(PORTS)
    for i in order:
        cols = [TURN[i][x] for x in cols]
    return tuple(cols)


PORTS = tuple(1 << i for i in range(len(CUBE)))
TURN = tuple(tuple(cube_turn(p, x) for x in range(256)) for p in PORTS)


def run():
    if sweep(range(8)) != (23,61,91,238,103,250,252,104):
        raise ValueError('Historical order')
    maps = {}
    for order in permutations(range(8)):
        cols = sweep(order)
        maps[cols] = maps.get(cols, 0) + 1
    good = set()
    for cols in maps:
        cubic = all(action(cols, y) ^ y == x for x, y in zip(PORTS, cols))
        charge = all(cube_pair(x, action(cols, x)) == cube_charge(x) for x in range(256))
        if cubic != charge:
            raise ValueError('Charge test and minimal polynomial disagree')
        if charge:
            good.add(cols)
    partitions = set()
    for cols in good:
        inverse = tuple(x ^ y for x, y in zip(PORTS, cols))
        if inverse == cols or inverse not in good:
            raise ValueError('Missing inverse')
        lines = {frozenset((x, action(cols, x), action(inverse, x))) for x in range(1, 256)}
        if len(lines) != 85 or any(len(line) != 3 or len(set(map(cube_charge, line))) != 1 for line in lines):
            raise ValueError('Scalar lines')
        if sum(cube_charge(min(line)) for line in lines) != 40:
            raise ValueError('Charged line count')
        partitions.add(frozenset(lines))
    counts = sum(maps.values()), len(maps), sum(maps[m] for m in good), len(good), len(partitions)
    if counts != (40320, 1862, 7296, 38, 19):
        raise ValueError(counts)
    print('PASS orders, maps, successful orders, field actions, partitions', *counts)


if __name__ == '__main__':
    run()
