# Supplying scientific problems

This page describes the `problem_run` methods. Use [study_schema and study_run](studies.md) for the source programs. The [input index](study_inputs.tsv) includes each numerical field and function signature location.

Use `problem_schema` with a job ID and copy its example into `problem_run`. Replace the data with your own. For example, these two requests investigate the same rail labels under different allowed moves.

```json
{"job":"dynamics_consolidation","data":{"size":2,"braids":[[0,1]]}}
```

```json
{"job":"dynamics_consolidation","data":{"size":2,"twists":[[0,1]]}}
```

The first has 13 stable classes and the second has 9. Add `marks` to choose the four pairs of additive labels. Integers and quoted fractions such as `"2/3"` are exact on rational routes. Real temperatures, numerical Hamiltonians and sampled paths use floating point. All indices start at zero. The returned schema gives the per-field limits. The worker also checks dimensions, admissibility, aggregate work and output size.

## Scope by job

All 49 job IDs across these seven source directories have an input route. A route applies a calculation to supplied data. Historical grids, proof demonstrations and exhaustive catalogues remain available through `native_replay`. The model and mathematical domain still matter. For example, the four-block method studies four blocks, and the noisy parity result assumes a noisy parity distribution.

### Games

The `games` suite accepts one to three keys named after its child jobs. Each value is that job's data object. For example, this compares constraints with different target parities.

```json
{"job":"games","data":{"games_chsh":{"masks":["1010","1001","0110","0101"],"targets":"0001"},"games_ghz":{"masks":["101010","100101","011001","010110"],"targets":"0111","observables":["XXX","XZZ","ZXZ","ZZX"]}}}
```

* `games_chsh`, `games_ghz` and `games_magic_square` optimize classical XOR constraints. The additional tests use Bell axes, simultaneous signed Pauli eigenvalues or commuting Pauli context products respectively. Check that the supplied local questions correspond to the supplied quantum tests before comparing strategies.
* `games_two_port_ess`, `games_cubic`, `games_three_strategy` and `games_response_game` accept payoff entries, mixes or weighted response data. `games_commutator` takes traceless agents and applies a common rational Cayley transform.
* `games_port_graph`, `games_two_port_gluing`, `games_triangle_graph` and `games_hypergraph` accept incidence data. The latter three use edge weights and terminals, projective directions, or congestion choices respectively. Congestion enumeration is capped at 32,768 profiles.
* `games_complex_ports` accepts four complex points and an optional projective transformation. `games_two_cells` accepts a real joint state and local probes.
* `games_shared_parity` and `dynamics_parity` take a noisy parity law, state and optional coalition masks. `games_parity_wyner` returns an estimate and attempts a rational minorant and feasible upper bound. A null bracket reports an inconclusive search after bounded subdivision.

### Dynamics

The `dynamics` suite has the same one-to-three rule. `dynamics_divider` takes a transition, reading, lift and times. `dynamics_flow_shadow` and `dynamics_reading_shadow` take a generator `[a,b,c]` for the rows `[a,b]` and `[c,-a]` and an optional reading basis by columns. With s = a² + bc, each parameter m gives the matrix pI + qA, where p = (1 + sm²)/(1 − sm²) and q = 2m/(1 − sm²). Poles are excluded. Divisibility is tested on the submitted sample. `dynamics_shared_port_shadow` composes two triangular flows. `dynamics_unitary_shadow` takes a rational unit axis.

`dynamics_consolidation` uses the ordered moves above. `dynamics_memory` accepts triangle vertices, rotation parameter, contrast and optional sample points. `dynamics_cell_holonomy` accepts complex rational ports and cells. `dynamics_fusion_shadow` uses a supplied character table and word. `dynamics_port_loops` accepts up to six two-qubit Pauli measurements and signs. The first port starts in the zero state. It computes the selected and outcome-discarded channels.

### Sandwich and emergence

The `sandwich` suite accepts one to three child jobs. `sandwich_code_boundaries` compares supplied generator lists. `sandwich_four_block` and `sandwich_four_block_orbits` compute a code's stabilizer and orbit under all 6,144 block symmetries. Singular binary residue also yields counts of self-dual lifts. `sandwich_ising_pairing_gram` accepts custom pairings with the Ising loop weight. `sandwich_gapped_boundaries` examines restrictions of a supplied GF(2) cochain to subgroups of a multiplication table of order at most eight. In degree four the same data also define a rational cocycle modulo one by assigning a half unit to each supported tuple. The calculation checks exact trivializability and conjugacy for each subgroup. It counts minimal boundaries by cyclic loop sums and conjugation corrections through subgroup order four. For an unobstructed group of order five to eight, the whole group contributes its degree-three homology order via integral row elimination. Inner conjugation acts trivially after removing a global primitive. The twisted D8 case recovers 23 trivializations and 14 minimal boundaries. The fixed order-32 catalogue remains a replay study.

`emergence` takes a binary form and rational directions. `emergence_tomography` takes a field and Pauli probes.

### Information, seams and unitary evolution

* `information` accepts counts plus optional stabilizer cuts, squared dimensions and a binary word law in integer order with least-significant bit first. `information_clifford_retention` computes the optimizer and optionally inverts custom subset coefficients on a sign cube with at most 12 generators. `information_memory_vs_action` takes a matrix pencil.
* `seam_firstlaw2` and `seam_modcomm2` compute the right-side modular commutator, heat current and geometric prediction for three adjacent intervals totaling at most 48 sites. Omit the bond for a clean chain and its thermal prediction. Split Gauss–Legendre integration uses 56 decimal working digits. Compare quadrature orders to assess numerical sensitivity. The result carries no certified error estimate. `seam_seam_fermion` samples the scattering correlation matrix and interval mutual information with up to 4,096 modes. `tunnelling` accepts rational transfer data and optional numerical barrier controls.
* `lightcone` accepts boundary profiles. `stochastic` accepts a Hamiltonian and optional site couplings. `polarity` accepts a ring or a custom three-matrix Laurent pencil. `unitary_example_apex_resolved` accepts apex cells and times. `unitary_wilczek_zee_holonomy` computes transport on supplied projector loops. Construct the path from the desired Hamiltonian before supplying projectors.

These interfaces accept bounded data. They do not load scripts, plugins or user files. Inputs that exceed limits, violate a model assumption or generate singular intermediates can fail validation. For reproducible comparisons, retain the full input alongside each result.
