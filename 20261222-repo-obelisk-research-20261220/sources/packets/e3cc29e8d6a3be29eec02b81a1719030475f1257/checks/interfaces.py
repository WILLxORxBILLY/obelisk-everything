"""Exact witnesses for the connected activation, reference and centroid interfaces.

These checks execute definitions and boundary cases. A passing witness is not a
universal law, an empirical result, or acceptance of the flawed synthetic study.
"""

from __future__ import annotations

import hashlib
import json
import math
from fractions import Fraction as F
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PUSH = ROOT / "sources/push-20260923"


def area_centroid_x(a: F, b: F) -> F:
    """Area centroid of R=a+b cos θ, from the multiple-angle integrals in I4."""
    if a <= 0 or abs(b) >= a:
        raise ValueError("profile must stay positive")
    # ∫ cos^2 = π, ∫ cos^4 = 3π/4, odd powers vanish. π cancels.
    numerator = 2 * b * (a**2 + b**2 / 4)
    denominator = 2 * a**2 + b**2
    return numerator / denominator


def l_centroids() -> dict[str, F]:
    """Closed extrusion of the L polygon through one unit of height."""
    # [0,2]x[0,1] area 2 at (1,1/2); [0,1]x[1,2] area 1 at (1/2,3/2).
    area = F(3)
    ax = (F(2) * 1 + F(1) * F(1, 2)) / area
    ay = (F(2) * F(1, 2) + F(1) * F(3, 2)) / area
    # Boundary midpoints weighted by the six edge lengths, total 8.
    lengths = [F(2), F(1), F(1), F(1), F(1), F(2)]
    mx = [F(1), F(2), F(3, 2), F(1), F(1, 2), F(0)]
    my = [F(0), F(1, 2), F(1), F(3, 2), F(2), F(1)]
    perimeter = sum(lengths, F(0))
    bx = sum((w * x for w, x in zip(lengths, mx, strict=True)), F(0)) / perimeter
    by = sum((w * y for w, y in zip(lengths, my, strict=True)), F(0)) / perimeter
    # Lateral area 8 at z=1/2; caps area 3 at z=1 and z=0.
    surface = F(14)
    sx = (F(8) * bx + F(3) * ax + F(3) * ax) / surface
    sy = (F(8) * by + F(3) * ay + F(3) * ay) / surface
    sz = (F(8) * F(1, 2) + F(3) * 1 + F(3) * 0) / surface
    return {
        "area_x": ax,
        "area_y": ay,
        "boundary_x": bx,
        "boundary_y": by,
        "surface_x": sx,
        "surface_y": sy,
        "surface_z": sz,
        "volume_z": F(1, 2),
    }


def bridges(n: int, a: F, k: F, u: F = F(1)) -> dict[str, F]:
    """u is effort units per person at full activation. K bounds supplied effort."""
    if k < 0 or u < 0 or a < 0:
        raise ValueError("inadmissible effort data")
    proportional = n * a * u
    saturating = n * a * u / (1 + a)
    return {
        "proportional": proportional if proportional <= k else k,
        "saturating_activation": saturating if saturating <= k else k,
        "activation_only": a * u,
        "unconstrained_proportional": proportional,
        "unconstrained_saturating": saturating,
    }


def polygon_area_centroid(vertices: list[tuple[F, F]]) -> tuple[F, tuple[F, F]]:
    twice = F(0)
    cx = F(0)
    cy = F(0)
    for i, (x0, y0) in enumerate(vertices):
        x1, y1 = vertices[(i + 1) % len(vertices)]
        cross = x0 * y1 - x1 * y0
        twice += cross
        cx += (x0 + x1) * cross
        cy += (y0 + y1) * cross
    area = twice / 2
    return area, (cx / (3 * twice), cy / (3 * twice))


def box_from_bounds(
    bounds: tuple[F, F, F, F, F, F],
) -> tuple[F, tuple[F, F, F]]:
    x0, x1, y0, y1, z0, z1 = bounds
    volume = (x1 - x0) * (y1 - y0) * (z1 - z0)
    return volume, ((x0 + x1) / 2, (y0 + y1) / 2, (z0 + z1) / 2)


