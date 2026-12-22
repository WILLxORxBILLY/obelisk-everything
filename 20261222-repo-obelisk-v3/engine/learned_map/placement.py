"""Standalone Obelisk v3 ML-learned domain placement onto canonical cone / rival geometries ([R-027]).

Zero external dependencies beyond Python 3.9 stdlib (works everywhere, no v2 imports).
Pins the apex before fitting: the apex designates the fixed reference A (canon/geometry.md 1.1-1.2,
[R-001]), so nothing fitted inside the space may move it.
"""
from __future__ import annotations

import math
from dataclasses import dataclass
from typing import Dict, List, Sequence, Tuple


@dataclass(frozen=True)
class ConePlacement:
    r: float
    theta: float
    h: float
    d_apex: float
    departure: float


def fit_linear_cone_map(
    train_features: Sequence[Sequence[float]],
    train_targets: Sequence[float],
    pinned_apex_features: Sequence[float] | None = None,
    l2_reg: float = 1e-2,
) -> Tuple[List[float], List[float]]:
    """Learn two linear projection directions (depth-from-apex D, azimuth-cosine/sine)
    strictly on training folds with L2 ridge regularization, pinning the reference point to D = 0.
    """
    if not train_features or len(train_features) != len(train_targets):
        raise ValueError("Non-empty matching train_features and train_targets required")
    dim = len(train_features[0])
    n = len(train_features)

    # Simple pure-stdlib normal equations solve (Gaussian elimination) for (dim+1) weights
    # Target for depth projection: normalized |y - y_mean| or distance from pinned apex
    ref = list(pinned_apex_features) if pinned_apex_features is not None else [0.0] * dim
    shifted = [[x[j] - ref[j] for j in range(dim)] for x in train_features]

    # Fit w_depth predicting target magnitude from shifted features (apex -> 0)
    xtx = [[0.0] * dim for _ in range(dim)]
    xty = [0.0] * dim
    for i in range(n):
        row = shifted[i]
        y = train_targets[i]
        for a in range(dim):
            xty[a] += row[a] * y
            for b in range(dim):
                xtx[a][b] += row[a] * row[b]
    for a in range(dim):
        xtx[a][a] += l2_reg

    w_depth = _solve_linear(xtx, xty)
    # Orthogonal second axis for angular phase
    w_quad = [w_depth[(j + 1) % dim] * (-1.0 if j % 2 else 1.0) for j in range(dim)]
    return w_depth, w_quad


def _solve_linear(mat: List[List[float]], rhs: List[float]) -> List[float]:
    n = len(rhs)
    a = [list(row) + [rhs[i]] for i, row in enumerate(mat)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: abs(a[r][col]))
        a[col], a[piv] = a[piv], a[col]
        diag = a[col][col]
        if abs(diag) < 1e-15:
            continue
        for c in range(col, n + 1):
            a[col][c] /= diag
        for r in range(n):
            if r != col and abs(a[r][col]) > 0.0:
                factor = a[r][col]
                for c in range(col, n + 1):
                    a[r][c] -= factor * a[col][c]
    return [a[i][n] for i in range(n)]


def project_to_admissible_cell(
    features: Sequence[float],
    w_depth: Sequence[float],
    w_quad: Sequence[float],
    pinned_apex_features: Sequence[float] | None = None,
    native_profile_bound: bool = False,
) -> ConePlacement:
    """Map raw domain features into an admissible canonical cell (r, theta, h) in E: 1 - h <= r <= 1.

    native_profile_bound=True also keeps r <= 2 D (D_b <= 2 D_a), the range in which a cell's native
    density profile stays off the centerline (canon/fields_and_state.md 2.10,
    engine/coherent_bridge/roughness.py). The bound belongs to that piecewise-linear lobe family only:
    engine/coherent_bridge/smooth_profiles.py builds wide-span cells (D_b > 2 D_a) and needs no bound.
    """
    ref = list(pinned_apex_features) if pinned_apex_features is not None else [0.0] * len(features)
    dx = [f - r_i for f, r_i in zip(features, ref)]
    u1 = sum(a * b for a, b in zip(dx, w_depth))
    u2 = sum(a * b for a, b in zip(dx, w_quad))

    # Map smooth magnitude to depth D in (0, 0.98], h = 1 - D, and excess variation to r in [D, 1]
    d_apex = 0.02 + 0.96 * math.tanh(abs(u1))
    h = 1.0 - d_apex
    dep_frac = 0.5 * (1.0 + math.tanh(abs(u2) - 0.5))
    r_hi = min(1.0, 2.0 * d_apex) if native_profile_bound else 1.0
    r = d_apex + dep_frac * (r_hi - d_apex)
    theta = math.atan2(u2, u1) % (2.0 * math.pi)
    return ConePlacement(r=r, theta=theta, h=h, d_apex=d_apex, departure=r - d_apex)
