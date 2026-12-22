"""The models of ../PREREGISTRATION.md sections 3-6: likelihood, analytic gradient, fitting, partial pooling, forecasting
by simulation, scoring, the spectral radius, and the decision rule. Agent-written 2026-11-09.
Nothing runs a fit without Gate B in PIPELINE.md, and nothing touches the sealed movements' test period without Gate C.
Run from spatial/: /Users/wrm/Developer/boyd-jeff/.venv/bin/python -I -B ml_pipeline/04_model.py --check
"""
import json
import sys
from pathlib import Path

import numpy as np
import pandas as pd
from scipy import optimize, special

HERE = Path(__file__).resolve().parent
T = HERE / 'tables'
DEV = ['blm', 'gun', 'abortion', 'immigration', 'israel_palestine']
SEALED = ['climate', 'labour', 'lgbtq', 'anti_asian', 'womens_rights']
TRAIN = ('2018-01-01', '2021-12-27')
TEST_ORIGINS = ('2022-01-03', '2024-09-30')
H = 12
PHASE2 = pd.Timestamp('2021-01-04')
LAW = ['beta', 'kappa', 'log_phi', 'rho', 'logit_xi', 'log_lam0', 'a1', 'a2']     # pooled across movements
END = ['alpha', 'delta', 'eta', 'gamma', 's1', 's2']                                 # movement-specific endemic part
MODELS = {   # which terms each nested model frees (others fixed at "off")
    'B3': {'beta': 0, 'kappa': 0, 'phi': 0, 'a': 0},
    'L1': {'beta': 1, 'kappa': 1, 'phi': 0, 'a': 0},
    'L2': {'beta': 1, 'kappa': 1, 'phi': 1, 'a': 0},
    'L3': {'beta': 1, 'kappa': 1, 'phi': 1, 'a': 1},
}


# ------------------------------------------------------------------ data for one movement
class Data:
    def __init__(self, m, k_neighbours=25):
        sh = np.load(T / 'shared.npz')
        d = np.load(T / f'{m}.npz')
        self.m = m
        self.weeks = pd.to_datetime(sh['weeks'])
        self.Y = d['Y'].astype(float)
        self.K = d['K'].astype(float)
        nW, nC = self.Y.shape
        other = (sh['ALL'] - d['M_any']).astype(float)
        cs = np.vstack([np.zeros((1, nC)), np.cumsum(other, 0)])
        t = np.arange(nW)
        lo = np.maximum(t - 52, 0)
        self.c = np.log1p(cs[t] - cs[lo])                                   # county other-issue events, weeks t-52..t-1
        nat = other.sum(1)
        csn = np.concatenate([[0.0], np.cumsum(nat)])
        self.S = np.log((csn[t] - csn[lo]) / np.maximum(t - lo, 1) + 1.0)   # national, mean of weeks t-52..t-1
        Z = sh['Z'].astype(float)
        self.Zlag = np.vstack([np.zeros((1, nC)), Z[:-1]])
        self.Z = Z
        self.phase = (self.weeks >= PHASE2).astype(float)
        wk = self.weeks.isocalendar().week.to_numpy().astype(float)
        self.sin, self.cos = np.sin(2 * np.pi * wk / 52.18), np.cos(2 * np.pi * wk / 52.18)
        trig = pd.to_datetime(json.loads((T / 'triggers.json').read_text())[m])
        self.trig_week = np.array([(tt - self.weeks[0]).days / 7.0 for tt in trig])
        tr = (self.weeks >= TRAIN[0]) & (self.weeks <= TRAIN[1])
        self.tr = np.where(tr)[0]
        natY = self.Y.sum(1)
        # Amendment 1 (2026-11-09, before any fit; with Gate B): A_t = 1 if the national count in week t-52 exceeded the
        # 95th percentile of the 52 weeks before it (t-104..t-53): last year's peak relative to its own year, an
        # anniversary signal, not a level indicator. Weeks without 104 weeks of history get 0.
        A = np.zeros(nW)
        for t_ in range(104, nW):
            ref = natY[t_ - 104:t_ - 52]
            A[t_] = float(natY[t_ - 52] > np.quantile(ref, 0.95))
        self.A = A
        self.D = self.drive(np.arange(nW), known_before=np.arange(nW))
        lat, lon = sh['lat'], sh['lon']
        x = np.radians(lat)
        dlat = x[:, None] - x[None, :]
        dlon = np.radians(lon)[:, None] - np.radians(lon)[None, :]
        a = np.sin(dlat / 2) ** 2 + np.cos(x)[:, None] * np.cos(x)[None, :] * np.sin(dlon / 2) ** 2
        dist = 2 * 6371 * np.arcsin(np.sqrt(np.clip(a, 0, 1)))
        np.fill_diagonal(dist, np.inf)
        self.nb = np.argsort(dist, 1)[:, :k_neighbours]                     # receiving county i <- its k nearest j
        self.L = np.log1p(np.take_along_axis(dist, self.nb, 1) / 50.0)
        self.N = nC

    def drive(self, t, known_before):
        """D_t = sum over qualifying triggers dated before week known_before of exp(-(t - t_k)/2), t_k <= t - 1."""
        tk = self.trig_week[None, :]
        tt = np.asarray(t, float)[:, None]
        kb = np.asarray(known_before, float)[:, None]
        ok = (tk <= tt - 1 + 1e-9) & (tk < kb)
        return np.where(ok, np.exp(-(tt - tk) / 2.0), 0.0).sum(1)


