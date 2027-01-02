"""T09: the stratum X = 0 (A maximally mixed). (i) The atlas's S equals 2 Tr(P - P^2) there, whatever W, so Theorem 2(a) gives GM2 >= Tr(P-P^2)/8.
(ii) An independent probe of the open sharp bound GM2 >= Tr(P - P^2)/4 (trace form; stronger than the Frobenius form): random + L-BFGS over
contractions with X = 0, mpmath recheck at 60 digits with consistent input. Own code."""
import numpy as np, sys, mpmath as mp
sys.path.insert(0, '.')
from fg import *
from fgx import mp_block
from scipy.optimize import minimize
rng = np.random.default_rng(23)
def build(v, nA, nB):
    a, b = 2*nA, 2*nB
    Ym = v[:a*b].reshape(a, b)
    Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
    G = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]])
    s = np.linalg.norm(G, 2)
    if s > 1: G = G / s
    return G
def parts_of(G, nA):
    a = 2*nA; Ym = G[:a, a:]; P = Ym.T @ Ym
    return P
def ratio_q(v, nA, nB):
    G = build(v, nA, nB); P = parts_of(G, nA)
    t = np.trace(P - P @ P)
    if t < 1e-13: return 10.0
    gm = -0.5*np.log(ratio_thm1(G, nA))
    return gm / (0.25*t)
# (i)
worst = 0
for (nA, nB) in [(1,1),(1,2),(2,2),(2,3),(3,3),(3,2)]:
    a, b = 2*nA, 2*nB
    for t in range(300):
        v = rng.standard_normal(a*b + b*(b-1)//2) * rng.uniform(0.1, 2)
        G = build(v, nA, nB); P = parts_of(G, nA)
        worst = max(worst, abs(rhs_S_from_Gab(G, nA) - 2*np.trace(P - P @ P)))
print('(i) max |S - 2 Tr(P-P^2)| on X = 0: %.2e' % worst)
# (ii)
summary = []
for (nA, nB) in ([(1,1),(1,2),(2,1),(2,2),(1,3),(2,3),(3,2),(3,3)] if len(sys.argv) < 2 else [(1,3),(2,3),(3,2),(3,3)]):
    a, b = 2*nA, 2*nB; dim = a*b + b*(b-1)//2
    best = (np.inf, None)
    for r in range(30):
        v0 = rng.standard_normal(dim) * rng.uniform(0.2, 2)
        res = minimize(ratio_q, v0, args=(nA, nB), method='L-BFGS-B', options=dict(maxiter=500))
        if res.fun < best[0]: best = (res.fun, res.x.copy())
    # mpmath recheck at the best point: rebuild G from the same parameters at 60 digits
    v = best[1]
    with mp.workdps(60):
        Gf = build(v, nA, nB)      # the float scaling decides the point; redo it exactly:
        G = mp.matrix(a+b, a+b)
        Ym = v[:a*b].reshape(a, b); Wm = np.zeros((b, b)); iu = np.triu_indices(b, 1); Wm[iu] = v[a*b:]; Wm = Wm - Wm.T
        raw = np.block([[np.zeros((a, a)), Ym], [-Ym.T, Wm]])
        Gm = mp.matrix(raw.tolist())
        svals = mp.svd_r(Gm, compute_uv=False); smax = max(svals)
        if smax > 1: Gm = Gm / smax
        n2 = a + b; I = mp.eye(n2); y = I - Gm; O = 2*mp.inverse(y) - I; OA = mp_block(O, 0, a, 0, a)
        num = mp.det(mp_block(y, 0, a, 0, a))*mp.det(mp_block(y, a, n2, a, n2)); den = mp.det(0.5*(mp.eye(a) + OA*OA.T))*mp.det(y)
        gm = 0.5*mp.log(num/den)
        Yb = mp_block(Gm, 0, a, a, n2); P = Yb.T*Yb
        tr = sum(P[i, i] for i in range(b)) - sum((P*P)[i, i] for i in range(b))
        r60 = gm/(tr/4)
        eig = sorted([float(mp.re(x)) for x in mp.eig(P)[0]]) if b <= 6 else []
    print('(nA,nB)=(%d,%d)  float min GM2/(Tr(P-P^2)/4) = %.6f   mp60 = %s   spectrum of P at the minimizer: %s   ||W|| = %.3f' % (nA, nB, best[0], mp.nstr(r60, 10), np.round(np.real(eig), 6), np.linalg.norm(Gf[a:, a:], 2)), flush=True)
    summary.append((nA, nB, best[0], float(r60)))
print(summary)
