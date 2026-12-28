#!/usr/bin/env python3
"""Exact certificates for the coupled exact-cover families A_N and B_N.

Standard library only. N is the number of chords. Each side has N blocks of
12 variables, so each system has 24N variables. A chord identifies the 12
variables of left block t with the 12 variables of right block t.
"""

from itertools import product


LATTICE_ROWS = [
    (0, 0, 2), (0, 1, 1), (0, 0, 0),
    (1, 2, 3), (1, 1, 1), (1, 3, 0),
    (2, 3, 1), (2, 0, 3), (2, 2, 2),
    (3, 3, 2), (3, 2, 0), (3, 1, 3),
]
BASE = (0, 2, 3, 1)
KLEIN_ROWS = [
    (a, BASE[a] ^ k, a ^ (BASE[a] ^ k))
    for a in range(4)
    for k in (0, 1, 2)
]
KLEIN_WITNESS = [1 if i % 3 == 0 else 0 for i in range(12)]


def cover_equations(rows, offset):
    equations = []
    for axis in range(3):
        for label in range(4):
            support = [offset + r for r in range(12) if rows[r][axis] == label]
            assert len(support) == 3
            equations.append((support, 1))
    return equations


def coupled(rows, n):
    blocks = 2 * n
    variables = 12 * blocks
    covers = []
    for block in range(blocks):
        covers.extend(cover_equations(rows, 12 * block))
    links = [(t, n + t) for t in range(n)]
    diffs = [(12 * u + s, 12 * v + s) for u, v in links for s in range(12)]
    return variables, covers, diffs


def single_covers(rows):
    found = []
    for choice in product(range(3), repeat=4):
        chosen = [3 * a + choice[a] for a in range(4)]
        if len({rows[i][1] for i in chosen}) == 4 and len({rows[i][2] for i in chosen}) == 4:
            found.append([1 if i in chosen else 0 for i in range(12)])
    return found


def satisfies(assignment, covers, diffs):
    return (
        all(sum(assignment[v] for v in support) == rhs for support, rhs in covers)
        and all(assignment[u] == assignment[v] for u, v in diffs)
    )


def rank_masks(masks):
    pivots = {}
    for mask in masks:
        current = mask
        while current:
            bit = current & -current
            column = bit.bit_length() - 1
            if column in pivots:
                current ^= pivots[column]
            else:
                pivots[column] = current
                break
    return len(pivots)


def cut_ranks(variables, covers, diffs):
    half = variables // 2
    left = (1 << half) - 1
    right = ((1 << variables) - 1) ^ left
    masks = []
    for support, _rhs in covers:
        mask = 0
        for variable in support:
            mask |= 1 << variable
        masks.append(mask)
    for left_var, right_var in diffs:
        masks.append((1 << left_var) | (1 << right_var))
    full = rank_masks(masks)
    projected = rank_masks([mask & left for mask in masks]) + rank_masks([mask & right for mask in masks])
    straddling = [mask & left for mask in masks if (mask & left) and (mask & right)]
    return rank_masks(straddling), projected - full


def main():
    assert len(single_covers(KLEIN_ROWS)) >= 1
    assert single_covers(LATTICE_ROWS) == []
    assert KLEIN_WITNESS in single_covers(KLEIN_ROWS)
    block0_cover = any(
        all(
            sum(a[r] for r in range(12) if LATTICE_ROWS[r][ax] == lab) == 1
            for ax in range(3)
            for lab in range(4)
        )
        for a in product((0, 1), repeat=12)
    )
    assert not block0_cover
    for n in range(1, 5):
        variables, covers_a, diffs_a = coupled(KLEIN_ROWS, n)
        _variables_b, covers_b, diffs_b = coupled(LATTICE_ROWS, n)
        assert variables == 24 * n
        assert len(diffs_a) == 12 * n and len(diffs_b) == 12 * n
        witness = KLEIN_WITNESS * (2 * n)
        assert satisfies(witness, covers_a, diffs_a)
        crossing_a, connectivity_a = cut_ranks(variables, covers_a, diffs_a)
        crossing_b, connectivity_b = cut_ranks(variables, covers_b, diffs_b)
        assert crossing_a == 12 * n and crossing_b == 12 * n
        assert connectivity_a == 4 * n and connectivity_b == 2 * n
        assert connectivity_a != connectivity_b
    print("PASS families: A_N satisfiable and B_N unsatisfiable for N=1..4")
    print("PASS crossings: both families have 12N crossing equations")
    print("PASS cut-rank: connectivity is 4N on A_N and 2N on B_N, not matched")


if __name__ == "__main__":
    main()
