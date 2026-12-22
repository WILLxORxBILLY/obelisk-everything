"""Independent checker for p07 (written by the verifier, not the owner).

Different methods from the owner's scripts where possible:
 - own fixed-step RK4 (no scipy integrator) and closed forms for the single-patch laws;
 - H2 fold points from the closed-form condition 2 r^3 - r^2 + eps = 0 (derived in VERIFY.md);
 - H2 stall flux from the equal-area (Maxwell) condition on the reaction term;
 - front speeds from the growth rate of total structure (mass method), with an
   implicit-diffusion scheme (banded solve), not arrival-time fits with an explicit scheme;
 - two-cast walk by Monte Carlo and by exact path counting;
 - the confound shown to be algebraically identical to K1.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python v07_check.py
"""
import numpy as np
from math import comb, log, sqrt, pi, exp
from scipy.linalg import solve_banded
from scipy.optimize import brentq


def rk4(f, y0, T, n):
    y = np.array(y0, float); h = T / n; t = 0.0
    for _ in range(n):
        k1 = f(t, y); k2 = f(t + h/2, y + h/2*k1); k3 = f(t + h/2, y + h/2*k2); k4 = f(t + h, y + h*k3)
        y = y + h/6*(k1 + 2*k2 + 2*k3 + k4); t += h
    return y


def t_hit(f, y0, target, h=1e-4, tmax=500):
    y = np.array(y0, float); t = 0.0
    while y[0] < target and t < tmax:
        k1 = f(t, y); k2 = f(t + h/2, y + h/2*k1); k3 = f(t + h/2, y + h/2*k2); k4 = f(t + h, y + h*k3)
        yn = y + h/6*(k1 + 2*k2 + 2*k3 + k4)
        if yn[0] >= target:
            return t + h*(target - y[0])/(yn[0] - y[0])
        y = yn; t += h
    return np.nan


print("=== V1. M0 total absorbed work (RK4, augmented state) ===")
for kappa, rho0, I in [(0.5, 0.0, 1.3), (2.0, 0.5, 1.3), (1.0, 0.2, 50.0)]:
    f = lambda t, y: np.array([kappa*(1-y[0])*I, (1-y[0])*I])
    y = rk4(f, [rho0, 0.0], 40/(kappa*I), 40000)
    print(f"kappa={kappa} rho0={rho0} I={I}: absorbed={y[1]:.8f} (1-rho0)/kappa={(1-rho0)/kappa:.8f}")

print("\n=== V2. M1 rest state and W* ===")
for I, lam in [(1.0, 0.2), (0.2, 0.2), (3.0, 1.0)]:
    f = lambda t, y: np.array([(1-y[0])*I - lam*y[0]])
    y = rk4(f, [0.0], 200, 200000)
    rs = I/(I+lam)
    print(f"I={I} lam={lam}: rho(200)={y[0]:.8f} rho*={rs:.8f} W*={(1-rs)*I:.6f} lam rho*={lam*rs:.6f}")

print("\n=== V3. P07-4 caveat: under M1 a patch above rho* moves down ===")
I, lam = 1.0, 0.1
rs = I/(I+lam)
for r in [0.5, 0.95, 0.99]:
    print(f"rho={r}: drho/dt={(1-r)*I-lam*r:+.4f} (rho*={rs:.4f})")

print("\n=== V4. K1 closed-form time and inflection; K1 with lam=0 rest state ===")
for eps in [0.1, 0.01, 1e-4]:
    f = lambda t, y: np.array([(eps+y[0])*(1-y[0])])
    th = t_hit(f, [0.0], 0.5)
    print(f"eps={eps}: RK4 t50={th:.4f} formula={log((0.5+eps)/(0.5*eps))/(1+eps):.4f} inflection (1-eps)/2={(1-eps)/2}")
for I, lam, eps in [(1.0, 0.5, 0.01), (0.3, 0.5, 0.01), (1.0, 2.0, 0.01), (1.0, 0.0, 0.01)]:
    disc = (I*(1-eps)-lam)**2 + 4*I*I*eps
    r = ((I*(1-eps)-lam) + sqrt(disc))/(2*I)
    print(f"I={I} lam={lam}: positive root {r:.6f}")

print("\n=== V5. H2 fold points from 2r^3 - r^2 + eps = 0, and Maxwell stall flux ===")
k, lam, eps = 1.0, 1.0, 0.01
roots = np.sort(np.roots([2, -1, 0, eps]).real)
Ifold = lambda r: lam*r/(k*(eps+r*r)*(1-r))
rr = [x for x in roots if 0 < x < 1]
print("cubic roots in (0,1):", np.round(rr, 6), "-> fold fluxes", [round(Ifold(x), 4) for x in rr])
print("bistability requires eps < 1/27 =", round(1/27, 5))
H2K, H2LAM, H2EPS = 1.0, 1.0, 0.01   # fixed H2 parameters (immune to later loop variables)
def fH2(r, I):
    return H2K*I*(H2EPS + r*r)*(1-r) - H2LAM*r
