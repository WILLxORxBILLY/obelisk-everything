# Lean 4 certificate: residuals, updates, selection, and rational gaps

## Result

`src/ObeliskCore.lean` is a standalone Lean 4 certificate using only the Lean distribution's `Std` library (no Mathlib and no package download). Lean is both a functional language and theorem prover.[1] The task-local compiler accepted the file with exit 0. The source scanner found no `sorry`, `admit`, or custom `axiom` declaration. Every named result is followed by `#print axioms`; Lean's official reference explains that this command exposes direct and transitive axiom dependencies and detects incomplete proofs through `sorryAx`.[2][3]

The compiler is the official Lean 4.34.0 macOS ARM64 release, downloaded task-locally from the Lean project release.[4]

## Exact verification

From this directory:

```sh
./verify.sh
```

Equivalent direct kernel-check command:

```sh
./toolchain/lean-4.34.0-darwin_aarch64/bin/lean ./src/ObeliskCore.lean
```

Observed successful output is preserved verbatim in `logs/verify-final.txt`. Salient complete output:

```text
Lean (version 4.34.0, arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b, Release)
SOURCE_SCAN=PASS (no sorry/admit or custom axiom declaration)
1
[3, 5]
'Obelisk.residual_antitone' does not depend on any axioms
'Obelisk.inclusion_implies_nondecreasing_work_gap_nonincrease' does not depend on any axioms
'Obelisk.proper_residual_reduction_strictly_decreases_gap' does not depend on any axioms
'Obelisk.monotonicity_alone_does_not_force_strict_drop' depends on axioms: [propext]
'Obelisk.inactive_preserves_residual' does not depend on any axioms
'Obelisk.inactive_preserves_measured_gap' does not depend on any axioms
'Obelisk.active_strictly_decreases_measured_gap' does not depend on any axioms
'Obelisk.update_effect_dichotomy' does not depend on any axioms
'Obelisk.thresholdSelect_spec' depends on axioms: [propext]
'Obelisk.thresholdSelect_antitone' depends on axioms: [propext]
'Obelisk.below_threshold_gets_zero' depends on axioms: [propext]
'Obelisk.threshold_witness' does not depend on any axioms
'Obelisk.rational_gap_contraction' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.unit_rate_reaches_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.zero_rate_is_inactive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.rational_gap_trajectory_positive' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.rational_gap_trajectory_strictly_decreases' depends on axioms: [propext, Classical.choice, Quot.sound]
VERIFY_EXIT=0
SCRIPT_EXIT=0
```

The first two evaluated values are the rational witness `contractGap (1/3) (3/2) = 1` and finite threshold output `[3, 5]`. The threshold equality is additionally a named kernel-checked theorem; the rational printed value is an evaluator witness, while the stronger universal rational results below are kernel-checked theorems.

## Primitive definitions

All definitions are in namespace `Obelisk`.

- `Region α := α → Prop`.
- `Subset A B := ∀ x, A x → B x`.
- `ProperSubset A B := Subset A B ∧ ∃ x, B x ∧ ¬ A x`.
- `residual W := fun x => ¬ W x`.
- `MonotoneMeasure α`: a natural-valued region measure with inclusion monotonicity.
- `StrictMeasure α`: a `MonotoneMeasure` that strictly increases on every `ProperSubset` inclusion.
- `BeliefSurfaceMechanism`: parameterized `update`, `active`, an inactive fixed-point law, and an active proper-residual-removal law.
- `thresholdSelect score threshold beliefs`: list filter retaining scores at least the threshold.
- `SupportedAllocation selected effort`: all unselected beliefs receive zero effort.
- `contractGap rate gap := gap * (1 - rate)` over Lean's exact `Rat`.
- `gapTrajectory rate initial`: iteration of `contractGap` for a natural number of steps.

These interfaces are generic in point and belief types, so later work can instantiate them with a chosen school boundary, measure, beliefs, or update mechanism without changing the proved core.

## Certified theorem inventory (exact quantified interfaces)

The statements below omit only Lean's implicit universe parameters.

1. **`residual_antitone`**
   ```lean
   ∀ {α} {W W' : Region α}, Subset W W' →
     Subset (residual W') (residual W)
   ```
   More worked points imply reverse inclusion of residuals.

