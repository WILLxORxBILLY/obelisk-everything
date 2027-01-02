# Review: `Obelisk/InteriorDynamics.lean` (Lean module, outside the build root)

Reviewer: Starscream (Sonnet 5.5), 2026-11-10. No tracker issue (brief says this line of work does not use the tracker). Agent-written.
Version reviewed: working tree on top of `ce12dcf`; the module and the run folder are **untracked**, nothing committed. File: `theory/proofs/lean/Obelisk/InteriorDynamics.lean` (621 lines), `check/InteriorDynamicsAxioms.lean`, `lean-RESULTS.md`, source `DELIBERATION.md` §4. The standing rule to review only committed versions could not be met; the brief asked for this review of the working tree anyway.

## Verdict: pass with changes

Nothing blocks. The Lean is sound and the build is real. The problems are wording: several results are true by definition and are headed as findings, and two docstrings claim more than the Lean predicate encodes.

## What I reproduced

- `lake build Obelisk.InteriorDynamics`: success, 8962 jobs (no download).
- `lake env lean check/InteriorDynamicsAxioms.lean`: 82 lines printed. 73 on `[propext, Classical.choice, Quot.sound]`, the rest on subsets (`[propext]`, `[propext, Quot.sound]`, `[Classical.choice]`, none). No `sorryAx`, no new axiom. This matches the account.
- `grep` for `sorry|admit|native_decide|^axiom` in the module: only two hits, both docstring words ("axiom"/"axioms" in prose at lines 68 and 93), no code.
- No use of `Interior.pair`, `fromA`, `pairKernel`, `pairGen`, `resultant` in code (hits are only the header's disclaimer). No weakening of existing statements (the module is new and edits nothing).
- Coverage gap in the axiom file: `region_reading_fails'` (primed) is the one theorem not listed in `check/InteriorDynamicsAxioms.lean`. It builds and rests on `region_reading_fails`, so low risk, but the report's "82 printed" does not cover it. I did not print its axioms separately.
- Ledger quotes check out: `dec-20261110-field-determined-by-innards` and `dec-20261110-door-open-interior-exterior-feedback` contain the quoted words; line 15 and the "same for every A" sentence are in `theory/CURRENT-POSITION.md` (lines 15 and 67); W-091 exists.

## Findings

### Blocking
None.

### Should fix

**S1. The line-15 result is a dilemma, not a derivation, and the other horn is not disclosed.** `region_reading_fails` is true by definition: a constant function is not injective. Its content is the pairing of two sentences of approved text. But line 15's own next sentence says "varying the edges of the local domain space" while holding A constant would invalidate the application. That sentence ties the edges (the region) to A. So the two readings are: (a) "interior space" carries more than the region (the module's reading), or (b) line 15 and "the same for every A" are in tension and one needs revising. The module and `lean-RESULTS.md` take (a) as the only consequence ("must carry something besides the region"). The header should say that (a) is conditional on both sentences standing as written and that (b) is not excluded. Related: W-088 ("the cylinder is to be considered an invariant ... this is the model") means the "region" may now be the cylinder, not `cone`; the theorem is generic in `g` so it survives, but the docstring should not pin it to `cone`.

**S2. `content_reading_iff` is a restatement.** `Line15 (fun a => (cone, content a)) ↔ Injective content` just strips the constant first component. It does not show that "contents" is the right reading, only that if the reading is region-plus-X then X must separate axioms. The docstring says "can satisfy it", which is fair; the RESULTS bullet reads as support for a contents reading. Say "tautological given the encoding".

**S3. `one_direction_allows_motion` is an existence witness with no tie to any dynamics.** It is a function `Bool → ℕ → Set Point × ℕ`; it does not involve `Coupled`, innards or any update. It shows only that the one-direction reading of line 15 does not by itself forbid change over time under a fixed axiom. Honest in the docstring; the RESULTS summary should say it is a logical-consistency witness. (The encoding of "A changes" as `a ≠ b` among axioms, with time handled by the extra index, is fair to line 15, and the witness is stronger than needed: it separates axioms across all pairs of moments, not only the same moment. Not rigged.)

**S4. `memoryless_no_dormancy` and `dormancy_needs_memory` are true by definition and headed as a finding.** `Memoryless` says the next state ignores the present state; the response is one step after the trigger; so it cannot depend on the quiet length. The proof is three lines. `A_untouched` is labelled "near-definitional"; these should be too. Also `Memoryless` is wider than DELIBERATION §4 item 4 (which fixes the inside and asks about the places only); the Lean version covers the whole joint state, which is fine but is a change from the source statement.

