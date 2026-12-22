"""T4 checks for tracker #203 (agent-written; ADDED analysis, adopts nothing).

Within one vertical slice through the axis, write r for signed distance from the axis and D = 1 - h for
depth below the apex. A cone of slope k is K_k = {|r| <= k D, D >= 0}. Depth may be weighted by c > 0 in
the metric (c = 1 is "height and horizontal distance in one unit"). For each (k, c) this script checks
four conditions and reports whether each holds:

  1. self-duality in the metric diag(1, c): the dual of K_k is K_k (sampled, full slice, r of both signs);
  2. equal cast arms in that metric: from an outside point, the down arm (vertical, to the surface at the
     same |r|, length measured as sqrt(c) * depth change) equals the across arm (horizontal, at the same D);
  3. the arm-swapping involution M = [[0, k], [1/k, 0]] (it fixes the surface direction (k, 1)) preserves
     the metric: M^T G M = G with G = diag(1, c);
  4. a medium whose rate on a link depends only on the link's length in that metric (1/length^2 scaling)
     gives the two kinds of link equal rates: a radius step of one cell has metric length 1, a depth step of
     one surface cell is 1/k in D, metric length sqrt(c)/k.

Expected: all four hold together exactly when k = sqrt(c). Standard library and numpy only."""
import numpy as np

rng = np.random.default_rng(13)
P = np.c_[rng.uniform(-3, 3, 40000), rng.uniform(0, 3, 40000)]  # (r, D), full slice


def dual_is_self(k, c):
    # dual cone of K_k under <p, q> = r r' + c D D': points with nonnegative pairing against both boundary rays
    rays = np.array([[k, 1.0], [-k, 1.0]])
    G = np.diag([1.0, c])
    in_dual = np.all(P @ G @ rays.T >= -1e-12, axis=1)
    in_K = np.abs(P[:, 0]) <= k * P[:, 1] + 1e-12
    return float(np.mean(in_dual == in_K))


def arms_equal(k, c):
    out = P[np.abs(P[:, 0]) > k * P[:, 1] + 1e-6]
    r = np.abs(out[:, 0]); D = out[:, 1]
    down = np.sqrt(c) * (r / k - D)   # vertical move to depth r/k, measured in the metric
    across = r - k * D                # horizontal move to radius k D
    return float(np.max(np.abs(down - across)))


def mirror_isometric(k, c):
    M = np.array([[0.0, k], [1.0 / k, 0.0]]); G = np.diag([1.0, c])
    return float(np.max(np.abs(M.T @ G @ M - G)))


def rate_ratio(k, c):
    radius_len = 1.0; depth_len = np.sqrt(c) / k
    return (radius_len / depth_len) ** 2   # across-link rate / down-link rate under 1/length^2 scaling


print("k      c      dual==cone  max|down-across|  |M^T G M - G|  across/down rate   all four?")
for c in (1.0, 4.0, 0.25):
    for k in (0.5, 1.0, 2.0, np.sqrt(c)):
        d = dual_is_self(k, c); a = arms_equal(k, c); m = mirror_isometric(k, c); q = rate_ratio(k, c)
        ok = d > 0.9999 and a < 1e-9 and m < 1e-12 and abs(q - 1) < 1e-12
        print(f"{k:<6.3g} {c:<6.3g} {d:<11.4f} {a:<17.3e} {m:<14.3e} {q:<17.4g} {ok}")
