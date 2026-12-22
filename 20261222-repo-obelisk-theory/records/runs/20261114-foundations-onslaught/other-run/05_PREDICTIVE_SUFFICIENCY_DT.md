# Track 5. What the shadow image predicts, and what does not spike at 2.95

Candidate tests. Checker: `track5_verify.py`.

Archive turn 25 writes the predictive-sufficiency target `P(Y_{t+τ} | history) ≈ P(Y_{t+τ} | Z_t)`, and the earlier turns write cross-model disagreement `D(t)` as a variance of forecasts about their mixture. S54 in the approved text says the reading requires predictive sufficiency. The tests below use those definitions on stated models. They do not establish S54 for the cone.

## The band image is a closed state

Let `S` be the angular shadow of Track 1, and let the place update be any function of the round-trip field `Sᵀ A` with `A = S e`. Then

`A_{t+1} = S Φ(Sᵀ A_t)`

depends on the place-field only through `A_t`. The place fields themselves are stepped. A random field and the same field plus `2.5` times `v^{(4,0)}` on `n = 5` still have identical band images after 12 steps of `φ ↦ γ φ/(|φ|+1)` with `γ = 1.7` (gap `0`). The same two fields, passed through that saturation without the landing, separate: the image gap is `0.71`. So the agreement check can fail. Every surface observable of this update is a function of `A_t`.

The kernel vector in that check is not null for the volume-weighted landing used by the store-and-reply scan. Its weighted image has norm `0.012`. The sufficiency statement is for the unweighted round trip. It is not a statement about that scan, not a test on data, and not a claim about an arbitrary coarse-graining.

The linearization of that saturation at `0` has derivative `γ`. The spectral radius of `S Sᵀ` at `n = 6` is `3.976`, so the zero state of this simplified map loses stability at `γ_c ≈ 0.251`. That number is the threshold of this map. It is not the least-gain threshold of the store-and-reply scan.

## The store-and-reply scan, re-run with angular weights

The float scan in `records/runs/20261113-reply-conservation/least_gain.py` was reimplemented in the checker and not modified in the repository. Same places, same volumes, same per-unit-area store `I/(I+1)`, same reply `γ h/(h+1)`, `κ = λ = 1`, equal two-point split. At `n = 4` the least gain is `3.3409`. The review note for that run records `3.340895` at `n = 4`. The reimplementation is the same family.

Swapping the two-point weights for the angular profile, and changing nothing else:

| `n` | two-point least gain | angular least gain | sending peak, as a fraction down the cone |
|---|---|---|---|
| 4 | 3.341 | 3.307 | 0.125 (band 0) |
| 6 | 3.325 (one bisection step undecided) | 3.271 | 0.083 (band 0) |
| 8 | 3.319 | 3.256 | 0.062 (band 0) |

The angular column drifts downward through `n = 8`. That table is too small to say anything about `2.95`: the two-point family itself, on the same scan, is dark at `2.95` and lit at `3.0` when `n = 16`. Past that point the angular substitution was classified directly, without a bisection. It is dark at `3.15` and lit at `3.25` for `n = 12` and `n = 16`, and dark at `3.2` and lit at `3.3` for `n = 24`. Every lit state in those probes has its sending peak on band `0`. It does not lock between `2.92` and `3.06` on lattices where that range is already meaningful for the two-point family. The scan uses fewer iterations, a wider fixed-point tolerance, and fewer bisection steps than the original script. An undecided step is counted as not yet lit. The other session's Shadow operator was not in the repository. This checker does not invent a weight that would move the peak.

The linear illumination in Track 3 does peak at `σ ≈ 0.50`. That functional is not this resting state. The per-unit-area store divides by a band area proportional to `(k+0.5)/n²`, which is smallest on the apex band, so the store saturates there first. That bias is visible in the table and is a property of the store law, which was not Will's choice (the approved note on W-103 says the store law and the gain are a session's encoding).

## Disagreement does not spike at the threshold, in the models that were actually integrated

The normal form `dx = (γ - 1) x - x³ dt + σ dW` with `σ = 0.35` was integrated on a grid of `γ`, and the stationary density

`P(x) ∝ exp(((γ-1) x² - x⁴/2) / σ²)`

was integrated on `[-4, 4]`.

Three noisy readings of one state `x`, passed through a steep sigmoid, are not a disagreement between models. On a grid extended down through `γ = -0.5`, their variance is largest at `γ = -0.5`, the bottom of the grid, and it keeps rising as `γ` falls. The earlier peak at `0.4` was the bottom of a shorter grid. It is not an early warning at the bifurcation, and it was not evaluated at `2.95`. This normal form's threshold is `γ = 1` by construction. The sample variance about the trajectory mean peaks at `γ = 1.4` on this noise, not at `1`.

Variance of the linear Ornstein–Uhlenbeck approximation `σ² / (2|γ-1|)` on the subcritical side does rise toward the threshold: `0.102`, `0.204`, `0.408` at `γ = 0.4, 0.7, 0.85`. That is the classical susceptibility, and it is a rise toward the threshold from below, not a spike sitting on a measured cone threshold.

Unconditional stationary variance about `0` keeps rising through `γ = 2` (`0.076` at `γ = 0.4`, `0.167` at `γ = 1`, `0.920` at `γ = 2`), because above threshold the two wells separate and the symmetric mixture is wide. A finite-time sample variance about the trajectory's own mean peaked at `γ = 1.4` (`0.231`) and fell to `0.037` at `γ = 2`, which is what happens when the trajectory remains in one well. Those are three different functionals. Only the subcritical linear variance has the "rises as you approach the threshold" shape, and only from below.

## Bottom line for the 2.95 claim

Predictive sufficiency holds for the band image of the unweighted round-trip update, and the control that skips the landing separates. It does not hold, on the evidence here, as a statement that cross-model disagreement spikes at a least-gain threshold near `2.95`. The angular substitution stays above that range through `n = 24`, with the sending peak on band `0`, and the reading-noise functional is largest at the lowest gain on its grid.
