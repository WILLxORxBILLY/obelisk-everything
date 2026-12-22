"""Exact checks for T5 (agent-written, alpha-trion, 2026-11-11; tracker #163).

Rational arithmetic only (fractions), Python standard library, no installs, no data.
Run: python3 -I records/runs/20261111-theorist-check/t5_checks.py
Every check asserts; the script prints one line per check and "ALL T5 CHECKS PASS".
"""
from fractions import Fraction as Fr
from itertools import product


def ok(name, cond):
    assert cond, name
    print("ok  ", name)


def rank(rows):
    """Rank of a matrix of Fractions by exact Gaussian elimination."""
    m = [list(map(Fr, r)) for r in rows]
    r = 0
    ncol = len(m[0]) if m else 0
    for c in range(ncol):
        piv = next((i for i in range(r, len(m)) if m[i][c] != 0), None)
        if piv is None:
            continue
        m[r], m[piv] = m[piv], m[r]
        for i in range(len(m)):
            if i != r and m[i][c] != 0:
                f = m[i][c] / m[r][c]
                m[i] = [a - f * b for a, b in zip(m[i], m[r])]
        r += 1
    return r


# 1. lattice rule, rectangle increment, product of differences
def rect(phi, i, j, i2, j2):
    return phi(i2, j2) - phi(i2, j) - phi(i, j2) + phi(i, j)


s = lambda i, j: Fr(i + j)
ok("1a i+j: every rectangle increment on [-3,3]^2 vanishes",
   all(rect(s, i, j, i2, j2) == 0 for i, j, i2, j2 in product(range(-3, 4), repeat=4)))
ok("1b i+j: product of the two one-step differences is 1 on every unit square",
   all((s(i + 1, j) - s(i, j)) * (s(i, j + 1) - s(i, j)) == 1 for i, j in product(range(-3, 4), repeat=2)))

# 1c slice region {i<=N, j<N, N<=i+j}: a field obeying the rule on contained squares splits,
# with the top row and outer column fixing it.
N = 6
inS = lambda i, j: 0 <= i <= N and 0 <= j < N and i + j >= N
F = {i: Fr(i * i, 3) - i for i in range(N + 1)}
G = {j: Fr(7 * j, 5) + j ** 3 for j in range(N)}
phi = {(i, j): F[i] + G[j] for i in range(N + 1) for j in range(N) if inS(i, j)}
ok("1c split field obeys the rule on every contained unit square",
   all(phi[(i + 1, j + 1)] == phi[(i + 1, j)] + phi[(i, j + 1)] - phi[(i, j)]
       for (i, j) in phi if inS(i + 1, j + 1)))
ok("1d top row and outer column reconstruct it: phi(i,j) = phi(i,N-1) + phi(N,j) - phi(N,N-1)",
   all(phi[(i, j)] == phi[(i, N - 1)] + phi[(N, j)] - phi[(N, N - 1)] for (i, j) in phi))
# points of the region lying in no contained unit square
def in_some_square(i, j):
    for a, b in [(i, j), (i - 1, j), (i, j - 1), (i - 1, j - 1)]:
        if all(inS(x, y) for x, y in [(a, b), (a + 1, b), (a, b + 1), (a + 1, b + 1)]):
            return True
    return False
lonely = sorted(p for p in phi if not in_some_square(*p))
ok("1e only (1,N-1) and (N,0) lie in no contained unit square", lonely == [(1, N - 1), (N, 0)])

# 1f ring (3x3 minus centre): e00 - e01 + e21 - e20 = 1 for phi but 0 for any split
ring = [(i, j) for i in range(3) for j in range(3) if (i, j) != (1, 1)]
ind = lambda i, j: 1 if (i, j) == (0, 0) else 0
ok("1f ring: no unit square inside; alternating sum of indicator is 1 (any split gives 0)",
   not any(all(p in ring for p in [(a, b), (a + 1, b), (a, b + 1), (a + 1, b + 1)])
           for a in range(2) for b in range(2))
   and ind(0, 0) - ind(0, 1) + ind(2, 1) - ind(2, 0) == 1)

# 7. loop sums vanish for any field; i*j violates the rule
p = lambda i, j: Fr(i * j)
ok("7a loop sum of differences of i*j round every unit square is 0",
   all((p(i + 1, j) - p(i, j)) + (p(i + 1, j + 1) - p(i + 1, j)) - (p(i + 1, j + 1) - p(i, j + 1))
       - (p(i, j + 1) - p(i, j)) == 0 for i, j in product(range(-3, 4), repeat=2)))
ok("7b i*j violates the lattice rule (rectangle increment 1 on every unit square)",
   all(rect(p, i, j, i + 1, j + 1) == 1 for i, j in product(range(-3, 4), repeat=2)))

# 2. ranks
T = [[F[i] + G[j] for j in range(N)] for i in range(N + 1)]
ok("2a split table rank <= 2 (here exactly 2)", rank(T) == 2)
ok("2b i*j table on 3x3 has rank 1 and is not additive",
   rank([[i * j for j in range(3)] for i in range(3)]) == 1 and rect(p, 0, 0, 1, 1) != 0)
