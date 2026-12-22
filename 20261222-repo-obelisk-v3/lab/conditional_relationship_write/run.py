"""Write, return, and read the conditional relationship memory.

One fixed apex, γ = 0.2, two contextual sectors, the independent-well control, and the reset control.
The sector values of z are reached by port clamps. They are not assigned.

Run:  .venv/bin/python lab/conditional_relationship_write/run.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.conditional_relationship_protocol import run_protocol  # noqa: E402


def main() -> None:
    out = run_protocol()
    path = Path(__file__).resolve().parent / "results.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(
        json.dumps(
            {
                "coupled_z_gap": out["coupled_z_gap"],
                "coupled_reading_gap": out["coupled_reading_gap"],
                "independent_reading_gap": out["independent_reading_gap"],
                "reset_reading_gap": out["reset_reading_gap"],
                "measurement_sd": out["measurement_sd"],
                "confusion_probability": out["confusion_probability"],
                "preparation_impulse": out["preparation_impulse"],
                "probe_disturbance": out["probe_disturbance"],
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
