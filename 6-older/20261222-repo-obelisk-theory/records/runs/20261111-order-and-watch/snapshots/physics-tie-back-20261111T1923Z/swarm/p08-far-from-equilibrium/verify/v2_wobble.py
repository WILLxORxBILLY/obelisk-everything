"""Verifier: S8-b/c by exact distributions (no simulation). (1) ring of 40 places: exact means by
eigen-solve; region wobble 1/sqrt(sum m) is then exact by Poisson (product-Poisson law verified in
v1_frame.py by truncated master equation). (2) exact detection probability of the statistic
(a-b)/sqrt(a+b) > z by enumerating the two Poisson totals. (3) Lyapunov by scipy solver."""
import numpy as np
from scipy.stats import poisson
from scipy.linalg import solve_continuous_lyapunov
L = 40; s = np.where(np.arange(L) < 10, 3.0, 1.0); lam, k = .5, 1.0
G = -np.eye(L)*(2*k+lam)
for i in range(L): G[i, (i+1) % L] += k; G[i, (i-1) % L] += k
w, V = np.linalg.eigh(-G)          # symmetric
m = V @ ((V.T @ s)/w)
for nn in (1, 4, 10, 30): print(f"[1] region n={nn}: 1/sqrt(sum m) = {1/np.sqrt(m[10:10+nn].sum()):.4f}")
z = 2.0
def exact_power(mp, mb, n):
    A, B = n*mp, n*mb
    a = np.arange(max(0, int(A-12*np.sqrt(A))-5), int(A+12*np.sqrt(A))+6)
    b = np.arange(max(0, int(B-12*np.sqrt(B))-5), int(B+12*np.sqrt(B))+6)
    pa, pb = poisson.pmf(a, A), poisson.pmf(b, B)
    aa, bb = np.meshgrid(a, b, indexing='ij')
    with np.errstate(divide='ignore', invalid='ignore'):
        st = (aa-bb)/np.sqrt(aa+bb+1e-12)
    return float(np.sum(np.outer(pa, pb)[st > z]))
for mp, mb in ((3, 2), (1.2, 1.0), (30, 20)):
    nmin = z**2*(mp+mb)/(mp-mb)**2
    print(f"[2] m_p={mp}, m_b={mb}: n_min={nmin:.2f}; exact P(z>2) at n={int(np.floor(nmin))}: {exact_power(mp,mb,int(np.floor(nmin))):.4f}; "
          f"at n={int(np.ceil(4*nmin))}: {exact_power(mp,mb,int(np.ceil(4*nmin))):.4f}; false-alarm at m_p=m_b: {exact_power(mb,mb,int(np.ceil(4*nmin))):.4f}")
n = 60; x = np.linspace(0, 1, n); M = np.exp(-((x[:, None]-x[None, :])**2)/0.05)
mu, Vm = np.linalg.eigh(M); v1 = Vm[:, -1]
for f in (0, .5, .9, .99):
    A = -np.eye(n) + (f/mu[-1])*M
    S = solve_continuous_lyapunov(A, -2*np.eye(n))
    one = np.ones(n)
    print(f"[3] g mu/lam={f}: mode var {v1@S@v1:.3f} (D/(lam-g mu)={1/(1-f):.3f}); n_eff(sum) = {n*n/(one@S@one):.2f} vs n(1-g mu/lam) = {n*(1-f):.2f}")