# ------------------------------------------------------------------ parameters
def unpack(theta, spec):
    p = dict(zip(END, theta[:6]))
    i = 6
    for name in LAW:
        free = {'beta': spec['beta'], 'kappa': spec['kappa'], 'log_phi': spec['phi'], 'rho': spec['phi'],
                'logit_xi': spec['phi'] * spec.get('flat', 1), 'log_lam0': 1, 'a1': spec['a'], 'a2': spec['a']}[name]
        if free:
            p[name] = theta[i]; i += 1
        else:
            p[name] = {'beta': 0.0, 'kappa': 0.0, 'log_phi': -np.inf, 'rho': 1.0, 'logit_xi': -40.0, 'a1': 0.0, 'a2': 0.0}[name]
    p['log_r'] = theta[i]
    return p


def free_names(spec):
    names = list(END)
    for name in LAW:
        free = {'beta': spec['beta'], 'kappa': spec['kappa'], 'log_phi': spec['phi'], 'rho': spec['phi'],
                'logit_xi': spec['phi'] * spec.get('flat', 1), 'log_lam0': 1, 'a1': spec['a'], 'a2': spec['a']}[name]
        if free:
            names.append(name)
    return names + ['log_r']


def theta0(spec):
    start = {'alpha': -4.0, 'delta': 0.5, 'eta': 0.0, 'gamma': 0.0, 's1': 0.0, 's2': 0.0, 'beta': 0.1, 'kappa': 0.1,
             'log_phi': -3.0, 'rho': 1.0, 'logit_xi': -1.0, 'log_lam0': -1.5, 'a1': 0.0, 'a2': 0.0, 'log_r': 0.0}
    return np.array([start[n] for n in free_names(spec)])


# ------------------------------------------------------------------ the mean and the log-likelihood with its gradient
def weights(dat, rho):
    v = np.exp(-rho * dat.L)
    w = v / v.sum(1, keepdims=True)
    return w


def components(dat, p, rows, Ylag, K, Zlag, D, A):
    X = np.stack([np.ones_like(dat.c[rows]), dat.c[rows], np.repeat(dat.S[rows, None], dat.N, 1),
                  np.repeat(dat.phase[rows, None], dat.N, 1), np.repeat(dat.sin[rows, None], dat.N, 1),
                  np.repeat(dat.cos[rows, None], dat.N, 1)], 0)
    # Amendment 2 (approved 2026-11-09): standing organisations K raise the routine (endemic) level, not self-excitation
    lin = sum(p[n] * X[k] for k, n in enumerate(END)) + p['beta'] * D[:, None] + p['kappa'] * A[:, None] + p['a1'] * np.log1p(K)
    nu = np.exp(np.clip(lin, -30, 15))
    lam = np.exp(p['log_lam0'] + p['a2'] * np.log1p(Zlag))
    phi = np.exp(p['log_phi'])
    xi = special.expit(p['logit_xi'])
    w = weights(dat, p['rho'])
    WY = (Ylag[:, dat.nb] * w[None]).sum(2)
    flat = Ylag.sum(1, keepdims=True) / dat.N
    imp = (1 - xi) * WY + xi * flat
    mu = nu + lam * Ylag + phi * imp
    return mu, nu, X, lam, phi, xi, w, WY, flat, imp


