# tracker #168. Agent-written (alpha-trion, 2026-11-12). Exact small-case checks (rational
# arithmetic) for records/runs/20261112-wave-to-flow/brief.md, run before any Lean was written.
# Uses FieldWave's step exactly: switch at each place, then move one place, reflecting ends.
# Run: python3 -I WaveToFlow-explore.py
from fractions import Fraction as F
import random

random.seed(168)


def step(N, aR, aL, r, l):
    tR = [(1 - aR[x]) * r[x] + aL[x] * l[x] for x in range(N + 1)]
    tL = [aR[x] * r[x] + (1 - aL[x]) * l[x] for x in range(N + 1)]
    r2 = [tL[0] if y == 0 else tR[y - 1] for y in range(N + 1)]
    l2 = [tR[N] if y == N else tL[y + 1] for y in range(N + 1)]
    return r2, l2


def occ(r, l):
    return [a + b for a, b in zip(r, l)]


def nmlaw(N, aR, aL, p):
    out = []
    for y in range(N + 1):
        a = aR[0] * p[0] if y == 0 else aL[y - 1] * p[y - 1]
        b = aL[N] * p[N] if y == N else aR[y + 1] * p[y + 1]
        out.append(a + b)
    return out


def rnd():
    return F(random.randint(1, 9), 10)


ok = True
# 1. no-memory point: totals obey nmlaw for every state
for N in range(0, 6):
    for _ in range(20):
        aR = [rnd() for _ in range(N + 1)]
        aL = [1 - a for a in aR]
        r = [F(random.randint(-5, 5)) for _ in range(N + 1)]
        l = [F(random.randint(-5, 5)) for _ in range(N + 1)]
        ok &= occ(*step(N, aR, aL, r, l)) == nmlaw(N, aR, aL, occ(r, l))
print("1. no-memory first-order law:", ok)

# 1 converse: with aR+aL != 1 at one place, two states with equal totals split (N >= 1)
N = 3
aR = [F(1, 2)] * 4
aL = [F(1, 2)] * 4
aL[2] = F(1, 3)
r1, l1 = [0, 0, 1, 0], [0, 0, 0, 0]
r2, l2 = [0, 0, 0, 0], [0, 0, 1, 0]
print("1 converse (N=3, memory at place 2): totals equal", occ(r1, l1) == occ(r2, l2),
      "next totals", occ(*step(N, aR, aL, r1, l1)), occ(*step(N, aR, aL, r2, l2)))
# N = 0: always closed
print("1 converse fails at N=0:", all(
    occ(*step(0, [F(0)], [F(0)], [F(a)], [F(b)])) == [F(a + b)] for a in range(3) for b in range(3)))

# 3. balanced profile pi(x) = prod_{k<x} odds(k) / aR(x), and C-048's settled total
N = 5
aR = [rnd() for _ in range(N + 1)]
aL = [1 - a for a in aR]
odds = [(1 - aR[x]) / (1 - aL[x]) for x in range(N + 1)]


def prod(xs):
    p = F(1)
    for x in xs:
        p *= x
    return p


pi = [prod(odds[:x]) / aR[x] for x in range(N + 1)]
bal = all(aL[x] * pi[x] == aR[x + 1] * pi[x + 1] for x in range(N))
u1 = [prod(odds[:x]) for x in range(N + 1)]
u2 = [prod(odds[:x + 1]) for x in range(N + 1)]
settled = step(N, aR, aL, u1, u2) == (u1, u2)
print("3. pi balanced:", bal, " C-048 settled:", settled, " occ == pi:", occ(u1, u2) == pi)

# 4. field: with e_x = exp(beta dPhi) take rational stand-ins e_x > 0; aR = 1/(1+e), aL = e/(1+e)
e = [F(random.randint(1, 9), random.randint(1, 9)) for _ in range(N + 1)]
aR = [1 / (1 + ex) for ex in e]
aL = [ex / (1 + ex) for ex in e]
E = [F(1)]
for x in range(N + 1):
    E.append(E[-1] * e[x])          # E_x = exp(beta (Phi x - Phi 0))
