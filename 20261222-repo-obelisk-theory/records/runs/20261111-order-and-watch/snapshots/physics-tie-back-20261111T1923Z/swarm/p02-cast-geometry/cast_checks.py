"""Brute-force numerical checks of the cast geometry (package p02-cast-geometry).

Cone surface: r = 1 - h, 0 <= h <= 1 (apex A at h = 1, rim at h = 0, radius 1).
A place x = (r, h, theta). Readings (agent's, adopt nothing):
  down arm   = vertical ray from x downward;
  across arm = horizontal ray from x toward the axis, in x's own half-plane theta;
  wedge rays = rays from x in its half-plane with direction between the two arms.
Every check computes the geometry by marching/bisection along rays against the surface
(not by plugging in the closed forms) and then compares with the closed forms of RESULT.md.

Run:  cd <this folder>; PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python cast_checks.py
"""
import numpy as np

rng = np.random.default_rng(20261111)
OUT = []


def say(*a):
    s = " ".join(str(x) for x in a)
    print(s)
    OUT.append(s)


def hit_surface_2d(p, v, tan_a=1.0, tmax=10.0, n=4001):
    """First hit of the ray p + t v (t >= 0) with the slanted surface r = tan_a (1 - h),
    0 <= h <= 1, in the meridian half-plane (r >= 0). Brute force: march, then bisect.
    Returns (t, point) or (None, None)."""
    t = np.linspace(0.0, tmax, n)
    P = p[None, :] + t[:, None] * v[None, :]
    f = P[:, 0] - tan_a * (1.0 - P[:, 1])  # > 0 outside, < 0 inside (signed, r may go negative)
    idx = np.where((f[:-1] == 0.0) | (f[:-1] * f[1:] < 0.0))[0]
    if len(idx) == 0:
        return None, None
    i = idx[0]
    g = lambda m: (p + m * v)[0] - tan_a * (1.0 - (p + m * v)[1])
    a, b = t[i], t[i + 1]
    if f[i] == 0.0:
        a = b = t[i]
    for _ in range(60):
        m = 0.5 * (a + b)
        if g(a) * g(m) <= 0:
            b = m
        else:
            a = m
    tt = 0.5 * (a + b)
    q = p + tt * v
    if -1e-9 <= q[1] <= 1 + 1e-9 and q[0] >= -1e-9:
        return tt, q
    # the ray crossed the slant LINE off the surface piece; a straight ray meets that line once.
    return None, None


DOWN = np.array([0.0, -1.0])
ACROSS = np.array([-1.0, 0.0])

# ---------------------------------------------------------------- 1. landing and lengths
say("== 1. Where each arm lands; lengths (grid r in [0,1.6], h in [-0.3,1.3], step 0.02) ==")
rs = np.round(np.arange(0.0, 1.6001, 0.02), 10)
hs = np.round(np.arange(-0.3, 1.3001, 0.02), 10)
n_out = n_both = 0
max_err_land = max_err_len = 0.0
mismatch_pred = 0
cases = {}
for r in rs:
    for h in hs:
        if r < 1 - h - 1e-12:
            continue  # inside the cone: factspace, not a place
        n_out += 1
        x = np.array([r, h])
        d = r + h - 1
        if abs(d) < 1e-12:
            # on the surface: both arms of length 0 land at x itself when 0<=h<=1
            continue
        td, qd = hit_surface_2d(x, DOWN)
        ta, qa = hit_surface_2d(x, ACROSS, tmax=max(r, 1e-9) * 1.0000001)
        pred_down = (r <= 1 + 1e-12)          # and outside, which holds here
        pred_across = (-1e-12 <= h <= 1 + 1e-12)
        if (td is not None) != pred_down or (ta is not None) != pred_across:
            mismatch_pred += 1
        key = (td is not None, ta is not None)
        reg = ("r<=1" if r <= 1 + 1e-12 else "r>1") + "," + (
            "h<0" if h < -1e-12 else ("h>1" if h > 1 + 1e-12 else "0<=h<=1"))
        cases.setdefault(reg, set()).add(key)
        if td is not None:
            max_err_land = max(max_err_land, abs(qd[1] - (1 - r)), abs(qd[0] - r))
            max_err_len = max(max_err_len, abs(td - d))
        if ta is not None:
            max_err_land = max(max_err_land, abs(qa[1] - h), abs(qa[0] - (1 - h)))
            max_err_len = max(max_err_len, abs(ta - d))
        if td is not None and ta is not None:
            n_both += 1
