"""Relaxation oscillation and excitability in one two-variable law (FitzHugh-Nagumo form).

fast:  dv/dt = v - v^3/3 - w + I      = -dG/dv  with  G(v; w, I) = v^4/12 - v^2/2 + (w - I) v
slow:  dw/dt = eps (v + a - b w)
For fixed w the fast law is a roll-downhill (gradient) law in v; the pair is not.
Checks for R10 and T7:
 (1) excitable regime (I small): the rest state is stable; a kick below threshold dies out,
     a kick above threshold makes one large excursion, then the system returns (refractory).
 (2) oscillatory regime (I larger): slow build, sudden jump, repeated: a relaxation oscillation.
 (3) the onset of oscillation as I rises (scan).
 (4) van der Pol x'' - mu (1 - x^2) x' + x = 0: period vs mu (compare (3 - 2 ln 2) mu, MEMORY).
 (5) a pure gradient flow has no pulse: G decreases along any run of dv/dt = -dG/dv with w fixed.
Standard parameters a=0.7, b=0.8, eps=0.08 (MEMORY: FitzHugh's choice).
"""
import numpy as np
from scipy.integrate import solve_ivp

a, b, eps = 0.7, 0.8, 0.08
def fhn(I):
    return lambda t, z: [z[0] - z[0]**3/3 - z[1] + I, eps*(z[0] + a - b*z[1])]

def rest(I):
    # solve v - v^3/3 - (v+a)/b + I = 0
    r = np.roots([-1/3, 0, 1 - 1/b, I - a/b]); r = r[np.abs(r.imag) < 1e-9].real
    v = r[0]; return v, (v + a)/b

I = 0.0
v0, w0 = rest(I)
print(f"(1) excitable, I={I}: rest v={v0:.4f} w={w0:.4f}")
for kick in [0.2, 0.4, 0.5, 0.6, 0.8, 1.2]:
    s = solve_ivp(fhn(I), [0, 200], [v0 + kick, w0], max_step=0.05, rtol=1e-9)
    print(f"    kick {kick:.2f}: peak v = {s.y[0].max():+.3f}   final v = {s.y[0][-1]:+.4f}")

print("(3) onset scan: amplitude of v after transients")
onset = None
for I in np.round(np.arange(0.0, 1.6, 0.05), 3):
    v0, w0 = rest(I)
    s = solve_ivp(fhn(I), [0, 600], [v0 + 0.01, w0], max_step=0.1, rtol=1e-8)
    v = s.y[0][s.t > 300]; amp = v.max() - v.min()
    if amp > 0.5 and onset is None: onset = I
    if abs(I*20 - round(I*20)) < 1e-9 and (round(I*20) % 4 == 0 or amp > 0.5 and onset == I):
        print(f"    I={I:.2f}: amplitude {amp:.3f}")
J = lambda I: np.array([[1 - rest(I)[0]**2, -1], [eps, -eps*b]])
for I in [0.30, 0.33, 0.34, 0.35]:
    print(f"    I={I:.2f}: rest-state eigenvalue real parts {np.round(np.linalg.eigvals(J(I)).real, 4)}")
print(f"    first scanned I with sustained oscillation: {onset}")

I = 0.5
s = solve_ivp(fhn(I), [0, 400], [rest(I)[0] + 0.01, rest(I)[1]], max_step=0.01, rtol=1e-9)
t, v = s.t[s.t > 200], s.y[0][s.t > 200]
up = t[1:][(v[:-1] < 0) & (v[1:] >= 0)]
dv = np.abs(np.gradient(v, t))
frac_fast = (dv > 0.5).mean()
print(f"(2) oscillatory, I={I}: period {np.diff(up).mean():.2f}; share of time with |dv/dt|>0.5: {frac_fast:.3f} (sudden jumps)")

print("(4) van der Pol period")
for mu in [1, 3, 10, 30]:
    f = lambda t, z: [z[1], mu*(1 - z[0]**2)*z[1] - z[0]]
    T = 40*mu + 100
    s = solve_ivp(f, [0, T], [2.0, 0.0], method="LSODA", max_step=0.01, rtol=1e-9, atol=1e-11)
    tt, x = s.t[s.t > T/2], s.y[0][s.t > T/2]
    up = tt[1:][(x[:-1] < 0) & (x[1:] >= 0)]
    print(f"    mu={mu:3d}: period {np.diff(up).mean():8.3f}   (3-2ln2)mu = {(3-2*np.log(2))*mu:8.3f}")

print("(5) gradient check: fast law alone (w fixed) from 5 starts, G never increases")
w, I = 0.2, 0.3
G = lambda v: v**4/12 - v**2/2 + (w - I)*v
ok = True
for v_start in [-2.5, -0.7, 0.0, 0.4, 2.5]:
    s = solve_ivp(lambda t, z: [z[0] - z[0]**3/3 - w + I], [0, 30], [v_start], max_step=0.01)
    g = G(s.y[0]); ok &= bool(np.all(np.diff(g) <= 1e-12))
    print(f"    start {v_start:+.1f} -> settles at v={s.y[0][-1]:+.4f}  G fell from {g[0]:+.4f} to {g[-1]:+.4f}")
print(f"    G monotone non-increasing in every run: {ok}")
