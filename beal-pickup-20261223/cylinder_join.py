"""Join the Beal entropy frame (section 7) to the angular quarter turn on the matched cylinder.

Cylinder (engine/arena/hosts.py, MatchedCylinder): sites (i, j), i radial bin, j depth bin,
volume r_i = (2i+1)/(2n), conductance (i+1)/n between (i,j),(i+1,j) and r_i between
(i,j),(i,j+1).  Law pi proportional to volume.  Record U = unordered pair {i, j} (a reading
picks one coordinate with a fair coin).  R = stationary split inside U, K = I - R.
Tick W = I + tau L (L the flux generator), tau = largest value that keeps W stochastic.
Coordinates: v = p / sqrt(pi), so R, K are orthogonal projections and W is symmetric.
"""
import numpy as np, itertools, sys
from fractions import Fraction as Fr

def cylinder(n):
    sites = [(i, j) for i in range(n) for j in range(n)]
    idx = {s: k for k, s in enumerate(sites)}
    vol = np.array([(2 * i + 1) / (2 * n) for i, j in sites])
    N = len(sites); Lm = np.zeros((N, N))
    def link(a, b, c):
        Lm[idx[a], idx[b]] += c / vol[idx[b]]; Lm[idx[b], idx[a]] += c / vol[idx[a]]
        Lm[idx[a], idx[a]] -= c / vol[idx[a]]; Lm[idx[b], idx[b]] -= c / vol[idx[b]]
    for i, j in sites:
        if i + 1 < n: link((i, j), (i + 1, j), (i + 1) / n)
        if j + 1 < n: link((i, j), (i, j + 1), (2 * i + 1) / (2 * n))
    pi = vol / vol.sum()
    tau = 1 / max(-Lm[k, k] for k in range(N))
    Wm = np.eye(N) + tau * Lm                              # on measures
    s = np.sqrt(pi)
    W = np.diag(1 / s) @ Wm @ np.diag(s)                   # p -> W p in v = p / sqrt(pi)
    fib = {}
    for k, (i, j) in enumerate(sites): fib.setdefault((min(i, j), max(i, j)), []).append(k)
    R = np.zeros((N, N))
    for ks in fib.values():
        u = s[ks] / np.linalg.norm(s[ks]); R[np.ix_(ks, ks)] = np.outer(u, u)
    return sites, pi, tau, Wm, W, R, fib, s

def active(C, tol=1e-10):
    U_, sv, Vt = np.linalg.svd(C)
    k = int((sv > tol * max(1, sv.max())).sum())
    return U_[:, :k], sv[:k], Vt[:k].T

