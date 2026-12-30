"""Exact finite checks for the range note. Run with python3 check.py."""
from collections import Counter
from fractions import Fraction as F
from itertools import product

if not __debug__:
    raise SystemExit("Checks require assertions enabled")

# The five Clifford generators XI, ZI, YX, YY, YZ in one choice of basis.
axes = ("XI", "ZI", "YX", "YY", "YZ")
all_axes = ["".join(w) for w in product("IXYZ", repeat=2) if w != ("I", "I")]
signs = (-1, 1)
P = list(product(axes, signs))
H = list(product(all_axes, signs))


def anti(a, b):
    return sum(x != y and "I" not in (x, y) for x, y in zip(a, b, strict=True)) % 2


def projections(x, y):
    a, u = x
    b, v = y
    if a == b:
        return (16, 64) if u == v else (0, 0)
    return (4, 16) if anti(a, b) else (12, 16)


def law(X, Y, pair):
    rows = [Counter(pair(x, y) for y in Y) for x in X]
    totals = sum(rows, Counter())
    mean = tuple(F(sum(key[i] * n for key, n in totals.items()), len(X)*len(Y))
                 for i in range(2))
    return rows, mean


hp, h = law(H, H, projections)
assert hp == [Counter({(16, 64): 1, (0, 0): 1, (4, 16): 16, (12, 16): 12})] * 30
assert h == (F(112, 15), F(256, 15))
assert law(P, H, projections)[1] == h
pp, p = law(P, P, projections)
assert pp == [Counter({(16, 64): 1, (0, 0): 1, (4, 16): 8})] * 10
assert p == (F(24, 5), F(96, 5))
print("H", *h, "P", *p, "H row", sorted(hp[0].items()))

# Dirac vectors below are stored divided by sqrt(2).
W = [tuple(s * int(i == j) for j in range(5)) for i in range(5) for s in signs]
C = list(product(signs, repeat=5))


def dot(x, y):
    return 2*sum(a*b for a, b in zip(x, y, strict=True))


def pair(x, y):
    d = (dot(x, x)-1)*(dot(y, y)-1)
    s = 4*max(0, (1+dot(x, y))**2-d)
    return s, 16*d+4*s


ww, w = law(W, W, pair)
cc, c = law(C, C, pair)
wc, cross = law(W, C, pair)
assert ww == [Counter({(32, 144): 1, (0, 16): 9})] * 10
assert cc == [Counter({(160, 1936): 1, (0, 1296): 31})] * 32
assert wc == [Counter({(0, 144): 32})] * 10
assert w == (F(16, 5), F(144, 5)) and c == (5, 1316) and cross == (0, 144)
print("W", *w, "C", *c, "W-C", *cross)


def value(point, k):
    return point[0]+k*point[1]


assert value(w, F(1, 8)) == F(34, 5)
assert value(w, F(1, 6)) == value(p, F(1, 6)) == 8
assert value(w, F(1, 36)) == value(cross, F(1, 36)) == 4
assert value(h, F(5, 4)) == value(p, F(5, 4)) == F(144, 5)
# For W-P, D=0, h^2=(1+sqrt(2) times signed overlap)^2.
# Symmetric signs cancel the irrational term exactly.
h2 = 1 + F(2, 5)
wp = (4*h2, 16*h2)
assert value(wp, F(3, 8)) == value(w, F(3, 8)) == 14


def mix(a, b, ab, q):
    return tuple((1-q)**2*x+2*q*(1-q)*z+q**2*y
                 for x, y, z in zip(a, b, ab, strict=True))


# Interpolation certificates. Each asserted mixture identity has degree at most 2.
for q in [F(0), F(1, 4), F(1)]:
    s, t = mix(w, c, cross, q)
    assert 5*s == 16-32*q+41*q*q and 5*t == 144+1152*q+5284*q*q
    s, t = mix(w, p, wp, q)
    assert 5*s == 16+24*q-16*q*q and 5*t == 144-64*q+16*q*q
    s, t = mix(h, p, h, q)
    assert 15*t == 256+32*q*q and 120*(t/256)-8 == q*q
    assert s + 5*t/4 == F(144, 5)

# The secant remainder is cubic after clearing the denominator.
for u in range(1, 5):
    assert ((u+1)*(2*(u*u+1)-5*(u-1)**2) + u*(u*u-9)
            == (u-1)*(3-u)*(2*u+1))

# The two rational identities have degree at most 4 after clearing
# denominators k*(49-44k)^2 or (8k-1)*(49-44k)^2 respectively.
def polynomial(k):
    return (1904*k*k+5272*k-2401, 44144*k*k+10072*k-3841)


for k in map(F, range(1, 6)):
    V = (24+96*k)/5
    R = 48*(1+4*k)/(49-44*k)
    for j, L in enumerate([V/k, (V-F(34, 5))/(k-F(1, 8))]):
        lhs = (24+R)**2-20*(V+(F(5, 4)-k)*L)
        assert lhs * (49-44*k)**2 * (k, 8*k-1)[j] == (24, 16)[j]*(5-4*k)*polynomial(k)[j]

for j, lo in enumerate([398168355, 202186435]):
    a, b = F(lo, 10**9), F(lo+1, 10**9)
    assert F(1, 6) < a < b < F(2, 5)
    assert polynomial(a)[j] < 0 < polynomial(b)[j]
    print("root", j, "between", a, "and", b)
print("All rational checks passed")
