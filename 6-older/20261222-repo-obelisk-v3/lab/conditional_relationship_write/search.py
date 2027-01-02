"""Search the probes that separate the two writing histories at 5% error.

The writes, the apex, and γ = 0.2 stay as in run.py. search_results.json is the direct-history
readout of the opposite-sign edge. conditional_results.json is the edge both histories write the
same way, with the independent-well difference removed. The lasting shift is limited to 0.02.

Run:  .venv/bin/python lab/conditional_relationship_write/search.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.conditional_relationship_protocol import (  # noqa: E402
    search_common_probe,
    search_conditional_probe,
)


def main() -> None:
    out = search_common_probe()
    path = Path(__file__).resolve().parent / "search_results.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    conditional = search_conditional_probe()
    conditional_path = Path(__file__).resolve().parent / "conditional_results.json"
    conditional_path.write_text(json.dumps(conditional, indent=2) + "\n")
    print(json.dumps({
        "strength": out["strength"],
        "duration": out["duration"],
        "phase": out["phase"],
        "separation": out["separation"],
        "one_shot_error": out["one_shot_error"],
        "shots": out["shots"],
        "repeated_error": out["repeated_error"],
        "lasting_disturbance": out["lasting_disturbance"],
        "repeated_shift": out["repeated_shift"],
        "cost_for_error": out["cost_for_error"],
        "independent_separation": out["independent_separation"],
        "reset_separation": out["reset_separation"],
        "conditional": {
            "pair_index": conditional["pair_index"],
            "duration": conditional["duration"],
            "phase": conditional["phase"],
            "strength": conditional["strength"],
            "settled_separation": conditional["settled_separation"],
            "shots": conditional["shots"],
            "per_read_log_likelihood_ratio": conditional["per_read_log_likelihood_ratio"],
            "sequential_log_likelihood_ratio": conditional["sequential_log_likelihood_ratio"],
            "repeated_error": conditional["repeated_error"],
            "lasting_disturbance": conditional["lasting_disturbance"],
            "independent_separation": conditional["independent_separation"],
            "reset_separation": conditional["reset_separation"],
            "cost_for_error": conditional["cost_for_error"],
            "separations": conditional["separations"],
        },
    }, indent=2))


if __name__ == "__main__":
    main()
