"""Exact saturated phase polynomial, uniform phase tube, and surviving violation queries."""

import argparse
import hashlib
import subprocess

from flint import acb, acb_mat, arb, ctx

from critical_quartic_completion import (
    Poly, R, add, defect, mul, nodes, norm, overlap, scale, star, sub,
)
from verify_critical_arbitrary_three_energy import verify_symbol
from verify_critical_three_budget import KAPPA, budget_ray, kernel

SOURCE = "9efbceb8337e572baadb0b83ab7fbbf517bb34af"
MIDPOINT_AUDIT = "a2321fc9b2202ff3b21fa2a3f172cd71cd48687c"
MIDPOINT_RECEIPT = "reviews/20261124-critical-midpoint-audit.md"
DEPENDENCIES = (
    "critical_quartic_completion.py",
    "critical_three_negative_levels.py",
    "critical_quartic_smt.py",
    "verify_critical_arbitrary_three_energy.py",
    "verify_critical_three_budget.py",
    "verify_critical_signed_scalar.py",
)


def saturated_phase(levels, masses, seed):
    """Return H(t), d(t)^3 with M(t)=H(t)/d(t)^3 for an exact saturated seed."""
    assert len(levels) == len(masses) == len(seed) == 3
    assert all(-1 <= a < b <= 1 for a, b in zip(levels, levels[1:]))
    assert min(masses) > 0 and sum(masses) == 1
    assert sum(norm(value)/b for value, b in zip(seed, masses)) == 1
    assert sum(value[0] for value in seed) == sum(value[1] for value in seed) == 0
    g = -sum(y*value[0] for y, value in zip(levels, seed))
    assert g >= 0 and sum(y*value[1] for y, value in zip(levels, seed)) == 0
    mean = sum(b*y for b, y in zip(masses, levels))
    V = sum(b*(y-mean)**2 for b, y in zip(masses, levels))
    base = [(-g*b*(y-mean)/V, 0) for b, y in zip(masses, levels)]
    axis = list(map(sub, seed, base))
    t = Poly([0, 1])
    D0 = 1+2*t*t
    phase = (1-2*t*t, 2*t)
    G = [add(scale(a, D0), mul(d, phase)) for a, d in zip(base, axis)]
    T = kernel(levels, True)

    # The quadratic phase-phase product already used |phase/D0|=1.
    def entry(Tij, ai, aj, di, dj, bi, bj):
        constant = add(mul(star(ai), aj), mul(star(di), dj))
        variable = add(mul(star(ai), mul(dj, phase)), mul(star(mul(di, phase)), aj))
        term = scale(add(scale(constant, D0), variable), 1/bi)
        return mul(Tij, sub(term, (bj*D0, 0)))

    H = [[entry(Tij, ai, aj, di, dj, bi, bj)
          for Tij, aj, dj, bj in zip(row, base, axis, masses)]
         for row, ai, di, bi in zip(T, base, axis, masses)]

    def apply(vector):
        return [sum_pairs(mul(a, b) for a, b in zip(row, vector)) for row in H]

    v = apply(list(map(overlap, levels)))
    Hv = apply(v)
    F9 = sum(b*(mul(star(a), c)[0]+D0*norm(a)/3) for b, a, c in zip(masses, v, Hv))
    Dnum = Poly([])
    for y, b, a, d, gamma_num in zip(levels, masses, base, axis, G):
        positive_num = (D0*(norm(a)+norm(d))+2*mul(star(a), mul(d, phase))[0])/b
        Dnum += (D0*defect(y, b, R(0), (0, 0))
                 +positive_num*defect(y, R(0), R(1), (0, 0))
                 +gamma_num[0]*defect(y, R(0), R(0), (R(1), 0))
                 +gamma_num[1]*defect(y, R(0), R(0), (0, R(1))))
    return -F9-KAPPA*D0**2*Dnum, D0**3


def sum_pairs(values):
    out = (0, 0)
    for value in values:
        out = add(out, value)
    return out


def ray_margin(levels, masses, seed, Y):
    """Q(z) is the actual margin; its positive interval extrema need at most one minimum."""
    budget, F9, D = budget_ray(levels, masses, seed, Y, filtered=True)
    return budget, -F9-KAPPA*D


