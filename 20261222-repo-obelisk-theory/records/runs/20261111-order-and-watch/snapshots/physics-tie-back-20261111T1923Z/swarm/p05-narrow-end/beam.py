"""Spreading-beam form (BRIEF section 3(d)) built as a ray model, and its S3 limit.

Cone surface: r = 1 - z, 0 <= z <= 1 (lateral surface only; apex A at z = 1).
A place at (r, 0, h) (theta = 0) sends half its emission down (-z) and half across (-x),
each arm as a pencil of rays whose directions are uniform in a cone of half-angle beta about
the arm direction. beta = 0 is the right-angle cast S3 exactly. A ray that does not meet the
lateral surface 'lands on nothing' and is counted as such (no rule imposed on it).

Outputs (all from fixed seeds):
 A. fraction of a place's emission landing in the cap within depth eps of A, vs departure d
    and place height h, for several beta; compared with the irradiance bound
    (1/2) * cap_projected_area / (pi beta^2 l^2) per arm.
 B. iso-return: for a band of thickness Delta at height h, the departure at which a place at
    that height lands a fixed return R on the band; log-log slope against (1 - h).
 C. arriving energy per unit TRUE surface area on the band (max over the band), showing the
    flat-in-height irradiance law ~ 1/l^2 in the overspill regime.
Run: cd <this folder>; PYTHONDONTWRITEBYTECODE=1 <venv python> beam.py
"""
import numpy as np

RNG = np.random.default_rng(20261111)


def sample_dirs(axis, beta, n):
    axis = np.asarray(axis, float); axis /= np.linalg.norm(axis)
    if beta == 0:
        return np.tile(axis, (n, 1))
    cosb = np.cos(beta)
    c = RNG.uniform(cosb, 1.0, n)
    s = np.sqrt(1 - c * c)
    ph = RNG.uniform(0, 2 * np.pi, n)
    tmp = np.array([1.0, 0, 0]) if abs(axis[0]) < 0.9 else np.array([0, 1.0, 0])
    u = np.cross(axis, tmp); u /= np.linalg.norm(u)
    v = np.cross(axis, u)
    return (c[:, None] * axis + s[:, None] * (np.cos(ph)[:, None] * u + np.sin(ph)[:, None] * v))


def land(p, V):
    """Landing height on the lateral surface for rays p + t V (t > 0); NaN if none."""
    px, py, pz = p
    vx, vy, vz = V[:, 0], V[:, 1], V[:, 2]
    w0 = 1 - pz
    A = vx**2 + vy**2 - vz**2
    B = 2 * (px * vx + py * vy + w0 * vz)
    C = px**2 + py**2 - w0**2
    out = np.full(len(V), np.nan)
    best = np.full(len(V), np.inf)
    disc = B * B - 4 * A * C
    with np.errstate(invalid="ignore", divide="ignore"):
        sq = np.sqrt(np.where(disc >= 0, disc, np.nan))
        lin = np.abs(A) < 1e-12
        t1 = np.where(lin, -C / B, (-B - sq) / (2 * A))
        t2 = np.where(lin, np.nan, (-B + sq) / (2 * A))
    for t in (t1, t2):
        z = pz + t * vz
        w = 1 - z
        ok = (t > 1e-12) & (w >= 0) & (w <= 1) & np.isfinite(t)
        upd = ok & (t < best)
        best[upd] = t[upd]
        out[upd] = z[upd]
    return out, best


def cast(r, h, beta, n):
    p = np.array([r, 0.0, h])
    zd, td = land(p, sample_dirs([0, 0, -1], beta, n))
    za, ta = land(p, sample_dirs([-1, 0, 0], beta, n))
    return zd, za   # each arm carries weight 1/2, each ray weight 1/(2n)


def frac(z, cond):
    return np.mean(np.where(np.isnan(z), False, cond(np.nan_to_num(z, nan=-9))))


