# Step 0: corrections of false status lines in the run records (tracker #104)

tracker #104 (organization exercise), step 0, on Will's word W-060 ("Yes, go"; "Delete nothing in the project, send nothing outside, change no rule and no theory text."). Done 2026-10-29 in the worktree `obelisk-head-handover-a8d468`. Nothing is committed; the head commits.

## What was done, in plain words

Some run records still said things about their own state that stopped being true later: "uncommitted" after the head committed them, "reviewer to be named" or "no review yet" after starscream reviewed them, "not run" above a section that reports the run, a file name that was later changed. Each such line now has a dated one-line correction directly under it, marked "Status correction (2026-10-29, tracker #104)". Two old results that a later run replaced now carry a "Superseded by …" line at the very top. Twelve bookkeeping files that cited no tracker issue now have one top line naming the issues they concern.

No line was deleted or reworded. No result, number, finding or sentence of substance was changed. The diff over `records/` is 39 lines added, 0 removed, in 28 files. Nothing outside `records/runs/` was touched by this step. Every commit cited below was checked with `git log` and `git merge-base --is-ancestor <hash> main`; all are on `main` (b40d4d6).

## Pin check, before editing

- `.github/scripts/research_contract.current-edition.json`: names some run-folder RESULTS files as the record of a pin, but by its own definition the pinned document set excludes Markdown inside run folders (`runRecordPattern: ^records/runs/[^/]+/`). None of the touched files is named there.
- `.github/scripts/test_claims_register.py` and `.github/scripts/check_all.py`: cite run folders in comments and one hook script; none of the touched files is pinned.
- PROTOCOL files with sha256 pins (`20261022-ratification-reader/PROTOCOL.md`, `PROTOCOL-v2.md`, `20261028-first-real-check/PROTOCOL.md`, `PROTOCOL-DRAFT.md`): they pin scripts, data and protocols; none pins a touched file. `20261029-rival-dynamics/pins.txt` pins the driver and modules, not RESULTS.md.
- A grep over `records`, `theory` and `.github` for a sha256, hash-object or blob next to any RESULTS, REPORT, MEMO, MERGE or HANDOVER file found no pin on a touched file.

**Files skipped because pinned:** none.

## Every edit (file, where, the line added)

Line numbers "under old line N" are in the file as it was before this step.