2. **`inclusion_implies_nondecreasing_work_gap_nonincrease`**
   ```lean
   ∀ {α} (μ : MonotoneMeasure α) {W W'}, Subset W W' →
     μ.value (residual W') ≤ μ.value (residual W)
   ```

3. **`proper_residual_reduction_strictly_decreases_gap`**
   ```lean
   ∀ {α} (μ : StrictMeasure α) {W W'},
     ProperSubset (residual W') (residual W) →
     μ.value (residual W') < μ.value (residual W)
   ```

4. **`monotonicity_alone_does_not_force_strict_drop`**
   ```lean
   ∃ (μ : MonotoneMeasure Bool) (W W' : Region Bool),
     ProperSubset (residual W') (residual W) ∧
     μ.value (residual W') = μ.value (residual W)
   ```
   This is a formal failure example for dropping strict monotonicity: a constant-zero monotone measure misses a genuine proper residual reduction.

5. **`inactive_preserves_residual`**
   ```lean
   ∀ {Belief Point} (M : BeliefSurfaceMechanism Belief Point) {b W},
     ¬ M.active b → residual (M.update b W) = residual W
   ```

6. **`inactive_preserves_measured_gap`**
   ```lean
   ∀ {Belief Point} (M : BeliefSurfaceMechanism Belief Point)
     (μ : Region Point → Nat) {b W}, ¬ M.active b →
     μ (residual (M.update b W)) = μ (residual W)
   ```

7. **`active_strictly_decreases_measured_gap`**
   ```lean
   ∀ {Belief Point} (M : BeliefSurfaceMechanism Belief Point)
     (μ : StrictMeasure Point) {b W}, M.active b →
     μ.value (residual (M.update b W)) < μ.value (residual W)
   ```

8. **`update_effect_dichotomy`**
   ```lean
   ∀ {Belief Point} (M : BeliefSurfaceMechanism Belief Point)
     (μ : StrictMeasure Point) (b W) [Decidable (M.active b)],
     μ.value (residual (M.update b W)) = μ.value (residual W) ∨
     μ.value (residual (M.update b W)) < μ.value (residual W)
   ```
   This proves an exact inactive/active effect split under the declared mechanism; it does not infer activity from belief presence.

9. **`thresholdSelect_spec`**
   ```lean
   ∀ {Belief} [DecidableEq Belief] score threshold beliefs b,
     b ∈ thresholdSelect score threshold beliefs ↔
       b ∈ beliefs ∧ threshold ≤ score b
   ```

10. **`thresholdSelect_antitone`**
    ```lean
    ∀ {Belief} [DecidableEq Belief] score {low high}, low ≤ high →
      ∀ beliefs b, b ∈ thresholdSelect score high beliefs →
        b ∈ thresholdSelect score low beliefs
    ```
    Raising a threshold can only remove selections.

11. **`below_threshold_gets_zero`**
    ```lean
    ∀ {Belief} [DecidableEq Belief] score threshold beliefs effort,
      SupportedAllocation (thresholdSelect score threshold beliefs) effort →
      ∀ {b}, score b < threshold → effort b = 0
    ```

12. **`threshold_witness`**
    ```lean
    thresholdSelect (fun n : Nat => n) 3 [1, 3, 5, 2] = [3, 5]
    ```

13. **`rational_gap_contraction`**
    ```lean
    ∀ (gap rate : Rat), 0 < gap → 0 < rate → rate < 1 →
      0 < contractGap rate gap ∧ contractGap rate gap < gap
    ```
    A strictly interior rational progress rate preserves nonzero separation and strictly shrinks the gap.

14. **`unit_rate_reaches_zero`**
    ```lean
    ∀ gap : Rat, contractGap 1 gap = 0
    ```
    Formal boundary counterexample showing why `rate < 1` matters for unattainability.

15. **`zero_rate_is_inactive`**
    ```lean
    ∀ gap : Rat, contractGap 0 gap = gap
    ```
    Formal boundary counterexample showing why `0 < rate` matters for strict progress.

16. **`rational_gap_trajectory_positive`**
    ```lean
    ∀ (initial rate : Rat), 0 < initial → 0 < rate → rate < 1 →
      ∀ n : Nat, 0 < gapTrajectory rate initial n
    ```
    No finite iteration reaches the ideal.

17. **`rational_gap_trajectory_strictly_decreases`**
    ```lean
    ∀ (initial rate : Rat), 0 < initial → 0 < rate → rate < 1 →
      ∀ n : Nat,
        gapTrajectory rate initial (n + 1) < gapTrajectory rate initial n
    ```

