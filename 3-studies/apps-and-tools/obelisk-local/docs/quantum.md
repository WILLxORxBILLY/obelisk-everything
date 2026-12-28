# Quantum recovery and native field solvers

## A distinction that vanishes

[Run the coherence example](../examples/quantum.json). The first input state is a coherent superposition with equal amplitudes. The second is an equal mixture. Can the probes tell them apart?

| Reading | Superposition | Mixture | Result |
|---|---:|---:|---|
| Probability of 0 | ½ | ½ | Collision |
| Probability of + | 1 | ½ | Separates the two probability records |
| Probability of + after the Z fold | ½ | ½ | Collision |

A laboratory receives individual outcomes. On one copy, even the optimal binary measurement succeeds only 75% of the time under these equal priors. After the fold the states coincide and success falls to 50%. The example reports both the recovery test on the theoretical probability rows and this independent operational limit.

To ask Claude to investigate the result, give it the two states below and request flags for population-only, both probes, and both probes after the fold. For the first run, keep just the first element of `probes`. For the second, use the following input and compare stages 0 and 1.

```json
{
  "states": [
    [[0.5, 0.5], [0.5, 0.5]],
    [[0.5, 0], [0, 0.5]]
  ],
  "targets": ["coherent", "mixed"],
  "probes": [
    [[1, 0], [0, 0]],
    [[0.5, 0.5], [0.5, 0.5]]
  ],
  "steps": [{"fold": [[1, 0], [0, -1]]}]
}
```

## `quantum` on a new problem

1. Supply 1–16 candidate density matrices in a common basis of dimension 1–16. Each must be Hermitian, positive semidefinite and have trace one. Represent each entry as a number or `[real, imaginary]`, with each component of magnitude at most 100.
2. Optional `targets` assign a label to each state. Use nonempty strings up to 80 characters, booleans or integers of absolute value at most 2⁵³ − 1. Omit this field to ask for the preparation index. Repeating a label asks for the coarser distinction.
3. Supply 1–16 binary measurement effects E with 0 ≤ E ≤ I. The solver computes tr(ρE) for each effect on a separate copy. Effects may overlap or fail to commute. Measurements do not update the state. To describe disturbance, supply a channel explicitly.
4. Optional `steps` gives up to 12 transformations in order. The following operations preserve matrix dimension. The total number of state × probe × stage combinations cannot exceed 1,024. The initial states count as one stage.

| Step keys | Calculation |
|---|---|
| `unitary` | UρU† after checking U†U = I |
| `hamiltonian`, `time` | U = exp(−itH) with Hermitian H, ℏ = 1 and −100 ≤ t ≤ 100 |
| `kraus` | Sum of KρK† for 1–8 operators with ∑K†K = I |
| `fold` | (ρ + VρV)/2 with a Hermitian involution V, the v6 C45 fold |

The stage index is the number of operations applied. Use `return_states: true` for final matrices in complex-pair form, up to 512 total entries. Matrix checks allow absolute deviations of 10⁻¹⁰, using spectral norm for operator identities. Small imaginary asymmetries are symmetrized. Readout probabilities are clipped to [0,1] for roundoff.

### Interpreting the output

* `probabilities[i][j]` gives the predicted outcome probability for state i and effect j. `recovery.records` stores integer bins floor(p × 10ᵈ + ½) using `digits` d in 0–9, default 8. The shared recovery procedure tests these records exactly. Check `min_distance_to_rounding_boundary` and `min_cross_target_probability_gap_linf` before trusting a near tie. A gap near numerical error or sampling uncertainty calls for greater caution. A collision carries the trace distance ½‖ρᵢ − ρⱼ‖₁ of its two conditioned states.
* `state_entropy_bits` uses von Neumann entropy. `holevo_bits` is S(mean state) minus the mean of those entropies. `binary_probe_information_bits` computes the mutual information for each binary test separately from the unrounded probabilities. Both use a uniform prior over the supplied preparation indices, including when targets are grouped.
* `single_copy` tests a stronger requirement for arbitrary measurements. Perfect discrimination requires orthogonal supports across different target labels. Indeed a perfectly discriminating effect must act as the identity on its own support and vanish on all competing supports. Conversely projection onto mutually orthogonal target spans separates them. The code compares the largest cross-target overlap tr(ρᵢρⱼ) with 10⁻¹⁰. For two target classes it also reports (1 + ‖Δ‖₁)/2, with Δ the difference between the two prior-weighted sums of states. The positive spectral subspace of Δ achieves this success probability. These are numerical diagnostics, with no optimization over physical resource constraints.
* To combine quantum readouts with charges, memory, composition and stochastic dynamics, use [analyze](../examples/analyze.json). Supply a shared case order. The final quantum rows become one source of present records. The action table and stochastic law require their own modeling choices.

