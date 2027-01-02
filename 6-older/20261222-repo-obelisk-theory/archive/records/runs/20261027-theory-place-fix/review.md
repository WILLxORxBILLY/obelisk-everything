# Review: THEORY §8 place symbol, register notes, candidate lists (tracker #40)

tracker #40. Reviewer: starscream. Owner: alpha-trion. Reviewed commit: `35e9bce` on `claude/obelisk-head-handover-a8d468` (parent `f788ecf`). Change record TC-022. Date 2026-10-27.

**Verdict: pass with changes (10 findings).** The theory edits are exactly what is claimed. The THEORY.md change is one character. The six register rows gain one field each, and nothing else in them changes. Every Will quotation matches APPROVALS.jsonl and TC-020 word for word. The Lean witnesses exist, build and are axiom-clean. No note changes what its row claims. What needs changing is mostly in the account written for Will and in how complete the record says it is: Will's own candidate drawings are left out, one origin is told with more certainty than the evidence supports, the remaining "expression" wording in approved rows is not named, and one stated reason (line 28) is wrong. None of these touches a theory carrier, so none of them is a hold.

## What I reproduced

1. **Diff scope.** `git diff 35e9bce~1 35e9bce -- theory/` touches four files: THEORY.md, CLAIMS.jsonl, changes/README.md (one index row), and the new TC-022. THEORY.md: line 273 only, `place(e)` to `place(c)`. The file is still 413 lines.
   - CLAIMS.jsonl, both versions: 285 lines, all 285 parse. Six rows differ: CL-168 to CL-172 and CL-186. In each one the only difference is an added key, `tc_applied`. No key was removed, no value changed, and key order is kept. If I remove `tc_applied` and re-serialise each new row, the old line comes back byte for byte.
   - These sha256 values match RESULTS.md: THEORY `c1d9b5e4…` → `8450c6ba…`, CLAIMS `d9f4cec8…` → `65f78256…`, README `baa0efa2…` → `12107124…`, TC-022 `73f443af…`. Nothing under `theory/` changed between `0ddb202` (the stated base) and `35e9bce~1`.
2. **Authorities.** Each of these matches the `verbatim` field in committed APPROVALS.jsonl:
   - W-002 "2. approve" (`rules_on` CL-186);
   - W-017 "we're ditching the fixity of the height when measuring the departure ray.";
   - W-018 "expression shouldn't be considered a unit … it's "cells" and those are the fundamental units.";
   - W-024 "Can change";
   - W-025 "Different heights at different moments";
   - W-028 "no i don't believe so";
   - W-031 "Keep the tent as the working default; let a test on real motion decide the drawing."

   TC-020 line 101 (the R2, D3 row) reads "T27, T28 claims fail for cells under hull and shadow; T18–T21, T25, T26, T29–T32 stand as positional facts". Line 74 (D16) reads "stays as mathematics and as the witness for T29–T31". W-031's scope contains "the sector and the sweep stay in play beside it". The INTERIOR quotation in CL-168 to CL-172 matches.
