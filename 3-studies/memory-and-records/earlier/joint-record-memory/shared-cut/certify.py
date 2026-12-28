"""Exact rational intervals for the constants in shared-cut.tex. Standard Python 3."""
from fractions import Fraction as Q
from math import isqrt


def log_range(x):
    """Bound ln x by scaling to [1,2] and using the atanh power series."""
    assert x > 0
    def series(t):
        assert 1 <= t <= 2
        v = (t - 1)/(t + 1)
        result = 2*sum(v**j/j for j in range(1, 66, 2))
        return result, result + 2*v**67/(67*(1-v*v))
    lower, upper = series(Q(2))
    shift = 0
    while x > 2:
        x /= 2
        shift += 1
    while x < 1:
        x *= 2
        shift -= 1
    a, b = series(x)
    return a + min(shift*lower, shift*upper), b + max(shift*lower, shift*upper)


def entropy(x):
    a, b = log_range(x)
    c, d = log_range(1-x)
    return -x*b-(1-x)*d, -x*a-(1-x)*c


def sqrt_range(x):
    scale = 10**28
    k = isqrt(x.numerator * scale**2 // x.denominator)
    assert Q(k, scale)**2 <= x < Q(k+1, scale)**2
    return Q(k,scale), Q(k+1,scale)


def exp_range(x):
    assert 0 < x < 3
    term = y = Q(1)
    for i in range(1, 60):
        term *= x/i
        y += term
    return y, y+term*x/60/(1-x/61)


log2 = log_range(Q(2))
target = Q("1.078066172757")
c0, c1 = (target*x for x in log2)
assert 0 < c0 < c1 < 1
a0, a1 = Q(".53555818654149"), Q(".53555818654151")
b0, b1 = Q(".01946846089537"), Q(".01946846089539")
assert Q(1,2) < a0 < a1 < 1-b1 and 0 < b0 < b1


def gradient(a,b):
    loga = log_range((1-a)/a)
    logb = log_range(b/(1-b))
    ra = sqrt_range(b/a)
    rb = sqrt_range(a/b)
    return ((loga[0]+c0*ra[0], loga[1]+c1*ra[1]),
            (logb[0]+c0*rb[0], logb[1]+c1*rb[1]))


lo, hi = gradient(a0,b0), gradient(a1,b1)
assert min(lo[0][0], lo[1][0]) > Q("1e-15")
assert max(hi[0][1], hi[1][1]) < -Q("1e-15")
upper = entropy(a0)[1]-entropy(b0)[0]-c0*(1-2*sqrt_range(a1*b1)[1])
assert upper < -Q("2e-13")
print("Stationary rectangle: both derivatives positive at lower corner, negative at upper.")
print("Upper bound for the profile in the rectangle is below -2e-13.")


def ratio(p, q):
    assert 0 < q < p <= Q(1,2)
    s = entropy(p)
    t = entropy(q)
    z = sqrt_range((1-p)*q)
    return ((s[0]-t[1])/((1-2*z[0])*log2[1]),
            (s[1]-t[0])/((1-2*z[1])*log2[0]))


rmin,rmax = ratio(Q(".46444181346"),Q(".01946846090"))
assert Q("1.078066172756") < rmin < rmax < target
assert ratio(Q(".46444"),Q(".01947"))[0] > Q("1.07806617265")
print("1.078066172756 < C_occ < 1.078066172757")
assert Q(".9275868") < 1/rmax < 1/rmin < Q(".9275869")
print("0.9275868 < explicit folded-degree to deficit ratio < 0.9275869")

# u tanh u = 1 is equivalent to (u-1)exp(2u) = u+1.
l = Q("1.1996786402577338")
u = Q("1.1996786402577339")
assert (l-1)*exp_range(2*l)[1] < l+1
assert (u-1)*exp_range(2*u)[0] > u+1
assert (l*l-1)*(2-u*u) > Q(23,100)
assert Q("1.91227328895") < 2*sqrt_range(l*l-1)[0]/log2[1]
assert 2*sqrt_range(u*u-1)[1]/log2[0] < Q("1.91227328896")
print("1.91227328895 < 2u*/(cosh(u*) ln 2) < 1.91227328896")

# Exact translated-filter degree and the rate-deficit comparison.
from math import comb
histogram = [comb(36,j)*(42-2*j)**2 for j in range(37)]
assert sum(histogram) == 72*2**36
assert sum(2*j*m for j,m in enumerate(histogram)) == 30*sum(histogram)
assert 30 < Q(99,100)*(36 - log_range(Q(37))[1]/log2[0])
print("The translated-filter mean degree is 30, below 0.99 (36 - log2 37).")
