# Merge 4: main b40d4d6 → the head branch at this record's commit (tracker #104, #105, #106)

**Will's words, 2026-10-29 (typed):** "Merge only the work that is finished and reviewed, with the known failures recorded. Keep unfinished proof changes out of that merge until the build and independent review are complete. While that runs, do genuinely independent practical work in parallel and bring my remaining decisions one at a time. Don't move the project or upload the old private history yet. When the proof work is finished, give me the final handover state and remaining open questions." (Ruling W-072.)

**What lands** (29 commits plus this record; all committed and reviewed, or Will's own words recorded):
- The organization exercise (tracker #104): eight inventories; ORGANIZATION.md (reviewed twice); step 0 (STATUS.md, SETUP.md, the records index, the tracker export, the hook, `.gitignore`, 40 record status corrections, reviewed); the clean-up of working copies and branches (record only; the removals themselves are outside git); the arkenOS re-entry design and CLAUDE.md's new sections (Will's rulings W-061 to W-066, written in his words; not separately reviewed by starscream, as rules are Will's).
- TC-028, Will's four 15 October wordings (tracker #105; reviewed; confirmed by Will W-068).
- TC-029, the clean edition of CURRENT-POSITION.md, organization only (tracker #106; reviewed three times; approved by Will W-069 as organization, no mathematical claim changed).
- Rulings W-058 to W-071 and two correction rows in `theory/APPROVALS.jsonl`.

**What does not land:** the proof update for W-071 (TC-030, tracker #107). It is uncommitted work in progress in the head's worktree and is not in any commit merged here. It lands only after its build and independent review are complete and on Will's word.

**Checks at the merged commit**, run in a temporary clean worktree of the commit (no uncommitted files), 2026-10-29:

| Check | Result | Known? |
|---|---|---|
| Package tests (`PYTHONPATH=package/src ... pytest package/tests --ignore=package/tests/repository`) | 233 passed, 9 failed, 2 skipped | Known: all 9 in `test_installed.py`, which needs an installed package; the misdirected install was removed on 2026-10-29 and a new one waits on Will (ORGANIZATION.md question 20). Before then: 238 / 1 / 2. |
| Check-script suite | 21 failed, 114 passed | Known, the same 21 by name since merge 1 (17 need a missing canonicle fixture folder, 1 Python-version test-name format, 1 dead whitespace test, 2 register-by-design). |
| `claims_register.py check --statements` | 56 differences (0 statement, 0 status, 1 approval, 18 gone, 10 added, 27 refused), matching the pinned snapshot | Known: the register cannot be rebuilt (tracker #48); W-070 keeps it live and the builder repair is being scoped. |
| `check --citations` | PASS | |
| `check_proofs.py` (structure; does not compile Lean) | PASS | |
| Research checker | FAIL with 9 errors; document pin 121 matches | Known: 8 run records with stray dollar signs (2026-10-27/28) and 1 link. |
| `test_research.mjs` | 15 pass, 1 fail | Known, the same CLI test failing on the 9 errors above. |
| Lean `lake build` | not run for this merge | No Lean file changes in the merged commits; the last full build was up to date (SETUP.md). |

**Method:** `git -C /Users/agent/Documents/obelisk/obelisk-repo merge --ff-only <commit>` from the main checkout, its tracked files clean first (checked: 0 changes). The guard in the main checkout's hooks does not affect a fast-forward. Then the read-only mirror for Hermes is fetched and its visible files moved to the new `main` (W-059); its transcripts folder is untouched ("Don't ... upload the old private history yet").

**Not done, by Will's words:** nothing moved out of the project folder; no old private history uploaded or copied anywhere.
