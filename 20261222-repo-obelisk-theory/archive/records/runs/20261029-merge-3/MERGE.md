# Merge record 3: main 13afad7 → the head branch (2026-10-29, on Will's word W-057)

```text
by: the head ("Obelisk head 2"), from the main checkout: git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only claude/obelisk-head-2-a53011
before: main 13afad7 (merge 2, 2026-10-28); main checkout on main, no tracked changes
after: main = the head branch claude/obelisk-head-2-a53011 at the commit carrying this record (55 commits after 13afad7;
  the hash is named in the tracker's closing notes on #97–#103 and in the head's memory)
shared clone: /Users/Shared/obelisk-claude-review/repo fetched after the merge
not merged: claude/3d-explorer-33b46c (#79, the explorer; its own merge on Will's word after he has opened the page)
Will's word (verbatim, W-057): "Merge"
  (the button in the head's wrap-up of 2026-10-29 morning, after the head's message: "Merging lands the text and adopts nothing.")
```

## What landed

- **The real-text line closed and the queue cut** (tracker #97): `records/runs/20261029-real-text-close/` (the lesson page, the queue cut by the head's judgement, the four core questions put to Will with pictures).
- **The first synthetic loop under rival made-up dynamics** (#98 the frozen protocol v3.2 with its §18 rulings, #99 the build, run and recount): `records/runs/20261029-rival-dynamics/` (PROTOCOL.md, predictions, run outputs 521 jobs, RESULTS.md with the Run section corrected after the recount review, review.md, pins.txt), `package/src/obelisk/worlds/rivals.py` and `rival_scoring.py` with 57 tests. The run: 79.5 min, INCOMPLETE by its own frozen definition (ladder, one cell cut), all checks pass, all four headlines "The drawings differ observably at this precision"; the reading headline at a tenth rests entirely on the reversed rule under the sweep with a cell at the height ceiling; predictions 16 borne out, 16 failed, 4 not scoreable. **No drawing is favoured** (W-051: favoured only, never chosen).
- **Candidate predictions in sign-or-order form** (#100): `records/runs/20261029-predictions/` (PREDICTIONS.md, ADVICE.md, SOURCES.md, reviewed). §8 questions 1 and 2 put to Will (W-053, W-056); questions 3 and 4 parked on his word "Leave them for later".
- **Change records TC-026 (an agent moves cells toward a target, W-054) and TC-027 (activation stays given from outside, W-055)** drafted (#101, #102) and **applied in one step with re-pins** (#103): `theory/changes/TC-026-*.md`, `TC-027-*.md`, the README index; 30 notes in 10 Markdown carriers, 11 ONTOLOGY.json notes, five CLAIMS.jsonl note fields; re-pinned hashes in the research checker and the register tests; three trailing approval tags dropped on claim-pin lines 35, 37, 120 [head's judgement] so unguarded register builds keep S54, W-018, S44. Reviewed and rechecked (`records/runs/20261029-apply-tc026-027/review.md`).
- **Will's decisions W-050 to W-056** as appended rows in `theory/APPROVALS.jsonl` ("The second"; "Favored only"; "Leave it, and I do not know yet"; "Still don't know"; "3"; "Keep it given from outside"; "I'm still unsure on this"), the two correction rows W-054-tc and W-055-tc, and W-057 (this merge).
- The head's morning note (`records/runs/20261029-head-note/NOTE.md`).

Changed outside `records/` and `theory/APPROVALS.jsonl`: `package/` (the two rival modules, their tests), `.github/scripts/` (re-pins only), and the carriers named by TC-026/TC-027 (notes and the two change records; no statement rewritten). `CLAIMS.jsonl` statements untouched; `claims_register.py build` was not run. No money was spent; no outside call was made.

## What this merge does not do

Consolidation only. It adopts nothing: no drawing is selected or favoured (W-031, W-040, W-051 stand; the tent is a working default only); PROTOCOL.md v3.2 was in force for its one run, now finished, and nothing is in force for any further run; no spending is authorised; nothing starts on real text (W-049 step 4 waits on Will's word, with the loop's precision figure in hand: motion at a hundredth, and at a tenth only where cells settle). The four plain-words questions inside TC-026 and TC-027, PREDICTIONS.md §8 questions 3–4, and queue items 6–41 remain Will's.

## Known failures and unavailable checks, preserved as they are

Measured at the merge candidate (4d6e66d plus this record and W-057) in the head's worktree with `PYTHONPATH=package/src`:

- `package/tests` (excluding `repository`): 238 passed, 1 known failure (`test_installed.py`), 2 skipped. (181 at merge 2; the 57 new tests are #99's.)
- `.github/scripts`, whole folder: 21 failed, 114 passed, unchanged from merge 2 (`test_claims_register.py` 19 known, `test_check_all.py` 1 known, `test_preserved_source_whitespace.py` 1 pre-existing). The register suite's 19 failures are the same 19 recorded since merge 1; #103's re-pins did not change their number.
- `check_all.py` lanes, `check_research.mjs`, `check_proofs.py`, `check_docs.py`: not rerun at the merge; #103's application record ran the research checker at its pins (pass) and the docs lane (8 pre-existing math errors).
- Lean: nothing compiled for this merge; no Lean file changed.

## Issues closed with this merge

#97, #98, #99, #100, #101, #102, #103 (each `done`, with the merge commit named). Left open: #8, #9 (Will's decisions; the four TC questions and PREDICTIONS §8 questions 3–4 are listed under #9), #12 (branch `claude/cranky-ritchie-6f2cda`, drop pending Will), #48 (Will's decision), #3, #4 (earlier scope), #79 (its own branch).

tracker #97; tracker #98; tracker #99; tracker #100; tracker #101; tracker #102; tracker #103
