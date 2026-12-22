"""Release identity and exact, order-independent object comparison."""

import hashlib
import json
from functools import lru_cache
from pathlib import Path

from . import __version__
from ._seal import SOURCE
from .boundary import Invalid


def canonical(data):
    return json.dumps(data, sort_keys=True, ensure_ascii=True, allow_nan=False, separators=(",", ":")).encode(
        "ascii"
    )


@lru_cache(maxsize=1)
def check_release():
    base = Path(__file__).parent
    for name, wanted in SOURCE.items():
        path = base / name
        if path.is_symlink() or hashlib.sha256(path.read_bytes()).hexdigest() != wanted:
            raise Invalid("Installed source differs from the release. No answer issued.")
    return hashlib.sha256(canonical(SOURCE)).hexdigest()


def digest(tool, params, result):
    return hashlib.sha256(canonical([__version__, check_release(), tool, params, result])).hexdigest()


def repeat(call, name, data):
    check_release()
    raw = canonical(data)
    first = call(name, json.loads(raw))
    second = call(name, json.loads(raw))
    if canonical(first) != canonical(second):
        raise Invalid("Replay disagreed. No repeatable answer issued.")
    return first
