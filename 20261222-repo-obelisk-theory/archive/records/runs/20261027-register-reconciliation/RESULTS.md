# Register and carrier reconciliation: results (tracker #60)

Owner alpha-trion (second instance). Reviewer starscream: `review.md` in this folder, pass with changes, 8 findings; 2 to 6 and 8 applied (section 7). Worktree `obelisk-head-handover-a8d468`, branch `claude/obelisk-head-handover-a8d468`, input HEAD `f42b7f8` (HEAD moved to `00f58d6` and `8b854d3` during the run; neither commit touches `theory/` or `.github/`). First pass committed by the head at `ebfede1`, review at `5e7e39f`; the errata in section 7 are committed at 52ee3be; recheck pass. Change record: `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md`. Table: `RECONCILIATION.md` in this folder.

## 1. In plain words

**What diverged.** The claims register is a list of every approved or proposed statement, each copied from a line of the prose carriers (CURRENT-POSITION, RULES) or from the Lean claim map. Since Will's cell rulings of 22 October, the carriers have kept his earlier approved sentences in place and written a dated note beside each one that a ruling narrowed or reversed. The register kept the approved sentences too, and recorded the rulings in separate notes on the row. So the same approved words now sit in both places, but the carrier line has a note glued to its end. The tool that rebuilds the register from the carriers compares whole lines, so it sees every such line as a new statement and the register's row as one that has disappeared. That accounts for 42 of the 54 differences (20 rows that "disappear" and the 20 "new" lines that replace them, plus two rows whose second copy elsewhere is unchanged). One more is the row where the register was deliberately brought ahead of the carrier: the hull drawing was taken out of the list of candidates after Will's "no i don't believe so", while the carrier keeps the old sentence with that note beside it. Four are lines whose statements were retired by hand under the cell rulings; a rebuild would wrongly bring them back as approved. One is a dated note a rebuild would turn into a statement of its own. Six are Lean results registered in the claim map after the register was last built.

