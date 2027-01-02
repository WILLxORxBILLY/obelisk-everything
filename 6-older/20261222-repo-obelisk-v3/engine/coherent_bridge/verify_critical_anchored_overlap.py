"""Exact inputs for the critical anchored overlap cut and quadratic collision collar."""

from hashlib import sha256
from pathlib import Path

from flint import fmpq as Q
import sympy as sp

from critical_quartic_completion import nodes, norm, overlap
from verify_critical_four_anchored_boundary import envelope_records, exact_psd
from verify_critical_four_anchored_bernstein import (
    coefficient_matrix,
    combine,
    physical_forms,
    radial_chart,
)


SOURCES = {
    "engine/coherent_bridge/critical_quartic_completion.py":
        "98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486",
    "engine/coherent_bridge/verify_critical_four_anchored_boundary.py":
        "288d39738e7943b87afed249330f787cf09ce1d2baf52e7bf2b5e850ea4fb627",
    "engine/coherent_bridge/verify_critical_four_anchored_bernstein.py":
        "20d5671628957680ecb3be5f60f50a9f5cff55c6cb09e6c5e93a699d373470d0",
    "theory/acquisition/critical-three-budget-closure.md":
        "965cc208ebbe664b307842090ff788837a80e02be88d2a4faa83ee2d010f0296",
}


def verify_weights_and_derivatives():
    y = sp.Symbol("y")
    q = sp.Rational
    Qy = 9 - 4*y**2 + 4*y**4
    s = (4 + 2*y**2)/Qy
    assert sp.cancel(q(2, 3) - s) == sp.cancel(
        q(2, 3)*(1-y*y)*(3-4*y*y)/Qy
    )
    assert sp.cancel(s - q(4, 9)) == sp.cancel(
        2*y*y*(17-8*y*y)/(9*Qy)
    )
    assert sp.expand(Qy - 8) == sp.expand((2*y*y - 1)**2)
    assert q(4, 9) + q(2, 9)/3 == q(14, 27) > q(1, 2)
    for level in (Q(-1), Q(1, 7), Q(0), Q(1)):
        assert norm(overlap(level)) == s.subs(y, q(str(level)))

    for low, slope in ((q(19, 20), q(1, 30)), (q(39, 40), q(1, 12))):
        # The overlap-preserving comparator is unique on either end bin.
        derivatives = (
            -s.diff(y)-slope, q(5, 2)-s.diff(y, 2), q(5, 2)+s.diff(y, 2)
        )
        for gap in derivatives:
            numerator, denominator = sp.cancel(gap).as_numer_denom()
            numerator, denominator = sp.Poly(numerator, y), sp.Poly(denominator, y)
            assert numerator.eval(low) * denominator.eval(low) > 0
            assert numerator.count_roots(low, 1) == denominator.count_roots(low, 1) == 0

    den = sp.Poly(1, y)
    real, imag = den, sp.Poly(0, y)
    for node in nodes:
        z = sp.Poly(y - q(str(node)), y)
        den *= 1 + 2*z*z
        real, imag = 2*z*z*real-2*z*imag, z*real+2*z*z*imag
    tail_norm_gap = den**2/40000 - real**2 - 2*imag**2
    assert tail_norm_gap.eval(0) > 0 and tail_norm_gap.count_roots(-1, 1) == 0

    cases = (
        (den, real, imag, q(1, 12), 2),
        (Qy, 6, -y*(1+2*y*y), 1, 3),
        (Qy, q(32, 9)*y**3*(1-y*y), -q(8, 3)*(1-y*y), q(6, 5), 5),
        (Qy, q(4, 9)*(1-y*y)*(3-2*y*y), 0, q(1, 4), 1),
    )
    degrees = []
    for base, real, imag, first, second in cases:
        base, real, imag = (sp.Poly(f, y) for f in (base, real, imag))
        for order, cap in enumerate((first, second), 1):
            real = real.diff()*base - order*real*base.diff()
            imag = imag.diff()*base - order*imag*base.diff()
            gap = cap**2*base**(2*order+2) - real**2 - 2*imag**2
            assert gap.eval(0) > 0 and gap.count_roots(-1, 1) == 0
            degrees.append(gap.degree())
    return degrees


