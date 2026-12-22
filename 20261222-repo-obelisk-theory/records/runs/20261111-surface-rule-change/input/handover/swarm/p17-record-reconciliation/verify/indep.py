"""Independent checks for p17 (verifier's script; different methods from checks.py where possible).

Run: cd <this verify folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python -I indep.py
Reads the repository read-only. Writes indep_out.txt in this folder only.
"""
import json, re, pathlib, itertools
from fractions import Fraction as Fr
import numpy as np

out = []
def say(*a):
    s = " ".join(str(x) for x in a); print(s); out.append(s)

REPO = pathlib.Path("/Users/will/Developer/obelisk")

# ------------------------------------------------------------------ V0 owner's words in the record
say("== V0: owner's words W1..W21 searched in ledger / approvals / CURRENT-POSITION (normalised text)")
def norm(t):
    t = t.replace("’", "'").replace("‘", "'").replace("“", '"').replace("”", '"')
    return re.sub(r"\s+", " ", t).lower()
dec_lines = (REPO / "research/history/decisions.jsonl").read_text().splitlines()
app_lines = (REPO / "theory/APPROVALS.jsonl").read_text().splitlines()
cp_lines = (REPO / "theory/CURRENT-POSITION.md").read_text().splitlines()
W = {
 "W1": "cast a 90 degree angle straight down and straight across",
 "W2": "lengths of the arms to the cone setpoints",
 "W3": "fundamentally represent is gradients of energy",
 "W4": "basically just determine the diffusion gradient",
 "W5": "feedback mechanism between interior and exterior",
 "W6": "casting energy onto the cone surface",
 "W7": "shared contribution to the excitement",
 "W8": "tendency towards being within the cast",
 "W9": "counteract diffusion before the light",
 "W10": "gradients all the time",
 "W11": "pulsating envelope",
 "W12": "foundation of energy equivalence",
 "W13": "says nothign about matter",
 "W14": "the bar for inclusion is just whether",
 "W15": "exactly what i had in mind actually",
 "W16": "a rule about the surface, where the two fields meet",
 "W17": "gives very little back in return",
 "W18": "less surface area meaning that all else equal",
 "W19": "two fields meeting at the surface",
 "W20": "whatever energy the cone doesn't reflect, it absorbs",
 "W21": "threshold beyond which factspace becomes combustible",
}
committed = 238  # `git show HEAD:research/history/decisions.jsonl | wc -l` at verification time
for k, ph in W.items():
    p = norm(ph)
    dl = [i for i, l in enumerate(dec_lines, 1) if p in norm(json.dumps(json.loads(l), ensure_ascii=False))]
    al = [i for i, l in enumerate(app_lines, 1) if p in norm(json.dumps(json.loads(l), ensure_ascii=False))]
    cl = [i for i, l in enumerate(cp_lines, 1) if p in norm(l)]
    tag = "" if not dl else (" (all uncommitted rows)" if min(dl) > committed else "")
    say(f"  {k}: ledger lines {dl}{tag}; approvals rows {al}; CP lines {cl}")

# ------------------------------------------------------------------ V1 S3 cast geometry, exact rationals
say("== V1: S3 in exact rational arithmetic on a 40x40 grid of the half-plane")
N = 40
bad = 0; cnt = 0
for i in range(0, 2 * N + 1):
    for j in range(0, N):
        r, h = Fr(i, N), Fr(j, N)
        if r < 1 - h:  # inside
            continue
        cnt += 1
        # down arm: points (r, t), t <= h, meets r = 1 - t at t = 1 - r; must be within [0, h]
        t = 1 - r
        down = (0 <= t <= h)
        # across arm toward axis: points (s, h), 0 <= s <= r; meets s = 1 - h
        s = 1 - h
        across = (0 <= s <= r)
        if down != (r <= 1): bad += 1
        if not across: bad += 1
        if down and across and (h - t) != (r - s): bad += 1
        if down and across and (h - t) != r + h - 1: bad += 1
say(f"  places checked {cnt}; violations of (a) down lands iff r<=1, (b) across lands, (c) equal arms = r+h-1: {bad}")

