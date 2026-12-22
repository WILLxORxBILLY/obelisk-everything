"""Independent checker for p15 (verifier-written, 2026-11-11).

Run: cd <this verify folder> && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python independent_checks.py

Different methods from the package script:
 Part A: overlap matrix built from exact (analytic) strip integrals, not a 2000-bin grid;
         response from the eigendecomposition, not a matrix inverse; stationary covariance
         from scipy's discrete Lyapunov solver; mode variances measured on a NEW simulation
         (the package read them off the predicted matrix); two-copy overlap with fresh seeds
         and several drives.
 Part B: transfer matrices on the ring (site-dependent couplings and fields), not
         enumeration of 2^10 states; V<q^2> from a 4-state doubled-ring transfer matrix with
         operator insertions (does not use the factorisation it is meant to confirm).
         The random field and pattern are recovered by replaying the package's rng draws
         (draws only, no computation reused).
"""
import numpy as np
from scipy.linalg import solve_discrete_lyapunov

out = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); out.append(s)

# ---------- Part A ----------
n = 12
pl = [(i / n, j / n) for i in range(1, n + 1) for j in range(1, n + 1) if i + j > n]
P = len(pl)
lo = np.array([1 - r for r, h in pl]); hi = np.array([h for r, h in pl])
a = np.maximum(lo[:, None], lo[None, :]); b_ = np.minimum(hi[:, None], hi[None, :])
L = np.clip(b_ - a, 0, None)
M_plain = L
# integral of (1-z) from a to b = (b-a) - (b^2-a^2)/2
M_area = np.where(b_ > a, (b_ - a) - (b_**2 - a**2) / 2, 0.0)
hh = np.array([h for r, h in pl])
for name, M in [("plain", M_plain), ("area", M_area)]:
    lam, V = np.linalg.eigh(M)
    l1, l2 = lam[-1], lam[-2]; v1 = V[:, -1] * np.sign(V[:, -1].sum()); v2 = V[:, -2]
    say(f"[A:{name}] P={P} lambda1={l1:.4f} lambda2={l2:.4f} ratio={l2/l1:.4f} min eig={lam[0]:.2e}")
    say(f"   v1 min={v1.min():.3e} allpos={bool((v1>0).all())}  v2 both signs={bool((v2>1e-12).any() and (v2<-1e-12).any())}"
        f"  corr(v2,h)={abs(np.corrcoef(v2, hh)[0,1]):.3f} (abs; eigenvector sign arbitrary)")
    say(f"   irreducible (all overlaps of place (1,1) >0): {bool((M[pl.index((1.0,1.0))] > 0).all())}; M entrywise >=0: {bool((M>=-1e-15).all())}")
    for frac in [0.5, 0.9, 0.99, 0.999]:
        g = frac / l1
        resp = g / (1 - g * lam)       # eigenvalues of g(I-gM)^-1
        say(f"   g*l1={frac}: top response eigen={resp.max():.4f}")
    # Neumann series entrywise nonneg check at g*l1=0.9
    g = 0.9 / l1
    R = (V * (g / (1 - g * lam))) @ V.T
    say(f"   response matrix entrywise min at g*l1=0.9: {R.min():.3e}")
    # covariance
    g = 0.8 / l1; sig = 0.1
    C_lyap = solve_discrete_lyapunov(g * M, sig**2 * np.eye(P))
    C_formula = sig**2 * (V * (1 / (1 - (g * lam)**2))) @ V.T
    say(f"   Lyapunov vs sigma^2(I-g^2M^2)^-1 rel diff={np.linalg.norm(C_lyap-C_formula)/np.linalg.norm(C_formula):.2e}")
    rng = np.random.default_rng(777)
    T = 200000; burn = 1000; e = np.zeros(P); p1 = []; p2 = []
    A = g * M
    for t in range(T + burn):
        e = A @ e + sig * rng.standard_normal(P)
        if t >= burn: p1.append(v1 @ e); p2.append(v2 @ e)
    say(f"   simulated var mode1={np.var(p1):.4f} (pred {sig**2/(1-0.64):.4f}), mode2={np.var(p2):.4f} (pred {sig**2/(1-(0.8*l2/l1)**2):.4f})")
    # two-copy overlap, fresh drive and seeds
    for seed in [1, 2]:
        r2 = np.random.default_rng(seed)
        bd = 0.05 * r2.standard_normal(P)
        for sc in [0.0, 1.0]:
            e1 = np.zeros(P); e2 = np.zeros(P); s1 = np.zeros(P); s2 = np.zeros(P); TT = 40000
            for t in range(TT + burn):
                e1 = A @ e1 + sc * bd + sig * r2.standard_normal(P)
                e2 = A @ e2 + sc * bd + sig * r2.standard_normal(P)
                if t >= burn: s1 += e1; s2 += e2
            s1 /= TT; s2 /= TT
            pred = np.mean(np.linalg.solve(np.eye(P) - A, sc * bd)**2)
            say(f"   seed {seed} drive {sc}: two-copy q={np.mean(s1*s2):.5f} pred={pred:.5f}")

