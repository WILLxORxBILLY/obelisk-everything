"""Statement S9: a quantity that never falls along the records' trunk, whatever the places' paces.

tracker #226.  Agent-written 2026-11-14.  Floats (numpy, scipy); tolerances are stated in each check.
Candidate mathematics about the records' trunk (record C-080), which is an instrument of the
records and not Will's theory; adopts nothing.

The law (as in records/runs/20261114-foundations-onslaught/trunk_model.py on the head's branch):
    A_k = sum_x a_x K_xk e_x                  amounts arriving at band k
    b_x = sum_k K_xk s_k A_k / feed_k + f_x   what comes back to place x (feed_k = sum_x a_x K_xk)
    de_x/dt = tau_x (gamma b_x/(1+b_x) - e_x)
    ds_k/dt = kappa (1 - s_k) A_k / area_k - lam s_k
and the quantity
    V = 1/2 sum_k s_k A_k^2/feed_k + sum_x a_x f_x e_x + sum_x a_x (e_x + gamma ln(1 - e_x/gamma))
        - sum_k (lam area_k/kappa)^2/(2 feed_k) (s_k/(1-s_k) + s_k + 2 ln(1 - s_k)).

Checks: (1) at random states, each coordinate's rate of change has the sign of the slope of V in
that coordinate (so dV/dt >= 0 for any positive paces); (2) along runs with paces a hundredfold
apart and changing in time, V never falls beyond integrator error and the run ends at rest;
(3) the slopes of V vanish together exactly at resting states; (4) three planted errors in V.

Run:  python -B check_landscape.py [path to the filed trunk_model.py, optional]
"""
import importlib.util
import sys

import numpy as np
from scipy.integrate import solve_ivp

from lattice import Tally


def setup(n, kind, rng=None):
    ii, jj = np.tril_indices(n)
    P = len(ii)
    tri = np.where(jj < ii, 1.0, 0.5)
    mid = (np.arange(n) + 0.5) / n
    a = tri * mid[ii] / n ** 2                       # the records' ring weights
    area = mid / n
    K = np.zeros((P, n))
    if kind == 'two':
        K[np.arange(P), ii] += 0.5
        K[np.arange(P), jj] += 0.5
    elif kind == 'band_even':                        # a conserving Shadow, even over the bands of the stretch
        for x in range(P):
            K[x, jj[x]:ii[x] + 1] = 1.0 / (ii[x] - jj[x] + 1)
    elif kind == 'random':                           # any table with non-negative entries and positive feeds
        K = rng.random((P, n)) * (rng.random((P, n)) < 0.6)
        K[np.arange(P), ii] += 0.1
    return dict(n=n, P=P, a=a, area=area, K=K, feed=K.T @ a)


def field(S, e, s, gamma, kappa, lam, tau, f=0.0):
    A = S['K'].T @ (S['a'] * e)
    b = S['K'] @ (s * A / S['feed']) + f
    return tau * (gamma * b / (1 + b) - e), kappa * (1 - s) * A / S['area'] - lam * s


def V(S, e, s, gamma, kappa, lam, f=0.0, error=None):
    A = S['K'].T @ (S['a'] * e)
    W = (1.0 if error == 'no_half' else 0.5) * np.sum(s * A ** 2 / S['feed'])
    cost = np.sum(S['a'] * (e + gamma * np.log1p(-e / gamma)))
    if error == 'cost_sign':
        cost = -cost
    H = np.sum((lam * S['area'] / kappa) ** 2 / (2 * S['feed']) * (s / (1 - s) + s + 2 * np.log1p(-s)))
    if error == 'store_sign':
        H = -H
    return W + cost - H + np.sum(S['a'] * f * e)


def slopes(S, e, s, gamma, kappa, lam, f, error=None, h=1e-6):
    ge = np.zeros_like(e)
    gs = np.zeros_like(s)
    for x in range(len(e)):
        d = np.zeros_like(e)
        d[x] = h
        ge[x] = (V(S, e + d, s, gamma, kappa, lam, f, error) - V(S, e - d, s, gamma, kappa, lam, f, error)) / (2 * h)
    for k in range(len(s)):
        d = np.zeros_like(s)
        d[k] = h
        gs[k] = (V(S, e, s + d, gamma, kappa, lam, f, error) - V(S, e, s - d, gamma, kappa, lam, f, error)) / (2 * h)
    return ge, gs


def pointwise(rng, error=None):
    """Smallest value of (slope of V in a coordinate) x (that coordinate's rate), relative to their sizes."""
    worst = 0.0
    count = 0
    for kind in ('two', 'band_even', 'random'):
        for n in (4, 8):
            S = setup(n, kind, rng)
            for trial in range(40):
                gamma = rng.uniform(0.5, 6)
                kappa = rng.uniform(0.2, 3)
                lam = rng.uniform(0.2, 3)
                e = rng.uniform(0.01, 0.99, S['P']) * gamma
                s = rng.uniform(0.01, 0.95, n)
                tau = 10 ** rng.uniform(-2, 2, S['P'])
                f = rng.uniform(0, 0.3, S['P']) * (trial % 2)
                de, ds = field(S, e, s, gamma, kappa, lam, tau, f)
                ge, gs = slopes(S, e, s, gamma, kappa, lam, f, error)
                prod = np.concatenate([ge * de, gs * ds])
                size = np.concatenate([np.abs(ge) * np.abs(de), np.abs(gs) * np.abs(ds)]) + 1e-12
                worst = min(worst, float(np.min(prod / size)))
                count += len(prod)
    return worst, count