def removal(effort: F, group_return: F, cost: F, blocked: bool) -> F:
    if cost <= 0 or effort < 0:
        raise ValueError("inadmissible removal data")
    if blocked:
        return F(0)
    return effort * group_return / cost


def gap_change(reopening: F, removed: F) -> F:
    return reopening - removed


def product(activation: F, reading: F) -> F | None:
    if activation == 0:
        return None
    if activation < 0:
        raise ValueError("activation outside the declared domain")
    return activation * reading


def edge_distance(start: tuple[float, float], end: tuple[float, float]) -> float:
    length = math.hypot(end[0] - start[0], end[1] - start[1])
    return abs(start[0] * end[1] - end[0] * start[1]) / length


def boundary_centroid(vertices: list[tuple[float, float]]) -> tuple[float, float]:
    weight = 0.0
    sx = 0.0
    sy = 0.0
    for index, start in enumerate(vertices):
        end = vertices[(index + 1) % len(vertices)]
        length = math.hypot(end[0] - start[0], end[1] - start[1])
        weight += length
        sx += length * (start[0] + end[0]) / 2
        sy += length * (start[1] + end[1]) / 2
    return (sx / weight, sy / weight)


def triangle(
    a: tuple[float, float, float], b: tuple[float, float, float], c: tuple[float, float, float]
):
    ab = tuple(b[i] - a[i] for i in range(3))
    ac = tuple(c[i] - a[i] for i in range(3))
    normal = (
        ab[1] * ac[2] - ab[2] * ac[1],
        ab[2] * ac[0] - ab[0] * ac[2],
        ab[0] * ac[1] - ab[1] * ac[0],
    )
    area = 0.5 * math.sqrt(sum(component * component for component in normal))
    centroid = tuple((a[i] + b[i] + c[i]) / 3 for i in range(3))
    return area, centroid


def combine(parts: list[tuple[float, tuple[float, ...]]]) -> tuple[float, tuple[float, ...]]:
    total = sum(weight for weight, _ in parts)
    dimension = len(parts[0][1])
    center = tuple(
        sum(weight * point[i] for weight, point in parts) / total for i in range(dimension)
    )
    return total, center


def signed_edge_crosses(vertices: list[tuple[F, F]]) -> list[F]:
    crosses: list[F] = []
    for index, (x0, y0) in enumerate(vertices):
        x1, y1 = vertices[(index + 1) % len(vertices)]
        crosses.append(x0 * y1 - x1 * y0)
    return crosses


def face_normal_squares(vertices: list[tuple[F, F]]) -> list[F]:
    """Squared lengths of the apex-face normals, from the declared vertices."""
    apex = (F(0), F(0), F(1))
    squares: list[F] = []
    for index, (x0, y0) in enumerate(vertices):
        x1, y1 = vertices[(index + 1) % len(vertices)]
        corner_b = (x0, y0, F(0))
        corner_c = (x1, y1, F(0))
        ab = tuple(corner_b[axis] - apex[axis] for axis in range(3))
        ac = tuple(corner_c[axis] - apex[axis] for axis in range(3))
        normal = (
            ab[1] * ac[2] - ab[2] * ac[1],
            ab[2] * ac[0] - ab[0] * ac[2],
            ab[0] * ac[1] - ab[1] * ac[0],
        )
        squares.append(sum((component * component for component in normal), F(0)))
    return squares


def face_first_moments(vertices: list[tuple[F, F]]) -> tuple[float, tuple[float, float, float]]:
    """Closed-surface area and center from lateral-face and base first moments.

    This is the doubled-base witness only. It does not prove the general model.
    """
    apex = (F(0), F(0), F(1))
    squares = face_normal_squares(vertices)
    total = 0.0
    moment = [0.0, 0.0, 0.0]
    for index, (x0, y0) in enumerate(vertices):
        x1, y1 = vertices[(index + 1) % len(vertices)]
        corner_b = (x0, y0, F(0))
        corner_c = (x1, y1, F(0))
        squared = squares[index]
        area = math.sqrt(float(squared)) / 2
        centroid = tuple(
            float((apex[axis] + corner_b[axis] + corner_c[axis]) / 3) for axis in range(3)
        )
        total += area
        for axis in range(3):
            moment[axis] += area * centroid[axis]
    base_area, base_center = polygon_area_centroid(vertices)
    total += float(base_area)
    moment[0] += float(base_area * base_center[0])
    moment[1] += float(base_area * base_center[1])
    return total, tuple(component / total for component in moment)


