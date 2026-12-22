# Readiness on three next steps

Agent-written 2026-11-13 (UTC) by the head session `b7231f99`, tracker #205, #206, #207. Readiness only: nothing here is adopted, chosen, run or promoted. Brief: `brief.md`.

## (a) The open rechecks (tracker #205): ready

**C-077's corrections.** starscream's review of `8f9b9596` (`records/runs/20261111-formal-edition/review.md`, "Review of 8f9b9596 (tracker #202)") passed the Lean on every count and asked for ten prose corrections: 230 to 233 changes, 234 to 239 notes. All ten were applied in `04cf1716`, the same commit that filed the review. That commit touched eight files: the C-077 record (24 lines), C-076 (2), the panel brief (4), the formal statement (2), the arrival-share `RESULTS.md` (2), STATUS (4), the claim map (4) and the review itself. None of those files has changed on `main` since `04cf1716`. The C-077 record still says its corrections "have not been rechecked". No Lean changed, so no rebuild is needed.

What the recheck is: `git diff 8f9b9596 04cf1716` on those seven non-review files, read against the ten findings, with a RECHECK section appended to the review. When it closes, three lines change from "not rechecked" to "rechecked": the C-077 header, its STATUS bullet and its panel-brief row.

**The margin record's five items.** The last recheck on file (`records/runs/20261112-margin-bridge/review.md`, "Recheck of 18534fae") left five items open, none blocking: N3 (two parts: a missing check-once caveat in `RESULTS.md` line 93; the `SOURCES.md` header note on the Automatica 2016 threshold); N4 (three parts, all in `RESULTS.md`: the Shoval "read in full" wording, the Proposition 2 claim, the 7,678 letters); and three new items, A1 (a STATUS line claiming a closure the recheck did not confirm), A2 (γ = 3.2 lost its κ) and A3 (an incomplete "not opened" list). `59257abe` changes exactly the three files those items are in (`RESULTS.md`, `RESULTS-2.md`, `SOURCES.md`; about twenty changed lines) and says it closes all five. Nothing has touched the run folder or `MarginFacts.lean` since. The recheck is `git diff 18534fae 59257abe` on those three files.

