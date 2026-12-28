# Agent-written (session e13cf057), 2026-11-13 UTC, tracker #202. Exact small cases checked before the brief. No data.
from fractions import Fraction as F
# (2) capacity member: kept = min(I, c(s)), c(s) = c0 - g s; rest of ds/dt = k*kept - lam*s
def rest_cap(I, k, lam, c0, g):
    s = k * I / lam
    if I <= c0 - g * s: return s
    return k * c0 / (lam + k * g)
k, lam, c0, g = F(1), F(1), F(60), F(1, 2)
sc = k * c0 / (lam + k * g); C = lam * sc / k
for I in (F(20), F(40), F(41), F(65), F(180)):
    s = rest_cap(I, k, lam, c0, g); kept = min(I, c0 - g * s)
    assert k * kept - lam * s == 0 and kept == min(I, C)
print("capacity member: kept at rest = min(I, %s) at every rate tried" % C)
# (2') any store-only share: equal positive intake at rest at two rates is impossible.  (1-r)I = lam s/k = (1-r')I' with the same s => r = r'... shown symbolically in the brief
# (5) pooled share lower at the fuller rest, each kind sent back more, BOTH rests of one patch
rA = lambda s: F(1, 20) + s / 100
rB = lambda s: F(1, 2) + s / 100
def rate(k, lam, s, IA, IB): return k * ((1 - rA(s)) * IA + (1 - rB(s)) * IB) - lam * s
k, lam = F(1), F(49, 10)
c = F(196, 141)
case1 = (F(10), F(20), F(80)); case2 = (F(20), 90 * c, 10 * c)
for s, IA, IB in (case1, case2):
    assert rate(k, lam, s, IA, IB) == 0
    pooled = (IA * rA(s) + IB * rB(s)) / (IA + IB)
    print("store %s, rates (%s, %s): rest; A sent back %s, B sent back %s, pooled %s" % (s, IA, IB, rA(s), rB(s), pooled))
assert rA(20) > rA(10) and rB(20) > rB(10)
# (6) memory depends on what arrives: kind 1 hardens (share = clamp(s)), kind 2 softens (share = 1 - clamp(s)^2), same total rate T
cl = lambda s: min(F(1), max(F(0), s))
def rate1(k, lam, T, s): return k * (1 - cl(s)) * T - lam * s
def rate2(k, lam, T, s): return k * (cl(s) ** 2) * T - lam * s
k, lam, T = F(1), F(1), F(2)
r1 = [s for s in (F(0), F(1, 2), F(2, 3), F(2)) if rate1(k, lam, T, s) == 0]
r2 = [s for s in (F(0), F(1, 2), F(2, 3), F(2)) if rate2(k, lam, T, s) == 0]
print("same patch, same total rate 2: under kind 1 alone the rests among the candidates are", r1, "; under kind 2 alone", r2)
assert r1 == [F(2, 3)] and r2 == [F(0), F(1, 2), F(2)]