def main():
    T = Tally("check_landscape")
    rng = np.random.default_rng(20261114)
    print("S9  a quantity that never falls, whatever the paces")
    worst, count = pointwise(rng)
    T.check(f"S9 pointwise: {count} products (slope of V in a coordinate) x (rate of that coordinate), none negative "
            f"(most negative, relative: {worst:.1e}; tolerance 1e-6)", worst > -1e-6)

    runs = 0
    falls = 0
    rests = 0
    lit = 0
    for kind in ('two', 'band_even'):
        for n in (6, 12):
            S = setup(n, kind)
            for trial, gamma in enumerate([2.0, 3.2, 3.2, 5.0, 8.0, 3.0]):
                kappa, lam = 1.0, 0.75
                e0 = rng.uniform(0.0, 0.9, S['P']) * gamma * rng.uniform(0.05, 1)
                s0 = rng.uniform(0.0, 0.9, n)
                base = 10 ** rng.uniform(-1, 1, S['P'])
                ph = rng.uniform(0, 6.28, S['P'])

                def rhs(t, y, S=S, gamma=gamma, base=base, ph=ph):
                    e, s = y[:S['P']], y[S['P']:]
                    tau = base * (1.5 + np.sin(0.7 * t + ph))        # positive, unequal, changing in time
                    de, ds = field(S, e, s, gamma, kappa, lam, tau)
                    return np.concatenate([de, ds])
                sol = solve_ivp(rhs, (0, 600), np.concatenate([e0, s0]), method='LSODA', rtol=1e-10, atol=1e-13,
                                t_eval=np.linspace(0, 600, 3001))
                vals = np.array([V(S, y[:S['P']], y[S['P']:], gamma, kappa, lam) for y in sol.y.T])
                dv = np.diff(vals)
                runs += 1
                if dv.min() < -1e-9 * max(1.0, np.abs(vals).max()):
                    falls += 1
                de, ds = field(S, sol.y[:S['P'], -1], sol.y[S['P']:, -1], gamma, kappa, lam, 1.0)
                if max(np.abs(de).max(), np.abs(ds).max()) < 1e-5:
                    rests += 1
                if np.sum(S['a'] * sol.y[:S['P'], -1]) > 1e-3:
                    lit += 1
    T.check(f"S9 runs: {runs} runs with paces a hundredfold apart and changing in time; V fell in {falls} "
            f"(tolerance 1e-9 relative); {rests} ended at rest (rate below 1e-5), {lit} of them lit", falls == 0 and rests == runs)

    # the slopes of V vanish together exactly at rest: at a lit resting state they are ~0; nudged off it they are not
    S = setup(8, 'band_even')
    gamma, kappa, lam = 5.0, 1.0, 0.75
    y0 = np.concatenate([np.full(S['P'], 0.8 * gamma), np.full(8, 0.5)])
    sol = solve_ivp(lambda t, y: np.concatenate(field(S, y[:S['P']], y[S['P']:], gamma, kappa, lam, 1.0)), (0, 4000), y0,
                    method='LSODA', rtol=1e-12, atol=1e-14)
    e, s = sol.y[:S['P'], -1], sol.y[S['P']:, -1]
    ge, gs = slopes(S, e, s, gamma, kappa, lam, 0.0)
    at_rest = max(np.abs(ge).max(), np.abs(gs).max())
    ge2, gs2 = slopes(S, e * 1.05, s, gamma, kappa, lam, 0.0)
    off_rest = max(np.abs(ge2).max(), np.abs(gs2).max())
    T.check(f"S9 at a lit resting state every slope of V is zero ({at_rest:.1e}); 5% off it they are not ({off_rest:.1e})",
            at_rest < 1e-7 and off_rest > 1e-4 and np.sum(S['a'] * e) > 0.1)

    for err in ('no_half', 'cost_sign', 'store_sign'):
        w, _ = pointwise(np.random.default_rng(1), err)
        T.planted(f"S9 with V altered ({err})", w > -1e-6)

    # optional cross-check of the law against the filed rebuild of the trunk
    if len(sys.argv) > 1:
        spec = importlib.util.spec_from_file_location("trunk_model", sys.argv[1])
        tm = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(tm)
        n = 8
        Tr = tm.Trunk(n, "two", 1.0, 0.75)
        S = setup(n, 'two')
        ok = np.allclose(Tr.K, S['K']) and np.allclose(Tr.a, S['a']) and np.allclose(Tr.area, S['area']) and np.allclose(Tr.feed, S['feed'])
        e = rng.uniform(0, 2, S['P'])
        A = Tr.amounts(e)
        s_rest = Tr.rest_share(A / Tr.area)
        b = S['K'] @ (s_rest * A / S['feed'])
        ok &= np.allclose(Tr.send_map(e, 3.0), 3.0 * b / (1 + b))
        T.check("cross-check: this script's table, weights and answer agree with the filed trunk_model.py (Two points, n=8)", ok)
    return 0 if T.summary() else 1


if __name__ == '__main__':
    sys.exit(main())
