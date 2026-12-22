# Downstream review: TC-036 carriers, Lean notes, register notes, contract block

Reviewer: Starscream (independent; did not write the work). Date 2026-11-10. No tracker issue (the owner's rules for this line of work do not use the tracker). Review is of the **uncommitted working tree on top of `ce12dcf`**, which also carries TC-032 to TC-035 edits; the instructions' "review a committed version" could not be met, and the brief did not ask for one. Nothing was committed or downloaded; nothing was written except this file (temporary copies went to the scratchpad).

## Verdict: pass with changes

No blocking finding. Five should-fix items, mostly one place where the R6 flag is thinner in the file than in the report.

## What I did

- Read both result accounts, W-091 in `theory/APPROVALS.jsonl` and the ledger row `dec-20261110-measures-from-a-kept-no-meaning`.
- Carrier edits: read the TC-036 additions in 13 files (RULES, THEORY, CONNECTED-RESEARCH, PROOFS, SYNTAX, LEAN.md, STATUS, TRACE, SIGNATURE, ONTOLOGY.md/json, current.md, CURRENT-POSITION-superseded, CLAIM-MAP/claim-map.json), and diff-counted removed vs added lines in 12.
- Lean notes: read the notes in 11 files (Interior, Cells, CellRules, ConeField, ContentLink, SlideLaw, WeekFacts, Wedges, Boundary, DepartureMeasures; plus the 8 out-of-root files that carry no note, checked for any use of the pairing).
- Re-ran the comment-only checker against `HEAD` for the 24 tracked root files: 85 hunks, 0 failing. Fed it one deliberately bad input (a renamed `lemma` in a copy of `Boundary.lean`): it failed as it should. I did not run `lake build` (the head did; no Lean code token changed per the checker).
- Register: parsed all 285 rows against `HEAD`; checked the 50 TC-036 entries (see 4). Re-ran `node check_research.mjs` (rc 0), `claims_register.py check --statements` (FAIL, 64 differences: 0 statement, 0 status, 0 approval, 22 gone, 0 returned, 14 added, 28 refused, the same breakdown as before) and `--citations` (PASS).
- Checked the `tc036Refresh` block hashes and chain.

## Findings

### Should fix

1. **R6 is changed in the file by implication, not just flagged (point 6).** The report (`LEAN-NOTES-RESULTS.md` finding 5) says correctly that whether his newer word retires R6 "is his to say". But the clauses written into `CellRules.lean` do not say that. At the header (line 45) the clause reads "measures along lines from A, distance from A included, are now kept as quantities only, with no meaning ... attached" next to the unchanged "motion along a ray from A is measured change (R6 ...)". A reader of the Lean file sees R6 and its apparent withdrawal side by side, with no statement that the conflict is unresolved. Suggest adding to both clauses: "whether this retires R6 is Will's to say; R6 is recorded as his earlier ruling, not changed here."
2. **R6 appears at two more places with no clause.** `CellRules.lean` ~line 911 ("Will's ruling that such motion is measured change (R6) therefore excludes every direction-only drawing rule") and ~line 1673 ("The sector rule registers motion along a ray from A (R6)"). The report says "two places"; there are four. The file's top note does say text below that calls things ruled or theory "records the status before 2026-11-10", which covers them in general, but line 911 is stated in the present tense as a consequence of a ruling that is now under question.
3. **The flag lives only in the results file.** `grep R6` finds it in `LEAN-NOTES-RESULTS.md` only, not in `STATUS.md`, the ledger, or an open question for Will. The report says it is "for the lead"; make sure it reaches Will's list rather than staying in a run folder. Same for `pairGen` in `ConeField` (also in the report only).
4. **Lean notes cite TC-036 but not the history file.** Check (1) as written asked for "TC-036 and the history file". The Lean notes cite W-091 and `theory/changes/TC-036-angle-test-from-a-out.md`; the history file is reachable from TC-036, but is not named in the Lean notes I read. Carriers do name it. Minor.
5. **Register rows still read as live.** The 50 TC-036 entries are notes only; the rows' status stays "approved" and their statements current, and the carrier line numbers for the INTERIOR rows (CL-029 to CL-034, CL-199) still point into CURRENT-POSITION lines that TC-036 moved to history. The report acknowledges this ("not retired or re-keyed"); it is a deliberate choice, but until the head retires the rows, the register says "approved" about text the theory no longer contains. `claims_register.py check --statements` already fails (64) so it will not catch it.

### Notes

- Partial quotation of the measures words: `DepartureMeasures.lean` quotes "leave them in the repo? just don't say that they mean anything or that they impose any constraints?" (starts mid-sentence, no ellipsis); `claim-map.json` marks the cut with `[...]`. Both are verbatim substrings of the ledger quote; full text appears in RULES, THEORY, TRACE, SYNTAX/LEAN.md and `current.md`. Acceptable.
- `DepartureMeasures.lean` carries the note without "TC-036" in the text (it cites the ledger id); 33 files grep as "TC-036" against the 35 reported, consistent with that and one other.
- The Lean removals (66 deleted lines in the diff vs `HEAD`) are all docstring closers or lines re-wrapped to append "No longer theory (W-091 ...)", or TC-034's removal of the W-016 quotation in `Cells.lean` / `CellRules.lean` (not TC-036). I checked that the opening text of each re-wrapped docstring still exists (W1, W3, W9, W14, W17, candidate-rule facts); I did not diff every one of the 66.
- THEORY.md heading is "8. The interior accounted for by cells" while the contract block keys the frozen heading "... by expressions"; that is the established mapping (TC-020 precedent), not an error.
- The 8 out-of-root files with no note (`CylinderModel`, `InsideInfluence`, `OutsideComplexity`, `ReachInSweep`, `StaleFactspace`, `PersuasionCoupling`, `SignalNoise`, `RightAngleLaw`) neither import `Interior` nor use `pair`, `Opp`, `exprInterior`, `irv`, `iotaE`, `Cdir` or `fromA`; leaving them unmarked is right.

## Checks against the brief

1. **History, not theory; points to TC-036; nothing current deleted: pass.** Every sampled carrier note names TC-036 and W-091, says "archived/history, not theory" and, for the Markdown files, points to `theory/history/CURRENT-POSITION-superseded.md`. Net removed lines in carriers are small (RULES -5/+8, SIGNATURE -8/+12, ONTOLOGY.md -8/+10 and so on); the sampled removals are the same sentences re-added with an archive label or a changed Basis cell (SIGNATURE Σ-F29 to Σ-P15; mermaid labels in ONTOLOGY.md). Lean: comment-only per the checker (reproduced); docstring wording kept, notes appended.
2. **No meaning or constraint attached to measures from A: pass.** Grepping the added text for "measured change", "means that", "constraint" finds only "no constraint" wording and, in `CellRules`, the R6 sentences discussed above (finding 1 and 2). `CURRENT-POSITION` line 81 ("Measure height and horizontal distance in one unit.") and line 102 (45° meaning open) are as the notes say. `Σ-F29 fromA` is described as "kept as a quantity only".
3. **Quotes verbatim, agent wording labelled: pass.** W-091 text matches the approvals row and ledger character for character in all 50 register entries and every file sampled; the measures quote matches the ledger. Agent wording is labelled "agent-written, session 62d1a55c" in every sampled note; the clicks are recorded as clicks with button labels in `CURRENT-POSITION-superseded.md`. `current.md` labelling line was amended to cover the new paragraph.
4. **CLAIMS.jsonl: pass for the TC-036 edits.** 285 rows before and after; 70 differ from `HEAD`, 50 of them carry TC-036 entries. For those 50, after stripping the TC-036 `tc_note`/`tc_applied` addenda, `statement`, `status`, `key`, the approval key (`INTERIOR`) and `source_keys`/`locations` are equal to `HEAD`. Rows CL-029 to CL-034 and CL-199 differ from `HEAD` in `approval.carrier.line` and `carriers` only, by +2 lines; that shift is from the CURRENT-POSITION edits of the earlier TCs, not from the carriers step (the carriers account says it did not edit `CURRENT-POSITION.md`), but I could not prove this from a clean pre-carriers snapshot (the saved diff was not usable). Every TC-036 entry quotes W-091 exactly, ends "Statement, status, approval and key are unchanged", and is labelled agent-written. The other 20 differing rows are TC-032 to TC-035, outside this review.
5. **`tc036Refresh`: pass.** Whole-file `theorySha256.successor` = `0608c253...05a09` equals the sha256 of `theory/THEORY.md` now; `predecessor` `bad3949b...` equals the earlier block's successor (chain intact, lines 346 and 375). Section keys are the frozen headings ("8. The interior accounted for by expressions", "11. Results, hypotheses, and open questions"); math token count 164 equal before and after; `check_research.mjs` rc 0. It says "hashes only, adopts nothing". I did not independently recompute the two section digests (the checker does, and passes).
6. **R6: accurately left as his to decide in the report, not in the file** (findings 1 and 2). The statement of R6 is unchanged; nothing retires it. But the dated clause is phrased as if the quantity-only ruling applies "now" to distance from A without saying the conflict with R6 is open.

## Not checked

- `lake build` and axiom reports (relied on the head's build; I re-verified only comment-only status with the same script and a bad-input test). The script's `strip` could mishandle odd comment syntax (e.g. `--` inside strings); I did not audit it beyond the one adversarial case.
- Every one of the 97 hunks, and 27 of the 35 notes beyond the ones named; the remaining carrier files beyond the 13 sampled (e.g. `theory/decisions.md` is correctly untouched per the report, but I did not check it needs a W-091 row).
- A clean pre-carriers CLAIMS snapshot (finding 4 relies on the report plus the +2 shift being CURRENT-POSITION's).
- The `tc036Refresh` section digests by recomputation; `research/history/decisions.jsonl` rows beyond the measures row; `STATUS.md` wording beyond the "decided for you" item; `theory/changes/TC-036` text itself.
- Whether archived text is correctly identified as "the angle test" (a judgment of Will's meaning; the settlements are the head's).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The TC-036 carriers, the Lean notes and the register notes, on the uncommitted working tree over `ce12dcf`. The fixes are in the Lean notes, first committed in `6dc5ee22`, and in the seal notes of `de2e8b1a` (MUST-DO item 17, tracker #132).

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. R6 retired by implication in `CellRules.lean` | closed | The header clause (around line 78) now reads "is open and is Will's, reconciliation register R-17; nothing here retires or keeps it". The seal note at lines 21–32 adds that R-17 was closed as moot (ledger `dec-20261110-line-from-a-not-a-question`). It also says that "is measured change" is an agent's paraphrase of W-021. |
| 2. Two more R6 places | closed | The docstrings of `cdirMonotone_not_strictly_radial` (around line 956) and `sector_gap_towardA_lt` (around line 1731) carry the same two clauses. |
| 3. The flag lives only in the results file | closed, by another route | R6 went to the reconciliation register as R-17 and was closed as moot on his statement. `pairGen` is carried in `ConeField.lean`'s W-091 note and in the seal's `PROVED-SUMMARY.md`. W-091 is itself the decision, so nothing is owed to him on it. |
| 4. Lean notes do not name the history file | **not closed** (low) | The W-091 notes in `Interior`, `Cells`, `CellRules`, `ConeField`, `ContentLink`, `SlideLaw`, `WeekFacts`, `Wedges` and `Boundary` (`theory/proofs/lean/Obelisk/`) still do not name `theory/history/CURRENT-POSITION-superseded.md`: 0 grep hits in each. Fix: add "history: `theory/history/CURRENT-POSITION-superseded.md`" to each W-091 note, or have the owner record that the link through `theory/changes/TC-036` is enough and close this as won't-fix. |
| 5. Register rows read as live | closed | CL-029 to CL-034 and CL-199 have status `retired` in `theory/CLAIMS.jsonl`. |

RECHECK: 1 open
