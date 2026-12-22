---
title: Fixed-port comparison of a declared zone rule
status: conditional-result
layer: dynamics
sources:
  - canon/rulings.jsonl#R-001
  - canon/rulings.jsonl#R-026
  - canon/rulings.jsonl#R-038
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/measurement.md
  - theory/dynamics/apex-reference-extension.md
  - engine/coherent_bridge/referential_computation.py
  - engine/coherent_bridge/test_referential_computation.py
  - lean/Mathlib/ObeliskMathlib/ReferentialComputation.lean
breaks_ceilings:
  - comoving-readout-cancels-generator
---

# Fixed-port comparison of a declared zone rule

The comparison writes the pitch `x` and the call `c` by two displacements and reads one fixed port. The reference is allowed into the encoder. It is not allowed to look up the finished bit and insert it.

`f_e` and `f_f` are the dual preparations, so `b_f† f_e = 0` and `b_f† f_f = 1`. At time zero the call port sees the call and none of the pitch. For a propagation `X` write `α_fe = b_f† X f_e` and `α_ff = b_f† X f_f`. Both have to be nonzero. The compiler, which does not see `x` or `c`, sets `w_e = σ_A α_ff / α_fe`. The prepared mean is `m = a_0 (x w_e f_e + c f_f)`. After `X`,

`b_f† X m = a_0 α_ff (σ_A x + c)`.

The normalized intensity `|b_f† X m|² / (4 a_0² |α_ff|²)` equals `(1 + σ_A x c) / 2` for every definite record, and the same identity is the expected intensity of a mixture. The test recomputes that bit from `rule_sign`, the pitch and the call. It does not assert the module's `error_prob_*` field, which subtracts the module's own `spec_definite` from its own read. `spec_definite` does not call the dynamics, but it lives in the same file. `fixed_port_interference_after_evolve` proves the amplitude identity for every matrix `X` with `α_fe ≠ 0`. The engine also refuses `α_ff = 0`, because that is where the denominator vanishes. `H = 0` has `α_fe = 0` and is refused. Compiling `w_e` from a random Hermitian and evolving with that same Hermitian restores the bit. Freezing the `H_A` weight and evolving with a different generator loses it.

`σ_A` is `rule_sign`. It says which relationship is agreement. `apex_alpha` is the boundary value installed in this engine's `H_A`, and `H_A` is the propagation this engine compiles. Changing `α` changes that propagation. It does not derive the polarity. Recompiling for another suitable generator is a different propagation of the same declared rule.

The alpha of that propagation is the ratio `α_ff / α_fe`, and `w_e` is `σ_A` times it. On the window-40 fixture at `τ = 0.18` and loss `0.2`, declaring `apex_alpha = −2` gives `|α_fe| = 0.1259`, `|α_ff| = 0.2160`, and `w_e` of modulus `1.716` at angle `−152.9°`. Declaring `+2` gives `|α_fe| = 0.0618`, `|α_ff| = 0.2059`, and `w_e` of modulus `3.332` at angle `−10.5°`. The call retention barely moves. The pitch-to-call transfer drops by a factor `2.04`, and the weight grows by that factor and swings `142°`. Recompiled, the agreement bit is `1` to `10⁻¹⁵` at either declaration. Evolving the `+2` generator with the `−2` weight reads `0.102` on a record whose bit is `1`. On the window-80 resolution the same pair is `1.712 ∠ −163.4°` against `6.194 ∠ −80.4°`, and the frozen read is `0.258`. The optimized fringe `2|ρ₀₁|` deletes this phase. This ratio is the phase.

## Preservation is a different statement

If the state and the observable are both carried by `U`, then `Tr(E_t ρ_t) = Tr(E_0 ρ_0)`. `evolved_agree_kills_viol` holds for every unitary, including `H_A`, a random Hermitian, and `H = 0`. That is preservation of a question under matched transport. It is useful when a representation changes and the question has to remain the same question. It does not show that this comparison used the apex evolution. The two tests are separate.

## What is prepared, and what is measured

`coherent_write` is a displacement: the mean moves, the covariance stays at vacuum. The coherent states with those means are the preparation. Their overlap is

`⟨m₊|m₋⟩ = exp(−‖m₊‖²/2 − ‖m₋‖²/2 + m₊† m₋)`.

