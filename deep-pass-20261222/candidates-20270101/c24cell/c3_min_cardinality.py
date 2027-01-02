"""C3. Minimum number of ontic states (claims Thm 1(c) and Thm 2(a), main.tex:49,56).

Written proofs (dossier section 2) reduce both questions to finite ones:
  (U) universal NC at lam = 1/2: every ontic state must be (z, b) = (2w, w) with
      w a vertex of P° (trace-tightness lemma), so a model is a probability p on
      the 24 polar vertices with sum p w = 0 and sum p w w^T = I/2.
  (M) measurement NC at lam = 1: any model needs >= 8 points by facet incidence,
      and an 8-point model uses polar vertices covering every facet octahedron
      with an antipodal pair.
This script checks the finite problems exhaustively and exactly, classifies all
minimum models, and then ATTACKS both bounds numerically without the reductions
(continuous search with random restarts; positive controls at 8 states).
Run: python3 c3_min_cardinality.py
"""
import itertools, json, os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from c24_common import *
import numpy as np

log = Log()
log("C3 minimum ontic-state counts")
W = polar_vertices(V24)
widx = {w: i for i, w in enumerate(W)}
G = generate_group(f4_generators())
perms = np.array([[widx[mat_vec(g, w)] for w in W] for g in G], dtype=np.int64)  # 1152 x 24

# lookup tables to map 24-bit masks under each group element
T = np.zeros((3, len(G), 256), dtype=np.int64)
for gi in range(len(G)):
    for byte in range(3):
        for m in range(256):
            img = 0
            for bit in range(8):
                if (m >> bit) & 1:
                    img |= 1 << int(perms[gi, byte * 8 + bit])
            T[byte, gi, m] = img
def canon(masks):
    masks = np.asarray(masks, dtype=np.int64)
    imgs = T[0][:, masks & 255] | T[1][:, (masks >> 8) & 255] | T[2][:, (masks >> 16) & 255]
    return imgs.min(axis=0)
def orbit_size(mask):
    masks = np.array([mask], dtype=np.int64)
    imgs = T[0][:, masks & 255] | T[1][:, (masks >> 8) & 255] | T[2][:, (masks >> 16) & 255]
    return len(set(imgs[:, 0].tolist()))
def members(mask):
    return [i for i in range(24) if (mask >> i) & 1]

# ---------------------------------------------------------------------------
# (U) universal NC at lam = 1/2
# ---------------------------------------------------------------------------
# trace-tightness lemma ingredients
log.check("max of w.w' over polar-vertex pairs is 2, attained only at w = w'",
          max(dot(a, b) for a in W for b in W) == 2 and all((dot(a, b) == 2) == (a == b) for a in W for b in W))
log.check("polar vertices are exactly the points of P° of maximal norm sqrt2 among its vertices", all(dot(w, w) == 2 for w in W))

def univ_rows(idx):
    rows, rhs = [], []
    rows.append([F(1)] * len(idx)); rhs.append(F(1))
    for i in range(4):
        rows.append([W[k][i] for k in idx]); rhs.append(F(0))
    for i in range(4):
        for j in range(i, 4):
            rows.append([W[k][i] * W[k][j] for k in idx]); rhs.append(F(1, 2) if i == j else F(0))
    return rows, rhs

def feasible(rows, rhs):
    res = simplex_max(rows, rhs, [F(0)] * len(rows[0]))
    return res["status"] == "OPTIMAL", res

t0 = time.time()
levels = {1: sorted(set(canon([1 << i for i in range(24)]).tolist()))}
for k in range(2, 9):
    cand = []
    for R in levels[k - 1]:
        for x in range(24):
            if not (R >> x) & 1:
                cand.append(R | (1 << x))
    levels[k] = sorted(set(canon(cand).tolist()))
counts = {k: len(v) for k, v in levels.items()}
log(f"  orbit representatives of k-subsets of the 24 polar vertices: {counts}  ({time.time()-t0:.1f}s)")
tot_ok = all(sum(orbit_size(m) for m in levels[k]) == len(list(itertools.combinations(range(24), k))) if k <= 4 else True for k in levels)
# full orbit-size accounting for every level (sum of orbit sizes = C(24,k))
from math import comb
acc = {k: sum(orbit_size(m) for m in levels[k]) for k in levels}
log.check("orbit accounting: sum of orbit sizes = C(24,k) for k = 1..8 (enumeration is complete)", all(acc[k] == comb(24, k) for k in levels), str(acc))

univ_feasible = {}
for k in range(1, 9):
    feas = []
    for R in levels[k]:
        ok, res = feasible(*univ_rows(members(R)))
        if ok:
            feas.append((R, res))
    univ_feasible[k] = feas
    log(f"  size {k}: {len(levels[k])} orbit reps, feasible universal supports: {len(feas)}")
