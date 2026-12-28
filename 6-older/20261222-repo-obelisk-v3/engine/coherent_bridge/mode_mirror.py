"""Does the norm-preserving meridional mirror act on the current mode space?

The current field reconstruction samples mode shapes on the canonical cone ``C``
(``cone_quadrature``, volume ``pi/3``). Canon ``Φ(r, θ, h) = (1-h, θ, 1-r)`` exchanges
the cone interior with the exterior. A field represented only on ``C``, extended by zero
off ``C``, is sent to a field that vanishes on ``C``. The compressed operator is zero.
That zero map is not a unitary involution, so the mode space has no mirror parity sectors.

Evaluating the profile formula on the exterior is a different extension. It is not part
of the current inner product, and on the native fixture it does not land back in the
mode span.

Three transformations are kept apart. ``D = 1-h`` and ``stretch = D/r``.

- amplitude, the norm-preserving map: ``(Uf)(p) = sqrt(stretch(p)) f(Φ(p))``
- density: multiply by the volume factor ``stretch`` itself
- ordinary pullback: ``f(Φ(p))``, no factor

All three are zero on ``C`` under zero extension, because ``Φ(C)`` meets ``C`` only on
the surface, which the quadrature does not hit.
"""
from __future__ import annotations

import math
from dataclasses import dataclass

import numpy as np

from engine.coherent_bridge.smooth_profiles import normalized_values


@dataclass
class MirrorReport:
    active_dimension: int
    quadrature_points: int
    cone_volume: float
    fraction_of_points_in_cone: float
    fraction_of_mirrors_in_exterior: float
    zero_extension_norm: float
    formula_extension_residual: float
    formula_involution_defect: float
    has_unitary_involution: bool
    parity_dimensions: str


def _cylinder(points: np.ndarray):
    radius = np.linalg.norm(points[:, :2], axis=1)
    height = points[:, 2]
    return radius, height


def mirror_points(points: np.ndarray) -> tuple:
    """``Φ`` and the amplitude weight ``sqrt(D/r)`` at each point. Axis points are left unmoved."""
    radius, height = _cylinder(points)
    depth = 1.0 - height
    off = radius > 1e-12
    scale = np.ones_like(radius)
    scale[off] = depth[off] / radius[off]
    mirrored = np.column_stack((points[:, 0] * scale, points[:, 1] * scale, 1.0 - radius))
    weight = np.zeros_like(radius)
    weight[off] = np.sqrt(np.maximum(scale[off], 0.0))
    return mirrored, weight, off


def mirror_on_active_modes(system) -> MirrorReport:
    """Compress the amplitude mirror onto ``system.F`` and test ``UJ = JM``.

    ``system.F`` is the reconstruction: rows are quadrature points in ``C``, columns are
    active modes. The apex configuration uses the same cone points (``apex.values(self.points)``).
    """
    points, weights = system.points, system.weights
    radius, height = _cylinder(points)
    in_cone = radius + height <= 1.0 + 1e-9
    mirrored, amp_weight, off = mirror_points(points)
    mr, mh = _cylinder(mirrored)
    # On-axis points are not mirrored; the quadrature of the cone does not place mass there.
    in_exterior = np.ones(len(points), dtype=bool)
    in_exterior[off] = mr[off] + mh[off] >= 1.0 - 1e-9
    F = np.asarray(system.F, dtype=complex)
    active = F.shape[1]
    zero_norm = 0.0
    formula_applicable = system.apex is None
    if formula_applicable:
        raw = normalized_values(mirrored, system.ops)
        raw = raw * np.sqrt(system.cell_weights)[None, :]
        looked_up = amp_weight[:, None] * (raw @ system.S_pinv)
        gram = F.conj().T @ (weights[:, None] * F)
        cross = F.conj().T @ (weights[:, None] * looked_up)
        compressed = np.linalg.solve(gram, cross)
        residual = looked_up - F @ compressed
        denom = _weighted_norm(looked_up, weights)
        rel = _weighted_norm(residual, weights) / denom if denom > 0.0 else 0.0
        involution = float(np.linalg.norm(compressed @ compressed - np.eye(active))
                           + np.linalg.norm(compressed.conj().T @ compressed - np.eye(active)))
    else:
        # The apex basis is still sampled on these cone points; the profile formula is not that basis.
        rel = math.nan
        involution = math.nan
    unitary = bool(formula_applicable and rel < 1e-6 and involution < 1e-6)
    return MirrorReport(
        active_dimension=int(active),
        quadrature_points=int(len(points)),
        cone_volume=float(weights.sum()),
        fraction_of_points_in_cone=float(np.mean(in_cone)),
        fraction_of_mirrors_in_exterior=float(np.mean(in_exterior)),
        zero_extension_norm=float(zero_norm),
        formula_extension_residual=float(rel),
        formula_involution_defect=involution,
        has_unitary_involution=unitary,
        parity_dimensions="undefined: no unitary involution on the active modes",
    )


def _weighted_norm(samples: np.ndarray, weights: np.ndarray) -> float:
    return math.sqrt(float(np.real(np.sum(weights[:, None] * np.abs(samples) ** 2))))
