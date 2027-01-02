"""T7 / S8: the bargain relaxes to rest; the recast with supply and loss is held away from rest.

Agent-written (package p08). Run:
  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python t7_frame.py

Geometry (S3, one direction theta): places on a grid at (r, h) outside the cone, r + h > 1,
h in (0,1), r <= RMAX. Surface points at heights hs. A place lights the surface strip between
heights 1 - r and h; cast length d = r + h - 1. K(i,s) = footprint * exp(-gamma d), footprint
uniform over the strip (weights sum to 1 over the strip).
"""
import numpy as np
from scipy.linalg import expm

np.set_printoptions(precision=4, suppress=True)
NG = 10            # grid steps per unit
RMAX = 1.6
GAMMA = 1.0
hs = (np.arange(NG) + 0.5) / NG                     # surface heights (cell centres)
places = []
for a in range(1, int(RMAX * NG) + 1):
    for b in range(NG):
        r, h = a / NG, (b + 0.5) / NG
        if r + h > 1.0 + 1e-9:
            places.append((r, h))
places = np.array(places)
n, m = len(places), len(hs)
K = np.zeros((n, m))
for i, (r, h) in enumerate(places):
    d = r + h - 1.0
    strip = (hs >= 1.0 - r - 1e-9) & (hs <= h + 1e-9)
    if strip.sum() == 0:                              # thin strip: nearest surface cell
        strip = np.abs(hs - h) == np.abs(hs - h).min()
    K[i, strip] = np.exp(-GAMMA * d) / strip.sum()
print(f"places n = {n}, surface points m = {m}")

# ---------------------------------------------------------------- Part A: the bargain
PhiA = 1.0 - 0.5 * hs                                 # an interior field profile (any >= 0 works)
Q = K.T.T @ np.diag(PhiA) @ K.T if False else K @ np.diag(PhiA) @ K.T   # Q_ij = sum_s K_is Phi_s K_js
q1 = np.linalg.eigvalsh(Q).max()
T = 0.05
for c in (0.5 * q1, 2.0 * q1):
    def F(u):
        return 0.5 * c * u @ u - 0.5 * u @ Q @ u + T * np.sum(u * np.log(u))
    def gradF(u):
        return c * u - Q @ u + T * (np.log(u) + 1.0)
    u = np.full(n, 0.3)
    Fs = [F(u)]
    dt = 0.02
    ok = True
    for step in range(20000):
        u = np.maximum(u - dt * gradF(u), 1e-300)
        Fs.append(F(u))
        if not np.isfinite(Fs[-1]) or u.max() > 1e6:
            ok = False
            break
    Fs = np.array(Fs)
    mono = np.all(np.diff(Fs[np.isfinite(Fs)]) <= 1e-12)
    print(f"[A] c = {c/q1:.1f} q1: bounded run = {ok}, F non-increasing = {mono}, "
          f"final F = {Fs[-1]:.5g}, |gradF| = {np.linalg.norm(gradF(u)):.2e}, max u = {u.max():.4g}")
    if ok:
        H = c * np.eye(n) - Q + T * np.diag(1.0 / u)
        ev = np.linalg.eigvals(-H)
        print(f"    Jacobian at rest = -Hess F: max |imag eig| = {np.abs(ev.imag).max():.1e}, "
              f"max real eig = {ev.real.max():.4g} (negative: stable, no rotation)")
        top = np.linalg.eigh(Q)[1][:, -1]
        top = top * np.sign(top.sum())
        print(f"    rest state correlates with top overlap mode: corr = {np.corrcoef(u, top)[0,1]:.3f}")

# field-free bargain: minimiser uniform (T8 part)
c = 1.0
u = np.full(n, 0.3) * (1 + 0.5 * np.random.default_rng(0).random(n))
for step in range(20000):
    u = np.maximum(u - 0.02 * (c * u + T * (np.log(u) + 1.0)), 1e-300)
print(f"[A0] field-free rest: spread max-min = {u.max()-u.min():.2e}, value = {u.mean():.6f}")

# ---------------------------------------------------------------- Part B: the recast
# internal moves: symmetric nearest-neighbour hops (rate Dh) between grid places -> pi uniform
idx = {(round(r * NG), round(h * NG - 0.5)): i for i, (r, h) in enumerate(places)}
edges = []
for (a, b), i in idx.items():
    for (da, db) in ((1, 0), (0, 1)):
        j = idx.get((a + da, b + db))
        if j is not None:
            edges.append((i, j))
Dh = 1.0
k = np.zeros((n, n))
for i, j in edges:
    k[i, j] = k[j, i] = Dh
