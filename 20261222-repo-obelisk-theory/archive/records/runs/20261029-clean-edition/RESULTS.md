# tracker #106: TC-029, the clean edition of theory/CURRENT-POSITION.md (results)

```text
owner: alpha-trion    reviewer: starscream    lead: Obelisk head    date: 2026-10-29
worktree: .claude/worktrees/obelisk-head-handover-a8d468, branch claude/obelisk-head-handover-a8d468, HEAD 1b25041 throughout
authority: W-067 (Will, 2026-10-29, button "Yes, both"); the three added statements: W-038, W-050, W-052
change record: theory/changes/TC-029-clean-edition.md (status applied)
nothing committed; no tracker write; THEORY.md, RULES.md, APPROVALS.jsonl, CLAIMS.jsonl, every Lean file and the package
untouched; claims_register.py build never run; nothing installed
python3 3.9.6 (-I) for the register checks and this folder's scripts; ~/.venvs/obelisk python for pytest; node with
OBELISK_NODE_MODULES and the loader hook records/runs/20261027-checker-scope/resolve_external_modules.mjs (SETUP.md §5)
```

## In plain words

`theory/CURRENT-POSITION.md` now says, at each place, only what holds today. Every sentence a later ruling superseded, and every dated note, is moved byte for byte to `theory/history/CURRENT-POSITION-superseded.md`. Each history entry gives the old line number, the date, the ruling and Will's words. Six repeated sentences are removed (the first copy kept). Two broken links are named and marked "(file not in this repository)". Three sentences are added, each stating a ruling Will already gave (W-038, W-050, W-052) in its binding's words.

No shape, region, gap, reading or proved statement changes.

**Geometric check of the one place a picture could move (line 61).** A cell at height 0.3, 0.9 from the axis, is 0.2 beyond the surface. Next moment it is at height 0.5, 0.6 from the axis, a quarter-turn round, 0.1 beyond the surface. Both drawings were allowed from 2026-10-22, when the height and direction of a cell stopped being fixed. Before, the carrier's line 61 still said content "fixes the ray (height and direction) at every moment", and only a note two lines up withdrew it. After, line 61 says only that height and direction may differ between moments, with departure measured at the current height. The set of allowed drawings is the same before and after.

## Counts

From `check_no_new_content.py` (`outputs/10-no-new-content.txt`). A sentence is what the shared splitter in `sentences.py` cuts. Ruling tags such as "[S49]" are not counted as sentences.