**What was reconciled.** Every one of the 54 (55 under #57's revised checker, which also compares approval keys) now has a stated current side and a reason in the table. Six approved rows had no note saying how their carrier line had been amended (CL-029, CL-104, CL-179, CL-203, and CL-044 and CL-045, whose amended line is one of two copies). Each now carries one, under TC-024. No statement, status or approval changed, and no carrier wording changed: I found no carrier line that a recorded ruling makes false without a note beside it. In particular, RULES.md line 139 still says the hull is a candidate and then says, in a dated note on the same line, that it no longer is. About the hull that is accurate under the file's own stated convention, and TC-021 left it that way deliberately. About the rest of the list it is not settled: the old words still name the straight-down cone (the reach) as a candidate, while the note's list leaves it out, and no ruling removes it. That is exactly the disagreement put to Will below. Shape and volume are untouched: every drawn region and every number is the same before and after. The notes only make the register tell its reader what the carrier already told.

**What is Will's.** One question, written in plain words in RECONCILIATION.md (Q1): which of the ways of drawing the region around the cone he wants kept in play. The register's list (the tent and the straight-down cone; one row names only the tent) and the carriers' list (the tent, the sector-style drawing, the slid cone and the blade) disagree, and no ruling of his settles it. His "no i don't believe so" answered whether the space between two cells on opposite sides should count as extra room; that it removed the one-lump drawing is our reading, and the question says so. My reading of the head's likely pick is: the tent, the sector-style drawing and the slid cone in play, the blade listed but unbuilt, and the straight-down cone out of play. Six further rows wait on decisions Will already has open under tracker #9: what an agent is now, whether L2 may be computed from cells, and whether the drawn region must contain every cell. No new question is needed for them.

## 2. The table

`RECONCILIATION.md`: 54 rows, one per difference, each with the claim id, the carrier file and line, which side is current and why (citing the TC record or W- ruling), the disposition and the state after this pass.

| disposition | rows | ids |
|---|---|---|
| (a) note applied here (TC-024) | 6 register rows, covering 8 differences | CL-029, CL-104, CL-179, CL-203 (gone) and their pairs; CL-044, CL-045 via the added CL-223, CL-224 |
| (a) note already present and accurate | 17 register rows | exterior-links, CL-007, CL-012, CL-016, CL-021, CL-034, CL-035, CL-039, CL-166, CL-168, CL-169, CL-178, CL-193, CL-194, CL-195, CL-198, CL-208 (and their 16 added pairs) |
| (b) carrier wording fix | 0 | — |
| (c) Will, new question Q1 | touches 4 rows | exterior-links, CL-035, CL-166, CL-203 |
| (c) Will, already queued (#9) | 6 rows | CL-012 and CL-194 and CL-045 (agent, D4); CL-044 (L2 from cells, D5); CL-195 and CL-198 (containment, D2) |
| (n) builder limitation or missing row (head) | 11 differences (12 with the approval-key check) | CL-210, CL-227, CL-229, CL-230 (hand-retired lines), CL-236 (locus note), the claim-map ids cells, cell-rules, week-facts, heredity, never-raises-instances, cell-admissibility, and CL-206's approval key (row 55, reported only by #57's revised checker) |

The four layers, kept apart:
- **What Will approved:** nothing new. The notes cite W-014, W-016, W-018, W-019, W-020 and W-031 in his recorded words.
- **Research consequence:** none new.
- **Carriers:** six `tc_applied` fields in `theory/CLAIMS.jsonl`; a new change record and one index row in `theory/changes/`. No prose carrier changed.
- **Lean:** nothing changed or rechecked beyond `check_proofs.py`. The notes name existing declarations (`Cells.outside`, `Cells.height_lt_one`, `Outside_of_top`).

## 3. Checks

All commands from the worktree root. Logs in this folder.

| check | before | after |
|---|---|---|
| `shasum -a 256 theory/CLAIMS.jsonl` | `a43a353b8094ddf0241a8ca8bd4337151263e1ca2bbc1f4ef7291756e843aa05` | `dfbdfe41591c8185853883d52a899760c0d1a55b9b129fab5250efa703e7b437` |
| `python3 -I .github/scripts/claims_register.py check --statements` | FAIL, 54 (1 / 20 / 0 / 33), exit 1 (`check-statements-before.txt`) | FAIL, 54 (1 / 20 / 0 / 33), exit 1 (`check-statements-after.txt`) |
| `python3 -I .github/scripts/claims_register.py check` | "stale", exit 1 (`checks-before.txt`) | "stale", exit 1 (`checks-after.txt`) |
| `python3 -I .github/scripts/check_proofs.py` | PASS | PASS |
| `python3 -I .github/scripts/check_docs.py` | not run | PASS, 303 tracked documents at the time (TC-024 and this folder were then untracked); the review ran it at `ebfede1`: PASS, 308 documents |
| `python3 -I -m unittest discover -s .github/scripts -p test_claims_register.py` | 36 tests, 5 failures, 17 errors (`register-tests-before.txt`, run on a `git archive` export of `f42b7f8`) | 36 tests, the same 5 failures and 17 errors (`register-tests-after.txt`) |

**Register hash before and after each edit** (`register-edits.txt`): CL-029 `a43a353b…` → `be5a87fd…`; CL-044 → `4587c76b…`; CL-045 → `62770bf2…`; CL-104 → `6e858eec…`; CL-179 → `af258f05…`; CL-203 → `dfbdfe41…`. `git diff --numstat` reports 6 lines changed. The script (`add_notes.py`, copied here) asserts for each row that removing the new field returns the parsed row unchanged, and that the field is appended last.

**Why the count did not fall.** `check --statements` compares only the `statement` field and ignores hand-added fields by design (#57). So (a) cannot change the count, and no (b) applied. The only lines that differ between the before and after outputs are the four "no hand note" labels that now read "hand note: tc_applied", the `tc_applied` row count (34 → 40), and the register hash. What remains, and what would clear it:
- **42 differences** (20 gone, their 20 added pairs, CL-223, CL-224) and **exterior-links**: the carriers keep approved words with a dated note on the same line, and the builder hashes the whole line. These clear only if the builder learns to match "approved words + dated note" to the approved row, or if the carrier convention changes. No hand note can clear them.
- **Builder harm, the stronger reason never to run `build`** (review F6): a rebuild would mint every one of the 20 paired rows and CL-223, CL-224 as approved rows whose statements include TC-020 recorder text Will never approved (CL-214 would carry the sentence W-018 reversed, CL-231 the hull sentence); it would bring back the four hand-retired lines CL-210, CL-227, CL-229, CL-230 as approved rows from text marked superseded, withdrawn or without referent; it would add CL-236 as an unapproved row made of a dated note; and it would re-key CL-206's approval to W-026. The fix is ratchet's, via the head.
- **Six claim-map ids**: they need register rows. Those rows are unapproved, so adding them is the register owner's call and not Will's. It is outside this notes-only brief, and #59 is still writing the claim map.

**The five register-test failures are not caused by this pass.** They are identical before (on the clean export) and after. Two are the long-standing `test_committed_register_is_current` and `test_every_claim_map_id_has_a_row_or_a_reason`. Three are #57's snapshot tests, which expect 53, while #59's `cell-admissibility` makes it 54. The #57 review already noted this (item 2). The 17 errors are the missing `../experiments/register` fixture.

## 4. Files written

- `theory/CLAIMS.jsonl`: six lines (CL-029, CL-044, CL-045, CL-104, CL-179, CL-203), one `tc_applied` each, `tc: TC-024`, `tracker: #60`.
- `theory/changes/TC-024-register-notes-for-amended-carrier-lines.md` (new) and one index row in `theory/changes/README.md`.
- This folder: `RECONCILIATION.md`, `RESULTS.md`, `add_notes.py`, `check-statements-before.txt`, `check-statements-after.txt`, `checks-before.txt`, `checks-after.txt`, `register-edits.txt`, `register-tests-before.txt`, `register-tests-after.txt`.
- Not touched: `theory/proofs/`, `theory/claims-bindings.json`, the claim map, `theory/APPROVALS.jsonl`, RULES.md, THEORY.md, CURRENT-POSITION.md, `.github/`.

## 5. What this does not establish, and what was not done

- **No statement is newly approved or revised.** The notes record how carrier amendments already made under TC-020 bear on approved rows. Where a row's current form waits on Will (Q1; D2, D4 and D5 under #9), the note says so and decides nothing.
- **The count is not reduced**, and the register stays "stale" for plain `check`. `build` was not run and must not be: TC-021's simulation and the #57 review both show it would retire annotated rows and mint approved rows from superseded text.
- **Research contract.** THEORY.md did not change, so no THEORY digest refresh follows from this pass. But the contract pins the change records outside run folders (`research_contract.current-edition.json`: 110 pinned at `9dc19f7`, the last addition being TC-023). Adding TC-024 makes that 111, so the #41-pattern contract refresh is needed once TC-024 is committed. Not done here; it is ratchet's and the head's. `node .github/scripts/check_research.mjs` was **not run**: `markdown-it` is not installed in this worktree, and installing it was outside the brief.
- **Not run:** the package suite (`python -m pytest package/tests`), since nothing under `package/` changed; `check_all.py`.
- **Review.** starscream reviewed `ebfede1` (`review.md`). Finding 1 (the research contract re-pin, 110 to 111) is ratchet's at batch end and must land with or before the merge; finding 7 (a forged note passes every check) is a tooling note the head records. Neither is done here.

## 6. How to check

```bash
shasum -a 256 theory/CLAIMS.jsonl                                   # dfbdfe41...
git diff theory/CLAIMS.jsonl | grep -c '^+{'                        # 6
python3 -I -c "import json; [json.loads(l) for l in open('theory/CLAIMS.jsonl')]"   # parses
python3 -I .github/scripts/claims_register.py check --statements    # 54, exit 1; four rows now say "hand note: tc_applied"
python3 -I .github/scripts/claims_register.py check                 # stale, exit 1 (unchanged)
python3 -I .github/scripts/check_proofs.py                          # PASS
diff <(sed -n '/^Statement differs/,$p' records/runs/20261027-register-reconciliation/check-statements-before.txt) \
     <(sed -n '/^Statement differs/,$p' records/runs/20261027-register-reconciliation/check-statements-after.txt)
```

The last diff shows only the four hand-note labels and the hash lines.

## 7. Review errata (findings 2 to 6 and 8)

Applied on the head's instruction after `review.md`. Nothing here changes a statement, status, approval or carrier line.

| finding | change | where |
|---|---|---|
| F2 | "line 139 is accurate read as a whole" narrowed: accurate about the hull; its approved words still name the reach as a candidate while its dated note's list omits it, which is the disagreement Q1 puts to Will | RECONCILIATION.md (dispositions, rows 1 and 11, "Not a question for Will"); section 1 here; TC-024 "Not changed" |
| F3 | CL-203's note now says the summary's list is the carriers' and that the register's own list (CL-166 and `exterior-links`: shadow and reach; CL-035: the shadow remains a candidate) differs, for Will to settle (Q1; tracker #8) | `theory/CLAIMS.jsonl` CL-203 `tc_applied.text` |
| F4 | CL-044's note: `authority.approvals` from `["W-019"]` to `[]`; the text now says no ruling decides D5, the authority is TC-020's note, and W-019 by its recorded scope does not decide it | `theory/CLAIMS.jsonl` CL-044 `tc_applied` |
| F5 | Q1: the blade's depth limit restored as in the #38 errata; "took out" replaced by the question Will was answering as the record gives it, his words quoted whole, and "that reading is ours"; the third wording (CL-035, "The shadow rule remains a candidate") mentioned | RECONCILIATION.md Q1 and the paragraph after it; section 1 here |
| F6 | builder harm restated for the whole class: all 20 paired rows plus CL-223 and CL-224 would be minted approved with recorder text, plus the four hand-retired lines and CL-236; CL-206's re-keyed approval added | RECONCILIATION.md head item 1; section 3 here |
| F8 | stale text: "nothing is committed", "review pending", "no review yet"; "five" rows corrected to six; the `check_docs` line dated | this file; TC-024 header |

Also added: RECONCILIATION.md row 55 (CL-206's approval key), the one difference #57's revised checker (`4815cbb`) reports beyond the 54. It is a builder limitation (the trailing "[W-020; W-026]" tag TC-020 appended to CURRENT-POSITION line 102), with the register current.

**Register hashes** (`register-errata-edits.txt`): `dfbdfe41…` (as committed at `ebfede1`) → CL-044 → `3226ca0c32c33443a45c38257fb6fbd38cbd4fbef829cdb7f762b3de2f8611ed` → CL-203 → `d587347a19cafd618fce4e03fad90cfe4219b2b61a66a83bf6afa80dd296b04d`. `git diff --numstat` against HEAD: 2 lines. The script (`errata_notes.py`) replaces exact strings inside `tc_applied` only and asserts every other field and the key order are unchanged.

**Checks after the errata** (`check-statements-after-errata.txt`, `check-statements-errata-comparison.txt`):
- The statement-only checker (`3213efc`) gives 54 on the register before and after the errata. The checker at HEAD (`4815cbb`) gives 55 on both. With either version, the difference sections before and after are identical apart from hash lines: the reworded notes change no difference, as expected.
- Plain `check`: "stale", exit 1. `check_proofs.py`: PASS.
- Not rerun: the register unit tests against the revised checker; `check_research.mjs` (still no `markdown-it`).

