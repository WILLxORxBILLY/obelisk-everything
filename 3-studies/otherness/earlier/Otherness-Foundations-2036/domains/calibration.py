"""Independent exact algebra checks. All units normalized as in the studies."""
from fractions import Fraction as Q
from itertools import product

if not __debug__:
    raise RuntimeError("Enable assertions")


class Jet:
    """Value and derivative at an input point, over the rational numbers."""
    def __init__(self, val, slope=0):
        self.v, self.s = Q(val), Q(slope)

    def __add__(self, t):
        return Jet(self.v + t.v, self.s + t.s)

    def __mul__(self, t):
        return Jet(self.v * t.v, self.v * t.s + self.s * t.v)

    def __pow__(self, n):
        return Jet(self.v**n, self.s * n * self.v**(n-1))


x = Jet(1, 1)
z = x**-6
eta = z**2 * (z**2 + (Jet(1) + Jet(-1)*z)**4)**-1
for a, b, n in product([2, 4, 5], [-2, 0, 1, 4], [1, 2, 7, 31]):
    strain = eta**n * (Jet(a) + Jet(Q(a+b, 2)) * (z + Jet(-1)))
    energy = x**-3 + Jet(3)*x + x**3 * strain
    assert (energy.v, energy.s) == (4+a, -3*b)
print("48 exact energy jets H(1)=4+alpha, H'(1)=-3 beta")

for a, b in [(4, 0), (4, 4)]+[(Q(2)+j, -(Q(6)+j)/3) for j in range(50)]:
    rho = Q(4)+a
    k = 2/(rho+b)
    L = 3-k*rho
    assert -1 + L == k*b
    assert abs(b) <= rho
    if b < 0:
        assert L == 0 and k == 3 / rho
    # Q = hbar and a_radius = 1. area here is in units of pi.
    area = k / 4
    null_integral = (rho+b) / 2
    assert area * null_integral == Q(1, 4)
    if b >= 0:
        print("alpha, beta, K, Lambda*a^2, area/pi", a, b, k, L, area)
print("50 fixed-Lambda cases passed")

# Half turn in the momentum x,y plane. At p0=q0=1 a single flux
# component (00) tests whether gains from disconnected reactions agree.
p, q = (Q(1), Q(1,2), Q(0), Q(0)), (Q(1), Q(0), Q(1,2), Q(0))
def turn(v):
    t,x,y,z=v
    return t,y,x,-z
assert turn(p) == q and turn(q) == p
def packet(v):
    return tuple(i*j/v[0] for i in v for j in v)
P, R = packet(p), packet(q)
assert P[0]*R[1] - P[1]*R[0] != 0
for a,b in product(range(-5,6),repeat=2):
    assert (a*P[0] == b*R[0]) == (a==b)
    if all(a*f == b*g for f,g in zip(P,R)):
        assert a==b==0
print("Packet lines independent. Half-turn and 121 scalar examples passed")

# Fixed-reader fidelity gives exactly the required reciprocal sum.
for n in (4,6,8):
    D = 1 << n
    N = D-1
    for beta in (Q(99,100), Q(99999747149173637035, 10**20)):
        eps = Q(N,D)*(1-beta)
        f = 1 - eps / (1 + (Q(4,3) - Q(D,N))*eps)
        b = 1 - Q(4,3)*(1 - f)
        assert f > 1-eps
        assert D//4 - 1 + (3*D//4)/b == N/beta
print("Fixed-reader reciprocal strength passed at all six rational examples")
