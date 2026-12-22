"""Agent-written 2026-11-09. Strand W1, check 4.
(a) Klein-Gordon: the conserved density j0 = Im(conj(phi) d_t phi)*2 (sign: positive for e^{-i w t})
    takes negative values for a mixture of positive and negative frequencies: it is a charge, not
    a probability. The Dirac density psi^dagger psi is never negative (check 1(c)).
(b) Persuasion with amplitudes (R7 restated): Holevo quantity chi of an ensemble {p_f, rho_f}.
    chi = 0 when the signal state does not depend on F (a constant signal is noise); chi does not rise
    under a channel (dephasing, depolarising): data processing; global phase and scale of a pure
    amplitude leave rho, so chi, unchanged; the classical information from any one measurement is <= chi.
(c) de Sitter level of reality: on the level (sigma sinh t, sigma cosh t u), t >= 0, light moves
    d theta = dt / cosh t, so the farthest any influence on the level reaches round the compass is
    integral_0^inf sech t dt = pi/2 (Theorem C's quarter-turn bound, met with equality only in the limit).
(d) Funnel: the Riemannian annulus dt^2 + cosh^2 t d theta^2 (room growing as cosh t). For angular mode m,
    -Laplacian = -d_t^2 + 1/4 + (m^2 + 1/4) sech^2 t on L^2(dt) after u = sqrt(cosh t) f: positive
    potential, no bound state. A wave packet on it leaves every bounded region (local energy decays)."""
import math, cmath

# (a)
def kg_j0(x, t, m=1.0):
    k1, k2 = 0.7, -3.0
    w1, w2 = math.sqrt(k1 * k1 + m * m), math.sqrt(k2 * k2 + m * m)
    a, b = 1.0, 0.55
    phi = a * cmath.exp(1j * (k1 * x - w1 * t)) + b * cmath.exp(1j * (k2 * x + w2 * t))
    dphi = -1j * w1 * a * cmath.exp(1j * (k1 * x - w1 * t)) + 1j * w2 * b * cmath.exp(1j * (k2 * x + w2 * t))
    return 2 * (phi.conjugate() * dphi).imag * -1   # = 2 Im(phi d_t phi^*)... sign fixed so e^{-iwt} gives +
vals = [kg_j0(x * 0.1, 0.0) for x in range(-200, 201)]
print("(a) KG density over x in [-20,20]: min %.3f, max %.3f; fraction of points with j0<0: %.2f" % (min(vals), max(vals), sum(v < 0 for v in vals) / len(vals)))
pos = [2 * (1.0) * 1.0 for _ in range(1)]
w = math.sqrt(0.49 + 1)
print("    check of sign convention: pure e^{-iwt} gives j0 = 2w|a|^2 = %.3f; computed %.3f" % (2 * w, (lambda: (lambda phi, dphi: -2 * (phi.conjugate() * dphi).imag)(cmath.exp(0j), -1j * w * cmath.exp(0j)))()))

# (b) qubit tools
def mat_mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def dag(A):
    return [[A[j][i].conjugate() for j in range(2)] for i in range(2)]
def ent(rho):
    a, d = rho[0][0].real, rho[1][1].real; b = rho[0][1]
    tr = a + d; disc = math.sqrt(max(0.0, (a - d) ** 2 + 4 * abs(b) ** 2))
    S = 0.0
    for lam in ((tr + disc) / 2, (tr - disc) / 2):
        if lam > 1e-15:
            S -= lam * math.log2(lam)
    return S
def pure(v):
    return [[v[i] * v[j].conjugate() for j in range(2)] for i in range(2)]
def mix(ps, rhos):
    return [[sum(p * r[i][j] for p, r in zip(ps, rhos)) for j in range(2)] for i in range(2)]
def chi(ps, rhos):
    return ent(mix(ps, rhos)) - sum(p * ent(r) for p, r in zip(ps, rhos))
def dephase(rho, lam):
    return [[rho[0][0], (1 - lam) * rho[0][1]], [(1 - lam) * rho[1][0], rho[1][1]]]
def depol(rho, lam):
    return [[(1 - lam) * rho[i][j] + (lam / 2 if i == j else 0) for j in range(2)] for i in range(2)]
