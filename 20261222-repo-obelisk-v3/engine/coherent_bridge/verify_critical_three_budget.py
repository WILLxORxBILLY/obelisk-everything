"""Exact budget-family coefficients, endpoint obstruction and whole-budget gap cover."""

import argparse
from fractions import Fraction as Q

from flint import acb, arb, ctx

from critical_quartic_completion import (
    Poly,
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
from verify_critical_arbitrary_three_energy import action, tail, verify_symbol

KAPPA = R(11, 2700)


def kernel(levels, filtered):
    physical = [[inv((1, yi-yj)) for yj in levels] for yi in levels]
    if not filtered:
        return physical
    tails = list(map(tail, levels))
    return [[mul(k, sub((1, 0), mul(ti, star(tj)))) for k, tj in zip(row, tails)]
            for row, ti in zip(physical, tails)]


def budget_ray(levels, masses, seed, Y, *, filtered):
    """Use gamma=z*seed, chi=z^2*seed_budget, and recompute the spare mass."""
    K = kernel((*levels, Y), filtered)
    seed_mass = [norm(g)/b for g, b in zip(seed, masses)]
    seed_budget = sum(seed_mass)
    c = list(map(overlap, levels))
    lc = [*map(mul, seed, c), (0, 0)]
    bc = [*map(scale, c, masses), (0, 0)]
    ell, m = action(K, lc), action(K, bc)
    p1 = [*(scale(mul(g, mi), -1) for g, mi in zip(seed, m)), ell[-1]]
    p3 = [*map(scale, ell[:3], seed_mass), scale(ell[-1], -seed_budget)]
    n0 = [*(scale(mi, -bi) for mi, bi in zip(m, masses)), (0, 0)]
    n2 = [*(mul(star(g), li) for g, li in zip(seed, ell)), (0, 0)]

    def pair(left, right):
        return inner(left, action(K, right))[0]

    f0 = -pair(n0, n0)-pair(bc, n0)/3
    f1 = pair(p1, p1)-2*pair(n0, n2)+(pair(lc, p1)-pair(bc, n2))/3
    f2 = 2*pair(p1, p3)-pair(n2, n2)+pair(lc, p3)/3
    f3 = pair(p3, p3)
    assert f3 >= 0
    du = defect(Y, R(0), R(1), (0, 0))
    d0 = sum(defect(y, b, R(0), (0, 0)) for y, b in zip(levels, masses))+du
    d1 = sum(defect(y, R(0), R(0), g) for y, g in zip(levels, seed))
    d2 = sum(defect(y, R(0), a, (0, 0)) for y, a in zip(levels, seed_mass))-seed_budget*du
    return seed_budget, Poly([f0, 0, f1, 0, f2, 0, f3]), Poly([d0, d1, d2])


def as_ball(x):
    return arb(str(x))


def eval_ball(poly, point):
    value = arb(0)
    for coefficient in reversed(poly.coeffs()):
        value = value*point+as_ball(coefficient)
    return value


def verify_ray_obstruction():
    levels = [R(-323, 1000), R(-295, 1000), R(97, 100)]
    masses = [R(8052, 10000), R(1142, 10000), R(806, 10000)]
    d = [levels[2]-levels[1], levels[0]-levels[2], levels[1]-levels[0]]
    seed = [(g, -R(329, 2000)*di) for g, di in
            zip([R(-5794, 100000), R(9497, 100000), R(-3703, 100000)], d)]
    Y = R(49, 50)
    h, F9, D = budget_ray(levels, masses, seed, Y, filtered=True)
    _, F, _ = budget_ray(levels, masses, seed, Y, filtered=False)
    full = F9+KAPPA*D
    for z in (R(1, 4), R(1, 2), R(3, 4)):
        P, q9, qphys = verify_symbol(levels, masses, [scale(g, z) for g in seed], Y)
        assert (P, q9, qphys) == (full(z), F9(z), F(z))
    V = sum(masses[i]*masses[j]*(levels[i]-levels[j])**2
            for i in range(3) for j in range(i))
    c = list(map(overlap, levels))
    bc = list(map(scale, c, masses))
    s = inner(c, bc)[0]
    mu2 = inner(bc, action(kernel(levels, True), bc))[0]
    assert V > R(107, 1000) and mu2 < R(51, 100) and R(1, 2) < s < R(2, 3)
    assert sum(g[0] for g in seed) == sum(g[1] for g in seed) == 0
    assert sum(y*g[1] for y, g in zip(levels, seed)) == 0
    assert sum(y*g[0] for y, g in zip(levels, seed)) < 0

    low, mid, high = (as_ball(x/h).sqrt() for x in (R(2, 25), R(49, 100), R(1)))
    Ms = [-eval_ball(full, z) for z in (low, mid, high)]
    assert Ms[1]+arb("1/20000") < Ms[0] and Ms[1]+arb("1/20000") < Ms[2]
    assert arb("509/2000") < Ms[1] < arb("1273/5000")
    assert eval_ball(F, mid) < arb("-32/125")
    derivative = full.derivative()
    assert eval_ball(derivative, low) > 0 and eval_ball(derivative, high) < 0
    print("Admissible interior margin is over 1/20000 below both endpoint margins.")


def ball(lo, hi):
    return arb(str((lo+hi)/2), str((hi-lo)/2))


def verify_all_budget_band():
    """Certify a full-mass and full-phase box using the covariance eigenvalue bound."""
    radius = Q(1, 1000)
    y = [ball(a-radius, a+radius) for a in (Q(-9, 20), Q(-1, 10), Q(9, 20))]
    J = acb(0, arb(2).sqrt())
    c = [(2+J*x)/(3-2*x**2+2*J*x) for x in y]

    def abs_sq(z):
        return z.real**2+z.imag**2

    t = []
    for zi in y:
        tau = acb(1)
        for z in nodes:
            d = J*(zi-arb(str(z)))
            tau *= d/(1+d)
        t.append(tau)
    G = [[c[i].conjugate()*c[j]*(1-t[i]*t[j].conjugate())/(1+J*(y[i]-y[j]))
          for j in range(3)] for i in range(3)]
    L = [[G[i][j]-G[i][2]-G[2][j]+G[2][2] for j in range(2)] for i in range(2)]
    area = L[0][0].real*L[1][1].real-abs_sq(L[0][1])

    def test(box):
        b = [ball(*ends) for ends in box]
        b.append(1-b[0]-b[1])
        if b[-1].upper() < 0:
            return 0
        b[-1] = b[-1].nonnegative_part()
        s = sum(bi*abs_sq(ci) for bi, ci in zip(b, c))
        if s.upper() < arb("1/2") or s.lower() > arb("2/3"):
            return 0
        V = sum(b[i]*b[j]*(y[i]-y[j])**2 for i in range(3) for j in range(i))
        if V.upper() < arb("107/1000"):
            return 0
        mu2 = sum(b[i]*G[i][j].real*b[j] for i in range(3) for j in range(3))
        if mu2.lower() > arb("51/100"):
            return 0
        trace = sum(bi*G[i][i].real for i, bi in enumerate(b))-mu2
        det = b[0]*b[1]*b[2]*area
        top = (trace+(trace**2-4*det).nonnegative_part().sqrt())/2
        h = mu2-top-2*s/3+arb(2)/9
        Dv = (4*s/3-arb(4)/9).nonnegative_part()
        Dmax = arb(4)/9+Dv+4*Dv.sqrt()/3
        if h > 0 and 2*h**2-arb(4)/27*(arb(2)/3-s)-as_ball(KAPPA)*Dmax > arb("1/1000"):
            return 1
        return 2

    stack = [((Q(0), Q(1)), (Q(0), Q(1)))]
    counts = [0, 0, 0]
    while stack:
        box = stack.pop()
        verdict = test(box)
        counts[verdict] += 1
        if verdict != 2:
            continue
        widths = [hi-lo for lo, hi in box]
        axis = max(range(2), key=lambda i: widths[i])
        if widths[axis] < Q(1, 2**12):
            raise ArithmeticError(f"Unresolved mass box {box}.")
        lo, hi = box[axis]
        middle = (lo+hi)/2
        for ends in ((lo, middle), (middle, hi)):
            child = list(box)
            child[axis] = ends
            stack.append(tuple(child))
    assert counts[0]+counts[1] == counts[2]+1
    print("Certified all admissible masses, phases, and budgets in spacing band.", counts)


def export_survivor(branch):
    import z3
    from critical_three_negative_levels import violation_query

    solver = violation_query()
    y = [z3.Real(f"y{i}") for i in range(3)]
    b = [z3.Real(f"b{i}") for i in range(3)]
    c = [(z3.Real(f"c_{i}_re"), z3.Real(f"c_{i}_j")) for i in range(3)]
    m = [(z3.Real(f"m_{i}_re"), z3.Real(f"m_{i}_j")) for i in range(3)]
    V = sum(b[i]*b[j]*(y[i]-y[j])**2 for i in range(3) for j in range(i))
    mu2 = sum(bi*(cr*mr+2*cj*mj) for bi,(cr,cj),(mr,mj) in zip(b,c,m))
    solver.add(V > Q(107, 1000), mu2 < Q(51, 100))
    r = z3.Real("a3")
    if branch == "zero-spare":
        solver.add(r == 0)
    else:
        solver.add(r > 0, r < Q(23, 25))
    print(solver.to_smt2(), end="")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--export", choices=("zero-spare", "interior"))
    args = parser.parse_args()
    if args.export:
        export_survivor(args.export)
    else:
        ctx.prec = 96
        verify_ray_obstruction()
        verify_all_budget_band()
