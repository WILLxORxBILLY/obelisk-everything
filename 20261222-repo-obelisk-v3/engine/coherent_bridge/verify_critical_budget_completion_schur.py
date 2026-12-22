"""Completion-independent Schur test for a full critical budget ray."""

import argparse
from fractions import Fraction as Q
from hashlib import sha256
from pathlib import Path

from flint import acb, arb, ctx
import sympy as sp

from critical_quartic_completion import R, nodes, overlap, scale
from verify_critical_arbitrary_three_energy import verify_symbol
from verify_critical_three_budget import budget_ray


GEOMETRY = (
    (Q(-99996, 100000), Q(-99994, 100000)),
    (Q(-526, 10000), Q(-524, 10000)),
    (Q(99994, 100000), Q(99996, 100000)),
    (Q(4854, 10000), Q(4856, 10000)),
    (Q(564, 10000), Q(566, 10000)),
)

SOURCES = {
    "theory/acquisition/critical-positive-spare-stationary.md":
        "d21b6654d0f47807556f808c7204f9ef35640b53ef4e6085ee8a0cd59fa6cc08",
    "theory/acquisition/critical-zero-spare-closure.md":
        "74e65225cbbab3075814647d47431e74fca9d57b5ed9b78accd2b3101e76c636",
    "theory/acquisition/critical-signed-scalar.md":
        "42a8d7ddbcc0c66808113bc752e0c3b6fdb6d0785b09567433534184b7b990d2",
    "theory/acquisition/critical-three-negative-stratum.md":
        "c95e640b59c3926890753567875408a57ee0a38a8117723e9227ad7b188a486c",
    "engine/coherent_bridge/verify_critical_three_budget.py":
        "224dac697df274bf66ffd5b8dfa74cb77cea7777ed78c984ea80038ffa2863b2",
}


def ball(bounds):
    left, right = bounds
    return arb(str((left+right)/2), str((right-left)/2))


def norm2(value):
    return value.real**2+value.imag**2


def inner(left, right):
    return sum((x.conjugate()*y for x, y in zip(left, right)), acb(0))


def action(matrix, vector):
    return [sum((x*y for x, y in zip(row, vector)), acb(0)) for row in matrix]


def filtered_kernel(levels, J):
    tails = []
    for y in levels:
        tail = acb(1)
        for node in nodes:
            step = J*(y-arb(str(node)))
            tail *= step/(1+step)
        tails.append(tail)
    return [[(1-tails[i]*tails[j].conjugate())/(1+J*(y-z))
             for j, z in enumerate(levels)] for i, y in enumerate(levels)]


def check_identities():
    x, q, f0, f1, f2, f3, j0, j1, kappa, L = sp.symbols("x q f0 f1 f2 f3 j0 j1 kappa L")
    d = 1-q

    def chord_term(coefficients):
        a0, a1, a2, a3 = coefficients
        return -(a0+q*a1+q*q*a2+q**3*a3)/d+d*(a2+(1+2*q)*a3)

    assert sp.cancel(chord_term([f0, f1, f2, f3])
                     -(-f0-q*f1+(1-2*q)*f2+(1-3*q*q+q**3)*f3)/d) == 0
    correction = x*(1-x)*(j0+x*j1)-kappa*(1-x)*L
    values = [sp.expand(correction).coeff(x, i) for i in range(4)]
    assert sp.cancel(chord_term(values)+j0+q*(2-q)*j1-kappa*L) == 0
    assert sp.expand(chord_term([f0, f1, f2, f3]).subs(q, sp.Rational(1, 2))
                     +2*f0+f1-sp.Rational(3, 4)*f3) == 0


