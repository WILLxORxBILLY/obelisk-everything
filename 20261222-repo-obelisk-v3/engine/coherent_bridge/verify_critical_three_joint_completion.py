"""Exact identities and Arb covers for the joint critical completion bound."""

import argparse
from fractions import Fraction as Q

from flint import acb, arb, ctx

from critical_quartic_completion import (
    R,
    add,
    defect,
    inner,
    inv,
    mul,
    nodes,
    norm,
    overlap,
    scale,
    star,
    sub,
)
from verify_critical_arbitrary_three_energy import action, kernel_norm, tail, verify_symbol

MASSES = (Q(9, 32), Q(7, 16), Q(9, 32))
RADIUS = Q(1, 10000)


def check_exact(levels, b, gamma, Y):
    P, F9, F = verify_symbol(levels, b, gamma, Y)
    y = (*levels, Y)
    K = [[inv((1, yi - yj)) for yj in y] for yi in y]
    tails = list(map(tail, y))
    Kf = [[mul(Kij, sub((1, 0), mul(ti, star(tj)))) for Kij, tj in zip(row, tails)]
          for row, ti in zip(K, tails)]
    Kc = [row[:3] for row in Kf[:3]]
    c = list(map(overlap, levels))
    a = [norm(gi) / bi for gi, bi in zip(gamma, b)]
    chi = sum(a)
    r = 1 - chi
    lc = list(map(mul, gamma, c))
    bc = list(map(scale, c, b))
    ell = action(Kf, [*lc, (0, 0)])
    m = action(Kf, [*bc, (0, 0)])
    pc = [sub(scale(li, ai), mul(gi, mi)) for li, ai, gi, mi in zip(ell, a, gamma, m)]
    nc = [sub(mul(star(gi), li), scale(mi, bi)) for gi, li, bi, mi in zip(gamma, ell, b, m)]
    J = [add(pi, scale(lci, R(2, 3))) for pi, lci in zip(pc, lc)]
    U = [add(ni, scale(bci, R(2, 3))) for ni, bci in zip(nc, bc)]
    Dc = sum(defect(yi, bi, ai, gi) for yi, bi, ai, gi in zip(levels, b, a, gamma))
    s = inner(c, bc)[0]
    kappa = R(11, 2700)
    core = (sum(norm(ui) / bi for ui, bi in zip(U, b)) + kernel_norm(Kc, U) - kernel_norm(Kc, J)
            - R(8, 9) * inner(c, U)[0] + R(4, 27) * s - kappa * Dc)
    Pmin = (kernel_norm(Kc, pc) - kernel_norm(Kc, nc)
            + (inner(ell[:3], pc)[0] - inner(m[:3], nc)[0]) / 3 + kappa * Dc)
    assert core == -Pmin
    JY = action([Kf[-1][:3]], J)[0]
    ellY = ell[-1]
    endpoint_phase = (R(1, 3), R(2, 3))
    ey = sub(inv((1, Y + 1)), mul(star(endpoint_phase), inv((1, Y - 1))))
    du = defect(Y, R(0), R(1), (0, 0))
    assert du == R(2, 9) + norm(ey) / 2
    assert -P == (
        core + r * (chi * norm(ellY) - 2 * mul(star(ellY), JY)[0] - kappa * du)
        + r**2 * norm(tails[-1]) * norm(ellY)
    )
    h = inner(c, U)[0] - R(2, 9)
    projected = 2*h*h - R(4, 27)*(R(2, 3)-s) - kappa*(Dc+r*du)
    return -P, F9, F, projected


