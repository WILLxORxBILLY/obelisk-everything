# SPDX-License-Identifier: MIT
"""ERA: history. Not the current model; kept runnable and tested as software. Rests on a picture a later ruling
ended: reading the gap through the archived drawing rules (W-085, W-086), the interior share (W-091) and
per-cell routes of moving cells (W-090). Rulings: W-085 (2026-11-10, "the tent is dead"); W-086 (2026-11-10,
"archive it. no longer part of the theory"); W-091 (2026-11-10, "the angle test from A has no meaning"); W-090
(2026-11-10, "a fixed place"). Agent-written 2026-11-14 (tracker #231); it adopts and retires nothing. The
current model is stated in theory/CURRENT-POSITION.md (theory/current.md opens with it in plain words); this
module's group and evidence are in package/ERAS.json.

Readings from records: the chain cells -> drawing rule -> gap -> State Law.

Two entry points.

``read_cells_window`` (current; theory/changes/TC-020) takes two labelled
configurations (obelisk.cells.Configuration), a declared L1, a supplied or
missing L2 and a normalization scale, and reports, side by side:

- the State Law result of obelisk.window.assess for each L3 candidate rule,
  shadow and sector, under each admissible normalization (D6 is open: no rule
  is selected);
- the hull gap at both endpoints as a reference only, labelled "not an L3
  candidate (D16)", with no State Law result;
- the interior share iota at both endpoints (a companion quantity, not a
  reading);
- the per-cell route bookkeeping by label: appeared, ceased, and for
  persisting cells the departure sense (drew out / drew in), the tilt sense
  (tilt rose / fell) and "turned" for an azimuth change, with the Lean
  growth/shrink events in both senses (theory/proofs/lean/Obelisk/Cells.lean),
  plus height, distance from A and A-ray motion.

L2 stays one supplied scalar per window: nothing here aggregates per-cell
activation (D5 open). Presence at activation 0 (D13) is the caller's
``presence_gate`` (default None: every cell is present, as before TC-020).

``read_window`` (pre-TC-020 shape) turns two rule-volume dicts into State Law
results keyed by rule then normalization. It now also reads the sector rule
when its volumes are supplied; the hull entry is kept for old callers and is
labelled by RULE_STATUS. The core is not bypassed: every reading goes through
assess with a supplied state volume.

``read_drawings_window`` (tracker #21) is the same chain over the three
drawings of obelisk.regions, tent, sector and sweep, with the tent first as
the default selection for testing (Will, 2026-10-23: "Run the tests with tent
as default"; a preference, not a ruling, so every drawing's State Law result
is reported). It is pure Python: the tent and sweep volumes are the exact
sections of obelisk.regions, the sector volume obelisk.polar's quadrature.
No hull is computed (D16).

``read_window`` and ``read_cells_window`` need numpy and scipy (optional
extra ``worlds``) for the shadow and hull volumes, unless volumes are
supplied; ``read_drawings_window`` needs neither.
"""
from __future__ import annotations

from obelisk.cells import Configuration, route_book
from obelisk.geometry import Place
from obelisk.normalize import ADMISSIBLE
from obelisk.polar import RULE_STATUS, RuleVolume, interior_share_estimate
from obelisk.regions import DEFAULT_DRAWING, DRAWING_STATUS, DRAWINGS, all_drawings
from obelisk.window import assess

try:
    from obelisk.drawing import all_rules
except ImportError:  # no numpy/scipy: the hull and the grid shadow are unavailable; the drawings path is not
    def all_rules(places, include_hull=True):  # type: ignore[no-redef]
        raise ImportError("obelisk.drawing needs numpy and scipy: install the 'worlds' extra.")

RULES = ("hull", "shadow", "sector")
# The candidates of the pre-#21 readers (read_window, read_cells_window). TC-020 records the open
# field as shadow, sector, Minkowski and fin (D6). read_drawings_window reads obelisk.regions.DRAWINGS
# (tent = shadow, sector, sweep); whether the sweep is TC-020's "Minkowski" candidate, and whether
# the two lists should become one, is for the lead to integrate (review of #21, F6).
CANDIDATES = ("shadow", "sector")