def legacy_closed_surface_gap(center: tuple[float, float, float], reference_z: float) -> None:
    """The 185feb10 checks: y near 0, x positive, and a nonzero height gap.

    The gap is the surface-reference height minus 1/4, so a substituted center
    can still pass. Kept so that regression remains visible.
    """
    surface_shift = (center[0], center[1], center[2] - reference_z)
    volume_shift = (center[0], center[1], center[2] - 0.25)
    assert abs(center[1]) < 1e-12
    assert abs(surface_shift[2] - volume_shift[2]) > 1e-3
    assert surface_shift[0] > 0 and abs(surface_shift[1]) < 1e-12
    magnitude = math.sqrt(sum(component * component for component in surface_shift))
    assert magnitude > abs(surface_shift[0])


def assert_closed_surface_pin(
    center: tuple[float, float, float],
    expected: tuple[float, float, float],
    reference: tuple[float, float, float],
    crosses: list[F],
) -> None:
    """Pin one computed center to the face first-moment center of this witness."""
    for got, want in zip(center, expected, strict=True):
        if abs(got - want) >= 1e-12:
            raise AssertionError("closed-surface center is not the face first-moment center")
    shift = tuple(center[index] - reference[index] for index in range(3))
    expected_shift = tuple(expected[index] - reference[index] for index in range(3))
    for got, want in zip(shift, expected_shift, strict=True):
        if abs(got - want) >= 1e-12:
            raise AssertionError("signed surface displacement left the face first-moment center")
    if crosses != [F(12), F(4), F(4), F(12)]:
        raise AssertionError("edge crosses are not the declared base crosses")


def slice_volume(base_area: F, breaks: list[F]) -> F:
    def antiderivative(height: F) -> F:
        return height - height**2 + height**3 / 3

    total = F(0)
    for left, right in zip(breaks, breaks[1:], strict=False):
        total += antiderivative(right) - antiderivative(left)
    return base_area * total


