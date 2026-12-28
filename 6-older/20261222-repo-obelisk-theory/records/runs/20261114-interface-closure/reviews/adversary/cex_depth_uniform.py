"""Counterexamples to two 'Computed' sentences read as universal (tracker #226 adversary).

(A) STATEMENTS I4b: "for laws the same all along the surface the outside's mass alone already needs all
    2n - 1 depth numbers"; RESULTS section 1: "For the natural family above it needs all 2n - 1".
    Here: n = 3, links only, every one of the 24 links at a positive rate, the same all along the surface,
    irreducible; the outside's mass alone needs only 4 < 5 numbers.
(B) STATEMENTS I9 (e): "For laws of links and paired moves the same all along the surface in how they change
    depth, the least is still 2n - 1"; RESULTS section 6 "the count is still 2n - 1".
    Here: n = 4, links and paired moves, nothing straight across, the same all along the surface, irreducible,
    amounts both ways through the surface, the two sides governed by different rates; the two sector
    masses need only 6 < 7 numbers.
Construction: a column eigenvector v of the chain on depths with h_O v = 0 (and h_I v = 0 for B); the
eigen-equations are linear in the depth totals, solved by hand."""
from fractions import Fraction as F
from la import *
from board_mine import *

def report(n, tot, paired, label):
    rates = depth_uniform_from_totals(n, tot, paired)
    N = n * n
    Q = generator(N, rates)
    C = cells(n)
    st = any(r > 0 and straight(C[x], C[y]) for (x, y), r in rates.items())
    chiO = indicator(n, lambda c: sector(c) == 'O'); chiI = indicator(n, lambda c: sector(c) == 'I')
    dO = len(krylov([chiO], Q)[0]); dOI = len(krylov([chiO, chiI], Q)[0])
    O = [idx(n, c) for c in C if sector(c) == 'O']; I = [idx(n, c) for c in C if sector(c) == 'I']
    DO = exit_radius(N, rates, O)[0]; DI = exit_radius(N, rates, I)[0]
    nlinks = sum(1 for c in C for e in neighbours(n, c, False))
    poslinks = sum(1 for c in C for e in neighbours(n, c, False) if rates.get((idx(n, c), idx(n, e)), 0) > 0)
    print(f'{label}: n={n}, paired={paired}, irreducible={irreducible(N, rates)}, depth numbers closed={is_closed(depth_rows(n), Q)}, '
          f'straight-across rate present={st}, links at positive rate {poslinks}/{nlinks}, D_O={DO}, D_I={DI}')
    print(f'   least closed observation containing the outside mass alone: {dO} (2n-1 = {2*n-1})')
    print(f'   least closed observation containing both sector masses:     {dOI} (2n-1 = {2*n-1}; I4 bound D_O+D_I+3 = {DO+DI+3})')
    return dO, dOI

# (A) n = 3, links.  Depth totals solved from v = (v_-2..v_2) = (-1/2, -1/2, 1, 1, -1), eigenvalue -2.
totA = {(2, 1): F(1), (1, 2): F(1), (1, 0): F(1), (0, 1): F(1), (0, -1): F(1),
        (-1, 0): F(2), (-1, -2): F(1), (-2, -1): F(3)}
dO, dOI = report(3, totA, False, '(A)')
assert dO == 4 and dOI == 5

# (B) n = 4, links + paired moves, none straight across.  v = (0,0,0,0,1,-2,1) on depths -3..3, eigenvalue -4.
totB = {(1, 2): F(1), (1, 0): F(2), (2, 3): F(1), (2, 1): F(1), (2, 0): F(1), (3, 2): F(1), (3, 1): F(1),
        (0, 1): F(1), (0, -1): F(2),
        (-1, -2): F(2), (-1, 0): F(1), (-2, -3): F(1), (-2, -1): F(2), (-2, 0): F(1), (-3, -2): F(2), (-3, -1): F(1)}
dO, dOI = report(4, totB, True, '(B)')
assert dOI == 6
print('both counterexamples reproduce')

# (C) n = 4 again: a second eigenvector supported on the inside, (1, -2, 1) on depths -1, -2, -3, with
# inside totals different from the outside's (eigenvalue -6).  Then the least is 5 = 2D + 3, the I9 optimum,
# reached by a law the same all along the surface with every one of the 48 links positive.
totC = dict(totB)
totC.update({(-1, -2): F(1), (-1, 0): F(4), (-2, -3): F(2), (-2, -1): F(1), (-2, 0): F(2),
             (-3, -2): F(1), (-3, -1): F(1)})
dO, dOI = report(4, totC, True, '(C)')
assert dOI == 5
print('(C) reproduces: a depth-uniform paired-move law attains 2D+3 = 5 at n = 4')
