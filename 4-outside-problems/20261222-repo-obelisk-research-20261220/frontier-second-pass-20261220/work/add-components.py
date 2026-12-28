"""Check coordinate indecomposability by row-reduced binary stabilizer supports."""
import json
from collections import Counter
from pathlib import Path


def components(rows, length):
    parent = list(range(length))

    def representative(i):
        while i != parent[i]:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i

    def merge(i, j):
        parent[representative(j)] = representative(i)

    echelon = {}

    for row in rows:
        reduced = int(row)
        while reduced:
            leader = reduced.bit_length() - 1
            if leader not in echelon:
                echelon[leader] = reduced
                break
            reduced ^= echelon[leader]

    reduced_rows = []
    pivots = sorted(echelon)
    for pivot in pivots:
        row = echelon[pivot]
        for earlier, previous in reversed(reduced_rows):
            if row & (1 << earlier):
                row ^= previous
        reduced_rows.append((pivot, row))

    for pivot, row in reduced_rows:
        remaining = row ^ (1 << pivot)
        while remaining:
            bit = remaining & -remaining
            merge(pivot, bit.bit_length() - 1)
            remaining ^= bit

    sizes = Counter(representative(i) for i in range(length))
    ranks = Counter(representative(pivot) for pivot in pivots)
    return sorted((size, size - 2 * ranks[root]) for root, size in sizes.items())


for path in sorted(Path('open-probs-filed/P12-css-permutation-groups').glob('*code*.json')):
    code = json.loads(path.read_text())
    rows = code['H']
    if isinstance(rows[0], str):
        rows = [int(row, 0) for row in rows]
    if isinstance(rows[0], list):
        rows = [sum(int(bit) << i for i, bit in enumerate(row)) for row in rows]
    partition = components(rows, code['n'])
    print(path.name, sorted(Counter(partition).items()))
    if code['n'] == 318:
        direct_sum = rows + [row << 318 for row in (85, 102, 120)]
        print('Sp6 plus Steane', sorted(Counter(components(direct_sum, 325)).items()))
