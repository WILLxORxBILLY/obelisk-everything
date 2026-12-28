"""R4: does the closed loop interior-field / outside-work meet the linked-pair criteria?

Agent-written (package p08). Run:
  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python r4_loop.py

A minimal ODE for ONE surface patch (all forms are candidates of this package, none adopted):
  x   : intensity of the outside pattern arriving at the patch (process X, outside)
  rho : supporting structure beneath the patch, in [0,1]; also the fraction sent back (S2 form)
        and, in this toy, the interior's stored budget there (process Y, inside)
  S   : an outside supply that X draws on (an independent gradient), replenished at rate P
  x'   = g S h(x) + phi*rho - (1-rho)*kappa*x - lam*x          h(x) = x^2/(1+x^2)
  rho' = eta*(1-rho)*kappa*x*c(rho) - (phi+eps)*rho            c(rho)=1 (plain) or (a0+rho)/(a0+1) (self-catalysing)
  S'   = P - g S h(x) - delta*S
Arriving kappa*x splits: rho*kappa*x sent back (stays outside), (1-rho)*kappa*x taken in; a fraction
eta of what is taken in is stored as structure. The interior sends out field phi*rho (drawn from its store).
Energy book: W = x + rho + S, W' = P - lam x - (1-eta c)(1-rho) kappa x - eps rho - delta S.
"""
import numpy as np
from scipy.integrate import solve_ivp

base = dict(g=1.0, kappa=2.0, lam=0.1, eta=0.8, phi=0.3, eps=0.05, P=2.0, delta=0.1, a0=0.1)


def rhs(t, y, p, mode, cut=None):
    x, rho, S = np.maximum(y, 0.0)
    rho = min(rho, 1.0)
    h = x * x / (1.0 + x * x)
    c = 1.0 if mode == "plain" else (p["a0"] + rho) / (p["a0"] + 1.0)
    field = p["phi"] * rho
    if cut == "no_field_to_X":       # Y's output does not reach X: nothing sent back, no field
        dx = p["g"] * S * h - p["kappa"] * x - p["lam"] * x
    else:
        dx = p["g"] * S * h + field - (1 - rho) * p["kappa"] * x - p["lam"] * x
    drho = p["eta"] * (1 - rho) * p["kappa"] * x * c - (p["phi"] + p["eps"]) * rho
    if cut == "no_work_to_Y":
        drho = -(p["phi"] + p["eps"]) * rho
    dS = p["P"] - p["g"] * S * h - p["delta"] * S
    return [dx, drho, dS]


def run(y0, p, mode, cut=None, T=4000.0):
    sol = solve_ivp(rhs, (0, T), y0, args=(p, mode, cut), rtol=1e-9, atol=1e-12, dense_output=True,
                    method="LSODA")
    return sol


def jac(y, p, mode, eps=1e-6):
    J = np.zeros((3, 3))
    f0 = np.array(rhs(0, y, p, mode))
    for j in range(3):
        yy = np.array(y, float); yy[j] += eps
        J[:, j] = (np.array(rhs(0, yy, p, mode)) - f0) / eps
    return J


def energy_rate(y, p, mode):
    x, rho, S = y
    c = 1.0 if mode == "plain" else (p["a0"] + rho) / (p["a0"] + 1.0)
    return p["P"] - p["lam"] * x - (1 - p["eta"] * c) * (1 - rho) * p["kappa"] * x - p["eps"] * rho - p["delta"] * S


for mode in ("plain", "self-catalysing"):
    p = dict(base)
    print(f"===== Y {mode} =====")
    live = run([3.0, 0.5, 5.0], p, mode).y[:, -1]
    ev = np.linalg.eigvals(jac(live, p, mode))
    print(f"[1] coupled, started lit: settles at x={live[0]:.4f} rho={live[1]:.4f} S={live[2]:.4f}; "
          f"Jacobian eigenvalues real parts max = {ev.real.max():.4f}")
    # energy book check at a random state
    y = np.array([0.7, 0.3, 1.2])
    d = np.array(rhs(0, y, p, mode))
    print(f"    energy book: sum of rates {d.sum():.6f} vs W' formula {energy_rate(y, p, mode):.6f}")
    dead = run([0.01, 0.0, p["P"] / p["delta"]], p, mode).y[:, -1]
    print(f"[2] coupled, started dark (tiny seed): x={dead[0]:.2e} rho={dead[1]:.2e} S={dead[2]:.3f}")
    # ignition threshold in x with rho=0, S at its dark value
    lo, hi = 0.0, 10.0
    for _ in range(40):
        mid = (lo + hi) / 2
        fin = run([mid, 0.0, p["P"] / p["delta"]], p, mode, T=1500).y[:, -1]
        if fin[0] > 0.1:
            hi = mid
        else:
            lo = mid
    print(f"    ignition seed needed (rho=0, S full): x0 ~ {hi:.4f}")
    # breach: knock structure down to 10%
    br = run([live[0], 0.1 * live[1], live[2]], p, mode).y[:, -1]
    print(f"[3] breach (rho -> 10% of target): returns to x={br[0]:.4f} rho={br[1]:.4f} S={br[2]:.4f}")
    # knock outside pattern down
    br2 = run([0.3 * live[0], live[1], live[2]], p, mode).y[:, -1]
    print(f"    knock x -> 30%: returns to x={br2[0]:.4f} rho={br2[1]:.4f}")
    # cut each coupling
    a = run(live, p, mode, cut="no_field_to_X").y[:, -1]
    b = run(live, p, mode, cut="no_work_to_Y").y[:, -1]
    print(f"[4] X without Y (no field, nothing sent back): x={a[0]:.3e}, S={a[2]:.3f}  ")
    print(f"    Y without X's work: rho={b[1]:.3e}, x={b[0]:.3e}")
    # closed loop: no outside supply
    p0 = dict(p); p0["P"] = 0.0
    sol = run(live, p0, mode, T=4000.0)
    W = sol.y.sum(0)
    print(f"[5] closed loop (P=0): end state x={sol.y[0,-1]:.2e} rho={sol.y[1,-1]:.2e} S={sol.y[2,-1]:.2e}; "
          f"W non-increasing = {np.all(np.diff(W) <= 1e-9)}")
    # Y limits X's drain on its own supply: draw per unit of x at the target vs with no sending back
    x_, r_, S_ = live
    draw = p["g"] * S_ * x_ ** 2 / (1 + x_ ** 2)
    need_alone = (p["kappa"] + p["lam"]) * x_
    print(f"[6] at target, X draws {draw:.4f} from S per unit time; to hold the same x with rho=0 and no field "
          f"it would need {need_alone:.4f} (ratio {need_alone/draw:.2f})")
    # X keeps Y from sealing: absorbed work at the target
    print(f"    taken in at target (1-rho) kappa x = {(1-r_)*p['kappa']*x_:.4f}; rho stays below 1: {r_:.4f}")
    # scan supply P: where does the lit target exist?
    rows = []
    for P in (0.2, 0.5, 1.0, 1.5, 2.0, 4.0, 8.0):
        pp = dict(p); pp["P"] = P
        f = run([3.0, 0.5, 5.0], pp, mode).y[:, -1]
        rows.append(f"P={P}: x={f[0]:.3f},rho={f[1]:.3f}")
    print("[7] lit target vs outside supply: " + "; ".join(rows))
