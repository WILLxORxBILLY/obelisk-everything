"""Where the classification stops: moves outside the records' links.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics; adopts nothing.

Statements S1 to S6 are about media whose moves are the records' links: one cast point moves to a
neighbouring band.  This script adds two moves at each surface place, in which both cast points
step together, (k,k) -> (k+1,k+1) and (k,k) -> (k-1,k-1), and shows what then changes:

  * the across reading (the fold of the outside study) can be a state with motion both ways, if a
    surface place is pushed along the diagonal when its across cell steps up ("pushing");
  * admissible conserving media for which the flat Shadow is a state then exist (so Corollary 2a
    is a statement about the records' links, not about every conceivable move);
  * the closing spaces are larger for every reading.

Run:  python -B check_wider_moves.py
"""
import sys
from fractions import Fraction as F

from exact import nullspace, matvec
from lattice import places, moves, two_points, flat_shadow, across, is_state, Tally
from check_exchange import nonneg_members


def variables_x(n):
    V = []
    for x in places(n):
        for lab, y in moves(n, x):
            V.append((x, lab, y))
        i, j = x
        if i == j:
            if i + 1 <= n - 1:
                V.append((x, 'd+', (i + 1, i + 1)))
            if i - 1 >= 0:
                V.append((x, 'd-', (i - 1, i - 1)))
    return V


def gen(n, V, vals):
    P = places(n)
    idx = {x: t for t, x in enumerate(P)}
    Q = [[F(0)] * len(P) for _ in P]
    for (x, lab, y), val in zip(V, vals):
        if val:
            Q[idx[y]][idx[x]] += val
            Q[idx[x]][idx[x]] -= val
    return Q


def closing(n, Lam):
    V = variables_x(n)
    P = len(places(n))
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
    rows = [[cols[c][r] for c in range(len(V))] for r in range(len(cols[0]))]
    return V, nullspace(rows, len(V))


def main():
    T = Tally("check_wider_moves")
    print("Wider moves: both cast points of a surface place stepping together")
    for n in range(3, 7):
        dims = [len(closing(n, Lam)[1]) for Lam in (two_points(n), flat_shadow(n), across(n))]
        T.check(f"n={n}: closing dimensions (conserving) Two points {dims[0]}, flat Shadow {dims[1]}, across {dims[2]}; "
                f"with the records' links alone they are {3 * (n - 1)}, {n}, {n * n - 1}",
                dims == [5 * (n - 1), 3 * n - 2, n * n + 2 * n - 3])
    for n in (3, 4, 5):
        V, basis = closing(n, flat_shadow(n))
        verdict, wit = nonneg_members(basis, len(V))
        ok = verdict == 'some' and is_state(flat_shadow(n), gen(n, V, wit)) and all(x >= 0 for x in wit) and any(x > 0 for x in wit)
        T.check(f"n={n}: with these moves an admissible conserving medium with the flat Shadow as a state exists (exact witness)", ok)
    n = 5
    p = [F(2), F(1), F(3), F(1), F(0)]
    q = [F(0), F(1), F(2), F(1), F(2)]
    V = variables_x(n)

    def rate(x, lab):
        i, j = x
        return {'j+': p[j], 'j-': q[j], 'd+': p[i], 'i+': F(1, 3), 'i-': F(1, 5), 'd-': F(0)}[lab]
    Q = gen(n, V, [rate(x, lab) for (x, lab, y) in V])
    T.check("pushing (the across cell steps both ways by one rule; a surface place is pushed along the diagonal): "
            "the across reading is a state, Two points and the flat Shadow are not",
            is_state(across(n), Q) and not is_state(two_points(n), Q) and not is_state(flat_shadow(n), Q))

    def rate2(x, lab):
        i, j = x
        return {'j+': p[j], 'j-': q[j], 'd+': F(0), 'i+': F(1, 3), 'i-': F(1, 5), 'd-': F(0)}[lab]
    T.planted("the claim 'the across cell may step both ways without pushing and the across reading is still a state'",
              is_state(across(n), gen(n, V, [rate2(x, lab) for (x, lab, y) in V])))
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