def verify_exact():
    levels = [R(-4, 5), R(0), R(3, 5)]
    masses = [R(2, 9), R(2, 9), R(5, 9)]
    seed = [(R(1, 3), 0), (R(-1, 3), 0), (R(0), 0)]
    H, den = saturated_phase(levels, masses, seed)
    assert H.degree() == den.degree() == 6
    for t in (R(-5), R(-2, 7), R(0), R(1, 9), R(3)):
        mean = sum(b*y for b, y in zip(masses, levels))
        V = sum(b*(y-mean)**2 for b, y in zip(masses, levels))
        g = -sum(y*a for y, (a, _) in zip(levels, seed))
        base = [(-g*b*(y-mean)/V, 0) for b, y in zip(masses, levels)]
        phase = scale((1-2*t*t, 2*t), 1/(1+2*t*t))
        gamma = [add(a, mul(sub(d, a), phase)) for a, d in zip(base, seed)]
        for Y in (R(-1), levels[1], R(1)):
            q, _, _ = verify_symbol(levels, masses, gamma, Y)
            h, margin = ray_margin(levels, masses, gamma, Y)
            assert h == 1 and margin(1) == H(t)/den(t) == -q
            der = margin.derivative()
            assert der[2] == der[4] == 0 and der[5] <= 0
        flipped = [sub(scale(a, 2), d) for a, d in zip(base, seed)]
        q, _, _ = verify_symbol(levels, masses, flipped, R(0))
        assert H[6]/den[6] == -q
    # Gauge zero leaves the filtered form constant, even though the actual defect can vary.
    g_zero = [(R(3, 14), 0), (-R(1, 2), 0), (R(2, 7), 0)]
    zero_masses = [abs(a) for a, _ in g_zero]
    H0, den0 = saturated_phase(levels, zero_masses, g_zero)
    for t in (R(0), R(1, 7), R(-2, 5)):
        phase = scale((1-2*t*t, 2*t), 1/(1+2*t*t))
        gamma = [mul(value, phase) for value in g_zero]
        q, f9, _ = verify_symbol(levels, zero_masses, gamma, R(1))
        assert f9 == verify_symbol(levels, zero_masses, g_zero, R(1))[1]
        assert H0(t)/den0(t) == -q

    # The maximum-gauge circle collapses to a single point.
    symmetric = [R(-4, 5), R(0), R(4, 5)]
    symmetric_masses = [R(9, 32), R(7, 16), R(9, 32)]
    cap_seed = [(-b*y/R(3, 5), 0) for b, y in zip(symmetric_masses, symmetric)]
    Hcap, dcap = saturated_phase(symmetric, symmetric_masses, cap_seed)
    assert Hcap == Hcap(0)*dcap
    print("Exact phase sextic, omitted phase, gauge endpoints, ray derivatives, "
          "and saturated completion independence passed.")


def ball(x, radius=0):
    return arb(str(x), str(radius))


