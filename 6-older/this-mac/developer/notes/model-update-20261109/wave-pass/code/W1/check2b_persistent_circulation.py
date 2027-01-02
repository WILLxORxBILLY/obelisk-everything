"""Agent-written 2026-11-09. Strand W1, check 2b: which waves circulate because of the enclosed flux.
(a) Continuous-time ring (tight binding, N sites, hopping 1, link phase Phi/N):
    E_n(Phi) = -2 cos((2 pi n + Phi)/N). Lowest level E_0(Phi) and its current I = -dE_0/dPhi
    (Byers-Yang / Bloch): odd, periodic with period 2 pi, a sawtooth, zero only at Phi in pi Z.
(b) Dirac walk on the ring: the lowest positive-branch quasi-energy mode carries chirality current
    J = |u_R|^2-|u_L|^2 equal to its group velocity d omega/dk at k = Phi/N; sign follows sin(Phi).
(c) Thermal occupation: the current survives while the temperature is below the level spacing and
    vanishes above it. A wave spread over all modes equally does not circulate (check 2(e)).
(d) The ground-state current falls as 1/N^2 with ring size N (quadratic band bottom)."""
import math, cmath
from walk import step

N = 64
print("(a) tight-binding ring, N=%d: lowest level current I(Phi) = -dE0/dPhi" % N)
def E0(Phi):
    return min(-2 * math.cos((2 * math.pi * n + Phi) / N) for n in range(N))
for Phi in [0, 0.5, 1.5, 3.0, math.pi - 1e-6, math.pi + 1e-6, 4.5, 2 * math.pi, 2 * math.pi + 1.5]:
    h = 1e-6
    I = -(E0(Phi + h) - E0(Phi - h)) / (2 * h)
    print("    Phi=%8.5f  I=%+.6f" % (Phi, I))

theta = 0.3
def U(k):
    c, s = math.cos(theta), math.sin(theta)
    C = [[c, -1j * s], [-1j * s, c]]
    S = [cmath.exp(-1j * k), cmath.exp(1j * k)]
    return [[S[0] * C[0][0], S[0] * C[0][1]], [S[1] * C[1][0], S[1] * C[1][1]]]
def eig_pos(k):
    """eigenvector of U(k) with eigenvalue exp(-i omega), omega in (0, pi)"""
    M = U(k)
    tr = M[0][0] + M[1][1]; det = M[0][0] * M[1][1] - M[0][1] * M[1][0]
    disc = cmath.sqrt(tr * tr - 4 * det)
    for lam in ((tr + disc) / 2, (tr - disc) / 2):
        om = -cmath.phase(lam)
        if 0 < om < math.pi:
            v = [M[0][1], lam - M[0][0]]
            if abs(v[0]) + abs(v[1]) < 1e-12:
                v = [lam - M[1][1], M[1][0]]
            nv = math.sqrt(abs(v[0]) ** 2 + abs(v[1]) ** 2)
            return om, [v[0] / nv, v[1] / nv]
print("(b) Dirac walk, theta=%.2f: lowest positive mode at effective momentum k=-Phi/N; chirality current vs group velocity" % theta)
for Phi in [0.0, 1.0, 2.0, 3.0, 2 * math.pi + 1.0, -1.0]:
    k = -Phi / N
    om, v = eig_pos(k)
    J = abs(v[0]) ** 2 - abs(v[1]) ** 2
    h = 1e-6
    vg = (eig_pos(k + h)[0] - eig_pos(k - h)[0]) / (2 * h)
    # the n with smallest |k_n + Phi/N| is the lowest mode
    kmin = min(((2 * math.pi * n - Phi) / N for n in range(-N, N)), key=abs)
    om2, v2 = eig_pos(kmin)
    print("    Phi=%+.3f  J(k=-Phi/N)=%+.5f  d omega/dk=%+.5f  | lowest mode J=%+.5f" % (Phi, J, vg, abs(v2[0]) ** 2 - abs(v2[1]) ** 2))

print("(c) thermal ring (Buttiker-Imry-Landauer): current I(Phi, beta) = sum_n w_n I_n, w_n ~ exp(-beta E_n),")
print("    one wave in the ring. The level spacing near the bottom is about (2 pi/N)^2 = %.4f." % ((2 * math.pi / N) ** 2))
def I_thermal(Phi, beta):
    Es = [-2 * math.cos((2 * math.pi * n + Phi) / N) for n in range(N)]
    Is = [-(2 / N) * math.sin((2 * math.pi * n + Phi) / N) for n in range(N)]   # -dE_n/dPhi
    e0 = min(Es)
    ws = [math.exp(-beta * (e - e0)) for e in Es]
    return sum(w * i for w, i in zip(ws, Is)) / sum(ws)
for beta in [1000.0, 100.0, 10.0, 1.0]:
    row = ["%+.2e" % I_thermal(P, beta) for P in (0.0, 1.0, 2.0, 3.0, 1.0 + 2 * math.pi, -1.0)]
    print("    beta=%7.1f  I at Phi=0,1,2,3,1+2pi,-1: %s" % (beta, "  ".join(row)))
print("(d) ring size: ground-state current at Phi=pi/2 for N = 16, 64, 256, 1024 (falls as 1/N^2 at a quadratic band bottom; N^2*I is constant):")
for n_ in (16, 64, 256, 1024):
    E = lambda P: min(-2 * math.cos((2 * math.pi * n + P) / n_) for n in range(n_))
    h = 1e-7
    print("    N=%5d  I=%+.3e  N^2*I=%+.4f" % (n_, -(E(math.pi / 2 + h) - E(math.pi / 2 - h)) / (2 * h), -n_ * n_ * (E(math.pi / 2 + h) - E(math.pi / 2 - h)) / (2 * h)))
