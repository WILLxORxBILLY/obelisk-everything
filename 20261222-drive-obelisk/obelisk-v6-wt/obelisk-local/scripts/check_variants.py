"""Second input for each named method. Exercise both problem data and model choices."""

from obelisk_local.problems import routes
from obelisk_local.registry import dispatch

CHANGES = {
    "quaternion_boundary": {"eta": [], "beta": []},
    "quaternion_comparison": {"words": ["xaaa"]},
    "quaternion_partition": {"words": []},
    "group_resolution": {"table": [[0, 1, 2], [1, 2, 0], [2, 0, 1]]},
    "swap_partition": {"words": []},
    "arena_transport": {"conductance": [[0, 1, 0], [1, 0, 1], [0, 1, 0]]},
    "arena_spectral": {"strength": 1},
    "arena_sheets": {"rings": [2, 3, 4]},
    "arena_even": {"weights": [1, 2, 3, 1]},
    "arena_elimination": {"rings": [[3, -1], [3, 0], [3, 1]]},
    "arena_heat": {"volume": [1, 3, 1]},
    "arena_faces": {"coefficients": [0, 1, 2]},
    "arena_residue": {"radial": [12, 15, 17]},
    "arena_uniform": {"right": {"volume": [2, 2], "conductance": [[0, 3], [3, 0]], "drive": [1, 0]}},
    "arena_capacity": {"share": "1/3"},
    "arena_radau": {"left": "0.01", "dt": "1/4"},
    "arena_path": {"rates": [0, 1, 3]},
    "arena_surface": {"shared": 0.6},
    "arena_intervals": {"table": [[0, 1], [0, 1]]},
    "arena_profiles": {"slope_squared": "1/2"},
    "arena_terminals": {"delay": 0},
    "arena_band": {"powers": [[0, 1, 9], [1, 0, 1], [9, 1, 0]]},
    "arena_contact": {"intervene": [4, 5, 6, 7]},
    "arena_walk": {"host": "FlatMeridian"},
    "pauli_frontier": {"bell_weights": [2, 1, 1, 1]},
    "cubic_network": {"edges": [[0, 1], [0, 2], [0, 3], [1, 2], [1, 3], [2, 3]]},
    "cone_square": {"slope_squared": [4, 9]},
    "cone_hexagonal": {"slope_squared": [4, 9]},
    "cone_sieve": {"power": 1.75},
    "dynamics_suite": {"dynamics_consolidation": {"size": 2, "twists": [[0, 1]]}},
    "science_transport": {"ports": [[[1, 0], [0, 0]], [[0, 0], [1, 0]], [[1, 0], [1, 1]]]},
    "braided_rails": {"size": 2, "braids": [[0, 1]], "twists": []},
    "dynamics": {"transition": [[1, 0, 0], [0, 1, 0], [0, 0, 1]]},
    "flow_reading": {"generator": [0, -2, 1]},
    "science_fusion": {"word": [1, 1]},
    "triangle_turn": {"turn": "3/4"},
    "parity_transition": {"bias": "1/3"},
    "sharp_port_loop": {"steps": [{"observable": "XI", "outcome": -1}]},
    "shared_shadow": {"left": [-1, 1]},
    "unitary_circle": {"axis": [0, 0, 1]},
    "binary_form": {"form": [1, 0, -1]},
    "science_tomography": {"probes": ["XI", "IZ"]},
    "essential_restriction": {"polynomial": [[2, 1, 2], [2, 1, 2]]},
    "klein_restriction": {"omega": [[0, 0, 0], [0, 0, 0], [0, 0, 0]]},
    "games_suite": {"games_two_port_ess": {"payoffs": [1, 3, 2, 2]}},
    "science_xor": {"targets": "0000"},
    "cayley_population": {"step": "1/6"},
    "complex_cross_ratio": {"points": [[1, 0], [-1, 0], [0, 1], [0, -2]]},
    "replicator_cubic": {"payoffs": [2, 3, 4, 0]},
    "pauli_parity": {"targets": "0000"},
    "hypergraph": {"edges": [[0, 2], [0, 1, 2]]},
    "wyner_envelope": {"bias": "1/4"},
    "science_ports": {"edges": [[0, 1], [1, 2], [0, 2]]},
    "response_law": {"responses": [1, -1, 3, "1/2"]},
    "science_replicator": {"payoffs": [[1, 0, 0], [0, 1, 0], [0, 0, 1]]},
    "port_triangles": {"directions": [[0, 1], [1, 1], [3, 1]]},
    "real_joint_probe": {"joint": [[1, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0], [0, 0, 0, 0]]},
    "two_port_game": {"payoffs": [1, 3, 2, 2]},
    "science_gluing": {"other": "1/4"},
    "information_cells": {"counts": [[1, 1], [1, 1]]},
    "clifford_coefficients": {"coefficients": [{"mask": 1, "value": "1/4"}]},
    "science_pencil": {"b": [[1, 0], [0, -1]]},
    "level_exact": {"basis": [[[1, 0], [0, -1]]]},
    "level_chart": {"seed": 903},
    "level_geometry": {"basis": [[1, 0, -1, 0] + [0] * 12]},
    "bethe_blocks": {"blocks": [[[2, 1], [1, 3]]]},
    "quantum_wave": {"boundary_v": [0, 0.4, 0.2, 0.4, 0]},
    "centered_pencil": {"s": "3/4"},
    "branch_intervals": {"product": 0.5773},
    "boundary_response": {"gates": [[[1, 0], [0, 1]]]},
    "diamond_rounding": {"visibility": 1},
    "rotated_square": {"b": 0.9},
    "otherness_support": {"targets": [0, 1, 1]},
    "chiral_bridge": {"open": [[0.1, 1], [0, 0.1]]},
    "weighted_simplex": {"weights": [1, 2]},
    "sign_polytope": {"threshold_1e5": 73500},
    "sandwich_suite": {"sandwich_ising_pairing_gram": {"endpoints": 4}},
    "science_boundary": {"generators": [[1, 0, 0, 0]]},
    "four_block_code": {"generators": [[1, 0, 0, 0, 0, 0, 0, 0]]},
    "restricted_cocycles": {"ones": []},
    "science_pairing": {"endpoints": 6},
    "modular_commutator": {"left_temperature": 0.4},
    "fermion_intervals": {"bond": 0.9},
    "stochastic_kw": {"flow": {"hamiltonian": [[0, 2], [2, 0]], "start": 0.7, "end": 0.9}},
    "transfer_chain": {"copies": 2},
    "quantum_apex": {"alpha": -1},
    "quantum_holonomy": {"loop": [[[1, 0], [0, 0]], [[0.5, 0.5], [0.5, 0.5]], [[1, 0], [0, 0]]]},
}
for suffix in ("n4_closure", "n4_test", "replay", "witten_index", "witten_index_exact"):
    CHANGES["code_" + suffix] = {"generators": ["0011", "1302"]}
