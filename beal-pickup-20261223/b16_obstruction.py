"""Which prime blocks a symmetric collision?  The equations for symmetric pairs are linear in the
counts of B.  B exists over the integers only if the right side lies in the lattice spanned by the
columns; the denominators of its coordinates in a lattice basis name the blocking primes."""
from math import comb, gcd
from fractions import Fraction as Fr
from fpylll import IntegerMatrix, LLL

def factor(n):
    f, d = {}, 2
    while d * d <= n:
        while n % d == 0: f[d] = f.get(d, 0) + 1; n //= d
        d += 1
    if n > 1: f[n] = f.get(n, 0) + 1
    return f

def solve_rat(Mx, b):
    n = len(Mx); A = [[Fr(x) for x in row] + [Fr(bb)] for row, bb in zip(Mx, b)]
    for c in range(n):
        piv = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[piv] = A[piv], A[c]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c] / A[c][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return [A[i][n] / A[i][i] for i in range(n)]

def blocking(p, m, V, half):
    k = (p - 1) // 2
    cols = [[1] + [0] * k] + [[2] + [p * comb(v * v, j) for j in range(1, k + 1)] for v in range(1, V + 1)]
    b = [m] + [m * sum(comb(p * p * u * u, j) for u in half) for j in range(1, k + 1)]
    M = IntegerMatrix.from_matrix(cols); LLL.reduction(M)
    basis = [[M[i, j] for j in range(k + 1)] for i in range(M.nrows) if any(M[i, j] for j in range(k + 1))]
    y = solve_rat([[basis[i][j] for i in range(len(basis))] for j in range(k + 1)], b)
    den = 1
    for t in y: den = den * t.denominator // gcd(den, t.denominator)
    return factor(den)

if __name__ == "__main__":
    for half, m in [([1, 1, 1, 2, 3], 109), ([1, 2, 2, 2, 3], 109), ([1, 1, 1, 2, 3], 115), ([1, 1, 2, 2, 3], 120)]:
        print("p=11", half, m, "blocking primes:", blocking(11, m, 50, half))
    print("p=7 A0 m=39:", blocking(7, 39, 20, [1, 1, 2]), "(empty = no block)")
