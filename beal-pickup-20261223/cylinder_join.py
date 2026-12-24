"""Join test: the Beal entropy frame against the matched cylinder of angular-29199.

Cylinder (20261222-repo-obelisk-v6/engine/arena/hosts.py, MatchedCylinder): sites (i,k), n x n,
weight r_i = (2i+1)/(2n); radial links (i,k)-(i+1,k) with conductance (i+1)/n, vertical links
(i,k)-(i,k+1) with conductance r_i.  Generator on amounts, tick W = I + L/4.
Record (both frames): the unordered site {i,k}.  R = conditional expectation onto it
(stationary split on amounts), K = I - R.  Inner product weighted by 1/pi.
Work in orthonormal coordinates u = p / sqrt(pi).

Checked here:
 1. the general two-mirror law, for any record P and any self-adjoint W:
    [P, W] = sigma * (Z X) on every active plane, Z X = quarter turn, C = P W (I - P);
    and for a reflection T (a sign reading): J T = cos a + sin a * (Z X) on each plane,
    with sin a = the crossing strength.
 2. the cylinder's own claims (R, K complementary orthogonal projections; W self-adjoint;
    (ZX)^2 = -I on the active span; n visible directions left over).
 3. the test asked for: is there a sign reading (a +-1 function on the sites) whose crossing,
    with the same record, has the cylinder's crossing strengths?
 4. the dilation: the tick is the compression of the time-reversal of two-step histories.
"""
import numpy as np
from fractions import Fraction as Fr
from itertools import product

def cylinder(n):
    sites = [(i, k) for i in range(n) for k in range(n)]
    idx = {s: a for a, s in enumerate(sites)}
    r = [(2 * i + 1) / (2 * n) for i in range(n)]
    vol = np.array([r[i] for (i, k) in sites])
    N = len(sites); L = np.zeros((N, N))
    def link(a, b, c):
        a, b = idx[a], idx[b]
        # amounts: flux from b to a is c * (p_b/vol_b - p_a/vol_a)
        L[a, b] += c / vol[b]; L[a, a] -= c / vol[a]
        L[b, a] += c / vol[a]; L[b, b] -= c / vol[b]
    for (i, k) in sites:
        if i + 1 < n: link((i, k), (i + 1, k), (i + 1) / n)
        if k + 1 < n: link((i, k), (i, k + 1), r[i])
    pi = vol / vol.sum()
    W = np.eye(N) + L / 4
    R = np.zeros((N, N))
    for (i, k) in sites:
        a, b = idx[(i, k)], idx[(k, i)]
        R[a, a] += pi[a] / (pi[a] + pi[b]) if a != b else 1.0
        if a != b: R[a, b] += pi[a] / (pi[a] + pi[b])
    s = np.sqrt(pi); S, Si = np.diag(s), np.diag(1 / s)
    Wo, Ro = Si @ W @ S, Si @ R @ S                 # orthonormal coordinates
    return sites, idx, pi, W, Wo, Ro

def two_mirror(Po, Wo, tol=1e-10):
    """planes of C = P W (I-P); returns sigma, (Z X) on active span, residuals of the law."""
    N = len(Po); Ko = np.eye(N) - Po
    C = Po @ Wo @ Ko
    U_, sig, Vt = np.linalg.svd(C)
    act = sig > tol
    v, h, sig = U_[:, act], Vt[act].T, sig[act]
    Z = 2 * Po - np.eye(N)
    X = v @ h.T + h @ v.T
    B = np.hstack([v, h])                           # active span, orthonormal
    ZXa = B.T @ Z @ X @ B
    comm = B.T @ (Po @ Wo - Wo @ Po) @ B
    m = len(sig)
    if m == 0: return sig, 0.0, 0.0, 0.0, v, h
    pred = np.zeros((2 * m, 2 * m))
    for j in range(m):
        pred[j, m + j], pred[m + j, j] = sig[j], -sig[j]   # in basis (v, h): v -> -h, h -> v, times sigma
    return sig, np.abs(ZXa @ ZXa + np.eye(2 * m)).max(), np.abs(comm - pred).max(), np.abs(ZXa - np.sign(pred)).max(), v, h

print("== 1. Two-mirror law, general")
rng = np.random.default_rng(4)
worst = 0
for _ in range(200):
    N = rng.integers(4, 9); cells = rng.integers(1, N, size=N)
    w = rng.random(N) + 0.1; w /= w.sum()
    P = np.zeros((N, N))
    for c in set(cells):
        mem = np.where(cells == c)[0]; ww = np.sqrt(w[mem]); P[np.ix_(mem, mem)] = np.outer(ww, ww) / (ww @ ww)
    M = rng.standard_normal((N, N)); Wr = (M + M.T) / 2
    sig, e1, e2, e3, *_ = two_mirror(P, Wr)
    worst = max(worst, e1, e2, e3)
