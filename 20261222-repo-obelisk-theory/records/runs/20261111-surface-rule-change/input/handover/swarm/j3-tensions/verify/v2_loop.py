"""verify j3 T2/J2/X13 independently.
Method differs from j3: the round-trip operator is assembled entry by entry from strip overlaps
(explicit loops, no K matrix product), the radius is found by power iteration (and cross-checked
with column-sum bounds), and the place set is built from (r,h) coordinates rather than (i,j) indices.
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v2_loop.py
"""
import numpy as np

N = 23

def place_set(keep_top=True):
    P = []
    for a in range(1, N + 1):          # r = a/N
        for b in range(1, N + 1):      # h = b/N
            if a + b > N and (keep_top or b < N):
                P.append((a, b))
    return P

def strip_cells(a, b):
    # surface cells k (height [k/N,(k+1)/N]) between heights 1 - r and h
    return list(range(N - a, b))

def build_T(P, rho, gamma=0.0, B=None):
    """T[y,x] = sum_s Khat(s,y) (B K^T)_{s x}; K(x,s) = exp(-gamma d)/d on the strip."""
    nP = len(P)
    cells = [strip_cells(a, b) for (a, b) in P]
    Kw = []
    for (a, b), cs in zip(P, cells):
        d = len(cs)
        Kw.append(np.exp(-gamma * d / N) / d)
    kt = np.zeros(N)
    for x in range(nP):
        for s in cells[x]:
            kt[s] += Kw[x]
    # z_s(x) = arrival at s per unit emission of x ; out_s = sum_t B[s,t] z_t
    if B is None:
        B = np.diag(rho)
    T = np.zeros((nP, nP))
    for x in range(nP):
        z = np.zeros(N)
        for s in cells[x]:
            z[s] = Kw[x]
        out = B @ z
        for y in range(nP):
            T[y, x] = sum(Kw[y] / kt[s] * out[s] for s in cells[y] if kt[s] > 0)
    return T

def power_radius(T, it=20000):
    v = np.ones(T.shape[0]) / T.shape[0]
    lam = 0.0
    for _ in range(it):
        w = T @ v
        lam_new = w.sum() / v.sum()
        v = w / w.sum()
        if abs(lam_new - lam) < 1e-14:
            break
        lam = lam_new
    return lam_new

P = place_set(True)
print("places with top row:", len(P), "; without:", len(place_set(False)))
T = build_T(P, np.ones(N))
print("mirror: symmetric %.1e ; column sums %.12f..%.12f ; power radius %.12f"
      % (np.abs(T - T.T).max(), T.sum(0).min(), T.sum(0).max(), power_radius(T)))
ev = np.sort(np.linalg.eigvalsh((T + T.T) / 2))[::-1]
print("mirror lambda2/lambda1 = %.5f" % (ev[1] / ev[0]))
t = (np.arange(N) + 0.5) / N
for name, rho, g in (("rho=0.5", 0.5 * np.ones(N), 0.0), ("rho=t", t, 0.0), ("rho=1-t", 1 - t, 0.0),
                     ("gamma=1", np.ones(N), 1.0), ("gamma=3", np.ones(N), 3.0)):
    r = power_radius(build_T(P, rho, g))
    print(f"{name:8s} radius {r:.6f} g* {1/r:.4f}")

# The verdict line says radius <= max rho for ANY passive interior. Counterexample:
rho0 = np.zeros(N)
G = np.zeros((N, N)); G[N // 2, :] = 1.0
B = np.diag(rho0) + G @ np.diag(1 - rho0)
r = power_radius(build_T(P, rho0, 0.0, B))
print("passive interior, rho = 0 everywhere, all returned at half height: radius %.6f vs max rho = 0" % r)
G = np.diag(np.ones(N))
B = np.diag(0.3 * np.ones(N)) + G @ np.diag(0.7 * np.ones(N))
print("passive local return, rho = 0.3, Gamma = I: radius %.6f vs max rho = 0.3" % power_radius(build_T(P, 0.3*np.ones(N), 0.0, B)))

# Monotonicity in rho (Gamma = 0): random pairs rho <= rho'
rng = np.random.default_rng(99)
viol = 0
for _ in range(40):
    r1 = rng.uniform(0, 1, N); r2 = np.minimum(1, r1 + rng.uniform(0, 0.3, N) * (rng.uniform(size=N) < 0.5))
    a1 = np.sort(np.linalg.eigvalsh(build_T(P, r1)))[::-1][:5]
    a2 = np.sort(np.linalg.eigvalsh(build_T(P, r2)))[::-1][:5]
    viol += int(np.any(a1 > a2 + 1e-12))
print("Gamma = 0: eigenvalue-order violations in 40 random pairs rho <= rho':", viol)

# p06's uniform (unnormalised) weighting: M = Ks Ks^T / N ; ratio and pi^2/8 drop with half-height return
nP = len(P)
Ks = np.zeros((nP, N))
for x, (a, b) in enumerate(P):
    Ks[x, strip_cells(a, b)] = 1.0
M = Ks @ Ks.T
e = np.sort(np.linalg.eigvalsh(M))[::-1]
print("p06 uniform ratio %.5f ; closed form 1/(4 cos^2(pi/48)) = %.5f" % (e[1] / e[0], 1 / (4 * np.cos(np.pi / 48) ** 2)))
Bh = np.zeros((N, N)); Bh[N // 2, :] = 1.0
MB = Ks @ Bh @ Ks.T
rb = max(abs(np.linalg.eigvals(MB)))
print("p06 uniform weighting: mirror lambda1 %.4f ; all returned at half height %.4f ; ratio %.4f (pi^2/8 = %.4f, continuum)"
      % (e[0], rb, rb / e[0], np.pi ** 2 / 8))

# approved domain
P2 = place_set(False)
T2 = build_T(P2, np.ones(N))
cov = set(s for (a, b) in P2 for s in strip_cells(a, b))
ev2 = np.sort(np.linalg.eigvalsh((T2 + T2.T) / 2))[::-1]
Ks2 = np.zeros((len(P2), N))
for x, (a, b) in enumerate(P2):
    Ks2[x, strip_cells(a, b)] = 1.0
e2 = np.sort(np.linalg.eigvalsh(Ks2 @ Ks2.T))[::-1]
print("approved domain: places %d, cells lit %d, normalised mirror radius %.12f, l2/l1 %.5f, p06 uniform ratio %.5f"
      % (len(P2), len(cov), ev2[0], ev2[1] / ev2[0], e2[1] / e2[0]))
# connectivity by union-find on shared cells
parent = list(range(len(P2)))
def f(i):
    while parent[i] != i:
        parent[i] = parent[parent[i]]; i = parent[i]
    return i
owner = {}
for x, (a, b) in enumerate(P2):
    for s in strip_cells(a, b):
        if s in owner: parent[f(x)] = f(owner[s])
        else: owner[s] = x
print("approved domain connected:", len(set(f(i) for i in range(len(P2)))) == 1)
# iterate e <- g T e + 0.01 at rho = 0.8
T8 = build_T(P, 0.8 * np.ones(N)); gs = 1 / power_radius(T8)
for fac in (0.9, 1.1):
    v = np.ones(nP)
    for _ in range(400):
        v = fac * gs * (T8 @ v) + 0.01
    print("g/g* = %.1f: total after 400 rounds %.4e" % (fac, v.sum()))