# ------------------------------------------------------------------ V2 mirror return, 3-D ray tracing
say("== V2: mirror return by 3-D ray tracing against the cone surface r = 1 - h (normal from the 3-D gradient)")
def cone_hit(p, v):
    # solve |p_xy + t v_xy| = 1 - (p_z + t v_z), t > 1e-9, 0 <= z <= 1
    px, py, pz = p; vx, vy, vz = v
    # (px+t vx)^2 + (py+t vy)^2 = (1 - pz - t vz)^2
    a = vx*vx + vy*vy - vz*vz
    b = 2*(px*vx + py*vy) + 2*vz*(1 - pz)
    c = px*px + py*py - (1 - pz)**2
    ts = []
    if abs(a) < 1e-14:
        if abs(b) > 1e-14: ts = [-c / b]
    else:
        disc = b*b - 4*a*c
        if disc >= 0:
            ts = [(-b - np.sqrt(disc)) / (2*a), (-b + np.sqrt(disc)) / (2*a)]
    ts = sorted(t for t in ts if t > 1e-9 and 0 <= pz + t*vz <= 1 + 1e-12 and 1 - pz - t*vz >= -1e-12)
    return ts[0] if ts else None
def normal(q):
    x, y, z = q; rho = np.hypot(x, y)
    g = np.array([x/rho, y/rho, 1.0])  # gradient of f = rho + z - 1
    return g / np.linalg.norm(g)
def dist_point_ray(x, o, v):
    w = x - o; t = max(0.0, w @ v); return np.linalg.norm(w - t*v)
th = 0.7
for (r, h) in [(0.75, 0.5), (0.9, 0.6), (0.6, 0.55)]:
    X = np.array([r*np.cos(th), r*np.sin(th), h])
    ex = np.array([np.cos(th), np.sin(th), 0.0])
    own = []
    for name, v in [("down", np.array([0, 0, -1.0])), ("across", -ex)]:
        t = cone_hit(X, v); q = X + t*v; n = normal(q); vr = v - 2*(v @ n)*n
        own.append((name, round(q[2], 4), np.round(vr, 4), round(dist_point_ray(X, q, vr), 4)))
    # scan all surface points of this half-plane; which incoming down / across-inward rays, once reflected, pass through X?
    hits = []
    for hs in np.linspace(0.0, 0.999, 9991):
        q = np.array([(1-hs)*np.cos(th), (1-hs)*np.sin(th), hs]); n = normal(q)
        for name, v in [("down", np.array([0, 0, -1.0])), ("across", -ex)]:
            vr = v - 2*(v @ n)*n
            if dist_point_ray(X, q, vr) < 6e-5:
                hits.append((name, round(hs, 3)))
    say(f"  place r={r} h={h} d={r+h-1:.2f}: own arms land at heights/reflect dir/miss-distance {own}")
    say(f"     surface points whose reflected down/across light passes the place: {sorted(set(hits))}")

# ------------------------------------------------------------------ V3 S4: dependence set of the lattice rule from surface data
say("== V3: S4 lattice rule phi(i+1,j+1)=phi(i+1,j)+phi(i,j+1)-phi(i,j): which surface data does a place depend on?")
M_ = 10
# data: phi on diagonals i+j = M_ (the surface) and i+j = M_+1 (one step out); symbolic as coefficient vectors
idx = {}
for i in range(0, 2*M_+2):
    for j in range(0, 2*M_+2):
        if i + j in (M_, M_ + 1) and i <= M_ + 1 and j <= M_ + 1:
            idx[(i, j)] = len(idx)
coef = {}
for key, k in idx.items():
    v = np.zeros(len(idx)); v[k] = 1; coef[key] = v
for s in range(M_ + 2, M_ + 8):
    for i in range(0, s + 1):
        j = s - i
        if (i-1, j) in coef and (i, j-1) in coef and (i-1, j-1) in coef:
            coef[(i, j)] = coef[(i-1, j)] + coef[(i, j-1)] - coef[(i-1, j-1)]
