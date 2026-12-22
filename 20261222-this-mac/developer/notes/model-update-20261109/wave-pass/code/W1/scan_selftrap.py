"""Agent-written 2026-11-09. Strand W1, exploration (not a declared check): does an intensity-dependent
coin angle trap a cluster? theta_x = theta0 - g*d_x, d = psi^dagger psi ('dens', vector-like) or
d = psi-bar psi = 2 Re(conj(R) L) ('scalar', Gross-Neveu / Soler-like). Output: fraction of weight
within 10 sites of the start after 300 steps; g=0 is the free walk."""
import math
from walk import dens
N = 601; c0 = 300
def step_sc(R, L, th0, g, kind):
    Rc = [0j] * N; Lc = [0j] * N
    for x in range(N):
        r = R[x]; l = L[x]
        d = abs(r) ** 2 + abs(l) ** 2 if kind == 'dens' else 2 * (r.conjugate() * l).real
        th = th0 - g * d; c = math.cos(th); s = math.sin(th)
        Rc[x] = c * r - 1j * s * l; Lc[x] = -1j * s * r + c * l
    Rn = [0j] * N; Ln = [0j] * N
    for x in range(N):
        Rn[(x + 1) % N] = Rc[x]; Ln[(x - 1) % N] = Lc[x]
    return Rn, Ln
def run(th0, g, w, kind, T=300):
    R = [0j] * N; L = [0j] * N
    for x in range(N):
        gg = math.exp(-((x - c0) ** 2) / (4 * w * w)); R[x] = gg; L[x] = gg
    nr = math.sqrt(sum(abs(a) ** 2 + abs(b) ** 2 for a, b in zip(R, L)))
    R = [a / nr for a in R]; L = [b / nr for b in L]
    for t in range(T):
        R, L = step_sc(R, L, th0, g, kind)
    p = dens(R, L); return sum(p[c0 - 10:c0 + 11])
gs = (-4, -2, -1, 0, 0.5, 1, 2, 4)
print("g values:", gs)
for kind in ('dens', 'scalar'):
    for th0 in (0.05, 0.2):
        for w in (2.0, 5.0):
            print(kind, th0, w, ' '.join('%.3f' % run(th0, g, w, kind) for g in gs), flush=True)