psi = [E[x] + E[x + 1] for x in range(N + 1)]
print("4. balanced vs exp(bPhi x)+exp(bPhi(x+1)):",
      all(aL[x] * psi[x] == aR[x + 1] * psi[x + 1] for x in range(N)),
      " vs exp(bPhi):", all(aL[x] * E[x] == aR[x + 1] * E[x + 1] for x in range(N)))
e2 = [F(3)] * (N + 1)
aR2 = [1 / (1 + ex) for ex in e2]
aL2 = [ex / (1 + ex) for ex in e2]
E2 = [F(3) ** x for x in range(N + 2)]
print("   straight field balanced vs exp(bPhi):",
      all(aL2[x] * E2[x] == aR2[x + 1] * E2[x + 1] for x in range(N)))

# 5. parity: chances in (0,1): no alternation (ends keep a share). Ends keep nothing: alternation.
N = 1
r, l = [F(1), F(0)], [F(0), F(0)]
hist = []
for t in range(4):
    hist.append(occ(r, l))
    r, l = step(N, [F(1, 2)] * 2, [F(1, 2)] * 2, r, l)
print("5. N=1, a=1/2 from place 0:", hist)
N = 4
aR = [F(0)] + [rnd() for _ in range(N - 1)] + [F(1)]
aL = [1 - a for a in aR]
r, l = [F(1)] + [F(0)] * N, [F(0)] * (N + 1)
par = True
for t in range(30):
    p = occ(r, l)
    par &= all(p[y] == 0 for y in range(N + 1) if (y + t) % 2 == 1)
    r, l = step(N, aR, aL, r, l)
print("   ends keep nothing: parity alternates 30 steps:", par)
# lazy version converges
N = 4
aR = [rnd() for _ in range(N + 1)]
aL = [1 - a for a in aR]
s = F(1, 3)
r, l = [1.0] + [0.0] * N, [0.0] * (N + 1)
aRf = [float(a) for a in aR]
aLf = [float(a) for a in aL]
for t in range(400):
    r2, l2 = step(N, aRf, aLf, r, l)
    r = [float(s) * a + (1 - float(s)) * b for a, b in zip(r, r2)]
    l = [float(s) * a + (1 - float(s)) * b for a, b in zip(l, l2)]
odds = [aL[x] / aR[x] for x in range(N + 1)]
pi = [float(prod(odds[:x]) / aR[x]) for x in range(N + 1)]
tot = sum(pi)
print("   lazy limit vs pi share:", [round(v, 9) for v in occ(r, l)],
      [round(v / tot, 9) for v in pi])
# non-lazy, chances in (0,1): converges too (aperiodic through the ends)
r, l = [1.0] + [0.0] * N, [0.0] * (N + 1)
for t in range(2000):
    r, l = step(N, aRf, aLf, r, l)
print("   non-lazy limit:", [round(v, 9) for v in occ(r, l)])

# 6. mixture: step at (aR,aL) with aR+aL = 1-k equals (1-k) step at (aR,aL)/(1-k) + k step at 0
N = 4
k = F(2, 5)
w = [rnd() for _ in range(N + 1)]
aR = [(1 - k) * x for x in w]
aL = [(1 - k) * (1 - x) for x in w]
r = [F(random.randint(-5, 5)) for _ in range(N + 1)]
l = [F(random.randint(-5, 5)) for _ in range(N + 1)]
A = step(N, aR, aL, r, l)
B = step(N, w, [1 - x for x in w], r, l)
C = step(N, [F(0)] * (N + 1), [F(0)] * (N + 1), r, l)
mix = ([(1 - k) * b + k * c for b, c in zip(B[0], C[0])], [(1 - k) * b + k * c for b, c in zip(B[1], C[1])])
print("6. mixture identity:", A == mix)
