"""Evaluate the conditional-memory benchmark using the sampled observe/update tail.

Run:  .venv/bin/python lab/conditional_relationship_write/acquire.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT))

from engine.coherent_bridge.conditional_relationship_protocol import (  # noqa: E402
    justify_conditional_acquisition,
)


def main() -> None:
    out = justify_conditional_acquisition()
    path = Path(__file__).resolve().parent / "acquisition_results.json"
    path.write_text(json.dumps(out, indent=2) + "\n")
    print(json.dumps({
        "conditional_shots": out["conditional_shots"],
        "uniform_certificate_established": out["uniform_certificate_established"],
        "sampled_extrapolation": out["sampled_extrapolation"],
        "benchmark_shots": out["benchmark_shots"],
        "contraction": out["contraction"],
        "fixed_point_residual": out["fixed_point_residual"],
        "separation_floor": out["separation_floor"],
        "separation_ceiling": out["separation_ceiling"],
        "disturbance_ceiling": out["disturbance_ceiling"],
        "mean_radius": out["mean_radius"],
        "mean_return_norm": out["mean_return_norm"],
        "covariance_max_abs": out["covariance_max_abs"],
        "read_cost_ledger": out["read_cost_ledger"],
        "optimization_scope": out["optimization_scope"],
        "information_per_cost": out["information_per_cost"],
        "retained_separation": out["retained_separation"],
        "transmitted_separation": out["transmitted_separation"],
    }, indent=2))


if __name__ == "__main__":
    main()