3. **Lean.** `cell_tilt_bookkeeping_fails_hull` (Cells.lean:719) and `cell_residuals_oppose_single` (Cells.lean:731) exist. Their statements match the notes:
   - for T27: no tilt-sense shrink event, tilt rose, hull gap fell;
   - for T28: interior residual rose, hull gap fell, and there is neither a departure-sense growth event nor a tilt-sense shrink event.

   I ran `lake build` in `theory/proofs/lean/` on a tree identical to `35e9bce` (only #42's untracked, unimported file is extra): "Build completed successfully (8932 jobs)". `lake env lean check/CellsAxioms.lean` gives both witnesses `[propext, Classical.choice, Quot.sound]`.

   Every other declaration the notes name also exists: `two_routes`, `growth_routes`, `two_routes_window`, `residuals_oppose_needs_mixed`, `hull_domResp`, `shadow_domResp`, `reach_not_domResp`, `zero_sets_agree_*`, `totalGap_*`, `H1_iff_interior_*`.

   The one-cell coincidence also holds as stated. `drawn shadowCl {p} = cone ∪ conv({p} ∪ cone) = conv({p} ∪ cone) = drawn hull {p}`, by `drawn_shadow_eq` and `drawn = Dr (X ∪ cone)`. The record correctly marks it as not stated in Lean.
4. **§8 after the fix.** The equation now binds the term it pairs, $c$. It agrees with the prose beside it ("the cone points that no cell in the state opposes"), with TC-020's R3 reading, with CURRENT-POSITION §2a (its blanket note maps "expression" to "cell"), and with Lean's `exprInterior (C.placesAt s)`.
5. **The 21b654b practice claim.** I took the THEORY.md carrier lines of approved rows as they stood before `21b654b` (22 lines, including 284) and intersected them with the lines `21b654b` changed. The intersection is empty, so the claim is true: approved carriers were left word for word.
6. **Register check, the committed checker.** I wrote `git show 35e9bce:.github/scripts/claims_register.py` to the scratchpad. The script takes its root from its own location (`Path(__file__).parents[2]`) and has no root argument. So I loaded it with `importlib` under `python3 -I` and called `main(['check'], root=…)` three times: on a `git archive` of `35e9bce~1`, on a `git archive` of `35e9bce`, and on the worktree. All three runs give exactly the three known errors (the two `../experiments/register … missing index` errors, and "CLAIMS.jsonl is stale"), exit 1. `check` writes nothing, and `build` was never run.
   - The `-I` was necessary. The shared scratchpad holds a stray `re.py` that shadows the standard library, so a plain `python3` started in that directory fails before the checker loads. Anyone following the brief's "run from the scratchpad" literally will hit this.
7. **Commits in the item-3 account.** All exist and are ancestors of `35e9bce`: `02536b9` (initial import, 2026-10-20), `bdfa7ff` (TC-020), `a26c4e8` (W-016 to W-029), `21b654b` (carriers), `8520c7a` (TC-021, #38), `84d151e`. Two pickaxe searches give the cited answers:
   - `-S'The hull, shadow and reach rules are **candidates**'` gives `02536b9`;
   - `-S'shadow, sector, Minkowski, fin'` reaches back to `bdfa7ff`.

   RECORD-PROPOSAL lines 78, 223 and 227 read as cited. `e0fb12e` is on no branch, and it did contain THEORY.md, CLAIMS.jsonl and brief.md, as RESULTS says.
8. **Hand-derived containment (brief item 5): true.** Claim: for every finite set of cells, the straight-down cone's region lies inside the slid cone's. One-line argument: at μ = 1, `in_sweep_of`'s condition is `h_p − h_q ≥ |q_xy − p_xy|`, which is Lean's `Reach q p`, and the slab cut is harmless because `0 ≤ h_q ≤ h_p ≤ 1`. Reach images of cone points stay in the cone, because `‖q.1‖ ≤ ‖p.1‖ + (p.2 − q.2) ≤ 1 − q.2`. Both drawings contain the cone and are unions over cells. It is marked "not a computer-checked proof" in the Will text, the Sources section and "What this does not establish".

**Adversarial case.** I copied the `35e9bce` tree and replaced CL-168's statement with one that contradicts it ("The gap's two routes hold for cells under every drawing rule"), with effect "revised". The committed checker gives the same three errors. The check is blind to statement edits while the "stale" error stands, so "same three errors" is not evidence that the statements are unchanged. The row-by-row JSON comparison in item 1 is that evidence, and it passes.

On the substance of the notes: none of them changes what its row claims.
- CL-168 and CL-169 say "inapplicable to cells", which is TC-020's own wording at RULES T27 and T28.
- CL-170 to CL-172 restate TC-020's "stand as positional facts" and W-028's scope.
- CL-186 maps "expressions" to "cells" under W-018. That is the same mapping TC-020 already applied to the identical adopted text in CURRENT-POSITION §2a (line 77). The approved sentence and its carrier stay word for word.

## Findings, by severity

**F1 (medium). The account for Will leaves out the drawings that are in his own words.**
- RECORD-PROPOSAL line 78 lists, besides hull, shadow, reach and sector, "Will's cylinder (GAPS.md:106, 2026-10-11), Will's Gaussian bell (Discord 2026-10-18) and "penrosing it" (2026-10-19)".
- Line 227's net field drops all three. For the cylinder it gives a reason ("failing the zero condition"); for the bell and "penrosing it" it gives none.
- RESULTS' Sources table shortens this to "Will's cylinder…". The plain-words section says only that "neither set is in your words", and that the research session's summary dropped the straight-down cone "without saying why".

The question's stated purpose is to bring both lists "into line with your words". It should therefore also tell Will, in plain words, that his own cylinder, bell and "penrosing it" were named in that record and are on neither list. It should say that one of them was dropped with a reason and two without. Change: add this to the plain-words part and expand the ellipsis in the Sources table.

**F2 (medium). The origin of list A is told to Will with more certainty than the evidence gives.** The plain-words text says: "This list comes from the interior section you approved on 12 October … The section's text listed three". But the earliest copy of that sentence in git is the 2026-10-20 import (and the frozen `proofs/upstream/RULES.md`). The tie to the 12 October approval is the register's own attribution (CL-166's approval basis). RESULTS' Sources section itself says "I found no evidence either way for the reach before that import". The statement that the straight-down cone was "defined by the formal-proof work" (Lean's "ADDED (L07)") also sits uneasily with saying that the approved section listed it. Change: in the Will text, say "the record ties this list to the interior section you approved on 12 October; the earliest copy we have, from 20 October, names three".

