"""Adversary tests for Theorem 1 (sec. 3) and the lattice first-order factor (sec. 4.3).
Agent-written, adversary pass, 2026-11-14; scratch only."""
import numpy as np
from scipy.linalg import expm, null_space

rng = np.random.default_rng(7)


def lattice(Mlev, kh_fn, up_fn, down_fn):
    cells = [(i, j) for i in range(-Mlev, Mlev + 1) for j in range(abs(i), Mlev + 1)]
    idx = {c: k for k, c in enumerate(cells)}
    n = len(cells)
    G = np.zeros((n, n))

    def rate(s, t, r):
        G[idx[t], idx[s]] += r; G[idx[s], idx[s]] -= r
    for (i, j) in cells:
        if (i + 1, j) in idx:
            r = kh_fn(i, j); rate((i, j), (i + 1, j), r); rate((i + 1, j), (i, j), r)
        if (i, j + 1) in idx:
            rate((i, j), (i, j + 1), up_fn(i, j)); rate((i, j + 1), (i, j), down_fn(i, j))
    P = np.zeros((2 * Mlev + 1, n)); P[[i + Mlev for (i, j) in cells], np.arange(n)] = 1
    return G, P, cells, idx


print("== T1a. 'Hidden rearrangements that leave every side cell unchanged are never seen by the fold'")
Mlev, kh, kv = 3, 1.0, 2.5
G, P, cells, idx = lattice(Mlev, lambda i, j: kh, lambda i, j: kv, lambda i, j: kv)
v = np.zeros(len(cells)); v[idx[0, 2]] = 1; v[idx[0, 3]] = -1     # column 0, away from the apex
print(f"  side content of v: {v[idx[0, 0]]}; |P G v| = {abs(P @ G @ v).max():.1e} (instantaneous: unseen)")
for t in (0.1, 0.5, 2.0):
    print(f"  t = {t}: |P exp(tG) v| = {abs(P @ expm(t * G) @ v).max():.2e} (seen later)")

print("== T1b. Rogers-Pitman with a lift that is not strictly positive")
for label, up, dn in (("no vertical motion", 0.0, 0.0), ("vertical drift toward the base only", 0.0, 1.7)):
    G, P, cells, idx = lattice(Mlev, lambda i, j: kh, lambda i, j: up, lambda i, j: dn)
    # up_fn = rate (i,j)->(i,j+1) (downward, toward base d = M); here 'dn' is rate (i,j+1)->(i,j)
    G, P, cells, idx = lattice(Mlev, lambda i, j: kh, lambda i, j: dn, lambda i, j: up)
    R = np.zeros((len(cells), 2 * Mlev + 1))
    for i in range(-Mlev, Mlev + 1):
        R[idx[i, Mlev], i + Mlev] = 1.0          # all of column i's content on its base cell
    Gb = P @ G @ R
    print(f"  {label}: |G R - R (P G R)| = {abs(G @ R - R @ Gb).max():.1e}  (intertwining holds, M = 0 for this lift)")

print("== T4.3a. Apex column: is the first-order correction a per-link factor?")
for Mlev in (1, 2, 3):
    kh, kv = 1.0, 1.0
    GA, P, cells, idx = lattice(Mlev, lambda i, j: 0.0, lambda i, j: kv, lambda i, j: kv)
    GB, _, _, _ = lattice(Mlev, lambda i, j: kh, lambda i, j: 0.0, lambda i, j: 0.0)
    n = len(cells); R = (P.T / P.sum(1)[None, :]); Q = np.eye(n) - R @ P
    K0 = null_space(P)
    Hinv = K0 @ np.linalg.solve(-(K0.T @ GA @ K0), K0.T)
    C1 = P @ GB @ Q @ Hinv @ Q @ GB @ R
    Nk = Mlev + 1
    g = (Nk - 1) * (2 * Nk - 1) / (6 * Nk)
    # correction to the flux 0 -> +1 for a folded state p: flux_corr = -(row of C1 for column +1 restricted)
    L = {i: Mlev - abs(i) + 1 for i in range(-Mlev, Mlev + 1)}
    for name, p in (("symmetric  c_-1 = c_+1 = 0, c_0 = 1", None), ("antisymmetric c_-1 = -1, c_0 = 0, c_+1 = +1", None)):
        c = np.zeros(2 * Mlev + 1)
        if name.startswith("sym"):
            c[Mlev] = 1.0
        else:
            c[Mlev - 1], c[Mlev + 1] = -1.0, 1.0
        p = np.array([c[i + Mlev] * L[i] for i in range(-Mlev, Mlev + 1)])
        base = kh * (Nk - 1) * (c[Mlev] - c[Mlev + 1])              # Fick-Jacobs flux 0 -> +1
        # first-order change of the flux 0 -> +1, read off from the apex excess
        apex_excess = (Hinv @ Q @ GB @ R @ p)[idx[0, 0]]
        corr = -kh * apex_excess
        ratio = corr / base if base != 0 else float("nan")
        print(f"  M = {Mlev}, {name}: flux(0->1) Fick-Jacobs {base:+.3f}, first-order change {corr:+.4f}; "
              f"change/base = {ratio:+.4f} vs report's -(2N-1)/(6N) = {-(2 * Nk - 1) / (6 * Nk):+.4f}")
