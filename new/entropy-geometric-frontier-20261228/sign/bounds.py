"""Rational enclosures for the switch, its two radii, and the equilibrium."""
from fractions import Fraction as F
from math import isqrt
if not __debug__:
    raise RuntimeError("Enable assertions.")


def log_bounds(x):
    # x positive. Bound 2*atanh(y) by a geometric remainder.
    y = (x-1)/(x+1)
    assert abs(y) < 1
    u, total, k = y, F(0), 1
    while abs(u) > F(1,10**28):
        total += 2*u/k
        k += 2
        u *= y*y
    tail = 2*abs(u)/(k*(1-y*y))
    return total-tail, total+tail


def nml(x):
    a,b = log_bounds(x)
    return -x*b,-x*a


def gap(x):
    return tuple(map(sum, zip(nml(1+x),nml(1-2*x),nml(x))))


def binary(x):
    a,b = map(sum,zip(nml(x),nml(1-x)))
    c,d = log_bounds(F(2))
    return a/d,b/c


def root(x):
    k = 10**22
    a = F(isqrt(int(x*k*k)),k)
    b = a+F(1,k)
    assert a*a <= x < b*b
    return a,b


def show(label,L,U):
    assert L <= U
    k = 10**14
    a,b = (L*k).__floor__(),(U*k).__ceil__()
    assert b-a <= 3
    def put(u):
        return f"{u//k}.{u%k:014d}"
    print(label,"in",put(a),put(b))


l = F(461437475669907,10**15)
r = l + F(1,10**15)
assert gap(l)[0] > 0 > gap(r)[1]
assert F(2,5) < l < r < F(9,19)
show("Interior root",l,r)
show("Lower radius",root(1-(1-l)**2)[0],root(1-(1-r)**2)[1])
show("Upper radius",root(1-r*r)[0],root(1-l*l)[1])
lo,hi = root(F(1,2))
assert lo > 1-l
# h2 decreases above 1/2 and increases below 1/2.
P = 4+binary(hi)[0]/2, 4+binary(lo)[1]/2
N = 3+binary((1-hi)/2)[0], 3+binary((1-lo)/2)[1]
show("Positive equilibrium", *P)
show("Negative equilibrium", *N)
show("Excess",P[0]-N[1],P[1]-N[0])
# Information bound for the off-envelope example in the proof.
b = F(200,10001)
c = F(2,10001)
assert (1-c)**2+b*b == 1
assert 4+binary(b+c)[1]+(b+c)+2*c < F(42,10)
print("Unequal positive magnitudes at the equilibrium radius below 4.2 verified")