def check_high_direction_constants():
    q = sp.Rational
    alpha = q(1, 200)
    H = alpha**2
    outer = q(1, 2)+5*alpha
    assert 1-2*H > sp.sqrt(3)/2
    assert outer/(sp.sqrt(q(1, 2)-outer*alpha)+sp.sqrt(q(1, 2))) < q(".38")
    assert 4+2*q(".38")**2 < q("2.1")**2
    assert sp.sqrt(2/(1+sp.sqrt(1-H)))+q("2.1")+2*alpha < q("3.2")
    assert sp.sqrt(2)*q("3.2")+3*alpha < 5
    assert sp.sqrt(2)*q("2.1")+3*alpha < 3
    assert q("2.1")+4*alpha < q("2.2")
    assert 2*sp.sqrt(2)+8*H < 3
    assert 4+4*sp.sqrt(2)/sp.sqrt(1-4*H) < 10
    assert 4+4/(1+sp.sqrt(1-4*H)) < 7
    removal = 4*(4*(2+2+1+q(3, 4))+3*q(4, 3))
    normalize_snap = (2*(14+3*7)+q(2, 3)*(14+2*7)+2*(14+13+2*7)
                      +q(2, 3)*(14+13+7)+(14+2*7+13)+q(3, 4)*(14+3*13))
    assert removal+normalize_snap+q(11, 2700)*(q(2, 3)+4+q(1, 6)) < 383
    assert 3*q(".817")+q(2, 3)*q("2.2") < 4
    assert 5*q(".817")+q(2, 3)*q("2.2") < q("5.6")
    w = 1/sp.sqrt(2)
    cstar = 1/(2*(1+w)**2)
    assert sp.sqrt(2)+cstar/2 < 2
    assert -q(8, 9)+2*H < 0
    assert q(3, 4)*q("5.6")+4+q(5, 12)*q("2.2") < q("9.2")
    assert 4*q("9.2")**2 < 339
    reference = q(1, 54)-q(11, 2700)*(q(16, 9)-q(8, 9)*(sp.sqrt(2)+cstar/2))
    assert reference-q(722, 50000) > q(1, 500)


def check_snapped_mass_identity():
    p = sp.Symbol("p", real=True)
    J = sp.I*sp.sqrt(2)
    h = (1+2*J)/9
    weights = sp.diag(p, 1-p)
    c = sp.Matrix([(2-J)/(1-2*J), (2+J)/(1+2*J)]).applyfunc(sp.simplify)
    B = sp.Matrix([[p, h*(1-p)], [sp.conjugate(h)*p, 1-p]])
    U = sp.Matrix([[1-p, -h*(1-p)], [-sp.conjugate(h)*p, p]])

    def pair(a, b):
        return sp.expand((a.conjugate().T*weights*b)[0]).simplify()

    b, j = B*c, U*c
    ell = (B-sp.eye(2)/3)*b
    expression = 2*pair(b, ell)-2*sp.re(pair(j, ell))-pair(b, U*b)+3*pair(j, U*j)/4
    expected = sp.Rational(1, 54)+(2*p-1)**2*(136*p**2-136*p+141)/162
    assert sp.simplify(expression-expected) == 0
    assert sp.expand(136*p**2-136*p+141-(136*(p-sp.Rational(1, 2))**2+107)) == 0


def check_physical_replay():
    levels = (R(-99, 100), R(-1, 20), R(98, 100))
    masses = (R(1, 4), R(1, 2), R(1, 4))
    seed = ((-masses[0], 0), (masses[1], 0), (-masses[2], 0))
    J = acb(0, arb(2).sqrt())
    v = [arb(str(b)).sqrt() for b in masses]
    u = [-v[0], v[1], -v[2]]
    w = [vi*acb(arb(str(re)), arb(str(im))*J.imag)
         for vi, (re, im) in zip(v, map(overlap, levels))]
    for completion in (*levels, R(0), R(83, 89)):
        K = filtered_kernel([arb(str(y)) for y in (*levels, completion)], J)
        U = [[K[i][j]*u[i]*u[j] for j in range(3)] for i in range(3)]
        B = [[K[i][j]*v[i]*v[j] for j in range(3)] for i in range(3)]
        a = [K[i][3]*u[i] for i in range(3)]
        t = K[3][3].real
        e = inner(a, w)
        h, F9, _ = budget_ray(levels, masses, seed, completion, filtered=True)
        assert h == 1
        for z in (R(1, 3), R(4, 5), R(1)):
            x = arb(str(z**2))
            core = [[x*uij-bij for uij, bij in zip(ur, br)] for ur, br in zip(U, B)]
            phi = action(core, w)
            Fc = inner(phi, action(core, phi)).real+sum(map(norm2, phi))/3
            Jc = 2*(inner(phi, a)*e).real+((1-x)*t+arb("1/3"))*norm2(e)
            enclosure = Fc+x*(1-x)*Jc
            _, literal, _ = verify_symbol(levels, masses, [scale(g, z) for g in seed], completion)
            assert literal == F9(z) and enclosure.overlaps(arb(str(literal)))


