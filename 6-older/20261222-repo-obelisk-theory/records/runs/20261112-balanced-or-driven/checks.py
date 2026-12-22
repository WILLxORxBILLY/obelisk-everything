# Copied into the run folder for reproducibility; run with python3 -I.
# tracker #164: exact rational checks of the balanced-or-driven statements (no network, no data).
from fractions import Fraction as F

def Q(k):
    n = len(k)
    # (Q u)_i = sum_j k[j][i] u_j - (sum_j k[i][j]) u_i
    return [[(k[j][i] if j != i else 0) - (sum(k[i][l] for l in range(n)) - k[i][i] if j == i else 0)
             for j in range(n)] for i in range(n)]

def netflow(k, u):
    n = len(k)
    return [sum(k[j][i]*u[j] - k[i][j]*u[i] for j in range(n)) for i in range(n)]

def step(t, k, u):
    nf = netflow(k, u)
    return [u[i] + t*nf[i] for i in range(len(u))]

def matmul(A, B):
    return [[sum(A[i][l]*B[l][j] for l in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]

def charpoly(A):
    # Faddeev-LeVerrier: returns c with det(xI - A) = sum c[m] x^(n-m)
    n = len(A)
    I = [[F(int(i == j)) for j in range(n)] for i in range(n)]
    M = [[F(0)]*n for _ in range(n)]
    c = [F(1)]
    for m in range(1, n+1):
        AM = matmul(A, M)
        M = [[AM[i][j] + c[-1]*I[i][j] for j in range(n)] for i in range(n)]
        AM = matmul(A, M)
        c.append(-sum(AM[i][i] for i in range(n)) / m)
    return c

def genmat(k):
    n = len(k)
    return [[netflow(k, [F(int(l == j)) for l in range(n)])[i] for j in range(n)] for i in range(n)]

def balanced(k, p):
    n = len(k)
    return all(k[i][j]*p[i] == k[j][i]*p[j] for i in range(n) for j in range(n))

def current(k, v):
    n = len(k)
    return [[k[i][j]*v[i] - k[j][i]*v[j] for j in range(n)] for i in range(n)]

h = F(3, 2)
print("== 1. triangle, forward 3/2, back 1")
tri = [[0, h, 1], [1, 0, h], [h, 1, 0]]
print("netFlow at even:", netflow(tri, [1, 1, 1]))
print("balanced vs even:", balanced(tri, [1, 1, 1]))
print("current 0->1, 1->2, 2->0:", current(tri, [1, 1, 1])[0][1], current(tri, [1, 1, 1])[1][2], current(tri, [1, 1, 1])[2][0])
print("cycle products fwd, back:", h**3, 1)
print("charpoly of Q:", charpoly(genmat(tri)))
x = [2, -1, -1]; y = [0, 1, -1]
print("Qx:", netflow(tri, x), " Qy:", netflow(tri, y))

print("== reviewer driven, real spectrum: k01=k10=1,k12=k21=1,k20=1,k02=0")
d = [[0, 1, 0], [1, 0, 1], [1, 1, 0]]
print("netFlow at (3,2,1):", netflow(d, [3, 2, 1]))
c = current(d, [3, 2, 1]); print("currents 0->1,1->2,2->0:", c[0][1], c[1][2], c[2][0])
print("charpoly Q:", charpoly(genmat(d)))

print("== 3. line, eases (1,1) vs (1,2)")
for b in (1, 2):
    L = [[0, 1, 0], [1, 0, b], [0, b, 0]]
    print("b =", b, "netFlow even:", netflow(L, [1, 1, 1]), "charpoly Q:", charpoly(genmat(L)))
L1 = [[0, 1, 0], [1, 0, 1], [0, 1, 0]]
print("line(1,1): Q(1,0,-1) =", netflow(L1, [1, 0, -1]), " Q(1,-2,1) =", netflow(L1, [1, -2, 1]))

print("== 4. ring of four, rates 1, step 49/100")
R = [[0, 1, 0, 1], [1, 0, 1, 0], [0, 1, 0, 1], [1, 0, 1, 0]]
t = F(49, 100)
for v in ([1, -1, 1, -1], [1, 0, -1, 0], [0, 1, 0, -1], [1, 1, 1, 1]):
    print(v, "->", step(t, R, [F(a) for a in v]))
print("charpoly P:", charpoly([[F(int(i == j)) + t*genmat(R)[i][j] for j in range(4)] for i in range(4)]))

print("== boundary: two places swap, tau=1")
S = [[0, 1], [1, 0]]
u = [F(1), F(0)]
for n in range(4):
    print(n, u); u = step(1, S, u)
print("== boundary: one-way loop of three, tau=1")
O = [[0, 1, 0], [0, 0, 1], [1, 0, 0]]
u = [F(1), F(0), F(0)]
for n in range(4):
    print(n, u); u = step(1, O, u)
print("== divergence: two places, tau=3, (1,-1):", step(3, S, [F(1), F(-1)]))

print("== drive_loop on a balanced law: path with drift, add eps loop current")
import math
p = [F(1), F(2), F(4)]
kb = [[0, 2, 1], [1, 0, 2], [F(1, 4), 1, 0]]
print("balanced vs p:", balanced(kb, p), netflow(kb, p))
eps = F(1, 3)
kd = [row[:] for row in kb]
kd[0][1] += eps/p[0]; kd[1][2] += eps/p[1]; kd[2][0] += eps/p[2]
print("perturbed netFlow at p:", netflow(kd, p), "balanced:", balanced(kd, p))
