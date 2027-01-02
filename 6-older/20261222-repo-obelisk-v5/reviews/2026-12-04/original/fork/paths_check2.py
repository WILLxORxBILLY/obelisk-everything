"""Second round of checks for the path write-up (scratch only)."""
import sympy as sp
from fractions import Fraction as F
import math

# 1. Which cone half-angles admit a polynomial harmonic field with zero normal flux?
#    Solid harmonic r^nu P_nu^m(cos th) e^{i m phi}; Neumann on the cone th = alpha
#    means d/dth P_nu^m(cos th) = 0 at th = alpha.
th = sp.symbols('theta', positive=True)
c = sp.cos(th)
print("polynomial modes with zero flux through a cone of half-angle alpha (0 < alpha < 90):")
for nu in range(1, 5):
    for m in range(0, nu + 1):
        P = sp.assoc_legendre(nu, m, sp.Symbol('u'))
        f = P.subs(sp.Symbol('u'), c)
        d = sp.simplify(sp.diff(f, th))
        roots = []
        for k in range(1, 900):
            a = k * math.pi / 1800
            b = (k + 1) * math.pi / 1800
            fa = float(d.subs(th, a)); fb = float(d.subs(th, b))
            if fa == 0 or fa * fb < 0:
                r = sp.nsolve(d, th, (a + b) / 2)
                roots.append(round(float(r) * 180 / math.pi, 4))
        print(f"  degree {nu}, m={m}: {sorted(set(roots))}")

# 2. Continued fraction of the 45-degree surface turn fraction 1/sqrt(2), and of the golden one
def cf(x, n=12):
    out = []
    for _ in range(n):
        a = math.floor(x); out.append(a); x = x - a
        if x < 1e-12: break
        x = 1 / x
    return out
print("cf(1/sqrt2) =", cf(1 / math.sqrt(2)))
print("cf(sqrt2-1) =", cf(math.sqrt(2) - 1))
print("cf(golden conj) =", cf((math.sqrt(5) - 1) / 2))
for alpha in (30, 45, 60):
    print(alpha, "turn fraction sin(alpha) =", math.sin(math.radians(alpha)), cf(math.sin(math.radians(alpha))))

# 3. One cut is blind for every preparation with the same marginals: P(x < c <= y) = Fx(c) - Fy(c)
depths3 = [F(1, 3), F(2, 3), F(1)]
I3 = [(1, 2), (2, 3)]; II3 = [(1, 3), (2, 2)]
depths4 = [F(4, 12), F(5, 12), F(6, 12), F(7, 12)]
I4 = [(1, 3), (2, 4)]; II4 = [(1, 4), (2, 3)]
def one_cut(cells, n):
    # threshold between bin k and k+1: cell straddles if i <= k < j
    return [F(sum(1 for i, j in cells if i <= k < j), len(cells)) for k in range(1, n)]
def band(cells, n):
    # fraction of cells with both endpoints inside the band of bins [a, b]
    return {(a, b): F(sum(1 for i, j in cells if a <= i and j <= b), len(cells)) for a in range(1, n + 1) for b in range(a, n + 1)}
print("one cut, three bins:", one_cut(I3, 3), one_cut(II3, 3))
print("one cut, four bins :", one_cut(I4, 4), one_cut(II4, 4))
b1, b2 = band(I3, 3), band(II3, 3)
print("bands that differ, three bins:", {k: (str(b1[k]), str(b2[k])) for k in b1 if b1[k] != b2[k]})
b1, b2 = band(I4, 4), band(II4, 4)
print("bands that differ, four bins :", {k: (str(b1[k]), str(b2[k])) for k in b1 if b1[k] != b2[k]})

# 4. Opening slope k as a tilt: surface y = k x  <->  t/s = (k-1)/(k+1) = tanh(0.5 ln k)
for k in (0.5, 1, 2, 3):
    print("slope", k, (k - 1) / (k + 1), math.tanh(0.5 * math.log(k)))

# 5. The 45-degree field x_c * z along its own flow: gradient flow (xdot, zdot) = (z, x) keeps the cone surface
X, Z, Y = sp.symbols('X Z Y', real=True)
u = X * Z
grad = [sp.diff(u, v) for v in (X, Y, Z)]
# cone: X^2 + Y^2 = Z^2 ; outward normal ~ (X, Y, -Z)
flux = sp.simplify((grad[0] * X + grad[1] * Y - grad[2] * Z))
print("normal flux of grad(XZ) on 45-degree cone, up to scale:", flux, " (zero identically)")