say(f"places on/outside checked: {n_out}; strictly outside with both arms landing: {n_both}")
say(f"max |landing point - closed form| = {max_err_land:.2e}; max |arm length - d| = {max_err_len:.2e}")
say(f"cases where brute-force landing disagrees with (down lands iff r<=1, across lands iff 0<=h<=1): {mismatch_pred}")
for reg in sorted(cases):
    say(f"  region {reg:14s}: (down lands, across lands) observed = {sorted(cases[reg])}")

# ---------------------------------------------------------------- 2. 45 degrees only
say("\n== 2. Equal arms at 45 degrees only (cone r = tan(a)(1-h), apex fixed at h=1) ==")
for deg in [20, 30, 40, 44, 45, 46, 50, 60, 70]:
    ta_ = np.tan(np.radians(deg))
    ratios = []
    diffs = []
    for _ in range(300):
        h = rng.uniform(0.0, 1.0)
        rmax_surf = ta_ * (1 - h)
        r = rmax_surf + rng.uniform(0.01, 0.5)
        x = np.array([r, h])
        td, _ = hit_surface_2d(x, DOWN, tan_a=ta_, tmax=5)
        tA, _ = hit_surface_2d(x, ACROSS, tan_a=ta_, tmax=r * 1.0000001)
        if td is None or tA is None:
            continue
        ratios.append(td / tA)
        diffs.append(abs(td - tA))
    ratios = np.array(ratios)
    say(f"half-angle {deg:2d} deg: n={len(ratios):3d}  down/across ratio min={ratios.min():.9f} "
        f"max={ratios.max():.9f}  cot(a)={1/ta_:.9f}  max|down-across|={max(diffs):.3e}")

# ---------------------------------------------------------------- 3. the lit strip
say("\n== 3. The lit strip: rays of the right-angle wedge (psi from 0=down to 90deg=across) ==")
max_end_err = 0.0
max_gap = 0.0
max_t_err = 0.0
mono_fail = 0
foot_err = 0.0
psis = np.linspace(0, np.pi / 2, 721)
for _ in range(200):
    h = rng.uniform(0.05, 1.0)
    r = rng.uniform(1 - h + 0.02, 1.0)
    x = np.array([r, h])
    d = r + h - 1
    heights = []
    tmin, tmin_psi = 1e9, None
    for psi in psis:
        v = np.array([-np.sin(psi), -np.cos(psi)])
        t, q = hit_surface_2d(x, v, tmax=2.0, n=801)
        heights.append(q[1])
        max_t_err = max(max_t_err, abs(t - d / (np.sin(psi) + np.cos(psi))))
        if t < tmin:
            tmin, tmin_psi = t, psi
    heights = np.array(heights)
    max_end_err = max(max_end_err, abs(heights[0] - (1 - r)), abs(heights[-1] - h))
    if np.any(np.diff(heights) < -1e-12):
        mono_fail += 1
    max_gap = max(max_gap, np.max(np.diff(heights)) / d)
    foot_err = max(foot_err, abs(tmin - d / np.sqrt(2)), abs(tmin_psi - np.pi / 4))
