"""Independent check of T7-a/b/c/d, T8 (verifier, p08). Own geometry code; Newton solves instead of
gradient descent; ODE integration instead of a linear solve; truncated master equation for the
stochastic entropy production; Gillespie for the cross-correlation sign."""
import numpy as np
from scipy.optimize import root
from scipy.integrate import solve_ivp
from scipy.linalg import expm, eigh
from scipy.stats import spearmanr
rng = np.random.default_rng(2026)

# --- geometry rebuilt from the stated rule: integer grid a=1..16 (r=a/10), b=0..9 (h=(b+.5)/10), a+b>=10
pl = [(a, b) for a in range(1, 17) for b in range(10) if a + b >= 10]
n = len(pl); hs = (np.arange(10) + .5) / 10
K = np.zeros((n, 10))
for i, (a, b) in enumerate(pl):
    r, h = a / 10, (b + .5) / 10; d = r + h - 1
    lo = 1 - r
    idx = [s for s in range(10) if hs[s] >= lo - 1e-9 and hs[s] <= h + 1e-9]
    if not idx: idx = [int(np.argmin(abs(hs - h)))]
    K[i, idx] = np.exp(-d) / len(idx)
Phi = 1 - hs / 2
Q = K @ np.diag(Phi) @ K.T
q1 = eigh(Q, eigvals_only=True)[-1]
T = 0.05
print(f"n={n}, q1={q1:.6f}")

def grad(u, c, Q): return c*u - Q@u + T*(np.log(u)+1)
def hess(u, c, Q): return c*np.eye(n) - Q + T*np.diag(1/u)
for cf in (2.0,):
    c = cf*q1
    sol = root(lambda v: grad(np.exp(v), c, Q)*np.exp(v), np.log(np.full(n, .03)), jac=None, tol=1e-14)
    u = np.exp(sol.x)
    ev = np.linalg.eigvals(-hess(u, c, Q))
    top = eigh(Q)[1][:, -1]; top *= np.sign(top.sum())
    print(f"[T7a] c=2q1 Newton rest: |grad|={np.linalg.norm(grad(u,c,Q)):.1e}, max u={u.max():.5f}, "
          f"max real eig {ev.real.max():.4f}, max|imag| {abs(ev.imag).max():.1e}, corr(top)={np.corrcoef(u,top)[0,1]:.3f}")
# c = 0.5 q1: search for any rest point (local) from many small starts
c = 0.5*q1; found = []
for s0 in (1e-3, 3e-3, 1e-2, 3e-2):
    sol = root(lambda v: grad(np.exp(v), c, Q), np.log(np.full(n, s0)), tol=1e-13)
    u = np.exp(sol.x)
    if sol.success and np.linalg.norm(grad(u, c, Q)) < 1e-9:
        found.append((u.max(), np.linalg.eigvalsh(hess(u, c, Q)).min()))
print(f"[T7a-iv] c=0.5q1, T={T}: rest points found (max u, min Hess eig) = {[(round(a,5),round(b,4)) for a,b in found]}")
# one-mode reduction counterexample: f(u)=(c-q)/2 u^2 + T u ln u has a local min iff T > (q-c)
for Tt, gap in ((0.05, 0.5*q1), (1.0, 0.5*q1)):
    um = Tt/gap; fmax = Tt*np.log(Tt/gap)
    print(f"    1-D: T={Tt}, q-c={gap:.4f}: max f' = T ln(T/(q-c)) = {fmax:.4f} -> local rest exists: {fmax>0}")
# full model with larger T at c=0.5q1
T_save = T; T = 1.0
sol = root(lambda v: grad(np.exp(v), c, Q), np.log(np.full(n, .05)), tol=1e-13)
u = np.exp(sol.x)
print(f"    full model c=0.5q1, T=1: rest found {np.linalg.norm(grad(u,c,Q))<1e-9}, min Hess eig {np.linalg.eigvalsh(hess(u,c,Q)).min():.4f} (local min if >0)")
T = T_save

# --- T8: field scaling, Spearman
c = 2*q1
for al in (1, .5, .25, .1, 0):
    Qa = al*Q
    sol = root(lambda v: grad(np.exp(v), c, Qa), np.log(np.full(n, .03)), tol=1e-14); u = np.exp(sol.x)
    rs = spearmanr(u, Qa@u)[0] if al > 0 else float('nan')
    print(f"[T8] alpha={al}: max/min={u.max()/u.min():.4f}, spearman(u,Qu)={rs:.4f}")

