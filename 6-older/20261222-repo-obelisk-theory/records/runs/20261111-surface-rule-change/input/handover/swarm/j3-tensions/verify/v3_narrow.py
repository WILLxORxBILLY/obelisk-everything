"""verify j3 T5/J3 by Monte Carlo over sampled places (j3 used dblquad and closed forms).
Population: uniform per unit volume outside the cone, 0 <= h < 1, 1 - h < r <= R (ring weight r).
Each place emits one unit. Densities per unit TRUE surface (2 pi sqrt2 (1-t) per unit height),
measured in a band [t - w/2, t + w/2].
Run: cd verify; PYTHONDONTWRITEBYTECODE=1 <venv python> v3_narrow.py
"""
import numpy as np

rng = np.random.default_rng(424242)
SQ2 = np.sqrt(2)

def sample(R, n):
    # rejection sample (r, h) with density proportional to r on [0,R] x [0,1), r > 1 - h
    out_r, out_h = [], []
    while sum(len(a) for a in out_r) < n:
        r = R * np.sqrt(rng.uniform(size=4 * n))   # density prop. to r on [0,R]
        h = rng.uniform(size=4 * n)
        ok = r > 1 - h
        out_r.append(r[ok]); out_h.append(h[ok])
    r = np.concatenate(out_r)[:n]; h = np.concatenate(out_h)[:n]
    return r, h

def total_volume_weight(R):
    # integral over region of 2 pi r dr dh (each sample carries this / n)
    # region: h in [0,1), r from (1-h) to R : 2pi * int (R^2 - (1-h)^2)/2 dh = pi (R^2 - 1/3)
    return np.pi * (R ** 2 - 1.0 / 3.0)

def densities(R, t, w, n=4_000_000):
    r, h = sample(R, n)
    wgt = total_volume_weight(R) / n
    lo, hi = t - w / 2, t + w / 2
    area = 2 * np.pi * SQ2 * (1 - t) * w   # approx true area of band (exact enough for small w)
    area = np.pi * SQ2 * ((1 - lo) ** 2 - (1 - hi) ** 2)  # exact true area of band
    # two-arm: half at h, half at 1 - r (if r <= 1)
    across = 0.5 * np.sum((h >= lo) & (h < hi))
    dl = 1 - r
    down = 0.5 * np.sum((r <= 1) & (dl >= lo) & (dl < hi))
    two = (across + down) * wgt / area
    # strip-a: uniform per unit height over [1 - r, h], length d = r + h - 1 ; overlap with band
    d = r + h - 1
    ov = np.clip(np.minimum(h, hi) - np.maximum(1 - r, lo), 0, None)
    strip = np.sum(ov / d) * wgt / area
    # feeding count (p17): places with r <= 1 whose strip covers t
    feed = np.sum((r <= 1) & (h >= t) & (1 - r <= t)) * wgt / (2 * np.pi * SQ2 * (1 - t))
    return two, strip, feed

for R in (1.0, 2.0):
    print(f"R = {R}")
    for t in (0.5, 0.9, 0.99):
        w = 0.02 * (1 - t)
        two, strip, feed = densities(R, t, w)
        exact_two = (R ** 2 + (1 - t) ** 2) / (4 * SQ2 * (1 - t))
        print(f"  t={t:5.3f} two-arm MC {two:9.4f} (formula {exact_two:9.4f}) strip-a MC {strip:7.4f}  feeding MC {feed:7.4f} (formula {(1-(1-t)**2)/(2*SQ2):7.4f})")
    print(f"  strip-a limit R/sqrt2 = {R/SQ2:.4f}; feeding limit 1/(2 sqrt2) = {1/(2*SQ2):.4f}")
# per-unit-height across-arm amount near A is pi (R^2 - D^2)/2 -> pi R^2 / 2
print("two-arm per unit height at A (limit) pi R^2/2 for R=1: %.4f" % (np.pi / 2))
print("p05's (R^2+D^2)/(4D) divides by 2 pi D (horizontal circumference); per TRUE area it is /(4 sqrt2 D); ratio sqrt2")
