"""Independently exhaust a small inner-stage grouped-width adversary."""
from itertools import combinations


def product(a, b):
    """Carryless product, then polynomial remainder modulo x^6 + x + 1."""
    value = 0
    for bit in range(6):
        if b & (1 << bit):
            value ^= a << bit
    while value.bit_length() > 6:
        value ^= 0b1000011 << (value.bit_length() - 7)
    return value


def main():
    size, width, candidates = 64, 5, 3
    # Keep a full-rank projection that mixes coefficient positions.
    def project(value):
        return (value ^ (value >> 5)) & 31

    products = [[product(a, b) for b in range(size)] for a in range(size)]
    assert all(len(set(row)) == size for row in products[1:])
    hashes = [[project(value) for value in row] for row in products]
    # A false candidate can gain one point exactly when its output collides
    # with at least one genuine output. Encode all such multiplier positions.
    masks = [
        [sum(1 << b for b in range(size) if hashes[y][b] == hashes[v][b])
         for v in range(size)]
        for y in range(size)
    ]
    assert all(masks[y][v].bit_count() == size // (1 << width)
               for y in range(size) for v in range(size) if y != v)
    maximum = checked = 0
    for y, row in enumerate(masks):
        others = [v for v in range(size) if v != y]
        for a, b, c in combinations(others, candidates):
            score = (row[a] | row[b] | row[c]).bit_count()
            maximum = max(score, maximum)
            checked += 1
    assert maximum == 4
    assert maximum * 2 * candidates < size
    print(f'{checked:,} false-candidate triples. Worst adaptive score {maximum} of {size}.')
    print(f'Analytic upper bound {candidates * size // (1 << width)}. '
          f'Acceptance starts at {(size + 2 * candidates - 1) // (2 * candidates)}.')


if __name__ == '__main__':
    main()
