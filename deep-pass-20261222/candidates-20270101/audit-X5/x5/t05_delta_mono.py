"""Claim 5.  N = P^1/2 (I - W)^-1 P^1/2, R = (I - W)^-1, Delta = P^1/2 R (I - P - W^T W) R^T P^1/2.
(a) identity 2 sym N = P + N N^T + Delta (random admissible, singular P included); Delta >= 0;
(b) Delta = P - P^2 at W = 0;
(c) near P = I: ||Delta - (P - P^2)|| / ||P - P^2|| for orthogonal vs non-orthogonal Theta (is 'when Theta is orthogonal' needed?);
    near P = 0 with orthogonal Theta: ||Delta|| / ||P - P^2||;
(d) G = (1/4) log det(I + 2 sym N + N N^T) - (1/2) log det(I + N N^T), i.e. the chain's first line, and the size of the
    loss when Delta is dropped;
(e) non-monotonicity: how far can G(P, W) fall below G(P, 0)?  (sample value in the paragraph: 0.065)."""
import numpy as np
from scipy.optimize import minimize
from common import *
rng = np.random.default_rng(190105)

def parts(P, W):
    n = len(P); I = np.eye(n); Ph = msqrt(P); R = np.linalg.inv(I - W)
    N = Ph @ R @ Ph
    D = Ph @ R @ (I - P - W.T @ W) @ R.T @ Ph
    return N, D, R, Ph

e_id = 0; e_psd = 0; e_w0 = 0; e_chain = 0
for trial in range(20000):
    n = 2 * int(rng.integers(1, 6))
    p = rng.uniform(0, 1, n) ** rng.choice([1, 0.2, 5]); p[rng.uniform(size=n) < 0.1] = 0; p[rng.uniform(size=n) < 0.1] = 1
    O = rand_orth(n, rng); P = O @ np.diag(p) @ O.T; E = O @ np.diag(np.sqrt(1 - p)) @ O.T
    Th = rand_complex_structure(n, rng) if trial % 2 else rand_antisym(n, rng, norm=rng.uniform(0, 1))
    W = E @ Th @ E
    N, D, R, Ph = parts(P, W)
    e_id = max(e_id, np.linalg.norm(N + N.T - (P + N @ N.T + D)))
    e_psd = min(e_psd, np.linalg.eigvalsh((D + D.T) / 2).min())
    N0, D0, _, _ = parts(P, 0 * W)
    e_w0 = max(e_w0, np.linalg.norm(D0 - (P - P @ P)))
    I = np.eye(n)
    g1 = 0.25 * np.linalg.slogdet(I + N + N.T + N @ N.T)[1] - 0.5 * np.linalg.slogdet(I + N @ N.T)[1]
    e_chain = max(e_chain, abs(g1 - G(P, W)))
print(f'(a) 20000 cases: max ||2 sym N - (P + NN^T + Delta)|| = {e_id:.2e}; least eigenvalue of Delta = {e_psd:.2e}')
print(f'(b) max ||Delta - (P - P^2)|| at W = 0: {e_w0:.2e};  (d) |chain first line - G| <= {e_chain:.2e}')

# (c)
for label, mk in (('orthogonal Theta', lambda n: rand_complex_structure(n, rng)),
                  ('||Theta|| = 0.5', lambda n: rand_antisym(n, rng, norm=0.5)),
                  ('Theta = 0', lambda n: np.zeros((n, n)))):
    out = []
    for eps in (1e-2, 1e-3, 1e-4):
        worst = 0
        for trial in range(300):
            n = 2 * int(rng.integers(1, 5))
            A = rng.normal(size=(n, n)); Q = A @ A.T; Q /= np.linalg.norm(Q, 2)
            P = np.eye(n) - eps * Q; E = msqrt(eps * Q); W = E @ mk(n) @ E
            N, D, R, Ph = parts(P, W); T = P - P @ P
            worst = max(worst, np.linalg.norm(D - T) / np.linalg.norm(T))
        out.append(f'eps={eps:g}: {worst:.2e}')
    print(f'(c) near P = I, {label}: max ||Delta - (P-P^2)||/||P-P^2||  ' + '; '.join(out))
out = []
for eps in (1e-2, 1e-3, 1e-4):
    worst = 0
    for trial in range(300):
        n = 2 * int(rng.integers(1, 5))
        A = rng.normal(size=(n, n)); Q = A @ A.T; Q /= np.linalg.norm(Q, 2)
        P = eps * Q; E = msqrt(np.eye(n) - P); W = E @ rand_complex_structure(n, rng) @ E
        N, D, R, Ph = parts(P, W); T = P - P @ P
        worst = max(worst, np.linalg.norm(D) / np.linalg.norm(T))
    out.append(f'eps={eps:g}: {worst:.2e}')
print('(c) near P = 0, orthogonal Theta: max ||Delta||/||P-P^2||  ' + '; '.join(out))

# loss of the 3/16 chain's first inequality at the two regimes: (1/4)[log det(I+P+2K+Delta) - log det(I+P+2K)]/target
for label, mkP in (('P = I - eps Q, any Theta', 1), ('P = eps Q, orthogonal Theta', 2)):
    eps = 1e-4; worst = 0; best = np.inf
    for trial in range(300):
        n = 2 * int(rng.integers(1, 5)); A = rng.normal(size=(n, n)); Q = A @ A.T; Q /= np.linalg.norm(Q, 2)
        if mkP == 1:
            P = np.eye(n) - eps * Q; E = msqrt(eps * Q); W = E @ rand_antisym(n, rng, norm=rng.uniform(0, 1)) @ E
        else:
            P = eps * Q; E = msqrt(np.eye(n) - P); W = E @ rand_complex_structure(n, rng) @ E
        N, D, R, Ph = parts(P, W); I = np.eye(n); K = N @ N.T
        loss = 0.25 * (np.linalg.slogdet(I + P + 2 * K + D)[1] - np.linalg.slogdet(I + P + 2 * K)[1])
        r = loss / target(P); worst = max(worst, r); best = min(best, r)
    print(f'(d) dropping Delta loses (in units of the target) between {best:.3f} and {worst:.3f} at {label} (eps = 1e-4)')

# (e) maximize the drop G(P, 0) - G(P, W) over diagonal P and Theta in the ball (projected gradient + Nelder-Mead polish)
def drop(p, Th):
    return Gdiag(p, np.zeros_like(Th)) - Gdiag(p, Th)
best = 0; bestcase = None
for trial in range(600):
    n = [2, 4, 6][trial % 3]
    iu = np.triu_indices(n, 1)
    def f(x):
        p = 1 / (1 + np.exp(-x[:n])); T = np.zeros((n, n)); T[iu] = x[n:]; T = T - T.T
        s = np.linalg.norm(T, 2); T = T * (np.tanh(s) / s if s > 0 else 1)
        return -drop(p, T)
    x0 = np.concatenate([rng.normal(0, 2, n), rng.normal(0, 2, len(iu[0]))])
    r = minimize(f, x0, method='Nelder-Mead', options={'maxiter': 4000, 'xatol': 1e-9, 'fatol': 1e-12})
    if -r.fun > best:
        best = -r.fun; bestcase = (n, r.x)
n, x = bestcase; p = 1 / (1 + np.exp(-x[:n]))
print(f'(e) largest drop G(P,0) - G(P,W) found by optimization (600 starts, n = 2,4,6): {best:.4f} (n = {n}, p = {np.round(p, 4)})')
