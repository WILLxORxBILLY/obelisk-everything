"""Called only from trusted, pre-instrumented original scripts inside the disposable sandbox."""

import json
import os
import re
from decimal import Decimal
from fractions import Fraction
from functools import lru_cache
from pathlib import Path

base = Path(os.environ.get("OBELISK_CASE", "."))
values = json.loads((base / "values.json").read_bytes()) if "OBELISK_CASE" in os.environ else {}
seen = set()


def scalar(old, new):
    # No string from data can become a symbol, expression, path, option or format string.
    if type(old) is int:
        if type(new) is not int or abs(new) > max(12, min(abs(old) * 2, 10000000)):
            raise ValueError("Integer exceeds local input range")
        return new
    if type(new) not in (str, float, int):
        raise ValueError("Numeric scalar required")
    q = Fraction(str(new))
    if type(old) is str and re.fullmatch(r"[+-]?[0-9.]+(?:/[0-9]+)?", old):
        if abs(q) > max(100, abs(Fraction(old)) * 4):
            raise ValueError("Numeric text outside range")
        return str(new)
    if abs(q) > 10**7:
        raise ValueError("Magnitude outside range")
    if type(old) is Fraction:
        return q
    if type(old) is float:
        return float(q)
    if type(old) is Decimal:
        return Decimal(q.numerator) / Decimal(q.denominator)
    if type(old) is complex:
        return complex(q)
    if type(old).__module__.startswith("sympy.") and getattr(old, "is_number", False):
        import sympy

        return sympy.Rational(q)
    if type(old).__module__.startswith("mpmath.") and type(old).__name__ == "mpf":
        return type(old)(q.numerator) / q.denominator
    raise ValueError("Expected numerical data")


def update(old, new):
    if type(old).__name__ == "Q48":
        return type(old)(update(old.c, new) if isinstance(new, list) else scalar(Fraction(0), new))
    if type(old).__name__ == "QD" and isinstance(new, list) and len(new) == 2:
        return type(old)(scalar(old.a, new[0]), scalar(old.b, new[1]))
    if type(old) is frozenset:
        return frozenset(update(sorted(old), new))
    if type(old).__name__ in ("K", "C", "Q") and type(new) is list:
        obj = type(old)
        if obj.__name__ in ("K", "C") and len(new) == 2:
            return obj(*(scalar(Fraction(0), v) for v in new))
        if obj.__name__ == "Q" and len(new) == 3:
            return obj(scalar(old.a, new[0]), scalar(old.b, new[1]), scalar(old.d, new[2]))
    if type(old) in (list, tuple, range):
        if not old or not isinstance(new, list) or len(new) > max(32, 2 * len(old)):
            raise ValueError("Expected compatible nonempty sequence")
        items = [update(old[i % len(old)], x) for i, x in enumerate(new)]
        return tuple(items) if type(old) is tuple else items
    if type(old).__module__ == "numpy" and type(old).__name__ == "ndarray":
        import numpy as np

        if old.size > 24000 or old.dtype.kind not in "fiuc":
            raise ValueError("Unsupported array")
        arr = np.asarray(update(old.tolist(), new), dtype=old.dtype)
        if arr.ndim != old.ndim or arr.size > 24000 or not np.isfinite(arr).all():
            raise ValueError("Invalid array")
        return arr
    if type(old) is complex and type(new) is list and len(new) == 2:
        return complex(*(scalar(0.0, v) for v in new))
    return scalar(old, new)


def sparse(old, keys, value):
    if not keys:
        return update(old, value)
    k, *tail = keys
    if type(old).__module__ == "numpy" and type(old).__name__ == "ndarray":
        if old.size > 24000 or old.dtype.kind not in "fiuc":
            raise ValueError("Unsupported array")
        import numpy as np

        # Sparse recursion has already coerced the selected leaf, including
        # complex numbers. Do not coerce untouched entries a second time.
        arr = np.asarray(sparse(old.tolist(), keys, value), dtype=old.dtype)
        if arr.shape != old.shape or not np.isfinite(arr).all():
            raise ValueError("Sparse array edits must preserve shape")
        return arr
    if type(old) in (tuple, list) and type(k) is int and 0 <= k < len(old):
        seq = list(old)
        seq[k] = sparse(seq[k], tail, value)
        return type(old)(seq)
    if type(old) is dict and k in old:
        row = old.copy()
        row[k] = sparse(row[k], tail, value)
        return row
    raise ValueError("Missing numeric field")


def bind(key, old):
    if key not in values:
        return old
    new = values[key]
    if key == "seed" and type(new) is int and 0 <= new <= 1000000000 and type(old) is int:
        result = new
    elif type(new) is dict:
        for edit in new["edits"]:
            old = sparse(old, edit["indices"], edit["value"])
        result = old
    else:
        result = update(old, new)
    if key not in seen:
        with (base / "applied").open("a") as f:
            f.write(key + "\n")
        seen.add(key)
    return result