say(f"200 places, 721 rays each: max endpoint error = {max_end_err:.2e} (heights 1-r and h)")
say(f"monotone failures = {mono_fail}; largest gap between consecutive hits / d = {max_gap:.2e} (covers the strip)")
say(f"max |ray length - d/(sin psi + cos psi)| = {max_t_err:.2e}; shortest ray at psi=45deg, length d/sqrt2: err {foot_err:.2e}")

# ---------------------------------------------------------------- 4. receiving wedge
say("\n== 4. Receiving wedge at a surface point: who lights s? ==")
mis = 0
tot = 0
psis4 = np.linspace(0, np.pi / 2, 181)
for _ in range(12):
    rho = rng.uniform(0.05, 0.95)
    hs_ = 1 - rho
    for r in np.arange(0.0, 1.6, 0.05):
        for h in np.arange(0.0, 1.0001, 0.05):
            if r + h - 1 <= 1e-9:
                continue
            if min(abs(r - rho), abs(h - hs_)) < 6e-3:
                continue  # borderline, within tolerance of the quadrant's edges
            x = np.array([r, h])
            H = []
            for psi in psis4:
                v = np.array([-np.sin(psi), -np.cos(psi)])
                t, q = hit_surface_2d(x, v, tmax=3.0, n=301)
                H.append(np.nan if q is None else q[1])
            H = np.array(H)
            # s is lit if two consecutive landed rays bracket its height (rays are dense)
            lit = bool(np.any((np.minimum(H[:-1], H[1:]) <= hs_) & (np.maximum(H[:-1], H[1:]) >= hs_)))
            pred = (r >= rho) and (h >= hs_)
            tot += 1
            mis += (lit != pred)
say(f"(surface point, place) pairs tested: {tot}; disagreements with 'r_x >= rho_s and h_x >= h_s': {mis}")

# ---------------------------------------------------------------- 5. mirror reflection in 3D
say("\n== 5. Mirror reflection at the surface in 3D: down -> out, across -> up ==")
def F(P):
    return np.hypot(P[0], P[1]) - (1 - P[2])
emax = 0.0
az_max = 0.0
for _ in range(500):
    th = rng.uniform(0, 2 * np.pi)
    hh = rng.uniform(0.02, 0.98)
    rr = 1 - hh
    P = np.array([rr * np.cos(th), rr * np.sin(th), hh])
    eps = 1e-6
    g = np.array([(F(P + eps * e) - F(P - eps * e)) / (2 * eps) for e in np.eye(3)])
    nrm = g / np.linalg.norm(g)
    ehat = np.array([np.cos(th), np.sin(th), 0.0])
    ethat = np.array([-np.sin(th), np.cos(th), 0.0])
    down = np.array([0, 0, -1.0])
    across = -ehat
    Rd = down - 2 * down.dot(nrm) * nrm
    Ra = across - 2 * across.dot(nrm) * nrm
    emax = max(emax, np.linalg.norm(Rd - ehat), np.linalg.norm(Ra - np.array([0, 0, 1.0])))
    # a general wedge ray in the meridian plane stays in it after reflection
    psi = rng.uniform(0, np.pi / 2)
    v = -np.sin(psi) * ehat - np.cos(psi) * np.array([0, 0, 1.0])
    Rv = v - 2 * v.dot(nrm) * nrm
    az_max = max(az_max, abs(Rv.dot(ethat)))
    emax = max(emax, np.linalg.norm(Rv - (np.cos(psi) * ehat + np.sin(psi) * np.array([0, 0, 1.0]))))
say(f"500 surface points: max error of (down->out, across->up, (sin,cos)->(cos,sin) swap) = {emax:.2e}")
say(f"max out-of-meridian component of a reflected wedge ray = {az_max:.2e}")

# ---------------------------------------------------------------- 6. receiving back
say("\n== 6. Which surface points send reflected light to x? (all senders on a grid, all wedge rays) ==")
# senders: grid of outside places with h in [0,1], r in [0,2]; each emits 91 wedge rays.
senders = [(r, h) for r in np.arange(0.0, 2.0001, 0.025) for h in np.arange(0.0, 1.0001, 0.025)
           if r + h - 1 > 1e-9]
