"""Agent-written 2026-11-09. Strand W1, check 2: the Aharonov-Bohm effect on a discrete ring.
A ring of N sites stands for one loop of reality round the order (R4(c)). The order's content
enters only as the enclosed flux Phi: each link carries the phase q*Phi/N, so the loop's
holonomy is exp(i q Phi). The field strength on every plaquette of the ring is zero:
there is no plaquette, the ring is one dimensional, and every local gauge-invariant
quantity is independent of Phi.
(a) Before the wave has gone round both sides (t < N/2) every site probability is the same
    for every Phi (exactly, to rounding): finite speed and holonomy together.
(b) After, probabilities depend on Phi, and only on q*Phi mod 2 pi.
(c) The same walk with its position read every step (a dot model: occupancy of sites,
    with the coin state kept per site) is independent of Phi at all times.
(d) Spectrum: quasi-energies of the walk on the ring obey cos(omega) = cos(theta) cos(k_n + q Phi/N),
    k_n = 2 pi n/N; the set is periodic in Phi with period 2 pi/q and the +-n degeneracy splits.
(e) A wave started at one site (equal weight on every mode) does NOT acquire a net circulation
    from Phi: its time-averaged chirality current stays near zero for every Phi. Which waves do
    circulate is check 2b.
"""
import math, cmath
from walk import step, dens

N = 64; theta = 0.3
def run(Phi, T, q=1.0, record=False):
    R = [0j] * N; L = [0j] * N
    R[0] = 1 / math.sqrt(2); L[0] = 1 / math.sqrt(2)
    out = []
    for t in range(1, T + 1):
        R, L = step(R, L, theta, a=q * Phi / N)
        out.append((dens(R, L), sum(abs(r) ** 2 - abs(l) ** 2 for r, l in zip(R, L))))
    return out

T = 400
base = run(0.0, T)
phis = [0.5, 1.0, math.pi / 2, 2.0, math.pi]
first_diff = {}
for Phi in phis:
    o = run(Phi, T)
    fd = None; maxbefore = 0.0
    for t in range(T):
        d = max(abs(a - b) for a, b in zip(o[t][0], base[t][0]))
        if t + 1 < N / 2:
            maxbefore = max(maxbefore, d)
        if fd is None and d > 1e-9:
            fd = t + 1
    first_diff[Phi] = (fd, maxbefore)
print("(a) N=%d. Largest site-probability difference from Phi=0 while t < N/2, and first step any differs by >1e-9:" % N)
for Phi in phis:
    print("    Phi=%.4f: max diff before = %.2e, first differing step = %s" % (Phi, first_diff[Phi][1], first_diff[Phi][0]))

# (b) periodicity with q=1 and q=2
o1 = run(1.0, T); o2 = run(1.0 + 2 * math.pi, T)
per = max(abs(a - b) for t in range(T) for a, b in zip(o1[t][0], o2[t][0]))
o3 = run(1.0, T, q=2.0); o4 = run(1.0 + math.pi, T, q=2.0)
per2 = max(abs(a - b) for t in range(T) for a, b in zip(o3[t][0], o4[t][0]))
o5 = run(1.0 + math.pi, T)
notper = max(abs(a - b) for t in range(T) for a, b in zip(o1[t][0], o5[t][0]))
print("(b) q=1: max diff Phi vs Phi+2pi = %.2e;  q=2: Phi vs Phi+pi = %.2e;  q=1: Phi vs Phi+pi = %.3f (not a period)" % (per, per2, notper))
# antipode probability vs Phi at t=T: interference
print("    probability at the antipode site N/2, averaged over steps 200..400, against Phi:")
for Phi in [0, math.pi / 4, math.pi / 2, 3 * math.pi / 4, math.pi, 2 * math.pi]:
    o = run(Phi, T)
    avg = sum(o[t][0][N // 2] for t in range(199, T)) / (T - 199)
    print("      Phi=%.3f  p_antipode=%.5f" % (Phi, avg))

# (c) dot model: position measured every step; per-site 2x2 coin density matrix
def run_dot(Phi, T):
    rho = [[[0j, 0j], [0j, 0j]] for _ in range(N)]
    rho[0] = [[0.5 + 0j, 0.5 + 0j], [0.5 + 0j, 0.5 + 0j]]
    c, s = math.cos(theta), math.sin(theta)
    C = [[c, -1j * s], [-1j * s, c]]
    Cd = [[c, 1j * s], [1j * s, c]]
    a = Phi / N; out = []
    for t in range(T):
        new = [[[0j, 0j], [0j, 0j]] for _ in range(N)]
        for x in range(N):
            r = rho[x]
            # coin: C r C^dagger
            m1 = [[sum(C[i][k] * r[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
            m2 = [[sum(m1[i][k] * Cd[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
            # shift + phase; the R-R block goes to x+1 (phase e^{ia} e^{-ia} = 1), L-L to x-1,
            # the R-L coherence connects different sites and is erased by the position reading
            new[(x + 1) % N][0][0] += m2[0][0] * cmath.exp(1j * a) * cmath.exp(-1j * a)
            new[(x - 1) % N][1][1] += m2[1][1] * cmath.exp(-1j * a) * cmath.exp(1j * a)
        rho = new
        out.append([(rho[x][0][0] + rho[x][1][1]).real for x in range(N)])
    return out
d0 = run_dot(0.0, 200); d1 = run_dot(1.3, 200)
print("(c) dot model (position read each step): max diff between Phi=0 and Phi=1.3 over 200 steps = %.2e" % max(abs(a - b) for t in range(200) for a, b in zip(d0[t], d1[t])))

# (d) spectrum
def spec(Phi, q=1.0):
    return sorted(round(math.acos(math.cos(theta) * math.cos(2 * math.pi * n / N + q * Phi / N)), 12) for n in range(N))
s0 = spec(0.3); s1 = spec(0.3 + 2 * math.pi)
print("(d) spectrum Phi=0.3 vs 0.3+2pi identical as sets: %s" % (s0 == s1))
n = 3
wp = math.acos(math.cos(theta) * math.cos(2 * math.pi * n / N + 0.3 / N)); wm = math.acos(math.cos(theta) * math.cos(-2 * math.pi * n / N + 0.3 / N))
print("    split of the n=+-3 pair at Phi=0.3: %.3e (zero at Phi=0)" % abs(wp - wm))

# (e) circulation: net current J = sum |R|^2-|L|^2, time-averaged
print("(e) time-averaged net circulation J (steps 1..400) against Phi:")
for Phi in [0.0, 0.5, 1.0, math.pi / 2, 2.5, math.pi, -1.0]:
    o = run(Phi, T)
    J = sum(o[t][1] for t in range(T)) / T
    print("      Phi=%+.3f  <J>=%+.5f" % (Phi, J))
