"""Validated degree-three Hermitian Gram for the critical core square test."""

import argparse
from fractions import Fraction as Q
from hashlib import sha256
from itertools import product
from math import comb
from pathlib import Path

from flint import acb, arb, ctx
import sympy as sp

from critical_quartic_completion import R, overlap
from verify_critical_budget_completion_schur import action, ball, filtered_kernel, inner, split
from verify_critical_three_budget import kernel


LABELS = tuple(product(range(2), repeat=2))
KAPPA = "11/2700"
SOURCES = {
    "engine/coherent_bridge/verify_critical_budget_completion_schur.py":
        "9b94ca35bd1fde3a8a12aff85b22895cee4899fad004e49f69c11d76aab24978",
    "theory/acquisition/critical-signed-scalar.md":
        "42a8d7ddbcc0c66808113bc752e0c3b6fdb6d0785b09567433534184b7b990d2",
}


def hermitian_psd_strict(matrix):
    """Outward LDL pivots. Use only one enclosure of each conjugate pair."""
    order = len(matrix)
    upper = [[matrix[i][j] for j in range(order)] for i in range(order)]
    for i in range(order):
        diag = upper[i][i].real
        if not diag > 0:
            return False
        for j in range(i+1, order):
            for k in range(j, order):
                upper[j][k] -= upper[i][j].conjugate()*upper[i][k]/diag
    return True


def core_geometry(levels, v):
    J = acb(0, arb(2).sqrt())
    squares = [square(y) for y in levels]
    denominators = [8+4*square(z-arb("1/2")) for z in squares]
    c = [(6-J*y*(1+2*z))/D for y, z, D in zip(levels, squares, denominators)]
    w = [ci*vi for ci, vi in zip(c, v)]
    s = sum(vi*vi*(4+2*z)/D for vi, z, D in zip(v, squares, denominators))
    K = filtered_kernel(levels, J)
    B = [[K[i][j]*v[i]*v[j] for j in range(3)] for i in range(3)]
    bw = action(B, w)
    ell = [x-y/3 for x, y in zip(action(B, bw), bw)]
    d = [5*wi/12-bi for wi, bi in zip(w, bw)]
    Ls = [4*(1-z)*(3-2*z)/(9*D) for z, D in zip(squares, denominators)]
    ad = sum(v[i]**2*(1-z)*(2+2*z)/((1+2*z)*D)
             for i, (z, D) in enumerate(zip(squares, denominators)))
    return w, s, K, B, bw, ell, d, Ls, ad


def square(x):
    if x > 0 or x < 0:
        return x*x
    top = x.abs_upper()
    return arb(0).union(top*top)


def coefficient_gram(frame, data, margin=Q(0)):
    """Return coefficients in z_i bar(z_j) order for degree (3,3)."""
    w, s, K, _, bw, ell, d, Ls, ad = data
    kappa = arb(KAPPA)
    # (9/5)*sqrt(ad) is capped by its tangent at ad=1/36.
    constant = 2*inner(bw, ell).real-kappa*(8*s/3+arb("3/20")+arb("27/5")*ad)-arb(str(margin))
    G = [[acb(0) for _ in range(4)] for _ in range(4)]
    for k in range(4):
        G[k][k] = comb(3, k)*constant
    U = {(i, j): [[K[a][b]*frame[i][a]*frame[j][b] for b in range(3)] for a in range(3)]
         for i, j in LABELS}
    Uw = {key: action(value, w) for key, value in U.items()}
    Ud = {key: action(value, d) for key, value in U.items()}
    for i, j in LABELS:
        dual = (j, i)
        value = (-inner(Uw[dual], ell)-inner(ell, Uw[i,j])
                 -inner(bw, action(U[i,j], bw))-4*inner(d, Ud[i,j])
                 +kappa*sum(L*ri*si for L, ri, si in zip(Ls, frame[i], frame[j])))
        for k in range(3):
            G[i+k][j+k] += comb(2, k)*value
    for i, j in LABELS:
        dual = (j, i)
        for p, q in LABELS:
            value = -3*(inner(Uw[dual], Ud[p,q])+inner(Ud[dual], Uw[p,q]))
            for k in range(2):
                G[i+p+k][j+q+k] += value
    middle = {(i,j,p,q): action(U[i,j], Uw[p,q])
              for i, j in LABELS for p, q in LABELS}
    for i, j in LABELS:
        dual = (j, i)
        for p, q in LABELS:
            for k, l in LABELS:
                G[i+p+k][j+q+l] -= 3*inner(Uw[dual], middle[p,q,k,l])/2
    return G


