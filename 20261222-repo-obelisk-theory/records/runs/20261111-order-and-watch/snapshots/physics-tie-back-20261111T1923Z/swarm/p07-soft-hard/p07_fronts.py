"""p07: does hardening spread along the surface as a front?

Lattice of patches along a line on the surface (spacing dx), lateral coupling of structure
D * discrete Laplacian (structure seeps to neighbours), uniform arriving flux I, kappa = 1.
Local laws: M1 plain (kappa (1-rho) I - lam rho), F Fisher (C1 with eps: kappa (eps+rho)(1-rho) I - lam rho),
H2 cooperative bistable (kappa (eps + rho^2)(1-rho) I - lam rho).
Initial state: a hardened seed (rho=0.99) on the first 10 cells, soft (rho=0) elsewhere.
Measured: arrival time of rho=0.5 at each cell; front speed from a linear fit.
Second part: axisymmetric Fisher front on the cone surface, slant coordinate s = sqrt2 (1-h)
(apex at s=0), Laplacian (1/s) d/ds (s d rho/ds), climbing toward A vs descending.
Third part: gap test (one bond cut).
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> p07_fronts.py
"""
import numpy as np


def simulate(law, L=400, dx=0.5, D=1.0, I=1.0, lam=0.0, eps=0.0, T=200.0, dt=0.02, gap=None,
             seed_cells=10, I_profile=None, thr=0.5):
    n = int(L / dx)
    rho = np.zeros(n)
    rho[:seed_cells] = 0.99
    arrival = np.full(n, np.nan)
    Iv = np.full(n, I) if I_profile is None else I_profile(np.arange(n) * dx)
    steps = int(T / dt)
    for st in range(steps):
        lap = np.zeros(n)
        flux = (rho[1:] - rho[:-1]) / dx ** 2   # bond i: between i and i+1
        if gap is not None:
            flux[gap] = 0.0
        lap[:-1] += flux
        lap[1:] -= flux
        W = (1 - rho) * Iv
        if law == "M1":
            react = W - lam * rho
        elif law == "F":
            react = (eps + rho) * W - lam * rho
        elif law == "H2":
            react = (eps + rho ** 2) * W - lam * rho
        rho = rho + dt * (D * lap + react)
        newly = np.isnan(arrival) & (rho >= thr)
        arrival[newly] = (st + 1) * dt
    x = np.arange(n) * dx
    return x, arrival, rho


def speed(x, arr, lo=50, hi=150):
    m = (x >= lo) & (x <= hi) & ~np.isnan(arr)
    if m.sum() < 5:
        return np.nan, np.nan
    p = np.polyfit(arr[m], x[m], 1)
    resid = x[m] - np.polyval(p, arr[m])
    return p[0], np.max(np.abs(resid))


print("=== A. plain saturation (M1): arrival times are flat, no front ===")
for lam in [0.0, 0.2]:
    x, arr, _ = simulate("M1", lam=lam, T=20)
    print(f"lam={lam}: arrival of rho=0.5 at x=20,50,100,150: {[round(arr[int(v/0.5)],3) for v in (20,50,100,150)]}; "
          f"isolated-patch formula -ln(1-0.5/rho*)/(kI+lam) = {-np.log(1-0.5*(1+lam))/(1+lam):.4f}")

print("\n=== B. Fisher (C1, eps=0): front with speed 2 sqrt(D (kappa I - lam)) ===")
for D, I, lam in [(1.0, 1.0, 0.0), (0.25, 1.0, 0.0), (1.0, 0.25, 0.0), (1.0, 1.0, 0.5)]:
    x, arr, _ = simulate("F", D=D, I=I, lam=lam, T=260, dt=0.01, dx=0.25, L=300, thr=0.5*(1-lam/I))
    c, res = speed(x, arr, 60, 200)
    print(f"D={D} I={I} lam={lam}: measured speed {c:.4f}; 2 sqrt(D (kI-lam)) = {2*np.sqrt(D*(I-lam)):.4f}; "
          f"linear-fit max residual {res:.3f}")
x, arr, _ = simulate("F", D=1.0, I=0.4, lam=0.5, T=150, dt=0.01, dx=0.25, L=100)
print(f"kI<lam (I=0.4, lam=0.5): cells reached by rho=0.5 beyond the seed: {int(np.sum(~np.isnan(arr[12:])))}")

print("\n=== C. seeded Fisher (eps>0): front only near the seed, spontaneous hardening far away ===")
for eps in [1e-2, 1e-4, 1e-8]:
    x, arr, _ = simulate("F", D=1.0, I=1.0, eps=eps, T=60, dt=0.01, dx=0.25, L=200)
    tlag = np.log((0.5 + eps) / (0.5 * eps)) / (1 + eps)
    reach = 2.0 * tlag   # front distance travelled by the lag time
    print(f"eps={eps:g}: arrival at x=5,10,20,40,80: {[round(arr[int(v/0.25)],2) for v in (5,10,20,40,80)]}; "
          f"isolated-patch lag {tlag:.2f}; predicted front reach before far patches harden by themselves ~ c*tlag = {reach:.1f}")

