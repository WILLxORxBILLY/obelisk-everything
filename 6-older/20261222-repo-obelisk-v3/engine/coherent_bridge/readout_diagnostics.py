"""Invoke scoped readout workflows with python -m engine.coherent_bridge.readout_diagnostics."""
from __future__ import annotations

import argparse
import json
import math
from pathlib import Path


def bridge_collision() -> dict:
    """Read separate preparations at the midpoint and on return without disturbing either."""
    from .bridge import barandes_two_cell_collision, two_cell_bridge_state

    checkpoint = barandes_two_cell_collision()
    stages = {}
    for name, time in (("initial", 0.0), ("midpoint", checkpoint.s_star), ("return", 2 * checkpoint.s_star)):
        laws = [[abs(a)**2 for a in two_cell_bridge_state(z, time)] for z in ((1, 0), (0, 1))]
        information = sum(
            0.5 * p * math.log2(2.0 * p / (p + q))
            for law, other in (laws, laws[::-1])
            for p, q in zip(law, other)
            if p > 0.0
        )
        stages[name] = {
            "stage": time,
            "probabilities": laws,
            "preparation_information_bits": max(0.0, information),
            "total_variation": 0.5 * sum(abs(p - q) for p, q in zip(*laws)),
        }
    return {"outcomes": ["tile_1", "tile_2", "tile_3", "cell_1", "cell_2"], "stages": stages}


def engine_log_likelihood(readings, coupling: float) -> float:
    """Replay observed records on the engine's two-mode Gaussian tap and wait path."""
    import numpy as np

    from .obelisk_system import ObeliskSystem, ProcessNoise, real_rep
    from .smooth_profiles import SmoothCell
    from .temporal_fold import generator

    cells = [SmoothCell(0.6, 0.3, theta) for theta in (0.0, math.pi)]
    system = ObeliskSystem("Two-mode readout fixture", cells, orders=(12, 8, 16))
    if system.rank != 2 or system.dim != 2:
        raise RuntimeError("two-mode readout fixture lost full support")
    drift = generator(1.0, coupling, 1.0)
    noise = ProcessNoise.from_complex_diffusion(np.eye(2))
    prior = system.stationary_covariance(drift.imag, K_loss=drift.real, process_noise=noise)
    port = np.array([1.0, 0.0])
    flow, diffusion = system.van_loan_step(drift, 1.0, process_noise=noise)
    flow_real = real_rep(flow)
    total = 0.0
    for first, later in readings:
        system.set_gaussian_state(np.zeros(2, dtype=complex), prior)
        total += system.passive_port_observe(port, first, zeta=0.5)["log_likelihood"]
        system.set_gaussian_state(flow @ system.mean, flow_real @ system.P_cl @ flow_real.T + diffusion)
        total += system.passive_port_observe(port, later, zeta=0.5, phase=math.pi / 2)["log_likelihood"]
    return total


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    commands = parser.add_subparsers(dest="command", required=True)
    commands.add_parser("collision", help="compute the five-outcome bridge laws")
    seams = commands.add_parser("seams", help="walk the endpoint MaxEnt orders of a joint law")
    seams.add_argument("--law", type=Path, help="JSON joint table with axes in boundary order")
    seams.add_argument("--outcome", nargs="+", type=int, help="one supported outcome to score")
    seams.add_argument("--starts", nargs="+", type=int, help="proposed recent-context starts")
    seams.add_argument("--max-loss-bits", type=float, help="allowance for the proposed context cut")
    temporal = commands.add_parser("temporal", help="score raw homodyne pairs and check against the engine")
    temporal.add_argument("--magnitude", type=float, default=0.2, help="known coupling magnitude")
    temporal.add_argument("--records", type=Path, help="JSON array of independent [first, later] pairs")
    args = parser.parse_args()
    if args.command == "collision":
        result = bridge_collision()
    elif args.command == "seams":
        import numpy as np

        from engine.acquisition.shannon_seams import context_cut, signed_cell_bits, walk_endpoint_orders

        law = json.loads(args.law.read_text()) if args.law else (
            1 + 0.6 * (-1)**np.indices((2,) * 4).sum(axis=0)) / 16
        walk = walk_endpoint_orders(law)
        result = {
            "source": "supplied joint law" if args.law else "four-variable parity fixture",
            "orders": [{"order": step.order, "added_bits": step.added_bits,
                        "max_marginal_error": step.max_marginal_error} for step in walk],
        }
        if args.outcome is not None:
            result["signed_endpoint_bits"] = signed_cell_bits(law, 0, len(walk) - 1, args.outcome)
        if args.starts is not None or args.max_loss_bits is not None:
            if args.starts is None or args.max_loss_bits is None:
                parser.error("the context cut needs both --starts and --max-loss-bits")
            try:
                cut = context_cut(law, args.starts, max_loss_bits=args.max_loss_bits)
            except ValueError as error:
                parser.error(str(error))
            result["discarded_bits"] = cut.discarded_bits
    else:
        from .probability_fold import entropy_deficit
        from .temporal_fold import score_temporal_sign, temporal_regression

        readings = json.loads(args.records.read_text()) if args.records else [[1.0, -1.0], [0.5, -0.5]]
        result = score_temporal_sign(readings, args.magnitude)
        engine_odds = (engine_log_likelihood(readings, args.magnitude)
                       - engine_log_likelihood(readings, -args.magnitude))
        if not math.isclose(engine_odds, result["log_odds_positive"], rel_tol=1e-9, abs_tol=1e-10):
            raise RuntimeError("the calibrated likelihood disagrees with the two-mode engine replay")
        result.update(
            input="supplied records" if args.records else "example pairs",
            coupling_magnitude=args.magnitude,
            engine_log_odds_positive=engine_odds,
            fair_prior_coin_information_bits=entropy_deficit(temporal_regression(args.magnitude)["correlation"]),
            homodyne_readings_per_coin=4,
        )
    print(json.dumps(result, indent=2, allow_nan=False))


if __name__ == "__main__":
    main()
