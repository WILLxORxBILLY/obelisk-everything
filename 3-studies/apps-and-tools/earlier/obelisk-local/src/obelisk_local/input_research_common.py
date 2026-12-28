"""Bounded records for Obelisk v6 research adapters."""

from .boundary import Invalid
from .snapshot import schema


def integer(a, b):
    return {"type": "integer", "minimum": a, "maximum": b}


def vector(item, lo, hi=None):
    return {"type": "array", "items": item, "minItems": lo, "maxItems": hi if hi is not None else lo}


def choose(*keys):
    return {"type": "string", "enum": list(keys)}


def require(test, msg):
    if not test:
        raise Invalid(msg)


def obj(**fields):
    return schema(fields, *fields)
