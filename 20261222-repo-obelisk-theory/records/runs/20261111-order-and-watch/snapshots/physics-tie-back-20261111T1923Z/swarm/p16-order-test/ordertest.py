"""Order-only cone test: generators, estimators, Lorentzian MDS, link prediction.

Agent-written (p16-order-test, 2026-11-11). Everything here works on a strict partial
order given as a boolean matrix R with R[i, j] = True meaning "i came before j"
(j builds on i, directly or through others). Timestamps ts are a linear extension
(ts[i] < ts[j] whenever R[i, j]).

Sources followed (opened and read in this session):
  Clough & Evans 2016, arXiv 1408.1274 (Myrheim-Meyer and midpoint-scaling estimators
    applied to intervals of citation DAGs, transitive completion first).
  Clough & Evans 2016/2017, arXiv 1602.03103 (Lorentzian MDS: S timelike = -(longest
    path)^2, spacelike = naive spatial distance, B = -1/2 J S J, one negative eigenvalue
    = time; random DAG shows no eigenvalue gap; AUC of edge reconstruction vs c).
"""
import math
import numpy as np
from scipy.optimize import brentq, minimize
from scipy.special import gammaln

# ----------------------------------------------------------------------------- generators

def sprinkle_cone(n, D, rng, density="uniform"):
    """n points in the solid past cone of an apex A, D = spacetime dimension.

    Model coordinates: height h in [0,1], apex A at h = 1, base radius 1, cone r < 1 - h.
    Time t = h - 1 in [-1, 0]; the cone is |x| <= -t (45 degrees, light speed 1).
    density: 'uniform' (Poisson-like sprinkling, the case the estimators assume) or
             'graded' (density proportional to h, i.e. thinning toward the base).
    Returns (R, ts, coords) with coords[:,0] = t, coords[:,1:] = space.
    """
    pts = []
    while len(pts) < n:
        m = 4 * n
        u = rng.random(m) ** (1.0 / D)           # u = -t = depth below A, density ~ u^(D-1)
        # uniform direction and radius inside a (D-1)-ball of radius u
        g = rng.standard_normal((m, D - 1))
        g /= np.linalg.norm(g, axis=1, keepdims=True)
        rad = u * rng.random(m) ** (1.0 / (D - 1))
        x = g * rad[:, None]
        t = -u
        if density == "graded":
            h = 1.0 + t
            keep = rng.random(m) < np.clip(h, 0, 1)
            t, x = t[keep], x[keep]
        for k in range(len(t)):
            pts.append(np.concatenate([[t[k]], x[k]]))
            if len(pts) >= n:
                break
    P = np.array(pts)
    t = P[:, 0]
    X = P[:, 1:]
    dt = t[None, :] - t[:, None]                   # t_j - t_i
    dx = np.linalg.norm(X[None, :, :] - X[:, None, :], axis=2)
    R = dt > dx
    return R, t.copy(), P


def cube_order(n, k, rng):
    """Product order on n uniform points of [0,1]^k (a polyhedral, k-faceted cone order)."""
    P = rng.random((n, k))
    R = np.all(P[None, :, :] > P[:, None, :], axis=2)
    return R, P.sum(axis=1), P


def close_dag(parents, n):
    """Transitive closure of a DAG whose nodes 0..n-1 are in topological order.
    parents[j] = list of i < j that j builds on directly."""
    R = np.zeros((n, n), dtype=bool)
    for j in range(n):
        ps = parents[j]
        if ps:
            col = np.zeros(n, dtype=bool)
            for p in ps:
                col |= R[:, p]
                col[p] = True
            R[:, j] = col
    return R


def random_dag(n, p, rng):
    """Erdos-Renyi DAG on a random order (index order), transitively closed
    (the random DAG of Clough & Evans 2016, footnote 3)."""
    parents = [list(np.nonzero(rng.random(j) < p)[0]) for j in range(n)]
    return close_dag(parents, n), np.arange(n, dtype=float), None