a = [Fr(1), Fr(2), Fr(5, 3)]
b = [Fr(3), Fr(1, 7), Fr(4)]
U = [[ai * bj for bj in b] for ai in a]
ok("2c positive rank-one table: rank 1, all 2x2 minors 0",
   rank(U) == 1 and all(U[i][j] * U[k][l] - U[i][l] * U[k][j] == 0
                       for i, k in product(range(3), repeat=2) for j, l in product(range(3), repeat=2)))

# 3. observability
def matmul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def stack(C, A, n):
    rows, P = [], [[Fr(int(i == j)) for j in range(len(A))] for i in range(len(A))]
    for _ in range(n):
        rows += matmul(C, P)
        P = matmul(A, P)
    return rows

C = [[Fr(1), Fr(1)]]
D = [[Fr(1), Fr(0)], [Fr(0), Fr(2)]]       # C-051's law2: second part doubles
I2 = [[Fr(1), Fr(0)], [Fr(0), Fr(1)]]
ok("3a C=(1,1), A=diag(1,2): stack of 2 moments has rank 2", rank(stack(C, D, 2)) == 2)
ok("3b A=I: stack has rank 1 at any number of moments", all(rank(stack(C, I2, n)) == 1 for n in range(1, 6)))
S3 = [[Fr(0), Fr(1), Fr(0)], [Fr(0), Fr(0), Fr(1)], [Fr(0), Fr(0), Fr(0)]]   # nilpotent shift
C3 = [[Fr(1), Fr(0), Fr(0)]]   # reads the first part; the law moves part k+1 into part k
ok("3c Cayley-Hamilton: ranks of stacks stop growing at n = dim (here 3, shift law)",
   [rank(stack(C3, S3, n)) for n in range(1, 7)] == [1, 2, 3, 3, 3, 3])
C3b = [[Fr(0), Fr(0), Fr(1)]]   # reads the last part, which the law empties
ok("3d same shift law read at the other end never determines (rank 1 for all n)",
   [rank(stack(C3b, S3, n)) for n in range(1, 7)] == [1] * 6)

# 4. ledger example (paper example only): two patches, one place, store deviations decay at
# rates mu1, mu2; the return at the place is c*(k1*e1(t) + k2*e2(t)). Value and slope at t=0:
# [[k1, k2], [-mu1 k1, -mu2 k2]] has determinant k1 k2 (mu1 - mu2).
def det2(M):
    return M[0][0] * M[1][1] - M[0][1] * M[1][0]
k1, k2, mu1, mu2 = Fr(1, 2), Fr(1, 3), Fr(3, 2), Fr(5, 4)
ok("4a distinct rates: initial split read from value and slope (det = k1 k2 (mu1 - mu2) != 0)",
   det2([[k1, k2], [-mu1 * k1, -mu2 * k2]]) == k1 * k2 * (mu1 - mu2) != 0)
ok("4b equal patches (k1=k2, mu1=mu2): only the sum is read (det 0)",
   det2([[k1, k1], [-mu1 * k1, -mu1 * k1]]) == 0)

# 5. two-point recovery, profile 1/(1+s^2): squared separations
def sepsq(p, q):
    return sum((x - y) ** 2 for x, y in zip(p, q))
q = [(Fr(0), Fr(0), Fr(0)), (Fr(0), Fr(0), Fr(1, 2))]
P = [(Fr(2), Fr(0), Fr(0)), (Fr(2), Fr(0), Fr(1, 2))]
K = [[1 / (1 + sepsq(pa, qb)) for qb in q] for pa in P]
ok("5a table is [[1/5, 4/21], [4/21, 1/5]], det 41/11025",
   K == [[Fr(1, 5), Fr(4, 21)], [Fr(4, 21), Fr(1, 5)]] and det2(K) == Fr(41, 11025))
ok("5b inside points in the cone, places outside it, below height 1",
   all(x * x + y * y <= (1 - h) ** 2 and 0 <= h <= 1 for x, y, h in q)
   and all(x * x + y * y > (1 - h) ** 2 and 0 <= h < 1 for x, y, h in P))
qm = [(Fr(0), Fr(1, 2), Fr(0)), (Fr(0), Fr(-1, 2), Fr(0))]   # mirror pair across y = 0
Pm = [(Fr(2), Fr(0), Fr(0)), (Fr(3), Fr(0), Fr(1, 4))]       # places on the slice plane y = 0
Km = [[1 / (1 + sepsq(pa, qb)) for qb in qm] for pa in Pm]
ok("5c mirror pair read in the plane: equal columns, rank 1, weighting (1,-1) hidden",
   rank(Km) == 1 and all(r[0] - r[1] == 0 for r in Km))
# inscribed ball for the classical harmonic example: radius 2/5 centred on the axis at 2/5
ok("5d ball of radius 2/5 at height 2/5 fits in the cone: (1-2/5)^2/2 >= (2/5)^2",
   (1 - Fr(2, 5)) ** 2 / 2 >= Fr(2, 5) ** 2)

# 6. deformation (h, r) -> ((1-s) h, (1-s) r + s) keeps the cell region
grid = [Fr(k, 8) for k in range(0, 8)]
rs = [Fr(k, 4) for k in range(0, 13)]
okq = lambda h, r: 0 <= h < 1 and 1 - h <= r
ok("6a deformation stays in Q on a rational grid of points and times",
   all(okq((1 - s_) * h, (1 - s_) * r + s_) for h in grid for r in rs if okq(h, r)
       for s_ in [Fr(k, 10) for k in range(11)]))

print("ALL T5 CHECKS PASS")
