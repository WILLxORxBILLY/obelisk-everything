# Agent-written (alpha-trion, subagent of session e13cf057), 2026-11-13 UTC, tracker #202.
# Exact small cases after the proof (plain Python fractions, no numpy). No data.
# A worked example of statement 6's mixed case, not a proof of it: the count of rests at total
# rate 2 (k = lam = 1) when a share p of arrivals is of the soft kind and 1 - p of the hard kind.
from fractions import Fraction as F
from math import isqrt

def cl(s): return min(F(1), max(F(0), s))

def rate(p, s):
    # k * sum (1 - r_i) I_i - lam s with I = (2(1-p), 2p), r_hard = cl, r_soft = 1 - cl^2
    return (1 - cl(s)) * 2 * (1 - p) + cl(s) ** 2 * 2 * p - s

def is_square(q):
    if q < 0: return False
    n, d = q.numerator, q.denominator
    return isqrt(n) ** 2 == n and isqrt(d) ** 2 == d

def rests(p):
    """All rests, exactly, for 0 <= p <= 1. Below 0 the rate is 2(1-p) - s > 0 unless p = 1 and
    s = 0 (s < 0 gives -s > 0), so none there. Above 1 the rate is 2p - s. On [0, 1] it is
    Q(x) = 2p x^2 - (3 - 2p) x + 2 - 2p."""
    out = set()
    if 2 * p > 1: out.add(2 * p)
    a, b, c = 2 * p, -(3 - 2 * p), 2 - 2 * p
    if a == 0:
        x = -c / b
        if 0 <= x <= 1: out.add(x)
        return out, None
    disc = b * b - 4 * a * c
    if disc < 0: return out, disc
    if is_square(disc):
        sq = F(isqrt(disc.numerator), isqrt(disc.denominator))
        for x in ((-b - sq) / (2 * a), (-b + sq) / (2 * a)):
            if 0 <= x <= 1: out.add(x)
        return out, disc
    # irrational roots: count by signs (Q convex, vertex v)
    v = -b / (2 * a)
    n = 0
    if 0 < v < 1:
        n += (c > 0) + (a + b + c > 0)   # a root on each side of v where Q(end) > 0
    else:
        n += (c > 0) != (a + b + c > 0)
    return out, ("irrational", n)

for p in [F(0), F(1, 4), F(1, 2), F(3, 5), F(4, 5), F(9, 10), F(19, 20), F(1)]:
    rs, info = rests(p)
    for x in rs: assert rate(p, x) == 0, (p, x)
    extra = info[1] if isinstance(info, tuple) else 0
    print("soft share %s: exact rests %s, plus %s irrational rest(s) in [0,1]; total %d"
          % (p, sorted(rs), extra, len(rs) + extra))
# the two Lean cases
assert rests(F(0))[0] == {F(2, 3)}
assert rests(F(1))[0] == {F(0), F(1, 2), F(2)}
assert rests(F(9, 10))[0] == {F(1, 3), F(9, 5)}
# the discriminant 20p^2 - 28p + 9 vanishes at p = 1/2 and p = 9/10
for p in (F(1, 2), F(9, 10)): assert 20 * p * p - 28 * p + 9 == 0
print("count of rests at total rate 2: 1 for soft share below 9/10, 2 at 9/10, 3 above (to 1)")
# statement 2(b) worked case again: c(s) = 60 - s/2, k = lam = 1: s_c = 40, C = 40
k, lam = F(1), F(1)
c = lambda s: 60 - s / 2
sc = F(40); assert k * c(sc) == lam * sc
for I in (F(20), F(40), F(65), F(180)):
    s = min(k * I / lam, sc)
    assert k * min(I, c(s)) - lam * s == 0 and min(I, c(s)) == min(I, lam * sc / k)
print("capacity: s_c = 40, rate kept at rest = min(I, 40) at I in 20, 40, 65, 180")
