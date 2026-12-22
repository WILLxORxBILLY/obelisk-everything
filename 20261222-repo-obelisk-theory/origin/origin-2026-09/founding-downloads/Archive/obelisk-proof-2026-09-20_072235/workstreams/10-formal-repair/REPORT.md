# Formal repair report

## Outcome

`ObeliskRepair.lean` is a standalone Lean 4.34.0 certificate. It formally diagnoses the original interface, replaces it with a non-vacuous signed residual-region mechanism, constructs an explicit rational inhabitant, proves finite-step positivity/non-attainment, and evaluates a three-effect witness to `[4, 2, 3, 3]`.

No `sorry`, `admit`, or custom axiom declaration occurs. `verify.py` checks that condition, checks that every one of the 26 theorem declarations has a `#print axioms`, compiles the certificate, and compiles a separate import/API smoke test.

## Diagnosed history

The namespace `ObeliskRepair.FailedOriginal` faithfully reproduces the original fields:

```lean
update : Belief → Region Point → Region Point
active : Belief → Prop
inactive_fixed : ∀ b W, ¬ active b → update b W = W
active_removes_residual : ∀ b W, active b →
  ProperSubset (residual (update b W)) (residual W)
```

`original_active_impossible` instantiates `W := fun _ => True`. Then `residual W` is empty, while `ProperSubset _ (residual W)` demands a point in that empty region. Therefore `¬ M.active b` for every `M` and `b`. From this:

* `original_update_is_always_fixed`: every original update is the identity.
* `original_dichotomy_collapses`: every measured update is in the equality branch.
* `original_active_result_is_vacuous`: an active premise proves any proposition.
* `originalInertMechanism` shows that the failed structure is consistent, but only inertly.

### Scope of the original inventory

Merely vacuous/collapsed:

* `active_removes_residual` whenever invoked under `active`;
* `active_strictly_decreases_measured_gap` (its premise is impossible);
* the strict/active alternative of `update_effect_dichotomy` (the equality alternative always holds).

Valid and not dependent on the impossible active case:

* `residual_antitone`, the weak monotone-measure result, strict-measure implication from an independently supplied proper subset, and the zero-measure counterexample;
* inactive residual/measure preservation (indeed, the failed interface forces every action into this case);
* threshold selection/allocation results;
* rational contraction and finite positive/strictly-decreasing trajectory results.

The latter rational and threshold results were retained in the repaired certificate. They remain mathematical candidate results, not empirical causal claims.

## Corrected mechanism

The new primitive is `residualOf : State → Region Point`: the intervening residual region itself, not a complement of “processed cells.” `Admissible ideal residualOf s` requires:

1. the fixed ideal boundary is excluded from the residual region; and
2. the residual region is nonempty.

`SignedResidualMechanism` gives a state-indexed `effect : Belief → State → Effect`, where `Effect` is `inward | outward | inactive`. Its selected laws are exactly:

* inward: updated residual is a proper subset;
* outward: old residual is a proper subset of the updated residual;
* inactive: the state is fixed;
* all represented states are admissible.

The universal/definition consequences are `update_excludes_ideal`, `update_positive`, `run_positive`, and `run_excludes_ideal`. The conditional selected-measure consequences are `inward_strictly_decreases_measure`, `outward_strictly_increases_measure`, and `inactive_preserves_measure`; these explicitly require the declared mechanism laws and, for strict signs, a selected `StrictMeasure`.

## Explicit inhabitant and witness

The concrete state is `PositiveRatGap`, carrying `gap : Rat` and a proof `0 < gap`. The fixed ideal is `0`, and the primitive residual region is the open/closed interval

```text
{x : ℚ | 0 < x ∧ x ≤ gap}.
```

Thus the ideal is excluded directly and the residual remains nonempty. The constructed `rationalSignedMechanism` implements:

* inward: `gap ↦ gap * 1/2`;
* outward: `gap ↦ gap + 1`;
* pause: identity.

All proper-subset and admissibility laws are proved in the definition—no active mechanism or strict measure is postulated. The concrete scalar theorems `rational_inward_gap_decreases`, `rational_outward_gap_increases`, and `rational_pause_gap_fixed` prove the three signs without an assumed `StrictMeasure`. `rational_run_gap_positive` proves positivity after every finite action list.

The kernel-checked and executable trace starts at `4` and applies inward, outward, pause:

```text
[4, 2, 3, 3]
```

`computed_three_effect_trace` proves this exact equality; `witness_effects_all_three` proves the three effect labels.

A full arbitrarily-small eventual-gap theorem was not added. The retained `rational_gap_trajectory_positive` and `rational_gap_trajectory_strictly_decreases` establish the prioritized finite non-attainment result under `0 < rate < 1`, without overclaiming convergence.