def ss(I):
    c = np.roots([-H2K*I, H2K*I, -H2K*I*H2EPS - H2LAM, H2K*I*H2EPS])
    return np.sort(c[(abs(c.imag) < 1e-10) & (c.real >= 0) & (c.real <= 1)].real)
def maxwell(I):
    s = ss(I)
    a, b = s[0], s[-1]
    x = np.linspace(a, b, 20001)
    return np.trapezoid(fH2(x, I), x)
lo, hi = Ifold(rr[0]) + 1e-6, Ifold(rr[1]) - 1e-6
lo, hi = min(lo, hi), max(lo, hi)
Istall = brentq(maxwell, lo + 1e-4, hi - 1e-4)
print(f"equal-area stall flux I_stall = {Istall:.4f}; integral at I=4.0: {maxwell(4.0):+.5f}, at 4.5: {maxwell(4.5):+.5f}")


def front(law, D=1.0, I=1.0, lam=0.0, eps=0.0, L=300.0, dx=0.25, dt=0.01, T=100.0, seed_len=2.5,
          t_meas=(40.0, 90.0), gap_at=None, hard_init_len=None):
    n = int(L/dx); x = np.arange(n)*dx
    rho = np.zeros(n)
    if law == "H2":
        s = ss(I); rho[:] = s[0]; rho[x < (hard_init_len or seed_len)] = s[-1]
    else:
        rho[x < seed_len] = 0.99
    # implicit diffusion matrix (zero-flux ends), optional cut bond
    r = D*dt/dx**2
    lower = np.full(n, -r); upper = np.full(n, -r); diag = np.full(n, 1 + 2*r)
    diag[0] = diag[-1] = 1 + r
    if gap_at is not None:
        g = gap_at
        upper[g+1] = 0.0; lower[g] = 0.0; diag[g] -= r; diag[g+1] -= r
    ab = np.zeros((3, n)); ab[0, 1:] = upper[1:]; ab[1] = diag; ab[2, :-1] = lower[:-1]
    masses = {}
    t = 0.0
    for st in range(int(T/dt)):
        W = (1 - rho)*I
        if law == "M1":
            R = W - lam*rho
        elif law == "F":
            R = (eps + rho)*W - lam*rho
        else:
            R = (eps + rho**2)*W - lam*rho
        rho = solve_banded((1, 1), ab, rho + dt*R)
        t = (st+1)*dt
        for tm in t_meas:
            if abs(t - tm) < dt/2:
                masses[tm] = rho.sum()*dx
    return x, rho, masses


print("\n=== V6. Fisher (K1, eps=0) front speed by the mass method, implicit diffusion ===")
for D, I, lam in [(1.0, 1.0, 0.0), (0.25, 1.0, 0.0), (1.0, 0.25, 0.0), (1.0, 1.0, 0.5)]:
    x, rho, m = front("F", D=D, I=I, lam=lam, T=150.0, t_meas=(80.0, 140.0), L=400.0)
    hard = 1 - lam/I
    c = (m[140.0] - m[80.0])/(60.0*hard)
    print(f"D={D} I={I} lam={lam}: speed {c:.4f}, 2 sqrt(D(kI-lam)) {2*sqrt(D*(I-lam)):.4f}")

print("\n=== V7. H2 front: speed sign around the stall flux ===")
for I in [3.9, 4.0, 4.1, 4.5, 5.0, 5.5]:
    s = ss(I)
    x, rho, m = front("H2", I=I, lam=1.0, eps=0.01, T=120.0, t_meas=(40.0, 110.0), L=200.0, hard_init_len=50.0)
    s = ss(I)
    c = (m[110.0] - m[40.0])/(70.0*(s[-1] - s[0]))
    print(f"I={I}: rest states {np.round(s,4)}; front speed (mass method) {c:+.4f}")

print("\n=== V8. gap test with the implicit solver ===")
for law in ["F", "M1"]:
    x, rho, m = front(law, T=120.0, L=200.0, gap_at=int(100/0.25), t_meas=())
    print(f"{law}: rho just left of cut {rho[int(99/0.25)]:.3f}, right of cut {rho[int(101/0.25)]:.3e}, at x=150 {rho[int(150/0.25)]:.3e}")

print("\n=== V9. seeded K1 arrival far away equals isolated lag ===")
for eps in [1e-2, 1e-4]:
    lag = log((0.5+eps)/(0.5*eps))/(1+eps)
    f = lambda t, y: np.array([(eps+y[0])*(1-y[0])])
    print(f"eps={eps}: isolated lag formula {lag:.3f}, RK4 {t_hit(f,[0.0],0.5):.3f}, front reach c*lag {2*lag:.1f}")