def ray_test(geometry, angles):
    """Enclose the sign conditions with the actual shared core matrices."""
    y1, y2, y3, b1, b2 = map(ball, geometry)
    levels = (y1, y2, y3)
    masses = (b1, b2, 1-b1-b2)
    v = [b.sqrt() for b in masses]
    J = acb(0, arb(2).sqrt())
    c = [(2+J*y)/(3-2*y*y+2*J*y) for y in levels]
    w = [vi*ci for vi, ci in zip(v, c)]
    s = sum(map(norm2, w))
    if s < arb("1/2") or s > arb("2/3"):
        return 0
    mean = sum(b*y for b, y in zip(masses, levels))
    centered = [vi*(yi-mean) for vi, yi in zip(v, levels)]
    V = sum(masses[i]*masses[j]*(levels[i]-levels[j])**2
            for i in range(3) for j in range(i))
    if not V > 0:
        return -1
    st, ct = (arb.pi()*ball(angles[0])).sin_cos()
    sp_, cp = (arb.pi()*ball(angles[1])).sin_cos()
    phase = acb(cp, sp_)
    perpendicular = [v[(i+1)%3]*v[(i+2)%3]*(levels[(i+2)%3]-levels[(i+1)%3])
                     for i in range(3)]
    u = [(-ct*e+st*phase*p)/V.sqrt() for e, p in zip(centered, perpendicular)]
    K = filtered_kernel(levels, J)
    U = [[K[i][j]*u[i]*u[j].conjugate() for j in range(3)] for i in range(3)]
    B = [[K[i][j]*v[i]*v[j] for j in range(3)] for i in range(3)]
    bw = action(B, w)
    uw = action(U, w)
    shifted_bw = [x-y/3 for x, y in zip(action(B, bw), bw)]
    ubw = action(U, bw)
    f0 = -inner(bw, shifted_bw).real
    f1 = (2*inner(uw, shifted_bw)+inner(bw, ubw)).real
    f3 = inner(uw, action(U, uw)).real
    squares = [y*y for y in levels]
    denominators = [9-4*v2+4*v2*v2 for v2 in squares]
    sigmas = [(1-y2)*(32*y*y2-24*J)/(9*D)
              for y, y2, D in zip(levels, squares, denominators)]
    Ls = [4*(1-y2)*(3-2*y2)/(9*D) for y2, D in zip(squares, denominators)]
    d1 = -arb(8)*ct*V.sqrt()/9+sum(
        (sigma*ui.conjugate()*vi).real for sigma, ui, vi in zip(sigmas, u, v))
    d2 = -sum(norm2(ui)*L for ui, L in zip(u, Ls))
    low = arb("1/2").sqrt()
    # The floor for -d1*c is the smaller of the two valid sign-branch expressions.
    signed = (d1/(4*(1+low)**2)).max(d1/(4*low*(1+low)**2))
    Qcore = -2*f0-f1+3*f3/4-arb("11/2700")*(8*s/3+d2+2*low*d1+signed)

    phi = [3*x/4-y for x, y in zip(uw, bw)]
    H = inner(w, uw).real
    N = inner(phi, action(U, phi)).real
    omega = inner(phi, uw)
    trace = 2*omega.real+arb("7/12")*H
    determinant_cost = H*N-norm2(omega)
    # The Gram determinant also equals H times the squared orthogonal projection.
    # Subtract any multiple of w in the core before bounding that projection.
    if H > 0:
        shift = omega.conjugate()/H
        shift = acb(shift.real.mid(), shift.imag.mid())
        residual = [p-shift*z for p, z in zip(phi, w)]
        residual_cost = H*inner(residual, action(U, residual)).real
        determinant_cost = determinant_cost.min(residual_cost)
    cap = Qcore-arb("1/1000")
    if cap > 0 and cap*(cap-trace)-determinant_cost > 0:
        return 1
    return -1


def split(box, dimension):
    a, b = box[dimension]
    midpoint = (a+b)/2
    return (box[:dimension]+(part,)+box[dimension+1:]
            for part in ((a, midpoint), (midpoint, b)))


def cover(geometry, max_depth):
    """Cover the complete orientation range using rational dyadic cells."""
    stack = [(((Q(0), Q(1, 2)), (Q(-1), Q(1))), 0)]
    covered = excluded = unresolved = 0
    while stack:
        angles, depth = stack.pop()
        result = ray_test(geometry, angles)
        if result == 1:
            covered += 1
        elif result == 0:
            excluded += 1
        elif depth == max_depth:
            unresolved += 1
        else:
            widths = [b-a for a, b in angles]
            i = int(widths[1] > 2*widths[0])
            stack.extend((child, depth+1) for child in split(angles, i))
    print(f"covered={covered} overlap_excluded={excluded} unresolved={unresolved}", flush=True)
    return unresolved


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=19)
    parser.add_argument("--identities-only", action="store_true")
    args = parser.parse_args()
    root = Path(__file__).resolve().parents[2]
    for source, digest in SOURCES.items():
        assert sha256((root/source).read_bytes()).hexdigest() == digest, source
    ctx.prec = 96
    check_identities()
    check_high_direction_constants()
    check_snapped_mass_identity()
    check_physical_replay()
    if not args.identities_only:
        assert not cover(GEOMETRY, args.depth)