def main() -> None:
    provenance = json.loads((PUSH / "provenance.json").read_text())
    for name, expected in provenance["files"].items():
        digest = hashlib.sha256((PUSH / name).read_bytes()).hexdigest()
        if digest != expected:
            raise SystemExit(f"source hash mismatch: {name}")

    # C3's auxiliary rule keeps its original factor.
    assert F(1) * F(1) * (1 - F(1, 4)) == F(3, 4)
    assert F(1) * F(1) * (1 - F(3, 4)) == F(1, 4)
    low = bridges(2, F(1, 2), F(100))
    high_n = bridges(8, F(1, 2), F(100))
    assert high_n["unconstrained_proportional"] / low["unconstrained_proportional"] == 4
    assert high_n["unconstrained_saturating"] / low["unconstrained_saturating"] == 4
    assert low["proportional"] != low["saturating_activation"]
    fixed_n = bridges(4, F(1, 2), F(100))
    fixed_n_high_a = bridges(4, F(1), F(100))
    assert fixed_n["proportional"] == 2
    assert fixed_n["saturating_activation"] == F(4, 3)
    assert fixed_n_high_a["proportional"] == 4
    assert fixed_n_high_a["saturating_activation"] == 2
    capped_low = bridges(2, F(1), F(3))["proportional"]
    capped_high = bridges(8, F(1), F(3))["proportional"]
    assert capped_low == 2 and capped_high == 3
    assert capped_high / capped_low != F(8) / F(2)
    assert (
        bridges(2, F(1, 2), F(100))["activation_only"]
        == bridges(8, F(1, 2), F(100))["activation_only"]
    )

    # Overlap of people and of effort.
    assert len({1, 2} | {2, 3}) == 3
    assert len({1, 2}) + len({2, 3}) == 4
    additive = removal(F(1), F(1), F(1), False) + removal(F(1), F(1), F(1), False)
    saturating_overlap = min(additive, F(1))
    assert additive == 2 and saturating_overlap == 1

    def required_effort(removed: F, group_return: F, cost: F) -> F:
        return removed * cost / group_return

    cheap = required_effort(F(1), F(1), F(1))
    costly = required_effort(F(1), F(1), F(4))
    assert cheap == 1 and costly == 4
    assert removal(cheap, F(1), F(1), False) == removal(costly, F(1), F(4), False) == 1

    # Process cases from the declared removal and gap functions.
    effort = bridges(4, F(1, 2), F(4))["proportional"]
    assert effort == 2
    open_high = removal(effort, F(1), F(1), False)
    open_low = removal(effort, F(1, 2), F(1), False)
    blocked = removal(effort, F(1), F(1), True)
    assert open_high == 2 and open_low == 1 and blocked == 0
    assert bridges(4, F(1, 2), F(4))["proportional"] == effort  # capacity remains
    destroyed = bridges(4, F(1, 2), F(0))["proportional"]
    assert destroyed == 0
    assert gap_change(F(1), removal(destroyed, F(1), F(1), False)) == 1
    assert gap_change(F(1), F(1)) == 0 and effort > 0
    assert gap_change(F(0), F(0)) == 0
    assert gap_change(F(0), F(2)) + gap_change(F(2), F(0)) == 0
    assert (gap_change(F(0), F(2)), gap_change(F(2), F(0))) != (0, 0)
    assert product(F(1, 2), F(0)) == 0
    assert product(F(0), F(0)) is None

    # H10's displayed derivative has no population argument.
    def gap_rate(tau: F, a: F, total: F, n: F, population: int) -> F:
        del population
        return -tau * a * total * n

    assert gap_rate(F(1), F(1, 2), F(1, 5), F(1), 10) == gap_rate(
        F(1), F(1, 2), F(1, 5), F(1), 1000
    )

    # Affine shared endpoints are flush.
    alpha, beta = F(1), F(-1)
    assert alpha + beta * 0 == 1 and alpha + beta * 1 == 0
    assert alpha + beta * F(1, 2) == F(1, 2)

    # Pyramid conventions diverge below containment. Corner radius comes from the corner.
    assert F(333, 106) < math.pi < F(355, 113)
    assert math.pi > 2
    touch_lower = (4 - F(355, 113)) / 3
    assert touch_lower > 0
    assert F(0) < touch_lower
    corner = (F(1), F(1), F(0))
    assert corner[0] ** 2 + corner[1] ** 2 == 2
    assert math.pi / 2 > 1

    # Absolute and relative outermost readings.
    radius_sq = F(4) + F(1)
    relative_low = radius_sq / (1 - F(1, 4)) ** 2
    relative_high = radius_sq / (1 - F(3, 4)) ** 2
    assert radius_sq == 5
    assert relative_low == F(80, 9)
    assert relative_high == 80
    assert relative_high > relative_low

    # Centroids.
    assert area_centroid_x(F(1), F(0)) == 0
    assert area_centroid_x(F(1), F(1, 2)) == F(17, 36)
    assert area_centroid_x(F(1), F(-1, 2)) == F(-17, 36)
    assert (F(17, 36) + F(-17, 36)) / 2 == 0
    box = (F(2) * 1 + F(2) * F(-1)) / 4
    assert box == 0
    same = l_centroids()
    assert same["area_x"] == same["area_y"] == F(5, 6)
    assert same["boundary_x"] == same["boundary_y"] == F(7, 8)
    assert same["surface_x"] == same["surface_y"] == F(6, 7)
    assert same["surface_z"] == same["volume_z"] == F(1, 2)
    assert F(6, 7) != F(5, 6)
    narrow = box_from_bounds((F(-1), F(1), F(-1), F(1), F(0), F(1)))
    wide = box_from_bounds((F(-2), F(2), F(-1, 2), F(1, 2), F(0), F(1)))
    assert narrow[0] == wide[0] == 4
    assert narrow[1] == wide[1] == (F(0), F(0), F(1, 2))
    assert max(abs(F(-1)), abs(F(1))) != max(abs(F(-2)), abs(F(2)))
    low_box = box_from_bounds((F(0), F(2), F(-1), F(1), F(0), F(1, 2)))
    high_box = box_from_bounds((F(-2), F(0), F(-1), F(1), F(1, 2), F(1)))
    assert low_box[1][0] == 1 and high_box[1][0] == -1
    union_x = (low_box[0] * low_box[1][0] + high_box[0] * high_box[1][0]) / (
        low_box[0] + high_box[0]
    )
    assert union_x == 0
    # ∫ h(1-h)^2 dh = ∫ (h - 2h^2 + h^3) dh on [0,1].
    height_moment = F(1, 2) - F(2, 3) + F(1, 4)
    height_mass = F(1) - F(1) + F(1, 3)
    assert height_moment == F(1, 12) and height_mass == F(1, 3)
    pyramid_height = height_moment / height_mass
    assert pyramid_height == F(1, 4)
    apex = (F(0), F(0), F(1))
    left = (F(-1), F(-1), F(0))
    right = (F(1), F(-1), F(0))
    edge_left = tuple(b - a for a, b in zip(apex, left, strict=True))
    edge_right = tuple(b - a for a, b in zip(apex, right, strict=True))
    face_cross = (
        edge_left[1] * edge_right[2] - edge_left[2] * edge_right[1],
        edge_left[2] * edge_right[0] - edge_left[0] * edge_right[2],
        edge_left[0] * edge_right[1] - edge_left[1] * edge_right[0],
    )
    assert sum(component**2 for component in face_cross) == 8  # area √2
    lateral_z = (apex[2] + left[2] + right[2]) / 3
    assert lateral_z == F(1, 3) != pyramid_height
    # (2−√2)/3 < 1/4 iff 25 < 32. The volume height is therefore not the surface reference.
    assert 25 < 32
    small = [(F(3), F(0)), (F(0), F(1)), (F(-1), F(0)), (F(0), F(-1))]
    small_area, _small_centroid = polygon_area_centroid(small)
    assert small_area == 4
    assert slice_volume(small_area, [F(0), F(1)]) == F(4, 3)
    assert slice_volume(small_area, [F(0), F(1, 2), F(1)]) == slice_volume(
        small_area, [F(0), F(1, 4), F(1, 2), F(3, 4), F(1)]
    )
    small_floats = [(3.0, 0.0), (0.0, 1.0), (-1.0, 0.0), (0.0, -1.0)]
    assert min(edge_distance(small_floats[i], small_floats[(i + 1) % 4]) for i in range(4)) < 1

    base = [(F(6), F(0)), (F(0), F(2)), (F(-2), F(0)), (F(0), F(-2))]
    base_area, base_centroid = polygon_area_centroid(base)
    assert base_area == 16 and base_centroid == (F(4, 3), F(0))
    enclosed = slice_volume(base_area, [F(0), F(1)])
    assert enclosed == F(16, 3)
    moment_scale = F(1, 4) / F(1, 3)
    volume_centroid = (
        moment_scale * base_centroid[0],
        moment_scale * base_centroid[1],
        pyramid_height,
    )
    assert volume_centroid == (F(1), F(0), F(1, 4))
    assert tuple(
        s - r for s, r in zip(volume_centroid, (F(0), F(0), pyramid_height), strict=True)
    ) == (F(1), F(0), F(0))
    base_f = [(6.0, 0.0), (0.0, 2.0), (-2.0, 0.0), (0.0, -2.0)]
    distances = [edge_distance(base_f[i], base_f[(i + 1) % 4]) for i in range(4)]
    assert min(distances) > 1
    square = [(2.0, 2.0), (-2.0, 2.0), (-2.0, -2.0), (2.0, -2.0)]
    square_area, square_centroid = polygon_area_centroid([(F(x), F(y)) for x, y in square])
    assert square_area == 16 and square_centroid == (F(0), F(0))
    assert min(edge_distance(square[i], square[(i + 1) % 4]) for i in range(4)) == 2

    def horizontal(vertices: list[tuple[float, float]], height: float) -> list[tuple[float, float]]:
        scale = 1 - height
        return [(scale * x, scale * y) for x, y in vertices]

    area_profile = []
    boundary_profile = []
    for height in (0.0, 0.5, 1.0):
        scaled = horizontal(base_f, height)
        if height == 1:
            area_profile.append((0.0, 0.0))
            boundary_profile.append((0.0, 0.0))
            continue
        _area, centroid = polygon_area_centroid([(F(x), F(y)) for x, y in scaled])
        area_profile.append((float(centroid[0]), float(centroid[1])))
        boundary_profile.append(boundary_centroid(scaled))
    assert abs(area_profile[0][0] - 4 / 3) < 1e-12
    assert abs(area_profile[1][0] - 2 / 3) < 1e-12
    assert area_profile[0] != area_profile[1]
    assert abs(boundary_profile[0][0] - (4 - math.sqrt(5))) < 1e-12
    assert abs(boundary_profile[0][0] - area_profile[0][0]) > 0.2
    assert abs(boundary_profile[1][0] - boundary_profile[0][0] / 2) < 1e-12

    def surface_centers(vertices: list[tuple[float, float]]):
        apex_point = (0.0, 0.0, 1.0)
        corners = [(x, y, 0.0) for x, y in vertices]
        faces = [
            triangle(apex_point, corners[i], corners[(i + 1) % len(corners)])
            for i in range(len(corners))
        ]
        lateral_area, lateral_center = combine(faces)
        polygon_area, polygon_center = polygon_area_centroid([(F(x), F(y)) for x, y in vertices])
        closed_area, closed_center = combine(
            [
                *faces,
                (float(polygon_area), (float(polygon_center[0]), float(polygon_center[1]), 0.0)),
            ]
        )
        return lateral_area, lateral_center, closed_area, closed_center

    _lat_area, lateral_center, _closed_area, closed_center = surface_centers(base_f)
    _ref_lat_area, reference_lateral, _ref_closed_area, reference_closed = surface_centers(square)
    assert abs(lateral_center[2] - 1 / 3) < 1e-12
    assert abs(reference_lateral[2] - 1 / 3) < 1e-12
    assert abs(lateral_center[1]) < 1e-12 and abs(closed_center[1]) < 1e-12
    reference_surface_z = (5 - 2 * math.sqrt(5)) / 3
    assert abs(reference_closed[2] - reference_surface_z) < 1e-12
    assert abs(reference_closed[2] - 0.25) > 1e-3
    legacy_closed_surface_gap(closed_center, reference_closed[2])

    crosses = signed_edge_crosses(base)
    assert face_normal_squares(base) == [F(184), F(24), F(24), F(184)]
    _moment_area, moment_center = face_first_moments(base)
    root46 = math.sqrt(46)
    root6 = math.sqrt(6)
    # Areas are sqrt(squared)/2 = sqrt(46), sqrt(6), sqrt(6), sqrt(46).
    # Base area 16 sits at (4/3, 0, 0). This reduction is this witness only.
    expected_closed = (
        (4 * root46 - (4 / 3) * root6 + 64 / 3) / (2 * (root46 + root6) + 16),
        0.0,
        (root46 + root6) / (3 * (root46 + root6 + 8)),
    )
    surface_reference = (0.0, 0.0, reference_surface_z)
    for got, want in zip(moment_center, expected_closed, strict=True):
        assert abs(got - want) < 1e-12
    assert_closed_surface_pin(closed_center, expected_closed, surface_reference, crosses)
    signed = tuple(closed_center[index] - surface_reference[index] for index in range(3))
    moment_shift = tuple(moment_center[index] - surface_reference[index] for index in range(3))
    for got, want in zip(signed, moment_shift, strict=True):
        assert abs(got - want) < 1e-12
    body_center = (1.0, 0.0, 0.25)
    legacy_closed_surface_gap(body_center, reference_closed[2])
    try:
        assert_closed_surface_pin(body_center, expected_closed, surface_reference, crosses)
    except AssertionError as error:
        if "face first-moment center" not in str(error):
            raise
    else:
        raise AssertionError("body-volume substitution survived the closed-surface pin")
    proof_i1 = (
        (ROOT / "proofs/interfaces.md").read_text().split("## I1.", 1)[1].split("## I2", 1)[0]
    )
    assert "Near-cone costs may diminish" not in proof_i1
    assert "diminishing returns" in proof_i1
    proof_i4 = (
        (ROOT / "proofs/interfaces.md").read_text().split("## I4.", 1)[1].split("## I5", 1)[0]
    )
    assert "scaffold centroid minus (0,0,1/4)" not in proof_i4
    assert "it is not a radial graph" not in proof_i4
    old_clause = "two population-monotone effort bridges that are not proportional"
    proof_p17 = (ROOT / "PROOF.md").read_text().split("## P17", 1)[1]
    assert old_clause not in proof_p17
    assert "Suppression with capacity remaining" in proof_p17

    def reject_old_clause(text: str) -> None:
        if old_clause in text:
            raise AssertionError("old ambiguous bridge clause")

    reject_old_clause(proof_p17)
    try:
        reject_old_clause(proof_p17 + " " + old_clause)
    except AssertionError:
        pass
    else:
        raise AssertionError("textual regression missed the old clause")

    # Equal departure, higher height, both readings increase; unequal pair disagrees.
    def linear(delta: F, height: F) -> F:
        return delta * (1 + height)

    def relative(delta: F, height: F) -> F:
        return delta / (1 - height)

    assert linear(F(1, 4), F(3, 4)) > linear(F(1, 4), F(1, 4))
    assert relative(F(1, 4), F(3, 4)) > relative(F(1, 4), F(1, 4))
    lower = (linear(F(1, 2), F(1, 4)), relative(F(1, 2), F(1, 4)))
    higher = (linear(F(1, 4), F(3, 4)), relative(F(1, 4), F(3, 4)))
    assert lower == (F(5, 8), F(2, 3))
    assert higher == (F(7, 16), F(1))
    assert lower[0] > higher[0]
    assert lower[1] < higher[1]

    archival = provenance["archival"]["readouts"]
    assert archival["sha256"] == "0c8447055b969d9611bf8cc213de038eab7460d4b0fff1f1b2c22a3ca13be37d"
    assert archival["original_package_path"] == "study/sim/readouts.py"
    assert archival["published_carrier"] == "sources/push-20260923/readouts.py.txt"
    readouts_path = PUSH / "readouts.py.txt"
    assert hashlib.sha256(readouts_path.read_bytes()).hexdigest() == archival["sha256"]
    assert not (PUSH / "readouts.py").exists()
    readouts = readouts_path.read_text()
    assert "def readouts_series" in readouts
    assert "tilt =" in readouts
    assert "centroid" not in readouts.lower()

    model = (ROOT / "MODEL.md").read_text()
    conjecture = (ROOT / "CONJECTURE.md").read_text()
    proof = (ROOT / "proofs/interfaces.md").read_text()
    for heading in [
        "## M24",
        "## M25",
        "## M26",
        "## M27",
        "## M28",
        "## M29",
        "## M30",
        "## Q8",
        "## Q9",
        "## P17",
    ]:
        blob = model + conjecture + (ROOT / "PROOF.md").read_text()
        if heading not in blob:
            raise SystemExit(f"missing destination {heading}")
    if "## I7" not in proof:
        raise SystemExit("missing destination ## I7")
    for phrase in [
        "e(1/4)=3/4",
        "e(3/4)=1/4",
        "17/36",
        "5/6",
        "7/8",
        "6/7",
        "80/9",
        "s² = π + 3G",
        "not a sign reversal",
        "(2−√2)/3",
        "diminishing returns",
    ]:
        if phrase not in proof:
            raise SystemExit(f"proof omitted executed witness {phrase}")
    print(json.dumps({"status": "PASS_CONNECTED_INTERFACE_WITNESSES", "whole_model_proved": False}))


if __name__ == "__main__":
    main()
