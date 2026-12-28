"""Relations between levels -> canon cells (chatgpt:6b03190c, OBELISK_SPEC section 2.2). Pure stdlib.

A relation joins two levels of an A-conditioned ontology. Its cell takes the higher level as the
radial-setpoint height and the lower one as the vertical-setpoint height:

    a = max(levels),  b = min(levels),  cell P = (r, theta, h) = (1 - b, theta, a),  d = a - b,

so the relation's two setpoints sit on Gamma at its two levels (canon fields_and_state 3.2). Its scale
span log((1 - b) / (1 - a)) grows as a relation reaches from near A down to deep levels. Most such
cells are wide-span (D_b > 2 D_a): roughness.py's native family rejects them, while
smooth_profiles.py builds them.

Where the levels come from ([R-027]): per-domain placement is learned on training folds
(placement.py, learned_map.py), and hand-set coordinates are a registered dead end
(theory/DEAD_ENDS.md `hand-tuned-domain-coords`). This module only turns supplied levels into cells.
It does not choose them.

What it guards:
* Absent reference: no A means no space (canon measurement 5.2, "Absent").
* Direction: sorting into (a, b) loses which side is "from"; it is kept as a separate field.
* Collisions: two relation ids that land on the same (a, b, theta) share one native profile and cannot
  be read apart. That raises unless the caller declares the merge.
* Equal levels: d = 0, a coalesced cell, silent by default ([R-008]).
"""
from __future__ import annotations

import hashlib
import json
import math
from typing import Dict, List, Mapping, Sequence


def compile_relations(axiom: str, levels: Mapping[str, float], relations: Sequence[Mapping[str, object]],
                      allow_merged_profiles: bool = False) -> Dict[str, object]:
    """Turn {id, from, to, theta} relations over supplied levels into canon cell coordinates."""
    if not axiom:
        raise ValueError("absent reference: an operative axiom A is required")
    for name, v in levels.items():
        if not isinstance(v, (int, float)) or not math.isfinite(v) or not 0.0 <= v < 1.0:
            raise ValueError(f"level {name!r} must be a finite number in [0, 1)")
    cells: List[Dict[str, object]] = []
    seen_ids, seen_geometry = set(), {}
    for rel in relations:
        rid = str(rel["id"])
        if rid in seen_ids:
            raise ValueError(f"duplicate relation id {rid!r}")
        seen_ids.add(rid)
        lo, hi = float(levels[rel["from"]]), float(levels[rel["to"]])
        theta = float(rel.get("theta", 0.0)) % (2.0 * math.pi)
        a, b = max(lo, hi), min(lo, hi)
        key = (round(a, 12), round(b, 12), round(theta, 12))
        if key in seen_geometry and not allow_merged_profiles:
            raise ValueError(f"relations {seen_geometry[key]!r} and {rid!r} share one native profile")
        seen_geometry.setdefault(key, rid)
        d = a - b
        cells.append({
            "id": rid, "a": a, "b": b, "theta": theta,
            "r": 1.0 - b, "h": a, "departure": d,
            "span": math.log((1.0 - b) / (1.0 - a)),
            "direction": "up" if hi > lo else ("down" if hi < lo else "level"),
            "from": rel["from"], "to": rel["to"],
            "coalesced": d <= 1e-12,
            "roughness_family_ok": (1.0 - b) <= 2.0 * (1.0 - a) + 1e-12,
        })
    payload = json.dumps({"axiom": axiom, "levels": dict(levels), "relations": [dict(r) for r in relations],
                          "allow_merged_profiles": allow_merged_profiles},
                         sort_keys=True, separators=(",", ":"), allow_nan=False, default=str).encode()
    return {"axiom": axiom, "cells": cells, "model_id": hashlib.sha256(payload).hexdigest()}