**Who and how big.** starscream wrote neither set of fixes (C-077's were applied under the session `e13cf057`, tracker #202; the margin record's by the session `58aa4fb9`, tracker #196), so it can recheck both, in one read-only pass. Both are prose-only and small. Anything left open goes back to its writer and is rechecked again. Their issues (#202, #196) are closed with their merges; this recheck is filed under #205.

## (b) The second exploration's hand-off (tracker #206): ready, one statement picked

Read: `records/runs/20261112-noninvertible-explorations/HANDOFF.md` at the branch tip `da7178eb` (the version with the sources addendum; an earlier version, `9e0ea980`, lacks it), with `git show` only. Assessed read-only by alpha-trion, with the head's own check of the pick below.

**The pick: N2, "a lit patch rests".** In plain words: on the cone with a hardening surface, light a few cells. Start them at 9 and everything else at 0, and one round of the surface map pushes every cell up. Start them at 9.3 and everything else at 0.01, and it pushes every cell down. Because the map keeps order, a resting state is caught between the two starts. Its lit cells stay high and the rest stay low, so it is not level. This is a resting state of the whole cone that is not the same at every height, on every lattice of 88 cells or more, with up to one cell in 88 lit.

As a statement: with κ′ = 1, λ = 120/7, γ = 480/11 and the scale 1/n, so that `kEff n sc κ` = 1, take W = `coneSys n (1/2) sc (famPatch κ λ) (answer γ)`. For n and m with 1 ≤ m and 88m ≤ n, and any set S of m cells, let L be 9 on S and 0 elsewhere and U be 93/10 on S and 1/100 elsewhere. Then there is a place pattern e with `W.sendMap e = e` and `liftB (answer γ) L ≤ e ≤ liftB (answer γ) U`, its patch numbers B satisfy surf B = B and L ≤ B ≤ U, and e is not constant.

**What it needs.** Only `Obelisk.ConeFolds` (C-068), which already provides the surface map, the lift, `fam_surf`, monotonicity and nonnegativity of the family's reply, and the greatest-fixed-point lemma of the box. No published theorem is assumed. Proof: bound the corner sums, then four rational inequalities. About 150 to 250 lines, 10 to 15 declarations. Main risk is mechanical: splitting sums over S, and `norm_num` on nested fractions. The hand-off's check (`patch_exists_check.py`) used exact fractions for f = 1/88 down to 10⁻⁶. It covered every f only "by inspection"; the Lean bound argument would close that.

**Head's check, before relying on it.** I recomputed the corners in exact fractions from main's definitions (`fam_surf`, `famBack`, `plainRest`, `answer`) for the two-level profile. At f = 1/88, 1/1000 and 10⁻⁶, the low corner goes to about (9.12, 0.0024), (9.11, 0.00002) and (9.106, 0.00000000002); the high corner to about (9.204, 0.0099), (9.190, 0.0031) and (9.189, 0.0027). In every case the low corner moves up and the high corner moves down. This agrees with alpha-trion's figures.

**What N2 would not establish.** That the state lasts, which concerns runs, not rest. That it is exactly two-level. Anything about runs.

**A wording point.** "On any number of cells" holds only with the scale tied to n (κ′ = sc·n·κ = 1). At C-068's own scale of 1/4 the constants change with n, and the hand-off does not say so. *Corrected 2026-11-13 (agent-written; review finding 242, tracker #209):* the hand-off states N2 for κ′ = 1, and κ′ is sc·n·κ, so the condition is in its hypotheses; what it does not say is that holding κ′ at 1 on every lattice ties the scale to the number of cells and leaves C-068's own scale.

**Runner-up: P3** (unseen rates as sums of two one-walker rates). It is exact, and Mathlib's `Matrix.charpoly_mul_comm_of_le` does the main step. It lost because it is known mathematics, it needs new matrix plumbing (main's laws are flow functions, not matrices), and it adds no new fact about the cone.

