"""verify j3: several smaller claims, each by its own method.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v5_misc.py
"""
import numpy as np
from scipy import optimize

print("== T7(a) one-mode reduction: F(a) = -(k/2) a^2 + T a ln a, k = q1 - c > 0 ; rest point exists iff T > k ?")
for k in (1.0, 2.0):
    for T in (0.5 * k, 0.99 * k, 1.01 * k, 2 * k):
        a = np.linspace(1e-6, 50, 2_000_001)
        Fp = -k * a + T * (np.log(a) + 1)
        sc = np.where(np.diff(np.sign(Fp)) > 0)[0]   # F' from - to + : local minimum
        print(f"  k={k} T/k={T/k:.2f}: local minima found {len(sc)}" + (f" at a={a[sc[0]]:.4f}" if len(sc) else ""))
print("  (with u = a v and sum v != 1 the threshold shifts: the T > q1 - c form is specific to the scalar reduction)")

print("\n== p07 H2 fold points: I(rho) = lam rho / (kappa (eps + rho^2)(1 - rho)), kappa = lam = 1, eps = 0.01")
I = lambda r: r / ((0.01 + r * r) * (1 - r))
dI = lambda r: (I(r + 1e-7) - I(r - 1e-7)) / 2e-7
r1 = optimize.brentq(dI, 0.01, 0.3); r2 = optimize.brentq(dI, 0.3, 0.9)
print(f"  local max of I at rho={r1:.6f}: I={I(r1):.4f} ; local min at rho={r2:.6f}: I={I(r2):.4f}")
print("  => three rest states for I in [%.4f, %.4f]: a HARDENING law (rho rises with work) with hysteresis" % (I(r2), I(r1)))
# compare: constant-yield hardening (p01/p13 form) is unique
Iu = lambda r: r / ((1 - r))
print("  constant-yield law (y = 1): I(rho) = rho/(1-rho) monotone:", bool(np.all(np.diff(Iu(np.linspace(0, 0.99, 1000))) > 0)))

print("\n== X9: telegraph walk landing distribution (exact DP), variance vs entropy against a*d, d = 40")
def landing(d, a):
    # state: (index k = number of 'across' steps, heading) ; start half down, half across
    p = {(0, 0): 0.5, (0, 1): 0.5}
    for step in range(d):
        q = {}
        for (k, hd), pr in p.items():
            k2 = k + (1 if hd == 1 else 0)
            for nh, pp in ((hd, 1 - a), (1 - hd, a)):
                q[(k2, nh)] = q.get((k2, nh), 0) + pr * pp
        p = q
    dist = np.zeros(d + 1)
    for (k, hd), pr in p.items():
        dist[k] += pr
    return dist
d = 40
best = (0, 0)
for a in (0.01, 0.025, 0.04, 0.06, 0.08, 0.1, 0.2, 0.5, 0.9, 1.0):
    dist = landing(d, a)
    kk = np.arange(d + 1)
    var = (dist * kk ** 2).sum() - (dist * kk).sum() ** 2
    nz = dist[dist > 0]
    H = -(nz * np.log(nz)).sum()
    best = max(best, (H, a))
    print(f"  a={a:5.3f} a*d={a*d:5.1f} variance={var:8.3f} (asympt d(1-a)/(4a)={d*(1-a)/(4*a) if a>0 else np.inf:8.3f}) entropy={H:.4f}")
print(f"  entropy maximal near a*d = {best[1]*d:.1f} among the grid")
# finer scan for entropy maximum
grid = np.linspace(0.01, 0.2, 96)
Hs = []
for a in grid:
    dist = landing(d, a); nz = dist[dist > 0]; Hs.append(-(nz * np.log(nz)).sum())
print(f"  fine scan: entropy max at a = {grid[int(np.argmax(Hs))]:.4f}, a*d = {grid[int(np.argmax(Hs))]*d:.2f}")

print("\n== T6: log-slopes. sharp share (landing at k=0 or k=d) = (1-a)^(d-1) ; removal multiplies all by e^{-gamma d}")
a, g = 0.1, 0.05
ds = np.arange(4, 41, 4)
sharp = np.array([landing(int(dd), a)[[0, int(dd)]].sum() for dd in ds])
tot = np.exp(-g * ds) * np.array([landing(int(dd), a).sum() for dd in ds])
print("  slope ln(total) = %.5f (expect -gamma = %.5f)" % (np.polyfit(ds, np.log(tot), 1)[0], -g))
print("  slope ln(sharp share) = %.5f (expect ln(1-a) = %.5f)" % (np.polyfit(ds, np.log(sharp), 1)[0], np.log(1 - a)))
print("  slope ln(sharp amount) = %.5f = -gamma + ln(1-a) = %.5f (cast points alone confound)" % (
    np.polyfit(ds, np.log(sharp * np.exp(-g * ds)), 1)[0], -g + np.log(1 - a)))

print("\n== T7(c): directed 4-cycle, rates 2 forward, 1 back")
W = np.zeros((4, 4))
for i in range(4):
    W[(i + 1) % 4, i] = 2; W[(i - 1) % 4, i] = 1
L = W - np.diag(W.sum(0))
w, v = np.linalg.eig(L); pi = np.real(v[:, np.argmin(abs(w))]); pi /= pi.sum()
print("  stationary", np.round(pi, 6), " net current per link", 2 * pi[0] - 1 * pi[1])

print("\n== X1: G(Rv) = eta(v), G = dE^2 - dP^2 (E depth, P across), eta = 2 dr dh")
rng = np.random.default_rng(3)
errs = []
for _ in range(1000):
    dr, dh = rng.normal(size=2)
    # rotation by 45 degrees taking (dr, dh) to (dP, dE)
    dP = (dr - dh) / np.sqrt(2); dE = (dr + dh) / np.sqrt(2)
    errs.append(abs((dE ** 2 - dP ** 2) - 2 * dr * dh))
print("  max error %.2e" % max(errs))
print("  places are space-like from A: G(place - A) = (1-h)^2 - r^2 < 0 iff r > 1 - h (outside):",
      all(((1 - h) ** 2 - r ** 2 < 0) == (r > 1 - h) for r, h in zip(rng.uniform(0, 1.5, 1000), rng.uniform(0, 1, 1000))))
print("  (an earlier draft sampled h up to 1.5 and printed False: for h > 1 the test is r > |1 - h|; places have h < 1)")

print("\n== X8 link (P6): sigma_c = lam (u_c - u_a) / (Q w(u_c)) is linear in lam; u_c independent of lam")
Bb, ua_, kap, Q = 5.0, 1.0, 0.01, 1.0
uc = (Bb - np.sqrt(Bb ** 2 - 4 * Bb * ua_)) / 2
wc = kap * np.exp(Bb * (1 / ua_ - 1 / uc))
for lam in (0.5, 1.0, 2.0):
    # check by direct search: smallest sigma for which u' = sigma w(u) - lam (u - ua) has no root below u_c
    def has_low_root(sig):
        us = np.linspace(ua_, uc, 20001)
        f = sig * kap * np.exp(Bb * (1 / ua_ - 1 / us)) - lam * (us - ua_)
        return np.any(f[1:] <= 0)
    sc = optimize.brentq(lambda s: 0.5 - has_low_root(s), 1e-6, 1e4)
    print(f"  lam={lam}: sigma_c formula {lam*(uc-ua_)/(Q*wc):.5f}, direct {sc:.5f}")
