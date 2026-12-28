# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: the list of drawing rules for the region around the cone, the tent (shadow) and the hull among them
(W-085, W-086, W-028). Rulings: W-085 (2026-11-10, "the tent is dead"); W-086 (2026-11-10, "archive it. no
longer part of the theory"); W-028 (2026-10-22, the hull's bridge is not gap). Agent-written 2026-11-14
(tracker #231); it adopts and retires nothing. The current model is stated in theory/CURRENT-POSITION.md
(theory/current.md opens with it in plain words); this module's group and evidence are in package/ERAS.json.

Candidate drawing rules: shadow and sector, with the hull kept as a reference.

theory/THEORY.md section 8 named two candidates, hull and shadow, and selected
neither. theory/changes/TC-020 (Will, 2026-10-22, D16): the convex hull's
bridges between cells on opposite sides do not count as gap, so the hull is
dropped as the L3 rule. It is still computed here as a reference only,
labelled "not an L3 candidate (D16)". The candidates implemented here (TC-020
lists the open field as shadow, sector, Minkowski, fin):

- the shadow rule: the union of the cone and each cell's separate convex
  hull with the cone (RULES.md section E, Lean ``shadowSpace``);
- the sector rule: the union of the cone and each cell's sector from A
  (archive/records/runs/20261022-what-occupies/FINDINGS.md 11.2; computed in
  obelisk.polar, pure Python, and re-exported here).

The exterior gap is a rule's volume minus the cone volume (theory/THEORY.md
section 4). The rules are reported side by side; the module never picks one
(D6 is open).

Numerical method (declared, not from the theory):

- Hull rule: the round cone is replaced by a polygonal cone with ``n_sides``
  base sides. An inscribed polygon gives a lower bound on the hull volume and
  a circumscribed polygon gives an upper bound, because the hull operator is
  monotone. The reported value is the circumscribed hull volume, which
  contains the true state space. The bracket is returned with it.
- Shadow rule: the horizontal slice of ``conv({p} ∪ cone)`` at height z is the
  convex hull of two disks (the cone's slice and a shrunken image of it
  translated toward p). Its radial function is maximised numerically. The
  slice of the shadow space is the union of those regions, all of which
  contain the cone's slice, so its area is a polar integral of the largest
  radial extent. The volume integrates the slice areas over height.
- Sector rule: exact tilt integral per azimuth, composite Gauss-Legendre in
  azimuth (obelisk.polar module docstring).
- ``monte_carlo_volume`` is an independent membership-test estimator used to
  cross-check the methods in tests. It is not the reported value.
- ``self_check`` compares the shadow and sector rules with their one-cell
  closed forms (obelisk.polar).

This module needs numpy and scipy (optional extra ``worlds``). Importing it
without them raises ImportError with that message. The sector rule itself
does not: use obelisk.polar directly.
"""
from __future__ import annotations

import math

try:
    import numpy as np
    from scipy.spatial import ConvexHull
except ImportError as exc:  # pragma: no cover - exercised only without the extra
    raise ImportError(
        "obelisk.drawing needs numpy and scipy: install the 'worlds' extra."
    ) from exc

from obelisk.geometry import Place
from obelisk.polar import (  # noqa: F401  (re-exported names)
    SECTOR_CLOSED_FORM_MAX,
    SURFACE_TOLERANCE,
    RuleVolume,
    interior_share,
    sector_gap_one_cell,
    sector_rule,
    shadow_gap_one_cell,
    snap_to_surface,
)

HULL_SIDES = 360
SHADOW_Z = 256
SHADOW_PHI = 720
SHADOW_MU = 96


def _places_array(places: list[Place]) -> "np.ndarray":
    snapped = [snap_to_surface(place) for place in places]
    if not snapped:
        return np.zeros((0, 3))
    return np.array([[p.x, p.y, p.height] for p in snapped], dtype=float)


def cone_vertices(n_sides: int, circumscribed: bool) -> "np.ndarray":
    """Vertices of a polygonal cone: apex (0, 0, 1) and a base polygon at height 0."""
    radius = 1.0 / math.cos(math.pi / n_sides) if circumscribed else 1.0
    angles = np.arange(n_sides) * (2.0 * math.pi / n_sides)
    base = np.stack([radius * np.cos(angles), radius * np.sin(angles), np.zeros(n_sides)], axis=1)
    return np.vstack([base, [[0.0, 0.0, 1.0]]])


def polygonal_cone_volume(n_sides: int, circumscribed: bool) -> float:
    radius = 1.0 / math.cos(math.pi / n_sides) if circumscribed else 1.0
    area = 0.5 * n_sides * radius * radius * math.sin(2.0 * math.pi / n_sides)
    return area / 3.0


def hull_rule(places: list[Place], n_sides: int = HULL_SIDES) -> RuleVolume:
    """Volume of conv(cone ∪ places) with an inscribed/circumscribed bracket."""
    points = _places_array(places)
    volumes = {}
    for circumscribed in (False, True):
        vertices = np.vstack([cone_vertices(n_sides, circumscribed), points]) if len(points) else cone_vertices(n_sides, circumscribed)
        volumes[circumscribed] = float(ConvexHull(vertices).volume)
    return RuleVolume("hull", volumes[True], volumes[False], volumes[True], polygonal_cone_volume(n_sides, True))


def _shadow_radial(points: "np.ndarray", z: "np.ndarray", phi: "np.ndarray", n_mu: int) -> "np.ndarray":
    """Largest radial extent of the shadow slice, shape (len(z), len(phi))."""
    r0 = 1.0 - z  # cone slice radius at each height
    rho = np.broadcast_to(r0[:, None], (len(z), len(phi))).copy()
    u = np.stack([np.cos(phi), np.sin(phi)], axis=1)  # (phi, 2)
    for px, py, ph in points:
        c = np.array([px, py])
        c_norm2 = float(c @ c)
        c_dot_u = u @ c  # (phi,)
        with np.errstate(divide="ignore", invalid="ignore"):
            lam_max = np.minimum(1.0, (1.0 - z) / (1.0 - ph))
            if ph > 0.0:
                lam_max = np.minimum(lam_max, z / ph)
        lam_max = np.clip(lam_max, 0.0, 1.0)
        mu = np.linspace(0.0, 1.0, n_mu)[None, :] * lam_max[:, None]  # (z, mu)
        radius = r0[:, None] - mu * (1.0 - ph)  # (z, mu)
        # Radial extent in direction u for the disk centred at mu*c with that radius.
        disc = radius[:, :, None] ** 2 - (mu[:, :, None] ** 2) * (c_norm2 - c_dot_u[None, None, :] ** 2)
        valid = (disc >= 0.0) & (radius[:, :, None] >= 0.0)
        extent = mu[:, :, None] * c_dot_u[None, None, :] + np.sqrt(np.where(valid, disc, 0.0))
        extent = np.where(valid, extent, -np.inf)
        rho = np.maximum(rho, extent.max(axis=1))
    return rho


def shadow_rule(
    places: list[Place],
    n_z: int = SHADOW_Z,
    n_phi: int = SHADOW_PHI,
    n_mu: int = SHADOW_MU,
) -> RuleVolume:
    """Volume of cone ∪ ⋃_p conv({p} ∪ cone) by polar slice integration.

    The bracket is a numerical one: the μ grid underestimates each radial
    extent, so the coarse-grid value is a lower bound of the slice-integral
    estimate; the upper value adds one μ step of extent.
    """
    points = _places_array(places)
    z = (np.arange(n_z) + 0.5) / n_z
    phi = (np.arange(n_phi) + 0.5) * (2.0 * math.pi / n_phi)
    if len(points) == 0:
        rho = np.broadcast_to((1.0 - z)[:, None], (n_z, n_phi))
    else:
        rho = _shadow_radial(points, z, phi, n_mu)
    area = 0.5 * (rho**2).sum(axis=1) * (2.0 * math.pi / n_phi)
    volume = float(area.mean())
    # Numerical bracket from a coarser μ grid (lower) and the fine value (upper).
    empty = float((0.5 * ((1.0 - z) ** 2) * 2.0 * math.pi).mean())
    if len(points) == 0:
        return RuleVolume("shadow", volume, volume, volume, empty)
    coarse = _shadow_radial(points, z, phi, max(8, n_mu // 4))
    area_coarse = 0.5 * (coarse**2).sum(axis=1) * (2.0 * math.pi / n_phi)
    lower = float(area_coarse.mean())
    return RuleVolume("shadow", volume, min(lower, volume), volume + (volume - lower), empty)


def _in_cone(xyz: "np.ndarray") -> "np.ndarray":
    return np.hypot(xyz[:, 0], xyz[:, 1]) <= 1.0 - xyz[:, 2]


def _in_shadow_of(xyz: "np.ndarray", p: "np.ndarray", n_lam: int = 64) -> "np.ndarray":
    """Membership in conv({p} ∪ cone) by a λ grid (test cross-check only)."""
    inside = np.zeros(len(xyz), dtype=bool)
    for lam in np.linspace(0.0, 1.0, n_lam, endpoint=False):
        rest = 1.0 - lam
        c = (xyz - lam * p) / rest
        ok = (c[:, 2] >= -1e-12) & (c[:, 2] <= 1.0 + 1e-12) & (np.hypot(c[:, 0], c[:, 1]) <= 1.0 - c[:, 2] + 1e-12)
        inside |= ok
    return inside


def _in_sector_of(xyz: "np.ndarray", p: "np.ndarray") -> "np.ndarray":
    """Membership in Sec(p) by the exact fan test (test cross-check only)."""
    depth = 1.0 - p[2]
    r = float(np.hypot(p[0], p[1]))
    big_r = np.inf if depth == 0.0 else max(1.0, r / depth)
    phi_t = math.pi / 2.0 if np.isinf(big_r) else math.acos(1.0 / big_r)
    s = math.hypot(r, depth)
    vz = 1.0 - xyz[:, 2]
    horizontal = np.hypot(xyz[:, 0], xyz[:, 1])
    dist = np.hypot(horizontal, vz)
    with np.errstate(divide="ignore", invalid="ignore"):
        tan_g = np.where(vz > 0.0, horizontal / vz, np.inf)
    delta = np.abs((np.arctan2(xyz[:, 1], xyz[:, 0]) - math.atan2(p[1], p[0]) + math.pi) % (2.0 * math.pi) - math.pi)
    with np.errstate(divide="ignore", invalid="ignore"):
        reach = np.where(delta < phi_t, 1.0 / np.cos(phi_t - delta), 1.0)
    return (dist <= s * (1.0 + 1e-12)) & (tan_g <= reach * (1.0 + 1e-12))


def monte_carlo_volume(
    places: list[Place], rule: str, samples: int = 200_000, seed: int = 0
) -> tuple[float, float]:
    """Independent membership-test estimate (value, standard error) for tests."""
    points = _places_array(places)
    radius = max([1.0] + [float(np.hypot(p[0], p[1])) for p in points])
    rng = np.random.default_rng(seed)
    xyz = rng.uniform([-radius, -radius, 0.0], [radius, radius, 1.0], size=(samples, 3))
    box = (2.0 * radius) ** 2
    if rule == "hull":
        vertices = np.vstack([cone_vertices(HULL_SIDES, True), points]) if len(points) else cone_vertices(HULL_SIDES, True)
        equations = ConvexHull(vertices).equations
        inside = np.all(xyz @ equations[:, :3].T + equations[:, 3] <= 1e-9, axis=1)
    elif rule == "shadow":
        inside = _in_cone(xyz)
        for p in points:
            inside |= _in_shadow_of(xyz, p)
    elif rule == "sector":
        inside = _in_cone(xyz)
        for p in points:
            inside |= _in_sector_of(xyz, p)
    else:
        raise ValueError("rule must be 'hull', 'shadow' or 'sector'.")
    fraction = inside.mean()
    return float(fraction * box), float(math.sqrt(fraction * (1.0 - fraction) / samples) * box)


def both_rules(places: list[Place]) -> dict[str, RuleVolume]:
    """Hull and shadow volumes for the same places (the pre-TC-020 pair; kept for old callers)."""
    return {"hull": hull_rule(places), "shadow": shadow_rule(places)}


# Status of each rule, shown wherever a rule's number is shown (defined in obelisk.polar so
# that pure-Python readers share it; re-exported here).
from obelisk.polar import RULE_STATUS  # noqa: E402
# The candidates implemented here; TC-020 records the open field as shadow, sector, Minkowski and fin (D6).
CANDIDATE_RULES = ("shadow", "sector")


def all_rules(places: list[Place], include_hull: bool = True) -> dict[str, RuleVolume]:
    """Shadow and sector volumes for the same places, and the hull as a labelled reference.

    See RULE_STATUS: the hull is not an L3 candidate (TC-020, D16). Nothing
    here selects between shadow and sector.
    """
    out = {"shadow": shadow_rule(places), "sector": sector_rule(places)}
    if include_hull:
        out["hull"] = hull_rule(places)
    return out


SELF_CHECK_PLACES = (
    # (height, tan_tilt): FINDINGS 11.6 rows P, P', P'', Q, Q'
    (0.0, 3.0),
    (0.9, 5.0),
    (0.81, 5.0),
    (0.5, 1.8),
    (0.7, 3.0),
)


def self_check(shadow_tolerance: float = 2e-3, sector_tolerance: float = 1e-9) -> list[dict]:
    """Numeric shadow and sector rules against their one-cell closed forms.

    The shadow estimator is a slice-and-grid quadrature, so it agrees to its
    discretisation (``shadow_tolerance``, the same order as the existing
    hull/shadow test tolerance); the sector estimator agrees to rounding where
    the closed form applies (s <= sqrt(2)). Raises AssertionError on a mismatch.
    """
    rows = []
    for height, big_r in SELF_CHECK_PLACES:
        depth = 1.0 - height
        place = Place(big_r * depth, 0.0, height)
        s = math.hypot(big_r * depth, depth)
        row = {
            "height": height,
            "tan_tilt": big_r,
            "distance": s,
            "shadow_numeric": shadow_rule([place]).gap,
            "shadow_closed": shadow_gap_one_cell(height, big_r),
            "iota": interior_share([place]),
        }
        if s <= SECTOR_CLOSED_FORM_MAX:
            row["sector_numeric"] = sector_rule([place]).gap
            row["sector_closed"] = sector_gap_one_cell(big_r, s)
        rows.append(row)
        if abs(row["shadow_numeric"] - row["shadow_closed"]) > shadow_tolerance:
            raise AssertionError(f"shadow gap mismatch {row}")
        if "sector_closed" in row and abs(row["sector_numeric"] - row["sector_closed"]) > sector_tolerance:
            raise AssertionError(f"sector gap mismatch {row}")
    return rows


__all__ = [
    "CANDIDATE_RULES",
    "RULE_STATUS",
    "RuleVolume",
    "all_rules",
    "both_rules",
    "cone_vertices",
    "hull_rule",
    "monte_carlo_volume",
    "polygonal_cone_volume",
    "sector_rule",
    "self_check",
    "shadow_rule",
]