## Other tools

The linked JSON files are complete requests. The physical solvers below are numerical evaluations except for the exact sign-grid calculation.

| Tool | Inputs and interpretation |
|---|---|
| [quantum_apex](../examples/quantum_apex.json) | Evolve a zero-based native preparation port at 1–16 times in [0,10]. Give 1–16 cells [a,b,θ] with 0 ≤ b < a < 1, gap above 10⁻¹² and θ in [−7,7] radians. The apex boundary parameter `alpha` is in [−20,20] or `"friedrichs"`. Optional `theta_flow` is in [−10,10]. Re-run with the Friedrichs choice to control for the apex. Native ports overlap, so their separate probabilities need not sum to one. The interior-only component excludes the entire cell span. The solver fixes angular and polynomial resolution at (4,6) and keeps a window of 80. These are finite approximation settings. |
| [quantum_holonomy](../examples/quantum_holonomy.json) | Give up to 96 nonzero equal-rank orthogonal projectors in a loop, including the base. Closure is automatic. For two loops use `second_loop` with the same base. Polar transport by SVD yields eigenphases and the spectral norm of the commutator. Singular values ≤ 10⁻⁷ fail the overlap check. The triangle example returns −π/4 and a constant-projector control of zero. A sampled path leaves convergence and the Hamiltonian gap as separate questions. |
| [quantum_retention](../examples/quantum_retention.json) | For 1 ≤ d ≤ 14 and 0 ≤ k ≤ d, enumerate k-root polynomials on the sign-sum grid −d, −d+2, …, d. Keep nonnegative orientations and maximize E[T]/d with binomial weights times the polynomial. Returns exact rational strings for the probability mass at each grid value, visibility and the separate first-order forgetting defect. At d = 6 and k = 2 visibility is 3/7. This models the Clifford sign law in the v6 retention hierarchy. |
| [quantum_seam](../examples/quantum_seam.json) | Weak-bond scattering with hopping in [0,1], both temperatures in [0.125,100] and 64–16,384 midpoint modes, default 1,024. Reports left-to-right heat current, entropy production and mutual information rates in natural units, plus the per-mode splitting residual. Controls include equal temperatures and multiplying the complex transmission amplitude by a fixed unit phase. |
| [quantum_shadow](../examples/quantum_shadow.json) | Supply a Hermitian H and times 0 ≤ start ≤ end ≤ 100. Project the unitary onto entrywise squared magnitudes Γ(t) and solve DΓ(start) = Γ(end). A significantly negative entry of the unique candidate D obstructs stochastic division. Condition number above 10⁷ or excessive residual returns an inconclusive verdict. |
| [quantum_ising](../examples/quantum_ising.json) | Periodic critical Ising chain on 2–6 sites. Compares Kramers–Wannier defect rank with the uniform rank-one shadow and checks the fusion and translation relations. |
| [quantum_polarity](../examples/quantum_polarity.json) | Three ring bridges with identical overlap Gram matrices and winding 0, +1, −1. Supply 3–32 sectors and 0 ≤ u < v ≤ 10 with v ≥ 0.01 and relative gap above 10⁻⁴. Compare companion-pencil and sampled contour windings. |
| [quantum_wave](../examples/quantum_wave.json) | The classical 1+1 dimensional nonlinear φ⁴ solver in the v6 unitary directory. Provide 2–25 samples in [−2,2] on each null boundary with a common first value. `du` and `dv` range from 0.001 to 0.25. Squared mass and coupling range from 0 to 4 and default to 1 and 0.5. Returns the grid indexed [u][v], discrete equation residual and separate stress-energy residual. |

## Implementation provenance

The package imports local copies of v6 `engine/unitary/{obelisk_system,apex_engine,apex_resolved,apex_reference,smooth_profiles,roughness,stochastic_kw,topological_polarity,lightcone_phi4}.py` and `engine/seam/tunnelling_controls.py`. The bounded Clifford and projector-loop routines adapt `engine/information/clifford_retention.py` and `engine/unitary/wilczek_zee_holonomy.py`. The density matrix interface implements the fold from v6 `THEORY.md` C45, orthogonal separation from `ObeliskV6/Analysis/Memory/MemoryKinds.lean`, and the finite record criterion from `core/Obelisk/Recovery.lean`. The Python code is tested independently of those proofs.
