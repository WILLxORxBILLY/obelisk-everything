"""Independent check of p01-surface-rule (verifier-written, 2026-11-11).

Written from the statements in RESULT.md, not from ledger.py. Different methods:
power iteration for spectra, scipy solve_ivp (adaptive RK45/LSODA) instead of fixed-step
RK4 / Euler, root finding for steady states, numerical quadrature for the solid angle,
random-matrix tests for the inequalities.

Run: cd <verify folder> && PYTHONDONTWRITEBYTECODE=1 \
     /Users/will/Developer/obelisk/package/.venv/bin/python check.py > check_out.txt
"""
import numpy as np
from scipy.integrate import solve_ivp, quad
from scipy.optimize import root, brentq

N, GAM = 12, 1.0


def lattice(N=N, gamma=GAM):
    # place (i, m): height i/N, cast length m/N; lights patches i-m .. i-1; keep 1<=m<=i<=N-1
    P = [(i, m) for i in range(1, N) for m in range(1, i + 1)]
    K = np.zeros((len(P), N))
    for a, (i, m) in enumerate(P):
        K[a, i - m:i] = np.exp(-gamma * m / N) / m
    return P, K


def power_top(G, it=20000):
    v = np.ones(G.shape[0])
    lam = 0.0
    for _ in range(it):
        w = G @ v
        lam_new = np.linalg.norm(w) / np.linalg.norm(v)
        v = w / np.linalg.norm(w)
        if abs(lam_new - lam) < 1e-15:
            break
        lam = lam_new
    return v @ G @ v / (v @ v), v


def bargain(K, Phi, c, T):
    G = K @ (Phi[:, None] * K.T)
    def f(t, u):
        uu = np.maximum(u, 1e-300)
        return -c * u + G @ u - T * (np.log(uu) + 1.0)
    return f, G


def steady_sum(K, Phi, c, T, u0):
    f, _ = bargain(K, Phi, c, T)
    # solve in log variables to keep positivity
    g = lambda z: f(0, np.exp(z)) / np.exp(z)
    sol = root(g, np.log(u0), method="hybr", tol=1e-14)
    return np.exp(sol.x).sum(), sol.success, np.abs(f(0, np.exp(sol.x))).max()


print("=" * 80)
print("A. Bargain on the 66-place lattice")
P, K = lattice()
X, S = K.shape
kx, ks = K.sum(1), K.sum(0)
print(f"places {X}, patches {S}, unlit patches {np.where(ks == 0)[0].tolist()}, "
      f"k_x range [{kx.min():.4f}, {kx.max():.4f}]")
c, T = 1.0, 0.05
lam1, v1 = power_top(K @ K.T)
print(f"power iteration lambda_max(G) at Phi=1: {lam1:.5f}; Phi* = {c/lam1:.4f}; "
      f"eigvalsh check {np.linalg.eigvalsh(K @ K.T).max():.5f}; min(v) = {v1.min():.3e} (>= 0)")
phis = c / lam1
u0 = np.full(X, 0.5)
for mult in [0.8, 1.5]:
    Phi = np.full(S, mult * phis)
    f, G = bargain(K, Phi, c, T)
    lam, _ = power_top(G)
    sol = solve_ivp(f, (0, 60), u0, method="LSODA", rtol=1e-10, atol=1e-12, t_eval=[0, 10, 20, 30, 40, 50, 60])
    sums = sol.y.sum(0)
    print(f"  {mult} Phi*: lambda-c = {lam - c:+.4f}; implied rho max = {(ks * Phi / c).max():.4f}; "
          f"sum u at t=0..60 step 10: " + ", ".join(f"{s:.4e}" for s in sums))
    if lam > c:
        print(f"    late growth rate (t 50->60) = {np.log(sums[-1] / sums[-2]) / 10:.5f}")
    else:
        ss, ok, res = steady_sum(K, Phi, c, T, sol.y[:, -1])
        print(f"    root-found steady state sum u = {ss:.5f} (converged {ok}, residual {res:.1e})")

cap = np.where(ks > 0, c / np.where(ks > 0, ks, 1), 0.0)
for mult in [1.5, 10, 1000]:
    Phi = np.minimum(mult * phis, cap)
    f, G = bargain(K, Phi, c, T)
    lam, _ = power_top(G)
    sol = solve_ivp(f, (0, 60), u0, method="LSODA", rtol=1e-10, atol=1e-12)
    ss, ok, res = steady_sum(K, Phi, c, T, sol.y[:, -1])
    print(f"  conserving cap, asked {mult} Phi*: lambda = {lam:.5f}, max colsum = {G.sum(0).max():.5f}, "
          f"sum u(60) = {sol.y[:, -1].sum():.4f}, root steady = {ss:.4f} ({ok})")