**S5. The three dormancy witnesses are one scalar toy, not connected to the cone's interior.** `hiddenStep` lives on `ℝ × ℝ`, not on `Coupled` or `Innards`. `stored_charge`, `recovery` and `fading_memory` are computations of the constructed laws (`h + 1/50`, `(1+s)/2`, `m/2`); the Lean verifies the arithmetic, and that is all. They are non-vacuous (strictly monotone and bounded or unbounded as claimed, and `witnesses_carry_state` follows), and the docstrings say "toy numbers, not data" and that where the hidden part lives is not encoded. But then the headline "dormant pressure in the inside" is not what is proved: no statement links any of them to an `Innards` update. Also "opposite" in RESULTS overstates charge against recovery: both increase with quiet; they differ by unbounded against capped. DELIBERATION D2 and D5 have no witness (lock-in in §8 stands in for D2 only loosely).

**S6. `Accretes` does not encode "what the outside expresses is written into the inside".** It only says weights never drop and places are kept. `upd = id` (the door shut) and any update that ignores the state satisfy it. No accreting example that reads the state is given, so non-vacuity beyond the trivial case is not shown. The hypothesis line in the docstring should say the Lean predicate is the "stays" half only. `accretion_*_monotone` are then straightforward sums (the check of `Kern ≥ 0` is correct; the sign of weights does not matter, which is a nice point and right).

**S7. `decay_not_ratchet` is a sharpness witness for a hypothesis, not a finding.** `¬ Accretes decaySys.upd` is true by looking at one weight falling. It does show that the hypothesis of `accretion_total_monotone` cannot be dropped, which is all it should be called. I checked the arithmetic (weight 1 to 1/2 + 1/10 = 3/5): correct.

**S8. `A_untouched` / `cone_untouched`: "no slot through which an update could reach A" is not accurate as worded.** `Inn` is a free type, so a user can put A inside `Inn` and the update can then change it; the theorem says nothing about that. It holds because `stepWithA` keeps A outside the state by construction. Adversarial case that passes: `Inn := Ax × X` with an update that overwrites the first component; `A_untouched` still typechecks and is still true of the separate carried A. Say that it is a modelling convention (A is not part of the updatable state), not a result. `cone_untouched` follows from the `q_mem` field of `Innards`, i.e. the type forbids facts leaving the cone; that also restricts interior dynamics (no fact may drift out of the cone), which is an assumption, not a finding, and the docstring does not say so.

**S9. `WeakLoop` docstring states the hypothesis as "disturbances ... die out", but the Lean predicate is a stronger, metric-dependent sufficient condition.** One-step contraction in the sup metric implies disturbances die out; the converse fails (a round trip below 1 with one leg above 1, which the RESULTS limit admits). The limit is disclosed in `lean-RESULTS.md` but not in the Lean docstring. Move it there, and call `WeakLoop` a sufficient condition for the hypothesis. Also the abstract theorems have no instance on `Innards ι`: the only instance is the scalar `scalarLoop` (one weight, memoryless response), so non-vacuity is shown for the scalar case only. The Banach theorems themselves (settled, unique, converges, `k^n` return) are correct uses of Mathlib; I checked the closed form (w = 5b/(5-4a), state 4b/(5-4a)): a w-fixed-point solves w = a·(4/5)w + b. Good.

### Notes

- `doorShut_*`: correct and non-vacuous (`doorOpen_field_moves` gives a system that is not door-shut, with field 4/5 then 0). `DoorShut` is stated for the update with no mention of A; the docstring's "while A is fixed" is the reading, not part of the predicate. Fine, but the same is true of all systems in this module (A is never in the state), so "door shut under fixed A" and "door shut" are the same predicate here.
- `doorOpen_field_moves` at moment 1 is 0 because the initial state is 0, an arbitrary start; "the field moves" is shown only for that start. Labelled witness; fine.
- `lock_in`: arithmetic checked (fixed points ±1 for push in [-1,1]; low stops being fixed for push above 1, high for push below -1). It proves two fixed points and thresholds; "history decides" and "jumps" are prose, not proved. The toy differs from the tanh one in DELIBERATION (clip instead of tanh); both labelled toys.
- All new definitions carry "ADDED candidate encoding, adopts nothing", hypothesis (or "none: a tool only") and test, as the inclusion bar requires. `k45` and `quietThen`/`responseAfter` say "tool only". No tie to activation; no definition updates A. "Dormant pressure/excitement" wording is neutral. No `distance` term used as theory. Header quotes are marked as statements, not rulings.
- The Will statements are quoted correctly and not stretched. One wording check: RESULTS item 1 says "Will's (quoted ...) ... line 15"; line 15 is approved text, not a statement by him in this session; the header is correct on that.
- Skipped items: item 7 (minimal revision local) reason is acceptable but not forced: the lemma could be stated with "conflict" as an abstract predicate parameter (as generators are parameters elsewhere), as a tool. Skipping is defensible under the inclusion bar. Item 11 (surface coupling factors): the reason (the conclusion restates the hypothesis; the informative form needs probability) is correct. The reproduce.sh omission is explained by the brief.

