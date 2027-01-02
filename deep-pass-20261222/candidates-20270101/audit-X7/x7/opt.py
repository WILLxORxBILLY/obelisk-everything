"""Optimization tools: analytic gradients of G(diag(p), E Theta E) in p and Theta, projected gradient descent,
2 x 2 closed form and exact paired minimum by enumeration of perfect matchings."""
import numpy as np
from common import *

def G_and_grads(p, Th):
    """Returns G, dG/dp (vector), dG/dTheta (antisymmetric matrix), at P = diag(p), W = E Th E, E = diag(sqrt(1-p))."""
    n = len(p); I = np.eye(n)
    e = np.sqrt(np.clip(1 - p, 0, None))
    W = e[:, None] * Th * e[None, :]
    P = np.diag(p); U = W - P
    M1 = I + U @ U.T; M2 = I + W; M3 = I - U
    s1, l1 = np.linalg.slogdet(M1); s2, l2 = np.linalg.slogdet(M2); s3, l3 = np.linalg.slogdet(M3)
    g = -0.5 * (l1 - l2 - l3)
    A = np.linalg.solve(M1, U)             # M1^-1 U
    B = np.linalg.inv(M2).T
    C = np.linalg.inv(M3).T
    dGdU = -0.5 * (2 * A + C)              # through U (log det M1 and log det M3)
    dGdW_direct = 0.5 * B                  # through log det(I + W)
    gW = dGdU + dGdW_direct                # total derivative wrt W (dU = dW)
    gP = -dGdU                             # dU = -dP
    gTh = e[:, None] * gW * e[None, :]
    gTh = (gTh - gTh.T) / 2
    # dW_jk/dp_i: W_jk = e_j Th_jk e_k, de_i/dp_i = -1/(2 e_i)
    with np.errstate(divide='ignore', invalid='ignore'):
        de = np.where(e > 0, -0.5 / e, 0.0)
    gp = np.diag(gP).copy()
    # sum_jk gW_jk Th_jk (de_j e_k delta_ij + e_j de_k delta_ik)
    gp += de * ((gW * Th) @ e) + de * ((gW * Th).T @ e)
    return g, gp, gTh

def ratio_and_grads(p, Th):
    g, gp, gTh = G_and_grads(p, Th)
    t = np.sum(p - p * p) / 4
    gt = (1 - 2 * p) / 4
    r = g / t
    return r, (gp - r * gt) / t, gTh / t, g, t

# ---------------- 2 x 2 closed form (the coordinating lane's L = num/den, x = w^2)
def g2_of_x(p, q, x):
    D = (1 + x) * ((1 + p) * (1 + q) + x)
    N = (1 + p * p) * (1 + q * q) + 2 * x * (1 + p * q) + x * x
    return 0.5 * np.log(D / N)

def g2_min(p, q):
    """min over x in [0, (1-p)(1-q)] of G_2(p, q, x); returns (value, x*)."""
    xmax = (1 - p) * (1 - q)
    beta = 1 + (1 + p) * (1 + q); gamma = (1 + p) * (1 + q); mu = 2 * (1 + p * q); nu = (1 + p * p) * (1 + q * q)
    a2 = mu - beta; a1 = 2 * (nu - gamma); a0 = beta * nu - gamma * mu
    cands = [0.0, xmax]
    if abs(a2) > 1e-300:
        disc = a1 * a1 - 4 * a2 * a0
        if disc >= 0:
            for r in ((-a1 + np.sqrt(disc)) / (2 * a2), (-a1 - np.sqrt(disc)) / (2 * a2)):
                if 0 < r < xmax: cands.append(r)
    elif abs(a1) > 0:
        r = -a0 / a1
        if 0 < r < xmax: cands.append(r)
    vals = [g2_of_x(p, q, x) for x in cands]
    k = int(np.argmin(vals))
    return vals[k], cands[k]

def perfect_matchings(idx):
    if not idx:
        yield []
        return
    a = idx[0]
    for j in range(1, len(idx)):
        rest = idx[1:j] + idx[j + 1:]
        for m in perfect_matchings(rest):
            yield [(a, idx[j])] + m

