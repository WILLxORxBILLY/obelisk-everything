"""Verifier: switching-on by continuous-time integration (not fixed-point iteration), and T2 checks
by methods different from the package (place-level matrices from v1, generic eigensolvers,
random pairs rho <= rho', adversarial passive interiors, independent two-direction build)."""
import numpy as np, scipy.linalg as sl
from scipy.integrate import solve_ivp
from v1_lattice import build
rng = np.random.default_rng(7)

# ---- switching-on: du/dt = -u + beta M g(u) ; e = g(u)  (same fixed points as e = g(beta M e))
N = 23; r, h, a, b, M = build(N, 'uniform'); l1 = sl.eigvalsh(M)[-1]
print(f"S7c: N=23 uniform lam1={l1:.6f} -> predicted onset beta*={1/l1:.6f}")
for gname, g in [('tanh', np.tanh), ('y/(1+y) on y>=0', lambda y: np.maximum(y, 0) / (1 + np.maximum(y, 0)))]:
    for s in [0.95, 0.995, 1.005, 1.05, 1.5]:
        beta = s / l1
        sol = solve_ivp(lambda t, u: -u + beta * (M @ g(u)), (0, 4000), 0.01 * np.ones(len(r)), rtol=1e-9, atol=1e-14)
        e = g(sol.y[:, -1])
        print(f"  g={gname:16s} beta={s:.3f}/lam1 final |e|={np.linalg.norm(e):.3e} min e={e.min():.2e}")

# with an interior drive f>0: a positive state for small beta
beta = 0.3 / l1; f = 1e-3 * np.ones(len(r))
sol = solve_ivp(lambda t, u: -u + beta * (M @ np.tanh(u)) + f, (0, 400), np.zeros(len(r)), rtol=1e-9, atol=1e-14)
print(f"  f=1e-3, beta=0.3/lam1: |e|={np.linalg.norm(np.tanh(sol.y[:,-1])):.3e} (positive, no threshold)")

# ---- T2(i): monotonicity of every eigenvalue under rho <= rho' (random pairs), place-level operator
def Mrho(N, kind, rho_fun):
    r, h, a, b, _ = build(N, kind)
    # rebuild with w*rho via fine quadrature on a grid (rho piecewise on 1/N bins -> exact by bins)
    t_edges = np.linspace(0, 1, N + 1)
    cover = (a[:, None] <= t_edges[None, :-1] + 1e-12) & (b[:, None] >= t_edges[None, 1:] - 1e-12)
    from v1_lattice import cfun
    c = cfun(kind, r, h)
    tm = (t_edges[:-1] + t_edges[1:]) / 2
    wb = (1 - tm) / N if kind == 'area' else np.ones(N) / N   # exact for linear w (midpoint)
    q = wb * rho_fun
    Ks = cover * np.sqrt(c)[:, None]
    return (Ks * q) @ Ks.T
viol = 0; strict_fail = 0
for trial in range(300):
    kind = ['uniform', 'area', 'atten', 'footprint', 'ringplace'][trial % 5]
    rho = rng.uniform(0, 1, 20); rho2 = np.minimum(1, rho + rng.uniform(0, 0.5, 20) * (rng.uniform(size=20) < 0.5))
    e1 = np.sort(sl.eigvalsh(Mrho(20, kind, rho)))[::-1][:10]; e2 = np.sort(sl.eigvalsh(Mrho(20, kind, rho2)))[::-1][:10]
    viol += np.sum(e1 > e2 + 1e-10)
    if np.any(rho2 != rho) and rho2.min() > 0 and not e2[0] > e1[0] + 1e-12: strict_fail += 1
print(f"\nT2(i): 300 random pairs rho<=rho' (all 5 weightings, N=20): eigenvalue order violations={viol}, strictness failures={strict_fail}")

# ---- T2(ii): passive interior bound (uniform), different search: maximise over rank-one passive B by
# brute force on all return heights, and by projected random ascent on general column-substochastic B
n = 60; r, h, a, b, M1 = build(n, 'uniform')
t_edges = np.linspace(0, 1, n + 1)
Ks = ((a[:, None] <= t_edges[None, :-1] + 1e-12) & (b[:, None] >= t_edges[None, 1:] - 1e-12)).astype(float)
W = np.eye(n) / n
lam_m = sl.eigvalsh(Ks @ W @ Ks.T)[-1]
def lamB(B): return np.max(np.linalg.eigvals(Ks @ B @ W @ Ks.T).real)
best1 = max(lamB(np.outer(np.eye(n)[k], np.ones(n))) for k in range(n))
best = 0
for trial in range(200):
    B = rng.dirichlet(np.ones(n) * rng.uniform(0.05, 2), size=n).T   # columns sum to 1
    best = max(best, lamB(B))
G = Ks.T @ Ks; bound = (W @ G).sum(0).max()
print(f"T2(ii) n=60 uniform: mirror lam1={lam_m:.4f}; best rank-one passive/mirror={best1/lam_m:.4f}; "
      f"best of 200 random stochastic B/mirror={best/lam_m:.4f}; column-sum bound/mirror={bound/lam_m:.4f}; pi^2/8={np.pi**2/8:.4f}")
# local return
for rho0, gam in [(0.5, 0.5), (0.5, 1.5)]:
    B = np.eye(n) * (rho0 + gam * (1 - rho0)); print(f"  local return rho={rho0} gamma={gam}: ratio={lamB(B)/lam_m:.4f}")

# ---- two directions through the interior, independent build at place level (uniform, n=60)
Z = np.zeros_like(Ks); K2 = np.block([[Ks, Z], [Z, Ks]]); W2 = np.eye(2 * n) / n
for rA, rB, cr in [(0.6, 0.6, 0.0), (0.6, 0.6, 0.3), (0.7, 0.6, 0.3)]:
    R = np.diag(np.r_[rA * np.ones(n), rB * np.ones(n)]); I = np.eye(n)
    Gam = 0.5 * np.block([[(1 - cr) * I, cr * I], [cr * I, (1 - cr) * I]])
    B = R + Gam @ (np.eye(2 * n) - R)
    L = K2 @ B @ W2 @ K2.T; ev, EV = np.linalg.eig(L); o = np.argsort(-ev.real)
    v = EV[:, o[0]].real; m = len(r)
    print(f"  two directions rhoA={rA} rhoB={rB} cross={cr}: lam1={ev[o[0]].real/n**2:.5f} lam2={ev[o[1]].real/n**2:.5f} "
          f"share A={np.abs(v[:m]).sum()/np.abs(v).sum():.3f} same sign={np.sign(v[:m].sum())==np.sign(v[m:].sum())}")
