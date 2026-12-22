"""Agent-written 2026-11-09. Strand W1, check 3: what keeps a cluster together.
(a) Free walk: a Gaussian cluster spreads; its width grows without bound (ballistically).
(b) Confinement by a mass kink (Jackiw-Rebbi): coin angle +theta0 on one side, -theta0 on the
    other. A bound mode sits at the kink; the probability near the kink stays finite forever.
    With a uniform coin it drains away.
(c) Self-trapping by a nonlinearity: coin angle theta0 - g*psi-bar psi, psi-bar psi = 2 Re(conj(R) L)
    (a scalar, Gross-Neveu / Soler-type self-coupling; cf. Lee, Kurzynski and Nha 2015).
    Parameters chosen after the exploration scan_selftrap.py (an exploration, labelled as such).
    (c2) the same with momentum: does the trapped cluster move as one?
(d) The nonlinear walk keeps the strict light cone and the norm.
"""
import math, cmath
from walk import step, dens

N = 801; c0 = 400
def gauss(width, k0=0.0, amp=1.0):
    R = [0j] * N; L = [0j] * N
    for x in range(N):
        g = math.exp(-((x - c0) ** 2) / (4 * width * width)) * cmath.exp(1j * k0 * (x - c0))
        R[x] = g; L[x] = g          # (1,1): a positive-energy spinor of the mass term at k=0
    nr = math.sqrt(sum(abs(a) ** 2 + abs(b) ** 2 for a, b in zip(R, L)))
    return [amp * a / nr for a in R], [amp * b / nr for b in L]
def width(R, L):
    p = dens(R, L); s = sum(p)
    m = sum(x * q for x, q in enumerate(p)) / s
    return math.sqrt(sum((x - m) ** 2 * q for x, q in enumerate(p)) / s), m
def frac_near(R, L, center, half):
    p = dens(R, L); s = sum(p)
    return sum(p[x] for x in range(max(0, center - half), min(N, center + half + 1))) / s

theta0 = 0.2
print("(a) free walk, theta=%.2f, Gaussian width 4: width at t = 0, 100, 200, 300" % theta0)
R, L = gauss(4.0)
ws = [width(R, L)[0]]
for t in range(300):
    R, L = step(R, L, theta0)
    if (t + 1) % 100 == 0:
        ws.append(width(R, L)[0])
print("    " + "  ".join("%.1f" % w for w in ws))

print("(b) fraction within 10 sites of the centre at t = 100, 200, 300: uniform coin vs mass kink")
kink = [theta0 if x < c0 else -theta0 for x in range(N)]
R, L = gauss(3.0); R2, L2 = R[:], L[:]
fu = []; fk = []
for t in range(300):
    R, L = step(R, L, theta0); R2, L2 = step(R2, L2, kink)
    if (t + 1) % 100 == 0:
        fu.append(frac_near(R, L, c0, 10)); fk.append(frac_near(R2, L2, c0, 10))
print("    uniform: " + "  ".join("%.4f" % f for f in fu))
print("    kink:    " + "  ".join("%.4f" % f for f in fk))

print("(c) self-trapping, scalar (Gross-Neveu / Soler-type) nonlinearity theta_x = theta0 - g*2Re(conj(R_x) L_x),")
print("    theta0=%.2f, Gaussian width 5, total weight 1: fraction within 10 sites of the start, and rms width" % theta0)
def step_gn(R, L, g, th0=theta0):
    th = [th0 - g * 2 * (R[x].conjugate() * L[x]).real for x in range(N)]
    return step(R, L, th)
for g in (0.0, 1.0, 2.0):
    R, L = gauss(5.0)
    fr = []; wd = []
    for t in range(600):
        R, L = step_gn(R, L, g)
        if (t + 1) in (100, 300, 600):
            fr.append(frac_near(R, L, c0, 10)); wd.append(width(R, L)[0])
    print("    g=%.1f  kept at t=100,300,600: %s ; width: %s" % (g, "  ".join("%.3f" % f for f in fr), "  ".join("%.1f" % w for w in wd)))
print("(c2) a moving cluster: same, with momentum k0=0.05 per site. Weight within 10 sites of the moving")
print("     peak, and the peak position, at t=100,300,600")
for g in (0.0, 2.0):
    R, L = gauss(5.0, k0=0.05)
    rows = []
    for t in range(600):
        R, L = step_gn(R, L, g)
        if (t + 1) in (100, 300, 600):
            p = dens(R, L); pk = max(range(N), key=lambda x: p[x])
            rows.append("x=%d kept=%.3f" % (pk - c0, frac_near(R, L, pk, 10)))
    print("    g=%.1f  %s" % (g, " | ".join(rows)))
print("(d) nonlinear walk from one site, g=10: amplitude outside |x-c0|<=t and |norm-1| over 200 steps")
R = [0j] * N; L = [0j] * N; R[c0] = 1 / math.sqrt(2); L[c0] = 1 / math.sqrt(2)
wo = 0.0; wn = 0.0
for t in range(1, 201):
    R, L = step(R, L, theta0, nonlin=10.0)
    wo = max(wo, max((abs(R[x]) + abs(L[x]) for x in range(N) if abs(x - c0) > t), default=0.0))
    wn = max(wn, abs(sum(dens(R, L)) - 1))
print("    outside: %.1e   norm: %.1e" % (wo, wn))