def perturbation_terms(levels, b, gamma, Y):
    """Evaluate the signed mixed, quadratic and operator terms in physical coordinates."""
    y = (*levels, Y)
    r = 1 - sum(norm(gi)/bi for gi, bi in zip(gamma, b))
    weights = (*b, r)
    u = [scale(star(gi), 1/bi) for gi, bi in zip(gamma, b)] + [(1, 0)]
    v = [(1, 0)]*3 + [(0, 0)]
    X = [[scale(mul(inv((1, yi-yj)), sub(mul(ui, star(uj)), mul(vi, star(vj)))), weight)
          for yj, uj, vj, weight in zip(y, u, v, weights)] for yi, ui, vi in zip(y, u, v)]
    tau = list(map(tail, y))
    gap = [[mul(mul(ti, star(tj)), Xij) for tj, Xij in zip(tau, row)] for ti, row in zip(tau, X)]
    X9 = [list(map(sub, xr, gr)) for xr, gr in zip(X, gap)]
    weighted = lambda a, b: inner([scale(ai, weight) for ai, weight in zip(a, weights)], b)[0]
    w = [*map(overlap, levels), (0, 0)]
    z = [add(zi, scale(wi, R(2, 3))) for zi, wi in zip(action(X, w), w)]
    delta = [scale(di, -1) for di in action(gap, w)]
    centered = [sub(sub(zi, ai), scale(wi, R(4, 9))) for zi, ai, wi in zip(z, action(X9, z), w)]
    return (
        2*weighted(delta, centered),
        weighted(delta, list(map(sub, delta, action(X9, delta)))),
        weighted(z, action(gap, z)),
    )


def verify_exact():
    b = [R(1, 3)] * 3
    levels = [R(2, 3), R(7, 10), R(3, 4)]
    gamma = [(R(3, 20), 0), (0, 0), (R(-3, 20), 0)]
    margin, F9, F, _ = check_exact(levels, b, gamma, R(-2, 3))
    assert R(1, 40000) < F9-F < R(1, 38000) and margin > R(2, 5) and F < 0
    mixed, quadratic, operator = perturbation_terms(levels, b, gamma, R(-2, 3))
    assert mixed + quadratic + operator == F-F9
    assert mixed < 0 and operator < 0 and quadratic >= 0

    levels = [R(-49, 50), R(-1, 4), R(49, 50)]
    b = [R(str(bi)) for bi in MASSES]
    d = [levels[2]-levels[1], levels[0]-levels[2], levels[1]-levels[0]]
    for sign in (1, -1):
        gamma = [(gi, sign*R(7, 100)*di) for gi, di in
                 zip([R(263, 1000), R(128, 1000), R(-391, 1000)], d)]
        margin, _, F, projected = check_exact(levels, b, gamma, R(1, 7))
        if sign == 1:
            assert projected < R(-1, 1000) and margin > R(3, 125) and F < R(-3, 125)
        for Y in (*levels, R(-1), R(1)):
            check_exact(levels, b, gamma, Y)
    check_exact(levels, b, [(0, R(1, 30)*di) for di in d], levels[1])
    check_exact(levels, b, [(0, 0)]*3, R(-1))
    check_exact(levels, [R(1, 3), R(1, 6), R(1, 2)],
                [(R(1, 3), 0), (R(1, 6), 0), (R(-1, 2), 0)], R(1))
    print("Exact combined-margin identities and auxiliary obstructions verified.")


def ball(lo, hi):
    return arb(str((lo+hi)/2), str((hi-lo)/2))


def inner_box(v, w):
    return sum(a.conjugate()*b for a, b in zip(v, w))


def apply_box(K, u):
    return [sum(a*b for a, b in zip(row, u)) for row in K]


def abs_sq(z):
    return z.real**2 + z.imag**2