- `records/runs/20261027-lean-drawings/RESULTS.md`, new line 175, under old line 174: *Status correction (2026-10-29, tracker #104):* these errata are committed at 280ae5b; the recheck in review.md passed at 5cdfb70 (both on main).
- `records/runs/20261027-lean-drawings/RESULTS.md`, new line 144, under old line 143: *Status correction (2026-10-29, tracker #104):* the registration is committed at e78b461 (on main).
- `records/runs/20261027-lean-drawings/RESULTS.md`, new line 8, under old line 7: [status correction 2026-10-29, tracker #104: the errata of §8 are committed at 280ae5b and the review's recheck passed at 5cdfb70; both on main.]
- `records/runs/20261027-expression-residue/RESULTS.md`, new line 8, under old line 7: *Status correction (2026-10-29, tracker #104):* committed at 9dc19f7 (on main); recheck pass at 9fe56e4.
- `records/runs/20261027-expression-residue/RESULTS.md`, new line 4, under old line 3: *Status correction (2026-10-29, tracker #104):* the reviewer is starscream (review.md, committed at 08d6c81: pass with changes, 5 findings); the errata are committed at 9dc19f7 and the recheck passed at 9fe56e4 (all on main).
- `records/runs/20261027-neighbour-map/RESULTS.md`, new line 280, under old line 279: - *Status correction (2026-10-29, tracker #104):* reviewed by starscream (review.md, 6472d69: pass with changes, 6 findings); errata applied at 685e956; recheck at b76b46c.
- `records/runs/20261027-neighbour-map/RESULTS.md`, new line 5, under old line 4: [status correction 2026-10-29, tracker #104: reviewer starscream, review.md committed at 6472d69 (pass with changes, 6); errata at 685e956; recheck at b76b46c; all on main.]
- `records/runs/20261027-pairwise-reader/RESULTS.md`, new line 5, under old line 4: [status correction 2026-10-29, tracker #104: starscream was named; review.md committed at 331f4f5 (pass with changes, 13), recheck at 612881d, recheck findings applied at 3c81592; all on main.]
- `records/runs/20261027-own-target-pilot/RESULTS.md`, new line 337, under old line 336: *Status correction (2026-10-29, tracker #104):* this revision is committed at af0b0c1, and the recheck's R1-R3 at ac24218 (both on main).
- `records/runs/20261027-theory-place-fix/RESULTS.md`, new line 350, under old line 349: *Status correction (2026-10-29, tracker #104):* all of the above are committed: rounds 1 to 3 at 35e9bce, the errata at 8bae623, the recheck changes at b619c35 (all on main).
- `records/runs/20261027-theory-place-fix/RESULTS.md`, new line 59, under old line 58: *Status correction (2026-10-29, tracker #104):* committed at b619c35 (on main).
- `records/runs/20261027-theory-place-fix/RESULTS.md`, new line 8, under old line 7: *Status correction (2026-10-29, tracker #104):* the recheck changes R1 to R3 are committed at b619c35 (on main).
- `records/runs/20261027-real-motion-scope-v2/RESULTS.md`, new line 426, under old line 425: *Status correction (2026-10-29, tracker #104):* both revisions are committed at c386fd6, and the recheck at 6e12120 (both on main).
- `records/runs/20261027-real-motion-scope-v2/RESULTS.md`, new line 16, under old line 15: [status correction 2026-10-29, tracker #104: this revision and SCOPE-V2 v2.1 are committed at c386fd6; recheck at 6e12120; both on main.]
- `records/runs/20261027-rule-floor/RESULTS.md`, new line 340, under old line 339: - *Status correction (2026-10-29, tracker #104):* work/scores.json.gz is committed (added at c765b53, on main).
- `records/runs/20261027-rule-floor/RESULTS.md`, new line 294, under old line 293: - *Status correction (2026-10-29, tracker #104):* `work/scores.json.gz` (38,251,269 bytes) is committed, added at c765b53, and is on main.
- `records/runs/20261027-rule-floor/RESULTS.md`, new line 7, under old line 6: [status correction 2026-10-29, tracker #104: review.md and this revision are committed at 49ae2a0; the recheck at c765b53; both on main.]
- `records/runs/20261027-squeeze-tolerance/RESULTS.md`, new line 382, under old line 381: - *Status correction (2026-10-29, tracker #104):* reviewed by starscream (review.md, b056fd3: pass with changes, 7 findings); errata at f13b40a; recheck at f9d779a (all on main).
- `records/runs/20261028-step-classing/RESULTS.md`, new line 344, under old line 343: *Status correction (2026-10-29, tracker #104):* rechecked: PASS at b44a9a5 (F1-F6 closed, the E2 coding accepted); the errata are committed at 1f884d5 and 53d3b55 (all on main).
- `records/runs/20261027-lead-handover-2/HANDOVER.md`, new line 16, under old line 15: *Status correction (2026-10-29, tracker #104):* `records/runs/20261027-rule-floor/work/scores.json.gz` (38,251,269 bytes) was in fact committed at c765b53, before this note was written, and is on main. The ident-test-v5 `work/` folder is still untracked.
- `records/runs/20261027-head-batch-2/REPORT.md`, new line 47, under old line 46: - *Status correction (2026-10-29, tracker #104):* `scores.json.gz` was in fact committed at c765b53 (before this report's last edit) and is on main; the ident-test-v5 `work/` folder is still untracked.
- `records/runs/20261029-rival-dynamics/RESULTS.md`, new line 105, under old line 104: - *Status correction (2026-10-29, tracker #104):* that log is now `dry-run-scratch-rescore/rescore-stdout-v3-build.txt` (renamed when the v3.1 re-scoring was kept beside it).
- `records/runs/20261029-rival-dynamics/RESULTS.md`, new line 9, under old line 8: [status correction 2026-10-29, tracker #104: the run was done on 2026-10-29 (04:15:57 to 05:35:25, outcome INCOMPLETE by the frozen definition), outputs committed at 93d472e; it is reported in "## Run" below; review.md holds the review of the run.]
- `records/runs/20261022-worlds-viewer-cells/RESULTS.md`, new line 135, under old line 134: *Note (2026-10-29, tracker #104):* that `review.md` is the file now named `review-of-branch-tip.md`; it was renamed in the merge de55162 because it differed from `REVIEW.md` only by case.
- `records/runs/20261027-head-batch-2/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #49–#62 and #63.
- `records/runs/20261027-head-batch-3/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #63–#71, and #48.
- `records/runs/20261027-head-batch-4/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #72–#74.
- `records/runs/20261027-head-batch-5/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #75–#77.
- `records/runs/20261027-head-batch-6/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #78 and #79.
- `records/runs/20261027-head-batch-7/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #35, #39, #48, #79, #80, #81, #82, #83, #84 and #90.
- `records/runs/20261028-head-batch-8/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #81, #82, #85, #86 and #90.
- `records/runs/20261028-head-batch-9/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #82, #85, #86, #87, #88, #89 and #90.
- `records/runs/20261028-head-batch-10/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #79, #89 and #90.
- `records/runs/20261028-head-batch-11/REPORT.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #79 and #91–#93.
- `records/runs/20261028-merge-1/MERGE.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #33–#47, #49–#78 and #80–#90 (merged), with #3, #4, #5, #8, #9, #12 and #79 named as not merged or pending.
- `records/runs/20261028-ooda/MEMO.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #79 and #81.
- `records/runs/20261027-head-consolidated/MEMO.md`, line 1 (new top line): tracker #104 (organization exercise): filed under the head's bookkeeping; the issues this report concerns are #33, #77, #78, #80, #81, #82, #83, #84, #85, #86, #87, #88, #89 and #90.
- `records/runs/20261024-flow-test/RESULTS.md`, line 1 (new top line): Superseded by `records/runs/20261025-flow-test-rerun/` on 2026-10-25 (rerun under v4 after the fix: answer yes, 77/77). The text below is left as written.
- `records/runs/20261025-ident-test/RESULTS.md`, line 1 (new top line): Superseded by `records/runs/20261025-ident-test-v4/` on 2026-10-25 (rerun under protocol v4: COMPLETE, every block finished). The text below is left as written.

## Files looked at and left alone, and why

- `20261027-register-reconciliation/RESULTS.md`: already correct. Its header names the review (5e7e39f), the errata commit (52ee3be) and the recheck; the stale line was fixed at e6eae46. Only the missing `STATUS:` line remains, which is not a false statement.
- `20261027-own-target-pilot/RESULTS.md` header and Files list: already correct (fixed at ac24218). Only the closing `STATUS:` line was still stale and got a note.
- `20261027-theory-place-fix/RESULTS.md`: its bookkeeping note (line 7) already says earlier "uncommitted" lines describe the worktree before the commits. Three lines were still false about the recheck changes R1-R3 and got notes; other historical "uncommitted" lines (lines 17, 53, 93, 120) describe the state at the time and were left.
- `20261027-lean-drawings/RESULTS.md`: the table row for finding 5 in §8 ("The errata are uncommitted") was left alone, since a line inserted inside a table breaks it; the §8 note directly above the table and the header note cover it. §6's "uncommitted" line describes build time, as §8 says, and was left.
- `20261027-rule-floor/RESULTS.md` line 332 and `20261027-rule-floor/brief.md`: they say the sector cache `20261027-ident-test-v5/work/sector_cache.json` is uncommitted. That is still true; left.
- `20261027-neighbour-map/RESULTS.md` header "[F6] stage2.py was uncommitted at run time": true as written; left.
- `20261028-step-classing/RESULTS.md` header "nothing committed by the owner": true (the head committed); left.
- `20261027-head-batch/REPORT.md`: already cites "tracker #" (eight times); no top line added.
- `20261025-ident-test/RESULTS.md`: its header did not say it was superseded (only `20261025-ident-test-v4/RESULTS.md` says the earlier attempt is "kept as is"), so the top line was added.

## Inventory claims found wrong or imprecise

1. **register-reconciliation** (inventory B §3.1): listed as still stale. It is not; it was corrected at e6eae46 and its header is accurate.
2. **own-target-pilot** (§3.1): the header is accurate (fixed at ac24218); only the closing STATUS line was stale.
3. **theory-place-fix** "All of the above are uncommitted" (§3.1): partly covered already by the dated bookkeeping note at the top, but the note itself wrongly said R1-R3 were uncommitted (they are at b619c35). Both were corrected.
4. **rule-floor cache size** (§3.5, the brief): the cache is 38,251,269 bytes. The two notes and RESULTS say 37 MB; the inventory says 38 MB. Both round the same file; no number in the old text was changed.
5. **The two notes on the cache** (§3.5): correct that they are false, and more so than stated: c765b53 (15:29:54 -0500, 2026-10-27) is earlier than both the head-batch-2 report's final edit (16:29) and the handover (20:41), so the statements were false when written, not only later.
6. **worlds-viewer-cells** (§4.9): RESULTS line 132 already names `review-of-branch-tip.md`; only line 134 still says `review.md`. The rename happened in the merge de55162 ("the two review files differed only by case"), as the inventory says.
7. **rival-dynamics line 6** (inventory H §3 problem 3): accurate. The header block also says "Nothing here is committed: the head commits" (line 8); the note was placed under that line, closing the header's status statement, so it sits directly under the false status.

## Not done

- No other folders were searched for stale status lines beyond those named in the brief; inventory B says "at least 15", and eleven were named.
- The missing `STATUS:` lines (inventory B §3.1) and the other unmarked originals of §3.5 (measurement-from-a, research-packet-review, what-occupies, predictions ADVICE, direction-check-run banners, rival-dynamics PROTOCOL §2.9, first-real-check, neighbour-map recount, anchors) were not touched; they are outside this brief.
- No checks were run; no code, theory, `.github/` or `CLAUDE.md` file was touched. Nothing committed.

STATUS (tracker #104, step 0 status corrections): done, uncommitted; 39 lines added in 28 files under records/runs/ (0 removed), report at records/runs/20261029-organization/step0/RESULTS-corrections.md; no file skipped for a pin; inventory B wrong on register-reconciliation (already fixed) and partly on own-target-pilot; not run: any check, any search beyond the named folders.