| | count |
|---|---|
| old file sentences | 381 (372 distinct) |
| new file sentences | 335 (334 distinct) |
| new sentences kept word for word | 300 (290 on their own line, 10 moved to another line: the note sentences that now stand alone elsewhere, e.g. Will's words from old line 59 now on line 61) |
| new sentences rewritten (listed in `manifest.json`, each with its sources and ruling) | 28 |
| new sentences from link fixes | 2 |
| new statements of rulings | 3 statements, 5 sentences (W-038: 1; W-050: 2; W-052: 2) |
| old sentences in the new file word for word | 308 |
| old sentences moved to the history file only | 73 |
| old lines changed or removed | 31: 5, 7, 23, 25, 27, 31, 35, 37, 49, 59, 61, 69, 77, 95, 96, 97, 98, 100, 102, 108, 110, 120, 122, 140, 146, 150, 154, 245, 247, 271, 275 |
| duplicate lines removed | 6: 140 (of 33), 146 (of 118), 150 (of 19), 154 (of 120), 245 (of 152), 247 (of 122); the last two are the same words apart from a list marker or trailing tag. Inventory A named the first four. |
| lines | 285 → 293. Lines 1 to 270 keep their numbers (removed text leaves an empty line). Old 271 becomes 271-279; old 272-285 become 280-293 |
| words | 5,559 → 4,784; old line 271 was 565 words, its longest successor paragraph is 203 |

## The edition, by kind

The before and after of every changed sentence is in `WILL-TABLE.md` (for Will) and in `manifest.json` (for the check). The old lines are in the history file. The rules are in TC-029, "The edition":
- A dated note's current sentences stand alone; its framing and its "when" sentences move to history.
- A superseded sentence moves to history whole.
- "expression" becomes "cell" only where the line's own note gave the cell version (lines 27, 49, 61, 102).
- A line whose note was only an aside returns to its approved words (59, 110, 120, 122).
- Duplicates: the first copy is kept.
- Lines 1 to 270 are line-neutral.

## Files touched

| file | sha256 before (1b25041) | sha256 after | how |
|---|---|---|---|
| theory/CURRENT-POSITION.md | 27eb5bfe3e2312f51277e3c731a936bbc8eda64c22d03790f4248b107fdd9452 | the owner's draft 569a5f68…; as committed at 1e1f32f (after the head removed a gloss at line 140) a3b35e0ff9c7c5e45ba590a3efb91612361b089e4ce33187ef0a15e89dbd7a1f; after the review fixes cbce8c750938df3e7f99a5aabc4d21feba48c371bc7374e35f2322a1e1f9d5e5 | `apply_clean_edition.py` |
| theory/history/CURRENT-POSITION-superseded.md | (new) | 91c66b980e61527d6874cc5e5c8c52aa1923565a654d27d3ca77f9f7016ed549 (as committed at 1e1f32f); after the review fixes 5022001fe99e758a72e9473cfb58b84f075aeb7853e74eac430a570a8a9f13d5 | `apply_clean_edition.py` |
| theory/changes/TC-029-clean-edition.md | (new) | `outputs/36-file-sha256-before-after.txt` | by hand |
| .github/scripts/research_contract.current-edition.json | ce401ea0791e8d97ec1b5e63360335bf573a69a90f9561d55646a3bb9f5c271f | 27712690c16aad820bb69f234a19c8d2286390b2a847317300807fa49e1797c8 | `apply_contract_refresh.py` |

`apply_clean_edition.py` refuses any input other than the committed carrier (sha256 `27eb5bfe…`) and asserts every replaced text. Run on the committed file, it reproduces the edition byte for byte. The full diff, with the two new files, is `application.patch`.

## The no-new-content check

`check_no_new_content.py` (read-only, with `sentences.py` and `manifest.json`). It passes when all of the following hold:
1. Every new sentence is one of four things:
   - an old sentence word for word;
   - a listed rewrite of named old sentences under a cited ruling, where every word the rewrite adds already occurs in the source lines, the cited rulings' APPROVALS rows or the change records they bind;
   - one of the three new statements, whose words are in its ruling's row (or the old text);
   - one of the two link fixes.
2. Every new ruling tag names keys from the old text, or W-038, W-050, W-052.
3. Every old sentence is in the new file, or its whole old line is in the history entry for that line.
4. Every changed old line has a history entry whose code block is the old line byte for byte, with a date and Will's verbatim words as APPROVALS.jsonl has them.
5. Each removed duplicate's kept copy is in the new file.

**Result: PASS** (`outputs/10-no-new-content.txt`). Three planted faults on scratch copies each FAIL (`outputs/11-no-new-content-planted-faults.txt`): a new sentence, a deleted sentence, and a shortened history copy.

The words each rewrite adds are listed in the output. The additions that are not markup or ruling keys:
- "cells" / "cell's" (lines 27, 49), from each line's own note;
- "of the earlier definition" (35);
- "adoption's statements" (100);
- "they" (273);
- "are for" (98);
- "on this" (35);
- "(its window)" in the W-038 statement, from the old text and W-038's evidence ("consecutive windows");
- line 5's description of the history file, from W-067's binding;
- "file not in this repository", from the brief.

## Register (claims_register.py, read-only; build never run)

| check | before (1b25041) | after, worktree as left | after, with the index row and `register_fix_candidate.py` (scratch copy) |
|---|---|---|---|
| `check --statements` | exit 1, FAIL: 59 differences (0 statement, 0 status, 1 approval, 21 gone, 9 added, 28 refused), differences sha256 619261b7… (`outputs/00`) | **exit 2, INCOMPLETE**: "TC-029 missing from index" and "W-017 / W-018 / W-019 rules on unknown or retired id 'CL-022' / 'CL-005' / 'CL-038'" (`outputs/20`) | exit 1, FAIL: **57 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 28 refused)**, differences sha256 2c9deca1…, committed map c22b8420…, rebuild map 63653029… (`outputs/32`) |
| `check --citations` | PASS (`outputs/05`) | PASS (`outputs/22`) | PASS |
| `check` (plain) | exit 1, "stale" only (`outputs/04`) | exit 1: the index row, the three ruling errors, "stale" (`outputs/21`) | exit 1, "stale" only |

**Why INCOMPLETE.** The builder keys each carrier row by a hash of its text. Three rows carry Will's 22 October words as their statement through a `rules_on` revision: CL-005 (W-018, line 23), CL-022 (W-017, line 61) and CL-038 (W-019, line 108). Their keys hash the superseded sentences. The clean edition puts the current sentences on those lines, including Will's words, so the keys match nothing and the three rulings point at ids a rebuild would retire. This is the TC-028 situation, for three rows instead of four.

**Candidate, not applied: `register_fix_candidate.py`.** It sets the `key` field of CL-005, CL-022 and CL-038 to the hash of the block now on their line. The hash is computed with the builder's own `cp_bound_blocks` and `match_key`; the script asserts the line's opening words and that each row's ruling is a `revise` on it.

| row | key before | key after |
|---|---|---|
| CL-005 | 52a85ae7fd2ccd7a | 6db2e02104ce6731 |
| CL-022 | 6f27c6e974600b03 | d0ce47c1ce32f152 |
| CL-038 | e6e62a86a4384d39 | f170192646815a9d |

**No row's statement, status or approval changes.** The candidate edits only the three `key` fields, and the builder is not edited. With it, the statement check shows 0 statement, 0 status and 1 approval difference, the same CL-206 one as before. The register file sha256 changes, 78381bdc… → 3d7386ab2f81d1e9adc3b2b82df1f027688a5f91ea1e076eae6a382224213151, because of the three keys.

**How 59 becomes 57** (with the candidate):