def verify_polynomial_embedding():
    q = sp.Rational
    J = sp.I*sp.sqrt(2)
    one, x = sp.Integer(1), sp.Symbol("x", positive=True)
    assert sp.simplify(sp.Rational(3, 20)+sp.Rational(27, 5)*x**2
                       -sp.Rational(9, 5)*x-sp.Rational(27, 5)*(x-sp.Rational(1, 6))**2) == 0

    levels = (R(-9,10), R(1,7), R(19,20))
    y = [q(str(level)) for level in levels]
    v = sp.Matrix([q(2,3), q(1,3), q(2,3)])
    axis = sp.Matrix([one, 0, 0])
    H = sp.eye(3)-(axis-v)*(axis-v).T/(1-v[0])
    K = sp.Matrix([[q(str(re))+J*q(str(im)) for re, im in row]
                   for row in kernel(levels, True)])
    c = sp.Matrix([q(str(re))+J*q(str(im)) for re, im in map(overlap, levels)])
    V = sp.diag(*v)
    w = V*c
    B = V*K*V
    b = B*w
    ell = (B-sp.eye(3)/3)*b
    s = sp.expand((w.conjugate().T*w)[0])
    Ls = [4*(1-z**2)*(3-2*z**2)/(9*(9-4*z**2+4*z**4)) for z in y]
    ad = sum(v[i]**2*2*(1-z**4)/((1+2*z**2)*(9-4*z**2+4*z**4)) for i,z in enumerate(y))
    data = core_geometry([arb(str(yi)) for yi in y], [arb(str(vi)) for vi in v])
    frame = [[arb(str(H[i,k])) for i in range(3)] for k in (1,2)]
    G = coefficient_gram(frame, data)

    def enclosure(z):
        real, imaginary = sp.expand(z).as_real_imag()
        return acb(arb(str(real)), arb(str(sp.simplify(imaginary/sp.sqrt(2))))*arb(2).sqrt())

    for z in ((one, 0), (0, one), (q(3,5), q(4,5)), (q(1,3), 2*J/3),
              (q(3,5)*(1+2*J)/3, q(4,5))):
        u = H[:,1:]*sp.Matrix(z)
        U = sp.diag(*u)*K*sp.diag(*u.conjugate())
        j = U*w
        delta = 3*j/4-b+5*w/12
        pair = lambda a, m: sp.expand((a.conjugate().T*m)[0])
        exact = (2*pair(b,ell)-2*sp.re(pair(j,ell))-pair(b,U*b)+3*pair(j,U*j)/4
                 -4*pair(delta,U*delta)
                 -q(KAPPA)*(8*s/3+q(3,20)+q(27,5)*ad
                             -sum(u[i]*sp.conjugate(u[i])*Ls[i] for i in range(3))))
        z0,z1 = map(enclosure, z)
        monomials = [z0**(3-k)*z1**k for k in range(4)]
        # G stores coefficients in z^row bar(z)^column order.
        result = sum(monomials[i]*G[i][j]*monomials[j].conjugate()
                     for i in range(4) for j in range(4))
        assert result.overlaps(enclosure(sp.simplify(exact))) and result.imag.contains(0)


def verify_collar_constants():
    q = sp.Rational
    w = 1/sp.sqrt(2)
    assert sp.sqrt(2)+1/(4*w*(1+w)**2) < 2
    assert 8/q(8)+2*60/q(64) < 3
    assert 40/q(72)+12*72/q(72)**2 < 1
    assert q(7, 4)*3+q(7, 6)*2 < 8
    cost = (2*q(29, 3)+q(97, 3)+q(3,4)*13
            +4*(3*q(7,6)**2+q(7,3)*8)
            +q(KAPPA)*(q(8,3)*4+3*q(27,5)+1))
    assert cost < 153
    assert q(1,200)-153*q(1,60000) > q(1,500)
    width = q(1, 700000)
    assert q(107,8000)-width/2 > q(1,100)
    assert sp.sqrt(2)/(4*sp.sqrt(q(1,100))) < 4
    assert 4*sp.sqrt(2) < 6
    assert q(1,1000)-306*width > q(1,2000)
    assert 4*width < q(107,1000)-q(53,500)
    assert 8*width < q(1,2)-q(499,1000)
    assert 8*width < q(667,1000)-q(2,3)
    assert 14*width < q(469,1000)-q(15,32)


