"""Exact finite cross-check of dimensions.md. Run with python3 -B -W error.

Use the stereographic chart of the unit m-sphere normalised so its metric
at y=0 is the identity. Differentiate before restricting to that point.
No warped-product curvature formulas are used to generate the components.
"""
from functools import lru_cache
from itertools import product
import sympy as s


def zero(expr):
    for entry in expr:
        residual = s.simplify(entry)
        if residual != 0:
            raise AssertionError(residual)


def check(m):
    v = s.Symbol("v", real=True)
    r = s.Symbol("r", positive=True)
    angles = s.symbols("y0:%d" % m, real=True)
    origin = {y: 0 for y in angles}
    coords = (v, r) + angles
    n = m+2
    axes = range(n)
    u = s.Function("u")(v, r)
    conformal = (1 + sum(y*y for y in angles)/4)**-2
    g = s.diag(u-1, 0, *([r*r*conformal]*m))
    g[0, 1] = g[1, 0] = 1
    inv = g.inv()

    @lru_cache(None)
    def gamma(a, b, c):
        return sum(inv[a,i]*(g[i,b].diff(coords[c]) + g[i,c].diff(coords[b])
                             - g[b,c].diff(coords[i]))/2 for i in axes if inv[a,i] != 0)

    @lru_cache(None)
    def value(a, b, c):
        return gamma(a, b, c).xreplace(origin)

    @lru_cache(None)
    def slope(a, b, c, d):
        return gamma(a, b, c).diff(coords[d]).xreplace(origin)

    def ric(b, d):
        derivatives = sum(slope(a,d,b,a) - slope(a,a,b,d) for a in axes)
        quadratic = sum(value(a,a,h)*value(h,d,b) - value(a,d,h)*value(h,a,b)
                        for a,h in product(axes, repeat=2))
        return s.factor(derivatives + quadratic)

    tensor = s.Matrix(n, n, ric)
    radial = (u.diff(r,2) + m*u.diff(r)/r)/2
    target = s.diag((u-1)*radial + m*u.diff(v)/(2*r), 0,
                    *([(m-1)*u + r*u.diff(r)]*m))
    target[0,1] = target[1,0] = radial
    zero(tensor-target)

    c = s.Function("c")(v)
    square = c*r**(-s.Rational(m,2))
    mismatch = s.Rational(m, 2)-1
    angular = tensor[2:,2:].subs(u, square).doit()
    zero(angular - mismatch*square*s.eye(m))
    if (angular.applyfunc(s.simplify) == s.zeros(m)) != (m == 2):
        raise AssertionError("Unexpected angular zero")

    # A different response power, corresponding to q/p=1/m, works in every m.
    matched = tensor.subs(u, c*r**(1-m)).doit()
    remaining = s.zeros(n)
    remaining[0,0] = m*c.diff(v)/(2*r**m)
    zero(matched-remaining)
    print(f"m={m}  D={n}  {n*n} Ricci components checked  "
          f"square angular coefficient/u={mismatch}  "
          f"matched power={1-m}  only vv can remain")


if __name__ == "__main__":
    print("SymPy", s.__version__)
    for size in range(1, 6):
        check(size)
    print("All exact checks passed at the stereographic origin, v and r arbitrary.")
