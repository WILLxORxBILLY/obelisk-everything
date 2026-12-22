"""games/parity_wyner.py rational minorant method, with exact intermediate series terms."""

from fractions import Fraction as F

PREC = 100
ONE = F(1)


def rdown(x):
    m = 1 << PREC
    return F((x.numerator * m) // x.denominator, m)


def rup(x):
    m = 1 << PREC
    return F(-((-x.numerator * m) // x.denominator), m)


def artanh_series(t, terms=None):
    """Bounds of artanh(t) for 0 <= t < 1 (rational t): partial sum and a geometric tail."""
    assert 0 <= t < 1
    s = F(0)
    p = t
    t2 = t * t
    k = 0
    while True:
        s += p / (2 * k + 1)
        p *= t2
        k += 1
        tail = p / ((2 * k + 1) * (1 - t2))
        if tail < F(1, 1 << (PREC + 8)) or (terms and k >= terms):
            break
        # Keep exact intermediate powers; only round the two endpoints.
    return rdown(s), rup(s + tail)


_LN2 = None


def ln2():
    global _LN2
    if _LN2 is None:
        lo, hi = artanh_series(F(1, 3))
        _LN2 = (2 * lo, 2 * hi)
    return _LN2


def ln_bounds(x):
    """Bounds of log x for rational x > 0."""
    assert x > 0
    k = 0
    while x > 2:
        x /= 2
        k += 1
    while x < F(1, 2):
        x *= 2
        k -= 1
    t = (x - 1) / (x + 1)
    if t >= 0:
        lo, hi = artanh_series(t)
        lo, hi = 2 * lo, 2 * hi
    else:
        lo, hi = artanh_series(-t)
        lo, hi = -2 * hi, -2 * lo
    l2lo, l2hi = ln2()
    if k >= 0:
        return rdown(lo + k * l2lo), rup(hi + k * l2hi)
    return rdown(lo + k * l2hi), rup(hi + k * l2lo)


def xlogx_bounds(x):
    """Bounds of x log x for rational x >= 0."""
    if x == 0:
        return F(0), F(0)
    lo, hi = ln_bounds(x)
    return rdown(x * lo), rup(x * hi)


def f_bounds(a):
    """f(a) = ((1+a) log(1+a) + (1-a) log(1-a)) / 2 for rational 0 <= a <= 1 (nats)."""
    a1lo, a1hi = xlogx_bounds(1 + a)
    a2lo, a2hi = xlogx_bounds(1 - a)
    return rdown((a1lo + a2lo) / 2), rup((a1hi + a2hi) / 2)


def fp_bounds(a):
    """f'(a) = artanh(a) for 0 <= a < 1."""
    lo1, hi1 = ln_bounds(1 + a)
    lo2, hi2 = ln_bounds(1 - a)
    return rdown((lo1 - hi2) / 2), rup((hi1 - lo2) / 2)


def H_sign(a, n):
    """Certified sign of H(a) = a f'(a) - n f(a), or 0 if undecided."""
    plo, phi = fp_bounds(a)
    flo, fhi = f_bounds(a)
    lo, hi = a * plo - n * fhi, a * phi - n * flo
    return 1 if lo > 0 else (-1 if hi < 0 else 0)


def tangent_bracket(n, width=F(1, 10**12)):
    lo, hi = F(1, 100), ONE - F(1, 10**15)
    assert H_sign(lo, n) == -1 and H_sign(hi, n) == 1
    while hi - lo > width:
        m = rdown((lo + hi) / 2)
        sg = H_sign(m, n)
        if sg == 0:
            break
        if sg < 0:
            lo = m
        else:
            hi = m
    return lo, hi


def minorant_ok(n, c, s, lo=F(0), hi=ONE, depth=0, stats=None):
    """Certify n f(a) >= c + s a^n for all a in [lo, hi] (s >= 0)."""
    if stats is not None:
        stats["intervals"] += 1
        if stats["intervals"] > 400:
            return False
    # monotone bound: f increasing on [0, 1]
    flo, _ = f_bounds(lo)
    if n * flo - c - s * hi**n >= 0:
        return True
    # Taylor bound about the midpoint (only away from 1)
    if hi < 1:
        m = (lo + hi) / 2
        w = (hi - lo) / 2
        fmlo, _fmhi = f_bounds(m)
        plo, phi = fp_bounds(m)
        Fm = n * fmlo - c - s * m**n
        dlo = n * plo - s * n * m ** (n - 1)
        dhi = n * phi - s * n * m ** (n - 1)
        dabs = max(abs(dlo), abs(dhi))
        M2 = n / (1 - hi * hi) + s * n * (n - 1) * (hi ** (n - 2) if n >= 2 else 1)
        if Fm - dabs * w - M2 * w * w / 2 >= 0:
            return True
    if depth > 60:
        return False
    mid = rdown((lo + hi) / 2)
    return minorant_ok(n, c, s, lo, mid, depth + 1, stats) and minorant_ok(n, c, s, mid, hi, depth + 1, stats)


def near_zero_ok(n, s, eps):
    """On [0, eps]: n f(a) >= n a^2/2 >= s a^n when s eps^(n-2) <= n/2 (n >= 3)."""
    return n >= 3 and s * eps ** (n - 2) <= F(n, 2)
