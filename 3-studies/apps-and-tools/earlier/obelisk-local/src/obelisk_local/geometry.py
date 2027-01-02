"""Exact two-field coordinates and the optional symmetric two-port game."""

import re
from fractions import Fraction

from ._native.two_port_ess import ess_set, port_sharing, swap
from .boundary import Invalid

_PATTERN = r"^-?(0|[1-9][0-9]{0,8})(/[1-9][0-9]{0,8})?$"
_Q = {
    "anyOf": [
        {"type": "integer", "minimum": -999999999, "maximum": 999999999},
        {"type": "string", "maxLength": 20, "pattern": _PATTERN},
    ]
}


def _q(x):
    if not re.fullmatch(_PATTERN, str(x)):
        raise Invalid("Use integers or rational strings with up to nine digits per part.")
    return Fraction(x)


def _game(payoffs):
    shared = ess_set(payoffs)
    opposite = ess_set(swap(payoffs))
    return {
        "payoffs": list(map(str, payoffs)),
        "stable_radial_shares": list(map(str, sorted(shared))),
        "swapped_stable_radial_shares": list(map(str, sorted(opposite))),
        "swap_covariant": {1 - x for x in shared} == opposite,
    }


def geometry(data):
    points = []
    for r, h in data["points"]:
        r, h = _q(r), _q(h)
        if r < 0 or not 0 <= h <= 1:
            raise Invalid("Require r >= 0 and 0 <= h <= 1.")
        x = 1 - h
        cell = h < 1 and x <= r <= 1
        point = {
            "radial_setpoint": [str(x), str(h)],
            "vertical_setpoint": [str(r), str(1 - r)],
            "in_cone": r <= x,
            "interior": r < x,
            "apex": x == r == 0,
            "lateral_interface": h < 1 and r == x,
            "exterior_site": h < 1 and r >= x,
            "cell": cell,
            "signed_departure": str(r - x),
            "block": {"determinant": str(x * x - r * r), "permanent": str(x * x + r * r)},
        }
        if cell and data.get("sharing_game"):
            point["sharing_game"] = _game(port_sharing(r - x, r - x))
        points.append(point)
    return {"points": points, "scope": "Fixed meridian. Block and optional sharing game are chosen readings."}


TOOLS = {
    "geometry": (
        "Exact v6 meridian. Give [radius,height] pairs. Classify cells, setpoints and block readings.",
        {
            "type": "object",
            "additionalProperties": False,
            "required": ["points"],
            "properties": {
                "points": {
                    "type": "array",
                    "minItems": 1,
                    "maxItems": 64,
                    "items": {"type": "array", "items": _Q, "minItems": 2, "maxItems": 2},
                },
                "sharing_game": {"type": "boolean"},
            },
        },
        geometry,
    ),
    "two_port_game": (
        "Exact stable radial shares for a symmetric game. Enter row player's 2x2 payoffs in row-major order.",
        {
            "type": "object",
            "additionalProperties": False,
            "required": ["payoffs"],
            "properties": {"payoffs": {"type": "array", "items": _Q, "minItems": 4, "maxItems": 4}},
        },
        lambda d: _game(tuple(map(_q, d["payoffs"]))),
    ),
}