def record_volumes(places: list[Place]) -> dict[str, RuleVolume]:
    """Hull (reference), shadow and sector volumes for one record."""
    return all_rules(places)


def _payload(start_gap, end_gap, l1, l2, scale, name, invocation_id, axiom_name, window_index, scope,
             assumptions: str = "scale declared before the run from the first record; both rules reported") -> dict:
    payload = {
        "synthetic": True,
        "invocation": {
            "id": invocation_id,
            "axiom": {"fixed": True, "name": axiom_name},
            "moment_start": 0.0,
            "moment_end": float(window_index + 2),
        },
        "window": {
            "start": float(window_index),
            "end": float(window_index + 1),
            "within_invocation": True,
            "l1_constant": True,
        },
        "l1": l1,
        "endpoints": {
            "start": {"gap": start_gap},
            "end": {"gap": end_gap},
        },
        "normalization": {
            "name": name,
            "scale": scale,
            "scope": scope,
            "assumptions": assumptions,
        },
    }
    if l2 is not None:
        payload["l2"] = l2
    return payload


def read_window(
    start: dict[str, RuleVolume],
    end: dict[str, RuleVolume],
    l1: int,
    l2: float | None,
    scale: float,
    invocation_id: str,
    axiom_name: str,
    window_index: int,
    scope: str,
) -> dict[str, dict[str, dict]]:
    """State Law results keyed by rule then normalization (rules present in both dicts).

    The hull entry is a reference only and is not an L3 candidate (D16); it is
    kept so that pre-TC-020 callers keep their shape, and every result carries
    a ``rule_status`` field saying so (RULE_STATUS).
    """
    out: dict[str, dict[str, dict]] = {}
    for rule in RULES:
        if rule not in start or rule not in end:
            continue
        out[rule] = {}
        for name in ADMISSIBLE:
            result = assess(_payload(start[rule].gap, end[rule].gap, l1, l2, scale, name,
                                     invocation_id, axiom_name, window_index, scope))
            result["rule_status"] = RULE_STATUS[rule]
            out[rule][name] = result
    return out


def read_cells_window(
    before: Configuration,
    after: Configuration,
    l1: int,
    l2: float | None,
    scale: float,
    invocation_id: str,
    axiom_name: str,
    window_index: int,
    scope: str,
    presence_gate: float | None = None,
    volumes: tuple[dict[str, RuleVolume], dict[str, RuleVolume]] | None = None,
) -> dict:
    """One window read from two labelled configurations (see the module docstring).

    ``presence_gate``: the open D13 choice, made visible. None keeps every
    cell. ``volumes``: precomputed (start, end) rule volumes, to share work
    across windows; computed from the configurations if omitted.

    Routes are by label on all cells; ``gated_out`` lists cells the presence
    gate removed from the geometry (D13 undecided). The route book is not gated:
    making a gated cell "cease" would be a D13 reading.
    """
    p0, p1 = before.places(presence_gate), after.places(presence_gate)
    v0, v1 = volumes if volumes is not None else (record_volumes(p0), record_volumes(p1))
    rules: dict[str, dict] = {}
    for rule in RULES:
        entry = {
            "status": RULE_STATUS[rule],
            "start_gap": v0[rule].gap,
            "end_gap": v1[rule].gap,
            "bracket": {"start": (v0[rule].lower, v0[rule].upper), "end": (v1[rule].lower, v1[rule].upper)},
        }
        if rule in CANDIDATES:
            entry["state_law"] = {
                name: assess(_payload(v0[rule].gap, v1[rule].gap, l1, l2, scale, name,
                                      invocation_id, axiom_name, window_index, scope,
                                      "scale declared before the run from the first record; "
                                      "shadow and sector reported, hull as reference"))
                for name in ADMISSIBLE
            }
        rules[rule] = entry
    i0, e0 = interior_share_estimate(p0)
    i1, e1 = interior_share_estimate(p1)
    # Routes stay ungated (D13 undecided); the cells the gate removed from the geometry
    # are listed under "gated_out" so a gap change with no route event is explained.
    kept0 = {c.label for c in before.cells(presence_gate)}
    kept1 = {c.label for c in after.cells(presence_gate)}
    gated_out = {
        "start": [label for label in before.labels if label not in kept0],
        "end": [label for label in after.labels if label not in kept1],
    }
    book = route_book(before, after)
    return {
        "rules": rules,
        "interior_share": {
            "start": i0,
            "end": i1,
            "change": i1 - i0,
            "error_estimate": max(e0, e1),
            "note": "share of the cone opposed by some cell; a companion quantity, not a reading",
        },
        "routes": book.summary(),
        "route_detail": book.routes,
        "l2": {"value": l2, "note": "supplied scalar; no aggregation of cell activation (D5 open)"},
        "presence_gate": {"value": presence_gate, "note": "undecided (D13): None keeps every cell"},
        "gated_out": gated_out,
    }