hits = []  # (surface point, reflected direction, sender)
for (r, h) in senders:
    x = np.array([r, h])
    for psi in np.linspace(0, np.pi / 2, 91):
        v = np.array([-np.sin(psi), -np.cos(psi)])
        t, q = hit_surface_2d(x, v, tmax=3.0, n=301)
        if q is None:
            continue
        nrm = np.array([1.0, 1.0]) / np.sqrt(2)
        u = v - 2 * v.dot(nrm) * nrm
        hits.append((q, u, x))
say(f"senders {len(senders)}, reflected rays {len(hits)}")
Q = np.array([hh[0] for hh in hits]); U = np.array([hh[1] for hh in hits]); X = np.array([hh[2] for hh in hits])
max_strip_err = 0.0
self_ret = []
partner_err = 0.0
for (r, h) in [(0.6, 0.7), (0.9, 0.4), (0.3, 0.95), (1.0, 0.5), (0.75, 0.75)]:
    x = np.array([r, h]); d = r + h - 1
    w = x[None, :] - Q
    dist_along = (w * U).sum(1)
    perp = np.abs(w[:, 0] * U[:, 1] - w[:, 1] * U[:, 0])
    ok = (dist_along > 0) & (perp < 4e-3)
    hq = Q[ok, 1]
    say(f"x=(r={r},h={h}), d={d:.3f}: reflected rays reaching x leave the surface at heights "
        f"[{hq.min():.4f}, {hq.max():.4f}]; strip is [{1-r:.4f}, {h:.4f}]")
    max_strip_err = max(max_strip_err, abs(hq.min() - (1 - r)), abs(hq.max() - h))
    # the sender of the reflected ray reaching x from s is on the swapped line s + tau (dh, dr)
    for k in np.where(ok)[0]:
        s = Q[k]; dr, dh = x - s; snd = X[k] - s
        cross = abs(snd[0] * dr - snd[1] * dh)  # snd parallel to (dh, dr)
        partner_err = max(partner_err, cross / (np.linalg.norm(snd) * np.hypot(dr, dh) + 1e-15))
        if np.linalg.norm(X[k] - x) < 1e-9:
            self_ret.append((x, s))
say(f"max |reach interval - strip endpoints| = {max_strip_err:.2e} (grid/tolerance limited)")
say(f"max sine of angle between (sender - s) and swapped (dh, dr) = {partner_err:.2e}")
ok_foot = all(abs(s[1] - (x[1] - (x[0] + x[1] - 1) / 2)) < 1e-6 for x, s in self_ret)
say(f"own light returned to x: {len(self_ret)} cases, all at the normal foot height h - d/2: {ok_foot}")
# arm partners
pe = 0.0
for _ in range(1000):
    h = rng.uniform(0, 1); r = rng.uniform(1 - h, 1.0); d = r + h - 1
    xs = np.array([r + d, h - d]); xss = np.array([r - d, h + d])
    _, q1 = hit_surface_2d(np.array([r, h]), DOWN)
    _, q2 = hit_surface_2d(xs, ACROSS, tmax=xs[0] * 1.0000001)
    pe = max(pe, np.linalg.norm(q1 - q2), abs((xs.sum() - 1) - d))
    if xss[1] <= 1:
        _, q3 = hit_surface_2d(np.array([r, h]), ACROSS, tmax=r * 1.0000001)
        _, q4 = hit_surface_2d(xss, DOWN)
        pe = max(pe, np.linalg.norm(q3 - q4), abs((xss.sum() - 1) - d))
say(f"arm partners x*=(r+d,h-d), x**=(r-d,h+d): max landing mismatch / d mismatch = {pe:.2e}")