P = (8, 6)  # place at r=8/M, h=6/M, d = 4/M
dep = sorted([key for key, k in idx.items() if abs(coef[P][k]) > 1e-12])
say(f"  place (i,j)={P}, cast points on the surface: down ({P[0]},{M_-P[0]}), across ({M_-P[1]},{P[1]})")
say(f"  data points with non-zero weight: {dep}")
say(f"  weights: {[int(coef[P][idx[k]]) for k in dep]}")
# with phi = f(i)+g(j) only (no free normal data) check: value = phi(down)+phi(across)-phi(corner of the two arms' extension)?
rng = np.random.default_rng(3)
f = rng.normal(size=30); g = rng.normal(size=30)
phi = lambda i, j: f[i] + g[j]
i0, j0 = P
lhs = phi(i0, j0)
rhs = phi(i0, M_-i0) + phi(M_-j0, j0) - phi(M_-j0, M_-i0)
say(f"  for phi=f(i)+g(j): phi(P) - [phi(down)+phi(across)-phi(M-j, M-i)] = {lhs-rhs:.2e}  (the third point (M-j, M-i) is NOT on the surface: i+j = {2*M_-i0-j0})")

# ------------------------------------------------------------------ V4 S5 random Lorentz check
say("== V4: S5 two null vectors from A, random directions (3-D: plane vector v, depth D)")
rng = np.random.default_rng(11)
mx = 0
for _ in range(10000):
    D1, D2 = rng.uniform(0, 1, 2); a1, a2 = rng.uniform(0, 2*np.pi, 2)
    k1 = np.array([D1*np.cos(a1), D1*np.sin(a1), D1]); k2 = np.array([D2*np.cos(a2), D2*np.sin(a2), D2])
    K = k1 + k2
    m2 = K[2]**2 - K[0]**2 - K[1]**2
    mx = max(mx, abs(m2 - 2*D1*D2*(1 - np.cos(a1 - a2))))
say(f"  max |m^2 - 2 D1 D2 (1 - cos)| over 10000 draws: {mx:.2e}")

# ------------------------------------------------------------------ V5 R3 feeding region by Monte Carlo
say("== V5: R3 feeding region of a surface point at height t (places with 1-t<=r<=1, t<=h<1), Monte Carlo")
rng = np.random.default_rng(5)
n = 2_000_000
r = rng.uniform(0, 1, n); h = rng.uniform(0, 1, n)
out_mask = r >= 1 - h
for t in [0.1, 0.25, 0.4226, 0.5, 0.75, 0.9]:
    lit = out_mask & (1 - r <= t) & (t <= h)
    area = lit.mean()                      # unit square has area 1
    warea = (r * lit).mean()               # weight r (circumference per unit angle)
    say(f"  t={t:.4f}: area {area:.4f} (t(1-t)={t*(1-t):.4f}); r-weighted {warea:.4f} ((1-(1-t)^2)(1-t)/2={(1-(1-t)**2)*(1-t)/2:.4f})")
ts = np.linspace(0.001, 0.999, 999)
wa = [(1-(1-t)**2)*(1-t)/2 for t in ts]
say(f"  r-weighted maximum near t = {ts[int(np.argmax(wa))]:.3f}")

# ------------------------------------------------------------------ V6 R7 by slicing a solid cone numerically
say("== V7: R7 lateral area / volume of a thin slice [h, h+dh], computed from frustum formulas")
for hh in [0.0, 0.5, 0.9]:
    dh = 1e-6
    R1, R2 = 1 - hh, 1 - hh - dh
    lat = np.pi * (R1 + R2) * np.hypot(R1 - R2, dh)
    vol = np.pi * dh * (R1*R1 + R1*R2 + R2*R2) / 3
    say(f"  h={hh}: lat/vol = {lat/vol:.4f}, 2 sqrt2/(1-h) = {2*np.sqrt(2)/(1-hh):.4f}")

# ------------------------------------------------------------------ V8 S8 by time-stepping, plus a cycle counterexample
say("== V8: S8 by time-stepping the master equation")
K = 8; beta = 2.0; Phi = -np.arange(K) / K
Q = np.zeros((K, K))
for i in range(K-1):
    Q[i, i+1] = np.exp(beta*(Phi[i+1]-Phi[i])/2); Q[i+1, i] = np.exp(beta*(Phi[i]-Phi[i+1])/2)
u = np.ones(K) / K; dt = 0.05
for _ in range(200000):
    u = u + dt * (u @ Q - u * Q.sum(1))