log.check("no universal NC model at lam = 1/2 with <= 7 ontic states (exhaustive, exact)", all(len(univ_feasible[k]) == 0 for k in range(1, 8)))
log.check("8-state universal models at lam = 1/2 exist", len(univ_feasible[8]) > 0)
classes = []
for R, res in univ_feasible[8]:
    idx = members(R)
    pts = [W[k] for k in idx]
    # support of the returned basic solution and weights
    rows, rhs = univ_rows(idx)
    # is the solution unique? (nullspace of rows restricted to idx)
    ns = nullspace(rows)
    wts = res["x"]
    sym = all(neg(p) in pts for p in pts)
    planes = sorted({tuple(i for i in range(4) if p[i] != 0) for p in pts})
    classes.append({"orbit_size": orbit_size(R), "points": [[int(x) for x in p] for p in pts],
                    "weights": [str(x) for x in wts], "unique_weights": len(ns) == 0,
                    "centrally_symmetric": sym, "coordinate_planes": planes})
    log(f"    class: orbit size {orbit_size(R)}, centrally symmetric={sym}, planes={planes}, unique weights={len(ns)==0}, weights={[str(x) for x in wts]}")
n_min_supports = sum(c["orbit_size"] for c in classes)
log(f"  total number of 8-point supports admitting a universal model at lam=1/2: {n_min_supports}")
dual16_mask = sum(1 << widx[w] for w in W if (w[0] != 0 and w[1] != 0) or (w[2] != 0 and w[3] != 0))
feas_canon = {int(canon([R])[0]) for R, _ in univ_feasible[8]}
log.check("the manuscript's dual 16-cell support lies in one of the feasible orbits", int(canon([dual16_mask])[0]) in feas_canon)
ex_mask = sum(1 << widx[w] for w in [vec(1, 1, 0, 0), vec(1, -1, 0, 0), vec(-1, 0, 1, 0), vec(-1, 0, -1, 0), vec(0, 1, 0, 1), vec(0, -1, 0, 1), vec(0, 0, 1, -1), vec(0, 0, -1, -1)])
log.check("the explicit non-symmetric example below lies in the other feasible orbit", int(canon([ex_mask])[0]) in feas_canon and int(canon([ex_mask])[0]) != int(canon([dual16_mask])[0]))
nonsym = [c for c in classes if not c["centrally_symmetric"]]
log.check("there are minimum models that are NOT centrally symmetric (minimal model is not unique)", len(nonsym) > 0,
          f"{len(classes)} orbit classes, {len(nonsym)} non-centrally-symmetric")
# explicit non-dual16 example checked in the original coordinates
ex = [vec(1, 1, 0, 0), vec(1, -1, 0, 0), vec(-1, 0, 1, 0), vec(-1, 0, -1, 0), vec(0, 1, 0, 1), vec(0, -1, 0, 1), vec(0, 0, 1, -1), vec(0, 0, -1, -1)]
M2 = [[sum(F(1, 8) * p[i] * p[j] for p in ex) for j in range(4)] for i in range(4)]
mean = tuple(sum(F(1, 8) * p[i] for p in ex) for i in range(4))
log.check("explicit 8-point non-symmetric example: mean 0 and second moment I/2", mean == zero() and M2 == [[F(1, 2) if i == j else F(0) for j in range(4)] for i in range(4)])
lam = F(1, 2)
mu = [[F(1, 8) * (1 + 2 * lam * dot(w, v)) for w in ex] for v in V24]
xi = [[(1 + dot(n, w)) / 2 for w in ex] for n in AX12]
log.check("it is a universal NC model reproducing all 288 statistics at lam = 1/2",
          all(x >= 0 for r in mu for x in r) and all(sum(r) == 1 for r in mu)
          and all(sum(m * x for m, x in zip(mu[a], xi[j])) == (1 + lam * dot(AX12[j], V24[a])) / 2 for a in range(24) for j in range(12)))

# ---------------------------------------------------------------------------
# (M) measurement NC at lam = 1
# ---------------------------------------------------------------------------
facet_pairs = []
for v in V24:
    fv = [widx[w] for w in W if dot(v, w) == 1]
    prs = [(a, b) for a, b in itertools.combinations(fv, 2) if scale(F(1, 2), add(W[a], W[b])) == v]
    facet_pairs.append([(1 << a) | (1 << b) for a, b in prs])
def covers(mask):
    return all(any((mask & pm) == pm for pm in prs) for prs in facet_pairs)
t0 = time.time()
cov7 = sum(1 for c in itertools.combinations(range(24), 7) if covers(sum(1 << i for i in c)))
cov8 = [sum(1 << i for i in c) for c in itertools.combinations(range(24), 8) if covers(sum(1 << i for i in c))]
log(f"  exhaustive vertex-subset scan ({time.time()-t0:.1f}s)")
log.check("no 7 polar vertices cover all 24 facet octahedra", cov7 == 0)
log.check("8-vertex covers exist", len(cov8) > 0, f"{len(cov8)} covering 8-subsets")
cov8_orbits = sorted(set(canon(cov8).tolist()))
mclasses = []
for R in cov8_orbits:
    pts = [W[k] for k in members(R)]
    planes = sorted({tuple(i for i in range(4) if p[i] != 0) for p in pts})
    mclasses.append({"orbit_size": orbit_size(R), "points": [[int(x) for x in p] for p in pts], "centrally_symmetric": all(neg(p) in pts for p in pts), "coordinate_planes": planes})
    log(f"    meas-NC minimum class: orbit size {orbit_size(R)}, centrally symmetric={all(neg(p) in pts for p in pts)}, planes={planes}")