def completion_test(outer):
    levels = (-outer, Q(-1, 4), outer)
    y = [ball(yi-RADIUS, yi+RADIUS) for yi in levels]
    b = [ball(bi-RADIUS, bi+RADIUS) for bi in MASSES[:2]]
    b.append(1-b[0]-b[1])
    sqrt2 = arb(2).sqrt()
    imag = acb(0, sqrt2)
    c = [(2+imag*yi)/(3-2*yi*yi+2*imag*yi) for yi in y]

    def ty(yi):
        value = 1
        for node in nodes:
            delta = imag*(yi-arb(str(node)))
            value *= delta/(1+delta)
        return value

    tau = list(map(ty, y))
    K = [[(1-ti*tj.conjugate())/(1+imag*(yi-yj)) for yj, tj in zip(y, tau)]
         for yi, ti in zip(y, tau)]
    bc = [bi*ci for bi, ci in zip(b, c)]
    m = apply_box(K, bc)
    s = sum(bi*abs_sq(ci) for bi, ci in zip(b, c))
    variance = sum(b[i]*b[j]*(y[i]-y[j])**2 for i in range(3) for j in range(i))
    mu2 = inner_box(bc, m).real
    assert variance > arb("107/1000") and mu2 < arb("51/100")
    assert s >= arb("1/2") and s <= arb("2/3")

    mean = sum(bi*yi for bi, yi in zip(b, y))
    null = [y[2]-y[1], y[0]-y[2], y[1]-y[0]]
    g_line = [-bi*(yi-mean)/variance.sqrt() for bi, yi in zip(b, y)]
    null_norm = sum(di*di/bi for di, bi in zip(null, b)).sqrt()
    null_line = [di/null_norm for di in null]
    kappa = arb(11)/2700
    margin = arb(1)/1000
    level_weights = []
    for yi in y:
        left = 1/(1+2*(yi-1)**2)-arb(1)/9
        right = 1/(1+2*(yi+1)**2)-arb(1)/9
        e = 2-2*yi**2
        level_weights.append(((left+right)/2, left-right, e/(3*(1-e+2*imag))))

    def test(box):
        alpha, x, k = (ball(*bounds) for bounds in box)
        chi = alpha**2+x**2+2*k**2
        if chi.lower() > 1:
            return 0
        r = (1-chi).nonnegative_part()
        omega = acb(x, k*sqrt2)
        gam = [alpha*gi+omega*di for gi, di in zip(g_line, null_line)]
        lc = [gi*ci for gi, ci in zip(gam, c)]
        ell = apply_box(K, lc)
        t0 = inner_box(lc, ell).real
        amin = [abs_sq(gi)/bi for gi, bi in zip(gam, b)]
        Dc = sum((bi+ai)*w[0]+gi.real*w[1]+(w[2]*acb(bi-ai, 2*gi.imag)).real
                 for bi, ai, gi, w in zip(b, amin, gam, level_weights))
        Dmax = Dc+4*r/9
        h = t0-mu2+2*s/3-arb(2)/9
        if 2*h**2-arb(4)/27*(arb(2)/3-s)-kappa*Dmax > margin:
            return 1
        pc = [ai*li-gi*mi for ai, gi, li, mi in zip(amin, gam, ell, m)]
        nc = [gi.conjugate()*li-bi*mi for gi, bi, li, mi in zip(gam, b, ell, m)]
        jc = [pi+2*lci/3 for pi, lci in zip(pc, lc)]
        mixed = inner_box(ell, jc)
        normJ = inner_box(jc, apply_box(K, jc)).real
        L0 = (inner_box(nc, apply_box(K, nc)).real-inner_box(pc, apply_box(K, pc)).real
              -(inner_box(ell, pc).real-inner_box(m, nc).real)/3-kappa*Dmax)
        L = L0-margin
        if L > 0 and L*(L+r*(chi*t0-2*mixed.real))-r*r*(t0*normJ-abs_sq(mixed)) > 0:
            return 2
        return 3

    return test


def certify(outer):
    ctx.prec = 96
    test = completion_test(outer)
    stack = [((Q(0), Q(1)), (Q(-1), Q(1)), (Q(-3, 4), Q(3, 4)))]
    counts = [0]*4
    while stack:
        box = stack.pop()
        result = test(box)
        counts[result] += 1
        if result != 3:
            continue
        widths = [hi-lo for lo, hi in box]
        axis = max(range(3), key=lambda i: widths[i])
        if widths[axis] < Q(1, 2**11):
            raise ArithmeticError(f"Unresolved coherence box {box}.")
        lo, hi = box[axis]
        mid = (lo+hi)/2
        for limits in ((lo, mid), (mid, hi)):
            child = list(box)
            child[axis] = limits
            stack.append(tuple(child))
    assert sum(counts[:3]) == counts[3]+1
    print(f"Certified outer levels ±{outer}, radius {RADIUS}, counts {counts}.", flush=True)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--exact-only", action="store_true")
    args = parser.parse_args()
    verify_exact()
    if not args.exact_only:
        certify(Q(9, 10))
        certify(Q(49, 50))