## Verification

Run from this directory:

```bash
python3 verify.py
```

Exact successful output is preserved in `verification-output.txt`:

```text
SOURCE SCAN OK: 26 theorem declarations; all have #print axioms
SOURCE SCAN OK: no sorry, admit, or custom axiom declaration
COMMAND: /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lean -o ObeliskRepair.olean ObeliskRepair.lean
[4, 2, 3, 3]
'ObeliskRepair.original_active_impossible' does not depend on any axioms
'ObeliskRepair.FailedOriginal.active_strictly_decreases_measured_gap' does not depend on any axioms
'ObeliskRepair.original_update_is_always_fixed' does not depend on any axioms
'ObeliskRepair.original_dichotomy_collapses' does not depend on any axioms
'ObeliskRepair.original_active_result_is_vacuous' does not depend on any axioms
'ObeliskRepair.update_excludes_ideal' does not depend on any axioms
'ObeliskRepair.update_positive' does not depend on any axioms
'ObeliskRepair.inward_strictly_decreases_measure' does not depend on any axioms
'ObeliskRepair.outward_strictly_increases_measure' does not depend on any axioms
'ObeliskRepair.inactive_preserves_measure' does not depend on any axioms
'ObeliskRepair.run_positive' does not depend on any axioms
'ObeliskRepair.run_excludes_ideal' does not depend on any axioms
'ObeliskRepair.rationalSignedMechanism' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.ObeliskRepair.0.ObeliskRepair.half_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.ObeliskRepair.0.ObeliskRepair.half_lt_self' depends on axioms: [propext, Classical.choice, Quot.sound]
'_private.ObeliskRepair.0.ObeliskRepair.add_one_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_inward_gap_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_outward_gap_increases' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_pause_gap_fixed' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_run_gap_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.computed_three_effect_trace' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.witness_effects_all_three' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_gap_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_gap_trajectory_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.rational_gap_trajectory_strictly_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
'ObeliskRepair.thresholdSelect_spec' depends on axioms: [propext]
'ObeliskRepair.threshold_witness' does not depend on any axioms
EXIT: 0
COMMAND: /Users/founder/exports/obelisk-proof-2026-09-20_072235/workstreams/07-formal/toolchain/lean-4.34.0-darwin_aarch64/bin/lean RepairSmoke.lean
ObeliskRepair.original_active_impossible.{u_1, u_2} {Belief : Type u_1} {Point : Type u_2}
  (M : ObeliskRepair.FailedOriginal.BeliefSurfaceMechanism Belief Point) (b : Belief) : ¬M.active b
ObeliskRepair.original_dichotomy_collapses.{u_1, u_2} {Belief : Type u_1} {Point : Type u_2}
  (M : ObeliskRepair.FailedOriginal.BeliefSurfaceMechanism Belief Point) (μ : ObeliskRepair.Region Point → Nat)
  (b : Belief) (W : ObeliskRepair.Region Point) :
  μ (ObeliskRepair.residual (M.update b W)) = μ (ObeliskRepair.residual W)
ObeliskRepair.rationalSignedMechanism :
  ObeliskRepair.SignedResidualMechanism ObeliskRepair.RatAction ObeliskRepair.PositiveRatGap Rat ObeliskRepair.idealZero
    ObeliskRepair.rationalResidual
ObeliskRepair.computed_three_effect_trace :
  ObeliskRepair.traceValues ObeliskRepair.rationalSignedMechanism
      [ObeliskRepair.RatAction.inward, ObeliskRepair.RatAction.outward, ObeliskRepair.RatAction.pause]
      ObeliskRepair.initialGap =
    [4, 2, 3, 3]
ObeliskRepair.run_positive.{u_1, u_2, u_3} {Belief : Type u_1} {State : Type u_2} {Point : Type u_3}
  {ideal : ObeliskRepair.Region Point} {residualOf : State → ObeliskRepair.Region Point}
  (M : ObeliskRepair.SignedResidualMechanism Belief State Point ideal residualOf) (actions : List Belief) (s : State) :
  ∃ x, residualOf (ObeliskRepair.run M actions s) x
EXIT: 0
VERIFICATION OK
```

The listed `propext`, `Classical.choice`, and `Quot.sound` are Lean/library foundations used by extensional/propositional and rational-number implementation. There is no `sorryAx`, native-decision soundness axiom, or project-defined axiom.

## Files

* `ObeliskRepair.lean` — standalone certificate and all axiom prints.
* `RepairSmoke.lean` — separate import/API smoke test.
* `verify.py` — source scanner plus reproducible compilation command.
* `verification-output.txt` — exact successful compiler/scanner output.
* `red-output.txt` — expected initial failing smoke test (TDD history).
* `TELEMETRY.json` — observed execution telemetry.