Kl = K / kx[:, None]
ksl = Kl.sum(0)
Gl = Kl @ (np.where(ksl > 0, c / np.where(ksl > 0, ksl, 1), 0)[:, None] * Kl.T)
print(f"  gamma=0, rho=1: power-iteration lambda = {power_top(Gl)[0]:.12f}")

print("\n  P6 correspondence (T=0): ledger place RHS vs bargain RHS on random states")
rng = np.random.default_rng(7)
Phi = rng.uniform(0, 0.3, S)
kappa = c
rho = ks * Phi / c
Khat = np.where(ks[None, :] > 0, K / np.where(ks > 0, ks, 1)[None, :], 0).T  # S x X
md = 0.0
for _ in range(100):
    u = rng.uniform(0, 3, X)
    I = K.T @ (kappa * u)
    led = -kappa * u + Khat.T @ (rho * I)
    bar = -c * u + K @ (Phi * (K.T @ u))
    md = max(md, np.abs(led - bar).max())
print(f"    max |difference| over 100 random states: {md:.2e}")

print("\n  P7 inequality on random kernels: lambda_max(G) <= c * max k_x when Phi_s <= c/ktilde_s")
worst = -1
for trial in range(2000):
    Xr, Sr = rng.integers(2, 30), rng.integers(1, 20)
    Kr = rng.uniform(0, 1, (Xr, Sr)) * (rng.uniform(0, 1, (Xr, Sr)) < 0.4)
    Kr = Kr / np.maximum(Kr.sum(1, keepdims=True), 1e-12) * rng.uniform(0, 1, (Xr, 1))
    kst = Kr.sum(0)
    Phr = np.where(kst > 0, c / np.where(kst > 0, kst, 1), 0) * rng.uniform(0, 1, Sr)
    Gr = Kr @ (Phr[:, None] * Kr.T)
    worst = max(worst, np.linalg.eigvalsh(Gr).max() - c * Kr.sum(1).max())
print(f"    max over 2000 trials of lambda_max - c max k_x: {worst:.3e} (should be <= 0)")

print("\n  P5 lower bound check: for T>0 above threshold, v.u grows at least at rate (lambda-c)/2")
Phi = np.full(S, 1.5 * phis)
f, G = bargain(K, Phi, c, T)
lam, v = power_top(G)
sol = solve_ivp(f, (0, 30), u0, method="LSODA", rtol=1e-10, atol=1e-12, t_eval=np.linspace(0, 30, 31))
y = v @ sol.y
r = np.diff(np.log(y))
print(f"    min one-step growth rate of v.u: {r.min():.4f}; (lambda-c)/2 = {(lam - c)/2:.4f}; "
      f"late rate {r[-1]:.5f}")

print("\n" + "=" * 80)
print("B. Full ledger, solved with solve_ivp on an augmented state (u, sigma, lost, supplied)")
d = np.array([m / N for (i, m) in P])
share = (K > 0) / np.maximum((K > 0).sum(0, keepdims=True), 1)
khat = (share * np.exp(-d)[:, None]).T     # S x X, same construction as stated in RESULT (reciprocal medium)


def ledger(K, khat, kappa, rho_fn, phi_fn, Psup):
    kxx, kh = K.sum(1), khat.sum(1)
    def f(t, y):
        u, sg = y[:X], y[X:X + S]
        e = kappa * u
        I = K.T @ e
        rho = rho_fn(sg, I)
        R = rho * I
        A = I - R
        F = phi_fn(sg, I)
        back = khat.T @ (R + F)
        L = ((1 - kxx) * e).sum() + ((1 - kh) * (R + F)).sum()
        return np.concatenate([Psup - e + back, A - F, [L, Psup.sum()]])
    return f


u0b = np.random.default_rng(1).uniform(0.2, 1.0, X)
rho_s = lambda sg, I: sg / (sg + 1)
rho_c = lambda sg, I: sg / (sg + 1) * I / (I + 0.05)
phi_l = lambda sg, I: 0.2 * sg
phi_st = lambda sg, I: np.minimum(5 * I * sg / (sg + 0.01), 90 * sg)
far = np.array([m for (i, m) in P]) == max(m for (i, m) in P)
Pd = np.where(far, 2.0 / far.sum(), 0.0)
Z = np.zeros(X)
cases = [("B1", rho_s, phi_l, Z, np.full(S, 0.5), 40, "RK45"),
         ("B2", rho_c, phi_l, Z, np.full(S, 0.5), 40, "RK45"),
         ("B3", rho_s, phi_st, Z, np.full(S, 20.0), 40, "LSODA"),
         ("B4", rho_s, phi_l, Pd, np.full(S, 0.5), 400, "RK45"),
         ("B5", rho_s, lambda sg, I: 0 * sg, Pd, np.full(S, 0.5), 400, "RK45")]
