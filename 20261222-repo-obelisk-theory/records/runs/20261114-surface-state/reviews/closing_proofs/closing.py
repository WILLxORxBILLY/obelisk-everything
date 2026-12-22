# tracker #226. Closing-check reviewer's own code: the space of media for which a linear count is a
# state, computed exactly from the definition (Lemma 0(b): Q carries ker(Lambda) into itself).
from fractions import Fraction as Fr
from xla import nullspace, rank


def closing_space(cells, moves, lam, removal):
    """cells: list of hashable; moves: list of (x, y) directed; lam: dict cell -> list (len m).
    Unknowns: one rate per move, then (if removal) one removal per cell.
    Returns (basis of closing space in unknown coordinates, unknown labels)."""
    m = len(next(iter(lam.values())))
    idx = {c: i for i, c in enumerate(cells)}
    Lrows = [[Fr(lam[c][a]) for c in cells] for a in range(m)]
    N = nullspace(Lrows, len(cells))
    labels = [('r', x, y) for (x, y) in moves] + ([('k', c) for c in cells] if removal else [])
    U = len(labels)
    eqs = []
    for nv in N:
        for a in range(m):
            row = [Fr(0)] * U
            for u, (x, y) in enumerate(moves):
                nx = nv[idx[x]]
                if nx:
                    row[u] = nx * (Fr(lam[y][a]) - Fr(lam[x][a]))
            if removal:
                for t, c in enumerate(cells):
                    nc = nv[idx[c]]
                    if nc:
                        row[len(moves) + t] = -nc * Fr(lam[c][a])
            if any(row):
                eqs.append(row)
    B = nullspace(eqs, U)
    return B, labels


def board(n):
    cells = [(i, j) for i in range(n) for j in range(n)]
    moves = []
    for (i, j) in cells:
        for (a, b) in ((i + 1, j), (i - 1, j), (i, j + 1), (i, j - 1)):
            if 0 <= a < n and 0 <= b < n:
                moves.append(((i, j), (a, b)))
    return cells, moves


def vec(m, entries):
    v = [Fr(0)] * m
    for k, val in entries:
        v[k] += Fr(val)
    return v


def count_D(n):
    # coordinates: out_0..out_{n-1}, in_0..in_{n-1}
    lam = {}
    for i in range(n):
        for j in range(n):
            h = Fr(1, 2)
            if i > j:
                lam[(i, j)] = vec(2 * n, [(i, h), (j, h)])
            elif i < j:
                lam[(i, j)] = vec(2 * n, [(n + i, h), (n + j, h)])
            else:
                lam[(i, j)] = vec(2 * n, [(i, h), (n + i, h)])
    return lam


def count_E(n):
    lam = {}
    for i in range(n):
        for j in range(n):
            h = Fr(1, 2)
            if i > j:
                lam[(i, j)] = vec(3 * n, [(i, h), (j, h)])
            elif i < j:
                lam[(i, j)] = vec(3 * n, [(n + i, h), (n + j, h)])
            else:
                lam[(i, j)] = vec(3 * n, [(2 * n + i, 1)])
    return lam


def count_F(n):
    lam = {}
    for i in range(n):
        for j in range(n):
            h = Fr(1, 2)
            if i > j:
                lam[(i, j)] = vec(2 * n, [(i, h), (j, h)])
            elif i < j:
                lam[(i, j)] = vec(2 * n, [(n + i, h), (n + j, h)])
            else:
                lam[(i, j)] = vec(2 * n, [(i, 1)])
    return lam


def coord_zero_on_space(B, labels, pred):
    """Labels satisfying pred that are NOT identically zero on the space."""
    bad = []
    for u, lab in enumerate(labels):
        if pred(lab) and any(b[u] != 0 for b in B):
            bad.append(lab)
    return bad


def space_rank(B, cols):
    """dimension of the projection of span(B) onto the coordinates cols."""
    return rank([[b[c] for c in cols] for b in B], len(cols))