J = [u[i]*Q[i, i+1] - u[i+1]*Q[i+1, i] for i in range(K-1)]
say(f"  closed chain: shares min {u.min():.4f} max {u.max():.4f}; max |current| {max(abs(x) for x in J):.1e}")
# open: supply 1 per unit time at K-1, absorption 0.5*u[0]
u = np.zeros(K)
for _ in range(400000):
    du = u @ Q - u * Q.sum(1); du[K-1] += 1.0; du[0] -= 0.5*u[0]
    u = u + dt*du
J = [u[i]*Q[i, i+1] - u[i+1]*Q[i+1, i] for i in range(K-1)]
say(f"  open chain: amounts {np.round(u,3)}; currents {np.round(J,4)}; absorbed {0.5*u[0]:.4f}")
# counterexample to 'zero net flow on a closed lattice whatever the static field': directed (non-balanced) rates on a 4-cycle
C = np.zeros((4, 4))
for i in range(4):
    C[i, (i+1) % 4] = 2.0; C[(i+1) % 4, i] = 1.0
G = C - np.diag(C.sum(1))
w, V = np.linalg.eig(G.T); p = np.real(V[:, np.argmin(abs(w))]); p /= p.sum()
say(f"  closed 4-cycle with a directed (non-reversible) bias, no supply or sink: stationary {np.round(p,4)}, current per link {p[0]*C[0,1]-p[1]*C[1,0]:.4f}")

# ------------------------------------------------------------------ V9 S7 / R1 eigenvalue by power iteration and exact overlaps
say("== V9: S7/R1 largest characteristic value of the strip-overlap matrix by power iteration (exact rational entries)")
def overlap_matrix(Ng, weight=None):
    pts = [(Fr(i, Ng), Fr(j, Ng)) for i in range(Ng+1) for j in range(Ng) if i + j >= Ng]
    n = len(pts)
    M = np.zeros((n, n))
    for a, (r1, h1) in enumerate(pts):
        for b, (r2, h2) in enumerate(pts):
            lo = max(1 - r1, 1 - r2); hi = min(h1, h2)
            M[a, b] = float(max(Fr(0), hi - lo))
    return pts, M
pts, M = overlap_matrix(12)
x = np.ones(len(pts))
for _ in range(5000):
    y = M @ x; lam = np.linalg.norm(y) / np.linalg.norm(x); x = y / np.linalg.norm(y)
say(f"  N=12: places {len(pts)}, power-iteration lambda_max {lam:.4f}")
# threshold check by closed form: e* = k b (I - k rho M)^{-1} 1 exists with positive entries iff k rho lam < 1
for krl in [0.5, 0.8, 0.99, 1.01]:
    k = krl / lam
    A = np.eye(len(pts)) - k * M
    e = np.linalg.solve(A, k*np.ones(len(pts)))
    say(f"  k*rho*lam={krl}: steady solution min entry {e.min():.3e} ({'positive: bounded fixed point' if e.min() > 0 else 'not positive: no admissible bounded state'})")
# optional: the brief's 276-place numbers (N=23 gives 23*24/2 = 276 places)
pts23, M23 = overlap_matrix(23)
ev = np.sort(np.linalg.eigvalsh(M23))[::-1]
say(f"  N=23: places {len(pts23)}; second/first characteristic value, unweighted: {ev[1]/ev[0]:.3f}")
rw = np.array([float(p[0]) for p in pts23])
Mw = np.sqrt(rw)[:, None] * M23 * np.sqrt(rw)[None, :]
evw = np.sort(np.linalg.eigvalsh(Mw))[::-1]
say(f"  N=23: second/first, places weighted by r (symmetrised): {evw[1]/evw[0]:.3f}")

# ------------------------------------------------------------------ V10 R13 exact
say("== V10: R13 exact rational identity r^2 - D^2 = d(d+2D)")
bad = 0
for i in range(0, 50):
    for j in range(0, 50):
        r, D = Fr(i, 17), Fr(j, 23); d = r - D
        if r*r - D*D != d*(d + 2*D): bad += 1
say(f"  violations: {bad}")

# ------------------------------------------------------------------ V11 R14 strips in different directions
say("== V11: R14 two half-planes share only the axis; surface on the axis only at h=1 (A)")
hs = [Fr(k, 100) for k in range(0, 101)]
on_axis = [h for h in hs if 1 - h == 0]
say(f"  surface heights with r = 1-h = 0: {on_axis}")

pathlib.Path("indep_out.txt").write_text("\n".join(out) + "\n")
