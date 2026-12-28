"""p11: what the outside can read of the SURFACE field, under the model's own cast (S3) and the media of S6.

One direction theta (casts never leave their theta, S3). Lattice with N cells per unit length.
Surface points m = 0..N (height m/N; m = N is the apex A, m = 0 is the rim).
Places (i, j): r = i/N, h = j/N, 0 <= i, j <= N, outside the cone: i + j > N  (box r <= 1, h <= 1, so every
strip lies on the cone: p04 E5). Cast length d = i + j - N. Across arm lands at m = j, down arm at m = N - i;
strip index k = number of down steps, landing m = j - k.
Media: sharp (a = 0), removal exp(-gamma d), smearing two-cast walk with switch chance a (recursion copied
from p04-medium/walk_core.py, re-implemented here), and both.
Reading of a place = sum_k w_k Phi(j - k), w = arrival distribution.
Outputs: (1) number of readers / total weight received by each surface point (visibility profile);
(2) rank of the reading map (is the surface field recoverable at all?);
(3) recovery sensitivity of single surface values (diag of (R^T R)^-1), apex and rim vs middle.
"""
import numpy as np
from math import exp

def walk(d, a, pD=0.5, gamma=0.0):
    q = exp(-gamma)
    Dn = np.zeros(d + 1); X = np.zeros(d + 1)
    Dn[1] = pD * q; X[0] = (1 - pD) * q
    for _ in range(d - 1):
        nD = (1 - a) * Dn + a * X
        nX = (1 - a) * X + a * Dn
        Dn = np.zeros(d + 1); X = np.zeros(d + 1)
        Dn[1:] = nD[:-1] * q
        X[:] = nX * q
    return Dn + X          # index k = number of down steps

def reading_matrix(N, a=0.0, gamma=0.0):
    rows, places = [], []
    for i in range(N + 1):
        for j in range(N + 1):
            d = i + j - N
            if d < 1: continue
            w = walk(d, a, gamma=gamma) if a > 0 else None
            row = np.zeros(N + 1)
            if a == 0:
                row[j] += 0.5 * exp(-gamma * d); row[N - i] += 0.5 * exp(-gamma * d)
            else:
                for k in range(d + 1): row[j - k] += w[k]
            rows.append(row); places.append((i, j, d))
    return np.array(rows), places

def report(N, a, gamma, label):
    R, P = reading_matrix(N, a, gamma)
    readers = (R > 1e-15).sum(axis=0)
    weight = R.sum(axis=0)
    rank = np.linalg.matrix_rank(R)
    G = R.T @ R
    sv = np.linalg.svd(R, compute_uv=False)
    try:
        Ginv = np.linalg.inv(G); sens = np.sqrt(np.diag(Ginv))
    except np.linalg.LinAlgError:
        sens = np.full(N + 1, np.inf)
    mids = [N // 2]
    print(f"-- {label}: N={N}, places={R.shape[0]}, surface points={N+1}, rank={rank}, cond={sv[0]/sv[-1]:.3e}")
    print(f"   readers  apex={readers[N]}, rim={readers[0]}, middle={readers[N//2]}, min={readers.min()}, max={readers.max()}")
    print(f"   weight   apex={weight[N]:.4f}, rim={weight[0]:.4f}, middle={weight[N//2]:.4f}, quarter={weight[N//4]:.4f}")
    print(f"   recovery std (unit noise per reading) apex={sens[N]:.4f}, rim={sens[0]:.4f}, middle={sens[N//2]:.4f}")
    return weight

print("Sharp cast: proof check that every surface point has exactly N readers")
for N in [4, 10, 40]:
    R, P = reading_matrix(N, 0.0, 0.0)
    readers = (R > 0).sum(axis=0)
    print(f"  N={N}: readers per surface point min={readers.min()} max={readers.max()} (expected {N}); rank={np.linalg.matrix_rank(R)} of {N+1}")

for N in [20, 40, 80]:
    report(N, 0.0, 0.0, "sharp")
    report(N, 0.0, 0.1, "removal gamma=0.1/cell")
    report(N, 0.1, 0.0, "smearing a=0.1")
    report(N, 0.1, 0.1, "both a=0.1, gamma=0.1")

print("\nVisibility profile (total weight received per surface height), N=40")
for lab, a, g in [("sharp", 0, 0), ("removal g=0.1", 0, 0.1), ("smear a=0.1", 0.1, 0), ("smear a=0.3", 0.3, 0)]:
    R, P = reading_matrix(40, a, g)
    w = R.sum(axis=0)
    print(f"  {lab:14s}", " ".join(f"{w[m]:6.2f}" for m in range(0, 41, 4)), "  (m = 0,4,...,40; m=0 rim, m=40 apex)")

print("\nLarge-N behaviour of apex weight under smearing (should stay bounded ~ 1/(2a) + O(1)); middle grows")
for N in [20, 40, 80, 160]:
    R, P = reading_matrix(N, 0.1, 0.0)
    w = R.sum(axis=0)
    print(f"  N={N}: apex weight {w[N]:.4f}, rim weight {w[0]:.4f}, middle weight {w[N//2]:.4f}; 1/(2a) = 5")

print("\nApproved domain: places have height < 1 (CURRENT-POSITION.md line 27). Drop the top row j = N.")
def reading_matrix_below_top(N, a=0.0, gamma=0.0):
    R, P = reading_matrix(N, a, gamma)
    keep = [n for n, (i, j, d) in enumerate(P) if j < N]
    return R[keep], [P[n] for n in keep]
for lab, a, g in [("sharp", 0, 0), ("removal g=0.1", 0, 0.1), ("smear a=0.1", 0.1, 0)]:
    for N in [20, 40]:
        R, P = reading_matrix_below_top(N, a, g)
        readers = (R > 1e-15).sum(axis=0)
        rank = np.linalg.matrix_rank(R)
        # is the apex value in the row space? residual of e_apex after projection on row space
        U, s, Vt = np.linalg.svd(R, full_matrices=False)
        Vr = Vt[s > 1e-10 * s[0]]
        e = np.zeros(N + 1); e[N] = 1
        resid = np.linalg.norm(e - Vr.T @ (Vr @ e))
        e0 = np.zeros(N + 1); e0[0] = 1
        resid0 = np.linalg.norm(e0 - Vr.T @ (Vr @ e0))
        print(f"  {lab:14s} N={N}: apex readers={readers[N]}, rim readers={readers[0]}, rank={rank} of {N+1}; apex value recoverable: {resid < 1e-8} (residual {resid:.2e}); rim value recoverable: {resid0 < 1e-8}")
