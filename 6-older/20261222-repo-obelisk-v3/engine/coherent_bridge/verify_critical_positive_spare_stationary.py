"""Check the high-gauge budget slope and exact stationary-ray identities."""

from fractions import Fraction
from hashlib import sha256
from pathlib import Path

import sympy as sp
from flint import arb, ctx

from critical_quartic_completion import R, defect, inner, norm, overlap, scale
from verify_critical_arbitrary_three_energy import action, verify_symbol
from verify_critical_three_budget import KAPPA, as_ball, budget_ray, eval_ball, kernel


SOURCES = {
    "theory/acquisition/critical-zero-spare-closure.md":
        "74e65225cbbab3075814647d47431e74fca9d57b5ed9b78accd2b3101e76c636",
    "theory/acquisition/critical-inward-loss.md":
        "312a421c1e20471c3cd7c5dc8f5c57774671768133a343c2fedfd05b5e07fdd0",
    "theory/acquisition/critical-signed-scalar.md":
        "42a8d7ddbcc0c66808113bc752e0c3b6fdb6d0785b09567433534184b7b990d2",
    "theory/acquisition/critical-three-negative-stratum.md":
        "c95e640b59c3926890753567875408a57ee0a38a8117723e9227ad7b188a486c",
    "engine/coherent_bridge/verify_critical_three_budget.py":
        "224dac697df274bf66ffd5b8dfa74cb77cea7777ed78c984ea80038ffa2863b2",
}


def check_constants():
    q = sp.Rational
    alpha = q(1, 440)
    root_two = sp.sqrt(2)
    outer = q(1, 2)+5*alpha
    assert 1-2*alpha**2 > sp.sqrt(3)/2
    assert outer/(sp.sqrt(q(1, 2)-outer*alpha)+sp.sqrt(q(1, 2))) < q(".37")
    assert 4+2*q(".37")**2 < q("2.1")**2
    assert sp.sqrt(2/(1+sp.sqrt(1-alpha**2)))+q("2.1")+2*alpha < q("3.2")
    assert q("2.1")+4*alpha < q("2.2")
    assert 2*root_two+8*alpha**2 < 3
    assert 2*root_two+2*root_two < 6
    assert q("3.2")*root_two+3*alpha < 5
    assert q("2.1")*root_two+3*alpha < 3
    assert q("3.2")+6*alpha < q("3.3")
    assert 5+3+alpha < 9
    assert sp.sqrt(q(2, 3)) < q(".817")
    assert q(".817")+q("2.2")*alpha < q(".823")
    assert q(".817")/3 < q(".273")
    assert 9*q(".823")+q("2.2")/3 < q("8.2")
    assert q(".273")+q("8.2")*alpha < q(".293")
    assert q(".273")+(5*q(".823")+q(2, 3)*q("2.2"))*alpha < q(".287")
    assert (q(2, 3)+9*alpha)*q("8.2")+9*q(".273") < q("8.1")
    assert 2*q(".287")*q("8.1")+5*q(".293")**2+q(2, 3)*q("8.2")*(q(".293")+q(".273")) < q("8.2")
    assert 9*q(".823")+q(2, 3)*q("2.2") < q("8.9")
    assert q("8.9")**2/(q(1, 3)-alpha**2) < 238
    assert 2*q(".287")*q(".823")+q(".823")**2 < q("1.15")
    assert 238+q("1.15")+2*q(11, 2700) < 240
    assert sp.sqrt(32**2+2*24**2) < 72
    assert q(8, 9)+1 < 2
    assert q(100, 99)+q(4, 9)+q(1, 6) < 2
    assert q(2, 81)-q(4, 9)*q(11, 2700) == q(139, 6075)
    assert q(139, 6075)-q("8.2")*alpha-240*alpha**2 > q(1, 350)
    assert q(139, 6075)-q("8.2")/500-q(240, 500**2) > q(1, 200)