**The rest, in one line each (alpha-trion's verdicts).**
- P1 is ready but trivial and known.
- P2 is false as worded at n = 2 and needs n ≥ 3.
- P4 is costly in its rank part.
- P5's identities are ready, but "every rate is a sum" and "the slowest is twice" need diagonalization, so they are not ready as worded.
- P6 is pure algebra with heavy indexing.
- N1 is ready for the surface map. Its clause about the full flow names no check.
- N3 needs the general derivative and rests on N4.
- N4 needs a fixed-point index, which Mathlib does not have. It would assume Dold and Amann.
- N5 is small, with no check script.
- N6 needs Dancer and Hess's Theorem 4 as an unproved assumption.

**Sources.** The pick uses none of the four sources the addendum names. Of the claims that do use them: the held Hirsch and Smith extract gives Cor 5.12 only as "a third fixed point", without "unstable, strictly between". That stronger wording rests on Dancer and Hess alone. Dancer and Hess has no extract file of its own: its reading is recorded only inside a notes file, and an earlier note there says it could not be read. None of these was checked at the source here. Each would have to be before N4 to N6 were relied on.

Promotion to a record, and any Lean, waits on Will's word.

## (c) A test that could tell C-077 from the store-only laws (tracker #207): designable now, not runnable

Assessed read-only by quintus-prime at `main` `d6b238ae`. Nothing was run, and nothing was taken from the held boundary-cone package (which is synthetic and opened no data).

**What separates the two sides, as proved.**
- *Rests cannot separate them.* No store-only share takes in the same positive amount at rest at two rates (`storeOnly_two_rates_rest`, `storeOnly_equal_intake_zero`), and a capacity does (`capacity_flat`). But C-076's late-closing stores come as close to flat as one likes (`rise_arbitrarily_small`, `takenIn_band_diff`), and finite data cannot tell "exactly flat" from "nearly flat".
- *The step can.* A share that hears only the store is continuous at a step in the arrival rate if the store's path is (`storeOnly_share_continuousAt`). A share that hears the rate jumps exactly when its two values at the current store differ (`stepShare_continuousAt_iff`). The capacity member's jump is fixed by the readings before the step: (1 − r⁻)(1 − I/I′), about 0.47 for r⁻ = 0.3 and a tripled rate.
- But a thin C-076 ramp crosses its climb almost at once, so one step can be imitated. In a probe in the draft's review (P6, not Lean), a climb of width 0.01 reached the capacity member's post-step share within 0.001 time units.
- *Kinds.* At a fixed mix, the pooled share obeys a store-only law (`kindRate_eq_storeRate`), so pooled counts at a fixed mix cannot see kinds. Kinds show only when two kinds at one store, at one moment, are sent back in different shares.

**The one test.** One patch with arrivals set from outside, in two declared kinds at a fixed proportion. Step the rate up several times (N steps), each from a starting store separated from the others by more than the store can move in two reading intervals. The separation must be shown without using the share law, because rests cannot certify it. At each step read J, the share sent back just after minus just before, and per interval read G, the difference between the two kinds' shares.
- *Why several steps defeat the thin ramp.* A share that never falls and stays between none and all can rise by at most 1 in total across store windows that do not overlap. So if the summed lower bounds of the jumps exceed 1 plus a fixed margin, no store-only law of C-045's or C-076's kind fits. That holds even for a store-only share with a jump of its own in the store. I checked the bound by hand; it is elementary, but it is not in Lean and should be proved before anyone relies on it. A share that can fall (one that softens) is covered only with an agreed bound on how much it can move.
- *Baselines.* Persistence (no change at the step); a first-order model with no direct term, fitted with the plain law and C-076's ramp family among its members. Fits are reported but decide nothing, since no fit can exclude a thin ramp.
- *Decision rule, thresholds fixed before any data.*
  - Σ LCB(J) > 1 + m counts for a share that hears the rate.
  - Every UCB(|J|) < δ counts against rate effects of size δ or more.
  - LCB(|G|) > γ counts for kinds; UCB(|G|) < γ counts against them at that size.
  - Everything else is undecided: jumps that sum to 1 + m or less; a failed repeat of the first start; a pre-step share below its floor; a measurement lag not resolved within the reading interval.
- *First, a synthetic score table* with known answers. A thin ramp stepped from N starts must fail the rule; the capacity member must pass; a change of mix must fail J; kinds at a fixed mix must fail J and pass G.

**An asymmetry to keep in view.** The arrival-hearing encodings contain the store-only laws as special cases. So no outcome counts against them as encodings, only against the capacity member or against effects above a size fixed in advance.

**Confounds and how the design meets them.**
- Proposal A's β: the counted share stays continuous at the step, so it does not fake a jump. But it spoils the use of kept arrivals to certify the starting stores; those are bounded instead by arrivals plus an agreed leak bound.
- The kept amount's own jump right after a step is the store-only signature, not noise.
- Measurement lag: calibrated on a reference that sends everything back.
- Readings pooled over a changing mix or over several patches jump even under store-only, so they are excluded.
- Where places answer what is sent back (a loop), the step is not set from outside and the test does not apply.

**What must be agreed with Will before anything runs.** The system, and the mapping from it to place, arrival, store, sent back and kind; no record names one. An independent handle on the store. Whether the share is read in arrivals or in carried amounts: that is his held question, and the design only declares what it measures. The data, which would have to be a new controlled experiment, since no record on file has separated starting stores. Scale, budget and who runs it. The frozen thresholds. Whether the bound above is proved in Lean first. And that no outcome adopts anything.

**The rain-plot record cannot serve.** Its starting stores were neither measured nor separated. Its readings are coarse. Its outflow lag is uncharacterised. It has already been analysed with rules fitted to its layout. Its mapping is in no record. At most it can guide planning on noise and lag, labelled exploratory.

**Head's checks.** All eleven theorems named here exist on `main` in `ArrivalShare.lean` or `StoreRestRise.lean`; the 0.47 figure recomputes; the total-rise bound holds by telescoping, for a share that never falls, over windows that do not overlap.