out = []
for n in (2, 3, 4, 5):
    sites, pi, tau, Wm, W, R, fib, s = cylinder(n)
    N = len(sites); I = np.eye(N); K = I - R
    assert np.abs(W - W.T).max() < 1e-12 and (Wm >= -1e-15).all()
    C = R @ W @ K
    Uc, sv, Vc = active(C)
    hid = int(round(np.trace(K)))
    # 1. replay of the angular construction: J = Z (V + V*), V polar part of C
    V = Uc @ Vc.T; X = V + V.T; Z = R - K; J = Z @ X
    Pact = Uc @ Uc.T + Vc @ Vc.T
    print(f"n={n}: hidden dimension {hid}; crossing C = R W K has rank {len(sv)} (injective on hidden: {len(sv) == hid}); "
          f"|J^2 + I| on the active span = {np.abs(J @ J + Pact).max():.1e}")
    # 2. the tick is the compression of a mirror: two-time experiment, swap the two times
    pairs = list(itertools.product(range(N), repeat=2))
    mu = np.array([pi[a] * Wm[b, a] for a, b in pairs])     # (x0, x1) = (a, b)
    keep = mu > 1e-15
    P2 = [p for p, k in zip(pairs, keep) if k]; mu2 = mu[keep]; M = len(P2); pos = {p: k for k, p in enumerate(P2)}
    sym = np.abs(mu2 - np.array([mu[a * N + b] if False else mu2[pos[(b, a)]] for a, b in P2])).max()
    S = np.zeros((M, M))
    for k, (a, b) in enumerate(P2): S[k, pos[(b, a)]] = 1.0          # f(x0,x1) -> f(x1,x0), in L2(mu) coordinates
    iota = np.zeros((M, N))
    for k, (a, b) in enumerate(P2): iota[k, a] = np.sqrt(mu2[k] / pi[a])
    comp = iota.T @ S @ iota
    print(f"      two-time law is symmetric (detailed balance): {sym:.1e}; the time swap S is a reflection: "
          f"|S^2 - I| = {np.abs(S @ S - np.eye(M)).max():.1e}; |compression of S to time-0 functions - W| = {np.abs(comp - W).max():.1e}")
    # S = 2 Q - I with Q = average over the order of the two times (a record: forget which time is which)
    Q = (np.eye(M) + S) / 2
    print(f"      Q = (I + S)/2 is the record 'forget which time came first': idempotent {np.abs(Q @ Q - Q).max():.1e}, symmetric {np.abs(Q - Q.T).max():.1e}")
    # 3. a sign reading cannot do this: its compression is diagonal
    worst = 0.0
    rng = np.random.default_rng(n)
    for _ in range(50):
        g = rng.choice([-1.0, 1.0], size=M)
        cg = iota.T @ np.diag(g) @ iota
        worst = max(worst, np.abs(cg - np.diag(np.diag(cg))).max())
    print(f"      any sign reading on the two-time cases compresses to a diagonal operator (largest off-diagonal entry over 50 random readings: {worst:.1e}); W is not diagonal")
    # 4. the split of the unresolved variance of the time swap across the time-0 record
    Phat = iota @ R @ iota.T
    worstsplit = 0.0
    for t in range(6):
        f = R @ rng.standard_normal(N); f /= np.linalg.norm(f)
        F = iota @ f
        unres = np.linalg.norm((np.eye(M) - Phat) @ S @ F) ** 2
        ang = np.linalg.norm(K @ W @ f) ** 2
        loss = 1 - np.linalg.norm(W @ f) ** 2
        worstsplit = max(worstsplit, abs(unres - ang - loss))
    print(f"      for visible f: unresolved variance of the time swap = |K W f|^2 (angular part) + 1 - |W f|^2 (one-tick loss): largest error {worstsplit:.1e}")
    # 5. the native sign reading exterior/interior and its angles
    X0 = np.array([1.0 if i > j else (-1.0 if i < j else 1.0) for i, j in sites])
    T0 = np.diag(X0)
    _, sa, _ = active(K @ T0 @ R)
    gmam = sorted(2 * np.sqrt((2*i+1) * (2*j+1)) / ((2*i+1) + (2*j+1)) for i in range(n) for j in range(i + 1, n))
    print(f"      exterior/interior sign: its crossing K T R has {len(sa)} singular values, equal to 2 sqrt(r_i r_j)/(r_i + r_j): "
          f"{np.allclose(sorted(sa), gmam)}; it spans the hidden space: {np.linalg.matrix_rank(K @ T0 @ R, tol=1e-10) == hid}")
    ratios = np.sort(sv / tau)
    print(f"      tick crossing values / tau: {np.round(ratios, 5).tolist()}")
    print(f"      sign-reading angles sin a:  {np.round(gmam, 5).tolist()}")
    # can the tick crossing values be the angles of ANY sign reading on the native cases with the native record?
    # each off-diagonal fibre gives sin a = gm/am or 0; so the set of available values is fixed:
    cands = set(np.round(gmam, 9))
    sc = [np.sort(sv / sv.max())]
    best = min(np.abs(np.sort(np.array(combo) / max(combo)) - sc[0]).max()
               for combo in itertools.combinations_with_replacement(gmam, len(sv))) if len(sv) <= 6 else None
    print(f"      closest match of the tick's normalised crossing values by normalised sign-reading angles: max gap {best if best is None else round(best, 4)}")

    # 6. the angles of the pair (record at time 0, time swap): cos a = eigenvalues of R W R on visible functions
    vis = active(R)[0]
    lam, vecs = np.linalg.eigh(vis.T @ W @ vis)
    ang = np.degrees(np.arccos(np.clip(lam, -1, 1)))
    shares = []
    for k in range(len(lam)):
        f = vis @ vecs[:, k]
        tot = 1 - lam[k] ** 2
        if tot > 1e-9: shares.append(np.linalg.norm(K @ W @ f) ** 2 / tot)
    print(f"      angles of (record at time 0, time swap), from cos a = eigenvalues of R W R: "
          f"{np.round(np.sort(ang), 2).tolist()} degrees")
    print(f"      share of each unresolved variance that is the angular part |K W f|^2: from {min(shares):.4f} to {max(shares):.4f}")