def check_reference():
    levels = (R(-1), R(1))
    masses = (R(1, 2), R(1, 2))
    seed = ((R(1, 2), R(0)), (R(-1, 2), R(0)))
    for energy in (R(-1), R(0), R(1), R(1, 7)):
        K = kernel((*levels, energy), True)
        a = [scale(K[i][2], seed[i][0]) for i in range(2)]
        e = inner(a, [overlap(y) for y in levels])
        budget, filtered, actual_defect = budget_ray(levels, masses, seed, energy, filtered=True)
        assert budget == 1 and filtered(1) == actual_defect(1) == 0
        assert filtered.derivative()(1)/2 == R(2, 81)+norm(e)/3
        L = R(4, 9)-defect(energy, R(0), R(1), (0, 0))
        assert actual_defect.derivative()(1)/2 == -R(4, 9)+L


def check_identities():
    a0, a1, a2, a4, a6 = sp.symbols("a0 a1 a2 a4 a6", real=True)
    z, t, w = sp.symbols("z t w", positive=True)
    P = a0+a1*z+a2*z**2+a4*z**4+a6*z**6
    slope = sp.diff(P, z)
    assert sp.expand(P-z*slope/2-(a0+a1*z/2-a4*z**4-2*a6*z**6)) == 0
    k = -a1/(2*z)+(t+z)**2*(a4+a6*(t*t+2*z*z))
    assert sp.expand(P.subs(z,t)-P-(t*t-z*z)*slope/(2*z)-(t-z)**2*k) == 0
    secant = ((1-z*z)*P.subs(z,w)+(z*z-w*w)*P.subs(z,1))/(1-w*w)
    curvature = a4+a6*(1+w*w+z*z)-a1/((w+z)*(z+1)*(1+w))
    assert sp.cancel(secant-P-(z*z-w*w)*(1-z*z)*curvature) == 0
    assert sp.cancel((z*z-w*w)/((w+z)*(z+1)*(1+w))
                     -(1/(1+w)-1/(1+z))) == 0
    x = sp.Symbol("x", positive=True)
    f = -1/(1+sp.sqrt(x))
    assert sp.simplify(sp.diff(f, x)-1/(2*sp.sqrt(x)*(1+sp.sqrt(x))**2)) == 0
    assert sp.simplify(sp.diff(f, x, 2)
                       +(1+3*sp.sqrt(x))/(4*x**sp.Rational(3, 2)*(1+sp.sqrt(x))**3)) == 0
    cutoff = (sp.sqrt(97)-4)/9
    assert sp.simplify(1-cutoff**2-8*cutoff/9) == 0


def check_stationary_example():
    levels = [R(-323, 1000), R(-295, 1000), R(97, 100)]
    masses = [R(8052, 10000), R(1142, 10000), R(806, 10000)]
    gaps = [levels[2]-levels[1], levels[0]-levels[2], levels[1]-levels[0]]
    seed = [(g, -R(329, 2000)*d) for g, d in
            zip([R(-5794, 100000), R(9497, 100000), R(-3703, 100000)], gaps)]
    Y = R(49, 50)
    h, F9, D = budget_ray(levels, masses, seed, Y, filtered=True)
    _, F, _ = budget_ray(levels, masses, seed, Y, filtered=False)
    P = F9+KAPPA*D
    z = sp.Symbol("z")
    polynomial = sp.Poly.from_list([sp.Rational(str(c)) for c in reversed(P.coeffs())], z)
    for seed_scale in (R(1, 4), R(1, 2), R(3, 4)):
        assert verify_symbol(levels, masses, [scale(g, seed_scale) for g in seed], Y) == (
            P(seed_scale), F9(seed_scale), F(seed_scale))
    strict_maxima = []
    for ((lo, hi), multiplicity) in polynomial.diff().intervals(eps=sp.Rational(1, 10**28)):
        if hi <= 0 or sp.Rational(str(h))*lo**2 > 1:
            continue
        box = arb(str((lo+hi)/2), str((hi-lo)/2))
        assert box > 0 and as_ball(h)*box**2 < 1 and multiplicity == 1
        if eval_ball(P.derivative().derivative(), box) < 0:
            strict_maxima.append(box)
    assert len(strict_maxima) == 1
    point = strict_maxima[0]
    assert arb("437/1000") < as_ball(h)*point**2 < arb("438/1000")
    assert eval_ball(P, point) < arb("-509/2000")
    assert eval_ball(F9, point) < arb("-509/2000")
    assert eval_ball(F, point) < arb("-509/2000")
    for name, poly in (("P", P), ("F9", F9), ("physical F", F)):
        print(f"{name} at saved strict maximum: {eval_ball(poly, point).str(14)}")
    for endpoint_budget in (R(2, 25), R(267, 500), R(1)):
        endpoint = as_ball(endpoint_budget/h).sqrt()
        assert endpoint_bracket(P, point, endpoint) < 0