lam = 0.2 * np.ones(n)                                 # loss to background (the sink)
B = PhiA                                               # what the surface sends out (the source)
s = K @ B                                              # supply into each place via its strip
G = k - np.diag(k.sum(1) + lam)                        # single-walker generator (row = from)


def steady(s):
    return np.linalg.solve(-G.T, s)


def entropy_production(mm, s):
    sig_moves = sum(k[i, j] * (mm[i] - mm[j]) * np.log(mm[i] / mm[j]) for i, j in edges)
    sig_res = np.sum((s - lam * mm) * np.log(s / (lam * mm)))
    return sig_moves, sig_res


mm = steady(s)
sm, sr = entropy_production(mm, s)
J = np.array([k[i, j] * (mm[i] - mm[j]) for i, j in edges])
print(f"[B] geometric supply: total supply {s.sum():.4f} = total loss {np.sum(lam*mm):.4f}")
print(f"    sigma(moves) = {sm:.5e}, sigma(reservoirs) = {sr:.5e}, total = {sm+sr:.5e}")
print(f"    largest net current between neighbours = {np.abs(J).max():.4e}")
ratio = s / (lam * 1.0)
print(f"    supply-to-loss ratio s_i/(lam_i pi_i): min {ratio.min():.4e}, max {ratio.max():.4e}")

# cycle affinity check (reservoir -> i -> j -> reservoir)
i, j = edges[0]
aff = np.log((s[i] * k[i, j] * lam[j]) / (s[j] * k[j, i] * lam[i]))
print(f"    cycle affinity on first edge = {aff:.4f}; ln[(s_i/lam_i pi_i)/(s_j/lam_j pi_j)] = "
      f"{np.log(ratio[i]/ratio[j]):.4f}")

# equilibrium control: supply proportional to lam*pi
s_eq = lam * 0.37
mm_eq = steady(s_eq)
sm0, sr0 = entropy_production(mm_eq, s_eq)
print(f"[B0] supply prop. to lam*pi: sigma = {sm0+sr0:.2e}, spread of steady state = {mm_eq.max()-mm_eq.min():.2e}")

# ---------------------------------------------------------------- Part C: the measurement
# independent walkers: stationary state product Poisson(mm); Cov(N_i(0), N_j(tau)) = mm_i P_ij(tau)
for tau in (1e-4, 0.05, 0.5):
    P = expm(tau * G)
    C = mm[:, None] * P
    A = C - C.T
    pred = np.zeros((n, n))
    for (a_, b_) in edges:
        pred[a_, b_] = k[a_, b_] * (mm[a_] - mm[b_])
        pred[b_, a_] = -pred[a_, b_]
    rel = np.abs(A / tau - pred).max() / np.abs(pred).max()
    print(f"[C] tau = {tau}: max |C_ij - C_ji| = {np.abs(A).max():.4e}; "
          f"rel. deviation of (C-C^T)/tau from net current = {rel:.3e}")
P = expm(0.5 * G)
C0 = mm_eq[:, None] * P
print(f"[C0] equilibrium control: max |C_ij - C_ji| at tau=0.5 = {np.abs(C0 - C0.T).max():.2e}")

# ---------------------------------------------------------------- Part D: loop alone runs down
# place x emits at rate kappa*u_x; K(x,s) of it arrives at s (rest removed in the medium);
# rho(s) of the arrival is sent back, shared among the places lighting s in proportion K(y,s);
# (1-rho(s)) is taken in (a loss for the outside). Rate x -> y = kappa sum_s K_xs rho_s K_ys / sum_z K_zs.
kappa = 1.0
colsum = K.sum(0)
for label, rho_val, gam_off in (("rho=0.6, medium removal on", 0.6, False),
                                ("rho=1, no removal (lossless loop)", 1.0, True)):
    Kx = K / np.exp(-GAMMA * (places[:, 0] + places[:, 1] - 1.0))[:, None] if gam_off else K
    cs = Kx.sum(0)
    R = kappa * Kx @ np.diag(rho_val * np.ones(m) / cs) @ Kx.T      # R[x,y] rate x->y
    Gl = R.T - kappa * np.eye(n)                                     # du/dt = Gl u
    ev = np.linalg.eigvals(Gl)
    print(f"[D] {label}: largest real eigenvalue = {ev.real.max():.4e}")
    if gam_off:
        # stationary profile and detailed balance of the lossless loop
        w, V = np.linalg.eig(Gl)
        v = np.real(V[:, np.argmax(w.real)]); v = v / v.sum()
        flux = R * v[:, None]
        print(f"    stationary spread (max/min) = {v.max()/v.min():.4f}; "
              f"max |net pair flux| = {np.abs(flux - flux.T).max():.2e} (0: detailed balance, a relaxation)")
