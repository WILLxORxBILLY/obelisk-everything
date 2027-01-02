# Agent-written (session e13cf057), 2026-11-13 UTC, tracker #201. Exact small cases for two draft proposals.
# Nothing here is data; every number is a consequence of an encoding. Plain Python, exact fractions.
from fractions import Fraction as F

def ramp(s, s0, w):                      # share of ARRIVALS sent back: 0 up to s0, straight line to 1 at s0 + w
    return min(F(1), max(F(0), (s - s0) / w))

# ---- (a) a sent-back arrival leaves a fraction beta of what it carried in the store
# ds/dt = k[(1 - r(s)) + beta r(s)] I - lam s  =  k (1 - (1 - beta) r(s)) I - lam s
def rest_a(I, k, lam, beta, s0, w):
    # three pieces of the ramp; exactly one holds
    s = k * I / lam                                           # r = 0
    if s <= s0: return s
    s = k * beta * I / lam                                    # r = 1
    if s >= s0 + w: return s
    # inside the climb: k(1 - (1-beta)(s - s0)/w) I = lam s
    s = k * I * (1 + (1 - beta) * s0 / w) / (lam + k * I * (1 - beta) / w)
    assert s0 < s < s0 + w
    return s
print("(a) k = lam = 1, share of arrivals sent back climbs from 0 at store 35 to 1 at store 45")
for beta in (F(0), F(1, 10), F(1, 4)):
    row = []
    for I in (20, 40, 65, 100, 180, 450, 900):
        s = rest_a(F(I), F(1), F(1), beta, F(35), F(10)); r = ramp(s, F(35), F(10))
        assert (1 - (1 - beta) * r) * I - s == 0                                   # it is a rest
        kept = (1 - r) * I; taken = (1 - (1 - beta) * r) * I
        row.append("I=%d: store %.1f, arrivals kept %.1f, taken in %.1f" % (I, s, kept, taken))
    print("  beta = %s" % beta); [print("     " + x) for x in row]
# claims checked: beta = 0 -> arrivals kept never falls with I and stays below 45;
# beta > 0 -> arrivals kept rises, then falls to exactly 0 at I >= lam (s0 + w)/(k beta), while the store goes on rising as k beta I/lam
for beta in (F(1, 10), F(1, 4)):
    I_all_back = (F(35) + 10) / beta
    s = rest_a(I_all_back, F(1), F(1), beta, F(35), F(10)); assert ramp(s, F(35), F(10)) == 1
    s2 = rest_a(2 * I_all_back, F(1), F(1), beta, F(35), F(10)); assert s2 == 2 * s
    print("  beta = %s: every arrival is sent back from I = %s on; the store there is %s and doubles when I doubles" % (beta, I_all_back, s))
ks = [(1 - ramp(rest_a(F(I), F(1), F(1), F(0), F(35), F(10)), F(35), F(10))) * I for I in range(1, 2000, 7)]
assert all(b >= a for a, b in zip(ks, ks[1:])); print("  beta = 0: arrivals kept at rest never falls over I = 1..2000 (C-076 item 2)")

# ---- (b1) a share that depends on the arrival rate as well as the store: a capacity c(s) = c0 - g s, kept = min(I, c(s))
def rest_b(I, k, lam, c0, g):
    s = k * I / lam
    if I <= c0 - g * s: return s                              # below capacity: everything kept
    return k * c0 / (lam + k * g)                             # k (c0 - g s) = lam s
print("(b1) kept = min(I, 60 - s/2), k = lam = 1")
for I in (20, 30, 40, 41, 65, 100, 180):
    s = rest_b(F(I), F(1), F(1), F(60), F(1, 2)); kept = min(F(I), F(60) - s / 2); assert kept - s == 0
    print("     I=%d: store %s, kept at rest %s, share sent back %.3f" % (I, s, kept, 1 - kept / I))
print("     above I = 40 the kept rate at rest is exactly 40 at every rate: a rise of nothing with something taken in, which no share that depends on the store alone gives (C-076 item 1; for never-falling shares, C-076 item 5)")
s = F(40); print("     at the instant the rate steps from 65 to 180 with the store at %s: share sent back jumps from %.3f to %.3f; a continuous share r(s) cannot jump, the store being continuous" % (s, 1 - F(40) / 65, 1 - F(40) / 180))

# ---- (b2) two kinds of arrival at one place: pooled shares mislead when the mix changes
print("(b2) two kinds; the place hardens for both (each kind's share sent back rises with the store)")
rA = lambda s: F(1, 20) + s / 100            # established-kind arrivals: rarely sent back
rB = lambda s: F(1, 2) + s / 100             # other-kind arrivals: often sent back
for s, (nA, nB) in ((F(10), (20, 80)), (F(20), (90, 10))):
    pooled = (nA * rA(s) + nB * rB(s)) / (nA + nB)
    print("     store %s, mix %d of kind A and %d of kind B: A sent back %.2f, B sent back %.2f, pooled %.3f" % (s, nA, nB, rA(s), rB(s), pooled))
print("     each kind is sent back MORE at the fuller store, and the pooled share is LOWER: counted without holding the kind fixed, hardening reads as softening")