def negloglik(theta, dat, spec, rows=None, prior=None, grad=True):
    rows = dat.tr if rows is None else rows
    p = unpack(theta, spec)
    Ylag = dat.Y[rows - 1]
    y = dat.Y[rows]
    mu, nu, X, lam, phi, xi, w, WY, flat, imp = components(dat, p, rows, Ylag, dat.K[rows], dat.Zlag[rows], dat.D[rows], dat.A[rows])
    r = np.exp(p['log_r'])
    ll = (special.gammaln(y + r) - special.gammaln(r) - special.gammaln(y + 1) + r * np.log(r / (r + mu)) + y * np.log(mu / (r + mu)))
    f = -ll.sum()
    names = free_names(spec)
    if prior is not None:
        for k, n in enumerate(names):
            if n in prior:
                m0, s0 = prior[n]
                f += 0.5 * ((theta[k] - m0) / s0) ** 2
    if not grad:
        return f
    dmu = y / mu - (y + r) / (mu + r)
    g = {}
    for k, n in enumerate(END):
        g[n] = (dmu * nu * X[k]).sum()
    g['beta'] = (dmu * nu * dat.D[rows][:, None]).sum()
    g['kappa'] = (dmu * nu * dat.A[rows][:, None]).sum()
    g['log_phi'] = (dmu * phi * imp).sum()
    Lbar = (w * dat.L).sum(1)
    dW = (Ylag[:, dat.nb] * (w * (Lbar[:, None] - dat.L))[None]).sum(2)          # d(WY)/d rho
    g['rho'] = (dmu * phi * (1 - xi) * dW).sum()
    g['logit_xi'] = (dmu * phi * xi * (1 - xi) * (flat - WY)).sum()
    g['log_lam0'] = (dmu * lam * Ylag).sum()
    g['a1'] = (dmu * nu * np.log1p(dat.K[rows])).sum()
    g['a2'] = (dmu * lam * Ylag * np.log1p(dat.Zlag[rows])).sum()
    g['log_r'] = (r * (special.digamma(y + r) - special.digamma(r) + np.log(r / (r + mu)) + 1 - (r + y) / (r + mu))).sum()
    gv = -np.array([g[n] for n in names])
    if prior is not None:
        for k, n in enumerate(names):
            if n in prior:
                m0, s0 = prior[n]
                gv[k] += (theta[k] - m0) / s0 ** 2
    return f, gv


def bounds(spec):
    b = {'rho': (0.0, 6.0), 'log_phi': (-12.0, 2.0), 'log_lam0': (-12.0, 1.0), 'logit_xi': (-8.0, 8.0), 'log_r': (-6.0, 8.0)}
    return [b.get(n, (None, None)) for n in free_names(spec)]


def fit(dat, spec, prior=None, theta_start=None):
    th = theta0(spec) if theta_start is None else theta_start
    res = optimize.minimize(negloglik, th, args=(dat, spec, None, prior), jac=True, method='L-BFGS-B', bounds=bounds(spec),
                            options={'maxiter': 2000, 'maxfun': 4000})
    hess = numerical_hessian(res.x, dat, spec, prior)
    cov = np.linalg.pinv(hess)
    return {'theta': res.x.tolist(), 'names': free_names(spec), 'nll': float(res.fun), 'converged': bool(res.success),
            'message': str(res.message), 'se': np.sqrt(np.clip(np.diag(cov), 0, None)).tolist(), 'cov': cov.tolist()}