*Gone, 21 → 18.* CL-021 (line 59), CL-039 (line 110) and CL-203 (the trace paragraph, line 271) match their carrier text again, because the notes beside them moved out. No row newly goes.

*Added, 9 → 10.* CL-210 is minted at line 31. That line lost only its dated aside, so it no longer carries a marker. Its text is CL-193's S54 sentence with "cells" for "expressions", the reading TC-023 recorded on CL-193. CL-193 stays "gone", as before. The candidate does not re-key CL-193, because its statement would then differ from the rebuild's. That alternative, "statement differs" in place of "gone + added", is for the head.

*Refused, 28 → 28,* but a different set of lines.
- No longer refused: lines 31, 59, 110, 120, 122 and 271.
- Still refused: 25, 27, 35, 37, 49, 69, 77, 91, 100, 102, and old 275 (now 283).
- Newly refused: 98, 140, 273, 275, 277 and 279.

The newly refused lines are current sentences that name a ruling inline or in a tag. The guard reads any W- key as a dated-note marker, and the brief asks that tags stay so traceability stays inline. The ten RULES.md lines and the claim-map row are unchanged.

**The pins this needs, also a candidate: `pins_candidate.py`.** It re-pins the snapshot in `test_claims_register.py` and `check_all.py`:
- the register sha256, both map hashes, 57 differences and their hash, and KNOWN_ENTRIES (read from a `check --statements` output);
- the test file's map of refused CURRENT-POSITION lines, now 16 paired + 3 hand-retired + 1 note-only + 7 new statements = 27, the same total;
- one precondition in `test_marker_free_text_keeping_hand_retired_words_is_refused`: line 25 no longer starts with CL-006's words.

**One change is more than a pin.** Three tests assert that no CL row is minted (`test_scratch_rebuild_refuses_the_noted_lines`, `test_planted_dated_note_on_a_clean_line_is_refused` and `test_reviewers_planted_notes_are_refused`). With the clean edition, CL-210 is minted at line 31, and the candidate makes them expect exactly that row. That is the head's call.

**Tested together on a scratch copy** (1b25041 + this edition + the index row + both candidates): the check-script suite gives **21 failed / 114 passed, the identical 21** (`outputs/33`).

## Pins applied in the worktree

- **Research contract, `checkedDocuments`:** 119 → **121**; sha256 b76c1301… → **21239f43ca452ced566d5f250f8f5afa3ff77f782dee8e2c33a9d811ab395f49**; theory 92 → 94; atCommit 1b25041; note extended. The value is check_research.mjs's own `pinnedDocuments` on a scratch git copy of 1b25041 with the three files committed (`outputs/30-document-pin.txt`).
  - CURRENT-POSITION.md is in `program_scope.json` "excluded", so its edits change no research pin.
  - THEORY.md is untouched, so no theory refresh block is added. `test_research.mjs`'s `refreshBlocks` list therefore needs no change.
- **Not applied in the worktree:** the register snapshot in `test_claims_register.py` and `check_all.py`. Without the register candidate the check is INCOMPLETE, so there is no complete snapshot to pin. `KNOWN_REGISTER_SHA256` stays 78381bdc… because CLAIMS.jsonl is untouched.

## Checks

| check | before (1b25041) | after, worktree as left | after, committed scratch copy with index row and candidates |
|---|---|---|---|
| no-new-content check | n/a | PASS (`outputs/10`); planted faults FAIL (`outputs/11`) | n/a |
| check-script suite (`PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider`) | **21 failed, 114 passed**, 76 subtests passed (`outputs/01`) | **41 failed, 98 passed**, 72 subtests passed (`outputs/23`): the same 21, plus 16 register tests (`outputs/24-new-failures.txt`), plus 4 subtest failures. None of the 21 went away. | **21 failed, 114 passed**, 76 subtests passed, the identical 21 (`outputs/33`) |
| research checker CLI | FAIL, the 9 baseline errors (8 run-folder "Unclosed inline math", the step2 DECISIONS link); pinned 119 (`outputs/03`) | the same 9 errors; pinned 119, because the two new files are untracked until the head commits them (`outputs/25`) | the same 9 errors; pinned 121 / 21239f43…, equal to the new pin; the history file and TC-029 render and link-check cleanly (`outputs/34`) |
| `node --test test_research.mjs` | 15/16, the CLI test failing on the 9 errors (`outputs/02`) | 15/16, the same failure (`outputs/26`) | 15/16, the same failure (`outputs/35`) |
| Lean, `python -m pytest package/tests`, `check_all.py` | not run | not run: no Lean or package file changed; check_all's register lane would report the INCOMPLETE state above | not run |

**Every difference in the worktree suite.**
- **16 tests fail:** `StatementCheckRepositoryTests` (4) and `StatementCheckFixtureTests` (12), listed in `outputs/24-new-failures.txt`. They are the same 16 tests TC-028 hit. Each builds the register from the repository or a copy of it and expects no build errors. They get the INCOMPLETE state: the missing index row, and the three rulings that point at ids a rebuild would retire.
- **4 subtests fail:**
  - two of `test_duplicate_id_is_counted_whichever_copy_comes_first`, for the same reason;
  - two of `test_marker_free_text_keeping_hand_retired_words_is_refused`, whose precondition is that line 25 starts with CL-006's superseded words, which are now in the history file.
