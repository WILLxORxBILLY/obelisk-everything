# SPDX-License-Identifier: MIT
"""A declared unit-cone radial slice, not a general Obelisk state model."""
from decimal import Decimal, localcontext
import math

FRAME = "unit-cone-radial-half-section"


def _number(value, label):
    if isinstance(value, bool) or not isinstance(value, (int, float, Decimal)):
        raise ValueError(label + " must be a finite number")
    value = Decimal(str(value))
    if not value.is_finite() or not math.isfinite(float(value)):
        raise ValueError(label + " must be representable as a finite number")
    return value


def measure_position(height, axis_distance):
    """Measure horizontal clearance and Euclidean distance from A=(0,1).

    Linear quantities use decimal arithmetic on supplied decimal coordinates;
    the norm uses binary floating point. No rounding allowance admits an inside point.
    """
    with localcontext() as context:
        context.prec = 50
        h = _number(height, "height")
        r = _number(axis_distance, "axis distance")
        if not 0 <= h < 1 or float(h) >= 1:
            raise ValueError("height must be in [0,1) at the supported precision")
        if r < 0:
            raise ValueError("axis distance must be nonnegative")
        surface = Decimal(1) - h
        clearance = r - surface
        if clearance < 0:
            raise ValueError("supplied position is inside the reference cone")
        if clearance > 0 and float(clearance) == 0:
            raise ValueError("clearance is below the supported floating-point range")
        return {"height": float(h), "axis_distance": float(r),
                "surface_radius": float(surface), "horizontal_clearance": float(clearance),
                "distance_from_a": math.hypot(float(r), float(surface))}


def analyse_pair(data):
    if not isinstance(data, dict) or set(data) != {"schema_version", "kind", "frame", "positions"}:
        raise ValueError("input must contain exactly the declared pair fields")
    if type(data["schema_version"]) is not int or data["schema_version"] != 1:
        raise ValueError("unsupported input schema")
    if data["kind"] != "declared-synthetic-pair" or data["frame"] != FRAME:
        raise ValueError("this slice supports only the declared synthetic unit-cone frame")
    positions = data["positions"]
    if not isinstance(positions, list) or len(positions) != 2:
        raise ValueError("exactly two supplied positions are required")
    measured = []
    for name, position in zip(("before", "after"), positions):
        if not isinstance(position, dict) or set(position) != {"name", "height", "axis_distance"}:
            raise ValueError("each position must contain name, height and axis distance")
        if position["name"] != name:
            raise ValueError("position names and order must be before, then after")
        measured.append(dict(name=name, **measure_position(position["height"], position["axis_distance"])))
    before, after = measured
    return {"schema_version": 1, "kind": data["kind"], "frame": FRAME,
            "positions": measured,
            "changes": {"horizontal_clearance": after["horizontal_clearance"] - before["horizontal_clearance"],
                        "distance_from_a": after["distance_from_a"] - before["distance_from_a"]},
            "numeric_method": "Decimal linear arithmetic (50 digits); binary floating-point Euclidean norm; display rounding is separate",
            "scope": "Two supplied synthetic positions, not an inferred trajectory or real-system measurement",
            "not_computed": ["activation (L2)", "L3", "combined reading", "exterior envelope", "motion law"]}
