"""Replay the prepared dynamism probe with a declared ApexReference.

Run from the repository root: .venv/bin/python -m lab.operable_dynamism_probe.run_apex
"""
from __future__ import annotations

import json

import numpy as np

from engine.coherent_bridge.apex_engine import ApexReference
from engine.coherent_bridge.l3_mpc import build_cylindrical_basis, connectivity_factor
from engine.coherent_bridge.obelisk_system import ObeliskSystem, to_quadratures
from engine.coherent_bridge.smooth_profiles import cone_quadrature
from lab.operable_dynamism_probe.run import ROOT, prepared_readouts, probe_cells, projected_readout, readout_row


def run_observe_write_loop(system: ObeliskSystem, H: np.ndarray) -> dict:
    port = system.native_port(9)
    system.set_pure_state(port + 1j * system.native_port(10), eta=0.8)
    q = to_quadratures(port)
    system.set_gaussian_state(system.mean, 0.15 * np.outer(q, q))
    _, eigenvectors = np.linalg.eigh(H)
    modes = eigenvectors[:, :3]
    stages = [projected_readout(system, readout_row(system, "Prepared mixture"), modes)]

    system.evolve(0.05, H=H)
    stages.append(projected_readout(system, readout_row(system, "Propagated"), modes))
    interior = system.query_interior_field(system.points)
    exterior = system.query_exterior_cells()

    zeta = 0.5
    law = system.predict_port_reading(port, zeta)
    # This fixed synthetic innovation exercises a genuinely conditioned covariance.
    outcome = law["y_pred"] + 0.2
    observation = system.passive_port_observe(port, outcome, zeta)
    stages.append(projected_readout(system, readout_row(system, "Assimilated homodyne"), modes))
    if not np.isclose(observation["predictive_var"], law["predictive_var"]):
        raise RuntimeError("the predicted and assimilated observations used different laws")
    if observation["delta_P_norm"] <= 0:
        raise RuntimeError("the homodyne observation did not change the prepared covariance")

    write = system.coherent_write(0.05 * system.native_port(10))
    stages.append(projected_readout(system, readout_row(system, "After coherent write"), modes))
    audit = system.construction_audit(require_apex=True)
    if not audit["valid_obelisk_run"]:
        raise RuntimeError(f"the complete apex loop failed its construction audit: {audit['missing']}")

    # Reintegrate the same final field on finer grids without changing the Hamiltonian or state.
    resolution_check = []
    for orders in [(18, 14, 36), (24, 20, 48), (32, 26, 64)]:
        points, weights = cone_quadrature(*orders)
        density = system.query_interior_field(points)["intensity"]
        connectivity = connectivity_factor(points, weights, density, basis=build_cylindrical_basis(points))
        resolution_check.append({"orders": list(orders), **connectivity})
    return {
        "stages": stages,
        "interior_integrated_intensity": float(system.weights @ interior["intensity"]),
        "exterior_cell_intensity": float(np.sum(exterior["cell_intensities"])),
        "homodyne_outcome": outcome,
        "retained_power": zeta,
        "observation": observation,
        "coherent_write": write,
        "construction_audit": audit,
        "final_connectivity_quadrature": resolution_check,
    }


def apex_system() -> ObeliskSystem:
    reference = ApexReference(
        apex_alpha=-2.0,
        provenance="Declared sensitivity value in theory/dynamics/apex-reference-extension.md §5",
        resolution=(3, 6),
        cutoff=(0.45, 0.9),
        window=40,
        rank_tol=1e-12,
        quadrature=(64, 48, 128),
    )
    return ObeliskSystem(
        "Declared apex sensitivity probe",
        probe_cells(),
        orders=(18, 14, 36),
        roughness_scale="none",
        reference=reference,
        excitation_capacity=1.0,
    )


def main() -> None:
    system = apex_system()
    if not system.a_status()["installed"]:
        raise RuntimeError("the prepared readout did not use the declared apex configuration")
    H = system.build_hamiltonian()
    preparations = []
    rows = prepared_readouts(system, H, replay=preparations)
    readout = system.readout()

    # Start a separate control from the same contiguous preparation. Keep its evolved result apart
    # from the prepared-state scores.
    system.set_pure_state(sum(system.native_port(j) for j in (9, 10, 11)), eta=1.0)
    before = system.a_status()["engaged"]
    elapsed = 0.05
    system.evolve(elapsed, H=H)
    after = system.a_status()["engaged"]
    result = {
        "orders": [18, 14, 36],
        "cell_count": system.n_cells,
        "capacity": 1.0,
        "generator": "build_hamiltonian() = H_A with roughness_scale='none'",
        "prepared_evolution_time": 0.0,
        "L1": readout["L1"]["value"],
        "rows": rows,
        "propagation_control": {
            "label": "contiguous_arc",
            "evolution_time": elapsed,
            "before": before,
            "after": after,
            "D_after": system.readout()["D"]["value"],
        },
        "construction_audit": system.construction_audit(require_apex=True),
    }
    loop_system = apex_system()
    result["observe_write_loop"] = run_observe_write_loop(loop_system, loop_system.build_hamiltonian())
    (ROOT / "apex_results.json").write_text(json.dumps(result, indent=2) + "\n")
    replay = {
        "L1": result["L1"],
        "capacity": result["capacity"],
        "preparations": preparations,
        "loop_stages": result["observe_write_loop"]["stages"],
    }
    (ROOT / "replay-data.js").write_text(
        "// Generated by lab.operable_dynamism_probe.run_apex.\n"
        "const dynamismReplay = " + json.dumps(replay, indent=2) + ";\n"
    )


if __name__ == "__main__":
    main()