def tube():
    """One outward-rounded box proves the Fourier lower bound on every full phase circle."""
    radius = R(1, 20000)
    ys = [ball(R(v, 1000), radius) for v in (-856, -13, 952)]
    bs = [ball(R(v, 1000), radius) for v in (426, 263)]
    bs.append(1-bs[0]-bs[1])
    lam = ball(R(972, 1000), radius)
    assert -1 < ys[0] < ys[1] < ys[2] < 1 and all(b > 0 for b in bs)
    v = [b.sqrt() for b in bs]
    mean = sum(b*y for b, y in zip(bs, ys))
    a = [vi*(y-mean) for vi, y in zip(v, ys)]
    V = sum(d*d for d in a)
    g = lam*V.sqrt()
    d = [v[(i+1)%3]*a[(i+2)%3]-v[(i+2)%3]*a[(i+1)%3] for i in range(3)]
    A = [-lam*x/V.sqrt() for x in a]
    B = [(1-lam**2).sqrt()*x/V.sqrt() for x in d]
    J = acb(0, arb(2).sqrt())
    c = [(2+J*y)/(3-2*y*y+2*J*y) for y in ys]
    w = acb_mat([[vi*ci] for vi, ci in zip(v, c)])
    s = (w.conjugate().transpose()*w)[0, 0].real
    tails = []
    for y in ys:
        tail = acb(1)
        for x in nodes:
            z = J*(y-ball(x))
            tail *= z/(1+z)
        tails.append(tail)
    K = [[(1-ti*tj.conjugate())/(1+J*(yi-yj))
          for yj, tj in zip(ys, tails)] for yi, ti in zip(ys, tails)]
    Q0 = acb_mat([[K[i][j]*(A[i]*A[j]+B[i]*B[j]-v[i]*v[j]) for j in range(3)]
                  for i in range(3)])
    Q1 = acb_mat([[K[i][j]*B[i]*A[j] for j in range(3)] for i in range(3)])
    mats = {-1: Q1.conjugate().transpose(), 0: Q0, 1: Q1}

    def product(left, right):
        out = {}
        for j, a in left.items():
            for k, b in right.items():
                key = j+k
                term = a*b
                out[key] = out[key]+term if key in out else term
        return out

    square = product(mats, mats)
    cube = product(square, mats)
    wstar = w.conjugate().transpose()
    fn = [-(wstar*(cube[n]+square[n]/3 if n < 3 else cube[n])*w)[0, 0] for n in range(4)]
    m = [sum(K[i][j]*bs[j]*c[j] for j in range(3)) for i in range(3)]
    mu = sum(b*ci.conjugate()*mi for b, ci, mi in zip(bs,c,m)).real
    assert ball(R(1, 2)) < s < ball(R(2, 3)) and V > ball(R(107, 1000))
    assert mu < ball(R(23, 50)) and 1-g*g > ball(R(1, 10**22))
    ad = sum(b*(1-y*y)*(2+2*y*y)/((1+2*y*y)*(9-4*y*y+4*y**4)) for b,y in zip(bs,ys))
    h_scalar = 2*mu-5*s/3+ball(R(2, 9))
    defect_cap = 4*s/3-8*g/9+ball(R(9, 10))*ad.sqrt()
    signed_scalar = 2*h_scalar.nonnegative_part()**2-4*(ball(R(2, 3))-s)/27-ball(KAPPA)*defect_cap
    assert signed_scalar < -ball(R(9, 1000))
    defect0, defect1 = arb(0), acb(0)
    for y, b, vi, ai, bi in zip(ys, bs, v, A, B):
        L, Rw = 1/(1+2*(y-1)**2)-ball(R(1, 9)), 1/(1+2*(y+1)**2)-ball(R(1, 9))
        esc = 2*(1-y*y)
        g_cross = esc/(3*(1-esc+2*J))
        dw, uw = (L+Rw)/2+g_cross.real, (L+Rw)/2-g_cross.real
        # D = dw b + uw |u|² + (L-Rw) Re gamma - 2 Im(g_cross) Im(gamma).
        cf = L-Rw+2*acb(0, g_cross.imag)
        defect0 += dw*b+uw*(ai**2+bi**2)+cf.real*vi*ai
        defect1 += uw*ai*bi+cf.conjugate()*vi*bi/2
    fn[0] -= ball(KAPPA)*defect0
    fn[1] -= ball(KAPPA)*defect1
    bound = fn[0].real-2*sum(abs(term) for term in fn[1:])
    assert bound > ball(R(7, 1000))
    # A phase that defeats even the actual-defect forced-q bound, using the same completion.
    phases = [acb(1), acb(-1), acb(0, 1), acb(0, -1)]
    phases += [acb(re, im)/arb(2).sqrt() for re in (-1,1) for im in (-1,1)]
    forced = []
    for phase in phases:
        gamma = [vi*(ai+phase.conjugate()*bi) for vi, ai, bi in zip(v,A,B)]
        cc = [gi*ci for gi,ci in zip(gamma,c)]
        t0 = sum(cc[i].conjugate()*K[i][j]*cc[j] for i in range(3) for j in range(3)).real
        D = defect0+2*(phase*defect1).real
        h = mu-t0-2*s/3+ball(R(2,9))
        forced.append(2*h*h-4*(ball(R(2,3))-s)/27-ball(KAPPA)*D)
    assert any(val < 0 for val in forced), forced
    print("Uniform saturated phase tube > 7/1000. Fourier lower enclosure:", bound)
    # The all-completion ray estimate gives a strictly positive margin through r=1/1000.
    assert R(7,1000)-(4+R(11,2025))/1000 > R(1,400)
    return bound