print("\n=== V10. two-cast walk: exact counting and Monte Carlo (a=0.1) ===")
a = 0.1
def exact(n):
    # probability of ending with k down-steps: sum over first direction and number of runs
    p = np.zeros(n+1)
    for first in (0, 1):  # 0 down, 1 across
        for runs in range(1, n+1):
            # runs alternate starting with 'first'; nd = number of down runs
            nd = (runs + 1)//2 if first == 0 else runs//2
            na = runs - nd
            pr = 0.5 * a**(runs-1) * (1-a)**(n-runs)
            for kd in range(n+1):
                ka = n - kd
                cd = comb(kd-1, nd-1) if nd > 0 and kd >= nd else (1 if nd == 0 and kd == 0 else 0)
                ca = comb(ka-1, na-1) if na > 0 and ka >= na else (1 if na == 0 and ka == 0 else 0)
                p[kd] += pr*cd*ca
    return p
rng = np.random.default_rng(7)
for n in [4, 16, 64]:
    p = exact(n)
    M = 400000
    d = rng.integers(0, 2, M); kd = (d == 0).astype(int)
    for _ in range(n-1):
        sw = rng.random(M) < a
        d = np.where(sw, 1-d, d); kd += (d == 0)
    mc = np.bincount(kd, minlength=n+1)/M
    k = np.arange(n+1); mid = (k >= n/4) & (k <= 3*n/4)
    print(f"n={n}: exact cast {p[0]+p[-1]:.4f} MC {mc[0]+mc[-1]:.4f}; middle half exact {p[mid].sum():.4f} MC {mc[mid].sum():.4f}; "
          f"sum {p.sum():.6f}; centre 1/share/sqrt(n) {1/p[n//2]/sqrt(n):.3f} (limit {sqrt(2*pi*(1-a)/(4*a)):.3f})")

print("\n=== V11. confound is exactly K1: (1-r)(I0+beta r) = beta (1-r)(I0/beta + r) ===")
I0, beta = 0.02, 2.0
f1 = lambda t, y: np.array([(1-y[0])*(I0+beta*y[0])])
f2 = lambda t, y: np.array([beta*(I0/beta + y[0])*(1-y[0])])
print("max diff of rho(t) on [0,20]:", max(abs(rk4(f1, [0], T, 4000)[0]-rk4(f2, [0], T, 4000)[0]) for T in [1, 3, 5, 10, 20]))
print("K1 inflection (1-eps)/2 with eps=I0/beta:", (1 - I0/beta)/2)

print("\n=== V12. constant-return demand, RK4 ===")
R = 0.5
G = lambda x: -log(1-x) - x
for r0, r1 in [(0.1, 0.9), (0.5, 0.95)]:
    f = lambda t, y: np.array([(1-y[0])*R/y[0], R/y[0]-R])
    th = t_hit(f, [r0, 0.0], r1)
    print(f"{r0}->{r1}: t {th:.6f} formula {(G(r1)-G(r0))/R:.6f}")

print("\n=== V13. K2 priming, RK4 ===")
eps, aa, b = 0.01, 1.0, 0.2
fK2 = lambda t, y: np.array([(eps+y[1])*(1-y[0]), aa*(1-y[0]) - b*y[1]])
yp = rk4(fK2, [0.0, 0.0], 0.3, 3000)
print(f"after pulse: rho={yp[0]:.5f} q={yp[1]:.5f}; unprimed t50 {t_hit(fK2,[0,0],0.5):.4f}; control {t_hit(fK2,[yp[0],0],0.5):.4f}")
for tau in [0, 5, 20]:
    print(f"gap {tau}: t50 {t_hit(fK2,[yp[0], yp[1]*exp(-b*tau)],0.5):.4f}")

print("\n=== V14. geometry: area per unit height, pseudo-front speed, mirror ===")
h = np.linspace(0, 0.99, 5)
dh = 1e-6
for hh in [0.0, 0.5, 0.9]:
    # numerical slant length of r=1-h between hh and hh+dh times circumference
    sl = sqrt((dh)**2 + (dh)**2)
    print(f"h={hh}: area/height {2*pi*(1-hh)*sl/dh:.4f} vs 2 pi sqrt2 (1-h) {2*pi*sqrt(2)*(1-hh):.4f}")
print("pseudo-front speed kappa c0/(sqrt2 ln2) =", round(1/(sqrt(2)*log(2)), 4))
n = np.array([1, 1])/sqrt(2)
for v in [np.array([0, -1]), np.array([-1, 0])]:
    print("reflect", v, "->", v - 2*np.dot(v, n)*n)