def price_dag(n, m, rng, pref=0.6):
    """Cumulative-advantage citation model (Price), closed. With prob pref an edge goes to
    an earlier node chosen proportionally to in-degree+1, otherwise uniformly."""
    indeg = np.zeros(n)
    parents = [[] for _ in range(n)]
    for j in range(1, n):
        k = min(m, j)
        chosen = set()
        while len(chosen) < k:
            if rng.random() < pref:
                w = indeg[:j] + 1.0
                i = int(rng.choice(j, p=w / w.sum()))
            else:
                i = int(rng.integers(j))
            chosen.add(i)
        parents[j] = sorted(chosen)
        for i in chosen:
            indeg[i] += 1
    return close_dag(parents, n), np.arange(n, dtype=float), None


def drop_links(R, frac, rng):
    """Delete a random fraction of covering links (incomplete records), then re-close."""
    n = R.shape[0]
    Rf = R.astype(np.float32)
    links = R & ~((Rf @ Rf) > 0)
    keep = links & (rng.random((n, n)) >= frac)
    return keep


def reclose_links(links, ts):
    n = links.shape[0]
    order = np.argsort(ts)
    pos = np.empty(n, int)
    pos[order] = np.arange(n)
    parents = [[] for _ in range(n)]
    for i, j in zip(*np.nonzero(links)):
        parents[pos[j]].append(pos[i])
    Rs = close_dag(parents, n)
    R = np.zeros_like(Rs)
    R[np.ix_(order, order)] = Rs
    return R


def covering_links(R):
    Rf = R.astype(np.float32)
    return R & ~((Rf @ Rf) > 0)

# ----------------------------------------------------------------------------- estimators

def mm_fraction(D):
    """Expected ordering fraction of an interval in D-dim Minkowski (Myrheim-Meyer):
    r(D) = 2 f(D) = Gamma(D+1) Gamma(D/2) / (2 Gamma(3D/2)).  r(2)=1/2, r(4)=1/10."""
    return math.exp(gammaln(D + 1) + gammaln(D / 2) - math.log(2) - gammaln(1.5 * D))


def mm_dimension(Rsub):
    n = Rsub.shape[0]
    if n < 3:
        return float("nan")
    r = Rsub.sum() / (n * (n - 1) / 2)
    lo, hi = 1.0001, 20.0
    if r >= mm_fraction(lo):
        return lo
    if r <= mm_fraction(hi):
        return hi
    return brentq(lambda D: mm_fraction(D) - r, lo, hi)


def longest_paths(R, ts):
    """L[i,j] = number of links in the longest chain from i to j (0 if unrelated)."""
    n = R.shape[0]
    order = np.argsort(ts, kind="stable")
    Rs = R[np.ix_(order, order)]
    L = np.zeros((n, n), dtype=np.int32)
    for k in range(n):
        col = Rs[:, k]
        if not col.any():
            continue
        prev = L[:, :k] * Rs[:k, k][None, :]       # L[i,m] for m < k with m < k in order
        best = prev.max(axis=1) if k > 0 else np.zeros(n, np.int32)
        L[:, k] = np.where(col, best + 1, 0)
    inv = np.empty(n, int)
    inv[order] = np.arange(n)
    return L[np.ix_(inv, inv)]


def interval_members(R, a, b):
    inner = np.nonzero(R[a, :] & R[:, b])[0]
    return inner


def midpoint_dimension(R, ts, a, b):
    idx = np.concatenate([[a], interval_members(R, a, b), [b]])
    Rs = R[np.ix_(idx, idx)]
    L = longest_paths(Rs, ts[idx])
    n_int = len(idx) - 2
    Lab = L[0, -1]
    best = -1
    for c in range(1, len(idx) - 1):
        if L[0, c] + L[c, -1] == Lab:
            n1 = int((Rs[0, :] & Rs[:, c]).sum())
            n2 = int((Rs[c, :] & Rs[:, -1]).sum())
            best = max(best, min(n1, n2))
    if best <= 0:
        return float("nan")
    return math.log2(n_int / best)