The agreeing and violating means lie on orthogonal directions, and the overlap magnitude is still `exp(−(‖m₊‖² + ‖m₋‖²)/2) > 0`. A single copy of two nonorthogonal states cannot be identified with certainty.

The instruments in `read_relational_state` act on the mode matrix `R = m m† + C`, and on `ρ = R / Tr(R)`. That `ρ` is the normalized one-particle coherence. It is not the Fock density of the displaced state. On `ρ`, the orthogonal instrument `{Π₊, Π₋, Π_⊥}` has ordinary Born weights. The metric-compensated effects `W₊`, `W₋` do not exhaust the support: `W_rest = Π − W₊ − W₋` carries positive weight on an agreeing record, because `W₊` is scaled by `(1 + σ_A γ)/2`. The number compared with the agreement bit is the conditional ratio `Tr(R W₊) / Tr(R (W₊ + W₋))`. It is not the unconditional probability of the `W₊` outcome. `apply_instrument` applies that one-particle instrument. Its probability of 1 is a probability on `ρ`.

A port intensity is an expectation. For a coherent state of mean count `I > 0` in that port, the no-click probability is `exp(−I) > 0`. Dividing a calculated intensity by the bright value does not remove it. The resource account reports that probability, the coherent overlap, and the preparation energy of the calibrated mean, including `|w_e|`.

## Hypotheses that bound the other claims

A linear functional of the first moment changes sign between the two agreeing records, so it cannot label both as agreement. The intensity `|b† m|²` is quadratic and already agrees on those two definite records. A mixture with mean zero needs something beyond the mean. The second-moment matrix `R` preserves the correlation in the mixtures tested here. Those mixtures are classical mixtures of coherent states. The test does not say `R` is the only or the cheapest carrier of every later question, and it does not exhibit an entangled coherent state.

A cell effect `E_i` can see relative polarity even when it is diagonal in cell coordinates. For `m = x f_e + c f_f`,

`m† E_i m = f_e† E_i f_e + f_f† E_i f_f + 2 x c Re(f_e† E_i f_f)`,

and the cross term need not vanish. Both preparations can occupy the same cell.

The memory scalar `z` is driven by raw coactivity `x c`. `likely_call = sgn(z) x` is the response of that coupling, checked against the majority call stored for that pitch in the records that were written. Conformity of the learned polarity to the normative rule is `σ_A sgn(z)`. The displayed history test uses `σ_A = +1`, where positive `z` is conformity. The prediction itself uses `H = 0.02 H_A`, read time `0.5`, and homodyne phase `0`. The ought query then evolves under `H_A` and does not step `K(z)`. The two queries coexist. That does not say an arbitrary trip through `K(z)` preserves the normative answer.

## A separate question

Whether `apex_alpha` can itself choose the polarity is not this comparison. An optional probe puts `σ_A` into a coupling added to `H_A` and reads the native call port with no compiled weight. On an orthogonal pair the phase-0 amplitude is `−σ_A sin(τ λ)`. On the overlapping fixture, at `τ = 0.02` and `λ = 80`, the sign matches and `α` moves the amplitude. The bit is in the coupling. That probe is not required for the comparison above, and other `(τ, λ)` do not keep the sign. The two-round question, which record remains plausible and which homodyne resolves it, is [`referential-continuation.md`](referential-continuation.md).

| Claim | Status | Where |
|---|---|---|
| Fixed-port amplitude identity for every matrix with `α_fe ≠ 0` | Lean | `fixed_port_interference_after_evolve` |
| Both transfers nonzero; calibrated energy uses `\|w_e\|`; `H = 0` refused | Numerical | `test_calibrated_fixed_port_is_an_identity_for_every_generator`, `cost_account` |
| Matched transport preserves the question for every unitary | Lean | `evolved_agree_kills_viol` |
| Coherent overlap of orthogonal means is nonzero; `W_rest` carries weight; the reported bit is conditional | Numerical | `test_linear_first_moment_no_go_vs_second_moment`, `test_all_four_definite_cases_match_spec_with_separate_encoding` |
| Linear image of `m` cannot label both agreeing records; intensity can | Lean and numerical | `linear_mode_agreement_no_go` |
| Learned polarity conforms only through `σ_A sgn(z)`; the readout has a declared scale, time, and phase | Numerical | `test_simultaneous_ought_and_history_conditioned_is` |
