"""Exact phase Gram identities and stationary checks for the saturated quartic."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess

import sympy as sp
from flint import acb, acb_mat, arb, ctx

from critical_quartic_completion import Poly, R, add, mul, nodes, scale, sub
from verify_critical_arbitrary_three_energy import verify_symbol
from verify_critical_three_saturated import KAPPA, ball, saturated_phase

SOURCE = "97412e9c0b56299025143fa14fbc9ea3af80be15"
T = sp.Symbol("t", real=True)
D = 1 + 2*T*T


def gram(a, x, y, z):
    """The complete real Gram family on (1,t,t²,t³)."""
    a0, a1, a2, a3, a4, a5, a6 = map(sp.sympify, a)
    return sp.Matrix([
        [a0, a1/2, x, y],
        [a1/2, a2-2*x, a3/2-y, z],
        [x, a3/2-y, a4-2*z, a5/2],
        [y, z, a5/2, a6],
    ])


def quadratic_circle_gram(a, c, P, Q, tau):
    """The exact quadratic-circle slice after reserving the third harmonic."""
    return sp.Matrix([[a-tau,c,0],[c,tau+2*P,-2*Q],[0,-2*Q,tau-2*P]])


def gram_from_circle_squares(squares, rotation=1):
    """Pull weighted |p( rotation * phase )|² terms back to the real sextic Gram."""
    plus, minus = 1+sp.I*sp.sqrt(2)*T, 1-sp.I*sp.sqrt(2)*T
    matrix = sp.zeros(4)
    for weight, coefficients in squares:
        assert len(coefficients) <= 4
        lifted = sp.Poly(sp.expand(sum(c*rotation**j*plus**j*minus**(3-j)
                                       for j,c in enumerate(coefficients))), T)
        row = sp.Matrix([lifted.nth(j) for j in range(4)])
        matrix += weight*(sp.conjugate(row)*row.T).applyfunc(sp.re)
    return matrix


def as_sym(poly):
    return sp.Poly(sum(sp.Rational(str(c))*T**i for i, c in enumerate(poly.coeffs())), T)


def enclose_circle_coefficients(poly):
    """Solve the rational coefficient map, then enclose the complex m_j in Arb."""
    plus, minus = 1+sp.I*sp.sqrt(2)*T, 1-sp.I*sp.sqrt(2)*T
    basis = [D**3]
    for j in range(1, 4):
        numerator = sp.Poly(sp.expand(plus**(3+j)*minus**(3-j)), T)
        basis.extend([
            sp.Poly(sum(2*sp.re(c)*T**i for (i,), c in numerator.terms()), T),
            sp.Poly(sum(-2*sp.sqrt(2)*sp.im(c)*T**i for (i,), c in numerator.terms()), T),
        ])
    mat = sp.Matrix(7, 7, lambda k, j: sp.Poly(basis[j], T).nth(int(k)))
    coeffs = mat.inv()*sp.Matrix([sp.Rational(str(poly[k])) for k in range(7)])
    return [acb(ball(coeffs[0]))]+[acb(ball(a), ball(b)*arb(2).sqrt())
                                 for a, b in zip(coeffs[1::2], coeffs[2::2])]


def stationary(poly):
    """Return the omitted phase and all stationary signs using rational root isolation."""
    p = as_sym(poly)
    N = sp.Poly(D*p.diff().as_expr()-12*T*p.as_expr(), T)
    infinity = sp.sign(p.nth(6))
    if N.is_zero:
        assert p == sp.Poly(p.nth(0)*D**3, T)
        return infinity, [], sp.sign(p.nth(0))
    assert N.degree() <= 6
    N = N.sqf_part()
    common = sp.gcd(N, p)
    remaining = N.exquo(common)
    results = [(interval, 0) for interval, _ in common.intervals(eps=sp.Rational(1, 100))]
    for (lo, hi), _ in remaining.intervals(eps=sp.Rational(1, 100)):
        if lo == hi:
            results.append(((lo, hi), sp.sign(p.eval(lo))))
            continue
        # Refine until the interval is disjoint from every real zero of p.
        # The coprime step makes the refinement terminate.
        while p.count_roots(lo, hi):
            lo, hi = remaining.refine_root(lo, hi, eps=(hi-lo)/2)
            if lo == hi:
                break
        value = sp.sign(p.eval((lo+hi)/2))
        assert value != 0
        results.append(((lo, hi), value))
    return infinity, sorted(results), None


def parity_obstruction(poly):
    """Nonnegative iff identically zero, or even degree/positive lead and O has no real roots."""
    p = as_sym(poly)
    if p.is_zero:
        return 0
    if p.degree() % 2 or p.LC() < 0:
        return -1
    odd = sp.Poly(1, T)
    for factor, exponent in p.sqf_list()[1]:
        if exponent % 2:
            odd *= factor
    return odd.count_roots(-sp.oo, sp.oo)


def identities():
    a = sp.symbols("a0:7", real=True)
    b = sp.Matrix([1,T,T*T,T**3])
    x, y, z = sp.symbols("x y z", real=True)
    G = gram(a, x, y, z)
    assert sp.expand((b.T*G*b)[0]-sum(c*T**i for i,c in enumerate(a))) == 0

    plus, minus = 1+sp.I*sp.sqrt(2)*T, 1-sp.I*sp.sqrt(2)*T
    basis = [sp.expand(plus**j*minus**(3-j)) for j in range(4)]
    for j, left in enumerate(basis):
        for k, right in enumerate(basis):
            assert sp.expand(sp.conjugate(left)*right-plus**(3+k-j)*minus**(3-k+j)) == 0

    m0, c, P, Q, tau = sp.symbols("m0 c P Q tau", real=True)
    trust = quadratic_circle_gram(m0,c,P,Q,tau)
    v = sp.Matrix([1,x,y])
    assert sp.expand((v.T*trust*v)[0] -
                     (m0+2*c*x+2*P*(x*x-y*y)-4*Q*x*y+tau*(x*x+y*y-1))) == 0
    assert sp.expand(trust.det() - ((m0-tau)*(tau*tau-4*(P*P+Q*Q))-c*c*(tau-2*P))) == 0
    # A genuine zero pivot at tau=2P, with no strict certificate required.
    hard = quadratic_circle_gram(5,2,2,0,4)
    assert hard == sp.Matrix([[1,2,0],[2,8,0],[0,0,0]])
    assert hard[0:2,0:2].det() == 4 and hard.det() == 0

    # The real pullback can be singular, and still gives exact coefficient matching.
    lifted = gram_from_circle_squares([(1, [1, 0, 1])], rotation=sp.I)
    assert lifted.rank() == 2
    assert sp.expand((b.T*lifted*b)[0]-32*T*T*D) == 0
    assert lifted == gram([0,0,32,0,64,0,0],lifted[0,2],lifted[0,3],lifted[1,3])

    # Circle identity after |1+z|²=2(1+x), x²+y²=1.
    A, P, Q, c = sp.symbols("A P Q c", real=True)
    left = A/2*((1+x)**2+(y-4*Q*x/A)**2)+8*Q**2*y**2/A+4*P*(1+x)**2
    right = (2*c*x+2*P*(2*x*x-1)-4*Q*x*y)+(2*c-2*P)+8*Q**2/A
    diff = sp.cancel((left-right).subs(A, 2*c-8*P))
    assert sp.cancel(diff.subs(y*y, 1-x*x)) == 0

    X = -c/(4*P)
    interior = 4*P*(x-X-Q*y/(2*P))**2+Q**2*x*x/P-4*Q*X*y
    target = 2*c*x+2*P*(2*x*x-1)-4*Q*x*y + 2*P + c*c/(4*P) + Q*Q/P
    assert sp.cancel(sp.expand(interior-target).subs(y*y,1-x*x)) == 0

    U,W = sp.symbols("U W", real=True)
    d = 1+x
    assert sp.expand(
        2*c*x+2*P*(2*x*x-1)+2*U*(4*x**3-3*x)
        -(-2*c+2*P-2*U+(2*c-8*P+18*U)*d+(4*P-24*U)*d*d+8*U*d**3)
    ) == 0
    zz = x+sp.I*y
    Vz = Q*(zz-1)+W*(zz*zz-zz+1)
    assert sp.expand(sp.im((1+zz)*Vz)-sp.im(Q*zz**2+W*zz**3)) == 0
    shifted = 1+zz-2*sp.I*sp.conjugate(Vz)/A
    square_terms = sp.expand(A/2*(shifted*sp.conjugate(shifted)
                                   -(1+zz)*(1+zz.conjugate()))-2*Vz*sp.conjugate(Vz)/A)
    assert sp.expand(square_terms+2*sp.im((1+zz)*Vz)) == 0

    tests = [
        (Poly([0]), 0), (Poly([1]), 0), (Poly([0,0,1]), 0),
        (Poly([1,0,2,0,1]), 0), (Poly([0,1]), -1),
        (Poly([-2,0,1]), 2), (Poly([1,0,-2,0,1]), 0),
        (Poly([1,0,6,0,12,0,8]), 0),
    ]
    for poly, expected in tests:
        assert parity_obstruction(poly) == expected
        at_infinity, roots, constant = stationary(poly)
        signs = [at_infinity, *(sign for _, sign in roots)]
        if constant is not None:
            signs.append(constant)
        assert all(sign >= 0 for sign in signs) == (expected == 0)
    print("Gram matching, rotated square identity, root parity, and degenerate stationary tests passed.")


def rotated_square(m):
    """Enclose the two rotated SOS slacks whenever their denominators are positive."""
    c = abs(m[1])
    if not c > 0:
        return None, None, None, None
    phase = m[1].conjugate()/c
    m2 = m[2]*phase**2
    P, Q = m2.real, m2.imag
    A = 2*c-8*P
    endpoint = m[0].real+2*P-2*c-2*abs(m[3])-8*Q**2/A if P >= 0 and A > 0 else None
    interior = (m[0].real-2*P-c**2/(4*P)-2*abs(m[3])
                -(Q**2+abs(Q)*c)/P if P > 0 else None)
    return P, A, endpoint, interior


def cubic_endpoint(m):
    """Endpoint SOS retaining both components of the third harmonic."""
    c = abs(m[1])
    if not c > 0:
        return None
    rotation = m[1].conjugate()/c
    h2, h3 = m[2]*rotation**2, m[3]*rotation**3
    P,Q,U,W = h2.real,h2.imag,h3.real,h3.imag
    A = 2*c-8*P+18*U
    even = 4*P-24*U+16*U.min(arb(0))
    if not (A > 0 and even >= 0):
        return None
    return m[0].real-2*c+2*P-2*U-2*(2*abs(Q-W)+abs(W))**2/A


def circle_interval(ys, bs, lam):
    """Use one physical gamma circle for the signed defect and filtered form."""
    v = [b.sqrt() for b in bs]
    mean = sum(b*y for b,y in zip(bs,ys))
    a = [vi*(y-mean) for vi,y in zip(v,ys)]
    V = sum(ai**2 for ai in a)
    d = [v[(i+1)%3]*a[(i+2)%3]-v[(i+2)%3]*a[(i+1)%3] for i in range(3)]
    U = [-lam*ai/V.sqrt() for ai in a]
    W = [(1-lam**2).sqrt()*di/V.sqrt() for di in d]
    J = acb(0, arb(2).sqrt())
    c = [(2+J*y)/(3-2*y*y+2*J*y) for y in ys]
    kernel = []
    tails = []
    for y in ys:
        value = acb(1)
        for x in nodes:
            offset = J*(y-ball(x))
            value *= offset/(1+offset)
        tails.append(value)
    for yi, ti in zip(ys,tails):
        kernel.append([(1-ti*tj.conjugate())/(1+J*(yi-yj)) for yj,tj in zip(ys,tails)])
    X0 = acb_mat([[Kij*(U[i]*U[j]+W[i]*W[j]-v[i]*v[j])
                   for j,Kij in enumerate(row)] for i,row in enumerate(kernel)])
    X1 = acb_mat([[Kij*W[i]*U[j] for j,Kij in enumerate(row)] for i,row in enumerate(kernel)])
    X = {-1: X1.conjugate().transpose(), 0: X0, 1: X1}

    def convolution(left, right):
        out = {}
        for i,L in left.items():
            for j,Rj in right.items():
                term = L*Rj
                out[i+j] = out[i+j]+term if i+j in out else term
        return out

    square = convolution(X, X)
    cube = convolution(square, X)
    w = acb_mat([[vi*ci] for vi,ci in zip(v,c)])
    wstar = w.conjugate().transpose()
    m = [-(wstar*(cube[j]+square[j]/3 if j < 3 else cube[j])*w)[0,0] for j in range(4)]
    s = (wstar*w)[0,0].real
    g = lam*V.sqrt()
    # D0=4s/3-8g/9+Re(sum sigma gamma_0)-sum L_i |u_i|²_0.
    D0 = 4*s/3-8*g/9
    D1 = acb(0)
    for y,vi,ui,wi in zip(ys,v,U,W):
        z = y*y
        denom = 9-4*z+4*z*z
        L = 4*(1-z)*(3-2*z)/(9*denom)
        sig = (1-z)*(32*y*z/9-8*J/3)/denom
        D0 += sig.real*vi*ui-L*(ui**2+wi**2)
        D1 += sig.conjugate()*vi*wi/2-L*ui*wi
    m[0] -= ball(KAPPA)*D0
    m[1] -= ball(KAPPA)*D1
    bc = [b*ci for b,ci in zip(bs,c)]
    mu = sum(bi.conjugate()*Kij*bj for bi,row in zip(bc,kernel)
             for Kij,bj in zip(row,bc)).real
    ad = sum(b*(1-y*y)*(2+2*y*y)/((1+2*y*y)*(9-4*y*y+4*y**4)) for b,y in zip(bs,ys))
    S = 2*(2*mu-5*s/3+ball(R(2,9))).nonnegative_part()**2-4*(ball(R(2,3))-s)/27
    S -= ball(KAPPA)*(4*s/3-8*g/9+ball(R(9,10))*ad.sqrt())
    return m, V, s, mu, g, S


def tube():
    radius = R(1, 1000000)
    y = [ball(R(x,1000),radius) for x in (-998,3,999)]
    b = [ball(R(x,1000),radius) for x in (403,192)]
    b.append(1-b[0]-b[1])
    lam = ball(R(887,1000),radius)
    assert -1 < y[0] < y[1] < y[2] < 1 and all(bi > 0 for bi in b) and 0 < lam < 1
    m,V,s,mu,g,S = circle_interval(y,b,lam)
    assert V > ball(R(107,1000)) and ball(R(1,2)) < s < ball(R(2,3))
    assert mu < ball(R(23,50)) and 1-g*g > ball(R(1,10**22))
    assert S < -ball(R(1,200))
    triangle = m[0].real-2*sum(abs(v) for v in m[1:])
    P,A,endpoint,interior = rotated_square(m)
    assert triangle < -ball(R(1,1000)), triangle
    assert A < 0 and endpoint is None
    assert interior is not None and interior > ball(R(1,1000)), (P,A,interior)
    print("Uniform non-midpoint Gram tube > 1/1000 despite negative Fourier triangle test:", interior)


def mass_cover():
    """Closed subdivisions of the middle mass, with every other radius retained."""
    radius = R(1, 10**6)
    y = [ball(R(x,1000),radius) for x in (-998,3,999)]
    lam = ball(R(887,1000),radius)
    root = (R(3,20),R(6,25))
    pending = [root]
    counts = [0,0]
    while pending:
        lo,hi = pending.pop()
        mid,half = (lo+hi)/2,(hi-lo)/2
        middle = ball(mid,half)
        left = (1-middle)/2+ball(R(-1,1000),radius)
        b = [left,middle,1-left-middle]
        m,V,s,mu,g,S = circle_interval(y,b,lam)
        tri = m[0].real-2*sum(abs(v) for v in m[1:])
        _,_,endpoint,interior = rotated_square(m)
        guards = (V > ball(R(107,1000)) and ball(R(1,2)) < s < ball(R(2,3))
                  and mu < ball(R(23,50)) and 1-g*g > ball(R(1,10**22))
                  and S < 0 and tri < -ball(R(1,1500)))
        if guards and any(v is not None and v > ball(R(1,1000)) for v in (endpoint,interior)):
            counts[0] += 1
            continue
        if hi-lo < R(1, 10**7):
            raise ArithmeticError(f"Unresolved mass interval {lo}, {hi}")
        counts[1] += 1
        pending.extend([(lo,mid),(mid,hi)])
    assert counts[0] == counts[1]+1
    print("Validated full mass interval, all phases, margin > 1/1000:", counts)

def phase_coherence(levels, masses, seed, point):
    mean = sum(y*b for y,b in zip(levels,masses))
    V = sum(b*(y-mean)**2 for y,b in zip(levels,masses))
    g = -sum(y*gamma[0] for y,gamma in zip(levels,seed))
    base = [(-g*b*(y-mean)/V, 0) for y,b in zip(levels,masses)]
    phase = (-1,0) if point is None else scale((1-2*point**2,2*point),1/(1+2*point**2))
    return [add(q,mul(sub(a,q),phase)) for q,a in zip(base,seed)]


def check_fiber(levels, masses, seed):
    poly,_ = saturated_phase(levels,masses,seed)
    q,_,_ = verify_symbol(levels,masses,seed,R(0))
    assert -q == poly(0)
    infinity, roots, constant = stationary(poly)
    print("Signs at infinity and isolated stationary roots:", infinity, roots, constant)
    odd = parity_obstruction(poly)
    signs = [infinity, *(sign for _,sign in roots)]
    if constant is not None:
        signs.append(constant)
    assert (odd == 0) == all(sign >= 0 for sign in signs)
    if odd:
        # A genuinely negative interval yields a rational witness input.
        negative = next((interval for interval,sign in roots if sign < 0), None)
        point = None if infinity < 0 else R(0)
        if infinity >= 0 and constant is None:
            lo,hi = negative
            N = sp.Poly(D*as_sym(poly).diff().as_expr()-12*T*as_sym(poly).as_expr(),T).sqf_part()
            while poly(R(str((lo+hi)/2))) >= 0:
                lo,hi = N.refine_root(lo,hi,eps=(hi-lo)/2)
            point = R(str((lo+hi)/2))
        gamma = phase_coherence(levels,masses,seed,point)
        quartic,filtered,physical = verify_symbol(levels,masses,gamma,R(0))
        assert quartic > 0
        print("Certified realization:", levels, masses, gamma)
        print("Exact quartic, F9, F:", quartic, filtered, physical)
    return poly,odd


def fixture(levels, p, q, t):
    """Rational orthonormal ports by stereographic projection and a reflection."""
    p,q,t = map(R,(p,q,t))
    base = 1+p*p+q*q
    v = [2*p/base,2*q/base,(1-p*p-q*q)/base]
    h = [-v[0],-v[1],1-v[2]]
    x = [(1-t*t)/(1+t*t),2*t/(1+t*t),0]
    factor = sum(hi*xi for hi,xi in zip(h,x))/(1-v[2])
    u = [xi-hi*factor for xi,hi in zip(x,h)]
    assert sum(vi*vi for vi in v) == sum(ui*ui for ui in u) == 1
    assert sum(vi*ui for vi,ui in zip(v,u)) == 0
    return list(map(R,levels)),[vi*vi for vi in v],[(vi*ui,R(0)) for vi,ui in zip(v,u)]


def exact_fixtures():
    rows = (
        (("-499/500","3/1000","999/1000"),"45/116","34/127","-199/185"),
        (("-99999/100000","3/1000","99999/100000"),"7/17","13/151","-430/103"),
    )
    for index,row in enumerate(rows):
        ys,bs,seed = fixture(*row)
        S,odd = check_fiber(ys,bs,seed)
        assert odd == 0
        co = enclose_circle_coefficients(S)
        mean = sum(y*b for y,b in zip(ys,bs))
        V0 = sum(b*(y-mean)**2 for y,b in zip(ys,bs))
        g0 = -sum(y*gi[0] for y,gi in zip(ys,seed))
        lam = ball(g0)/ball(V0).sqrt()
        k0 = ys[2]-ys[1]
        # v cross [(y-mean)*v] has positive first entry; its sign fixes the chart.
        axial = seed[0][0]+g0*bs[0]*(ys[0]-mean)/V0
        assert k0 > 0 and axial != 0
        phase_sign = 1 if axial > 0 else -1
        m,V,s,mu,g,scalar = circle_interval(list(map(ball,ys)),list(map(ball,bs)),lam)
        assert all(x.overlaps(phase_sign**j*y.conjugate()) for j,(x,y) in enumerate(zip(co,m)))
        assert V > ball(R(107,1000)) and ball(R(1,2)) < s < ball(R(2,3))
        assert mu < ball(R(23,50)) and 1-g*g > ball(R(1,10**22)) and scalar < 0
        triangle = co[0].real-2*sum(abs(word) for word in co[1:])
        assert triangle < 0
        _,A,endpoint,interior = rotated_square(co)
        if index == 0:
            assert A < 0 and endpoint is None and interior > ball(R(1,1000))
        else:
            def entry(j,k):
                return co[k-j]/(4-k+j) if k >= j else co[j-k].conjugate()/(4-j+k)

            toeplitz = acb_mat([[entry(j,k) for k in range(4)] for j in range(4)])
            det = toeplitz.det().real
            assert det < -ball(R(8,10**17))
            assert interior < 0 and endpoint > ball(R(3,100000))
            print("Certified fixed Toeplitz Gram failure with positive full phase margin:", det)


def high_gauge_box():
    radius = R(1,10**9)
    y = [ball(R(x,100000),radius) for x in (-99999,300,99999)]
    b = [ball(R(x,10000),radius) for x in (4896,214)]
    b.append(1-b[0]-b[1])
    lam = ball(R(993,1000),radius)
    m,V,s,mu,g,S = circle_interval(y,b,lam)
    _,A,endpoint,interior = rotated_square(m)
    assert V > ball(R(107,1000)) and ball(R(1,2)) < s < ball(R(2,3))
    assert mu < ball(R(23,50)) and 1-g*g > ball(R(1,10**22)) and S < 0
    assert m[0].real-2*sum(abs(x) for x in m[1:]) < 0
    assert A > 0 and interior < 0 and endpoint > ball(R(3,100000))
    cubic = cubic_endpoint(m)
    assert cubic is not None and cubic > ball(R(359,10**7)), cubic
    print("Higher-gauge full-cubic SOS box > 359/10^7:", cubic)


def bindings():
    frozen_hashes = {
        "engine/coherent_bridge/verify_critical_three_saturated.py":
            "4abbe20b35e2a9366be2daec4ca2605288e2843a5aeac1a2de3608742f87f500",
        "theory/acquisition/critical-three-saturated.md":
            "5b85b3d891bc318b50ea26c1019c767feaf2ad07c8bfcf7940b0a5eaa8488cf4",
    }
    for path, digest in frozen_hashes.items():
        frozen = subprocess.check_output(["git","show",f"{SOURCE}:{path}"])
        got = hashlib.sha256(frozen).hexdigest()
        assert got == digest
        print(got, path, "(frozen revision)")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bindings",action="store_true")
    parser.add_argument("--cover",action="store_true")
    parser.add_argument("--fiber",type=Path,help="JSON lists of levels, masses, and gamma pairs in Q(i sqrt(2)).")
    args = parser.parse_args()
    ctx.prec = 160
    if args.bindings:
        bindings()
    if args.fiber:
        data = json.loads(args.fiber.read_text())
        check_fiber(list(map(R,data["levels"])),list(map(R,data["masses"])),
                    [tuple(map(R,pair)) for pair in data["gamma"]])
    else:
        identities()
        tube()
        exact_fixtures()
        high_gauge_box()
        if args.cover:
            mass_cover()
