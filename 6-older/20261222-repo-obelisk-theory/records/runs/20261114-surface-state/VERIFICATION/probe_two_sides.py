"""A probe for NEXT_DECISIVE_STEP.md, not a result.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics; adopts nothing.

The whole board: cells (i, j) with 0 <= i, j <= n-1.  The cells with i >= j are the places outside
(down cell i, across cell j); the cells with i <= j are their mirror images, which record C-083
places inside the cone; the diagonal is the surface, now a crossing and not a wall.  Moves: one
index changes by one, anywhere on the board.  The script computes, exactly, the conserving media
for which a reading is a state, for four readings:

  rows+columns : the row sums and the column sums of the whole board
  two points   : (row_k + column_k)/2 of the whole board
  outside only : the even-split Two-points reading of the cells with i >= j (surface cells whole)
  both sides   : that reading for the outside together with the same for the inside (surface cells
                 counted half on each side)

Run:  python -B probe_two_sides.py [nmax]
"""
import sys
from fractions import Fraction as F

from exact import nullspace, matvec

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 5


def cells(n):
    return [(i, j) for i in range(n) for j in range(n)]


def moves(n, x):
    i, j = x
    out = []
    if i + 1 < n: out.append(('i+', (i + 1, j)))
    if i - 1 >= 0: out.append(('i-', (i - 1, j)))
    if j + 1 < n: out.append(('j+', (i, j + 1)))
    if j - 1 >= 0: out.append(('j-', (i, j - 1)))
    return out


def variables(n):
    return [(x, lab, y) for x in cells(n) for lab, y in moves(n, x)]


def gen(n, V, vals):
    C = cells(n)
    idx = {x: t for t, x in enumerate(C)}
    Q = [[F(0)] * len(C) for _ in C]
    for (x, lab, y), val in zip(V, vals):
        if val:
            Q[idx[y]][idx[x]] += val
            Q[idx[x]][idx[x]] -= val
    return Q


def closing(n, Lam):
    V = variables(n)
    P = n * n
    ker = nullspace(Lam, P)
    cols = []
    for t in range(len(V)):
        unit = [F(0)] * len(V)
        unit[t] = F(1)
        Qv = gen(n, V, unit)
        col = []
        for k in ker:
            col.extend(matvec(Lam, matvec(Qv, k)))
        cols.append(col)
    rows = [[cols[c][r] for c in range(len(V))] for r in range(len(cols[0]))] if cols and cols[0] else []
    return V, nullspace(rows, len(V))


def readings(n):
    C = cells(n)
    rows = [[F(1) if i == k else F(0) for (i, j) in C] for k in range(n)]
    cols = [[F(1) if j == k else F(0) for (i, j) in C] for k in range(n)]
    two = [[(a + b) / 2 for a, b in zip(rows[k], cols[k])] for k in range(n)]
    out = [[(F(1, 2) * (i == k) + F(1, 2) * (j == k)) if i >= j else F(0) for (i, j) in C] for k in range(n)]
    half = lambda i, j: F(1, 2) if i == j else F(1)
    outs = [[half(i, j) * (F(1, 2) * (i == k) + F(1, 2) * (j == k)) if i >= j else F(0) for (i, j) in C] for k in range(n)]
    ins = [[half(i, j) * (F(1, 2) * (i == k) + F(1, 2) * (j == k)) if i <= j else F(0) for (i, j) in C] for k in range(n)]
    return {'rows+columns': rows + cols, 'two points': two, 'outside only': out, 'both sides': outs + ins}


def side_blind(V, basis):
    """True when in every closing law a move of the row index has a rate depending on the row only, and a move of
    the column index a rate depending on the column only (the law cannot tell the two sides of the surface apart)."""
    for b in basis:
        seen = {}
        for t, (x, lab, y) in enumerate(V):
            key = (lab, x[0] if lab[0] == 'i' else x[1])
            if seen.setdefault(key, b[t]) != b[t]:
                return False
    return True


if __name__ == '__main__':
    for n in range(2, NMAX + 1):
        R = readings(n)
        line = []
        for name in ('rows+columns', 'two points', 'outside only', 'both sides'):
            V, basis = closing(n, R[name])
            extra = ""
            if name == 'rows+columns':
                extra = " (every closing law is blind to the side: %s)" % side_blind(V, basis)
            line.append(f"{name}: {len(basis)}{extra}")
        print(f"n={n}: " + "; ".join(line) + f"   [{len(V)} rates; a law that ignores the surface has {4 * (n - 1)} free numbers]")
