"""Exact Report 08 controls. No floating point inputs or tolerances."""
import csv
from fractions import Fraction as F
from pathlib import Path
from sympy import (
    I, Matrix, Rational, diag, eye, zeros, kronecker_product as kron, symbols,
    sqrt, simplify, factor, trace,
)


def identity(z):
    assert factor(z) == 0, z


def sign(z):
    """Exact sign of rational or a + b*sqrt(c), c a positive rational."""
    a, rest = simplify(z).expand().as_coeff_Add()
    assert a.is_Rational
    if rest == 0:
        return 0 if a == 0 else 1 if a > 0 else -1
    b, rad = rest.as_coeff_Mul()
    c, exponent = rad.as_base_exp()
    assert b.is_Rational and c.is_Rational and c > 0 and exponent == Rational(1,2)
    if b < 0:
        return -sign(-z)
    if a >= 0:
        return 1
    diff = b*b*c-a*a
    return 0 if diff == 0 else 1 if diff > 0 else -1


def scalar():
    u, r, x, y = symbols("u r x y")
    k = x*x + 1
    lower = (1 + r) * x * (2 * (1 + r**2) - k * (r-1)**2) - 8*r*x + 2*r*(r**2-1)*(x-1)**2
    identity(lower - (r-1)*(x+1-r*(x-1))*(r*(x**2-x+2)+x**2-x))
    identity(r*((1+u)**2-r**2)-(r+1)*(u**2-(r-1)**2) - (u-r+1)*(r+1-u))
    identity(2*r*(1+u**2-r**2)-(r+1)*(u**2-(r-1)**2) - (r-1)*(u**2-(r+1)**2))
    identity(2*(u+r-1)-u**2+(r-1)**2-(u+r-1)*(r+1-u))
    identity(4*(u-1)-u**2+(r-1)**2-((r-1)**2-(u-2)**2))
    cap = (x+1)/(x-1)
    identity(2*(1+cap**2)-k*(cap-1)**2)
    k = 3*(1+y**2)
    star = (y-1)/(y+1)
    a = 1 + star**2
    identity(k*(1-star)**2-6*a)
    hi = (k*(2-a)+12*a-4)/4
    identity(hi-5-(k-12)*(2-a)/4)
    identity(hi-(k-3)/3-(1+y**2)*(3*(y+2)/(y+1)**2-1))
    identity((1-r**2)*(k-2*(1+hi))-(hi-5)*k*(1-r)**2/3
             -k*(k-12)*(1-star)*(1-r)*(r-star)/6)
    g = gamma(3)
    factors = [I*g[1]*g[2], -I*g[0]*g[2], I*g[0]*g[1]]
    V = I*g[0]*g[1]*g[2]
    assert V == V.H and V**2 == eye(8) and trace(V) == 0
    v = symbols("v:7")
    U = sum((c*M for c, M in zip(v,g)),zeros(8))
    C = (V*U+U*V)/2
    assert (C-sum((c*M for c, M in zip(v,factors)),zeros(8))).expand() == zeros(8)
    assert trace(C).expand() == 0 and (C**2).expand() == sum(c*c for c in v[:3])*eye(8)
    print("radial identities, clipping, endpoint factors and grade-three matrices PASS")


def gamma(m):
    Z = diag(1,-1)
    X = Matrix([[0,1],[1,0]])
    Y = I*X*Z
    g = [eye(1)]
    for j in range(m):
        g = [kron(Z,eye(2**j)),kron(X,eye(2**j))] + [kron(Y,M) for M in g]
    return g


def split(m, l):
    d, k = l*(2**m), 2*m+1
    B = eye(2**m)
    g = gamma(m)
    W = [diag(*([M,-M]*(l//2)+[M])) for M in g]
    V = diag(*([kron(Matrix([[0,1],[1,0]]),B)]*(l//2)+[g[0]]))
    Fm = [*W, V]
    for i, U in enumerate(Fm):
        assert trace(U) == 0 and U.H == U and U**2 == eye(d)
        if i < k:
            assert all(U*Z == -Z*U for Z in W[:i])
    # Compute q moments from explicit simultaneous blocks of each
    # anticommutator. All entries are exactly integral.
    atoms = [sign * U for U in Fm for sign in (1,-1)]
    e = F(1,2*k)
    weights = [(1-e)/(2*k)]*(2*k) + [e/2]*2
    s = t = F(0)
    for a0, X in zip(weights,atoms):
        for b0, Y in zip(weights,atoms):
            C = (X*Y+Y*X)/2
            assert C.is_diagonal()
            assert all(c in (-1,0,1) for c in C.diagonal())
            q = [max(1,abs(1+2*int(c))) for c in C.diagonal()]
            pair_t = F(sum(q),d)**2
            pair_s = 2*F(sum(v**2 for v in q),d)-1-pair_t
            t += a0*b0*pair_t
            s += a0*b0*pair_s
    u = F(1,l)
    def mix(c):
        return (1-e)**2 * 4/k + 2*e*(1-e)*c/k + e**2 * 4
    assert s == mix(6*u-2*u*u) and t == 1+mix(2*u+2*u*u)
    assert max(s,t-1) < F(4,k)-F(1,k*k)
    print(f"d={d} k={k} multiplicity={l} signed ordered pairs={len(atoms)**2} s={s} t={t} PASS")


def endpoints():
    with Path("endpoints.csv").open("w",newline="") as file:
        writer = csv.writer(file,lineterminator="\n")
        writer.writerow(("m","d","k","s_W","t_W","a_cube","alpha_min","alpha_max","alpha_P","upper_probe","upper_probe_a"))
        for m in range(2,21):
            k, d = 2*m+1, 2**m
            x = sqrt(k-1)
            cap = (x+1)/(x-1)
            low = 4/(k*(cap**2-1)-4)
            y = sqrt(Rational(k-3,3))
            a = 1 + ((y-1)/(y+1))**2 if k >= 13 else Rational(1)
            hi = (k*(2-a)+12*a-4)/4 if k>=13 else Rational(k-2,2)
            P = Rational(k-3,3)
            assert sign(low-Rational(1,2)) < 0 and sign(hi-Rational(3,2)) >= 0
            assert (sign(hi-P)<0) == (k>=27)
            assert bool(Rational(d,8)>P) == (m>=5)
            assert (Rational(d,8) == P) == (m==4)
            if m == 2:
                assert simplify(low/d) == Rational(1,36) and hi/d == Rational(3,8)
            writer.writerow([m,d,k,F(4,k),1+F(4,k),simplify(1+cap**2),simplify(low),simplify(hi),P,
                             "grade 3" if k>=13 else "projection", simplify(a)])
            if k==27:
                alpha = P
                w = alpha+4*(1+alpha)/k
                cross = 2-a+12*a/k+alpha
                own = 4*a + alpha*(1+a)**2
                e = Rational(1,10000)
                diff = simplify(w - ((1-e)**2*w+2*e*(1-e)*cross+e**2*own))
                assert sign(diff)>0
                print(f"k=27 at alpha={alpha} W minus 1/10000 mixture = {diff} > 0")
    print("endpoints m=2..20 PASS")


if __name__ == "__main__":
    if not __debug__:
        raise SystemExit("Python assertions must be enabled")
    scalar()
    for m,l in [(1,3),(1,5),(2,3),(2,5),(3,3)]:
        split(m,l)
    endpoints()
