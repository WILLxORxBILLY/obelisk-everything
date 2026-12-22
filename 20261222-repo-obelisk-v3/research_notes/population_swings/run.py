"""Explore: populate a declared ring three ways and score the spectrum of L.

Cells are a geometric family, not a map from titles to (r, theta, h).
Ledger magnitudes gate which cells are on. They are not coordinates.
A, color, and apex_alpha stay unset. L2 and L3 are not reported.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

import numpy as np

from engine.coherent_bridge.roughness import (
    CANON,
    Host,
    cone_host,
    native_operators,
    ring_cells,
    roughness,
)

LEDGER = ROOT / "lab/trends_wiki_bridge/ledger.json"
OUT = Path(__file__).resolve().parent / "diagnostics.json"

# One admissible ring: D_b <= 2 D_a, b = 1-D_b <= a = 1-D_a.
RING = ((0.40, 0.55, 12),)
HOSTS = (
    CANON,
    cone_host(30),
    cone_host(60),
    Host("cylinder_twin", radius=1.0, label="cylinder twin R=1"),
)


def spectrum(cells, host, active_idx=None):
    chosen = cells if active_idx is None else [cells[i] for i in active_idx]
    ops = native_operators(chosen, host)
    rough = roughness(ops.G, ops.A)
    active = rough["L"][np.ix_(ops.active, ops.active)]
    ev = np.sort(np.linalg.eigvalsh(active)) if active.size else np.array([])
    gap = float(ev[-1] - ev[-2]) if ev.size >= 2 else None
    spread = float(ev[-1] / ev[0]) if ev.size and ev[0] > 1e-12 else None
    return {
        "n": int(len(chosen)),
        "rank_G": int(rough["rank"]),
        "n_active_profiles": int(np.sum(ops.active)),
        "L_min": float(ev[0]) if ev.size else None,
        "L_med": float(np.median(ev)) if ev.size else None,
        "L_max": float(ev[-1]) if ev.size else None,
        "gap_top": gap,
        "cond_L": spread,
        "trace_L": float(np.trace(active)) if active.size else 0.0,
    }


def rel_A(cells, host, ref_a):
    ops = native_operators(cells, host)
    num = np.linalg.norm(ops.A - ref_a)
    den = np.linalg.norm(ref_a)
    g_ref = native_operators(cells, CANON).G
    return {
        "host": host.name,
        "rel_A": float(num / den),
        "rel_G": float(np.linalg.norm(ops.G - g_ref) / max(np.linalg.norm(g_ref), 1e-30)),
        **spectrum(cells, host),
    }


def ledger_weights():
    ledger = json.loads(LEDGER.read_text(encoding="utf-8"))
    weights = []
    for atom in ledger["atoms"]:
        if atom.get("channel") != "abs_byte_delta":
            continue
        if atom.get("missing") or atom.get("zero_ambiguous"):
            continue
        weights.append(float(atom["magnitude"]))
    return np.asarray(weights, dtype=float)


def assign_to_ring(weights, n):
    """Sum record magnitudes onto ring slots by order. Not a coordinate map."""
    slot = np.zeros(n)
    if weights.size == 0:
        return slot
    for i, w in enumerate(weights):
        slot[i % n] += w
    return slot


def main():
    cells = ring_cells(RING)
    ref = native_operators(cells, CANON)
    hosts = [rel_A(cells, host, ref.A) for host in HOSTS]
    weights = ledger_weights()
    slot = assign_to_ring(weights, len(cells))
    order = np.argsort(slot)
    hi = order[len(order) // 2 :]
    lo = order[: len(order) // 2]
    rng = np.random.default_rng(20261127)
    random_halves = []
    for seed in range(3):
        pick = np.sort(rng.choice(len(cells), size=len(cells) // 2, replace=False))
        random_halves.append({"seed": int(seed), **spectrum(cells, CANON, pick)})
    report = {
        "status": "explore",
        "A": None,
        "placement": None,
        "ring": {"D_a": 0.40, "D_b": 0.55, "m": 12},
        "criterion": (
            "A population is more informative if hosts separate in A while G stays tied, "
            "and if the active spectrum of L is neither flat nor rank-1."
        ),
        "hosts_all_on": hosts,
        "ledger_gate": {
            "n_byte_atoms": int(weights.size),
            "slot_sum": [float(x) for x in slot],
            "high_half": spectrum(cells, CANON, hi),
            "low_half": spectrum(cells, CANON, lo),
        },
        "random_halves": random_halves,
    }
    OUT.write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    main()
