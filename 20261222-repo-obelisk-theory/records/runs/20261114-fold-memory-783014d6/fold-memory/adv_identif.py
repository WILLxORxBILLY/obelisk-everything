"""Adversary test for Theorem 5 (sec. 8.3): does the folded memory determine each column's
unbranched (Jacobi) hidden representative?  Two columns joined only through their visible cells.
Agent-written, adversary pass, 2026-11-14; scratch only."""
import numpy as np
from scipy.linalg import expm


def column_path(nu_t, rates):
    """A path column t - u1 - ... with stationary visible fraction nu_t realising a given set of
    nonzero relaxation rates with equal weights at t: build the Jacobi matrix from the measure
    nu_t*delta_0 + (1-nu_t)/k * sum delta_{-rate}, by Lanczos on a diagonal matrix."""
    lam = np.r_[0.0, -np.asarray(rates, float)]
    wts = np.r_[nu_t, np.full(len(rates), (1 - nu_t) / len(rates))]
    D = np.diag(lam)
    q = np.sqrt(wts)
    Qs, al, be = [q], [], []
    for k in range(len(lam)):
        w = D @ Qs[k]
        al.append(Qs[k] @ w)
        w = w - al[k] * Qs[k] - (be[k - 1] * Qs[k - 1] if k > 0 else 0)
        for qq in Qs:
            w = w - (qq @ w) * qq
        if k < len(lam) - 1:
            be.append(np.linalg.norm(w)); Qs.append(w / be[k])
    T = np.diag(al) + np.diag(be, 1) + np.diag(be, -1)
    ev, EV = np.linalg.eigh(T)
    v0 = EV[:, np.argmax(ev)]; v0 *= np.sign(v0[0])
    A = np.diag(v0) @ T @ np.diag(1 / v0)
    assert abs(A.sum(0)).max() < 1e-10 and (A - np.diag(np.diag(A))).min() > -1e-10
    return A, v0 ** 2


def system(cols, kh):
    sizes = [c[0].shape[0] for c in cols]
    off = np.r_[0, np.cumsum(sizes)]
    n = off[-1]
    G = np.zeros((n, n)); pi = np.zeros(n); f = np.zeros(n, int)
    for z, (A, p) in enumerate(cols):
        G[off[z]:off[z + 1], off[z]:off[z + 1]] = A
        pi[off[z]:off[z + 1]] = p; f[off[z]:off[z + 1]] = z
    for z in range(len(cols) - 1):
        s, t = off[z], off[z + 1]
        G[t, s] += kh; G[s, s] -= kh; G[s, t] += kh; G[t, t] -= kh
    pi /= pi.sum()
    P = np.zeros((len(cols), n)); P[f, np.arange(n)] = 1
    return G, P, pi


def lift(P, pi):
    return (pi[:, None] * P.T) / (P @ pi)[None, :]


def jointk(G, P, pi, h, k):
    Ph = expm(h * G); m = P.shape[0]
    vecs = {(a,): P[a] * pi for a in range(m)}
    for _ in range(k - 1):
        new = {}
        for key, v in vecs.items():
            w = Ph @ v
            for c in range(m):
                new[key + (c,)] = P[c] * w
        vecs = new
    J = np.zeros((m,) * k)
    for key, v in vecs.items():
        J[key] = v.sum()
    return J


def kernel(G, P, pi, zs):
    R = lift(P, pi); n = G.shape[0]; Q = np.eye(n) - R @ P
    N, M, H = P @ G @ Q, Q @ G @ R, Q @ G @ Q
    return [N @ np.linalg.pinv(z * np.eye(n) - H) @ M for z in zs], P @ G @ R


nu, kh, h = 0.4, 0.7, 0.5
la, lb = 1.3, 5.0
zs = [0.3, 1.0, 2.5 + 1j, 7.0]
cases = {
    "S1: col1 2-cell rate la, col2 2-cell rate lb": [column_path(nu, [la]), column_path(nu, [lb])],
    "S2: col1 2-cell rate lb, col2 2-cell rate la": [column_path(nu, [lb]), column_path(nu, [la])],
    "S3: both columns 3-cell paths, rates {la, lb}": [column_path(nu, [la, lb]), column_path(nu, [la, lb])],
}
res = {}
for name, cols in cases.items():
    G, P, pi = system(cols, kh)
    R = lift(P, pi)
    tf = [P @ np.linalg.solve(z * np.eye(G.shape[0]) - G, R) for z in zs]
    K, Gb = kernel(G, P, pi, zs)
    res[name] = dict(tf=tf, K=K, Gb=Gb, J2=jointk(G, P, pi, h, 2), J3=jointk(G, P, pi, h, 3),
                     J5=jointk(G, P, pi, h, 5), n=G.shape[0], A1=cols[0][0])
    print(name, "| cells", G.shape[0], "| column-1 hidden rates",
          np.round(np.sort(-np.linalg.eigvals(cols[0][0]).real)[1:], 4))
names = list(cases)
for i in range(len(names)):
    for j in range(i + 1, len(names)):
        a, b = res[names[i]], res[names[j]]
        dtf = max(abs(x - y).max() for x, y in zip(a["tf"], b["tf"]))
        dK = max(abs(x - y).max() for x, y in zip(a["K"], b["K"]))
        print(f"{names[i][:2]} vs {names[j][:2]}: transfer fn diff {dtf:.1e}; kernel diff {dK:.1e}; "
              f"Gbar diff {abs(a['Gb'] - b['Gb']).max():.1e}; 2-time law diff {abs(a['J2'] - b['J2']).max():.1e}; "
              f"3-time {abs(a['J3'] - b['J3']).max():.1e}; 5-time {abs(a['J5'] - b['J5']).max():.1e}")


def cmi3(J):
    Pb, Pab, Pbc = J.sum((0, 2)), J.sum(2), J.sum(0)
    t = 0.0
    for a in range(J.shape[0]):
        for b in range(J.shape[1]):
            if Pab[a, b] > 0:
                p = J[a, b] / Pab[a, b]; q = Pbc[b] / Pb[b]; mk = p > 0
                t += Pab[a, b] * float((p[mk] * np.log(p[mk] / q[mk])).sum())
    return t


for name in names:
    print(f"{name[:2]}: stationary one-step CMI I(Z2;Z0|Z1) = {cmi3(res[name]['J3']):.6e}")