def read_drawings_window(
    before: Configuration,
    after: Configuration,
    l1: int,
    l2: float | None,
    scale: float,
    invocation_id: str,
    axiom_name: str,
    window_index: int,
    scope: str,
    presence_gate: float | None = None,
    volumes: tuple[dict[str, RuleVolume], dict[str, RuleVolume]] | None = None,
) -> dict:
    """One window read under the three drawings, tent first (see the module docstring).

    Same shape as ``read_cells_window`` with ``rules`` keyed by drawing
    (tent, sector, sweep), each carrying its status, both gaps, the bracket
    and the State Law result under each admissible normalization. Pure Python.
    """
    p0, p1 = before.places(presence_gate), after.places(presence_gate)
    v0, v1 = volumes if volumes is not None else (all_drawings(p0), all_drawings(p1))
    rules: dict[str, dict] = {}
    for drawing in DRAWINGS:
        rules[drawing] = {
            "status": DRAWING_STATUS[drawing],
            "start_gap": v0[drawing].gap,
            "end_gap": v1[drawing].gap,
            "bracket": {"start": (v0[drawing].lower, v0[drawing].upper), "end": (v1[drawing].lower, v1[drawing].upper)},
            "state_law": {
                name: assess(_payload(v0[drawing].gap, v1[drawing].gap, l1, l2, scale, name,
                                      invocation_id, axiom_name, window_index, scope,
                                      "scale declared before the run from the first record; "
                                      "tent (default selection for testing), sector and sweep reported"))
                for name in ADMISSIBLE
            },
        }
    i0, e0 = interior_share_estimate(p0)
    i1, e1 = interior_share_estimate(p1)
    kept0 = {c.label for c in before.cells(presence_gate)}
    kept1 = {c.label for c in after.cells(presence_gate)}
    book = route_book(before, after)
    return {
        "default_drawing": DEFAULT_DRAWING,
        "rules": rules,
        "interior_share": {
            "start": i0,
            "end": i1,
            "change": i1 - i0,
            "error_estimate": max(e0, e1),
            "note": "share of the cone opposed by some cell; a companion quantity, not a reading",
        },
        "routes": book.summary(),
        "route_detail": book.routes,
        "l2": {"value": l2, "note": "supplied scalar; no aggregation of cell activation (D5 open)"},
        "presence_gate": {"value": presence_gate, "note": "undecided (D13): None keeps every cell"},
        "gated_out": {
            "start": [label for label in before.labels if label not in kept0],
            "end": [label for label in after.labels if label not in kept1],
        },
    }


__all__ = ["CANDIDATES", "RULES", "read_cells_window", "read_drawings_window", "read_window", "record_volumes"]