# ----------------------------------------------------------------------------- Lorentzian MDS

def separation_matrix(R, ts):
    """Clough-Evans separations: timelike -L^2 (longest path), spacelike +L_kl^2 with
    (l,k) the pair in the common past/future of (i,j) minimising the longest path between
    them (naive spatial distance); fallback = longest path in the whole set."""
    n = R.shape[0]
    L = longest_paths(R, ts).astype(float)
    Lmax = L.max()
    S = np.zeros((n, n))
    rel = R | R.T
    S[rel] = -(np.maximum(L, L.T)[rel]) ** 2
    BIG = 1e9
    Lm = np.where(R, L, BIG)                         # only related l<k pairs usable
    for i in range(n):
        Pi = R[:, i]
        Fi = R[i, :]
        for j in range(i + 1, n):
            if rel[i, j]:
                continue
            cp = np.nonzero(Pi & R[:, j])[0]
            cf = np.nonzero(Fi & R[j, :])[0]
            if len(cp) == 0 or len(cf) == 0:
                d = Lmax
            else:
                d = Lm[np.ix_(cp, cf)].min()
                if d >= BIG:
                    d = Lmax
            S[i, j] = S[j, i] = d * d
    return S


def lmds(R, ts):
    S = separation_matrix(R, ts)
    n = S.shape[0]
    J = np.eye(n) - np.ones((n, n)) / n
    B = -0.5 * J @ S @ J
    w, V = np.linalg.eigh(B)
    return w, V


def signature_stats(w):
    """Spatial-gap statistic G and time-dominance statistic T from LMDS eigenvalues.
    G = log(l2/l3) - max(log(l1/l2), log(l3/l4)) over positive eigenvalues l1>=l2>=...
        (positive when the clearest gap sits after exactly two spatial directions)
    T = log(|m1|/|m2|) over negative eigenvalues m1 <= m2 <= ... (one dominant time)."""
    pos = np.sort(w[w > 0])[::-1]
    neg = np.sort(w[w < 0])
    if len(pos) < 4 or len(neg) < 2:
        return float("nan"), float("nan"), -1
    l = pos[:5]
    ratios = np.log(l[:-1] / l[1:])
    G = ratios[1] - max(ratios[0], ratios[2])
    T = math.log(abs(neg[0]) / abs(neg[1]))
    kstar = int(np.argmax(ratios[:4])) + 1
    return G, T, kstar


def embed(R, ts, dim_space=2):
    """Coordinates (time, space...) from Lorentzian MDS, time oriented with ts."""
    w, V = lmds(R, ts)
    i_t = int(np.argmin(w))
    t = V[:, i_t] * math.sqrt(abs(w[i_t]))
    if np.corrcoef(t, ts)[0, 1] < 0:
        t = -t
    order = np.argsort(w)[::-1]
    X = np.stack([V[:, order[k]] * math.sqrt(max(w[order[k]], 0)) for k in range(dim_space)], 1)
    return t, X, w

# ----------------------------------------------------------------------------- link prediction

def auc(scores, labels):
    scores = np.asarray(scores, float)
    labels = np.asarray(labels, bool)
    npos, nneg = labels.sum(), (~labels).sum()
    if npos == 0 or nneg == 0:
        return float("nan")
    ranks = np.empty(len(scores))
    order = np.argsort(scores, kind="mergesort")
    s = scores[order]
    r = np.arange(1, len(s) + 1, dtype=float)
    # average ties
    i = 0
    while i < len(s):
        j = i
        while j + 1 < len(s) and s[j + 1] == s[i]:
            j += 1
        r[i:j + 1] = (i + j + 2) / 2.0
        i = j + 1
    ranks[order] = r
    return (ranks[labels].sum() - npos * (npos + 1) / 2) / (npos * nneg)


