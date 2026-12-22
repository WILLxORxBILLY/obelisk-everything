# Brief: the research findings' candidate sharpenings of the records, checked and proved (tracker #165)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Owner: alpha-trion (Lean and results). Reviewer: starscream. Under Will's typed direction to advance the theory formally (ledger `dec-20261111-advance-the-theory-formally`). Nothing here is adopted.

## Question

The nested research session's findings on the methods in Will's two pasted texts (tracker #163) hold, in section 2, about twenty-five candidate sharpenings of the conjecture records C-040 to C-047, and in section 3 four cautions on tests in those records. By their own note all are derivations awaiting the theorist; the two reviews applied to them were not rechecked. Which are true as stated, which need correcting, and which can be proved in Lean now?

## Inputs (pinned copies; corrected after review, corrections not rechecked)

- `input/structure-FINDINGS.md`, sections 2 and 3 (and "In short" 5).
- `input/structure-review-A.md`, `input/structure-review-B.md`: the reviewers' exact examples.
- The Lean modules at commit `41de7929`: `SurfaceLoop`, `SurfaceBook`, `InteriorStore`, `CoupledMemory`, `DriftDiffusion`, `DriftDiffusionConvergence`, `BalancedOrDriven`, `FieldReadings`, and the records `theory/conjectures/C-040` to `C-050`.

## Statements to settle (prove, or disprove and correct). Cheapest test first: exact arithmetic on a small case before any general proof.

**The loop (C-044).**
1. *Size just above the switch.* For one place with round trip λ and gain γ: with a response that bends at second order at zero (take g(y) = γ·y/(1 + y)), the lit state is exactly (γλ − 1)/λ, linear in the distance past the switch; with one that is straight to second order and bends at third (take g(y) = γ·y/√(1 + y²)), it is √(γ²λ² − 1)/λ, a square root. Check both are in the record's class (zero at zero, slope γ, never decreasing, bounded, g(y)/y strictly decreasing) and prove the two closed forms and their growth laws. If a general one-place statement in terms of the response's behaviour at zero is within reach, add it; if a response in the class gives another power (the reviewer's example), give it.
2. *An upper limit below the switch.* From the class's own property that g(y) ≤ γ·y, a driven state below the switch is at most the linear response: for one place e ≤ γ·f/(1 − γλ); for many places the weighted form with the record's weighting w (w·T ≤ λ·w). State the many-place form that is actually true and prove it. Show by an exact example that the bound is not tight near the switch.
3. *The round trip as encoded is a table of inner products.* Read `SurfaceLoop`'s own symmetric encoding (`loopM` and what it is built from). If the round trip is Bᵀ·D·B for a non-negative D, prove its quadratic form is never negative, and that a difference between sendings that cancels at every patch never comes back. Say exactly which encoding this holds for.
4. *No second lit state.* Confirm from `fixed_unique` (or prove what is missing) that in the record's class, with its hypotheses, there are never two different positive states for the same drive, so the class by itself has no jump between lit states and no dependence on history. State precisely which of C-049's ingredients lies outside C-044's class (compare the place's answer law in `CoupledMemory` with the class).

**The store and the memory example (C-045, C-049).**
5. *A test that does not need the uptake constant.* Under dρ/dt = κI(1 − ρ) − λρ with steady I: (1 − ρ*)·(κI + λ) = λ, where κI + λ is the rate of return to rest. Prove it from `plain_closed_form` or its lemmas, with the meaning of "rate of return" made precise.
6. *The memory example is a fold.* In C-049's general family (rests as roots of κe² − κ(γ − 1)e + λ = 0, `general_rest_iff`), as the gain is raised the lit state and the divide appear together at a positive level, while the silent state is a rest at every gain. Prove the exact threshold and that the two new rests coincide there and separate above it.

**Expression at fixed places (C-046, C-050).**
7. *A field can make a law that is not balanced.* C-046's stated assumption is rates that may depend on a field read at the two ends. Give an explicit three-place law whose rates are a function of the field at the two ends, not of its difference, with non-negative rates on a connected set, that is balanced against no positive pattern (use `BalancedOrDriven`'s tools). Prove that when the dependence is through the difference in the collecting form the law is balanced (already `driftRate_balanced`; cite it). So item 4's result depends on the difference form: state that precisely.
8. *Balance as symmetry of the one-step table.* For the discrete step, a law is balanced against a positive pattern π exactly when the one-step table weighted by π is symmetric. Prove the true form (state which table, which weighting, and any condition on τ).

**What the outside can learn (C-047).**
9. *More than one moment.* An explicit example: an inside of two parts read at one place, where one moment's reading does not determine the inside (two different insides, same reading), and readings at two moments under a known linear law of change do. Then the general statement that is true: if the stacked reading map is injective the inside is determined. Keep it to what is simple and exact.

**The four cautions on tests (section 3).** For each, say true / corrected, with the smallest exact example (Lean only where cheap): (a) co-movement between directions under a shared varying outside supply with no interaction; (b) a saturated self-sustaining state looks driven from outside to a fit that sees only the local slope; (c) the settled current (already C-050; just confirm the wording); (d) instability of recovery under noise for C-047 (say what can and cannot be stated without choosing a profile).

**Anything false as stated in the input:** say so, with the counterexample.

## Rules

- One new module `theory/proofs/lean/Obelisk/RecordSharpenings.lean` (or two if imports force it: say why), outside the core build, header "ADDED candidate encoding, adopts nothing", importing existing modules and changing none. An axiom report `theory/proofs/lean/check/RecordSharpeningsAxioms.lean` in the form of `check/BalancedOrDrivenAxioms.lean`.
- No `sorry`, no new axioms; only `propext`, `Classical.choice`, `Quot.sound`. Build with `cd theory/proofs/lean && lake build Obelisk.RecordSharpenings`. Never run `lake exe cache get` or anything else that downloads; never set `OBELISK_FETCH_CACHE`.
- Do not edit `check_proofs.py`, `claim-map.json`, `reproduce.sh`, any conjecture record, the approved text or the tracker; the session does that. Commit nothing.
- Nothing is read as, or measures, activation. No meaning is proposed for any held item. No law is chosen: the two responses in statement 1 are examples that show a dependence, not candidates for the theory's response.
- If the whole list is too much for one run, do statements 1, 2, 5, 6, 7 first, and list the rest as not done.

## Deliverable

`records/runs/20261112-record-sharpenings/RESULTS.md`: per statement, true / corrected / not proved / not done, theorem names, every hypothesis; for each caution its exact example; a build receipt; what was not done. End with one status line.