## What I did not check

- The 58/85 declaration counts and the build-log and file hashes in RESULTS (I confirmed the build and axiom output, not the hashes).
- That the dependencies (`TwoPartState`, `ConeField`, their imports, untracked) are themselves sound; I reused them as given. Their `oneWay_innards`, `kernelGen`, `falloffGen` statements were not re-reviewed.
- Prior-art claims in DELIBERATION (Scheffer, Kuran, etc.); not read.
- `printAxioms` for `region_reading_fails'` individually (see above).
- Whether `Obelisk.lean` or `reproduce.sh` should be updated; out of scope.

## Status

REVIEW: pass with changes (9 findings, 0 blocking), `/Users/will/Developer/obelisk/records/runs/20261111-interior-dynamics/review.md`


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `InteriorDynamics.lean` over `ce12dcf`. The fixes are only in `lean-RESULTS.md`, section "Corrections after review (head …; agent wording; no proof changed)", and in register R-16, first committed in `6dc5ee22`. The Lean docstrings were not changed: the finding text I asked to see in the Lean is absent at b7a8733e. The only change to the Lean side is that the axiom file now lists `region_reading_fails'` (line 78).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| S1. Line 15 is a dilemma | **partly closed** | Closed in `lean-RESULTS.md` correction 1 and in register R-16 ("Added after the InteriorDynamics review …"). Not in the Lean: the `region_reading_fails` docstring (lines 66–70) still says "What this shows: "interior space" in line 15 must carry something besides the region." Fix: "What this shows, if line 15 and "the same for every A" both stand as written: "interior space" must carry something besides the region. The other reading, that the two sentences are in tension (register R-16), is not excluded." |
| S2. `content_reading_iff` restates | closed | Correction 2. The Lean docstring's "can satisfy it" was already fair. |
| S3. Existence witness only | closed | Correction 2. |
| S4. Memoryless results by definition | **not closed in the Lean** (low) | Correction 3 says it in RESULTS. The docstrings of `memoryless_no_dormancy` (lines 341–342) and `dormancy_needs_memory` still head them as findings. Fix: add to both "Near-definitional: `Memoryless` says the next state ignores the present one", as `A_untouched` already is. |
| S5. Dormancy witnesses are scalar toys | closed | Correction 4. Residual: `lean-RESULTS.md` line 64 ("predict opposite things") stands unchanged next to it. |
| S6. `Accretes` encodes only "stays" | **not closed in the Lean** (low) | Correction 5 says it. The `Accretes` docstring (lines 500–504) still gives the hypothesis as "what the outside expresses is written into the inside and stays". Fix: add "The predicate encodes only the "stays" half: weights never fall (`upd = id` satisfies it); no accreting example that reads the state is given." |
| S7. `decay_not_ratchet` is a sharpness witness | **not closed** | It is not in the corrections list, and the docstring (lines 543–544) still heads it as a finding. Fix, in the docstring and as an eighth correction in `lean-RESULTS.md`: "A sharpness witness: it shows that the hypothesis of `accretion_total_monotone` cannot be dropped; it is not a finding about the inside." |
| S8. A untouched by construction | **not closed in the Lean** (low) | Correction 6 says it. The `A_untouched` docstring (lines 569–571) still says "`ConeField.Coupled` has no slot through which an update could reach A", which the review showed is not accurate. Fix: replace it with "`stepWithA` keeps A outside the updatable state by construction; this is a modelling convention, not a result (an A placed inside `Inn` could be changed by an update)". In `cone_untouched` (lines 582–584), add "that the type `Innards` keeps every fact in the cone is an assumption on interior dynamics". |
| S9. `WeakLoop` is a sufficient condition | **not closed in the Lean** (low) | Correction 7 says it. The `WeakLoop` docstring (lines 203–208) still states the hypothesis as "disturbances … die out". Fix: add "The predicate is a sufficient condition for that hypothesis (one-step contraction in the sup metric); the converse fails; the only instance is the scalar `scalarLoop`." |
| Axiom-file gap (`region_reading_fails'`) | closed | `check/InteriorDynamicsAxioms.lean` line 78. The RESULTS line "checked separately by the head below" has nothing below it, which is bookkeeping only. |

All six open items are comment-only edits to one file, `theory/proofs/lean/Obelisk/InteriorDynamics.lean`, which is in the area another agent is editing. S7 also needs one line in `lean-RESULTS.md`.

RECHECK: 6 open