def fit_c(t, X, R, rng, m=20000):
    n = len(t)
    i = rng.integers(n, size=m)
    j = rng.integers(n, size=m)
    ok = i != j
    i, j = i[ok], j[ok]
    lab = R[i, j] | R[j, i]
    dt = np.abs(t[i] - t[j])
    dx = np.linalg.norm(X[i] - X[j], axis=1)
    best, bc = -1, 1.0
    for c in np.exp(np.linspace(-2, 2, 81)):
        pred = c * dt > dx
        tpr = (pred & lab).sum() / max(lab.sum(), 1)
        tnr = (~pred & ~lab).sum() / max((~lab).sum(), 1)
        if tpr + tnr > best:
            best, bc = tpr + tnr, c
    return bc


def earliest_join(tp, Xp, c):
    f = lambda y: np.max(tp + np.linalg.norm(Xp - y[None, :], axis=1) / c)
    y0 = Xp.mean(axis=0)
    res = minimize(f, y0, method="Nelder-Mead", options={"xatol": 1e-6, "fatol": 1e-8})
    return f(res.x), res.x


def link_prediction(R, ts, rng, test_frac=0.1, obs_frac=0.5, recent_frac=0.2, refine=True):
    """Time-split held-out link prediction on one closed interval (R, ts restricted).
    Returns dict with AUC of the geometric predictor and two baselines."""
    n = R.shape[0]
    order = np.argsort(ts)
    a, b = order[0], order[-1]
    interior = order[1:-1]
    ntest = max(5, int(round(test_frac * len(interior))))
    test = interior[-ntest:]
    train = np.concatenate([[a], interior[:-ntest], [b]])
    tr_set = np.zeros(n, bool)
    tr_set[train] = True
    links = covering_links(R)
    Rt = R[np.ix_(train, train)]
    t_emb, X_emb, w = embed(Rt, ts[train], 2)
    c = fit_c(t_emb, X_emb, Rt, rng)
    if refine:
        t_emb, X_emb = refine_embedding(Rt, ts[train], t_emb, X_emb, c)
        c = 1.0
    Pprod = refine_product(Rt, ts[train]) if refine else None
    pos_in_train = {g: k for k, g in enumerate(train)}
    # persistence baseline: links received from the most recent part of training time
    tr_interior = interior[:-ntest]
    tcut = np.quantile(ts[tr_interior], 1 - recent_frac)
    recent_src = tr_interior[ts[tr_interior] >= tcut]
    recent_pop = links[:, recent_src].sum(axis=1).astype(float)
    S_g, S_p, S_t, S_q, Y = [], [], [], [], []
    for x in test:
        par = [p for p in np.nonzero(links[:, x])[0] if tr_set[p] and p != a]
        if len(par) < 2:
            continue
        par = np.array(par)
        k = max(1, int(math.ceil(obs_frac * len(par))))
        obs = rng.choice(par, size=k, replace=False)
        implied = np.zeros(n, bool)
        for p in obs:
            implied |= R[:, p]
            implied[p] = True
        cand = [j for j in train if j not in (a, b) and not implied[j] and ts[j] < ts[x]]
        if len(cand) < 2:
            continue
        cand = np.array(cand)
        oi = np.array([pos_in_train[p] for p in obs])
        tstar, ystar = earliest_join(t_emb[oi], X_emb[oi], c)
        ci = np.array([pos_in_train[j] for j in cand])
        g = c * (tstar - t_emb[ci]) - np.linalg.norm(X_emb[ci] - ystar[None, :], axis=1)
        S_g.extend(g)
        if Pprod is not None:
            joinq = Pprod[oi].max(axis=0)                  # product-order join of parents
            S_q.extend((joinq[None, :] - Pprod[ci]).min(axis=1))
        S_p.extend(recent_pop[cand])
        S_t.extend(-ts[cand])
        Y.extend(R[cand, x])
    Y = np.array(Y, bool)
    out = {"n_pairs": int(len(Y)), "n_pos": int(Y.sum()),
           "auc_geom": auc(S_g, Y), "auc_persist": auc(S_p, Y), "auc_time": auc(S_t, Y)}
    out["lift"] = out["auc_geom"] - max(out["auc_persist"], out["auc_time"])
    if S_q:
        out["auc_prod"] = auc(S_q, Y)
        out["round_vs_prod"] = out["auc_geom"] - out["auc_prod"]
    return out

