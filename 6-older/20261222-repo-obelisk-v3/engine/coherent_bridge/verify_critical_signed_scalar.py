"""Reconstruct the audit's scalar certificates and check signed-defect extensions."""

import argparse
import hashlib
import subprocess
from fractions import Fraction as Q

from flint import arb, ctx
import sympy as sp

from critical_quartic_completion import Poly, R, defect, mul, norm, star
from verify_critical_three_feature_curve import curve_polynomials, numerator

KAPPA = Q(11, 2700)
PIN = "a2321fc9b2202ff3b21fa2a3f172cd71cd48687c"
BLOBS = {
    "critical_three_negative_levels.py": "0270457fb9cec4a03e01fea2088f83ee39770c06",
    "critical_quartic_completion.py": "00660880a7ca7a41e7972826633f211b9ed6e4ed",
    "verify_critical_three_joint_completion.py": "12b3fcdc82abc9946b852b910cd484cba9f27f12",
}


def verify_source_bindings():
    def git(*args):
        return subprocess.check_output(["git", *args])

    for name, blob in BLOBS.items():
        assert git("rev-parse", f"{PIN}:engine/coherent_bridge/{name}").decode().strip() == blob
    raw = git("show", f"{PIN}:engine/coherent_bridge/critical_quartic_completion.py")
    assert hashlib.sha256(raw).hexdigest() == "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486"
    assert not git("ls-tree", PIN, "theory/acquisition/critical-three-budget.md")
    print("Verified the audit's three corrected source bindings.")


def verify_support():
    """Bind the audit's supporting polynomial to the actual nine-filter coordinates."""
    y = Poly([0, 1])
    J2 = 9-4*y*y+4*y**4
    P, _, basis = curve_polynomials()
    vector = [
        (R(303, 500), R(181, 500)),
        (R(467, 1000), -R(27, 250)),
        (R(0), -R(1, 4)),
        (R(61, 1000), R(0)),
        (-R(1, 1000), R(0)),
    ] + [(R(0), R(0))]*4
    N = sum(map(norm, vector))
    assert N == R(999463, 10**6)
    u = numerator(basis, vector)
    real = mul(mul(star(u), P), mul((2, y), (3-2*y*y, -2*y)))[0]
    denominator = norm(P)*J2
    E0 = (1+2*y*y)*(36*y*y-12*y+19)*(36*y*y+12*y+19)
    P8 = Poly([895280, 14497, 4710687, -135628, 9094054, 144456, 7453872, -31968, 2936736])
    assert 500*J2*E0*real == P8*denominator

    z = sp.Symbol("y")
    as_sym = lambda p: sum(sp.Rational(str(coef))*z**k for k, coef in enumerate(p.coeffs()))
    assert sp.Poly(as_sym(P8), z).count_roots(-1, 1) == 0 and min(P8(-1), P8(1)) > 0
    B0 = (720*z**4-293*z*z+2474)/(500*as_sym(J2))
    A0 = as_sym(P8)/(500*as_sym(J2)*as_sym(E0))
    diff = sp.cancel(A0*A0-sp.Rational(str(N))*(B0+sp.Rational(894, 10**9))**2)
    p, d = [sp.Poly(item, z) for item in sp.fraction(diff)]
    assert p.degree() == 20 and p.count_roots(-1, 1) == d.count_roots(-1, 1) == 0
    assert diff.subs(z, -1) > 0 and diff.subs(z, 1) > 0