def endpoint_bracket(poly, point, endpoint):
    return (-as_ball(poly[1])/(2*point)
            +(endpoint+point)**2*(as_ball(poly[4])
                                   +as_ball(poly[6])*(endpoint**2+2*point**2)))


def check_signed_bracket_obstruction():
    def rational(value):
        return R(str(Fraction(value)))

    levels = list(map(rational, ("-.99998", ".14", ".999997")))
    masses = list(map(rational, (".36945", ".01009", ".62046")))
    Y, a, c, d, point = map(rational, ("-.95118", "1.03796", ".00137", ".00123", ".766"))
    mean = sum(y*b for y, b in zip(levels, masses))
    gaps = [levels[2]-levels[1], levels[0]-levels[2], levels[1]-levels[0]]
    seed = [(-a*b*(y-mean)+c*gap, d*gap) for y, b, gap in zip(levels, masses, gaps)]
    h, F9, D = budget_ray(levels, masses, seed, Y, filtered=True)
    _, F, _ = budget_ray(levels, masses, seed, Y, filtered=False)
    P = F9+KAPPA*D
    assert verify_symbol(levels, masses, [scale(g, point) for g in seed], Y) == (
        P(point), F9(point), F(point))
    chi = h*point**2
    V = sum(b*(y-mean)**2 for y, b in zip(levels, masses))
    g = point*a*V
    cols = list(map(overlap, levels))
    bc = list(map(scale, cols, masses))
    s = inner(cols, bc)[0]
    mu2 = inner(bc, action(kernel(levels, True), bc))[0]
    assert R(267, 500) < chi < 1 and R(37, 200) < g < R(3, 4)
    assert R(1, 2) < s < R(2, 3) and V > R(107, 1000) and mu2 < R(15, 32)
    ad = sum(b*(1-y*y)*(2+2*y*y)/((1+2*y*y)*(9-4*y*y+4*y**4))
             for y, b in zip(levels, masses))
    scalar = (2*as_ball(max(0, 2*mu2-5*s/3+R(2, 9)))**2-4*as_ball(R(2, 3)-s)/27
              -as_ball(KAPPA)*(as_ball(4*s/3-8*g/9)+arb(".9")*as_ball(chi*ad).sqrt()))
    assert scalar < 0
    saturation = as_ball(1/h).sqrt()
    # Dividing by h converts the bracket from the seed to the unit-budget coordinate.
    assert endpoint_bracket(P, as_ball(point), saturation)/as_ball(h) < arb("-11/50")
    q0 = arb("267/500")
    lo = q0.sqrt()
    width = 1-q0
    a1 = as_ball(P[1])*saturation
    a4 = as_ball(P[4])*saturation**4
    a6 = as_ball(P[6])*saturation**6
    assert a1 < 0
    beta = a4+(1+2*q0)*a6-a1/(2*(1+lo)**2)
    m = -eval_ball(P, lo*saturation)/width
    assert m+width*beta > arb("1/30")
    assert P.derivative()(point) > R(13, 100)
    for name, poly in (("P", P), ("F9", F9), ("physical F", F)):
        assert poly(point) < -R(7, 250)
        print(f"{name} at signed-bracket obstruction: {as_ball(poly(point)).str(14)}")


if __name__ == "__main__":
    root = Path(__file__).resolve().parents[2]
    for source, digest in SOURCES.items():
        assert sha256((root/source).read_bytes()).hexdigest() == digest, source
    ctx.prec = 192
    check_constants()
    check_reference()
    check_identities()
    check_stationary_example()
    check_signed_bracket_obstruction()
    print("High-gauge slope constants, stationary identities, and exact ray replay passed.")