- With the index row, `register_fix_candidate.py` and `pins_candidate.py`, all 16 tests and 4 subtests pass again, and the suite is back to the identical 21.

## For the head (outside this brief's files)

1. **Index row** in `theory/changes/README.md`, after TC-028: `index-row.txt`.
2. **`register_fix_candidate.py`**, then **`pins_candidate.py`** with the `check --statements` output of the re-keyed tree. Apply both or neither. The second includes the test-assertion change about CL-210 described above.
3. **APPROVALS.jsonl:** W-038, W-050 and W-052 have `"tc": null`. They now have a statement in the carrier under TC-029, so correction rows could set their `tc`, as the head did for W-054, W-055 and W-067.
4. **Not touched, now stale relative to this edition:**
   - `design/THEORY-TEXT-COMPARISON.md` cites CURRENT-POSITION lines 273 to 279 for D12 and J12 to J14; those lines are now 281 to 287 (they were already two off).
   - Records and TCs that cite CURRENT-POSITION lines 1-270 stay valid. Citations of old lines 271-285 shift by eight.
5. **The other carriers keep the old layout:**
   - THEORY.md and RULES.md still keep superseded sentences with dated notes beside them, and the brief kept them out of this record.
   - The Lean still encodes universal height fixity (`Geometry.lean` `Placement.on_ray`) and the agent as a cluster (`Core.lean`), as inventory A §3 P2 records.
   - These are stale relative to Will's 22 and 29 October rulings, and unchanged here.

## Questions of meaning found (not decided)

