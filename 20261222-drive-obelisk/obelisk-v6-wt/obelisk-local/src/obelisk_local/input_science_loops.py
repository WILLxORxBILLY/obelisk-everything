"""Pure calculations from pinned v6 engine modules, with demonstration drivers removed."""

from fractions import Fraction as F


# dynamics/port_loops.py
def c(re, im=0):
    return (F(re), F(im))


def cadd(a, b):
    return (a[0] + b[0], a[1] + b[1])


def cmul(a, b):
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def conj(a):
    return (a[0], -a[1])


def mat(rows):
    return [[x if isinstance(x, tuple) else c(x) for x in r] for r in rows]


def mm(A, B):
    n, m, k = len(A), len(B), len(B[0])
    out = []
    for i in range(n):
        row = []
        for j in range(k):
            s = c(0)
            for l in range(m):
                s = cadd(s, cmul(A[i][l], B[l][j]))
            row.append(s)
        out.append(row)
    return out


_ONE = c(1)


def madd(A, B, sa=_ONE, sb=_ONE):
    return [[cadd(cmul(sa, A[i][j]), cmul(sb, B[i][j])) for j in range(len(A[0]))] for i in range(len(A))]


def dag(A):
    return [[conj(A[j][i]) for j in range(len(A))] for i in range(len(A[0]))]


def kron(A, B):
    n, m = len(A), len(B)
    return [[cmul(A[i // m][j // m], B[i % m][j % m]) for j in range(n * m)] for i in range(n * m)]


def eye(n):
    return [[c(1) if i == j else c(0) for j in range(n)] for i in range(n)]


def scal(s, A):
    return [[cmul(s, x) for x in r] for r in A]


I2 = eye(2)
X = mat([[0, 1], [1, 0]])
Y = mat([[0, c(0, -1)], [c(0, 1), 0]])
Z = mat([[1, 0], [0, -1]])
P0 = mat([[1, 0], [0, 0]])
P1 = mat([[0, 0], [0, 1]])

U = kron(Z, I2)
V = kron(X, I2)
Wz = kron(Y, Z)
Wx = kron(Y, X)


def proj(A, sign):
    return scal(c(F(1, 2)), madd(eye(4), A, c(1), c(sign)))


def is_zero(A):
    return all(x == c(0) for r in A for x in r)


def eq(A, B):
    return is_zero(madd(A, B, c(1), c(-1)))


def anticommute(A, B):
    return is_zero(madd(mm(A, B), mm(B, A)))


def S(A):
    return madd(I2, A, c(1), c(0, -1))


def internal_channel(K_list):
    """The map on the internal Bloch vector of sigma, with the port prepared in |0>, summed over K."""
    out = {}
    for name, sig in (("I", I2), ("X", X), ("Y", Y), ("Z", Z)):
        rho = kron(P0, sig)
        acc = scal(c(0), eye(4))
        for K in K_list:
            acc = madd(acc, mm(mm(K, rho), dag(K)))
        # internal part: partial trace over the port
        red = [[cadd(acc[i][j], acc[2 + i][2 + j]) for j in range(2)] for i in range(2)]
        # coordinates on Paulis: tr(P red)/2
        out[name] = {
            q: str(sum(((cmul(Pm[a][b], red[b][a])[0]) for a in range(2) for b in range(2)), F(0)) / 2)
            for q, Pm in (("I", I2), ("X", X), ("Y", Y), ("Z", Z))
        }
    return out
