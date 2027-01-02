# Agent-written (alpha-trion for session e13cf057), 2026-11-13 UTC, tracker #200. Exact-fraction spot checks
# of the identities the Lean proofs use (no numpy): the ramp rest formula and its two forms; the plain
# member's rest intake; the fit identity; statement 6's construction (s0 = k*T0/lam, w = delta*k/(2*lam)).
from fractions import Fraction as F
def ramp(s0, w, s): return min(F(1), max(F(0), (s - s0) / w))
def rate(k, I, lam, r, s): return k * (1 - r(s)) * I - lam * s
def ramp_rest(k, I, lam, s0, w): return k * I * (w + s0) / (lam * w + k * I)
k, lam = F(3, 2), F(2, 3)
for s0, w, I in [(F(35), F(1, 10), F(65)), (F(0), F(2), F(1)), (F(5), F(7), F(9))]:
    if lam * s0 < k * I:
        s = ramp_rest(k, I, lam, s0, w)
        assert s0 < s < s0 + w and rate(k, I, lam, lambda x: ramp(s0, w, x), s) == 0
        assert s == k * I * (1 + s0 / w) / (lam + k * I / w)
for I in (F(0), F(1, 3), F(4), F(50)):                       # plain member: intake lam*I/(k*I+lam)
    p = k * I / (k * I + lam)
    assert rate(k, I, lam, lambda x: ramp(F(0), F(1), x), p) == 0 and (1 - p) * I == lam * I / (k * I + lam)
I0, I1, T0 = F(65), F(180), F(45)                            # fit and statement 6
m = T0 * I0 / (I0 - T0); P = m * I1 / (m + I1) - T0
assert m * I0 / (m + I0) == T0 and (I0 - T0) * (m * I1 - T0 * (m + I1)) == T0**2 * (I1 - I0) and P > 0
for eps in (F(1), F(1, 100)):
    d = min(eps, eps * P); s0 = k * T0 / lam; w = d * k / lam / 2
    r = lambda x: ramp(s0, w, x)
    a, b = ramp_rest(k, I0, lam, s0, w), ramp_rest(k, I1, lam, s0, w)
    ta, tb = (1 - r(a)) * I0, (1 - r(b)) * I1
    assert abs(ta - T0) < eps and 0 < tb - ta < eps * P
    print("eps", eps, "| base intake", float(ta), "| rise", float(tb - ta), "| plain rise", float(P))
print("all exact checks pass")