_pm_cache = {}
def paired_min(p):
    n = len(p)
    if n not in _pm_cache:
        _pm_cache[n] = list(perfect_matchings(list(range(n))))
    table = {}
    for i in range(n):
        for j in range(i + 1, n):
            table[(i, j)] = g2_min(p[i], p[j])
    best = np.inf; bestm = None
    for m in _pm_cache[n]:
        v = sum(table[e][0] for e in m)
        if v < best:
            best, bestm = v, m
    Th = np.zeros((n, n))
    for (i, j) in bestm:
        x = table[(i, j)][1]; xmax = (1 - p[i]) * (1 - p[j])
        th = np.sqrt(x / xmax) if xmax > 0 else 0.0
        Th[i, j] = th; Th[j, i] = -th
    return best, bestm, Th

# ---------------- projected gradient descent over Theta (fixed p) with Armijo backtracking
def pgd_theta(p, Th0, iters=3000, tol=1e-13, step0=1.0):
    Th = proj_ball_antisym(Th0)
    g, _, gTh = G_and_grads(p, Th)
    step = step0
    for it in range(iters):
        while True:
            Tn = proj_ball_antisym(Th - step * gTh)
            gn, _, gThn = G_and_grads(p, Tn)
            dec = np.sum(gTh * (Th - Tn))
            if gn <= g - 1e-4 * dec or step < 1e-14:
                break
            step *= 0.5
        if g - gn < tol and np.linalg.norm(Tn - Th) < 1e-10:
            Th, g, gTh = Tn, gn, gThn
            break
        Th, g, gTh = Tn, gn, gThn
        step = min(step * 2.0, 1e3)
    return g, Th

# ---------------- projected gradient descent over (p, Theta) jointly on the ratio
def pgd_ratio(p0, Th0, lo=1e-8, hi=1 - 1e-8, iters=4000, tol=1e-14):
    p = np.clip(p0, lo, hi); Th = proj_ball_antisym(Th0)
    r, gp, gTh, _, _ = ratio_and_grads(p, Th)
    step = 1e-2
    for it in range(iters):
        while True:
            pn = np.clip(p - step * gp, lo, hi); Tn = proj_ball_antisym(Th - step * gTh)
            rn, gpn, gThn, _, _ = ratio_and_grads(pn, Tn)
            dec = np.sum(gp * (p - pn)) + np.sum(gTh * (Th - Tn))
            if rn <= r - 1e-4 * dec or step < 1e-16:
                break
            step *= 0.5
        done = (r - rn < tol)
        p, Th, r, gp, gTh = pn, Tn, rn, gpn, gThn
        if done:
            break
        step = min(step * 2.0, 1e2)
    return r, p, Th

# ---------------- general projected gradient on (p, Theta) for several objectives
def obj_and_grads(p, Th, kind):
    g, gp, gTh = G_and_grads(p, Th)
    t = np.sum(p - p * p) / 4; gt = (1 - 2 * p) / 4
    if kind == 'ratio':
        r = g / t
        return r, (gp - r * gt) / t, gTh / t
    if kind == 'gap2':        # (G - t) / t^2 : second-order sensitive; negative iff violation
        f = (g - t) / t**2
        return f, (gp - gt) / t**2 - 2 * (g - t) * gt / t**3, gTh / t**2
    if kind == 'gap':         # G - t (absolute)
        return g - t, gp - gt, gTh
    raise ValueError(kind)

def pgd(p0, Th0, kind='ratio', lo=1e-8, hi=1 - 1e-8, iters=4000, tol=1e-15, fixp=False):
    p = np.clip(p0, lo, hi); Th = proj_ball_antisym(Th0)
    f, gp, gTh = obj_and_grads(p, Th, kind)
    if fixp: gp = 0 * gp
    step = 1e-2
    for it in range(iters):
        while True:
            pn = np.clip(p - step * gp, lo, hi); Tn = proj_ball_antisym(Th - step * gTh)
            fn, gpn, gThn = obj_and_grads(pn, Tn, kind)
            if fixp: gpn = 0 * gpn
            dec = np.sum(gp * (p - pn)) + np.sum(gTh * (Th - Tn))
            if fn <= f - 1e-4 * dec or step < 1e-16:
                break
            step *= 0.5
        done = (f - fn < tol * max(1.0, abs(f)))
        p, Th, f, gp, gTh = pn, Tn, fn, gpn, gThn
        if done:
            break
        step = min(step * 2.0, 1e2)
    return f, p, Th
