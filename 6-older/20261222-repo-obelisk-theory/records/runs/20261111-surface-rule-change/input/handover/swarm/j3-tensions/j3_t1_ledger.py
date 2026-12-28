"""j3-tensions: T1 (build against burn) as one energy ledger.

p09's lumped patch (model C) written in energy units so that it is p01's patch ledger:
    stored energy  S = Q sigma           (structure, behind the barrier)
    mobile energy  u (above background u_a)
    taken in       A = Q b               (work taken in at the surface, p01's A_s)
    release        Q sigma w(u)          (barrier-gated, smooth barrier w(u) = kappa exp(B (1/u_a - 1/u)))
    outflux        F = lam (u - u_a)     (leaves through the surface: p01's Phi_s)
    dissipation    D = delta S           (structure lost inside, leaves the books: p01's D_s)
    dS/dt = A - Q sigma w(u) - delta S,  du/dt = Q sigma w(u) - lam (u - u_a)
Claim (proved in RESULT.md): over any periodic orbit or equilibrium, <F> = <A> - <D>.
Build law: hardening, b = mu * s_h / (s_h + sigma) (taken in = (1 - rho) * arriving, rho = sigma/(sigma + s_h)).
Parameters chosen so that the constant-build equilibrium has positive trace (p09 C2), i.e. a cycle.

Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python j3_t1_ledger.py
"""
import numpy as np
from scipy.integrate import solve_ivp

Q, B, ua, kappa, lam = 1.0, 5.0, 1.0, 0.01, 1.0


def w(u):
    return kappa * np.exp(B * (1 / ua - 1 / max(u, 1e-9)))


def run(mu, sh, delta, T=4000.0):
    def f(t, y):
        sig, u = y
        b = mu * sh / (sh + sig) if sh is not None else mu
        rel = sig * w(u)
        return [b - rel - delta * sig, Q * rel - lam * (u - ua)]
    sol = solve_ivp(f, (0, T), [0.5, ua], method="LSODA", rtol=1e-10, atol=1e-12, dense_output=True)
    t = np.linspace(T / 2, T, 400001)
    sig, u = sol.sol(t)
    b = mu * sh / (sh + sig) if sh is not None else mu * np.ones_like(sig)
    A = Q * b
    F = lam * (u - ua)
    D = delta * Q * sig
    swing = F.max() - F.min()
    return A.mean(), F.mean(), D.mean(), swing, F.max(), np.median(F)


print("  mu    s_h    delta |  <A> taken in   <F> outflux   <D> dissipated   <A>-<F>-<D> | outflux min..max swing, peak/median")
for mu, sh, delta in [(1.0, None, 0.0), (1.0, None, 0.05), (2.0, 1.0, 0.0), (2.0, 1.0, 0.05), (3.0, 2.0, 0.02), (0.1, 1.0, 0.0)]:
    A, F, D, sw, pk, med = run(mu, sh, delta)
    print(f"  {mu:4.1f}  {str(sh):5s}  {delta:5.2f} |  {A:12.6f}  {F:12.6f}  {D:14.6f}  {A - F - D:+.2e} | swing {sw:9.4f}, {pk / max(med, 1e-12):9.2f}")
print("(<A>-<F>-<D> is zero up to the averaging window's edge effect; a large swing with peak/median >> 1 is"
      " slow build and sudden release; small swing is a maintained steady state)")