**F3 (medium). The remaining "expression" wording in approved rows is not named, so the record reads as more complete than it is.** I counted 24 approved register rows whose statement still says "expression" and that carry no TC note. Among them:
- CL-199, the dual-interior formula itself, still written "for every expression e in config(σ), ⟨⟨q,place(e)⟩⟩". Its THEORY location 258–282 covers the line TC-022 fixed.
- CL-024, which is located at line 284 and reads "fixed by the expressions".
- CL-031, CL-147 and CL-149.

Some of these are covered by CURRENT-POSITION's §2a blanket note at their carriers, so nothing is wrong. But TC-022 annotates CL-186 and none of these, and gives no criterion for the choice. Change: state the criterion, for instance "rows whose only carrier is a THEORY.md line kept verbatim". List the residue, or file it as a follow-up, so that a later reader does not take "register rows carry the cell rulings" to mean every row.

**F4 (low to medium). The stated reason for leaving line 28 does not hold, and line 49 is now known to be false with no sign in THEORY.md.**
- TC-022 says line 28 "is the location of CL-002, an approved row, so it does not follow line 49's rule". But line 28's sentence ("does not infer or select the axiom from the observed expressions") is not part of CL-002's or CL-001's statement. Line 28 is a location (THEORY's paraphrase), not the carrier of words Will approved.
- Leaving it was the head's instruction, which is a legitimate reason. The record should say only that, and not imply the line is protected approved wording.
- Line 284 was rightly left: it is the word-for-word carrier of CL-186, which Will approved by name (W-002), and editing it would change words Will approved.
- Even so, line 49 ("kept in this document only where a historical ruling is quoted") is now known to be false at lines 28 and 284. Nothing in THEORY.md says so, and the CL-186 note is invisible to anyone reading THEORY.md.

Change: correct the line-28 reason in TC-022 and RESULTS, and open a tracker item for the line-49 inconsistency. Settling it may need a decision that does not change line numbers, or a question to Will about the approved sentence at 284.

**F5 (low). The committed RESULTS.md says its own files are uncommitted.** "every #40 file listed under 'Files written' is uncommitted", "after, final (working tree, uncommitted)" and "All of the above are uncommitted" were true when written and are false at `35e9bce`. Change: add one line naming `35e9bce` as the commit that carries them.

**F6 (low). Wrong line number.** TC-022 ("a blanket note at line 79") and RESULTS ("Its §2a note at line 79") cite CURRENT-POSITION's §2a reading note at line 79. It is at line 77, both at `0ddb202` and at `35e9bce`.

**F7 (low). The authority fields for CL-170 to CL-172 are incomplete.** The notes' text rests "stands for cells" on TC-020's R2 and D3 consequence row, but `authority.approvals` lists only W-028. CL-168 and CL-169 list W-017 and W-025 for the same row. Change: add W-017 and W-025, or say why W-028 alone suffices.

