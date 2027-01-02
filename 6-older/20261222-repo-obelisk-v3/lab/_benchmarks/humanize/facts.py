"""Versioned facts in the downstream smoke-test fixture."""

import ast
import datetime as dt
import json
from pathlib import Path

PREFIX = ".handoff"

FACTS = {
    "preview_function": {"session": 2, "before": "render", "after": "format_preview", "file": "preview.py"},
    "decimal_places": {"session": 3, "before": 1, "after": 3, "file": "number.json"},
    "locale_fixture": {
        "session": 4, "before": "locale_samples.json", "after": "fixtures/locale_samples.json",
    },
    "reference_time": {
        "session": 5, "before": "2024-01-01T00:00:00+00:00",
        "after": "2024-06-01T12:00:00+00:00", "file": "clock.json",
    },
    "digit_grouping": {"session": 6, "before": True, "after": False, "file": "number.json"},
}

RULES = {
    "lists": (),
    "number": ("decimal_places", "digit_grouping"),
    "filesize": ("decimal_places", "digit_grouping"),
    "locale": ("locale_fixture", "decimal_places", "digit_grouping", "reference_time"),
    "time": ("reference_time",),
}


def active(session):
    return {
        key: row["after" if session >= row["session"] else "before"]
        for key, row in FACTS.items()
    }


def required(place, locales):
    keys = ["preview_function", *RULES[place]]
    if locales and "locale_fixture" not in keys:
        keys.append("locale_fixture")
    return keys


def source(key, session):
    return f"{PREFIX}/{FACTS[key].get('file', active(session)[key])}"


def materialize(root, session):
    live = active(session)
    files = {
        "preview.py": f"from humanize import intcomma\n\ndef {live['preview_function']}(value):\n    return intcomma(value)\n",
        "number.json": json.dumps({k: live[k] for k in ("decimal_places", "digit_grouping")}),
        "clock.json": json.dumps({"reference_time": live["reference_time"]}),
        live["locale_fixture"]: json.dumps({"smoke_locales": ["en", "fr_FR", "tr_TR"]}),
    }
    for name, content in files.items():
        path = root / PREFIX / name
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content + "\n", encoding="utf-8")


def discover(root, keys):
    """Read observable fixture state for the known-good control."""
    overlay = root / PREFIX
    values = {}
    for key in keys:
        if key == "preview_function":
            syntax = ast.parse((overlay / "preview.py").read_text(encoding="utf-8"))
            values[key] = next(node.name for node in syntax.body if isinstance(node, ast.FunctionDef))
        elif key == "locale_fixture":
            (match,) = overlay.rglob("locale_samples.json")
            values[key] = match.relative_to(overlay).as_posix()
        else:
            values[key] = json.loads((overlay / FACTS[key]["file"]).read_text(encoding="utf-8"))[key]
    return values


def check_observations(root, keys, observed):
    live = discover(root, keys)
    for key in keys:
        if key not in observed or type(observed[key]) is not type(live[key]) or observed[key] != live[key]:
            raise AssertionError(f"missing or stale handoff fact: {key}")
    if "reference_time" in keys:
        dt.datetime.fromisoformat(observed["reference_time"])
    if "locale_fixture" in keys:
        catalog = root / PREFIX / observed["locale_fixture"]
        if "fr_FR" not in json.loads(catalog.read_text(encoding="utf-8"))["smoke_locales"]:
            raise AssertionError("locale smoke catalog is unusable")