def numerical_hessian(theta, dat, spec, prior, eps=1e-4):
    n = len(theta)
    Hm = np.zeros((n, n))
    for i in range(n):
        e = np.zeros(n); e[i] = eps
        g1 = negloglik(theta + e, dat, spec, None, prior)[1]
        g0 = negloglik(theta - e, dat, spec, None, prior)[1]
        Hm[i] = (g1 - g0) / (2 * eps)
    return 0.5 * (Hm + Hm.T)


# ------------------------------------------------------------------ forecasting by simulation and scoring
def simulate(dat, p, origin, paths=200, rng=None):
    """Weeks origin..origin+H-1 from data through origin-1. Covariates c, S, K held at their origin values; future
    omnibus Z set to each county's mean over the 52 weeks before origin; triggers after the origin unknown (drive decays);
    calendar known in advance. Returns national totals, shape (paths, H)."""
    rng = np.random.default_rng(0) if rng is None else rng
    r = np.exp(p['log_r'])
    Ylag = np.repeat(dat.Y[origin - 1][None], paths, 0)
    Zbar = dat.Z[max(origin - 52, 0):origin].mean(0)
    out = np.zeros((paths, H))
    for h in range(H):
        t = origin + h
        rows = np.array([origin])                       # covariates held at origin values
        D = dat.drive([t], [origin])
        A = dat.A[[t]] if t < len(dat.A) else np.zeros(1)
        Zl = dat.Zlag[[origin]] if h == 0 else Zbar[None]
        mu_list = []
        for b in range(0, paths, 50):
            mu, *_ = components(dat, p, rows, Ylag[b:b + 50], dat.K[[origin]], Zl, D, A)
            mu_list.append(mu)
        mu = np.vstack(mu_list)
        y = rng.negative_binomial(r, r / (r + mu))
        out[:, h] = y.sum(1)
        Ylag = y.astype(float)
    return out


def crps_samples(x, y):
    """CRPS of an integer outcome from samples (equals the ranked probability score with unit thresholds)."""
    x = np.sort(np.asarray(x, float))
    n = len(x)
    term1 = np.abs(x - y).mean()
    term2 = (2 * np.arange(1, n + 1) - n - 1) @ x / (n * n)
    return float(term1 - term2)


def nb_national_samples(mean, r, paths, rng):
    mean = np.maximum(np.asarray(mean, float), 1e-6)
    return rng.negative_binomial(r, r / (r + mean[None, :]), size=(paths, len(mean)))


def baselines_national(dat, origin, fitted, paths, rng):
    """B1 stays-put and B2 damped persistence on the national total, each with a training-fitted NB dispersion."""
    nat = dat.Y.sum(1)
    y0 = nat[origin - 1]
    b1 = nb_national_samples(np.full(H, y0), fitted['B1_r'], paths, rng)
    mbar, ph = fitted['B2_mean'], fitted['B2_phi']
    b2 = nb_national_samples(mbar + ph ** np.arange(1, H + 1) * (y0 - mbar), fitted['B2_r'], paths, rng)
    return b1, b2


def fit_national_baselines(dat):
    nat = dat.Y.sum(1)
    t = dat.tr
    y, ylag = nat[t], nat[t - 1]

    def nb_r(mean):
        f = lambda lr: -np.sum(special.gammaln(y + np.exp(lr)) - special.gammaln(np.exp(lr)) + np.exp(lr) * np.log(np.exp(lr) / (np.exp(lr) + mean)) + y * np.log(np.maximum(mean, 1e-9) / (np.exp(lr) + mean)))
        return float(np.exp(optimize.minimize_scalar(f, bounds=(-6, 8), method='bounded').x))
    mbar = float(nat[t].mean())
    ph = float(np.clip(np.sum((y - mbar) * (ylag - mbar)) / np.sum((ylag - mbar) ** 2), 0, 1))
    return {'B1_r': nb_r(np.maximum(ylag, 1e-6)), 'B2_mean': mbar, 'B2_phi': ph, 'B2_r': nb_r(mbar + ph * (ylag - mbar))}


def test_origins(dat):
    return np.where((dat.weeks >= TEST_ORIGINS[0]) & (dat.weeks <= TEST_ORIGINS[1]))[0]