# ---------------------------------------------------------------- 7. overlap only in the same direction
say("\n== 7. Strips of two places meet only in the same direction (3D sampling) ==")
def strip3d(r, h, th, n=400):
    hh = np.linspace(max(0.0, 1 - r), min(1.0, h), n)
    rr = 1 - hh
    return np.stack([rr * np.cos(th), rr * np.sin(th), hh], 1)
mind_diff = []
apex_cases = 0
for _ in range(400):
    th1, th2 = rng.uniform(0, 2 * np.pi, 2)
    if abs(np.angle(np.exp(1j * (th1 - th2)))) < 1e-3:
        continue
    top = rng.random() < 0.15
    h1 = 1.0 if top else rng.uniform(0.1, 0.99); h2 = 1.0 if top else rng.uniform(0.1, 0.99)
    r1 = rng.uniform(1 - h1 + 0.01, 1.0); r2 = rng.uniform(1 - h2 + 0.01, 1.0)
    A1 = strip3d(r1, h1, th1); A2 = strip3d(r2, h2, th2)
    dmin = np.min(np.linalg.norm(A1[:, None, :] - A2[None, :, :], axis=2))
    if top:
        apex_cases += 1
        if dmin > 1e-9:
            say(f"  apex case failed: {dmin}")
    else:
        mind_diff.append(dmin / min(1 - max(h1, h2) + 1e-12, 1))
say(f"different directions, both heights < 1: smallest (min distance / (1 - higher height)) = {min(mind_diff):.3f} (> 0: never meet)")
say(f"different directions, both at height 1: {apex_cases} pairs, all share exactly the apex A")
mis = 0
for _ in range(2000):
    h1, h2 = rng.uniform(0, 1, 2)
    r1 = rng.uniform(1 - h1, 1); r2 = rng.uniform(1 - h2, 1)
    A1 = strip3d(r1, h1, 0.3, 300); A2 = strip3d(r2, h2, 0.3, 300)
    lo = max(1 - r1, 1 - r2); hi = min(h1, h2)
    meet = np.min(np.abs(A1[:, None, 2] - A2[None, :, 2])) < 2e-3 and hi >= lo - 2e-3
    if abs(hi - lo) < 5e-3:
        continue
    mis += (meet != (hi >= lo))
say(f"same direction: 2000 pairs, disagreements with 'max(1-r1,1-r2) <= min(h1,h2)': {mis}")

# ---------------------------------------------------------------- 8. the bridge
say("\n== 8. The bridge: r^2 - (1-h)^2 = d (d + 2(1-h)) ==")
R = rng.uniform(-0.5, 2.0, 200000); H = rng.uniform(-0.5, 1.5, 200000)
D = 1 - H; d = R + H - 1
say(f"polynomial identity, 200000 random (r,h) incl. inside and out of range: max residual = {np.max(np.abs(R**2 - D**2 - d*(d + 2*D))):.2e}")
sep_lean = np.sqrt(np.maximum(R**2 - D**2, 0.0))  # Lean's Real.sqrt sends negatives to 0
good = R**2 >= D**2
say(f"with sep = sqrt clamped as in Lean: identity sep^2 = d(d+2D) holds on {np.mean(np.isclose(sep_lean**2, d*(d+2*D))[good]):.3f} of points with r^2>=D^2 "
    f"and on {np.mean(np.isclose(sep_lean**2, d*(d+2*D))[~good]):.3f} of points with r^2<D^2")
# tan(alpha/2) = d/sigma with alpha = arccos(D/r), for 0 <= D < r
m = (D >= 0) & (D < R) & (R > 0)
alpha = np.arccos(D[m] / R[m])
say(f"tan(alpha/2) = d/sigma, alpha = arccos(D/r), on {m.sum()} points: max rel residual = "
    f"{np.max(np.abs(np.tan(alpha/2) - d[m]/sep_lean[m]) / (1 + np.abs(d[m]/sep_lean[m]))):.2e}")

with open("cast_checks.out", "w") as f:
    f.write("\n".join(OUT) + "\n")
