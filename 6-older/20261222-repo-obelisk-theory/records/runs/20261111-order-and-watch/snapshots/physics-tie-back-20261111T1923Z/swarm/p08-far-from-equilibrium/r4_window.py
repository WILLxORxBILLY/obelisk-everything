"""R4: in which range of the outside supply P is the pair mutually necessary?
X alone = rho held at 0 (no field, nothing sent back): does X have a lit state of its own?
Coupled = full model of r4_loop.py. Agent-written (package p08).
Run: PYTHONDONTWRITEBYTECODE=1 <venv python> r4_window.py"""
import numpy as np, io, contextlib, runpy
from scipy.optimize import brentq
with contextlib.redirect_stdout(io.StringIO()):
    g = runpy.run_path("r4_loop.py")
base, run = g["base"], g["run"]

def x_alone_fixed(p):
    # rho = 0: S = P/(h+delta), x' = g S h - (kappa+lam) x = 0  (g=1 assumed in base)
    f = lambda x: p["g"] * p["P"] * (x*x/(1+x*x)) / ((x*x/(1+x*x)) + p["delta"]) - (p["kappa"]+p["lam"]) * x
    xs = np.linspace(1e-4, 50, 200001); v = f(xs)
    roots = [brentq(f, xs[i], xs[i+1]) for i in range(len(xs)-1) if v[i]*v[i+1] < 0]
    return roots

def alone_stable(p, x):
    h = x*x/(1+x*x); S = p["P"]/(h+p["delta"])
    hp = 2*x/(1+x*x)**2
    J = np.array([[p["g"]*S*hp - (p["kappa"]+p["lam"]), p["g"]*h],
                  [-p["g"]*S*hp, -p["g"]*h - p["delta"]]])
    return np.linalg.eigvals(J).real.max()

for P in (0.1, 0.2, 0.3, 0.4, 0.5, 0.75, 1.0, 1.5, 2.0, 3.0):
    p = dict(base); p["P"] = P
    roots = x_alone_fixed(p)
    st = [(round(r,3), round(alone_stable(p, r),3)) for r in roots]
    lit_alone = any(e < 0 for _, e in st)
    fin = run([3.0, 0.5, 5.0], p, "plain").y[:, -1]
    print(f"P={P:4.2f}: X alone fixed points (x, max real eig) = {st or 'none'}; X alone can stay lit: {lit_alone}; "
          f"coupled lit: x={fin[0]:.3f}, rho={fin[1]:.3f}")

# does X alone at P=2 (unstable lit fixed point) carry a lasting oscillation?
p = dict(base); p["P"] = 2.0
x0 = 0.744; h = x0*x0/(1+x0*x0); S0 = p["P"]/(h+p["delta"])
sol = run([x0*1.01, 0.0, S0], p, "plain", cut="no_field_to_X", T=3000.0)
tt = np.linspace(2000, 3000, 2001); xx = sol.sol(tt)[0]
print(f"X alone, P=2, started beside its lit point: late x in [{xx.min():.3e}, {xx.max():.3e}]")