# ---------- recover package's hvec and xi by replaying its rng draws ----------
rng = np.random.default_rng(20261111)
for _ in range(2):
    for t in range(40000 + 500): rng.standard_normal(P)
    rng.standard_normal(P)  # b
    for sc in range(2):
        for t in range(20000 + 500): rng.standard_normal(P); rng.standard_normal(P)
N = 10
hvec = 0.4 * rng.choice([-1, 1], size=N)
xi = rng.choice([-1, 1], size=N)
say(f"[replay] hvec signs={np.sign(hvec).astype(int).tolist()} xi={xi.tolist()}")

# ---------- Part B: transfer matrices ----------
S = np.array([1.0, -1.0])
def ring_tm(J, h, beta):
    """J[i] couples i,i+1; h[i] field on i. Returns <s_i>, <s_i s_j>."""
    Ts = [np.exp(beta * (J[i] * np.outer(S, S) + h[i] * S[:, None])) for i in range(N)]
    D = np.diag(S)
    def tr_with(ins):
        X = np.eye(2)
        for i in range(N):
            if i in ins: X = X @ D
            X = X @ Ts[i]
        return np.trace(X)
    Z = tr_with(set())
    mi = np.array([tr_with({i}) for i in range(N)]) / Z
    C = np.array([[1.0 if i == j else tr_with({i, j}) / Z for j in range(N)] for i in range(N)])
    return mi, C

def doubled_q2(J, h, beta):
    """<q^2> for two independent copies via a 4-state doubled ring with insertions of s1*s2."""
    S2 = np.array([(a, b) for a in S for b in S])
    Ts = []
    for i in range(N):
        T = np.zeros((4, 4))
        for x, (a1, a2) in enumerate(S2):
            for y, (b1, b2) in enumerate(S2):
                T[x, y] = np.exp(beta * (J[i] * (a1 * b1 + a2 * b2) + h[i] * (a1 + a2)))
        Ts.append(T)
    D = np.diag(S2[:, 0] * S2[:, 1])
    def tr_with(ins):
        X = np.eye(4)
        for i in range(N):
            if i in ins: X = X @ D
            X = X @ Ts[i]
        return np.trace(X)
    Z = tr_with(set())
    tot = sum((1.0 if i == j else tr_with({i, j}) / Z) for i in range(N) for j in range(N))
    return tot / N**2

beta = 0.7
mi, C = ring_tm(np.ones(N), hvec, beta)
say(f"[B] random field: m={mi.mean():+.4f} q_EA={np.mean(mi**2):.4f} m^2={mi.mean()**2:.4f}")
q2 = doubled_q2(np.ones(N), hvec, beta)
say(f"[B] V<q^2> doubled TM={N*q2:.6f}; (1/V)sum<s_is_j>^2={np.sum(C**2)/N:.6f}")
eps = 0.3
miF, CF = ring_tm(np.ones(N), eps * np.ones(N), beta)
Jm = xi * np.roll(xi, -1)
miM, CM = ring_tm(Jm, eps * xi, beta)
say(f"[B] Mattis: m0={miF.mean():.6f} overlap={np.mean(xi*miM):.6f} plain m={miM.mean():+.6f} m0*mean(xi)={miF.mean()*xi.mean():+.6f}")
say(f"[B] Mattis qEA={np.mean(miM**2):.6f} ferro qEA={np.mean(miF**2):.6f} sumC^2 M={np.sum(CM**2):.6f} F={np.sum(CF**2):.6f}")
mi0, C0 = ring_tm(Jm, np.zeros(N), 1.5)
say(f"[B] Mattis zero field beta=1.5: max|<s_i>|={np.abs(mi0).max():.2e} chi_SG={np.sum(C0**2)/N:.4f}")
# analytic check: zero-field ring, <s_i s_j> = (t^d + t^(N-d))/(1+t^N) times gauge signs, t=tanh(beta)
t = np.tanh(1.5)
an = sum(((t**abs(i-j) + t**(N-abs(i-j))) / (1 + t**N))**2 for i in range(N) for j in range(N)) / N
say(f"[B] analytic zero-field ring chi_SG={an:.4f}")
# nematic six-point check
pts = np.vstack([np.eye(3), -np.eye(3)])
Q = sum(np.outer(p, p) for p in pts) / 6 - np.eye(3) / 3
say(f"[C2] six-point Q max|entry|={np.abs(Q).max():.2e}")
open("independent_checks.out", "w").write("\n".join(out) + "\n")