for name, rf, pf, Ps, sg0, Tend, meth in cases:
    f = ledger(K, khat, 1.0, rf, pf, Ps)
    y0 = np.concatenate([u0b, sg0, [0, 0]])
    te = np.linspace(0, Tend, 9 if Tend == 40 else 9)
    sol = solve_ivp(f, (0, Tend), y0, method=meth, rtol=1e-10, atol=1e-12, t_eval=te)
    E = sol.y[:X].sum(0) + sol.y[X:X + S].sum(0)
    resid = E - (E[0] + sol.y[-1] - sol.y[-2])
    mono = np.all(np.diff(E) <= 1e-9)
    print(f"  {name}: E at t={te[0]:.0f},{te[1]:.0f},...,{te[-1]:.0f}: " + ", ".join(f"{x:.4f}" for x in E))
    print(f"       max |ledger residual| = {np.abs(resid).max():.1e}; E nonincreasing: {mono}; "
          f"max u at end {sol.y[:X, -1].max():.4f}; min stock {min(sol.y[:X+S].min(), 0):.1e}")
    if name == "B5":
        print(f"       late slope (t 350->400) = {(E[-1] - E[-2]) / (te[-1] - te[-2]):.4f}")
    if name == "B4":
        lam_m = 1 - np.exp(-d.min())
        print(f"       bound max(E0, Pbar/delta) = {max(E[0], 2.0 / (lam_m * 0.2)):.3f} with lambda={lam_m:.4f}")

# B6: medium that delivers 1.5x
K2 = (K > 0) / (K > 0).sum(1, keepdims=True) * 1.5
kh2 = ((K2 > 0) / np.maximum((K2 > 0).sum(0, keepdims=True), 1)).T
f = ledger(K2, kh2, 1.0, lambda sg, I: 0.99 * np.ones_like(sg), lambda sg, I: 0 * sg, Z)
sol = solve_ivp(f, (0, 10), np.concatenate([u0b, np.full(S, 0.5), [0, 0]]), method="RK45",
                rtol=1e-10, atol=1e-12, t_eval=[0, 2, 4, 6, 8, 10])
print("  B6: E at t=0,2,..,10: " + ", ".join(f"{x:.4e}" for x in sol.y[:X + S].sum(0)))

print("\n" + "=" * 80)
print("C. Solid-angle fraction of a face-on disc (radius 0.05) by quadrature vs area/(4 pi d^2)")
a = 0.05
for dd in [0.5, 0.1, 0.05, 0.02, 0.01, 0.001]:
    frac = quad(lambda p: 2 * np.pi * p * dd / (p * p + dd * dd) ** 1.5, 0, a, limit=200)[0] / (4 * np.pi)
    print(f"  d={dd}: naive {a*a/(4*dd*dd):.4f}, quadrature {frac:.4f}")

print("\n" + "=" * 80)
print("D. Single-patch hardening: brentq root and solve_ivp from sigma(0)=0 and 50")
sh, ph = 1.0, 0.2
for I in [0.01, 0.1, 0.5, 1.0, 2.0, 5.0]:
    g = lambda s: sh * I / (s + sh) - ph * s
    s_root = brentq(g, 0, 1e3, xtol=1e-14)
    ends = [solve_ivp(lambda t, s: [g(s[0])], (0, 400), [s0], rtol=1e-11, atol=1e-13).y[0, -1] for s0 in (0.0, 50.0)]
    print(f"  I={I}: root {s_root:.6f}, sim from 0 -> {ends[0]:.6f}, from 50 -> {ends[1]:.6f}, "
          f"rho* = {s_root/(s_root+sh):.4f}")

print("\n" + "=" * 80)
print("E. T4: sign of J=(1-rho)I-Phi vs sign of I-Phi on random triples")
mis_rho0 = mis_phi0 = mis_gen = 0
for _ in range(100000):
    I, F, r = rng.uniform(0, 2), rng.uniform(0, 2), rng.uniform(0, 1)
    mis_gen += np.sign((1 - r) * I - F) != np.sign(I - F)
    mis_rho0 += np.sign(I - F) != np.sign(I - F)
    mis_phi0 += np.sign((1 - r) * I) != np.sign(I)
print(f"  rho random, Phi>0: disagreements {mis_gen} / 100000; rho=0: {mis_rho0}; "
      f"Phi=0, rho<1: {mis_phi0}")

print("\n" + "=" * 80)
print("F. T3: bargain return per patch is linear in I under the P6 reading")
Phi = rng.uniform(0, 0.3, S)
u = rng.uniform(0, 1, X)
for scale in [1, 2, 4]:
    us = scale * u
    ret = K @ (Phi * (K.T @ us))          # force on places from the payoff
    print(f"  u scaled x{scale}: total return {ret.sum():.6f}  (ratio to x1: {ret.sum() / (K @ (Phi * (K.T @ u))).sum():.3f})")
