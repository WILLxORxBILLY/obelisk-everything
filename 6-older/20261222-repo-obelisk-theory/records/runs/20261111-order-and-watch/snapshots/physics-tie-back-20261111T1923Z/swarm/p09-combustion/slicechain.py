"""p09 slicechain: the cone as a chain of horizontal slices (area pi(1-h)^2), heat conducted along the axis,
lost through each slice's surface at the slice rate lam(h) (Bessel, transverse.py).

  du/dt = D (1/A) d/dh (A du/dh) + Q k sigma chi - lam(h) u,   A = (1-h)^2
        = D u_hh - [2D/(1-h)] u_h + Q k sigma chi - lam(h) u
The term -[2D/(1-h)] u_h is the narrowing: heat is carried toward A at speed 2D/(1-h) (agent-derived, RESULT.md).
Compares the reach of a burn lit at the base with the 2D cone runs (reach_scan outputs).
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> slicechain.py
"""
import numpy as np
from transverse import lam_slice, h_quench


def chain(D, k, Lam, beta, n=1000, T=None, hign=0.1, qcut=None, focus=True):
    dh = 1.0 / n
    h = (np.arange(n) + 0.5) * dh
    hf = np.arange(1, n) * dh                     # interior faces
    Af = (1 - hf) ** 2 if focus else np.ones_like(hf)
    Ac = (1 - h) ** 2 if focus else np.ones_like(h)
    lam = np.array([lam_slice(1 - x, D, beta) for x in h])
    Q = Lam * (np.ones(n) if qcut is None else (h < qcut))
    u = np.zeros(n); sig = np.ones(n)
    lit = h < hign
    u[lit] = Lam; sig[lit] = 0
    dt = 0.2 * dh * dh / D
    dt = min(dt, 0.2 / lam.max())
    if T is None:
        T = 1.6 / np.sqrt(D * k * (Lam - 1)) + 30.0 / k
    for _ in range(int(T / dt)):
        flux = D * Af * (u[:-1] - u[1:]) / dh      # upward flux through face
        div = np.zeros(n)
        div[:-1] += flux
        div[1:] -= flux
        rate = k * sig * lit
        u = u + dt * (-div / (Ac * dh) + Q * rate - lam * u)
        sig = sig - dt * rate
        lit |= u >= 1.0
    return (h[lit].max() + 0.5 * dh) if lit.any() else 0.0


if __name__ == "__main__":
    print("D | beta | local h_q | chain reach (with narrowing) | chain reach (no narrowing, A=1) | 2D reach (reach_scan_100.out)")
    twoD = {(0.01, 0.0707): 0.990, (0.01, 0.15): 0.930, (0.01, 0.3): 0.860, (0.01, 0.6): 0.830, (0.01, 1.2): 0.820,
            (0.01, 2.4): 0.810, (0.1, 0.0707): 0.990, (0.1, 0.15): 0.990, (0.1, 0.3): 0.920, (0.1, 0.6): 0.460,
            (0.1, 1.2): 0.360, (0.1, 2.4): 0.320}
    for (D, beta), r2 in twoD.items():
        hq = h_quench(D, 1.0, 4.0, beta)
        a = chain(D, 1.0, 4.0, beta, n=500)
        b = chain(D, 1.0, 4.0, beta, n=500, focus=False)
        print(f"{D} | {beta} | {hq if hq is None else round(hq,3)} | {a:.3f} | {b:.3f} | {r2:.3f}")
