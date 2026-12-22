"""verify j3 T1/J4 with a fixed-step RK4 (j3 used LSODA) and averages over a whole number of periods
(detected from upward crossings of the outflux median), so no window-edge term.
Model (j3_t1_ledger.py, same equations): dsig/dt = b - sig w(u) - delta sig ; du/dt = sig w(u) - lam (u - ua)
w(u) = kappa exp(B (1/ua - 1/u)); A = b, F = lam (u - ua), D = delta sig ; Q = 1.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v4_ledger.py
"""
import numpy as np
B, ua, kappa, lam = 5.0, 1.0, 0.01, 1.0

def rhs(y, mu, sh, delta):
    s, u = y
    w = kappa * np.exp(B * (1 / ua - 1 / max(u, 1e-9)))
    b = mu if sh is None else mu * sh / (sh + s)
    return np.array([b - s * w - delta * s, s * w - lam * (u - ua)]), b

def run(mu, sh, delta, T=4000.0, dt=0.002):
    y = np.array([0.5, ua]); n = int(T / dt)
    ts, A, F, D = [], [], [], []
    for k in range(n):
        k1, b = rhs(y, mu, sh, delta)
        k2, _ = rhs(y + dt / 2 * k1, mu, sh, delta)
        k3, _ = rhs(y + dt / 2 * k2, mu, sh, delta)
        k4, _ = rhs(y + dt * k3, mu, sh, delta)
        y = y + dt / 6 * (k1 + 2 * k2 + 2 * k3 + k4)
        if k * dt >= T / 2:
            _, b = rhs(y, mu, sh, delta)
            A.append(b); F.append(lam * (y[1] - ua)); D.append(delta * y[0])
    A, F, D = map(np.array, (A, F, D))
    swing = F.max() - F.min()
    if swing > 1e-6:
        m = np.median(F)
        up = np.where((F[:-1] < m) & (F[1:] >= m))[0]
        i0, i1 = up[0], up[-1]
        sl = slice(i0, i1)
        nper = len(up) - 1
    else:
        sl = slice(0, len(F)); nper = 0
    a, f, d = A[sl].mean(), F[sl].mean(), D[sl].mean()
    return a, f, d, swing, F.max() / max(np.median(F), 1e-12), nper

for mu, sh, delta in [(1.0, None, 0.0), (1.0, None, 0.05), (2.0, 1.0, 0.0), (2.0, 1.0, 0.05), (3.0, 2.0, 0.02), (0.1, 1.0, 0.0)]:
    a, f, d, sw, pm, nper = run(mu, sh, delta)
    print(f"mu={mu} sh={sh} delta={delta}: <A>={a:.6f} <F>={f:.6f} <D>={d:.6f} residual={a-f-d:+.2e} swing={sw:.4f} peak/median={pm:.2f} periods={nper}")