# ------------------------------------------------------------------ spectral radius and persistence structure
def spectral(dat, p, iters=500):
    """Spectral radius of A = diag(lambda) + phi((1-xi)W + xi/N 11^T) at the training mean of K and Z, by power iteration
    (A is nonnegative, so the dominant eigenvalue is real and its eigenvector nonnegative: Perron-Frobenius)."""
    rows = dat.tr
    lam = np.exp(p['log_lam0'] + p['a2'] * np.log1p(dat.Zlag[rows].mean(0)))
    phi, xi = np.exp(p['log_phi']), special.expit(p['logit_xi'])
    w = weights(dat, p['rho'])
    v = np.full(dat.N, 1.0 / dat.N)
    val = 0.0
    for _ in range(iters):
        u = lam * v + phi * ((1 - xi) * (v[dat.nb] * w).sum(1) + xi * v.sum() / dat.N)
        val_new = u.sum() / v.sum()
        v = u / u.sum()
        if abs(val_new - val) < 1e-10:
            val = val_new
            break
        val = val_new
    organised = dat.K[rows].mean(0) > 0
    return {'rho_A': float(val), 'slow_mode_share_on_organised_counties': float(v[organised].sum()),
            'share_of_counties_organised': float(organised.mean())}


def simulate_training(dat, p, rng):
    """A synthetic training history from the law, with the real inputs (c, S, K, Z, D, A) and the real week before training."""
    r = np.exp(p['log_r'])
    Y = dat.Y.copy()
    for t in dat.tr:
        mu, *_ = components(dat, p, np.array([t]), Y[[t - 1]], dat.K[[t]], dat.Zlag[[t]], dat.D[[t]], dat.A[[t]])
        Y[t] = rng.negative_binomial(r, r / (r + mu[0]))
    return Y


def pit(samples, y, rng):
    s = np.asarray(samples)
    lo, hi = np.mean(s < y), np.mean(s <= y)
    return float(lo + rng.uniform() * (hi - lo))


# ------------------------------------------------------------------ pooling
def dersimonian_laird(est, se):
    est, se = np.asarray(est, float), np.asarray(se, float)
    w = 1 / se ** 2
    m_fe = np.sum(w * est) / w.sum()
    Q = np.sum(w * (est - m_fe) ** 2)
    k = len(est)
    tau2 = max(0.0, (Q - (k - 1)) / (w.sum() - (w ** 2).sum() / w.sum())) if k > 1 else 0.0
    ws = 1 / (se ** 2 + tau2)
    m = np.sum(ws * est) / ws.sum()
    return {'mean': float(m), 'se': float(np.sqrt(1 / ws.sum())), 'tau': float(np.sqrt(tau2))}


def prior_from_pool(pool):
    """Gaussian penalty for a new movement: centre = pooled mean, scale = between-movement spread, floored at the pooled
    mean's standard error (declared at Gate B)."""
    return {n: (v['mean'], max(v['tau'], v['se'])) for n, v in pool.items()}


# ------------------------------------------------------------------ checks that need no fitting
def check():
    """Gradient check on real development data at the starting values (no optimisation), and a simulation smoke test."""
    dat = Data('blm')
    spec = MODELS['L3']
    th = theta0(spec)
    f, g = negloglik(th, dat, spec)
    eps = 1e-5
    num = np.array([(negloglik(th + e, dat, spec, grad=False) - negloglik(th - e, dat, spec, grad=False)) / (2 * eps)
                    for e in np.eye(len(th)) * eps])
    rel = np.abs(num - g) / np.maximum(1, np.abs(num))
    print('gradient check, L3 on BLM training at start values: max relative error', float(rel.max()))
    for n, a, b in zip(free_names(spec), g, num):
        print(f'   {n:9s} analytic {a: .4e}  numeric {b: .4e}')
    p = unpack(th, spec)
    o = test_origins(dat)[0]
    sims = simulate(dat, p, o, paths=50)
    print('simulation smoke test: national totals at start values, horizon means', np.round(sims.mean(0)[:4], 2))
    print('spectral radius at start values', spectral(dat, p))
    print('counties', dat.N, 'training weeks', len(dat.tr), 'test origins', len(o if np.ndim(o) else test_origins(dat)))


if __name__ == '__main__':
    if '--check' in sys.argv:
        check()
