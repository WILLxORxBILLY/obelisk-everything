# C-051 Sharpenings of the records: the loop's size, the store's test, the fold, and what a field must do to balance

```text
id: C-051
status: proved
approval: W-106
aliases: []
claim-map: []
lean: [Obelisk/RecordSharpenings.lean, Obelisk/SurfaceLoop.lean, Obelisk/CoupledMemory.lean, Obelisk/BalancedOrDriven.lean]
assumptions: [those of the records each item sharpens (C-044, C-045, C-046, C-047, C-049, C-050); the particular responses and rates named below are examples that show a dependence, not candidates for the theory]
```

Agent-written 2026-11-12 (Claude Code session `e13cf057`, tracker #165). `proved` means the statements below are Lean theorems under the stated assumptions. No law is chosen and nothing is adopted. Independently reviewed at `7799c39f` (pass with changes, findings 58 to 65 in `records/runs/20261111-formal-edition/review.md`); the corrections were rechecked and found closed at `7416e5b9`.

## Where it comes from

A research session explored every method in two texts Will pasted and derived, without Lean, about twenty-five candidate sharpenings of the records (tracker #163; pinned copy in `records/runs/20261112-record-sharpenings/input/`). This record takes nine of them and four cautions on tests, checks each as a theorist would, and proves what is true. Two statements, and the reason given for a third, were false as worded; the corrected forms are below.

## Statement

**The loop (sharpens C-044).**

1. **How large the lit state is just past the switch depends on how the response bends at zero.** For one place with round trip λ and gain γ, write ε = γλ − 1 for the distance past the switch. With the response γy/(1 + y) the lit state is exactly ε/λ: it leaves the switch as a straight line. With γy/√(1 + y²) it is exactly √(ε(2 + ε))/λ: a square root, steep at the switch. With γy/(1 + √y + y) it lies between ε²/((1 + ε)²λ) and ε²/λ: a square, flat at the switch. All three responses are in C-044's class for γ > 0. In general there are two one-sided bounds, with different constants: at any lit state the response's ratio g(y)/y has fallen below γ by exactly ε/λ at the point y = λe; so if that fall is at most C·yᵖ everywhere, then (λe)ᵖ ≥ ε/(λC), and if it is at least c·yᵖ on some range below y₀ and λe lies in that range, then (λe)ᵖ ≤ ε/(λc). Together, where both hold, the lit state grows as the (1/p)-th power of the distance past the switch. (`answer_response`, `sqResp_response`, `rootResp_response`, `answer_lit_iff`, `sqResp_lit_iff`, `sqResp_lit_sq`, `rootResp_lit_bounds`, `rootResp_lit_exists`, `lit_pow_ge`, `lit_pow_le`)
2. **A ceiling below the switch.** With the record's weighting w of the places and γλ < 1, any non-negative driven state satisfies Σ w·e ≤ γ·(Σ w·f)/(1 − γλ), strictly when some drive is positive; for one place, e ≤ γf/(1 − γλ). The ceiling is what a loop with a straight-line response would give. It is loose near the switch: a tenth of a percent below it, an exact example sits at 99/1099 of the ceiling. (`below_switch_weighted`, `below_switch_weighted_strict`, `below_switch_one`, `bound_loose_example`)
3. **The overlap round trip is a table of inner products.** For the round trip built from where places land on patches (C-044 item 7's encoding), with non-negative weights and shares at every patch, the quadratic form is never negative, and a pattern of sendings whose parts cancel at every patch never comes back. This is not true of the general round trip of C-044 items 4 to 6, which need not have this form. (`loopM_gram`, `loopM_quad_nonneg`, `loopM_cancel`, `loopM_quad_eq_zero_iff`)
4. **Uniqueness of the lit state needs coupling.** Two places that do not reach each other, each past its own switch, have three different non-zero resting patterns under the same drive. So C-044 item 5's uniqueness holds as that record states it, for patterns lit at every place with every place coupled to the rest, and not more widely. (`diag_three_states`; the existing `fixed_unique`, `state_unique`)
5. **What the memory record adds to the loop's class.** In C-049 the share a patch sends back rises with what it holds, so the round trip depends on the state. With the patch at rest, the place's effective answer has the same ratio g(y)/y at two different levels, so it is in C-044's class for no slope. The class's falling ratio is exactly what forbids a second lit state at one place. That the state-dependent share is the ingredient lying outside the class is this session's reading of those two theorems, not a theorem itself. (`memEff_rests`, `memEff_not_response`)

**The store and its memory (sharpens C-045, C-049).**

6. **A test of the store's law that needs neither the uptake constant nor the light.** Under C-045 item 1's law with steady light, two things can be read from a record: the level the patch rests at, and the rate at which it returns there after a disturbance. They satisfy (1 − rest level) × (rate of return) = loss rate, whatever the uptake constant and whatever the light (given that uptake times light plus loss is positive). This is a test of the law only where the loss rate is known independently; otherwise it is a way of measuring the loss rate. The rate of return is exact: along any run not starting at rest, the logarithm of the remaining distance falls in a straight line with that slope. (`store_identity`, `store_return_rate`, `store_test`)
7. **The memory family is a fold.** In C-049's family, with κ and λ positive, raise the place's gain γ from 1 (for gains between 0 and 1 only silence rests). Below γ* = 1 + 2√(λ/κ) the only resting state is silence. At γ* one more appears, at the positive level √(λ/κ). Above γ* there are two more, √((γ − 1)² − 4λ/κ) apart; in C-049's worked example these are the divide and the lit state, but for the family only their number and place are proved, not which holds what is near it. Silence is a resting state at every gain. So here the lit state does not grow out of silence as in item 1: it appears at finite size. (`rest_low_gain`, `fold_below`, `fold_at`, `fold_above`, `fold_threshold`, `silent_rests`)

**Expression at fixed places (sharpens C-046, C-050).**

8. **What a field must do for the law to be balanced.** Rates that depend on the field at the two ends of a link can give a law balanced against no pattern but zero: on a triangle with field values 0, 1, 2, both the rates 1 + ΦᵢΦⱼ² and the rates 1 + max(Φⱼ − Φᵢ, 0) do. The second depends on the field only through its difference, so "acting through the difference" is not what balances the collecting law. What does is a ratio between the two directions: rates of the form G(Φⱼ − Φᵢ) on symmetric links are balanced against e^{βΦ} whenever G(d) = G(−d)·e^{βd}. C-046 item 4, that the field's gradient is the settled gradient, rests on that ratio, which C-046's assumption line does not impose. (`endsRate_balanced_eq_zero`, `diffRate1_balanced_eq_zero`, `ratio_balanced`, `diffRate_balanced`)
9. **Balance is symmetry of the one-step table.** For every step size other than zero, a law is balanced against a pattern exactly when the table of what one step carries between each pair of places, with each place filled to that pattern, is symmetric. (`balanced_iff_table_symm`, `table_zero_symm`)

**What the outside can learn (sharpens C-047).**

10. **More than one moment can fix what one moment cannot.** One reading of the sum of two inside parts cannot tell (1, 0) from (0, 1). If one part is known to double each step, a second reading does. In general, readings at several moments under a known linear law of change determine the inside exactly when only the zero inside reads zero at every moment; for an inside that does not change, more moments add nothing. No record supplies such a law; the statement applies once one is declared. (`one_moment_not_enough`, `two_moments_determine`, `stack_determines_iff`, `stack_static`)

## Cautions on tests in the earlier records

- **Co-movement between directions (C-044 item 8's test).** Two places with no link that both follow a shared, varying outside supply move together perfectly. So coupling observed between directions is evidence about the inside only after shared outside supply is controlled. Elementary; two cases are now in Lean (C-055 item 11, *added 2026-11-12, C-055*).
- **Reading a self-sustained state from a steady record (C-044 items 4 to 6).** A lit state with no drive at all, fitted with a straight-line loop that sees only the local slope, is read as driven from outside (for the whole class, at one place: as driven, or at most as exactly at the switch, never as above it; C-055 item 10, *added 2026-11-12, C-055*): in an exact example the fit infers an outside rate of 1/2 where there is none. Telling the two apart needs the outside input to change. (`lit_looks_driven`)
- **Recovering the inside (C-047).** Without choosing a profile nothing can be said about how reading errors grow. In an exact two-point example a reading error of δ moves the recovered inside by a whole unit, however small δ is. Elementary; not in Lean.

## Corrections this record makes

1. The input says: "The collecting law uses the difference of the field between the two ends, so its loops cancel." As a reason that is false (item 8).
2. The input says the loop records' class "cannot by itself produce a sudden jump, frustration or hysteresis". Read as saying the class has no second lit state, that is true only as C-044 item 5 states it (item 4). Whether there is a jump or dependence on history cannot be said from C-044 at all, which has no law of change.
3. Balance as symmetry of the one-step table fails at step size zero, where every table is symmetric (item 9).

## Proof status and limits

- Lean: `theory/proofs/lean/Obelisk/RecordSharpenings.lean`, outside the core build, no gaps, only the three standard axioms (rebuilt by this session); `check/RecordSharpeningsAxioms.lean`. Results, exact small cases and build receipt: `records/runs/20261112-record-sharpenings/RESULTS.md`.
- Item 1 is for one place. The many-place form, along the leading pattern, is not proved.
- Item 2's sharper place-by-place ceiling is not proved.
- Item 7 counts and places the resting states. Which of them hold what is near them is proved only for C-049's one example, not for the family; "slows before it goes out" is proved nowhere.
- Item 8 does not prove the ratio condition necessary.
- Not checked from the input: its remaining candidates (the textbook magnet with the tanh response, slowing near the switch, the steepest-descent form, signatures, rank statements, continuous insides).
- The responses, rates and constants are examples. None is proposed as the theory's.
- *Added 2026-11-13 (agent-written; alpha-trion for the head session `b7231f99`, tracker #211, workstream P5):* the module `RecordSharpenings` is in the build root since 2026-11-13, as one the trunk (C-080) uses (tracker #211, workstream P4; `theory/proofs/lean/Obelisk.lean`), so "outside the core build" above is overtaken for it; being in the root adopts nothing. Nothing proved here changes.

## Known law

Item 1's dependence of size on the response's shape at zero is the standard account of how a state grows out of a switch point; item 7 is the standard fold. Item 2 is the bound a straight-line self-exciting loop gives. Item 8's ratio condition is detailed balance written for rates that depend on a field (Kolmogorov 1936 for the criterion, read for C-046). Item 10 is the standard condition for recovering a state from readings over time. None of these attributions rests on a source opened for this record; the research session's sweeps, read through summaries, are in the pinned input.