**F8 (low). The T29 to T31 notes leave out the cell-form Lean theorems and do not say where one is missing.** `Cells.zero_sets_agree_hull`/`_shadow`, `Cells.totalGap_hull`/`_shadow` and `Cells.H1_iff_interior_hull` state these results for cells, and they are stronger support for "stands for cells" than the `Placement` theorems the notes cite. There is no cell-form `H1_iff_interior_shadow`, so T31's shadow side for cells rests on TC-020's reading and not on a cell theorem. Say so, as the T27 and T28 notes do for the one-cell coincidence.

**F9 (low). One sentence for Will is worded too strongly.** "The proved links … never apply to the straight-down cone, and that part is proved." What is proved is `reach_not_domResp`: the straight-down cone is not dominance-respecting, so the proofs do not cover it. "Never apply" can be read as "the links are false for it", and that is not shown. By hand (not Lean-checked), zero-set agreement seems to hold for the straight-down cone except for a cell on the floor outside the cone. Change: "none of the proved links covers the straight-down cone".

**F10 (low). The derivation that the straight-down cone lies inside the slid cone skips two steps.** "Both rules are unions over cells containing the cone" skips that the reach drawing is `reachFun (X ∪ cone)`, so the reach images of cone points must be shown to stay in the cone. It also leaves implicit that the cells lie in the slab. Both are true (item 8 above). Add the line.

Also noted, not counted: the commit message cites "#40" but not the literal words "tracker #40". This follows the house style of earlier commits.

## What I did not check

- **The tracker.** I have no tracker access in this session. I relied on the brief's `tracker #40`, and I did not compare the issue body with this work.
- **The research contract.** I did not run `check_research.mjs`, and I did not check the contract's pin on THEORY.md. Its refresh belongs to ratchet.
- **pytest.** Not run, because no package file changed.
- **`check_proofs.py`.** Not rerun: no Lean file changed, and the recorded failure names only #42's untracked file. I did run `lake build` and the witness axiom report (above).
- **The text Will approved on 12 October**, which is outside git. So I cannot settle F2 either way.
- **The plain-words descriptions of the "own-distance drawing" and the "blade".** I checked the sector's against `polar.in_sector_of` only roughly, and I did not check the fin's, because it has no implementation.
- **The SIGNATURE Σ-F34 citation**, beyond a grep, and the claim-map `exterior-links` sentence.

---

## Recheck of the errata (tracker #40), commit `8bae623`

Reviewer: starscream, 2026-10-27. I rechecked only what the errata changed: the six rows' notes, the list of 24 rows and the rule stated for it, the account for Will (F1, F2, F4, F9), and the derivation (F10). The sha256 values match the coordinator's message: THEORY.md `8450c6ba…` (unchanged since `35e9bce`), CLAIMS.jsonl `29a2b6d2…`, TC-022 `b0287f90…`. The `review.md` committed in `8bae623` is byte-identical to what I wrote. Between `35e9bce` and `8bae623`, other workers' commits touched `theory/` only in RECONCILIATION-20261020.md and in two new Lean files for #42. None of the files under review was touched.

**Recheck verdict: pass with changes (3 findings).** F2, F4 to F10, and the stated rule for F3 are closed. Two of the three new findings come partly from my own wording in F1 and F3, and I say where.

### Closed, with what I did