# ----------------------------------------------------------------------------- world-level test

def interval_sizes(R):
    Rf = R.astype(np.float32)
    C = Rf @ Rf
    return np.where(R, C, -1)


def pick_intervals(C, lo, hi, k, rng):
    a, b = np.nonzero((C >= lo) & (C <= hi))
    if len(a) == 0:
        return []
    sel = rng.choice(len(a), size=min(k, len(a)), replace=False)
    return [(int(a[s]), int(b[s])) for s in sel]


PROTOCOL = dict(dim_lo=120, dim_hi=180, n_dim=20, n_mds=6, lp_lo=300, lp_hi=420)


def world_statistics(R, ts, rng, proto=PROTOCOL):
    C = interval_sizes(R)
    iv = pick_intervals(C, proto["dim_lo"], proto["dim_hi"], proto["n_dim"], rng)
    res = {"n_dim_intervals": len(iv)}
    if len(iv) < proto["n_dim"]:
        res["status"] = "NO_RESULT_insufficient_intervals"
        return res
    dmm, dmid, G, T, ks = [], [], [], [], []
    for q, (a, b) in enumerate(iv):
        inner = interval_members(R, a, b)
        dmm.append(mm_dimension(R[np.ix_(inner, inner)]))
        dmid.append(midpoint_dimension(R, ts, a, b))
        if q < proto["n_mds"]:
            idx = np.concatenate([[a], inner, [b]])
            w, _ = lmds(R[np.ix_(idx, idx)], ts[idx])
            g, t, k = signature_stats(w)
            G.append(g); T.append(t); ks.append(k)
    res.update(T1_mm=float(np.median(dmm)), T2_mid=float(np.nanmedian(dmid)),
               T3_gap=float(np.median(G)), T4_time=float(np.median(T)),
               kstar_frac2=float(np.mean(np.array(ks) == 2)),
               mm_iqr=float(np.subtract(*np.percentile(dmm, [75, 25]))))
    ivl = pick_intervals(C, proto["lp_lo"], proto["lp_hi"], 1, rng)
    if not ivl:
        res["status"] = "NO_RESULT_no_linkpred_interval"
        return res
    a, b = ivl[0]
    idx = np.concatenate([[a], interval_members(R, a, b), [b]])
    lp = link_prediction(R[np.ix_(idx, idx)], ts[idx], rng)
    res.update({"T5_lift": lp["lift"], "T6_round": lp.get("round_vs_prod", float("nan")),
                **{"lp_" + k: v for k, v in lp.items()}})
    res["status"] = "OK"
    return res


def add_top(R, ts):
    """Append one element above every other (for the cone sprinkle this is the apex A
    itself; for the other orders a record that builds on everything)."""
    n = R.shape[0]
    R2 = np.zeros((n + 1, n + 1), dtype=bool)
    R2[:n, :n] = R
    R2[:n, n] = True
    ts2 = np.concatenate([ts, [ts.max() + 1.0]])
    return R2, ts2


