"""p07 local (single-patch) dynamics of supporting structure rho under absorbed work.

Surface rule (S2, candidate form): reflected = rho*I, absorbed W = (1-rho)*I.
Models (kappa = structure gained per unit absorbed work, lam = slow loss rate):
  M0  plain saturation, no loss : drho/dt = kappa*W
  M1  plain saturation, loss    : drho/dt = kappa*W - lam*rho
  C1  autocatalytic (seeded)    : drho/dt = kappa*(eps+rho)*W - lam*rho
  C2  hidden precursor (memory) : dq/dt = a*W - b*q ; drho/dt = kappa*(eps+q)*W - lam*rho
  H2  cooperative (Hill-2)      : drho/dt = kappa*(eps+rho^2)*W - lam*rho   (bistable window)
Every printed number below comes from this file.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> p07_local.py
"""
import numpy as np
from scipy.integrate import solve_ivp

np.set_printoptions(precision=6, suppress=True)
RT = dict(rtol=1e-10, atol=1e-12, method="LSODA")


def rhs_factory(model, I, kappa=1.0, lam=0.0, eps=0.0, a=1.0, b=0.0):
    def f(t, y):
        rho = y[0]
        Ival = I(t) if callable(I) else I
        W = (1.0 - rho) * Ival
        if model == "M":
            return [kappa * W - lam * rho]
        if model == "C1":
            return [kappa * (eps + rho) * W - lam * rho]
        if model == "H2":
            return [kappa * (eps + rho ** 2) * W - lam * rho]
        if model == "C2":
            q = y[1]
            return [kappa * (eps + q) * W - lam * rho, a * W - b * q]
        raise ValueError(model)
    return f


def run(model, y0, T, I, **kw):
    sol = solve_ivp(rhs_factory(model, I, **kw), (0, T), y0, dense_output=True, **RT)
    return sol


print("=== 1. M0 closed form check: 1-rho(t) = (1-rho0) exp(-kappa I t) ===")
for rho0 in [0.0, 0.3, 0.8]:
    s = run("M", [rho0], 5.0, 1.0)
    t = np.linspace(0, 5, 6)
    err = np.max(np.abs(s.sol(t)[0] - (1 - (1 - rho0) * np.exp(-t))))
    print(f"rho0={rho0}: max |numeric - closed form| = {err:.2e}")

print("\n=== 2. Total absorbed work to harden from rho0 to 1 (M0) equals (1-rho0)/kappa ===")
for kappa in [0.5, 2.0]:
    for rho0 in [0.0, 0.5]:
        f = rhs_factory("M", 1.3, kappa=kappa)
        def g(t, y):
            rho = y[0]
            return [f(t, [rho])[0], (1 - rho) * 1.3]
        s = solve_ivp(g, (0, 60 / kappa), [rho0, 0.0], **RT)
        print(f"kappa={kappa} rho0={rho0}: absorbed={s.y[1,-1]:.8f}  (1-rho0)/kappa={(1-rho0)/kappa:.8f}")

print("\n=== 3. M1 steady state rho*=kI/(kI+lam), relaxation rate kI+lam ===")
for I, lam in [(1.0, 0.2), (0.2, 0.2), (3.0, 1.0)]:
    rs = I / (I + lam)
    s = run("M", [0.0], 200, I, lam=lam)
    print(f"I={I} lam={lam}: numeric rho(200)={s.y[0,-1]:.8f}  rho*={rs:.8f}  "
          f"steady absorbed W*={(1-rs)*I:.6f} = lam*rho*/kappa={lam*rs:.6f}")

print("\n=== 4. Order and speed at equal flux: rates and times (M1, I=1, lam=0.1) ===")
for rho0 in [0.0, 0.2, 0.5, 0.8]:
    rate = 1.0 * (1 - rho0) - 0.1 * rho0
    print(f"rho0={rho0}: initial drho/dt = {rate:.4f}")
rhos = [0.0, 0.2, 0.5]
sols = [run("M", [r0], 10, 1.0, lam=0.1) for r0 in rhos]
tt = np.linspace(0, 10, 2001)
Y = np.array([s.sol(tt)[0] for s in sols])
print("orders preserved at all sample times:", bool(np.all(np.diff(Y, axis=0) > 0)))
print("gaps shrink monotonically:", bool(np.all(np.diff(Y[1] - Y[0]) < 0) and np.all(np.diff(Y[2] - Y[1]) < 0)))