def verify_signed_polynomials():
    y, z = sp.symbols("y z", real=True)
    G = 9-4*z+4*z*z
    # First component in (1, i sqrt(2)); subtract the signed endpoint piece.
    left = 1/(1+2*(y-1)**2)
    right = 1/(1+2*(y+1)**2)
    assert sp.cancel(left-right-8*y/9-32*y**3*(1-y*y)/(9*G.subs(z, y*y))) == 0
    w = (1-z)*(2+2*z)/((1+2*z)*G)
    delta = sp.Rational(2, 3)-(4+2*z)/G
    assert sp.cancel(w-delta-(1-z)*(2*z+16*z*z)/(3*(1+2*z)*G)) == 0
    sigma2 = (1-z)**2*(1024*z**3/81+sp.Rational(128, 9))/G**2
    bound = sp.Poly(sp.Rational(81, 100)*81*(1+z)*G-64*(8*z**3+9)*(1-z)*(1+2*z), z)
    assert sp.cancel(sp.Rational(81, 100)*w-sigma2-2*(1-z)*bound.as_expr()/(81*(1+2*z)*G**2)) == 0
    assert bound.count_roots(0, 1) == 0 and min(bound.eval(0), bound.eval(1)) > 0
    for y0 in map(R, ("-1", "-1/3", "0", "1/7", "1")):
        z0 = y0*y0
        G0 = 9-4*z0+4*z0*z0
        du = R(4, 9)-4*(1-z0)*(3-2*z0)/(9*G0)
        dv = R(4, 3)*(4+2*z0)/G0-R(4, 9)
        assert du == defect(y0, R(0), R(1), (0, 0))
        assert dv == defect(y0, R(1), R(0), (0, 0))
        sigma = (8*y0/9+32*y0**3*(1-z0)/(9*G0), -8*(1-z0)/(3*G0))
        gamma = (R(1, 17), -R(2, 31))
        assert defect(y0, R(2, 5), R(3, 7), gamma) == R(3, 7)*du+R(2, 5)*dv+mul(sigma, gamma)[0]


def number(q):
    return arb(str(q))


def ball(lo, hi):
    return arb(str((lo+hi)/2), str((hi-lo)/2))


def core_bound(s, mu, chi):
    return (1+chi)*mu-(number(Q(2, 3))+chi)*s+number(Q(2, 9))


def replay_audit_cuts():
    for index in range(512):
        s = ball(Q(1, 2)+Q(index, 3072), Q(1, 2)+Q(index+1, 3072))
        cases = [
            (number(Q(1, 2)), (number(Q(427, 1000))*s+number(Q(9, 25)))**2, Q(1, 1000)),
            (arb(1), number(Q(19, 40)), Q(1, 10000)),
        ]
        for chi, mu, margin in cases:
            h = core_bound(s, mu, chi)
            target = number(Q(4, 27))*(number(Q(2, 3))-s)
            target += number(KAPPA)*(4*s/3+4*(chi*(4*s/3-number(Q(4, 9)))).sqrt()/3)
            assert h > 0 and 2*h**2-target > number(margin)
    assert KAPPA*Q(16, 9) == Q(44, 6075)
    print("Replayed both audit cuts on 512 overlap boxes each.")


def verify_larger_budget_cut():
    chi = number(Q(53, 100))
    pending = [((Q(1, 2), Q(2, 3)), (Q(0), Q(1, 4)))]
    accepted = 0
    while pending:
        box = pending.pop()
        s, u = [ball(*ends) for ends in box]
        delta = number(Q(2, 3))-s
        A = delta+u
        mu_support = (number(Q(427, 1000))*s+number(Q(9, 25)))**2
        mu_projection = s**2+4*A**2
        mu = max(mu_support.lower(), mu_projection.lower())
        h = core_bound(s, mu, chi)
        upper_D = 4*s/3+number(Q(9, 10))*(chi*A).nonnegative_part().sqrt()
        if h > 0 and 2*h**2-number(Q(4, 27))*delta-number(KAPPA)*upper_D > number(Q(1, 2500)):
            accepted += 1
            continue
        axis = max(range(2), key=lambda i: box[i][1]-box[i][0])
        lo, hi = box[axis]
        assert hi-lo >= Q(1, 2**17), f"Unresolved box {box}"
        mid = (lo+hi)/2
        for limits in ((lo, mid), (mid, hi)):
            child = list(box)
            child[axis] = limits
            pending.append(tuple(child))
    print(f"Certified chi <= 53/100 on {accepted} closed boxes.")


