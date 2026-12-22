# SPDX-License-Identifier: MIT
"""ERA: current. Implements what the approved text states today: the reference cone, departure and the residual
volume, theory/CURRENT-POSITION.md section 2, lines 25, 67, 73 and 77 (as of main 5b0c7141). Agent-written
2026-11-14 (tracker #231); it adopts and retires nothing. Citations below to theory/THEORY.md are to it as it
stood when the module was written; the approved text is theory/CURRENT-POSITION.md. The current model is
stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this module's group and
evidence are in package/ERAS.json. Parts in another group: pairing_b (history); opposes (history);
is_expression_position (history). Every other public name here is current.

Defined reference-geometry formulas and domain checks.

Sources are theory/THEORY.md. This module does not select a drawing rule,
a compatibility formula, or a coordinate reader.

- Section 4: the reference cone has height 1, base radius 1, and volume pi/3.
  Departure is horizontal distance minus the cone radius 1 - height.
  A cell has nonnegative departure, does not occupy the apex, and has
  height below 1 (TC-020, 2026-10-22: the unit is the cell; a point level
  with A is not an occupant). ``is_expression_position`` keeps the earlier
  domain (height 1 off the axis admitted) for the viewer and the worlds;
  ``is_cell_position`` is the current theory domain.
- Section 4: exterior gap is a supplied state-space volume minus the cone
  volume. The state-space volume is an input, not a volume built from points.
- Section 8: B is the Euclidean pairing measured from A. A negative pairing
  is opposition. A zero pairing is not opposition. Interior residual volume
  has no closed arithmetic formula in the current text, so it is not computed.
"""
from __future__ import annotations

import math


class GeometryDomainError(ValueError):
    """A coordinate or volume is outside the domain of a defined formula."""

    def __init__(self, errors: list[str]):
        self.errors = list(errors)
        super().__init__("; ".join(self.errors))


def _finite(value: object, label: str) -> float:
    if isinstance(value, bool) or not isinstance(value, (int, float)) or not math.isfinite(float(value)):
        raise GeometryDomainError([f"{label} must be finite."])
    return float(value)


class Place:
    """A place (x, y, height) in one local space.

    Height 0 is the material end and height 1 is A. x and y are horizontal
    coordinates in the same unit as height. theory/THEORY.md section 4.
    """

    def __init__(self, x: float, y: float, height: float):
        self.x = _finite(x, "Place x")
        self.y = _finite(y, "Place y")
        self.height = _finite(height, "Place height")
        if not 0.0 <= self.height <= 1.0:
            raise GeometryDomainError(["Height must lie in [0, 1]."])

    @property
    def axis_distance(self) -> float:
        return math.hypot(self.x, self.y)


def cone_volume() -> float:
    """Volume of the reference cone. theory/THEORY.md section 4."""
    return math.pi / 3.0


def departure(place: Place) -> float:
    """Horizontal distance minus the cone radius at that height.

    theory/THEORY.md section 4. Negative departure means the place is inside
    the cone. The apex is not an expression position; use
    is_expression_position for that check.
    """
    value = place.axis_distance - (1.0 - place.height)
    return 0.0 if value == 0.0 else value


def reference_cone_contains(place: Place) -> bool:
    """Return whether the place lies in the closed reference cone."""
    return place.axis_distance <= 1.0 - place.height


def is_expression_position(place: Place) -> bool:
    """Return whether the place can hold an occupant under the pre-TC-020 domain.

    Departure is nonnegative, and the apex is reserved for A. This admits a
    point at height 1 off the axis, which theory/changes/TC-020 (Will,
    2026-10-22) excludes from the occupant domain. Kept as the domain the
    viewer and the synthetic worlds were built against; it is a package
    choice, not theory. Use ``is_cell_position`` for the current domain.
    """
    apex = place.height == 1.0 and place.axis_distance == 0.0
    return departure(place) >= 0.0 and not apex


def is_cell_position(place: Place) -> bool:
    """Return whether the place can hold a cell.

    Departure is nonnegative and height is below 1: the apex is reserved
    for A, and a point level with A is not an occupant of A's space
    (theory/THEORY.md section 4; theory/changes/TC-020, W-018 and W-020).
    """
    return departure(place) >= 0.0 and place.height < 1.0


def pairing_b(cone_point: Place, expression: Place) -> float:
    """Return B(q, p) = <x_q, x_p> + (1 - h_q)(1 - h_p).

    theory/THEORY.md section 8. The vectors are measured from A.
    """
    value = (
        cone_point.x * expression.x
        + cone_point.y * expression.y
        + (1.0 - cone_point.height) * (1.0 - expression.height)
    )
    return 0.0 if value == 0.0 else value


def opposes(cone_point: Place, expression: Place) -> bool:
    """Return whether an expression opposes a cone point.

    Opposition is a negative pairing. The cone point must lie in the reference
    cone, and the other place must be an occupant position. The domain check
    is the pre-TC-020 ``is_expression_position`` so that existing worlds and
    viewer exports keep working; every cell position passes it.
    theory/THEORY.md section 8.
    """
    errors = []
    if not reference_cone_contains(cone_point):
        errors.append("The cone point must lie in the reference cone.")
    if not is_expression_position(expression):
        errors.append("Opposition uses an expression position.")
    if errors:
        raise GeometryDomainError(errors)
    return pairing_b(cone_point, expression) < 0.0


def exterior_gap(state_volume: float) -> float:
    """Return vol(S) - vol(C) for a supplied state-space volume.

    theory/THEORY.md section 4. vol(S) must already satisfy the caller's
    drawing rule, including cone containment and finite volume. This function
    does not construct that volume from coordinates.
    """
    volume = _finite(state_volume, "State volume")
    gap = volume - cone_volume()
    if gap < 0.0:
        raise GeometryDomainError(["State volume must be at least the reference-cone volume."])
    return 0.0 if gap == 0.0 else gap


__all__ = [
    "GeometryDomainError",
    "Place",
    "cone_volume",
    "departure",
    "exterior_gap",
    "is_cell_position",
    "is_expression_position",
    "opposes",
    "pairing_b",
    "reference_cone_contains",
]
