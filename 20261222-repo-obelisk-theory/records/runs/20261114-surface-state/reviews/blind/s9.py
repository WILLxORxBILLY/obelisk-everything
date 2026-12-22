"""S9: dV/dt >= 0 for the trunk at any paces (floating point; tracker #226).
dV/dt is computed two ways: the chain rule with my own hand gradient, and a central finite
difference of V along the vector field (independent of my gradient)."""
import numpy as np
from scipy.integrate import solve_ivp

rng = np.random.default_rng(12)

def make(nx, nk, zero_frac=0.3, fpos=True):
    a = rng.uniform(0.1, 3, nx); area = rng.uniform(0.1, 3, nk)
    K = rng.uniform(0, 2, (nx, nk)) * (rng.random((nx, nk)) > zero_frac)
    for k in range(nk):  # feed_k > 0
        if K[:, k].sum() == 0: K[rng.integers(nx), k] = rng.uniform(0.1, 2)
    feed = a @ K
    kap, lam, gam = rng.uniform(0.05, 5, 3)
    f = rng.uniform(0, 2, nx) * (rng.random(nx) < 0.5) if fpos else np.zeros(nx)
    return dict(a=a, area=area, K=K, feed=feed, kap=kap, lam=lam, gam=gam, f=f)

def parts(p, e, s):
    A = (p['a'] * e) @ p['K']
    b = p['K'] @ (s * A / p['feed']) + p['f']
    return A, b

def field(p, e, s, tau):
    A, b = parts(p, e, s)
    de = tau * (p['gam'] * b / (1 + b) - e)
    ds = p['kap'] * (1 - s) * A / p['area'] - p['lam'] * s
    return de, ds

def V(p, e, s):
    A, b = parts(p, e, s)
    g = p['gam']; c = (p['lam'] * p['area'] / p['kap']) ** 2 / (2 * p['feed'])
    return (0.5 * np.sum(s * A ** 2 / p['feed']) + np.sum(p['a'] * p['f'] * e)
            + np.sum(p['a'] * (e + g * np.log1p(-e / g)))
            - np.sum(c * (s / (1 - s) + s + 2 * np.log1p(-s))))

def gradV(p, e, s):
    A, b = parts(p, e, s); g = p['gam']
    ge = p['a'] * (b - e / (g - e))
    Bk = p['lam'] * p['area'] * s / (p['kap'] * (1 - s))
    gs = (A ** 2 - Bk ** 2) / (2 * p['feed'])
    return ge, gs

worst_rel = 0.0; neg = []; fd_mismatch = 0.0; n_eval = 0
for trial in range(4000):
    nx, nk = rng.integers(1, 7), rng.integers(1, 6)
    p = make(nx, nk, zero_frac=rng.choice([0, 0.3, 0.7]), fpos=bool(rng.integers(2)))
    mode = rng.integers(4)
    if mode == 0: e = rng.uniform(0, p['gam'], nx); s = rng.uniform(0, 1, nk)
    elif mode == 1: e = p['gam'] * (1 - 10 ** rng.uniform(-9, -1, nx)); s = 1 - 10 ** rng.uniform(-9, -1, nk)
    elif mode == 2: e = p['gam'] * 10 ** rng.uniform(-9, -1, nx); s = 10 ** rng.uniform(-9, -1, nk)
    else: e = np.where(rng.random(nx) < .5, 0.0, rng.uniform(0, p['gam'], nx)); s = np.where(rng.random(nk) < .5, 0.0, rng.uniform(0, 1, nk))
    tau = 10 ** rng.uniform(-6, 6, nx)
    de, ds = field(p, e, s, tau); ge, gs = gradV(p, e, s)
    dV = ge @ de + gs @ ds
    terms = np.concatenate([ge * de, gs * ds])
    n_eval += 1
    if terms.min() < -1e-12 * max(1, np.abs(terms).max()):
        neg.append((trial, terms.min()))
    if mode == 0:  # finite difference check of my gradient
        h = 1e-6
        ge2 = np.array([(V(p, e + h * np.eye(nx)[i], s) - V(p, e - h * np.eye(nx)[i], s)) / (2 * h) for i in range(nx)])
        gs2 = np.array([(V(p, e, s + h * np.eye(nk)[k]) - V(p, e, s - h * np.eye(nk)[k])) / (2 * h) for k in range(nk)])
        if np.all(e > 2e-6) and np.all(e < p['gam'] - 2e-6) and np.all(s > 2e-6) and np.all(s < 1 - 2e-6):
            fd_mismatch = max(fd_mismatch, np.max(np.abs(np.concatenate([ge - ge2, gs - gs2])) / (1 + np.abs(np.concatenate([ge, gs])))))
print('S9 states evaluated', n_eval, '; states with any negative per-coordinate term (beyond 1e-12 relative):', len(neg), neg[:3])
print('S9 max relative mismatch hand gradient vs finite difference of V:', fd_mismatch)

# integrate with unequal, time-varying paces
falls = 0; worst = 0.0; runs = 0
for trial in range(60):
    nx, nk = rng.integers(2, 6), rng.integers(1, 5)
    p = make(nx, nk, zero_frac=0.3)
    w = rng.uniform(0.1, 5, nx); base = 10 ** rng.uniform(-1, 1.5, nx)
    taufun = lambda t, base=base, w=w: base * (1.5 + np.sin(w * t))
    def rhs(t, y):
        e, s = y[:nx], y[nx:]
        de, ds = field(p, e, s, taufun(t)); return np.concatenate([de, ds])
    y0 = np.concatenate([rng.uniform(0, p['gam'] * 0.99, nx), rng.uniform(0, 0.99, nk)])
    sol = solve_ivp(rhs, (0, 20), y0, method='Radau', rtol=1e-10, atol=1e-12, dense_output=True)
    ts = np.linspace(0, 20, 4000)
    Vs = np.array([V(p, *(lambda y: (y[:nx], y[nx:]))(sol.sol(t))) for t in ts])
    d = np.diff(Vs)
    runs += 1
    scale = 1 + np.abs(Vs).max()
    if d.min() < -1e-8 * scale: falls += 1
    worst = min(worst, d.min() / scale)
print('S9 integrated runs', runs, '; runs where V fell by more than 1e-8 of its scale:', falls, '; most negative step / scale:', worst)

# equality only at rest: at random states that are not at rest, is dV/dt > 0 ?
zero_not_rest = 0
for trial in range(3000):
    nx, nk = rng.integers(1, 6), rng.integers(1, 5)
    p = make(nx, nk, zero_frac=0.5, fpos=bool(rng.integers(2)))
    e = rng.uniform(0, p['gam'], nx); s = rng.uniform(0, 1, nk)
    # force some coordinates to be at their own rest values to approach the boundary of the claim
    de, ds = field(p, e, s, np.ones(nx)); ge, gs = gradV(p, e, s)
    if max(np.abs(de).max(), np.abs(ds).max()) > 1e-6 and ge @ de + gs @ ds <= 1e-14:
        zero_not_rest += 1
print('S9 random non-rest states with dV/dt ~ 0:', zero_not_rest)
# a state with A_k = 0 and sigma_k > 0 (no feed reaching band k): e = 0
p = make(3, 2, zero_frac=0); e = np.zeros(3); s = np.array([0.5, 0.0])
de, ds = field(p, e, s, np.ones(3)); ge, gs = gradV(p, e, s)
print('S9 e = 0, sigma = (0.5, 0): dV/dt =', ge @ de + gs @ ds, '(rest?', np.allclose(np.concatenate([de, ds]), 0), ')')
