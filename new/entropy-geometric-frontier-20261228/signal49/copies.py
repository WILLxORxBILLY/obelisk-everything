"""Exact acquisition controls for the stipulated 120-level carrier."""
from fractions import Fraction as Q
from math import comb

assert __debug__
alpha, x = Q(1, 15), Q(1, 20)
r2 = x*x/35
cap = Q(1, 100)
least = (1-x)**2/(120*(1+r2))
blind = alpha**2 + Q(256, 255)*least
assert blind > cap
assert Q(1, 118)**2 > r2
assert (alpha+Q(2, 118)+r2)**2 < cap
print("minimum squared coordinate", least, "nonexclusive message lower bound", blind)
p = (1+2*x)**2/(225*(1+r2))
r = Q(5, 7)*(14+x)**2/(225*(1+r2))
R = p + r
C = ((alpha+Q(4, 15)*x+r2/3)/(1+r2))**2
assert R == Q(132731, 210015)
assert C == Q(11296321, 1764252009)
assert alpha > Q(4, 15)*x+r2
assert (alpha+r2)**2 < C < cap
print("projected probability", R, "matched false", C)

# Directly contract the extremizing rational witness in one charged direction.
# W entries are -35 at d and +5 or -5 according to the signs elsewhere.
z = [1] + [1]*63 + [-1]*56
w = [-35] + [5]*63 + [-5]*56
state = [35+x*v for v in w]
signed = [v*k for v, k in zip(state, z, strict=True)]
def dot(a, b):
    return sum(x*y for x, y in zip(a, b, strict=True))
norm = dot(state, state)
assert sum(w) == 0 and dot(w, w) == 120*35
assert min(state)**2/norm == least
assert sum(signed)**2/(120*norm) == p
assert dot(signed, w)**2/(120*35*norm) == r
assert (dot(signed, state)/norm)**2 == C

for t in (0, 1, 172, 173):
    false = (R+t*C)/(t+1)
    assert (false <= cap) == (t >= 173)
    dim = comb(t+35, 35)
    print("copies", t, "worst false", false, "program span", dim,
          "lossless qubits", (dim-1).bit_length())
    if t == 0:
        assert Q(1, t+1) > Q(4, 7)
        continue
    for e, m in ((Q(1), Q(1)), (Q(1, t+1), Q(4, 7)), (Q(0), Q(13, 28))):
        d = Q(0) if e == 1 else (m-e)/(1-e)
        assert 0 <= d <= 1 and e+(1-e)*d == m
assert C < R and (comb(208, 35)-1).bit_length() == 133
b = (cap-p)/r
assert 0 < b < Q(4, 7)
emin = r2*(1-b)/(1+r2)
assert (1-emin)*(1+r2) == 1+r2*b
assert p + b*r == cap and 0 < emin < Q(1, 14001)
print("minimum miss at cap with no calibration", emin)
