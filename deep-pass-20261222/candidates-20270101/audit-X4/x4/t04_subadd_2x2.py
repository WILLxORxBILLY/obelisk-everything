"""X4 t04: stress test of the subadditivity c(sum N_k) <= sum c(N_k) for Theorem M's c on 2x2 Hermitian PD matrices,
in the regimes asked for: near-singular N (tau -> +-1, lambda up to ~1e14), nearly equal blocks (N_2 = N_1 + small),
mixed scales (1e-6..1e6), k = 2..8 terms; plus Nelder-Mead minimization of the normalized least eigenvalue.
Each term is generated from exact double parameters (tau, Y) or a Cholesky factor L, and the worst cases are
recomputed at 60 digits FROM THOSE PARAMETERS (so every N is exactly Hermitian positive definite there); rounding
the N themselves to double can make a near-singular N indefinite, which is outside the domain of c."""
import numpy as np
import mpmath as mp
from scipy.optimize import minimize
from x4lib import J2

rng = np.random.default_rng(4404)
mp.mp.dps = 60


def lam(N):
    d = (N[0, 0] * N[1, 1]).real - abs(N[0, 1]) ** 2
    beta = N[0, 1].imag
    return (d + 2 * beta ** 2) / d


def gap(Ns):
    S = sum(Ns)
    T = sum(lam(N) * N for N in Ns)
    D = T - lam(S) * S
    D = (D + D.conj().T) / 2
    return np.linalg.eigvalsh(D).min() / np.abs(np.linalg.eigvalsh(T)).max()


# ---- mp versions built from generating parameters
Jm = mp.matrix([[0, 1], [-1, 0]])


def mp_block(tau, Y):
    Ym = mp.matrix(Y.tolist()); t = mp.mpf(tau)
    return Ym.T * (mp.eye(2) - 1j * t * Jm) * Ym / (1 + t * t)


def mp_chol(L):
    Lm = mp.matrix([[mp.mpc(L[0, 0]), 0], [mp.mpc(L[1, 0]), mp.mpc(L[1, 1])]])
    return Lm * Lm.H


def mp_lam(M):
    d = mp.re(M[0, 0] * M[1, 1]) - abs(M[0, 1]) ** 2
    beta = mp.im(M[0, 1])
    assert d > 0
    return (d + 2 * beta ** 2) / d


def mp_gap(Ms):
    S = Ms[0]
    for M in Ms[1:]:
        S = S + M
    T = mp_lam(Ms[0]) * Ms[0]
    for M in Ms[1:]:
        T = T + mp_lam(M) * M
    D = T - mp_lam(S) * S
    D = (D + D.H) / 2
    e = mp.eighe(D)[0]
    eT = mp.eighe((T + T.H) / 2)[0]
    return min(e) / max(abs(x) for x in eT)


def block_N(tau, Y):
    N = Y.T @ (np.eye(2) - 1j * tau * J2) @ Y / (1 + tau * tau)
    return (N + N.conj().T) / 2


cases = []
for trial in range(200000):
    k = int(rng.integers(2, 9))
    mode = trial % 4
    params = []
    for i in range(k):
        if mode == 0:
            tau = float(np.sign(rng.normal()) * (1 - 10.0 ** rng.uniform(-14, -1)))
            Y = rng.normal(size=(2, 2)) * 10.0 ** rng.uniform(-3, 3)
        elif mode == 1:
            tau = float(rng.uniform(-1, 1)); Y = rng.normal(size=(2, 2)) * 10.0 ** rng.uniform(-3, 3)
        elif mode == 2:
            if i == 0:
                t0 = float(rng.uniform(-0.999, 0.999)); Y0 = rng.normal(size=(2, 2))
                tau, Y = t0, Y0
            else:
                eps = 10.0 ** rng.uniform(-12, -2)
                tau = float(np.clip(t0 + eps * rng.normal(), -0.9999999, 0.9999999)); Y = Y0 + eps * rng.normal(size=(2, 2))
        else:
            tau = float(rng.choice([rng.uniform(-1, 1), np.sign(rng.normal()) * (1 - 10.0 ** rng.uniform(-10, -2))]))
            Y = rng.normal(size=(2, 2)) * 10.0 ** rng.uniform(-3, 3)
        params.append((tau, Y))
    Ns = [block_N(t, Y) for t, Y in params]
    with np.errstate(all='ignore'):
        g = gap(Ns)
    cases.append((g if np.isfinite(g) else -np.inf, mode, params))
cases.sort(key=lambda t: t[0])
print(f'{len(cases)} random families (k = 2..8). Double-precision least normalized eigenvalue by regime '
      f'(-inf: a rounded N was singular or indefinite):')
names = ['tau -> +-1 (lambda up to 1e14)', 'generic, scales 1e-6..1e6', 'nearly equal blocks', 'mixed']
for md, name in enumerate(names):
    v = [g for g, m, _ in cases if m == md]
    print(f'   {name:34s} min {min(v): .2e}  (n = {len(v)}; double-precision negatives below -1e-12: '
          f'{sum(1 for x in v if x < -1e-12)})')
print('worst 10 recomputed at 60 digits from their parameters (every N exactly positive definite there):')
worst_mp = mp.inf
for g, md, params in cases[:10]:
    val = mp_gap([mp_block(t, Y) for t, Y in params])
    worst_mp = min(worst_mp, val)
    print(f'   regime {md}: double {g: .2e}  ->  60 digits {mp.nstr(val, 5)}')
# also recheck the 200 worst by regime 0 and 2 at 60 digits
vals = [mp_gap([mp_block(t, Y) for t, Y in p]) for g, md, p in cases[:200]]
print(f'   60-digit minimum over the 200 worst double-precision families: {mp.nstr(min(vals), 5)}')


# adversarial minimization (Cholesky parametrization), rechecked at 60 digits from the Cholesky factors
def unpack_L(z, k):
    Ls = []
    for i in range(k):
        a, b_, cr, ci = z[4 * i:4 * i + 4]
        Ls.append(np.array([[np.exp(a), 0], [cr + 1j * ci, np.exp(b_)]]))
    return Ls


best = []
for start in range(150):
    k = int(rng.integers(2, 5))
    z0 = rng.normal(size=4 * k) * 2
    def f(z):
        if not np.all(np.abs(z) < 12):
            return 1.0
        Ns = [L @ L.conj().T for L in unpack_L(z, k)]
        with np.errstate(all='ignore'):
            g = gap(Ns)
        return g if np.isfinite(g) else 1.0
    r = minimize(f, z0, method='Nelder-Mead', options={'maxiter': 6000, 'xatol': 1e-12, 'fatol': 1e-16})
    best.append((r.fun, unpack_L(r.x, k)))
best.sort(key=lambda t: t[0])
print(f'Nelder-Mead (150 starts, |log-scales| < 12): least normalized eigenvalue {best[0][0]: .2e}; '
      f'60-digit recheck of the best 5: ' + ', '.join(mp.nstr(mp_gap([mp_chol(L) for L in Ls]), 4) for _, Ls in best[:5]))
