"""Checks for RESULTS.md §2 (own readings): the two pairings on 2x2 real symmetric matrices.

M(x, y, t) = [[t + x, y], [y, t - x]].  Euclidean pairing <<c,p>> = t_c t_p + x_c.x_p,
Lorentzian eta(c,p) = t_c t_p - x_c.x_p.  Claims checked on random points:
  (a) <<c,p>> = tr(M_c M_p) / 2                      (trace form, Boyd-Vandenberghe Ex. 2.24)
  (b) eta(c,p) = tr(M_c adj M_p) / 2 = det-polarization  (Baez-Huerta Prop. 5, sign flipped)
  (c) adj M(x, y, t) = M(-x, -y, t): the adjugate is the half-turn about the axis
  (d) the half-turn has determinant +1 (a rotation, not a mirror reflection)
  (e) for a fixed nondegenerate symmetric form B, S*_B = B^{-1} S*_Euc (Gouveia-Lourenco (2.4),
      extended to indefinite B): sampled membership agrees.
Standard library only.
"""
import random

random.seed(20261024)


def M(x, y, t):
    return [[t + x, y], [y, t - x]]


def tr_prod(a, b):
    return sum(a[i][k] * b[k][i] for i in range(2) for k in range(2))


def adj(m):
    return [[m[1][1], -m[0][1]], [-m[1][0], m[0][0]]]


def det(m):
    return m[0][0] * m[1][1] - m[0][1] * m[1][0]


worst = [0.0] * 3
for _ in range(20000):
    c = [random.uniform(-2, 2) for _ in range(3)]
    p = [random.uniform(-2, 2) for _ in range(3)]
    Mc, Mp = M(*c), M(*p)
    euc = c[2] * p[2] + c[0] * p[0] + c[1] * p[1]
    lor = c[2] * p[2] - c[0] * p[0] - c[1] * p[1]
    worst[0] = max(worst[0], abs(tr_prod(Mc, Mp) / 2 - euc))
    worst[1] = max(worst[1], abs(tr_prod(Mc, adj(Mp)) / 2 - lor))
    pol = (det([[Mc[i][j] + Mp[i][j] for j in range(2)] for i in range(2)]) - det(Mc) - det(Mp)) / 2
    worst[1] = max(worst[1], abs(pol - lor))
    A, B = adj(Mp), M(-p[0], -p[1], p[2])
    worst[2] = max(worst[2], max(abs(A[i][j] - B[i][j]) for i in range(2) for j in range(2)))
print("(a) max |tr(McMp)/2 - euclid|       =", f"{worst[0]:.2e}")
print("(b) max |tr(Mc adj Mp)/2 - lorentz| =", f"{worst[1]:.2e}  (also det-polarization)")
print("(c) max |adj M(p) - M(halfturn p)|  =", f"{worst[2]:.2e}")
print("(d) det diag(-1,-1,1) =", (-1) * (-1) * 1)

# (e) dual of a random finite set S of vectors under the Lorentzian form J = diag(-1,-1,1)
# equals J applied to the Euclidean dual; test membership of random v.
agree = total = 0
for _ in range(400):
    S = [[random.uniform(-1, 1) for _ in range(3)] for _ in range(3)]
    for _ in range(25):
        v = [random.uniform(-1, 1) for _ in range(3)]
        in_lor = all(v[2] * s[2] - v[0] * s[0] - v[1] * s[1] >= 0 for s in S)
        Jv = [-v[0], -v[1], v[2]]
        in_euc_of_Jv = all(Jv[0] * s[0] + Jv[1] * s[1] + Jv[2] * s[2] >= 0 for s in S)
        agree += in_lor == in_euc_of_Jv
        total += 1
print(f"(e) v in S*_Lorentz  <=>  Jv in S*_Euclid : {agree} of {total}")
