"""p11 (a),(b): a contrasting interior law, to show that 'the apex and rim must show' depends on the interior law.

Candidate interior law L2 (agent's construction, NOT in the brief or the approved text): the mirror image of the
right-angle cast inside the cone. Interior lattice point (i, j) (r = i/N, h = j/N, i + j < N) sends one arm
straight up (lands on the surface at height m = N - i) and one straight out (lands at m = j). Surface value
Phi(m) = sum of the interior values whose arms land at m. Apex m = N collects the axis column i = 0;
rim m = 0 collects the base row j = 0.
Questions: dimension of the invisible class (kernel); which interior points are forced to be zero in every
invisible configuration (Blasten-type rigidity), in particular the points next to the apex and the rim.
Also: the same question when each surface point sends its two arrivals (from below and from inside) separately.
"""
import numpy as np

def build(N, separate=False):
    cells = [(i, j) for i in range(N) for j in range(N) if i + j < N]
    idx = {c: n for n, c in enumerate(cells)}
    nS = (N + 1) * (2 if separate else 1)
    T = np.zeros((nS, len(cells)))
    for (i, j), n in idx.items():
        up, out = N - i, j
        if separate:
            T[up, n] += 1; T[N + 1 + out, n] += 1
        else:
            T[up, n] += 1; T[out, n] += 1
    return T, cells

def forced(T):
    # e_c is in the row space of T  <=>  every kernel vector vanishes at c
    U, s, Vt = np.linalg.svd(T, full_matrices=True)
    r = int((s > 1e-9).sum())
    K = Vt[r:]                       # orthonormal basis of the kernel
    norms = np.sqrt((K ** 2).sum(axis=0)) if K.size else np.zeros(T.shape[1])
    return r, K.shape[0], norms

for separate in [False, True]:
    print("== surface sends", "the two arrivals separately" if separate else "one combined value", "per surface point")
    for N in [4, 8, 16, 30]:
        T, cells = build(N, separate)
        r, kdim, norms = forced(T)
        f = [c for c, nv in zip(cells, norms) if nv < 1e-9]
        near_apex = cells.index((0, N - 1)); near_rim = cells.index((N - 1, 0)); mid = cells.index((N // 4, N // 4))
        print(f"  N={N}: interior points {len(cells)}, surface data {T.shape[0]}, rank {r}, invisible-class dimension {kdim}")
        print(f"     points forced to zero in every invisible configuration: {len(f)} {f[:8]}{' ...' if len(f) > 8 else ''}")
        print(f"     largest share of a unit-norm invisible configuration that can sit at: next to apex {norms[near_apex]:.3f}, next to rim {norms[near_rim]:.3f}, deep point {norms[mid]:.3f}")
    # explicit invisible configuration with value 1 next to the apex (N = 8)
    N = 8
    T, cells = build(N, separate)
    _, _, Vt = np.linalg.svd(T)
    r = np.linalg.matrix_rank(T)
    K = Vt[r:]
    c = cells.index((0, N - 1))
    coef = K[:, c] / (K[:, c] @ K[:, c])
    x = coef @ K
    print(f"  N=8 explicit invisible configuration with value {x[c]:.3f} next to the apex: max |T x| = {np.abs(T @ x).max():.2e}; support size {(np.abs(x) > 1e-9).sum()}")