def refine_embedding(R, ts, t0, X0, c0, iters=400, tau=0.05, lr=0.02, seed=0):
    """Agent-added step (not in the sources): starting from the Lorentzian-MDS
    coordinates (time rescaled by c0 so that light speed is 1), adjust coordinates so
    that related pairs are inside each other's light cone and unrelated pairs outside,
    by gradient descent (Adam) on sum softplus(-y * s / tau), where for the earlier i
    and later j, s = (t_j - t_i) - |x_j - x_i| and y = +1 if related, -1 if not.
    Scale is fixed by normalising the time spread to 1 before fitting."""
    n = len(ts)
    t = c0 * t0.copy()
    X = X0.copy()
    sc = t.std() + 1e-12
    t /= sc; X /= sc
    iu, ju = np.triu_indices(n, 1)
    swap = ts[iu] > ts[ju]
    I = np.where(swap, ju, iu); Jn = np.where(swap, iu, ju)   # I earlier than J
    y = np.where(R[I, Jn], 1.0, -1.0)
    wpos = 0.5 / max((y > 0).mean(), 1e-9); wneg = 0.5 / max((y < 0).mean(), 1e-9)
    wt = np.where(y > 0, wpos, wneg)
    P = np.concatenate([t[:, None], X], 1)
    m = np.zeros_like(P); v = np.zeros_like(P)
    b1, b2 = 0.9, 0.999
    for k in range(1, iters + 1):
        dt = P[Jn, 0] - P[I, 0]
        dX = P[Jn, 1:] - P[I, 1:]
        nx = np.linalg.norm(dX, axis=1) + 1e-9
        s = dt - nx
        z = -y * s / tau
        sig = 1.0 / (1.0 + np.exp(-np.clip(z, -50, 50)))      # d softplus(z)/dz
        gs = wt * sig * (-y / tau)                            # dL/ds
        G = np.zeros_like(P)
        np.add.at(G[:, 0], Jn, gs); np.add.at(G[:, 0], I, -gs)
        ux = dX / nx[:, None]
        gX = -gs[:, None] * ux                                # ds/d x_J = -ux
        np.add.at(G[:, 1:], Jn, gX); np.add.at(G[:, 1:], I, -gX)
        G /= len(y)
        m = b1 * m + (1 - b1) * G; v = b2 * v + (1 - b2) * G * G
        P -= lr * (m / (1 - b1 ** k)) / (np.sqrt(v / (1 - b2 ** k)) + 1e-12)
    return P[:, 0], P[:, 1:]


def refine_product(R, ts, k=3, iters=400, tau=0.05, lr=0.02, seed=0):
    """Agent-added rival shape: fit a product-order (k-faceted, polyhedral) cone.
    For earlier i and later j, s = min_m (P_jm - P_im) > 0 iff j above i in every
    coordinate. Same loss and optimiser as refine_embedding; initial coordinates are
    rank-of-timestamp plus small noise, scaled to unit spread."""
    n = len(ts)
    rng = np.random.default_rng(seed)
    base = (np.argsort(np.argsort(ts)) / n)[:, None]
    P = base + 0.05 * rng.standard_normal((n, k))
    iu, ju = np.triu_indices(n, 1)
    swap = ts[iu] > ts[ju]
    I = np.where(swap, ju, iu); Jn = np.where(swap, iu, ju)
    y = np.where(R[I, Jn], 1.0, -1.0)
    wpos = 0.5 / max((y > 0).mean(), 1e-9); wneg = 0.5 / max((y < 0).mean(), 1e-9)
    wt = np.where(y > 0, wpos, wneg)
    m = np.zeros_like(P); v = np.zeros_like(P); b1, b2 = 0.9, 0.999
    rows = np.arange(len(I))
    for it in range(1, iters + 1):
        D = P[Jn] - P[I]
        am = np.argmin(D, axis=1)
        s = D[rows, am]
        z = -y * s / tau
        sig = 1.0 / (1.0 + np.exp(-np.clip(z, -50, 50)))
        gs = wt * sig * (-y / tau)
        G = np.zeros_like(P)
        np.add.at(G, (Jn, am), gs); np.add.at(G, (I, am), -gs)
        G /= len(y)
        m = b1 * m + (1 - b1) * G; v = b2 * v + (1 - b2) * G * G
        P -= lr * (m / (1 - b1 ** it)) / (np.sqrt(v / (1 - b2 ** it)) + 1e-12)
    return P