print(f" 200 random records and random self-adjoint W: (ZX)^2 = -I, [P,W] = sigma * ZX, ZX = the sign pattern: largest error {worst:.1e}")
worst = 0
for _ in range(200):
    N = rng.integers(4, 9); cells = rng.integers(1, N, size=N)
    w = rng.random(N) + 0.1; w /= w.sum(); X = rng.choice([-1.0, 1.0], size=N)
    P = np.zeros((N, N))
    for c in set(cells):
        mem = np.where(cells == c)[0]; ww = np.sqrt(w[mem]); P[np.ix_(mem, mem)] = np.outer(ww, ww) / (ww @ ww)
    T = np.diag(X); sig, _, _, _, v, h = two_mirror(P, T)
    if len(sig) == 0: continue
    J = 2 * P - np.eye(N); Z = J; Xo = v @ h.T + h @ v.T
    B = np.hstack([v, h]); m = len(sig)
    cosa = np.sqrt(np.clip(1 - sig ** 2, 0, 1)) * np.sign(np.diag(v.T @ T @ v))
    pred = np.diag(np.concatenate([cosa, cosa])) + np.diag(np.concatenate([sig, sig])) @ (B.T @ Z @ Xo @ B)
    worst = max(worst, np.abs(B.T @ J @ T @ B - pred).max())
    # crossing strengths = sqrt(1 - m_r^2) per fibre
    ms = []
    for c in set(cells):
        mem = np.where(cells == c)[0]; mr = (w[mem] * X[mem]).sum() / w[mem].sum()
        if abs(abs(mr) - 1) > 1e-12: ms.append(np.sqrt(1 - mr * mr))
    worst = max(worst, np.abs(np.sort(sig) - np.sort(ms)).max() if ms else 0)
print(f" 200 random records with a sign reading: J T = cos a + sin a * (ZX) on each plane, and the strengths are sqrt(1 - m_r^2): largest error {worst:.1e}")