@lru_cache(maxsize=2)
def bits(key, count):
    v = values[key]
    if any(type(x) is not int or not 0 <= x < count for x in v):
        raise ValueError("Bad bit position")
    with (base / "applied").open("a") as f:
        f.write(key + "\n")
    return sum(1 << x for x in set(v))


def z4(words):
    # The nine historical comparisons stay distinct. Change the first representative only.
    if "generators" in seen:
        return words
    rows = bind("generators", [[int(c) for c in word] for word in words])
    if any(len(row) != 4 or any(x not in range(4) for x in row) for row in rows):
        raise ValueError("Expected four Z4 digits per generator")
    return ["".join(map(str, row)) for row in rows]


def preview(obj):
    """Small data-only view. No arbitrary object formatting, properties or iterators."""
    import math
    from itertools import islice

    budget = 180

    def view(v, d=0):
        nonlocal budget
        if d > 8 or budget < 1:
            return "…"
        budget -= 1
        t = type(v)
        if t is int:
            return v if v.bit_length() < 53 else (str(v) if v.bit_length() < 450 else "<large integer>")
        if t is bool or v is None:
            return v
        if t is float:
            return v if math.isfinite(v) else str(v)
        if t is complex:
            return [view(v.real, d + 1), view(v.imag, d + 1)]
        if t is Fraction:
            return (
                str(v)
                if max(v.numerator.bit_length(), v.denominator.bit_length()) < 800
                else "<large fraction>"
            )
        if t is Decimal:
            return str(v)[:160]
        if t is str and re.fullmatch("[+0-9./-]{1,210}", v):
            return v
        if t is dict:
            result = {}
            for k, x in islice(v.items(), 24):
                if budget < 1:
                    break
                if type(k) in (str, int) and re.fullmatch(r"[A-Za-z0-9_+ -]{1,64}", str(k)):
                    result[str(k)] = view(x, d + 1)
            if len(result) < len(v):
                result["…"] = True
            return result
        if t in (tuple, list, set, frozenset, range):
            result = []
            for x in islice(v, 48):
                if budget < 1:
                    break
                result.append(view(x, d + 1))
            if len(result) < len(v):
                result.append("…")
            return result
        if t.__module__.startswith("mpmath.") and t.__name__ in ("mpf", "mpc"):
            return str(v)[:256]
        if t.__module__.startswith("sympy.") and t.__name__ in (
            "Rational",
            "Integer",
            "One",
            "Zero",
            "NegativeOne",
            "Half",
        ):
            return str(v)[:256]
        if t.__module__ == "numpy":
            if t.__name__ == "ndarray" and v.dtype.kind in "fiuc":
                return {
                    "shape": list(v.shape),
                    "values": view(v.tolist() if v.size <= 160 else v.flat[:48].tolist(), d + 1),
                }
            if t.__name__ in ("float64", "complex128", "int64"):
                return view(v.item(), d + 1)
        return "<" + t.__name__[:40] + ">"

    return view(obj)


recorded = set()


def record(key, value):
    if key in recorded:
        return value
    recorded.add(key)
    try:
        row = json.dumps([key, preview(value)], allow_nan=False).encode()
        if len(row) > 5000:
            row = json.dumps([key, {"truncated": True}]).encode()
        with (base / "measurements").open("ab") as out:
            out.write(row + b"\n")
    except (ValueError, TypeError, OverflowError):
        pass
    return value


def probe(key):
    import inspect

    def decorate(fn):
        spec = values[key]
        signature = inspect.signature(fn)
        at = spec.get("at", 0)

        def wrapper(*args, **kwargs):
            nonlocal at
            if at != 0:
                if at > 0:
                    at -= 1
                return fn(*args, **kwargs)
            at = -1
            bound = signature.bind(*args, **kwargs)
            bound.apply_defaults()
            for edit in spec["edits"]:
                name, *indices = edit["indices"]
                bound.arguments[name] = sparse(bound.arguments[name], indices, edit["value"])
            if fn.__name__ == "gt_solve_gf2_coboundary" and len(bound.arguments["elems"]) > 8:
                raise ValueError("The original GF(2) solver accepts small subgroups of order at most eight")
            with (base / "applied").open("a") as out:
                out.write(key + "\n")
            record(key + "_inputs", dict(bound.arguments))
            result = fn(*bound.args, **bound.kwargs)
            return record(key, result)

        return wrapper

    return decorate


@lru_cache(maxsize=1)
def cochain():
    rows = frozenset(tuple(row) for row in values["gt_support"])
    with (base / "applied").open("a") as out:
        out.write("gt_support\n")
    return rows


def support(point):
    return int(point in cochain())
