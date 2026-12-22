"""Independently test a rational member of the nonoccupation stationary family."""
from fractions import Fraction as F
from itertools import product

# t = delta = log(2), e^(2h) = cosh(3t)/cosh(t) = 13/4.
words = list(product((1, -1), repeat=4))
frequencies = (1, 4, 2, 3)
x = (1, 1, -1, -1)
y = tuple(-i for i in x)
r = F(13, 4)
X = [[F(0) for _ in words] for _ in words]
for index, z in enumerate(words):
    energy = sum(a*b for a,b in zip(frequencies,z))
    X[index][index] = F(2)**energy * (r if z[0]*z[1] == 1 else 1)
ix, iy = words.index(x), words.index(y)
X[ix][ix] = X[iy][iy] = r * F(5,4)
X[ix][iy] = X[iy][ix] = r * F(3,4)
Xscaled_min_eigenvalue_pair = X[ix][ix] - X[ix][iy]
assert Xscaled_min_eigenvalue_pair > 0

# Jordan-Wigner strings: X flip and Y flip differ in conjugation by z_i w_i.
K = [[F(0) for _ in words] for _ in words]
for i, z in enumerate(words):
    for j, w in enumerate(words):
        for mode in range(4):
            zz = z[:mode] + (-z[mode],) + z[mode+1:]
            ww = w[:mode] + (-w[mode],) + w[mode+1:]
            parity = (-1)**(sum(a < 0 for a in z[:mode])+sum(a < 0 for a in w[:mode]))
            K[words.index(zz)][words.index(ww)] += parity * F(1+z[mode]*w[mode],2) * X[i][j]
assert all(K[i][j] == 0 for i in range(16) for j in range(16) if i != j)
assert K[ix][ix] == K[iy][iy] == F(66625,256)
assert X[ix][iy] == F(39,16)
comm = [[sum(X[i][k]*K[k][j]-K[i][k]*X[k][j] for k in range(16)) for j in range(16)] for i in range(16)]
assert not any(map(any,comm))
print("Xxy =", X[ix][iy], "Kxx = Kyy =", K[ix][ix], "min X resonant block eigenvalue =", Xscaled_min_eigenvalue_pair)
print("zero commutator entries:", sum(c == 0 for row in comm for c in row), "/", 16**2)
