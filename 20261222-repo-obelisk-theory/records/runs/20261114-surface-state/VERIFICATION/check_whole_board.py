"""Statement S13: the whole board, where the surface is a crossing and not an edge.  tracker #226.

Agent-written 2026-11-14.  Candidate mathematics; adopts nothing.

Cells (i, j), 0 <= i, j <= n-1.  The cells with i >= j are the places outside; the others are
their mirror images (record C-083 places these inside the cone); the diagonal is the surface.
Moves: one index changes by one.  Readings: row sums and column sums of the whole board.

S13: for n >= 3 the pair (row sums, column sums) is a state for a conserving law exactly when a
move of the row index has a rate depending on the row only and a move of the column index a rate
depending on the column only.  Such a law cannot tell the two sides of the surface apart.

S14: for n >= 2 the lumped Two-points count, (row_k + column_k)/2, is a state exactly when every
move of either index follows one profile (forward p, back q) on both sides; the surface cell's
two moves up have rates summing to 2 p_k and its two moves down to 2 q_k, shared between the two
sides in any proportion; and there is a contact number on each side of the surface.

Run:  python -B check_whole_board.py [nmax]
"""
import random
import sys
from fractions import Fraction as F

from exact import nullspace, matvec, same_span
from lattice import Tally
from probe_two_sides import cells, variables, gen, closing, readings

NMAX = int(sys.argv[1]) if len(sys.argv) > 1 else 6
random.seed(20261114)


def family(n, error=None):
    V = variables(n)
    gens = []
    for i in range(n - 1):                                  # a+_i : row i -> i+1, whatever the column
        gens.append([F(1) if (lab == 'i+' and x[0] == i and (error != 'outside_only' or x[0] >= x[1])) else F(0)
                     for (x, lab, y) in V])
    for i in range(1, n):
        gens.append([F(1) if (lab == 'i-' and x[0] == i) else F(0) for (x, lab, y) in V])
    for j in range(n - 1):
        gens.append([F(1) if (lab == 'j+' and x[1] == j) else F(0) for (x, lab, y) in V])
    for j in range(1, n):
        gens.append([F(1) if (lab == 'j-' and x[1] == j) else F(0) for (x, lab, y) in V])
    return V, gens


def family_two(n, error=None):
    """S14: the lumped Two-points count of the whole board.  p_k, q_k (one profile for every move of either index);
    the surface cell's share between the two sides, up and down; a contact number on each side of the surface."""
    V = variables(n)
    gens = []

    def vec(f):
        return [F(f(x, lab)) for (x, lab, y) in V]
    for k in range(n - 1):
        gens.append(vec(lambda x, lab, k=k: 1 if ((lab == 'i+' and x[0] == k) or (lab == 'j+' and x[1] == k)) else 0))
    for k in range(1, n):
        gens.append(vec(lambda x, lab, k=k: 1 if ((lab == 'i-' and x[0] == k) or (lab == 'j-' and x[1] == k)) else 0))
    if error != 'no_share':
        for k in range(n - 1):
            gens.append(vec(lambda x, lab, k=k: (1 if lab == 'i+' else -1 if lab == 'j+' else 0) if x == (k, k) else 0))
        for k in range(1, n):
            gens.append(vec(lambda x, lab, k=k: (1 if lab == 'i-' else -1 if lab == 'j-' else 0) if x == (k, k) else 0))
    for t in range(n - 1):
        gens.append(vec(lambda x, lab, t=t: 1 if (x == (t + 1, t) and lab in ('i-', 'j+')) else 0))
    for t in range(n - 1):
        gens.append(vec(lambda x, lab, t=t: 1 if (x == (t, t + 1) and lab in ('j-', 'i+')) else 0))
    return V, gens


def is_state(Lam, Q):
    return all(all(v == 0 for v in matvec(Lam, matvec(Q, k))) for k in nullspace(Lam, len(Q)))


def main():
    T = Tally("check_whole_board")
    print("S13 the whole board: the two readings are a state only for laws blind to the side")
    for n in range(3, NMAX + 1):
        V, basis = closing(n, readings(n)['rows+columns'])
        _, gens = family(n)
        T.check(f"S13 n={n}: closing laws = (row moves by a rule of the row) + (column moves by a rule of the column), "
                f"dimension 4(n-1)", same_span(basis, gens, len(V)) and len(basis) == 4 * (n - 1), f"dim {len(basis)}")
    V, basis = closing(2, readings(2)['rows+columns'])
    T.check("S13 boundary: for n=2 there are further closing laws (dimension 6 against 4)", len(basis) == 6)
    for n in range(3, min(NMAX, 5) + 1):
        V = variables(n)
        a = [F(random.randint(1, 9), 3) for _ in range(n)]
        b = [F(random.randint(1, 9), 3) for _ in range(n)]

        def rate(x, lab, contrast):
            i, j = x
            base = a[i] if lab[0] == 'i' else b[j]
            if contrast and i < j:                           # a different pace on the inside
                base = base * 2
            return base
        Q0 = gen(n, V, [rate(x, lab, False) for (x, lab, y) in V])
        Q1 = gen(n, V, [rate(x, lab, True) for (x, lab, y) in V])
        Lam = readings(n)['rows+columns']
        T.check(f"S13 n={n}: one rule on both sides is a state; the same rule at double pace on the inside is not",
                is_state(Lam, Q0) and not is_state(Lam, Q1))
    n = 4
    V, basis = closing(n, readings(n)['rows+columns'])
    _, gens = family(n, 'outside_only')
    T.planted("S13 with the claim 'a rule may hold on the outside only'", same_span(basis, gens, len(V)))
    print("S14 the whole board: the lumped Two-points count; one rule on both sides, any share at the surface")
    for n in range(2, NMAX + 1):
        V, basis = closing(n, readings(n)['two points'])
        _, gens = family_two(n)
        T.check(f"S14 n={n}: closing laws = one profile for every move + the surface cell's share each way + contact on each side, "
                f"dimension 6(n-1)", same_span(basis, gens, len(V)) and len(basis) == 6 * (n - 1), f"dim {len(basis)}")
    for n in range(3, min(NMAX, 5) + 1):
        V = variables(n)
        p = [F(random.randint(1, 9), 3) for _ in range(n)]
        q = [F(random.randint(1, 9), 3) for _ in range(n)]
        share = [F(random.randint(0, 4), 4) for _ in range(n)]            # share of the surface cell's moves going outside

        def rate(x, lab, contrast):
            i, j = x
            k = i if lab[0] == 'i' else j
            base = p[k] if lab[1] == '+' else q[k]
            if i == j:
                return 2 * base * (share[i] if lab[0] == 'i' else 1 - share[i])
            if contrast and i < j:
                base = base * 2
            return base
        Lam = readings(n)['two points']
        Q0 = gen(n, V, [rate(x, lab, False) for (x, lab, y) in V])
        Q1 = gen(n, V, [rate(x, lab, True) for (x, lab, y) in V])
        T.check(f"S14 n={n}: one rule on both sides with any share at the surface is a state; a double pace on the inside is not",
                is_state(Lam, Q0) and not is_state(Lam, Q1))
    V, basis = closing(4, readings(4)['two points'])
    _, gens = family_two(4, 'no_share')
    T.planted("S14 with the claim 'the surface cell must send equally to both sides'", same_span(basis, gens, len(V)))
    for n in range(4, NMAX + 1):
        V, basis = closing(n, readings(n)['both sides'])
        T.check(f"recorded (not a theorem): a reading for each side kept apart, n={n}: closing laws have dimension n-1",
                len(basis) == n - 1, f"dim {len(basis)}")
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