## Assumption classification

### Author-stated semantic constraints preserved

- The ideal remains unoccupied: the rational trajectory theorem certifies positivity at every finite step rather than arrival.
- Gap shrinking is progress: the formal direction is strict decrease of a declared residual measure or exact rational gap.
- A belief may interact or not: `active` is explicit; inactive updates are fixed points and mere presence is not an activity proof.
- The behavior depends on what is measured: the set results are parameterized by a chosen `MonotoneMeasure`/`StrictMeasure` rather than asserting a universal empirical metric.

### Editor-added/model-specific assumptions

- Regions are represented extensionally as predicates and residual is logical complement.
- Measures return `Nat`; strict change requires the explicitly stronger `StrictMeasure` interface.
- Active mechanisms are assumed to remove a proper residual subset. This is a mechanism contract, not derived from belief adoption.
- Threshold scores, thresholds, and effort are `Nat`; selection is a deterministic finite-list filter.
- Rational dynamics use the proposed multiplicative law `gₙ₊₁ = gₙ(1-r)` with one fixed rate satisfying `0 < r < 1`.

### Empirical assumptions

None are certified. No dataset, causal estimate, calibration, school boundary, score, rate, measure, or real-world mechanism is supplied.

## Axioms and trust boundary

- **Custom declared axioms:** none.
- **Incomplete-proof axiom:** no theorem reports `sorryAx`; the source scan also rejects `sorry` and `admit`.
- **No-axiom results:** 8 named theorems report no dependencies: the first three residual/order consequences, the three update consequences plus dichotomy, and `threshold_witness`.
- **`propext` only:** the monotonicity counterexample and three generic list/threshold theorems.
- **`propext`, `Classical.choice`, `Quot.sound`:** the five exact-rational theorems, due to the imported rational/order proof infrastructure and `grind`-generated proof terms. Lean's official validation reference classifies these three as its standard benign axioms.[3]
- **`Lean.trustCompiler`:** absent from every named theorem. The two `#eval` lines are demonstrations, not the basis of the universal claims.

The certificate still depends on trusting the Lean parser/elaborator/kernel implementation, the imported `Std` source/object files, and the adequacy of each formal statement as a representation of the intended prose. The archive's locally observed SHA-256 is `b19b8afd6327112d45305fb71a420e60ddf0ef7d7049108b03e1451df4eda88e`; this records the bytes used but was not independently matched to a publisher-signed checksum.

## Precisely not certified

This certificate does **not** prove the full social theory, empirical truth, causal adequacy, a unique school partition, Bayesian receptivity, allocation optimality, resource redirection, gap convergence to zero, infinite marginal energy, infinite total work, continuous-time behavior, or behavior at an infinite time. It proves conditional finite/order/algebraic consequences of explicit interfaces. In particular:

- strict measured progress needs strict measure sensitivity and a proper residual reduction;
- activity is supplied by a mechanism, not inferred from adoption;
- the threshold rule is one proposed allocation representation, not a universal maximizing law;
- the rational recurrence proves positivity and strict decrease for every finite `n`, but no limit theorem.

## Artifacts

- `src/ObeliskCore.lean` — runnable certificate and all `#print axioms` checks.
- `verify.sh` — one-command version/source-gap/kernel verification.
- `logs/verify-final.txt` — exact successful output.
- `logs/compile-final.txt` — successful direct compile before the named witness addition; retained for audit history.
- `sources/lean4-latest-release.json` — official GitHub release API response used to select the binary.
- `sources/citation-ledger.json` — mechanically managed source ledger.
- `toolchain/lean-4.34.0-darwin_aarch64/` — task-local compiler and standard library.
- `sources/lean-4.34.0-darwin_aarch64.zip` — downloaded release archive.
- `TELEMETRY.json` — observed execution metadata.

## Sources

[1] https://lean-lang.org/lean4/doc/whatIsLean.html — Lean official documentation
[2] https://lean-lang.org/doc/reference/latest/Axioms — Lean Reference: Axioms
[3] https://lean-lang.org/doc/reference/latest/ValidatingProofs — Lean Reference: Validating a Lean Proof
[4] https://github.com/leanprover/lean4/releases/tag/v4.34.0 — Lean 4.34.0 official release
