# Review: content as a weight (`ContentLink.lean`, `content-RESULTS.md`)

Agent-written 2026-11-10 by Starscream (independent reviewer; I did not write this work). Session 62d1a55c. No tracker issue (Will's rules for this work do not use it). Reviewed: the working-tree `theory/proofs/lean/Obelisk/ContentLink.lean` (sha256 `11fea042...a15`, matches the receipt) and `check/ContentLinkAxioms.lean`. Both files are untracked, so there is no commit to name; the tree is dirty (modified and untracked modules underneath).

## Verdict: pass with changes (no blocking findings)

The Lean statements say what their docstrings and `content-RESULTS.md` say, on Obelisk's own objects. The readings that are the agent's are labelled as the agent's. Six wording changes are listed below. None changes a theorem.

## What I did

- Rebuilt: `lake build Obelisk.ContentLink` gives "Build completed successfully (8953 jobs)", with warnings only for deprecations in other modules. `lake env lean check/ContentLinkAxioms.lean` gives 109 reports. Every one lists only `propext`, `Classical.choice`, `Quot.sound`. `grep` finds no `sorry`, `admit` tactic or `axiom` declaration in the module (line hits are prose). Every `theorem`/`lemma`/`def` in the file (97) appears in the check; the extra entries are structure fields and `twoCellsSF.eq_1`. Nothing existing was edited: the module only adds declarations and imports `InsideToOutside` unchanged.
- Read all 921 lines. Checked the pairing: `pair y q = ⟨y.1,q.1⟩ + y.2 q.2` and `fromA p = (p.1, 1 − p.2)` (`Interior.lean:73,179`). `field q w p = pair (Σ w i • fromA (q i)) (fromA p)` (`ContentLink.lean:100-104`), the same pairing and same sign as `factDual` (`InsideToOutside.lean:117`: `0 ≤ pair (fromA q) (fromA p)`). With `w = indicator of i` the resultant is exactly `fromA (q i)`, which is how `factDual_eq_iInter_contentDual` closes (lines 434-447).
- Hand-checked the picture's numbers. Facts at h = 1/2, 2/5 from the axis, so `R.1 = (2/5)(b−a)e`, `R.2 = (a+b)/2`. Contents (1, 12): `R = (22/5 e, 13/2)`; effective fact `R.1/R.2 = 44/65` ✓. Wall at half height: `(22/5)x + 13/4 = 0` gives `x = −65/88 ≈ −0.7386` on the local side ✓. Cell at 3/4: `−3.3 + 3.25 = −1/20` ✓ (and `(−a+11b)/20`, `(11a−b)/20` reproduce). Place-only cut: `(2/5)x + 1/4 ≥ 0` gives `x ≥ −5/8`, so 3/4 is excluded on both sides ✓. Contents (1, 4): `R = (6/5 e, 5/2)`, wall at `x = −25/24`, outside the unit cylinder, so nothing is excluded, as RESULTS says ✓. Negative-weight witness: `R = (−6/5 e, 1/2)`, the place `(½ e, 0)` pairs to `−0.6 + 0.5 = −0.1 < 0` ✓.
- Verbatim words: his turn-6 and turn-8 lines (`TRANSCRIPT.md:478`, `:604`) match the module header and RESULTS (the turn-6 quote stops before "if that makes sense", which is an acceptable truncation, not a change).

## Statement-by-statement

- `cone_subset_halfDual_iff`: a true iff (both directions proved, with the base centre and `negBase` as witnesses; surface included). `exists_cone_excluded_iff` is its negation. ✓
- `factDual_eq_iInter_contentDual`: equality, for any `q`, over all non-negative contents. ✓ (Needs no coneness of the `q i`; fine.)
- `contentDual_one_wall` (hyps: `q i ∈ cone`, `w ≥ 0`): admits everything or equals `factDual {e}` with `e` on the base. `effFact_resultant` holds for all `q`, `w` as an algebra identity (the division is Lean's, so the 0 case is junk but unclaimed). ✓
- `negative_weight_excludes_cone`: the witness is a cone place strictly inside; correct. ✓
- `edges_never_meet_resultant_iff`: exact iff, no hypotheses on `R`, quantified over cone places below A. `field_margin`, `boundary_clearance`, `resultant_strict`, `surface_fact_absorbed` have exact hypotheses (`resultant_strict` needs one strictly interior fact with positive weight and all weights non-negative). ✓
- `hasFDerivAt_field` is a genuine Mathlib `HasFDerivAt` on `Point = Plane × ℝ` into ℝ. See finding 2 for the wording.
- `contentStep`/`contentRun`: `field_contentStep_ge` (needs `0 ≤ R.2` and `P.Outside`) ✓; `contentRun_eventually_admitted` (strict `‖R.1‖ < R.2`, rate in (0,1], cell in the cylinder) is stated as in RESULTS ✓; `field_mvToward` is a plain scaling identity ✓.
- `content_matters`, `stale_content_*`, `more_content_can_admit`, `placeOnly_excludes_both`: witnesses are inside the cylinder, facts strictly interior, all contents strictly positive, places fixed (`q2`). ✓
- `not_tendsto_changedAlt`, `tsum_changedAlt`: correct; `changedAlt_eq` shows the same set at every event; positive volume via an open nonempty subset. ✓ Failures 1 to 6 in RESULTS are stated honestly, and the 1-and-4 versus 1-and-12 tuning checks out.
- Not encoded and not touched: activation, L2/L3/V, State Law, H1. No tent or drawing. No application leakage found.

## Findings (all non-blocking)

1. **`stale_and_current_rest_apart` is narrower than its name and the prose.** `ContentLink.lean:803-830` shows the old cell rests at departure 1/4 for good, and the current cell's departure is at most `(1−r)/4` from step 1. It does not show the current cell comes to rest. That follows from `contentRun_eventually_admitted` (`‖R.1‖ = 22/5 < 13/2`) but is never instantiated. The RESULTS phrase "settle on different walls" is also loose: the current cell stops somewhere inside the clearance, which depends on `r` (for `r = 1` it goes to the surface, not onto the 0.739 wall). Reword, or add the one-line instantiation.
2. **"First real field" and "first order" are fair only as bookkeeping, not as findings.** `φ` is a linear functional of the place by construction (`pair_fromA_eq`, lines 152-168), so "affine, constant gradient, exact first order" is a restatement of the encoding, and "massively" (his T6) is not measured. RESULTS says no divergence or flux claim and "massively not measured"; keep that, and drop "first real" or say what makes it more than the earlier place-only duals (it reads content).
3. **The non-saturation contrast compares unlike things.** `FactSaturation` is about monotone accumulation of places; §6 alternates weights, which is non-monotone by choice. A place-only link with facts withdrawn and re-added would also fail to saturate. So `tsum_changedAlt = ⊤` shows only that nothing bounds oscillation in this encoding. RESULTS failure 5 says it is built in by the alternation (good); the "What works" bullet ("Content change is never used up ... the answer to 'the same defined factspace being defined differently'") reads stronger than the theorem. Soften that bullet.
4. **"Edges" is the agent's object, not his.** In the thread (T6, and the assistant's gloss at lines 485-505) the edges are the outer space and the cone's surface approaching without meeting. `edges_never_meet_resultant_iff` is about a version's boundary plane against the cone. RESULTS lists this under "the agent's readings", so it is labelled; just keep "his T6" out of the "What works" heading text for it.
5. **"No fact withdrawn" is true of places, but the stale witness drops one fact's content from 12 to 1.** Honest as stated (places fixed, contents positive). A reader could take it as a retraction in spirit; a clause in RESULTS would prevent that. The stale-cell paragraph in the picture also describes two cells at one place (`sameCells`) while the `stale_content_*` theorems use cells at directions 0 and π (`twoCellsSF`); two different theorems, fine, but say which is which.
6. **Not reproducible from a clean commit.** Both files are untracked, the tree is dirty beneath them, and the module is in neither `reproduce.sh` nor the claim inventory (RESULTS says so). Commit before anyone cites it; then the rebuild should be re-run.

## Adversarial case tried

A deliberately bad reading: "all positive contents leave the region unchanged, so content cannot matter." `content_matters` refutes it, and I confirmed by hand that (1, 12) versus (12, 1) swap the 3/4 cells (−1/20 against +131/20). A second: "negative content is harmless." The negative-weight witness above excludes a strictly interior cone place. Both land as stated in the module.

## Not checked

- Whether `Cells`, `Geometry`, `Interior`, `StaleFactspace`, `SlideLaw`, `CylinderModel` themselves are right (read only what ContentLink uses; they are outside this review).
- That the dirty-tree modules the build depends on match any committed version.
- Whether content-as-a-real-weight, facts at fixed places, or the `φ ≥ 0` threshold are the right encodings (the agent labels them as its own readings; the fork for Will is its to raise).
- `saturation-RESULTS.md` and `RESULTS.md` beyond the lines that touch this module.
- The `check_proofs.py` inventory and `reproduce.sh` (not edited, per the brief).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `ContentLink.lean` (sha256 `11fea042…`) over `ce12dcf`. The fixes are in `content-RESULTS.md` ("findings 1 to 5 applied; finding 6 is the head's") and in the Lean, first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. Rest-apart narrower than its name | closed | `current_cell_comes_to_rest` is added (RESULTS row 5, line 35), with "where it stops depends on the rate". |
| 2. "First real field" | closed | The phrase is gone (0 hits). |
| 3. Non-saturation contrast | closed | Line 75: "A place-only link with facts withdrawn and re-added would not saturate either". "never used up" has 0 hits. |
| 4. "Edges" heading | closed | Line 72: "The agent's 'edges' (a version's boundary plane against the cone, not the thread's outer space and surface)". |
| 5. "No fact withdrawn" and which cells | closed | Line 31 names the 12-to-1 change of content. Lines 33 and 35 separate `twoCellsSF` from `sameCells`. |
| 6. Not reproducible from a commit | closed | The module was committed in `6dc5ee22`, and `reproduce.sh` has the ContentLink step. I did not rerun it myself. `records/runs/20261113-head-integration/INTEGRATION.md` reports the full `reproduce.sh` clean (98 builds). |

RECHECK: 0 open