# --- T7-b recast: neighbours on grid, integrate ODE to steady state
pos = {p: i for i, p in enumerate(pl)}
E = [(pos[p], pos[(p[0]+da, p[1]+db)]) for p in pl for da, db in ((1,0),(0,1)) if (p[0]+da, p[1]+db) in pos]
k = np.zeros((n, n))
for i, j in E: k[i, j] = k[j, i] = 1.0
lam = 0.2; s = K @ Phi
def rhs(t, m): return s - lam*m + k.T@m - k.sum(1)*m
m = solve_ivp(rhs, (0, 400), np.zeros(n), rtol=1e-11, atol=1e-13).y[:, -1]
print(f"[T7b] ODE steady: |rhs|={np.abs(rhs(0,m)).max():.1e}, supply {s.sum():.4f}, loss {lam*m.sum():.4f}")
sig_e = sum((m[i]-m[j])*np.log(m[i]/m[j]) for i, j in E)
sig_r = np.sum((s-lam*m)*np.log(s/(lam*m)))
print(f"      sigma moves {sig_e:.4f} + reservoir {sig_r:.4f} = {sig_e+sig_r:.4f}; s/lam range {s.min()/lam:.4f}..{s.max()/lam:.4f}")
# alternative: sigma = sum over places of (outflux-influx) style check via housekeeping identity
# total dissipation also equals sum_i (s_i - lam m_i) ln(s_i/(lam m_i)) + ... ; check via cycle decomposition is overkill; instead
# check the stochastic EP of the particle system equals mean-field EP on a 2-place example (truncated master equation)
def stoch_ep(s1, s2, l, kk, N=60):
    idx = lambda a, b: a*(N+1)+b
    S = (N+1)**2; W = np.zeros((S, S))  # W[to, from]
    for a in range(N+1):
        for b in range(N+1):
            f = idx(a, b)
            for (aa, bb, r) in ((a+1,b,s1),(a,b+1,s2),(a-1,b,l*a),(a,b-1,l*b),(a-1,b+1,kk*a),(a+1,b-1,kk*b)):
                if 0 <= aa <= N and 0 <= bb <= N and r > 0: W[idx(aa,bb), f] += r
    L = W - np.diag(W.sum(0))
    w, V = np.linalg.eig(L); p = np.real(V[:, np.argmin(abs(w))]); p /= p.sum(); p = np.maximum(p, 1e-300)
    J = W*p[None, :]; JT = J.T
    mask = (J > 1e-300) & (JT > 1e-300)
    ep = 0.5*np.sum((J[mask]-JT[mask])*np.log(J[mask]/JT[mask]))
    # mean-field
    A = np.array([[-(l+kk), kk], [kk, -(l+kk)]]); mm = np.linalg.solve(-A, [s1, s2])
    mf = kk*(mm[0]-mm[1])*np.log(mm[0]/mm[1]) + sum((sv-l*x)*np.log(sv/(l*x)) for sv, x in zip((s1,s2), mm))
    # product Poisson check
    from scipy.stats import poisson
    pp = np.outer(poisson.pmf(np.arange(N+1), mm[0]), poisson.pmf(np.arange(N+1), mm[1])).ravel()
    return ep, mf, np.abs(p-pp).max()
for args in ((3.0, 1.0, 0.5, 1.0), (2.0, 2.0, 0.5, 1.0)):
    ep, mf, dev = stoch_ep(*args)
    print(f"[T7b-stoch] s={args[:2]}, lam={args[2]}, k={args[3]}: stochastic EP {ep:.6f}, mean-field formula {mf:.6f}, max|p - product Poisson| {dev:.1e}")

# --- T7-d: exact slope via eigendecomposition and a Gillespie run on 3 places in a line
G = k - np.diag(k.sum(1) + lam)
tau = 1e-5; C = m[:, None]*expm(tau*G); A = (C - C.T)/tau
Jn = np.zeros((n, n))
for i, j in E: Jn[i, j] = m[i]-m[j]; Jn[j, i] = -Jn[i, j]
print(f"[T7d] tau=1e-5 max|(C-C^T)/tau - J| / max|J| = {abs(A-Jn).max()/abs(Jn).max():.2e}")
s3 = np.array([4.0, 1.0, 0.2]); l3 = 0.5; G3 = np.array([[-1-l3, 1, 0], [1, -2-l3, 1], [0, 1, -1-l3]])
m3 = np.linalg.solve(-G3.T, s3)
N = rng.poisson(m3); t = 0; dt = 0.05; nxt = 50.0; rec = []
while t < 60000:
    R = s3.sum() + N.sum()*l3 + N[0]*1 + N[1]*2 + N[2]*1
    t += rng.exponential(1/R)
    while nxt < t: rec.append(N.copy()); nxt += dt
    x = rng.random()*R
    if x < s3.sum(): N[rng.choice(3, p=s3/s3.sum())] += 1; continue
    x -= s3.sum()
    w = np.array([N[0]*(1+l3), N[1]*(2+l3), N[2]*(1+l3)])
    i = rng.choice(3, p=w/w.sum())
    y = rng.random()*(w[i]/max(N[i],1))
    N[i] -= 1
    if y >= l3:
        if i == 0: N[1] += 1
        elif i == 2: N[1] += 1
        else: N[0 if y < l3+1 else 2] += 1
X = np.array(rec, float); X -= X.mean(0)
lag = int(0.2/dt)
c01 = np.mean(X[:-lag, 0]*X[lag:, 1]); c10 = np.mean(X[:-lag, 1]*X[lag:, 0])
ex = (m3[:, None]*expm(0.2*G3))
print(f"[T7d-MC] 3 places, tau=0.2: C01-C10 sampled {c01-c10:.4f}, exact {ex[0,1]-ex[1,0]:.4f}; net flow 0->1 = {m3[0]-m3[1]:.4f}")
