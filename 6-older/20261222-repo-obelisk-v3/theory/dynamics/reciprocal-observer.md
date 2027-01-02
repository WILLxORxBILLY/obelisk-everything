---
title: Reciprocal Observer Interface (Same-Footprint Prediction and Correction, Observability, Hypothesis Weights)
status: proved-theorem
layer: dynamics
sources:
  - chatgpt:6b02e6bd (shared conversation and obelisk_symbiotic_interface bundle)
  - engine/coherent_bridge/reciprocal.py
  - engine/coherent_bridge/test_reciprocal.py
  - lab/arb_sensor_rank_certificate/run.py
  - theory/dynamics/coherent-polar-bridge.md
breaks_ceilings: []
---

# Reciprocal Observer Interface

**Plain words.** This is how the coherent bridge meets data. A cell reads the interior through its footprint, and its prediction error is written back into the interior **through that same footprint**: one coupling does both jobs, with no separate decoder. The construction and its proofs come from the shared conversation and bundle (`chatgpt:6b02e6bd`). The general-`G` implementation is [`engine/coherent_bridge/reciprocal.py`](../../engine/coherent_bridge/reciprocal.py), which agrees with the bundle's ring-specialized observer to `4e-14` over 200 irregular events. It is classical software, with no qubits. **Proof status:** R1, R2, R3, and the algebraic statement of R4 are **Lean-checked with 0 `sorry`** (only the 3 standard axioms) in [`lean/Mathlib/ObeliskMathlib/ReciprocalObserver.lean`](../../lean/Mathlib/ObeliskMathlib/ReciprocalObserver.lean). Lean checks only that an involution commuting with the generator keeps its odd part odd, and that every sensor row fixed by the involution reads zero on that part at every stage `K ^ t`; the 8-cell ring ranks stay certified outside Lean ([`lab/arb_sensor_rank_certificate/`](../../lab/arb_sensor_rank_certificate/README.md)). R1–R4 all have hand proofs below and numerical checks in [`test_reciprocal.py`](../../engine/coherent_bridge/test_reciprocal.py). None is canon.

## 1. The update

Real footprints `φ_i = √p_i` give a real `B` with `G = BᵀB`, `S = √G` and `Q = B G^{-1/2}`. The exterior keeps one complex vector `a` (never renormalized), the paired interior is `x = Q a`, and the native return is `r = Bᵀx = S a` ([`coherent-polar-bridge.md`](coherent-polar-bridge.md) §1–2). An event observes real returns on a cell subset `M`, with positive diagonal reliability `R` and trust `η`:

`ν = y − M Re(S a₋)`,   `v = (R + η M G Mᵀ)⁻¹ ν`,   `a₊ = a₋ + η S Mᵀ v`.

**Theorem R1 (write-back).** `δx = Q δa = η B Mᵀ v`, because `Q S = B`. The correction enters the interior only through the observed cells' own footprints. *(Verified to `2e-15`.)*

**Theorem R2 (proximal characterization).** `a₊` is the unique minimizer of `(2η)⁻¹‖a − a₋‖² + ½‖y − M Re(S a)‖²_{R⁻¹}`.

*Proof.* `S` is real, so the objective in `Im a` is `(2η)⁻¹‖Im a − Im a₋‖²`, minimized at `Im a₋`. In `Re a` it is strictly convex, and stationarity gives `Re a = Re a₋ + η S Mᵀ w` with `(R + η M S S Mᵀ) w = ν`, where `S S = G`, so `w = v`. ∎

The unobserved imaginary quadrature is therefore kept exactly; later evolution can make it visible.

**Theorem R3 (nonexpansive).** On `Re a` the update's linear part is `I − η Aᵀ(R + η A Aᵀ)⁻¹ A = (I + η Aᵀ R⁻¹ A)⁻¹` with `A = M S` (Woodbury). Its eigenvalues lie in `(0, 1]`. Composed with the bridge's unitary evolution, the observer never amplifies a state perturbation. *(Verified.)*

