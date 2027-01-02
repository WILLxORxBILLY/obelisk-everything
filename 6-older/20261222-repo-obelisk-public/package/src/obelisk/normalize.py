# SPDX-License-Identifier: MIT
"""Caller-selected normalization for a raw gap change.

theory/THEORY.md section 6 requires an admissible normalization to send zero
to zero, to be strictly increasing, and to return values in [-1, 1]. No
formula is selected by the theory. This module implements one map a caller
may name. It is not a default and it is not an empirical calibration.

signed_unit_fraction(delta, scale) = delta / (scale + abs(delta)), for a
finite scale greater than zero.

For x >= 0 the derivative is scale / (scale + x)^2, which is positive.
For x < 0 the derivative is scale / (scale - x)^2, which is positive.
The value at zero is zero. For every finite x the value lies in (-1, 1).
The map does not divide by elapsed time.
"""
from __future__ import annotations

import math

NORMALIZATION_NAME = "signed_unit_fraction"
FORMULA = "delta / (scale + abs(delta))"
FORMULA_STATUS = "caller-selected admissible map; not the general theory"
THEORY_SOURCE = "theory/THEORY.md §6 Measured change: L3"


def library_conditions() -> list[str]:
    return [
        "The scale is finite and positive.",
        "The map sends 0 to 0.",
        "The map is strictly increasing for every positive scale.",
        "The mathematical value lies in (-1, 1).",
        "The map does not divide by elapsed time.",
    ]


def signed_unit_fraction(delta: float, scale: float) -> float:
    """Apply the caller-selected signed unit fraction."""
    value = delta / (scale + abs(delta))
    return 0.0 if value == 0.0 else value


SIGNED_TANH_NAME = "signed_tanh"
SIGNED_TANH_FORMULA = "tanh(delta / scale)"


def signed_tanh(delta: float, scale: float) -> float:
    """A second admissible map, for reports across a declared family.

    tanh(x / scale) sends 0 to 0, is strictly increasing for every positive
    scale, lies in (-1, 1), and does not divide by elapsed time. It is a
    caller-selected candidate like signed_unit_fraction, not a selection.
    """
    value = math.tanh(delta / scale)
    return 0.0 if value == 0.0 else value


ADMISSIBLE = {
    NORMALIZATION_NAME: signed_unit_fraction,
    SIGNED_TANH_NAME: signed_tanh,
}