print("\n=== 5. Constant-return demand: outside emits I=R/rho (M0, kappa=1, R=0.5) ===")
R = 0.5
def g5(t, y):
    rho = y[0]
    I = R / rho
    return [(1 - rho) * I, I - R, (1 - rho) * I]  # rho, extra emission, absorbed
for rho0, rho1 in [(0.1, 0.9), (0.3, 0.9), (0.5, 0.95)]:
    ev = lambda t, y: y[0] - rho1
    ev.terminal = True
    s = solve_ivp(g5, (0, 1e3), [rho0, 0, 0], events=ev, **RT)
    G = lambda x: -np.log(1 - x) - x
    print(f"{rho0}->{rho1}: time={s.t[-1]:.6f} formula={(G(rho1)-G(rho0))/R:.6f}; "
          f"extra emission={s.y[1,-1]:.6f} absorbed={s.y[2,-1]:.6f} delta rho/kappa={rho1-rho0:.6f}")

print("\n=== 6. Plain saturation vs autocatalysis: shape of rho(t) and rate-vs-state ===")
I = 1.0
for eps in [1e-1, 1e-2, 1e-4]:
    s = run("C1", [0.0], 60, I, eps=eps)
    tt = np.linspace(0, 60, 600001)
    r = s.sol(tt)[0]
    dr = np.gradient(r, tt)
    i_inf = np.argmax(dr)
    t50 = tt[np.argmax(r >= 0.5)]
    tform = np.log((0.5 + eps) / (eps * 0.5)) / (I * (1 + eps))  # from rho0=0 to 0.5
    print(f"C1 eps={eps:g}: inflection at t={tt[i_inf]:.3f} rho={r[i_inf]:.4f} "
          f"(theory (1-eps)/2={(1-eps)/2:.4f}); t(rho=0.5) numeric={t50:.4f} formula={tform:.4f}")
s = run("M", [0.0], 60, I)
r = s.sol(np.linspace(0, 60, 60001))[0]
print("M0: rho(t) concave from t=0 (max rate at t=0):",
      bool(np.all(np.diff(np.gradient(r)) <= 1e-12)))
grid = np.linspace(0, 1, 11)
print("rate per unit absorbed work, drho/dW, at rho=", grid)
print("  M0 :", np.full_like(grid, 1.0))
print("  C1 :", (0.01 + grid))
print("rate vs state at I=1: M0", (1 - grid))
print("                      C1", (0.01 + grid) * (1 - grid))

print("\n=== 7. Lag time (C1, rho0=0) to reach rho=0.5 vs eps and I: t = ln((0.5+eps)/(0.5 eps))/(kappa I (1+eps)) ===")
for I in [0.5, 1.0, 2.0]:
    row = []
    for eps in [1e-1, 1e-2, 1e-3]:
        s = run("C1", [0.0], 200, I, eps=eps)
        ev = lambda t, y: y[0] - 0.5
        ev.terminal = True
        s2 = solve_ivp(rhs_factory("C1", I, eps=eps), (0, 500), [0.0], events=ev, **RT)
        row.append(s2.t[-1])
    print(f"I={I}: t50 for eps=0.1,0.01,0.001 = {np.round(row,4)}")

print("\n=== 8. C1 with loss: single positive steady state (product of roots = -eps < 0) ===")
for I, lam, eps in [(1.0, 0.5, 0.01), (0.3, 0.5, 0.01), (1.0, 2.0, 0.01)]:
    k = 1.0
    coeffs = [-k * I, k * I * (1 - eps) - lam, k * I * eps]
    roots = np.roots(coeffs)
    pos = roots[(roots.real > 0) & (np.abs(roots.imag) < 1e-12)].real
    fp = lambda r: k * I * ((1 - r) - (eps + r)) - lam
    print(f"I={I} lam={lam} eps={eps}: positive roots={pos}, slope f'={[round(fp(x),5) for x in pos]}")
print("eps=0 limit: rho=0 is a steady state; rho*=1-lam/(kappa I) exists and is stable iff kappa I > lam")

