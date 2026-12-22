#!/usr/bin/env python3
"""Explore: prepared D readout on the legacy cell-span fixture (R-046).

States are prepared and read at the prepared configuration. Running H is
recorded with evolve(u=0) so motion is measured against L without unitary
spreading that would smear a fragmented footprint before the readout.
"""
from __future__ import annotations

import json
import math
from pathlib import Path

import numpy as np

from engine.coherent_bridge.obelisk_system import ObeliskSystem, SmoothCell

ROOT = Path(__file__).resolve().parent


def probe_cells() -> list[SmoothCell]:
    return [
        SmoothCell(a=a, b=b, theta=2.0 * math.pi * j / m)
        for _, a, b, m in (("T", 0.76, 0.54, 3), ("M", 0.58, 0.32, 6), ("B", 0.38, 0.10, 9))
        for j in range(m)
    ]


def readout_row(system: ObeliskSystem, label: str) -> dict:
    out = system.readout()
    factors = out["L3_factors"]
    return {
        "label": label,
        "L2": out["L2"]["value"],
        "L3": out["L3"]["value"],
        "D": out["D"]["value"],
        "motion": factors["motion"],
        "purity": factors["purity"],
        "connectivity": factors["connectivity"],
    }


def projected_readout(system: ObeliskSystem, row: dict, modes: np.ndarray) -> dict:
    coordinates = np.abs(modes.conj().T @ system.mean) ** 2
    return {
        **row,
        "coordinates": coordinates.tolist(),
        "omitted_intensity": max(0.0, float(np.vdot(system.mean, system.mean).real - coordinates.sum())),
    }


def prepared_readouts(
    s: ObeliskSystem, H: np.ndarray, *, replay: list[dict] | None = None
) -> list[dict]:
    _, vecs = np.linalg.eigh(H)
    rows = []
    for label, prep in [
        ("rest", None),
        ("stationary_ground", vecs[:, 0]),
        ("moving_superposition", (vecs[:, 0] + 1j * vecs[:, 1]) / math.sqrt(2.0)),
        ("contiguous_arc", s.native_port(9) + s.native_port(10) + s.native_port(11)),
        ("three_separated_blobs", s.native_port(9) + s.native_port(12) + s.native_port(15)),
    ]:
        if prep is None:
            s.mean[:] = 0.0
            s.P_cl[:] = 0.0
            s.eta = 0.0
            s.rho[:] = 0.0
        else:
            s.set_pure_state(prep, eta=1.0)
        # Record running H without evolving the prepared footprint away.
        s.evolve(0.0, H=H)
        row = readout_row(s, label)
        rows.append(row)
        if replay is not None:
            replay.append(projected_readout(s, row, vecs[:, :3]))
        print(f"{label:24s}  L2={row['L2']}  L3={row['L3']}  D={row['D']}")
    return rows


def main() -> None:
    s = ObeliskSystem("Fixed A", probe_cells(), orders=(18, 14, 36), roughness_scale="none",
                      excitation_capacity=1.0)
    rows = prepared_readouts(s, s.L)
    (ROOT / "results.json").write_text(json.dumps({"rows": rows}, indent=2) + "\n")


if __name__ == "__main__":
    main()