**Semantics.**
- A missing reading is an empty mask, which only propagates; an observed zero is a constraint.
- Events are staged and committed only after validation, so a rejected event leaves the state and clock unchanged.
- For the ring `G = I + ¼(T + Tᵀ)`, the system `R + η M G Mᵀ` is cyclic-banded (an `O(p)` solve), and `S` acts by FFT in `O(m log m)`. For the density pyramid, `S` acts block-wise by harmonic.
- **Scope:** this is for real returns only. An intensity readout `|S a|²` needs a different, nonlinear observation model.

## 2. Observability ceiling: feedback cannot reveal what the sensors cannot see

**Theorem R4.** Let `σ` be a layout symmetry that commutes with `G` and fixes every sensor. Then the `σ`-odd subspace never reaches the sensors at any stage, and no amount of feedback reveals it.

*Proof.* The evolution commutes with `σ`, and every sensor row is `σ`-even. ∎

On the 8-cell ring the real state has 16 dimensions. The observation ranks are:

| sensors | rank | why |
|---|---|---|
| one sensor | 10 | the reflection through it hides the three sine harmonics, 6 real dimensions |
| two opposite sensors | 10 | the same reflection fixes both |
| cells 0 and 2 | 14 | one sine mode vanishes at both |
| two adjacent sensors | 16 | no symmetry fixes both |

All four ranks are **certified**, not just computed in floating point ([`lab/arb_sensor_rank_certificate/`](../../lab/arb_sensor_rank_certificate/README.md)):
- **Upper bound.** Every eigenvector of `G` that vanishes on all sensors gives two blind directions at every stage and every `ω`. This is checked exactly in `ℚ(√2)`.
- **Lower bound.** Arb interval arithmetic shows the determinant of the chosen reading rows is nonzero.

The `{0, 2}` row is that eigenvector mechanism, not an instance of R4: no ring symmetry fixes both cells. R4's `σ`-odd directions are the special case.

Only a real extra sensor or a symmetry-breaking intervention adds information.

**Corollary (sign convention).** With real `S` and real readings, `(ω, a₀)` and `(−ω, ā₀)` give identical observation sequences (checked to `1e-12`). A fitted rotation sign is a convention, not an observed polarity.

## 3. Learning among hypotheses (fixed share)

Several separate observers (different rates, channel maps or admissible profiles) each predict before the reading arrives. Their trust weights update by exponential weights with a uniform share:

`π_h ← π_h e^{−β ℓ_h} / Σ_j π_j e^{−β ℓ_j}`, then `π ← (1 − ε) π + ε/H`

(`fixed_share_weights`). The share keeps alternatives alive when the regime changes. These weights are ordinary probabilities over separate models, **not coherent amplitudes**: averaging forecasts is not interference.

## 4. Guardrails (from the bundle's audit, re-checked here)

- **Equivalent conventions are unlearnable.** A coordinate change applied consistently to state, decoder and dynamics leaves every prediction unchanged, so prediction loss cannot prefer it. This is the same principle as `cylinder-transplant-equivalence` ([`DEAD_ENDS.md`](../DEAD_ENDS.md)).
- **No convergence from unitarity alone.** Fixed unitary evolution preserves distances, so it cannot make different states converge to one attractor. Forgetting needs explicit damping, `a ↦ ρ U a` with `ρ < 1`, which preserves the pairing `x = Q a`.
- **Internal probes add no information.** Rephasing or re-ensembling the observer cannot separate source states that produce the same passive history. Only an action applied to the source, or a new measurement, can.
- **Terminology does not carry results.** A completely positive map is not automatically a non-invertible symmetry. An evolutionarily stable strategy is not a projection or a decohered state.
- **Self-consistency is not evidence.** A wrong model can keep `x = Q a` perfectly. Only forecasts scored before assimilation, on independent data, count.
