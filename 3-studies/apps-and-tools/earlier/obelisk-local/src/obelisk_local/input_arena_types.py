"""Bounded numeric data. All arena input adapters use these constructors."""

import math
from fractions import Fraction as F

import numpy as np

from .boundary import Invalid


def integer(a, b):
    return {"type": "integer", "minimum": a, "maximum": b}


def number(a, b):
    return {"type": "number", "minimum": a, "maximum": b}


def vector(t, n, m=1):
    return {"type": "array", "minItems": m, "maxItems": n, "items": t}


def matrix(t, n):
    return vector(vector(t, n), n)


def obj(props, *required):
    return {"type": "object", "properties": props, "additionalProperties": False, "required": list(required)}


def choice(*values):
    return {"type": "string", "enum": list(values)}


Q = {
    "anyOf": [
        integer(-10000, 10000),
        {"type": "string", "maxLength": 11, "pattern": r"^-?[0-9]{1,4}(/[1-9][0-9]{0,3})?$"},
    ]
}
TIME = number(0, 100)
PAIR = vector(integer(0, 31), 2, 2)


def need(condition, message):
    if not condition:
        raise Invalid(message)


def array(rows, width=None, height=None):
    width = width or len(rows[0])
    need(
        (height is None or len(rows) == height) and all(len(r) == width for r in rows),
        "Matrix dimensions disagree.",
    )
    values = [[F(x) for x in r] for r in rows]
    need(
        math.lcm(*(q.denominator for r in values for q in r)).bit_length() <= 72,
        "Common denominator exceeds 72 bits.",
    )
    return np.array(values, dtype=object)


def out(x):
    if isinstance(x, F):
        return str(x)
    if isinstance(x, np.ndarray):
        return out(x.tolist())
    if isinstance(x, np.generic):
        return out(x.item())
    if isinstance(x, dict):
        return {k: out(v) for k, v in x.items()}
    if isinstance(x, (tuple, list)):
        return [out(v) for v in x]
    if isinstance(x, float) and not math.isfinite(x):
        raise Invalid("Numerical range exceeded.")
    return x