def part_A():
    eps = 0.1
    n = 400_000
    print(f"== A. fraction of emission landing within depth eps={eps} of A ==")
    print("place level with the cap: h = 0.97 (across arm aims into the cap); r = 1 - h + d")
    print(f"{'beta':>6} {'d':>6} {'cap':>9} {'miss':>7} {'asym':>9} {'rigorous':>9}")
    h = 0.97
    for beta in (0.0, 0.05, 0.1, 0.2):
        for d in (0.05, 0.1, 0.2, 0.5, 1.0, 2.0, 4.0):
            r = 1 - h + d
            zd, za = cast(r, h, beta, n)
            cap = 0.5 * frac(zd, lambda z: z >= 1 - eps) + 0.5 * frac(za, lambda z: z >= 1 - eps)
            miss = 0.5 * np.isnan(zd).mean() + 0.5 * np.isnan(za).mean()
            # irradiance bound: across arm sees cap silhouette area eps^2 (triangle), distance
            # >= d; down arm sees cap from above as a disc of area pi eps^2, distance >= h-(1-eps)
            if beta > 0:
                b_across = 0.5 * eps**2 / (np.pi * beta**2 * d**2)
                b = min(1.0, b_across) + (0.0 if r > eps else 0.5)
                Om = 2 * np.pi * (1 - np.cos(beta))
                rig = min(1.0, 2 * np.sqrt(2) * np.pi * eps**2 / (Om * d**2))
            else:
                b = rig = float("nan")
            print(f"{beta:6.2f} {d:6.2f} {cap:9.5f} {miss:7.3f} {b:9.5f} {rig:9.5f}")
    print("\nsame, place lower: h = 0.5 (across arm aims at mid-height, outside the cap)")
    for beta in (0.0, 0.1, 0.2):
        for d in (0.1, 0.5, 1.0, 2.0):
            r = 1 - 0.5 + d
            zd, za = cast(r, 0.5, beta, n)
            cap = 0.5 * frac(zd, lambda z: z >= 1 - eps) + 0.5 * frac(za, lambda z: z >= 1 - eps)
            print(f"{beta:6.2f} {d:6.2f} {cap:9.5f}")


def band_return(h, d, beta, Delta, n):
    r = 1 - h + d
    zd, za = cast(r, h, beta, n)
    inb = lambda z: np.abs(z - h) <= Delta / 2
    return 0.5 * frac(zd, inb) + 0.5 * frac(za, inb)


def part_B():
    beta, Delta, R, n = 0.1, 0.02, 0.01, 200_000
    print(f"\n== B. iso-return: departure needed to land R={R} on the band of thickness "
          f"{Delta} at height h (place at height h); beta={beta} ==")
    ds = np.geomspace(0.02, 20, 70)
    rows = []
    for h in (0.5, 0.7, 0.8, 0.9, 0.95, 0.98):
        vals = np.array([band_return(h, d, beta, Delta, n) for d in ds])
        # largest d with return >= R (return decreases with d in this range)
        okd = ds[vals >= R]
        dstar = okd.max() if len(okd) else np.nan
        pred_l = np.sqrt((1 - h) * Delta / (np.pi * beta**2 * R))  # 0.5*2(1-h)Delta/(pi b^2 l^2)=R
        rows.append((h, dstar, pred_l))
        print(f"h={h:5.2f}  1-h={1-h:5.2f}  d*={dstar:8.4f}   l*(pred, overspill)={pred_l:8.4f}")
    rows = np.array(rows)
    good = np.isfinite(rows[:, 1])
    sl = np.polyfit(np.log(1 - rows[good, 0]), np.log(rows[good, 1] + (1 - rows[good, 0])), 1)[0]
    print(f"log-log slope of l* = d* + (1-h) against (1-h): {sl:.3f} (overspill law predicts 0.5)")


def part_C():
    beta, n, Delta = 0.1, 400_000, 0.02
    print(f"\n== C. arriving per unit true surface area on the band at the place's own height "
          f"(beta={beta}); band area = 2*pi*(1-h)*Delta*sqrt(2); angular footprint resolved "
          f"by binning theta ==")
    print(f"{'h':>5} {'d':>5} {'total on band':>14} {'peak per area':>14} {'1/(2 pi beta^2 l^2)':>20}")
    for d in (0.3, 1.0, 3.0):
        for h in (0.5, 0.8, 0.95):
            r = 1 - h + d
            p = np.array([r, 0.0, h])
            V = sample_dirs([-1, 0, 0], beta, n)
            z, t = land(p, V)
            ok = ~np.isnan(z) & (np.abs(z - h) <= Delta / 2)
            pts = p + t[ok, None] * V[ok]
            th = np.arctan2(pts[:, 1], pts[:, 0])
            nb = 41
            edges = np.linspace(-np.pi, np.pi, nb + 1)
            cnt, _ = np.histogram(th, edges)
            area_bin = (1 - h) * (2 * np.pi / nb) * Delta * np.sqrt(2)
            peak = (0.5 * cnt / n / area_bin).max()
            tot = 0.5 * ok.mean()
            print(f"{h:5.2f} {d:5.1f} {tot:14.5f} {peak:14.4f} {0.5/(np.pi*beta**2*d**2):20.4f}")
    print("(peak per area is irradiance x cos(incidence) <= the bound; it does not grow toward A)")


if __name__ == "__main__":
    part_A()
    part_B()
    part_C()
