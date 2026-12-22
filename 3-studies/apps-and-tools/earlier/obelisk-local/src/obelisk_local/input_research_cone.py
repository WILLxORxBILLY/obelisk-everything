"""Variable square and hexagonal cone experiments."""

from fractions import Fraction
from math import pi, sqrt

import numpy as np

from .input_research_common import integer, obj, require, vector
from .offline import _prediction, _series
from .snapshot import schema


def sieve(data):
    n = data["limit"]
    s = data["power"]
    masks = np.ones(n + 1, dtype=bool)
    values = np.ones(n + 1, dtype=np.int64)
    for k in range(2, n + 1):
        if masks[k]:
            masks[k * k :: k] = False
            if k % 4 == 1:
                z = values[k::k]
                exponent = np.ones(len(z), dtype=np.int64)
                power = k
                while power <= len(z):
                    exponent[power - 1 :: power] += 1
                    power *= k
                z *= 2 * exponent + 1
    a = np.arange(1, n + 1, dtype=float)
    partial = float(np.sum(values[1:] * a ** (-s)))

    def zeta(t):
        b = n + 1
        return float(np.sum(a ** (-t)) + b ** (1 - t) / (t - 1) + 0.5 * b ** (-t) + t * b ** (-t - 1) / 12)

    beta = float(np.sum(np.where(a % 2, 1, -1) / (2 * a - 1) ** s))
    closed = zeta(s) ** 2 * beta / ((1 + 2 ** (-s)) * zeta(2 * s))
    return {
        "partial": partial,
        "closed_estimate": closed,
        "bias_coefficient": 8 * closed / (3 * pi * sqrt(2)) if s == 1.5 else None,
    }


def cone(data, lattice):
    alpha = Fraction(*data["slope_squared"])
    require(alpha <= 16, "Use a squared slope no larger than 16.")
    T = data["height"]
    count, residual, fit = _series(alpha, T, lattice == "hexagonal")
    stride = data.get("stride", 1)
    if stride > 1:
        ix = np.arange(T // 10, T + 1, stride)
        require(len(ix) >= 3, "Need at least three fit heights.")
        fit = np.linalg.lstsq(np.column_stack([ix**1.5, ix * np.log(ix), ix]), residual[ix], rcond=None)[
            0
        ].tolist()
    return {
        "lattice": lattice,
        "prediction": _prediction(alpha, lattice),
        "observed_kappa": -fit[0],
        "fit": fit,
        "count": int(count[-1]),
        "residual": float(residual[-1]),
    }


ROUTES = {
    "cone_lattice_sieve": (
        "cone_sieve",
        "Dirichlet series over r2(k²)/4 for a supplied real power and term count.",
        obj(power={"type": "number", "minimum": 1.1, "maximum": 5}, limit=integer(50, 200000)),
        sieve,
        {"limit": 1000, "power": 1.5},
    )
}


def route(lattice):
    return (
        "cone_" + lattice,
        "Exact lattice count and numerical deficit fit for rational squared slope [p,q].",
        schema(
            {
                "height": integer(200, 20000),
                "slope_squared": vector(integer(1, 9999), 2),
                "stride": integer(1, 1000),
            },
            "height",
            "slope_squared",
        ),
        lambda data: cone(data, lattice),
        {"height": 500, "slope_squared": [9, 16]},
    )


for tag in ("square", "hex", "deficit_recheck"):
    ROUTES["cone_lattice_" + tag] = route("hexagonal" if tag == "hex" else "square")