1. **"a test on real motion is to decide (W-031)" and "a test built on the package now could choose only among three"** (line 277, TC-025's words, kept verbatim) read against W-051 ("Favored only"). Under W-051, no test selects the drawing: a result favours one, and the choice is Will's. The brief keeps W-051 out of the carrier, so the words stay.
2. **"stretch" in the W-038 statement.** W-038's binding says a reading "belongs to its stretch". The carrier uses "stretch" for an invocation (line 19, "over a stretch of moments") and "window" for what a reading covers (line 138). I added "(its window)", on the ruling's own evidence ("add over consecutive windows"). The reviewer should check that this reading is right; if it is not, the parenthesis comes out.
3. **W-050's statement includes "a hypothesis under test".** W-050's scope says these are the head's words, and that Will's word chose between the two options as put: "stay silent and treat that motion as our hypothesis under test". The sentence states the chosen option. Whether "hypothesis under test" belongs in the theory text, or only "the theory itself does not say how cells move", is a wording question for the head.
4. **Results that hold only for the earlier encoding.** Two §2a bullets (old 96, 97) and two outside-link sentences (line 100) are marked in TC-020 as "inapplicable to cells" or failing "as claims" for cells. They were moved to history, not kept, on the reading that the theory's units are now cells. Their Lean theorems still stand for the fixed-ray encoding, as the current text says. A reviewer could hold that they should stay in the text, marked as fixed-ray results.
5. **The remaining unit word "expression"** in sentences whose note gave no cell version: lines 59, 65, 69, 83 and §2a, 231, 239, 269 and 283, and the §2a heading. TC-023 recorded their cell readings in the register only. Writing them in is a further edition; for §2a it also needs the W-015 binding and the section-approval key changed.

## What this does not establish

- No claim is adopted, changed in meaning or newly proved. W-067 authorised the edition, and the three added statements are rulings Will gave on 27 and 29 October.
- It does not make the register rebuildable (tracker #48 still governs that), and it does not settle any item TC-020 lists as open.
- The no-new-content check proves the vocabulary and provenance conditions above, mechanically. Whether each rewrite keeps its source's meaning is for the reviewer and Will; `WILL-TABLE.md` shows each one.

## How to check

```sh
W=/Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-handover-a8d468; R=$W/records/runs/20261029-clean-edition
cd $W
git apply --check -R $R/application.patch                       # the worktree holds exactly this patch over 1b25041
python3 -I $R/check_no_new_content.py . $R/outputs/old-CURRENT-POSITION-1b25041.txt   # PASS (or: git show 1b25041:theory/CURRENT-POSITION.md > /tmp/old.md)
python3 -I .github/scripts/claims_register.py check --statements   # 57 differences (0 statement, 0 status, 1 approval)
python3 -I .github/scripts/claims_register.py check --citations    # PASS
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider   # 23 failed / 112 passed until pins_candidate_review_fixes.py; with it 21 / 114
```

To reproduce the candidate state, take a scratch copy (`git archive HEAD`) and do the following there:
1. Copy in the four touched files.
2. Add `index-row.txt` after TC-028's row.
3. Run `python3 -I register_fix_candidate.py <copy>`.
4. Run `check --statements` in the copy, saving its output.
5. Run `python3 -I pins_candidate.py <copy> <that output>`.
6. Run the suite: 21 failed / 114 passed.

STATUS: done, not run: Lean (nothing changed), package pytest, check_all.py; register statement check left INCOMPLETE pending the head's decision on the index row, register_fix_candidate.py and pins_candidate.py

## Applied by the head, 2026-10-29

Addendum; the text above describes the state the owner left. (1) The head removed the owner's added gloss "(its window)" from the W-038 sentence (line 140), so that sentence says only what the ruling says; the manifest, `apply_clean_edition.py` and `application.patch` were updated to match, and the logs in `outputs/` were left as they were run. The no-new-content check, rerun as `python3 -I check_no_new_content.py <root> <old CURRENT-POSITION.md from HEAD>`, PASSES. (2) The W-050 sentence keeps "a hypothesis under test": those are the words of the option Will chose ("The second"). (3) The head applied, as bookkeeping under W-066, the index row, `register_fix_candidate.py` (three rows re-keyed: CL-005, CL-022 d0ce47c1…, CL-038 f1701926…; no statement, status or approval changed) and `pins_candidate.py` (register 3d7386ab…, committed map c22b8420…, rebuild map 63653029…, 57 differences d0e9235b…; the three tests now expect the rebuild-side row at line 31). Results: `check --statements` 57 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 28 refused); `check --citations` pass; check-script suite 21 failed / 114 passed; document pin 121. Not yet reviewed. (Correction, review finding 2: the carrier as committed at 1e1f32f has sha256 a3b35e0ff9c7c5e45ba590a3efb91612361b089e4ce33187ef0a15e89dbd7a1f, not the owner's draft value 569a5f68… given in the table above, which included the gloss.)

## Review fixes (alpha-trion, 2026-10-29)

tracker #106. The head's second brief applied starscream's review (`review.md`, pass with fixes, eight findings) at tip 1e1f32f. The same binding rules held: nothing new said, no question of meaning decided, `claims_register.py build` never run, nothing committed. Everything above this section describes the state before these fixes. In particular, the mentions of "(its window)" above (the words-added list, question of meaning 2) describe the owner's uncommitted draft; the committed text never carried the gloss.

**The picture.** No shape changes here either. Take the one cell from (3,0,0) moving to (0.05,0,0.99). Before and after the fixes, the text says this move raises the interior share while the hull gap falls, with no cell appearing or ceasing. What changed is that line 100 no longer tells the reader that "the adoption's necessary-event and mixed-window statements" fail. Those statements are not in the current text, so the reader could not see what was meant. The fact about the cell stays; the pointer to the hidden statements goes to history with them.

**What changed, finding by finding.** `apply_clean_edition.py` is the source of the carrier and history file. It was edited and rerun on `git archive 1b25041`, and the two files it wrote were copied in. Apart from the four lines below, the carrier is byte-identical to the one committed at 1e1f32f.
1. **Line 277 (finding 1).** "and a test on real motion is to decide" and ", so a test built on the package now could choose only among three" are removed. The line now reads: "Nothing is chosen among the four; the tent stays the working default (W-031). The package draws three of the four (tent, sector, sweep); the fin is not built." Both clauses were already byte for byte in the history entry for old line 271. That entry now cites W-051 (Will: "Favored only") with its date and binding, and says which clauses it superseded. The manifest has two new "rewritten" entries under W-051, each adding no word. No W-051 tag or content enters the carrier. Line 5's "his later rulings are applied in the text" is now true for W-051. The reviewer found no other ruling still unapplied, and I found none.
2. **"(its window)" (finding 2).** The sentence that called it an addition is deleted from WILL-TABLE. TC-029 now gives the W-038 sentence as it stands: the binding's words plus "there is" and Will's word. The manifest's "why" for line 140 says the same. The carrier sha in the table above and in the head's addendum is corrected to a3b35e0f… (as committed).
3. **Lines 98 and 100 (finding 3).**
   - Line 98 is now "For cells (TC-020, W-017, W-024, W-025), with height and azimuth free, a single cell moving inward can raise the interior residual, and a turn raises it with no appearance, cessation or tilt change (witnesses in Obelisk/Cells.lean)." The removed "appearance, cessation and moving in or out are not a complete route list" and "The Lean theorems stand for the fixed-ray encoding." are in the history entry for old line 97.
   - Line 100's cell sentence is now "For cells (TC-020), one cell moving from (3,0,0) to (0.05,0,0.99) raises the interior share while the hull gap falls, with no appearance or cessation (Obelisk/Cells.lean)." The words naming the moved statements as failing are in the history entry for old line 100.
   - The four results for the older picture stay out of the current text. WILL-TABLE rows 14 and 15 say so in plain words and mark the choice as Will's: "keep them out, or bring them back marked as results for the older picture". TC-029 lists it under "What this record does not decide".
   - Line 100 goes one step past the brief, which named line 98. Its sentence pointed at the same moved results in the same way, and the reviewer's finding 3 names it.
4. **The old carrier copy (finding 4).** It is renamed on disk to `outputs/old-CURRENT-POSITION-1b25041.txt`. The content is unchanged and equal to `git show 1b25041:theory/CURRENT-POSITION.md`; the `git mv` is the head's. The How-to-check command now names the `.txt`.
   - The research checker, run on a committed scratch copy (`outputs/41`), gives **9 errors**, the baseline set.
   - **The document pin does not change: 121 / 21239f43…, equal to the contract.** The brief expected a drop by one. But the contract's own definition leaves Markdown inside a run folder out of the pin ("Not pinned: a checked path that matches runRecordPattern"). The copy was checked and link-checked, which gave the 11 extra errors, but it was never pinned. So `research_contract.current-edition.json` is not edited, and it equals 1e1f32f.
5. **Line pointers and CL-210 (findings 5 and 6).** These are listed in TC-029 under Consequences, and no other file is edited:
   - register rows CL-087 (273 → 281), CL-089 (277 → 285), CL-090 (279 → 287), CL-091 (281 → 289) and CL-198 (275 → 283), and the retired CL-088 (273);
   - `design/THEORY-TEXT-COMPARISON.md` D12 (L273, now 283), J12 (L275, now 285), J13 (L277, now 287) and J14 (L279, now 289).
   - The rebuild-side CL-210 at line 31 is recorded as CL-193's successor, a statement that differs, and not a new S54 approval. A note in tracker #48 is the head's to write.
6. **W-055's words (finding 7).** "An application may measure activation, or break it down, as it declares; the theory's L2 is the value it supplies. The aggregation characterization filed in TC-020 stays evidence only and does not apply." stand again, word for word, at line 273. They follow the sentence that records W-055.
   - **Why not line 120.** That line is bound by its exact words to CL-044 (S44). Adding sentences there changes the row's key. A rebuild would then retire CL-044 and either refuse the line (it would name TC-020) or mint W-055's words under S44's approval.
   - The note's sentence "This line stands as ruled: ... never computes it, from cells, agents or anything else" is not restored. Its framing is note framing, and its content is already in the line-120 bullet ("never computes it", without exception), line 122 (agents) and line 273 (cells).
7. **WILL-TABLE wording (finding 8).**
   - The summary is replaced by the reviewer's plain sentences, adjusted to the final state. The links are "marked as not in this repository", and the summary names the row-14 choice.
   - Section (d) is retitled.
   - The descriptive cells no longer use "L2": row 18 says "the activation reading", and row 21 says "coverage beside the activation reading". The header puts "TC-029" in a "for the record" note.
   - A new row 23 covers the line-277 change; the old row 23 is now row 24.
   - Not changed: the trailing tag `[S48; S54]` on line 35 (cosmetic; the `(W-054)` after it keeps the trace).

**Checks after the fixes.** The worktree has the five changed files. The scratch copy is a clone at 1e1f32f with these changes and the rename committed, as the head's commit would leave them.

| check | result |
|---|---|
| no-new-content (`check_no_new_content.py . <git show 1b25041:theory/CURRENT-POSITION.md>`) | **PASS** (`outputs/40`). Old 381 sentences; new 336 sentences. New-file sentences: kept 288 at their own line, 11 kept but moved, 30 rewritten, 5 new, 2 link. Old sentences: 307 still in the new file, 74 only in history. Changed old lines: 31. |
| `check --statements` (worktree and scratch copy, identical) | exit 1, **57 differences: 0 statement, 0 status, 1 approval (CL-206, as before), 18 gone, 10 added, 28 refused**. Register 3d7386ab… unchanged; committed map c22b8420… and rebuild map 63653029… unchanged. The differences sha256 is **f84e5056…** (was d0e9235b…). Only the fingerprints of four refused lines changed: CP 98, 100, 273 and 277. Each was already refused, and no line was newly refused or un-refused (`outputs/43`). |
| `check --citations` | PASS (`outputs/44`) |
| check-script suite, worktree as left | **23 failed / 112 passed**, 76 subtests (`outputs/45`). These are the 21 baseline failures plus `test_current_repository_matches_the_pinned_snapshot` and `test_fixture_copy_matches_the_snapshot`. Both compare against the pinned differences hash and the four fingerprints. |
| check-script suite, scratch copy with `pins_candidate_review_fixes.py` | **21 failed / 114 passed**, 76 subtests. The 21 failing names are identical to `outputs/01-failing-before.txt` (`outputs/46`). |
| research checker (SETUP.md §5: `OBELISK_NODE_MODULES`, `node --import <loader>`), scratch copy | **9 errors** (the baseline set); pinnedDocuments **121 / 21239f43…** = contract (`outputs/41`) |
| `node --test test_research.mjs` (loader via `NODE_OPTIONS=--import`), scratch copy | **15/16**. The CLI test fails on the same 9 errors, as at baseline (`outputs/42`). |
| `application.patch` | regenerated as `git diff 1b25041` of the four files. It reverses cleanly on the worktree and applies cleanly to `git archive 1b25041`. |

**Candidate for the head, not applied: `pins_candidate_review_fixes.py`.** It re-pins the snapshot only:
- the four refused-line fingerprints in `KNOWN_ENTRIES` (`test_claims_register.py`);
- `differences_sha256` in `check_all.py`, d0e9235b… → f84e5056…;
- with a comment line in each file.

It leaves alone the register file, the maps, the count, the refused-line maps and every test assertion. No row's statement, status or approval changes. It was tested on the scratch copy with the result above.

**Files changed by these fixes:**
- `theory/CURRENT-POSITION.md` (cbce8c75…)
- `theory/history/CURRENT-POSITION-superseded.md` (5022001f…)
- `theory/changes/TC-029-clean-edition.md` (519946b6…)
- in this run folder: `apply_clean_edition.py`, `manifest.json`, `application.patch`, `WILL-TABLE.md` and `RESULTS.md`
- `outputs/old-CURRENT-POSITION-1b25041.md` renamed to `.txt`
- new: `pins_candidate_review_fixes.py` and outputs 40 to 46.

`review.md` is the reviewer's and is untouched.

STATUS: done, not run: Lean, package pytest, check_all.py; register snapshot re-pin left as candidate pins_candidate_review_fixes.py (suite 23/112 in the worktree until applied, 21/114 identical with it)

## Will's word W-069 (alpha-trion, 2026-10-29)

tracker #106. Will, typed: "i approve the organizational cleanup separately from any changed mathematical claims." (W-069). The head's brief: make TC-029 purely organizational, so that the current text makes exactly the same mathematical claims as before it. Nothing committed; `claims_register.py build` never run (the suite's tests run it only in temporary scratch copies, as before); no tracker write.

**The picture.** In the older picture each content had one fixed line out from the top point, and its appearances only slid along it. There, only the outermost appearance on each line shapes the carved part of the cone, and the carved part can grow only when something appears or moves outward. For a cell, which may change height and direction, one cell moving inward can make it grow. Before this step the current text kept only the cell statement; now the fixed-line results stand again, word for word, opened with "Fixed-ray encoding, inapplicable to cells", and the cell statements follow them and point back at them, as they did before TC-029. No shape changes.

**1. Restored, marked (W-069).** At line 96: "For a finite state with fixed content rays, only each content's outermost expression affects the interior." At line 97: "A rise in interior residual requires some content to appear or move out. A fall requires some content to cease or move in. These are necessary conditions, not sufficient conditions for a strict change.", then "For cells (TC-020, W-017, W-024, W-025), with height and azimuth free, this is not a complete route list: …" and "The Lean theorems stand for the fixed-ray encoding." At line 100: "With the same dominance-respecting drawing rule at both records, the outside gap has the corresponding necessary event conditions." and "Strict opposite changes of the two residuals require a mixed window.", each after "Fixed-ray encoding, inapplicable to cells (TC-020):", and the cell sentence again names them ("the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules: …"). Line 77 keeps "except where a bullet is marked inapplicable to cells". The certificate bullet is back at line 98 (the old layout). The lead-ins use only the old lines' words ("Inapplicable to cells (TC-020, W-017, W-025)", "the fixed-ray encoding"); no result is restated or weakened.

**2. Classification.** Every one of the 30 rewritten sentences (the 28 of the first edition and the two of the review fixes) and every one of the 74 old sentences that stood only in history was read. Changes of the first kind (wording only): note framing and dates removed; superseded sentences removed under a ruling about units or meaning whose note already gave the cell version (W-016, W-018, W-019, W-020, W-024, W-026, W-027, W-029, W-054, W-055); duplicates; pointers to records; W-051's two process clauses. Changes of the second kind (what the text claims): **one**, reverted and held — line 35's last note sentence "Nothing here says how cells move (W-050) or whether agents persist across moments.", whose dropping removed the only statement that the agent definition is silent on persistence. Borderline items checked and left as wording only, each with the reason: "a test on real motion is to decide" (process, W-051), "falls strictly with departure" (same as the kept "greater departure is lower"), "from cells, agents or anything else" (the kept "never computes it" is unrestricted), "Content fixes the ray …" (already marked withdrawn; the older picture's assumption, not a result), "The hull and shadow rules remain candidates." (W-028, already marked), "The theory names no smallest unit of content." (W-018, already marked). All in `MATH-CHANGES-HELD.md`. One flag for the head, not reverted: W-069's binding calls the three added sentences "not mathematical claims"; the W-038 sentence ("no additivity requirement on readings") is a condition on readings, although it is Will's own ruling.

**3. Files.** `theory/CURRENT-POSITION.md` (sha256 c479ac52…; lines 35, 77, 96, 97, 98, 100 differ from 1f442b3), `theory/history/CURRENT-POSITION-superseded.md` (5009a663…; entries for old lines 35, 77, 96, 97, 98, 100 rewritten, W-069 cited), `theory/changes/TC-029-clean-edition.md` (section "Will's word W-069"), and in this folder `apply_clean_edition.py`, `manifest.json` (new kind "marked", four entries; lines 77, 97, 98, 100 entries updated), `check_no_new_content.py` (checks "marked"), `WILL-TABLE.md` (rows 5, 12, 14, 15, summary, new section (e)), `MATH-CHANGES-HELD.md` (new), `pins_candidate_w069.py` (new, candidate), `application.patch` (regenerated as `git diff 1b25041` of the same four files; reverses cleanly on the worktree), this section, outputs 50 to 56. `apply_clean_edition.py` run on `git archive 1b25041` writes both theory files byte for byte as in the worktree; before this step, its previous version reproduced the committed files byte for byte (checked).

**4. Checks.**

| check | result |
|---|---|
| no-new-content (`python3 -I check_no_new_content.py . <git show 1b25041:theory/CURRENT-POSITION.md>`) | **PASS** (`outputs/50`). New file 344 sentences: kept 293 at their line, 10 kept but moved, 30 rewritten, 4 marked, 5 new, 2 link. Old 381: 311 in the new file as whole units, 70 only in history as whole units, of which 4 stand word for word after a W-069 lead-in. Changed old lines: 31, history entries 31. |
| planted faults (`outputs/51`) | a changed word inside a restored result FAILS; a changed lead-in FAILS; dropping the line-35 sentence PASSES — the check proves provenance, not that nothing was dropped, which is why step 2 was done by hand |
| `check --statements` (worktree) | exit 1, **56 differences: 0 statement, 0 status, 1 approval (CL-206 as before), 18 gone, 10 added, 27 refused**; differences sha256 8b8ba0e4…; register 3d7386ab… unchanged, both maps unchanged (`outputs/52`). Against 1f442b3: fingerprints of the already refused lines CP 35, 77, 91, 100 change; CP 98 is no longer a separate refused block (it is inside line 91's block again, as before TC-029). |
| `check --citations` | PASS (`outputs/53`) |
| check-script suite, worktree as left | **26 failed / 109 passed**, 76 subtests (`outputs/54`): the 21 baseline failures plus 5 snapshot tests (`test_current_repository_matches_the_pinned_snapshot`, `test_fixture_copy_matches_the_snapshot`, `test_scratch_rebuild_refuses_the_noted_lines`, `test_build_refuses_and_writes_nothing`, `test_statement_check_never_changes_the_committed_register`), all from the pins below |
| check-script suite, scratch clone at 1f442b3 + the two theory files + `pins_candidate_w069.py` | **21 failed / 114 passed**, 76 subtests; the 21 names identical to `outputs/01-failing-before.txt` (`outputs/55`) |
| research checker (SETUP.md §5: `OBELISK_NODE_MODULES`, `node --import <loader>`), committed scratch clone with every change of this step | **9 errors**, the baseline set; pinnedDocuments **121 / 21239f43…** = contract, so no pin changes (`outputs/56`) |

**Candidate for the head, not applied: `pins_candidate_w069.py`.** Snapshot only: in `test_claims_register.py` the four refused-line fingerprints (CP 35, 77, 91, 100) re-pinned and the CP 98 entry removed, `REFUSED_NEW_STATEMENTS` loses (CP, 98) so the asserted counts go (…, 7, 27) → (…, 6, 26) and the expected build output says 26 carrier lines; in `check_all.py` differences 57 → 56 and the hash f84e5056… → 8b8ba0e4…. No register row, map, statement, status or approval changes. The refused-line count change is a count assertion, as in `pins_candidate.py`; it is the head's call.

**What this does not establish.** It does not decide the held question, and it does not adopt anything. Whether each kept rewrite keeps its source's meaning rests on the hand classification above and needs the reviewer's read (starscream), as the no-new-content check cannot show it. Lean, `package/tests` and `check_all.py` not run (no Lean or package file changed). THEORY.md, RULES.md and the Lean still keep the old layout and the fixed-height encoding, as recorded above.

## Head's corrections after review-w069 (2026-10-29)

1. **The held question is withdrawn.** The sentence restored on line 35 ("Nothing here says how cells move (W-050) or whether agents persist across moments.") stays in the text, but dropping it had lost no claim: line 31, in both the old and the new text, already says "Whether agents persist across moments is empirical." So there is no question for Will here, and nothing in this record or `MATH-CHANGES-HELD.md` should be read as one.
2. **The marker on the two outside-link results (line 100) is narrowed** to the old text's own scope: it now reads "Fixed-ray encoding; for cells the necessary-event and mixed-window sentences fail as claims under the hull and shadow rules (TC-020):", words taken from old line 100. The earlier marker "inapplicable to cells" claimed more than the old text did for these two (for every drawing, not only hull and shadow). Manifest entries 24 and 25 now take their marker words from old lines 97 and 100; the no-new-content check passes.
3. **Pins:** the line-100 refused-line fingerprint `ae93a3f3…` → `6e4ce7f4…` and the differences hash `8b8ba0e4…` → `e5f6979f…` re-pinned (no register row changed); `pins_candidate_w069.py` was applied at 3654815, so earlier "not applied" wording and the 26/109 count are superseded: the suite is 21 failed / 114 passed, the same 21; `check --statements` 56 differences (0 statement, 0 status, 1 approval).
4. Not fixed (low): the checking script would pass a planted label that reverses a meaning; labels were checked by hand in review-w069.