def verify_constants():
    q, root = sp.Rational, sp.sqrt(2)
    k = q(11, 2700)
    # Derivatives of the filtered kernel along all level velocities in an interval of width d.
    assert root*(1+q(1, 40000)) + q(1, 1200) < q(3, 2)
    assert 4*(1+q(1, 40000)) + 2*root/1200 + q(1, 50)+q(1, 72) < q(41, 10)
    assert 3*root/2 < q(9, 4) and 41*root/10 < 6
    assert q(37, 200) - q(1, 20) > q(1, 8)
    # Linear change at the coalesced levels, and second derivative along the whole segment.
    fp = (8*(2+9)+q(4, 3)*(2+6))*root
    dp = root/4 + q(4, 9) + q(3, 5) + 4*q(21, 100)
    assert fp + k*dp < 140
    fpp = 2*3*q(4, 3) + 2*q(4, 3) + 4*q(11, 3)*q(9, 4)
    fpp += q(11, 3)*6 + q(20, 3)*q(9, 4)**2
    dpp = q(4, 3)*8+1+q(8, 9)*8 + 192*q(21, 100)+2*8*q(6, 5)+5
    assert fpp + k*dpp < 102
    pd = q(4, 3)*2 + q(1, 4)+q(8, 9)+q(6, 5)+8*q(21, 100)
    assert q(8, 3) + q(11, 3)*q(9, 4) + k*pd < 11
    assert 51 + 11*q(5, 2)*30/8 < 155
    assert 51 + 11*q(5, 2)*12/8 < 93
    assert q(140, 300000) + q(155, 300000**2) < q(1, 2000)


def verify_center_control_sample():
    """The failed control has admissible mass coordinates and is an enclosure failure."""
    a, b = Q(-1, 6), Q(0)
    rho, y, z = Q(23, 32), Q(1, 32), Q(1, 32)
    ratios = (rho*y, rho, 1-rho*z)
    records = envelope_records(0, Q(0), ("center", "center"))
    poly = combine(records, ((p(a, b), q(a, b)) for (p, q), _ in records))
    chart = radial_chart(coefficient_matrix(poly, 3), 1)
    def at_sample(poly):
        return sum(c*rho**i*y**j*z**k for (i, j, k), c in poly.terms())

    matrix = [[(at_sample(p), at_sample(q)) for p, q in row] for row in chart]
    assert exact_psd(matrix)
    P, F9, F, _, s, _, _ = physical_forms(
        (Q(-1), a, b, Q(1)), ratios,
        (Q(1, 7), Q(1, 13)), (Q(1, 9), Q(-1, 17))
    )
    assert Q(1, 2) < s < Q(2, 3)
    assert P < 0 and F9 < 0 and F < 0
    print("Central control sample: s, P, F9, F =", s, P, float(F9), float(F))


def verify_aligned_collar_sample():
    gap = Q(1, 1000000)
    # The positive port vanishes on the two levels, so R=r=0. The
    # coalesced gauge square is 4/((5/2)*2)=4/5 at either comparator.
    slack = Q(11, 303750)*Q(1, 5)**3
    assert 51*gap**2 < slack/2 < 11*gap
    P, F9, F, _, s, _, _ = physical_forms(
        (Q(-1), Q(0), gap, Q(1)), (Q(1, 2), Q(1, 2), Q(1)),
        (Q(0), Q(0)), (Q(0), Q(0))
    )
    assert Q(1, 2) < s < Q(2, 3)
    assert P < -slack/2 and F9 < 0 and F < 0
    print("Aligned collar sample: P, F9, F =", P, float(F9), float(F))


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled.")
    root = Path(__file__).resolve().parents[2]
    for path, digest in SOURCES.items():
        assert sha256((root/path).read_bytes()).hexdigest() == digest
    print("Exact derivative gap polynomial degrees:", verify_weights_and_derivatives())
    verify_constants()
    verify_center_control_sample()
    verify_aligned_collar_sample()