def bindings():
    frozen_hashes = {
        "critical_quartic_completion.py":
            "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486",
        "critical_three_negative_levels.py":
            "23ed0ef6e51d79fe7b51737b394aa256c8bc0cc17136e7f74868ea0bc6d028c5",
        "critical_quartic_smt.py":
            "c682d3ab0079437e5ac04ba062c2c7d69c0a5e0f03038172ddffcbd97d62f278",
        "verify_critical_arbitrary_three_energy.py":
            "7b50d6cc2dcf54b781e7c2d4f24a210382fe48dbee7dfd621eb60fc13be4c9a2",
        "verify_critical_three_budget.py":
            "224dac697df274bf66ffd5b8dfa74cb77cea7777ed78c984ea80038ffa2863b2",
        "verify_critical_signed_scalar.py":
            "d611941539f6b4eb94ca85f5d6887df97f10c658c45d65e44db0684bf5010e48",
    }
    for name, digest in frozen_hashes.items():
        frozen = subprocess.check_output(["git", "show", f"{SOURCE}:engine/coherent_bridge/{name}"])
        got = hashlib.sha256(frozen).hexdigest()
        assert got == digest
        print(got, name, "(frozen revision)")


    receipt = subprocess.check_output(["git", "show", f"{MIDPOINT_AUDIT}:{MIDPOINT_RECEIPT}"])
    digest = hashlib.sha256(receipt).hexdigest()
    assert digest == "c551ff246f2fd007fac4c262a60980265e04df73c52998016055fa723eeeb34f"
    print(digest, MIDPOINT_RECEIPT)


def export(branch):
    import z3
    from fractions import Fraction as Q
    from critical_three_negative_levels import violation_query

    solver = violation_query()
    y, b = ([z3.Real(f"{prefix}{i}") for i in range(3)] for prefix in ("y", "b"))
    V = sum(b[i]*b[j]*(y[i]-y[j])**2 for i in range(3) for j in range(i))
    c = [(z3.Real(f"c_{i}_re"), z3.Real(f"c_{i}_j")) for i in range(3)]
    m = [(z3.Real(f"m_{i}_re"), z3.Real(f"m_{i}_j")) for i in range(3)]
    s = sum(bi*(a*a+2*d*d) for bi, (a,d) in zip(b,c))
    mu = sum(bi*(a*x+2*d*z) for bi, (a,d),(x,z) in zip(b,c,m))
    r = z3.Real("a3")
    chi = 1-r
    g = -sum(yi*z3.Real(f"gr{i}") for i, yi in enumerate(y))
    solver.add(V > Q(107,1000), mu < Q(15,32), chi > Q(53,100),
               1-g*g > Q(1,10**22), z3.Or(g < Q(3,4), mu < Q(23,50)))
    if branch == "saturated":
        solver.add(r == 0, z3.Real("completion_level") == 0)
    else:
        solver.add(r > 0)
    ad = z3.Real("a_d")
    root = z3.Real("signed_defect_radical")
    wd = [z3.Real(f"signed_reference_weight_{i}") for i in range(3)]
    for yi, weight in zip(y, wd):
        z = yi*yi
        solver.add(weight*(1+2*z)*(9-4*z+4*z*z) == (1-z)*(2+2*z))
    solver.add(ad == sum(bi*di for bi,di in zip(b,wd)), root >= 0, root*root == chi*ad)
    A = (1+chi)*mu-(chi+Q(2,3))*s+Q(2,9)
    Ds = 4*s/3-Q(8,9)*g+Q(9,10)*root
    solver.add(2*z3.If(A > 0,A,0)**2-4*(Q(2,3)-s)/27-Q(11,2700)*Ds < 0)
    print(solver.to_smt2(), end="")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bindings", action="store_true")
    parser.add_argument("--export", choices=("saturated", "interior"))
    args = parser.parse_args()
    if args.export:
        export(args.export)
    else:
        ctx.prec = 128
        if args.bindings:
            bindings()
        verify_exact()
        tube()