def verify_wider_budget_cut():
    """Same scalar majorant, one thousandth past 53/100, with a smaller margin."""
    chi = number(Q(267, 500))
    pending = [((Q(1, 2), Q(2, 3)), (Q(0), Q(1, 4)))]
    accepted = 0
    while pending:
        box = pending.pop()
        s, u = [ball(*ends) for ends in box]
        delta = number(Q(2, 3))-s
        A = delta+u
        mu_support = (number(Q(427, 1000))*s+number(Q(9, 25)))**2
        mu_projection = s**2+4*A**2
        mu = max(mu_support.lower(), mu_projection.lower())
        h = core_bound(s, mu, chi)
        upper_D = 4*s/3+number(Q(9, 10))*(chi*A).nonnegative_part().sqrt()
        if h > 0 and 2*h**2-number(Q(4, 27))*delta-number(KAPPA)*upper_D > number(Q(1, 5000)):
            accepted += 1
            continue
        axis = max(range(2), key=lambda i: box[i][1]-box[i][0])
        lo, hi = box[axis]
        assert hi-lo >= Q(1, 2**17), f"Unresolved box {box}"
        mid = (lo+hi)/2
        for limits in ((lo, mid), (mid, hi)):
            child = list(box)
            child[axis] = limits
            pending.append(tuple(child))
    assert accepted == 15378
    print(f"Certified chi <= 267/500 on {accepted} closed boxes.")


def verify_second_moment_extensions():
    assert (Q(23, 50)-Q(4, 9))**3 > Q(1, 25)**4
    assert Q(81, 200)**2 < Q(2, 3)**4
    hmin = 2*Q(23, 50)-Q(8, 9)
    assert 8*hmin-KAPPA*Q(25, 6) > 0
    assert -Q(20, 3)*hmin+Q(4, 27)+KAPPA*Q(38, 9) < 0
    rows = [
        (Q(15, 32), Q(0), Q(63, 250), Q(1, 15000)),
        (Q(23, 50), Q(3, 4), Q(9, 40), Q(1, 10000)),
    ]
    for mu, g, bound, margin in rows:
        assert Q(81, 200)**2*(mu-Q(4, 9)) < bound**4
        assert 2*(2*mu-Q(8, 9))**2-KAPPA*(Q(8, 9)-8*g/9+bound) > margin
    print("Certified signed second-moment cuts with and without a gauge lower bound.")


def verify_high_gauge_constants():
    from verify_critical_witness_remainder import check_tangent

    # Positive defect weights, then displaced and collapsed measure bounds.
    assert Q(32, 729)/4 > Q(1, 96)
    assert Q(32, 729)*Q(3, 4) > Q(1, 32)
    assert Q(9, 8)*(1+6*96) < 650 and 2*650 < 37**2
    assert Q(81, 16)*(2+72*32) < 11700
    assert Q(8, 3)*11700 < 177**2 and Q(8, 3)*32 < 10**2
    assert Q(1, 64)*(Q(1024, 81)+Q(128, 9)) < 1
    assert Q(10, 7)**2 > 2
    assert 11700*Q(10, 7)+177 < 16900
    assert 96*Q(10, 7)+10 < 148
    assert 4*16900+1300*Q(10, 7)+148 < 70000
    assert 70000+4*148 < 71000
    small = Q(1, 10**11)
    assert 16900*small < 1 and 5*38+37 < 230 and 71000*small < 1
    error = (26*(231+230)*71000+Q(25, 3)*231**3*Q(10, 7)
             + 2*231**4*small)
    assert error < 2*10**9 and error*small < Q(1, 18)
    assert Q(1, 18)-2*KAPPA == Q(32, 675)
    check_tangent()
    print("Verified explicit high-gauge tangent and transfer constants.")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bindings", action="store_true")
    args = parser.parse_args()
    if args.bindings:
        verify_source_bindings()
    ctx.prec = 96
    verify_support()
    verify_signed_polynomials()
    replay_audit_cuts()
    verify_larger_budget_cut()
    verify_wider_budget_cut()
    verify_second_moment_extensions()
    verify_high_gauge_constants()