for suffix in (
    "full",
    "pair",
    "gate",
    "image",
    "contract",
    "dual",
    "original",
    "dual_propose",
    "propose",
    "record",
):
    CHANGES["boundary_" + suffix] = {"b": 0.7597}


def variant(job):
    method, _, _, _, data = routes()[job]
    change = CHANGES[method]
    if method == "quaternion_comparison" and data["degree"] == 3:
        change = {"resolution_values": [0, 0, 0, 0, 1, 1]}
    if job == "games_magic_square":
        change = {"targets": "000000"}
    return {"job": job, "data": {**data, **change}}


def main():
    seen = set()
    problems = []
    for job, (method, _, _, fn, sample) in sorted(routes().items()):
        if (method, id(fn), str(sample)) in seen:
            continue
        seen.add((method, id(fn), str(sample)))
        try:
            first = dispatch("problem_run", {"job": job, "data": sample})["result"]
            second = dispatch("problem_run", variant(job))["result"]
            if first == second or "unresolved" in second:
                raise ValueError("unchanged or unresolved")
        except ValueError as exc:
            problems.append(job)
            print("review", job, method, str(exc)[:120], flush=True)
    print(len(seen), "distinct method, function and sample combinations tested")
    raise SystemExit(int(bool(problems)))


if __name__ == "__main__":
    main()
