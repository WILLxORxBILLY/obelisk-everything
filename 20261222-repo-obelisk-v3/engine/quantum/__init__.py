"""Pure-stdlib Python 3.9 reference implementations for Obelisk quantum lenses.

Implements:
- 4D Hermitian H_2(C) Mapping A <-> B bridge and 1-bit setpoint coherence ledger
- 45-degree orthogonal-reflection Bell/CHSH optimality (other_share1 == 0)
- Order-3 signed frustration holonomy bit chi
- Planar CSS quantum surface-code lift of the bit-preserving fold (H_X H_Z^T = 0 mod 2)
"""
from __future__ import annotations

from .bridge import (
    BlochState,
    binary_entropy,
    cell_to_bloch,
    coherence_ledger,
    det_hermitian,
    frustration_holonomy,
    hermitian_2x2,
    mapping_a_to_b,
    orthogonal_reflection_chsh,
    scale_delta_s,
)
from .surface_code import PlanarCSSCode, build_planar_css_code

__all__ = [
    "BlochState",
    "PlanarCSSCode",
    "binary_entropy",
    "build_planar_css_code",
    "cell_to_bloch",
    "coherence_ledger",
    "det_hermitian",
    "frustration_holonomy",
    "hermitian_2x2",
    "mapping_a_to_b",
    "orthogonal_reflection_chsh",
    "scale_delta_s",
]
