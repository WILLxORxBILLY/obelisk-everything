"""Strict JSON boundary shared by stdio, CLI and Python tools."""

import json
import math

MAX_REQUEST = 128 * 1024
MAX_RESULT = 100 * 1024
TIMEOUT = 15


class Invalid(ValueError):
    """A message safe to return to the client, without the request payload."""


def encode(obj):
    return json.dumps(obj, ensure_ascii=True, separators=(",", ":"), allow_nan=False).encode("ascii")


def _pairs(items):
    obj = {}
    for k, v in items:
        if k in obj:
            raise Invalid("Duplicate JSON key.")
        obj[k] = v
    return obj


def _float(token):
    x = float(token)
    if not math.isfinite(x) or (x == 0 and any(c in "123456789" for c in token.lower().split("e")[0])):
        raise Invalid("Numeric overflow or underflow.")
    return x


def _constant(_):
    raise Invalid("Use finite JSON numbers.")


def check_tree(obj):
    budget = 24000

    def visit(x, depth):
        nonlocal budget
        budget -= 1
        if depth > 22 or budget < 0:
            raise Invalid("Exceeded JSON nesting or item limit.")
        if type(x) is dict:
            for key, value in x.items():
                if type(key) is not str or len(key) > 128:
                    raise Invalid("Expected short string keys.")
                visit(key, depth + 1)
                visit(value, depth + 1)
        elif type(x) is list:
            for y in x:
                visit(y, depth + 1)
        elif type(x) is str:
            if len(x) > 2048 or any(0xD800 <= ord(c) <= 0xDFFF for c in x):
                raise Invalid("Expected valid Unicode strings up to 2048 characters.")
        elif type(x) is int:
            if abs(x) >= 2**53:
                raise Invalid("Use safe integers or encode exact large labels as strings.")
        elif type(x) is float:
            if not math.isfinite(x):
                raise Invalid("Expected finite numbers.")
        elif x is not None and type(x) is not bool:
            raise Invalid("Only JSON values are accepted.")

    visit(obj, 0)


def decode(raw):
    if len(raw) > MAX_REQUEST:
        raise Invalid("Request exceeds 128 KiB.")
    try:
        obj = json.loads(
            raw.decode("utf-8"), object_pairs_hook=_pairs, parse_constant=_constant, parse_float=_float
        )
        check_tree(obj)
    except Invalid:
        raise
    except (ValueError, OverflowError, RecursionError):
        raise Invalid("Invalid UTF-8 JSON.") from None
    return obj


def request(obj):
    if (
        type(obj) is not dict
        or obj.keys() != {"tool", "input"}
        or type(obj["tool"]) is not str
        or type(obj["input"]) is not dict
    ):
        raise Invalid("Expected an object with tool (string) and input (object) only.")
    return obj["tool"], obj["input"]