s2 = 1 / math.sqrt(2)
ens_const = ([0.5, 0.5], [pure([s2, s2]), pure([s2, s2])])
ens_orth = ([0.5, 0.5], [pure([1, 0]), pure([0, 1])])
ens_conj = ([0.5, 0.5], [pure([1, 0]), pure([s2, s2])])
print("(b) chi(constant signal) = %.3e ; chi(orthogonal) = %.4f ; chi(non-orthogonal |0>,|+>) = %.4f" % (chi(*ens_const), chi(*ens_orth), chi(*ens_conj)))
ps, rh = ens_conj
for lam in (0.0, 0.3, 0.6, 0.9):
    print("    after dephasing lam=%.1f: chi=%.4f ; after depolarising lam=%.1f: chi=%.4f" % (lam, chi(ps, [dephase(r, lam) for r in rh]), lam, chi(ps, [depol(r, lam) for r in rh])))
# global phase and scale (a louder amplitude, renormalised) leave rho unchanged
v = [0.6, 0.8j]; v2 = [5 * cmath.exp(1.1j) * c for c in v]
n2 = math.sqrt(sum(abs(c) ** 2 for c in v2)); v2 = [c / n2 for c in v2]
print("    max |rho(v) - rho(5 e^{1.1i} v, renormalised)| = %.1e" % max(abs(pure(v)[i][j] - pure(v2)[i][j]) for i in range(2) for j in range(2)))
# best single measurement in the plane: accessible information <= chi
best = 0.0
for k in range(721):
    a = math.pi * k / 720
    e0 = [math.cos(a), math.sin(a)]; e1 = [-math.sin(a), math.cos(a)]
    def prob(rho, e):
        return sum(e[i] * rho[i][j] * e[j] for i in range(2) for j in range(2)).real
    joint = [[p * prob(r, e) for e in (e0, e1)] for p, r in zip(ps, rh)]
    py = [joint[0][j] + joint[1][j] for j in range(2)]
    I = sum(joint[i][j] * math.log2(joint[i][j] / (ps[i] * py[j])) for i in range(2) for j in range(2) if joint[i][j] > 1e-15)
    best = max(best, I)
print("    best projective measurement on |0>,|+>: I = %.4f bits <= chi = %.4f" % (best, chi(*ens_conj)))

# (c)
n = 200000; T = 40.0; h = T / n
integral = sum(1 / math.cosh((i + 0.5) * h) for i in range(n)) * h
print("(c) integral_0^40 sech t dt = %.8f ; pi/2 = %.8f" % (integral, math.pi / 2))

# (d) funnel: wave equation u_ss = u_tt - V u, V = 1/4 + (m^2+1/4) sech^2 t, on t in [0, 60], u_t(0)=0 (reflecting at A's level)
m = 1; M = 1200; dt_ = 60.0 / M; ds = 0.5 * dt_
V = [0.25 + (m * m + 0.25) / math.cosh(i * dt_) ** 2 for i in range(M + 1)]
u = [math.exp(-((i * dt_ - 1.0) ** 2) / 0.5) for i in range(M + 1)]
up = u[:]   # zero initial velocity
def energy_in(u, up, lo, hi):
    E = 0.0
    for i in range(int(lo / dt_), int(hi / dt_)):
        ut = (u[i] - up[i]) / ds; ux = (u[i + 1] - u[i]) / dt_
        E += 0.5 * (ut * ut + ux * ux + V[i] * u[i] * u[i]) * dt_
    return E
E0 = energy_in(u, up, 0, 59)
print("(d) funnel, m=%d: energy in t<3 (near A's level) as a share of the total, against wave time s" % m)
s = 0.0; marks = [0, 5, 10, 20, 40]
for step_i in range(int(40 / ds) + 1):
    if any(abs(s - mk) < ds / 2 for mk in marks):
        print("    s=%5.1f  share in t<3: %.4f   total: %.4f" % (s, energy_in(u, up, 0, 3) / E0, energy_in(u, up, 0, 59) / E0))
    un = [0.0] * (M + 1)
    for i in range(1, M):
        un[i] = 2 * u[i] - up[i] + ds * ds * ((u[i + 1] - 2 * u[i] + u[i - 1]) / dt_ ** 2 - V[i] * u[i])
    un[0] = un[1]; un[M] = 0.0
    up, u = u, un; s += ds
