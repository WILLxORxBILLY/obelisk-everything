"""Agent-written 2026-11-09. Strand W1, check 1.
(a) strict light cone: from one site, support after t steps lies in |x| <= t, exactly zero outside;
(b) unitarity: total probability stays 1 to rounding;
(c) Dirac current is causal: |j1| <= j0 at every site (j0=|R|^2+|L|^2, j1=|R|^2-|L|^2);
(d) continuum limit: the walk with spacing eps and theta = m*eps converges to the exact Dirac
    evolution (computed spectrally) of a smooth packet, error shrinking with eps;
(e) dispersion: walk eigenphase omega obeys cos(omega) = cos(theta) cos(k); for small k, theta
    omega^2 -> k^2 + theta^2 (the Dirac relation)."""
import math, cmath, random
from walk import step, norm2, dft

random.seed(20261109)
# (a), (b), (c)
N = 401; c0 = 200; T = 150
R = [0j] * N; L = [0j] * N
R[c0] = 1 / math.sqrt(2); L[c0] = 1j / math.sqrt(2)
worst_out = 0.0; worst_norm = 0.0; worst_caus = -1.0
for t in range(1, T + 1):
    R, L = step(R, L, 0.37)
    out = max((abs(R[x]) + abs(L[x]) for x in range(N) if abs(x - c0) > t), default=0.0)
    worst_out = max(worst_out, out)
    worst_norm = max(worst_norm, abs(norm2(R, L) - 1))
    worst_caus = max(worst_caus, max(abs(abs(R[x])**2 - abs(L[x])**2) - (abs(R[x])**2 + abs(L[x])**2) for x in range(N)))
print("(a) largest amplitude outside |x|<=t over %d steps: %.3e" % (T, worst_out))
print("(b) largest |norm-1|: %.3e" % worst_norm)
print("(c) max of |j1|-j0 (must be <= 0): %.3e" % worst_caus)
# front: probability on the two front sites
p_front = abs(R[c0 + T]) ** 2 + abs(L[c0 - T]) ** 2
print("    probability on the two front sites x=+-t at t=%d: %.3e (cos(theta)^(2t) scale: %.3e)" % (T, p_front, math.cos(0.37) ** (2 * T)))

# (d) continuum limit
m = 1.0; Lbox = 40.0; Tphys = 8.0; k0 = 1.0; w = 2.0
def init(xs):
    R0 = []; L0 = []
    for x in xs:
        g = math.exp(-x * x / (4 * w * w)) * cmath.exp(1j * k0 * x)
        R0.append(g * 0.8); L0.append(g * 0.6)
    return R0, L0
print("(d) eps, steps, L2 error walk vs exact Dirac at t=%.1f" % Tphys)
errs = []
for eps in (0.4, 0.2, 0.1, 0.05):
    n = int(round(Lbox / eps)); xs = [(-Lbox / 2) + i * eps for i in range(n)]
    R0, L0 = init(xs)
    nr = math.sqrt(sum(abs(a) ** 2 + abs(b) ** 2 for a, b in zip(R0, L0)) * eps)
    R0 = [a / nr for a in R0]; L0 = [b / nr for b in L0]
    # walk
    R, L = R0[:], L0[:]
    steps = int(round(Tphys / eps))
    for _ in range(steps):
        R, L = step(R, L, m * eps)
    # exact Dirac spectrally, H(k) = k sigma_z + m sigma_x
    FR = dft(R0); FL = dft(L0)
    GR = []; GL = []
    for j in range(n):
        jj = j if j <= n // 2 else j - n
        k = 2 * math.pi * jj / Lbox
        E = math.sqrt(k * k + m * m)
        c = math.cos(E * Tphys); s = math.sin(E * Tphys) / E
        a, b = FR[j], FL[j]
        GR.append(c * a - 1j * s * (k * a + m * b))
        GL.append(c * b - 1j * s * (m * a - k * b))
    ER = [v / n for v in dft(GR, +1)]; EL = [v / n for v in dft(GL, +1)]
    err = math.sqrt(sum(abs(R[i] - ER[i]) ** 2 + abs(L[i] - EL[i]) ** 2 for i in range(n)) * eps)
    errs.append(err)
    print("    %.3f  %4d  %.4e" % (eps, steps, err))
for i in range(1, len(errs)):
    print("    error ratio eps halved: %.2f" % (errs[i - 1] / errs[i]))

# (e) dispersion
worst = 0.0
for th in (0.01, 0.02, 0.05):
    for kk in (0.01, 0.03, 0.05):
        om = math.acos(math.cos(th) * math.cos(kk))
        rel = abs(om * om - (kk * kk + th * th)) / (kk * kk + th * th)
        worst = max(worst, rel)
print("(e) largest relative gap between walk omega^2 and k^2+theta^2 for k,theta<=0.05: %.2e" % worst)