print("\n=== D. bistable (H2): a pushed front, sign of speed set by I ===")
for I in [4.0, 4.5, 5.0, 5.5]:
    x, arr, rho = simulate("H2", D=1.0, I=I, lam=1.0, eps=0.01, T=150, dt=0.01, dx=0.25, L=150, seed_cells=40)
    c, res = speed(x, arr, 15, 80)
    adv = "no advance past x=15 (front stalls or retreats)" if np.isnan(c) else f"front speed {c:.4f}"
    print(f"I={I}: {adv}; final rho at x=100: {rho[int(100/0.25)]:.3f}")

print("\n=== E. gap test: cut one bond at x=100 ===")
for law, kw in [("F", dict(eps=0.0)), ("M1", dict())]:
    x, arr, rho = simulate(law, D=1.0, I=1.0, T=120, dt=0.01, dx=0.25, L=200, gap=int(100/0.25), **kw)
    print(f"{law}: arrival at x=99 {arr[int(99/0.25)]}, at x=101 {arr[int(101/0.25)]}; final rho at x=150 {rho[int(150/0.25)]:.3f}")

print("\n=== F. Fisher front along a meridian on the cone (axisymmetric), s = sqrt2 (1-h) ===")
def cone_front(direction, D=1e-4, I=1.0, n=400, T=40.0, dt=0.002, Iprof=None):
    s = (np.arange(n) + 0.5) * (np.sqrt(2) / n)
    ds = s[1] - s[0]
    rho = np.zeros(n)
    if direction == "up":   # seed at the base (large s), climb toward A
        rho[-10:] = 0.99
    else:
        rho[:10] = 0.99
    Iv = np.full(n, I) if Iprof is None else Iprof(s)
    arr = np.full(n, np.nan)
    sh = s + ds / 2                       # bond positions
    for st in range(int(T / dt)):
        fl = sh[:-1] * (rho[1:] - rho[:-1]) / ds
        div = np.zeros(n)
        div[:-1] += fl
        div[1:] -= fl
        lap = div / (s * ds)
        rho = rho + dt * (D * lap + rho * (1 - rho) * Iv)
        newly = np.isnan(arr) & (rho >= 0.5)
        arr[newly] = (st + 1) * dt
    return s, arr
for direction in ["up", "down"]:
    s, arr = cone_front(direction)
    m = ~np.isnan(arr) & (s > 0.3) & (s < 1.1)
    p = np.polyfit(arr[m], s[m], 1)
    print(f"uniform I, front {direction:4s}: speed along the surface |ds/dt| = {abs(p[0]):.5f}; "
          f"flat-line value 2 sqrt(D kI) = {2*np.sqrt(1e-4):.5f}")
# angular-uniform lighting: I proportional to 1/(1-h) = sqrt2/s (equal to 1 at the base), domain cut at s=0.1
def cone_front2(Iprof, D=1e-4, n=400, T=30.0, dt=0.002, s0=0.1, floor=0.0):
    s = s0 + (np.arange(n) + 0.5) * ((np.sqrt(2) - s0) / n)
    ds = s[1] - s[0]
    rho = np.full(n, floor); rho[-10:] = 0.99
    Iv = Iprof(s); arr = np.full(n, np.nan); sh = s + ds / 2
    for st in range(int(T / dt)):
        fl = sh[:-1] * (rho[1:] - rho[:-1]) / ds
        div = np.zeros(n); div[:-1] += fl; div[1:] -= fl
        rho = rho + dt * (D * div / (s * ds) + rho * (1 - rho) * Iv)
        newly = np.isnan(arr) & (rho >= 0.5); arr[newly] = (st + 1) * dt
    return s, arr
for floor in [0.0, 1e-12]:
    s, arr = cone_front2(lambda s: np.sqrt(2) / s, floor=floor)
    out = []
    for sv in [1.3, 1.1, 0.9, 0.7, 0.5, 0.3, 0.15]:
        i = np.argmin(np.abs(s - sv)); out.append((sv, round(1 - sv/np.sqrt(2), 3), None if np.isnan(arr[i]) else round(arr[i], 3)))
    print(f"I ~ 1/(1-h), front climbing from the base, initial soft level {floor:g}: (s, h, arrival) = {out}")
    print(f"   local Fisher speed 2 sqrt(D kI(h)) at h=0.08,0.65: {2*np.sqrt(1e-4*np.sqrt(2)/1.3):.4f}, {2*np.sqrt(1e-4*np.sqrt(2)/0.5):.4f}")