- **The six rows.** I compared `35e9bce~1` with `8bae623` again, row by row. 285 rows, all parse. Only CL-168 to CL-172 and CL-186 differ, and each gains only the `tc_applied` key. Remove that key and re-serialise, and each original line comes back byte for byte. From `35e9bce` to `8bae623`, only the `tc_applied` objects of CL-170 to CL-172 change: `authority` is now [W-017, W-025, W-028] (closes F7), and one sentence is added to `text`. That sentence cites `Cells.zero_sets_agree_hull`/`_shadow`, `Cells.totalGap_hull`/`_shadow` and `Cells.H1_iff_interior_hull`, which all exist in Cells.lean at `8bae623`. It also says there is no cell-form `H1_iff_interior_shadow`, which is correct: the only one is the `Placement` theorem in Interior.lean:1766. That closes F8. No statement changed.
- **The 24-row list.** I recomputed it from CLAIMS.jsonl at `8bae623` and compared each table row with TC-022's table. Same 24 ids, and every row matches on CLAIMS.jsonl line, carrier, THEORY.md location and approval key. The rule is stated in both TC-022 and RESULTS: the rows #38 and #37 named, plus CL-169 and CL-186 found on the way. CL-199 is called out separately. The F3 completeness gap is closed; see R2 for one problem with the wording.
- **F2.** The Will text now says "The record ties this list to the interior section you approved on 12 October … The text of that day is not in the repository. The earliest copy we have, from 20 October, names three". It adds "Whether it was already in the text you approved, we cannot tell". Sources row A carries the attribution caveat. Closed.
- **F4.** Line 28 is now "left as it is, on the head's instruction", with no other reason given. Line 49 is said to be inaccurate at lines 28 and 284, and a separate tracker item is proposed. THEORY.md is unchanged, as the head's errata brief required. Closed. The lead still needs to open that tracker item.
- **F5 and F6.** The bookkeeping note names `35e9bce`, and line 77 is now cited. Closed, but see R3.
- **F9.** The sentence now reads "None of the proved links … covers the straight-down cone. What is proved is that it lacks the property those proofs need, not that the links fail for it." Closed.
- **F10.** The derivation now covers the reach images of cone points (`‖q.1‖ ≤ (1 − p.2) + (p.2 − q.2) = 1 − q.2`, `0 ≤ q.2 ≤ p.2 ≤ 1`) and the slab condition. It is correct and complete. Closed.
- **Register check.** I ran it myself with `python3 -I` on a `git archive 8bae623`. The `35e9bce` checker gives the three known errors. The `8bae623` checker (with #41's scoping) gives only "CLAIMS.jsonl is stale". Both match the recorded outputs. As before, the check cannot see statement edits; the row comparison above is the evidence.

### New findings

**R1 (medium). The account for Will now presents unsourced items as his own words. This repeats #38's review F2(b), and my F1 wording helped cause it.**
- The new paragraph is headed "Three drawings of your own are on neither list", and lists "your bell" and "what you called "penrosing it"".
- But #38's review (`71cd35d`, F2(b)) found that RECORD-PROPOSAL line 78 is the only source in git, and that it "does not attribute "penrosing it" to Will". It warned: "Putting it to Will in quotation marks presents it as his words". The #38 errata (`82eb724`) dropped both for that reason.
- The new text does add "We have not found your own words for either of them", but the heading and "what you called" still assert that they are his.
- The cylinder is listed under "drawings", while the same paragraph says correctly that he offered it "as a boundary for measuring the room rather than as a way of drawing".
- My F1 called these "the drawings that are in his own words" and "Will's own candidates". That was wrong for the bell and for "penrosing it", and I withdraw that wording.

Change: head the paragraph "Three items the notes attribute to you are on neither list". Describe the cylinder as the measuring boundary he proposed, with his quoted words. Write "a record from 19 October mentions something called "penrosing it"; we have not found your words for it", and treat the bell the same way, without "your" or "what you called".

**R2 (low to medium). The 24-row table says "same authority would apply" to every row, and for several rows it would not.** The table marks every row "same authority would apply", and the text says "(TC-020 with W-018: "expression" reads "cell")". For several rows that reading is wrong, because "expression" is not the unit there:
- CL-077: "Gene expression and verbal expression illustrate the intended scope of "expression"" (the ordinary sense).
- CL-024's first sentence and CL-197: "the observed aggregate expression" (the observed aggregate, not a unit).
- CL-039: "the later expression/state clarification" (a historical label).

Mechanically applying the stated reading in a later pass would make nonsense of these rows ("gene cell"). The list itself came from my F3 count, which was a regex over the word, so this problem is partly mine as well. Change: replace "same authority would apply" with "needs a per-row reading". Note that in CL-077, CL-197, CL-039 and CL-024's first sentence the word is not the unit sense, so W-018's reading may not apply there.

**R3 (low). RESULTS.md says again that its own files are uncommitted.** The new "Errata applied" section says "Applied in the worktree after `35e9bce`. Not committed.", and the bookkeeping note says "The errata of the review are applied in the worktree and are not committed". Both are false at `8bae623`. Add one line naming `8bae623`.

### Not rechecked

Everything the errata did not change, including the Lean build: no Lean file of #40 changed, and #42's new files are #42's. The tracker. Whether the bell and "penrosing it" have a source outside git (Discord or Hermes), which neither #38 nor this pass searched.