print("\n=== 9. Hill-2 (H2) with loss: bistability and hysteresis in I ===")
k, lam, eps = 1.0, 1.0, 0.01
def ss(I):
    # f = k I (eps + r^2)(1-r) - lam r = kI(-r^3 + r^2 - eps r + eps) - lam r
    c = [-k * I, k * I, -k * I * eps - lam, k * I * eps]
    rr = np.roots(c)
    rr = np.sort(rr[(np.abs(rr.imag) < 1e-10) & (rr.real >= 0) & (rr.real <= 1)].real)
    return rr
Is = np.linspace(1.0, 8.0, 7001)
nss = np.array([len(ss(I)) for I in Is])
three = Is[nss == 3]
print(f"k={k} lam={lam} eps={eps}: three steady states for I in [{three.min():.4f}, {three.max():.4f}]")
for I in [3.0, 4.5, 6.0]:
    print(f"  I={I}: steady states {np.round(ss(I),5)}")
# sweep up and down
def settle(r0, I):
    s = solve_ivp(rhs_factory("H2", I, kappa=k, lam=lam, eps=eps), (0, 400), [r0], **RT)
    return s.y[0, -1]
r = 0.0; up = []
for I in np.linspace(1, 8, 29):
    r = settle(r, I); up.append((I, r))
dn = []
for I in np.linspace(8, 1, 29):
    r = settle(r, I); dn.append((I, r))
print("  sweep up  (I, rho):", [(round(a,2), round(b,3)) for a, b in up[::4]])
print("  sweep down(I, rho):", [(round(a,2), round(b,3)) for a, b in dn[::4]])

print("\n=== 10. C2 hidden precursor: priming (memory not carried by rho) ===")
k, eps, a, b, lam = 1.0, 0.01, 1.0, 0.2, 0.0
PULSE = 0.3
def t_to_half(y0, t0=0.0):
    ev = lambda t, y: y[0] - 0.5
    ev.terminal = True
    s = solve_ivp(rhs_factory("C2", 1.0, kappa=k, lam=lam, eps=eps, a=a, b=b),
                  (0, 2000), y0, events=ev, **RT)
    return s.t[-1]
sp = solve_ivp(rhs_factory("C2", 1.0, kappa=k, lam=lam, eps=eps, a=a, b=b), (0, PULSE), [0.0, 0.0], **RT)
rp, qp = sp.y[0, -1], sp.y[1, -1]
print(f"after a pulse of length {PULSE} at I=1: rho={rp:.5f}, precursor q={qp:.5f}")
print(f"unprimed patch (rho=0,q=0): time to rho=0.5 = {t_to_half([0.0, 0.0]):.4f}")
print(f"same-structure control (rho={rp:.5f}, q=0): time to rho=0.5 = {t_to_half([rp, 0.0]):.4f}")
for tau in [0.0, 2, 5, 10, 20, 40]:
    qtau = qp * np.exp(-b * tau)   # during the gap W=0 and lam=0: rho frozen, q decays
    print(f"primed patch, gap {tau:5}: rho={rp:.5f} q={qtau:.5f} -> time to rho=0.5 = {t_to_half([rp, qtau]):.4f}")
print("C1 (memoryless) control: response is a function of rho only, so equal rho gives equal time:")
ev = lambda t, y: y[0] - 0.5
ev.terminal = True
s = solve_ivp(rhs_factory("C1", 1.0, kappa=k, lam=0.0, eps=eps), (0, 2000), [rp], events=ev, **RT)
print(f"  C1 from rho={rp:.5f}: time to 0.5 = {s.t[-1]:.4f} for every gap")

print("\n=== 11. Confound: plain saturation with an outside that emits more as return grows ===")
# I = I0 + beta*rho (emission responds to return); local law is plain M0 (constant yield kappa=1)
I0, beta = 0.02, 2.0
def g11(t, y):
    rho, Wc = y
    I = I0 + beta * rho
    return [(1 - rho) * I, (1 - rho) * I]
s = solve_ivp(g11, (0, 40), [0.0, 0.0], dense_output=True, **RT)
tt = np.linspace(0, 40, 400001)
r, Wc = s.sol(tt)
dr = np.gradient(r, tt)
print(f"rho(t) has an inflection (sigmoid): max rate at t={tt[np.argmax(dr)]:.3f}, rho={r[np.argmax(dr)]:.4f}")
print(f"but structure per unit absorbed work rho/W_cum at t=5,10,20: "
      f"{[round(r[i]/Wc[i],6) for i in (50000,100000,200000)]} (constant = kappa = 1)")