for n in (2, 3, 4, 5, 6):
    sites, idx, pi, W, Wo, Ro = cylinder(n)
    print(f"\n== n = {n}: cylinder, {n*n} sites")
    print(f" pi_ik = (2i+1)/n^3: {np.allclose(pi, [(2*i+1)/n**3 for (i, k) in sites])};  W stochastic and >= 0: "
          f"{np.allclose(W.sum(0), 1) and (W >= -1e-15).all()};  W self-adjoint (1/pi metric): {np.allclose(Wo, Wo.T)};  "
          f"R a projection: {np.allclose(Ro @ Ro, Ro) and np.allclose(Ro, Ro.T)}")
    sig, e1, e2, e3, v, h = two_mirror(Ro, Wo)
    print(f" active planes {len(sig)} (= n(n-1)/2 = {n*(n-1)//2}); (ZX)^2 = -I error {e1:.1e}; [R,W] = sigma * ZX error {e2:.1e}")
    sig4 = np.sort(sig * 4)[::-1]
    print(f" crossing strengths of the generator (4 x those of one tick): {np.round(sig4, 6).tolist()}")
    # 3. classical sign readings with the same record
    beal = sorted([np.sqrt((2*i+1)*(2*k+1))/(i+k+1) for (i, k) in sites if i > k], reverse=True)
    print(f" orientation reading sign(i-k): strengths sqrt((2i+1)(2k+1))/(i+k+1) = {np.round(beal, 6).tolist()}")
    ratios = np.array(sig4) / np.array(beal)
    print(f" ratio, sorted against sorted: {np.round(ratios, 6).tolist()}  (a common scale would make these equal)")
    # every +-1 reading: per off-diagonal fibre the strength is 0 or that value; so the only freedom is which fibres
    # are 'opposite'.  The tick's crossing is not fibre-diagonal: measure how much of C leaves the fibre.
    N = len(sites); Ko = np.eye(N) - Ro; C = Ro @ Wo @ Ko
    fib = {}
    for (i, k) in sites: fib.setdefault((max(i, k), min(i, k)), []).append(idx[(i, k)])
    mask = np.zeros((N, N))
    for mem in fib.values(): mask[np.ix_(mem, mem)] = 1
    inside = np.linalg.norm(C * mask) ** 2 / np.linalg.norm(C) ** 2
    print(f" share of the tick's crossing that stays inside one fibre: {inside:.6f}  (a sign reading keeps all of it inside)")
    # leftover visible directions vs diagonal sites
    Vis = np.linalg.svd(Ro)[0][:, :n*(n+1)//2]
    left = Vis - v @ (v.T @ Vis); Ul = np.linalg.svd(left)[0][:, :n]
    diag = np.zeros((N, n))
    for i in range(n): diag[idx[(i, i)], i] = 1
    overlap = np.linalg.svd(Ul.T @ diag, compute_uv=False)
    print(f" the n visible directions off the active span, against the n diagonal sites: cosines {np.round(overlap, 6).tolist()}")
    # 4. dilation: histories (x, y), joint law pi(x) W(y|x); time reversal S; compression to functions of x is W
    Wd = W  # amounts: W[y, x] = prob x -> y
    Nh = N * N; joint = np.array([pi[x] * Wd[y, x] for x in range(N) for y in range(N)])
    keep = joint > 1e-15; hist = [(x, y) for x in range(N) for y in range(N)]
    hs = [hist[a] for a in range(Nh) if keep[a]]; jw = joint[keep]; M_ = len(hs); hid = {hh: a for a, hh in enumerate(hs)}
    Sw = np.zeros((M_, M_))
    for a, (x, y) in enumerate(hs): Sw[hid[(y, x)], a] = 1
    sq = np.sqrt(jw); Swo = np.diag(1 / sq) @ Sw @ np.diag(sq)
    E1 = np.zeros((M_, N))                                   # orthonormal functions of x
    for a, (x, y) in enumerate(hs): E1[a, x] = np.sqrt(jw[a] / pi[x])
    comp = E1.T @ Swo @ E1
    print(f" time reversal of two-step histories is a reflection: {np.allclose(Swo @ Swo, np.eye(M_))}; "
          f"its compression to functions of the first site equals the tick: {np.allclose(comp, Wo)}")

print("\n== 5. The Beal triangle for a tick: four terms, with dissipation")
print(" For a record R and a self-adjoint tick W, on the visible space:")
print("   R = (R W R)^2 + C C* + R (I - W^2) R,   C = R W K.")
print(" For a reflection (a sign reading, or an F18 turn acting on the cases) W^2 = I and the last term is 0:")
print(" that is the Beal triangle, cos^2 a + sin^2 a = 1 on each plane.")
for n in (2, 3, 4, 5, 6):
    sites, idx, pi, W, Wo, Ro = cylinder(n)
    N = len(sites); Ko = np.eye(N) - Ro; C = Ro @ Wo @ Ko
    stay, cross, diss = Ro @ Wo @ Ro @ Wo @ Ro, C @ C.T, Ro @ (np.eye(N) - Wo @ Wo) @ Ro
    err = np.abs(stay + cross + diss - Ro).max()
    dimV = n * (n + 1) // 2
    # the constant function: stays fully visible (W 1 = 1); report the average over the other visible directions
    one = np.sqrt(pi); Q = Ro - np.outer(one, one)
    tr = lambda M: np.trace(Q @ M @ Q) / (dimV - 1)
    print(f" n={n}: identity error {err:.1e}; average over the non-constant visible directions: stays {tr(stay):.4f}, "
          f"crosses to hidden {tr(cross):.4f}, dissipated {tr(diss):.4f}")
# the F18 case: one turn acting on the cases is a reflection, so nothing is dissipated
m = 2; q = 1 << m
def Bf(x, y):
    s = 0
    for i in range(m): s ^= ((x >> 2*i) & 1) & ((y >> (2*i+1)) & 1) ^ ((x >> (2*i+1)) & 1) & ((y >> 2*i) & 1)
    return s
N = 1 << (2 * m); worst = 0
for v in range(N):
    Wt = np.zeros((N, N))
    for x in range(N): Wt[x ^ (v if Bf(v, x) else 0), x] = 1
    P = np.zeros((N, N))                       # record: the first member of each pair (even bits)
    key = lambda x: tuple((x >> (2*i)) & 1 for i in range(m))
    groups = {}
    for x in range(N): groups.setdefault(key(x), []).append(x)
    for g in groups.values(): P[np.ix_(g, g)] = 1 / len(g)
    worst = max(worst, np.abs(Wt @ Wt - np.eye(N)).max(), np.abs(P @ Wt @ P @ Wt @ P + P @ Wt @ (np.eye(N) - P) @ Wt @ P - P).max())
print(f" F18 turns on m = 2 pairs (all 16 actors), record = first member of each pair: W^2 = I and "
      f"(PWP)^2 + CC* = P, largest error {worst:.1e}")