log.check("covering 8-subsets = union of their orbits", sum(c["orbit_size"] for c in mclasses) == len(cov8))
# each minimum meas-NC point set: every facet contains exactly 2 of the points (so mu_v is forced to be the midpoint)
log.check("in every minimum cover each facet contains exactly two chosen vertices (mu forced)",
          all(all(sum(1 for k in members(m) if dot(V24[a], W[k]) == 1) == 2 for a in range(24)) for m in cov8))

# ---------------------------------------------------------------------------
# Numerical ATTACK without the reductions (random restarts), with positive controls
# ---------------------------------------------------------------------------
from scipy.optimize import minimize
Nn = np.array([[float(x) for x in n] for n in AX12])
rng = np.random.default_rng(20270101)
Vf = np.array([[float(t) for t in v] for v in V24])
def softmax_rows(X):
    E = np.exp(X - X.max(axis=-1, keepdims=True)); return E / E.sum(axis=-1, keepdims=True)
def pen_grad(Y, scalefac):
    # penalty sum max(0, |Y n^T|/scalefac - 1)^2 and its gradient wrt Y
    S = (Y @ Nn.T) / scalefac
    ex = np.maximum(0, np.abs(S) - 1)
    return np.sum(ex ** 2), (2 * ex * np.sign(S)) @ Nn / scalefac
def univ_obj(x, K):
    # ontic states (p_w, z_w in 2P°, b_w in P°); constraints sum p z = 0, sum p b = 0, sum p z b^T = I
    p = softmax_rows(x[:K]); z = x[K:5 * K].reshape(K, 4); b = x[5 * K:].reshape(K, 4)
    pz, pb = p @ z, p @ b
    M = (z.T * p) @ b - np.eye(4)
    f = pz @ pz + pb @ pb + np.sum(M * M)
    gz = 2 * np.outer(p, pz) + 2 * p[:, None] * (b @ M.T)
    gb = 2 * np.outer(p, pb) + 2 * p[:, None] * (z @ M)
    gp = 2 * z @ pz + 2 * b @ pb + 2 * np.einsum("ki,ij,kj->k", z, M, b)
    pzv, gzp = pen_grad(z, 2.0); pbv, gbp = pen_grad(b, 1.0)
    f += 10 * (pzv + pbv); gz += 10 * gzp; gb += 10 * gbp
    gx = p * (gp - p @ gp)
    return f, np.concatenate([gx, gz.ravel(), gb.ravel()])
def meas_obj(x, K):
    # ontic points b_w in P°; each state v_a must be a convex combination of the b_w
    b = x[:4 * K].reshape(K, 4); L = x[4 * K:].reshape(24, K)
    Mw = softmax_rows(L)
    R = Mw @ b - Vf
    f = np.sum(R * R)
    gb = 2 * Mw.T @ R
    gM = 2 * R @ b.T
    gL = Mw * (gM - np.sum(Mw * gM, axis=1, keepdims=True))
    pv, gbp = pen_grad(b, 1.0)
    return f + 10 * pv, np.concatenate([(gb + 10 * gbp).ravel(), gL.ravel()])
attack = {}
RESTARTS = {8: 40, 7: 16}
for K in (8, 7):
    opts = {"maxiter": 3000, "ftol": 1e-16, "gtol": 1e-12}
    best_u = min(minimize(univ_obj, rng.normal(size=9 * K), args=(K,), jac=True, method="L-BFGS-B", options=opts).fun for _ in range(RESTARTS[K]))
    best_m = min(minimize(meas_obj, rng.normal(size=4 * K + 24 * K) * 1.5, args=(K,), jac=True, method="L-BFGS-B", options=opts).fun for _ in range(RESTARTS[K]))
    attack[K] = (best_u, best_m)
    log(f"  attack K={K}: best universal residual {best_u:.3e}; best meas-NC residual {best_m:.3e}")
log.check("positive control: the attack finds an 8-state universal model (residual < 1e-8)", attack[8][0] < 1e-8)
log.check("positive control: the attack finds an 8-state meas-NC model (residual < 1e-8)", attack[8][1] < 1e-8)
log.check("attack at K = 7 stays bounded away from 0 for both (consistent with the proofs)", attack[7][0] > 1e-3 and attack[7][1] > 1e-3)

ok = log.summary()
json.dump({"orbit_counts": counts, "universal_min_classes": classes, "universal_min_supports_total": n_min_supports,
           "meas_min_classes": mclasses, "meas_min_covers_total": len(cov8),
           "attack": {str(k): list(v) for k, v in attack.items()}},
          open(os.path.join(os.path.dirname(os.path.abspath(__file__)), "c3_min_cardinality.json"), "w"), indent=1)
sys.exit(0 if ok else 1)