def geometry_test(cell):
    y1, y2, y3, b1, b2 = map(ball, cell)
    levels = (y1, y2, y3)
    masses = (b1, b2, 1-b1-b2)
    if masses[2] < 0 or y2 < y1 or y3 < y2:
        return 0
    v = [b.nonnegative_part().sqrt() for b in masses]
    data = core_geometry(levels, v)
    _, s, _, _, wB, _, _, _, _ = data
    if s < arb("1/2") or s > arb("2/3"):
        return 0
    V = sum(masses[i]*masses[j]*square(levels[i]-levels[j])
            for i in range(3) for j in range(i))
    if V < arb("107/1000") or inner(data[0], wB).real >= arb("15/32"):
        return 0
    # On physical inputs pick a pair whose squared norm stays bounded below.
    pair = max(((i,j) for i in range(3) for j in range(i)),
               key=lambda ij: (masses[ij[0]]+masses[ij[1]]).lower())
    i, j = pair
    pair_norm = (masses[i]+masses[j]).sqrt()
    if not pair_norm > 0:
        return -1
    first = [arb(0)]*3
    first[i], first[j] = v[j]/pair_norm, -v[i]/pair_norm
    second = [v[(k+1)%3]*first[(k+2)%3]-v[(k+2)%3]*first[(k+1)%3]
              for k in range(3)]
    return int(hermitian_psd_strict(coefficient_gram((first, second), data, Q(1, 1000))))*2-1


def balanced_anchor_test(cell, margin=Q(1, 1000), *, apply_cuts=True):
    y, middle_amplitude = map(ball, cell)
    b = square(middle_amplitude)
    outer_amplitude = ((1-b)/2).nonnegative_part().sqrt()
    v = (outer_amplitude, middle_amplitude, outer_amplitude)
    data = core_geometry((arb(-1), y, arb(1)), v)
    V = (1-b)*(1+b*square(y))
    if apply_cuts:
        # The relaxed cuts also include the reference of the entire inward collar.
        if V < arb("53/500") or data[1] < arb("499/1000") or data[1] > arb("667/1000"):
            return 0
        if inner(data[0], data[4]).real >= arb("469/1000"):
            return 0
    root_two = arb(2).sqrt()
    first = (1/root_two, arb(0), -1/root_two)
    second = (-middle_amplitude/root_two, root_two*outer_amplitude, -middle_amplitude/root_two)
    return int(hermitian_psd_strict(coefficient_gram((first, second), data, margin)))*2-1


def cover(start, max_depth, test=geometry_test):
    stack = [(start, 0)]
    proved = excluded = unresolved = 0
    while stack:
        cell, depth = stack.pop()
        result = test(cell)
        if result == 1:
            proved += 1
        elif result == 0:
            excluded += 1
        elif depth == max_depth:
            unresolved += 1
        else:
            widths = [hi-lo for lo,hi in cell]
            dimension = max(range(len(cell)), key=lambda i: widths[i])
            stack.extend((piece, depth+1) for piece in split(cell, dimension))
    print(f"proved={proved} prior_excluded={excluded} unresolved={unresolved}", flush=True)
    return proved, excluded, unresolved


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--depth", type=int, default=18)
    parser.add_argument("--range", choices=("core", "anchor", "balanced", "balanced-band"), default="balanced")
    parser.add_argument("--identities-only", action="store_true")
    args = parser.parse_args()
    ctx.prec = 96
    root = Path(__file__).resolve().parents[2]
    for source, digest in SOURCES.items():
        assert sha256((root/source).read_bytes()).hexdigest() == digest, source
    verify_polynomial_embedding()
    verify_collar_constants()
    if args.identities_only:
        raise SystemExit(0)
    if args.range == "core":
        bounds = ((-1, Q(-999, 1000)), (Q(-1, 20), Q(1, 20)), (Q(999, 1000), 1),
                  (Q(9, 20), Q(12, 25)), (Q(1, 20), Q(1, 10)))
    elif args.range == "anchor":
        bounds = ((-1,-1),(-1,1),(1,1),(0,1),(0,1))
    else:
        bounds = ((0, Q(7, 8)), (0, Q(1))) if args.range == "balanced" else (
            (0, Q(7, 8)), (Q(1, 5), Q(7, 20)))
    if args.range == "balanced-band":
        def test(cell):
            return balanced_anchor_test(cell, Q(1, 200), apply_cuts=False)
    else:
        test = balanced_anchor_test if args.range == "balanced" else geometry_test
    assert cover(tuple((Q(lo), Q(hi)) for lo,hi in bounds), args.depth, test)[-1] == 0
