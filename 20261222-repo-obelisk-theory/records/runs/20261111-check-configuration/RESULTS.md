# Results: check configuration (tracker #149)

Agent-written 2026-11-11 by ratchet for the Claude Code session `e13cf057`. Brief: `brief.md` in this folder. Nothing here adopts anything; a passing check adopts nothing. Nothing committed.

## Findings first

1. **The research render check now passes.** `node .github/scripts/check_research.mjs`: FAIL with 10 errors before, PASS with 0 errors after (the 25 warnings about links into the gitignored `.arkenos/` folder are unchanged, as asked). The seven run-folder copies are now handled by a declared list, `linkBases` in `.github/scripts/program_scope.json`, one entry per file naming the folder its links were written against and pinning the file's sha256. For `check_research.mjs` only two of the entries matter: `20261111-cell-pixel-expression/CURRENT-POSITION.PROPOSED.md` and its `SUPERSEDED-ADDITIONS.md`, which carry the 10 errors. In the other five files the theory links sit in code spans, which its Markdown parser does not read; those entries serve `check_docs.py`. Nothing is excluded by name pattern.
2. **The documentation link lane goes from 26 missing targets to 0 (follow-up 1, the lead's call).** After the `linkBases` change, 3 remained, all in `records/runs/20261110-angle-test-out/LINE-TABLE.md` (lines 20, 20, 44): quoted lines in a table whose two link targets were shortened to the literal three dots, an elision mark that exists nowhere. `check_docs.py` reads links with a regular expression, so it sees links inside code spans; `check_research.mjs` uses a Markdown parser and does not. On the lead's call the `linkBases` entry for that one file now carries `"elided": ["..."]`; `check_docs.py` skips exactly that target in that file only. The same target in any other file still fails (this RESULTS.md tripped it while it still quoted those links, before I reworded it). How check_docs treats code spans is unchanged.
3. **The core-python lane now runs, and passes.** `package/.venv/bin/python3` exists (Python 3.12.16, Obelisk 0.1.0.dev0 installed, installed source matches the checkout). `check_all.py`'s `--python` default is now that interpreter when it exists, else the invoking interpreter as before. Because `worlds` and `viewer/reading` use the same interpreter, they now run too: `worlds` was UNAVAILABLE ("Missing [worlds] dependency: numpy") and passes (numpy 2.5.4, scipy 1.18.1 in the venv); `viewer/reading` was not run and passes.
4. **The four refresh blocks are genuine refreshes of the listed kind, with one limit on what could be checked.** `tc032Refresh`, `tc034Refresh`, `tc036Refresh` and `tc037Refresh` are added to the render-guard allow-list; that test now passes. For two of them (`tc032Refresh`, `tc034Refresh`) the THEORY.md their whole-file hash names was never committed (all three of TC-032/033, TC-034 and TC-036 were applied in the working tree and committed together in `6dc5ee2`), so their own section digests could only be checked through the chain, not against a file. Details below.
5. **Fixing row 1 exposed a failure hidden behind it. It is older than row 1 and is now re-pinned (follow-ups 2 and 3).** The render-guard test "CLI checks the real reading set and reports its counts" failed on its pin: `checkedDocuments` pinned 145 documents, and the checker found 310. Only files changed, not the checker's definition. The pin had been out of date on `main` since 2026-11-09 (`260eebb`). On the lead's call (bookkeeping under W-066), it is re-pinned to 310 at `ada0dae`. After that, `check_all.py`'s only failures are the three register lanes. Details under "The documents pin" below.

## What changed (all uncommitted, in the shared checkout on branch `claude/session-e13cf057-20261111`)

| File | Lines (after) | Change |
|---|---|---|
| `.github/scripts/program_scope.json` | description (end of line 2); 30-76 | New key `linkBases`: seven entries `{file, linksRelativeTo, why, sha256}`; six name `theory/`, `20261111-cell-pixel-expression/SUPERSEDED-ADDITIONS.md` names `theory/history/`. Each pins its file's sha256 (review finding 2). The entry for `20261110-angle-test-out/LINE-TABLE.md` carries `"elided": ["..."]`, and its `why` now says it holds only elided links and that none resolves against theory/ (review finding 4). The description says how all of it is read. |
| `.github/scripts/check_docs.py` | `link_bases()`, `link_elisions()`, `ELISION_MARKS`, `check_document()`, `main()` | `from __future__ import annotations` (for Python 3.9). `link_bases()` reads and validates the list, including the sha256 pin: a missing or malformed pin, or content that differs from it, is an error, and the file then gets no declared folder. `link_elisions()` accepts only `...` or `…`, each of which must occur as a link target in its file; anything else is an error. `check_document()` takes the declared folder and the elided set; `main()` passes both per file. |
| `.github/scripts/check_research.mjs` | `declaredBaseTargets()` (from line 81); `main` (about line 390) | `declaredBaseTargets()` builds a link map for listed files and validates the list, including the sha256 pin (missing, malformed or differing is an error, and the file is not mapped); a listed file that is not a checked document is an error. `elided` is not read here: this parser does not see links in code spans. `main` merges the map into the one `checkLinks` already honours. `relocatedTargets()` is unchanged. |
| `.github/scripts/check_all.py` | 417-423; 427-429 | `default_package_python()` and the new `--python` default. |
| `.github/scripts/test_check_docs.py` | 56-164 | Ten tests: a declared copy resolves; still fails when the target is missing in the declared folder or leaves the repository; a changed declared file fails its pin, gets no declared folder, and the link that only the declared folder would have resolved fails (review finding 2); stale, outside, unpinned or malformed-pin declarations are errors; an elided target is skipped in its own file only; `elided` accepts only `...`/`…` (a real target such as `changes/TC-099.md` is rejected) (finding 3); an elided target that does not occur in its file is an error (finding 3); the real `elided` list is valid; the seven real pins match today's files. |
| `.github/scripts/test_research.mjs` | 80-85; 105-160 | Allow-list extended by the four names with a comment; the scope test also checks `linkBases` paths; the declared-base test now covers pins (including a changed declared file that fails and gets no mapping); a new test checks that the seven real pins match today's files. |
| `.github/scripts/test_check_all.py` | imports; the last test | One test of `default_package_python()`, present and absent, for both platform names. Expected paths are written out literally (`package/.venv/bin/python3`, `package/.venv/Scripts/python.exe`), and only `check_all`'s own `os` is replaced, so the test no longer reuses the expression it tests (review finding 8). |
| `.github/scripts/research_contract.current-edition.json` | `checkedDocuments` only: `atCommit`, `count`, `sha256`, `byTopFolder` (research 12 -> 169, theory 96 -> 104), and `note` (first sentence's run-folder counts 390/504 -> 572/882 at the new `atCommit`; a new pin-history entry at the end) | The re-pin from 145 to 310 (follow-up 3). No other block or pin touched; the file is written back with its original encoding, so the diff is those six lines. |
| `.github/scripts/LOCAL_CHECKS.md` | 36 | The sentence "Core/worlds use the invoking interpreter by default" now names the venv default. Not in the brief's list of files; changed because the old sentence became false. Revert if unwanted. |

`.github/scripts/check_proofs.py` shows as modified in `git status`; that change was there before I started and is not mine.

### How a declared file's links are resolved

For a file in `linkBases`, a link is first resolved from the file's own folder, as for every other file; if it does not resolve there, it is resolved from the declared folder; it fails if the target is missing from both, or if the result leaves the repository. A heading fragment is checked as for any other link. A listed file that does not exist, or a declared folder that is missing or outside the repository, is an error in both checkers.

The own-folder step is needed and is a small widening of the brief's wording ("resolved against the theory folder it was written for"). Three of the seven files mix two kinds of link: the header line the session wrote in the run folder (for example `[TC-036](../../../theory/changes/TC-036-angle-test-from-a-out.md)` in `20261110-angle-test-out/FINAL-APPEND-BLOCK.md` line 5, and the same in the two 20261110 `SUPERSEDED-ADDITIONS.md` files at line 14) resolves only from the run folder, while the quoted theory lines resolve only from `theory/`. Resolving only against the declared folder would have turned three passing links into failures. Per-link evidence: every one of the 26 links was tried against the file's folder, `theory/` and `theory/history/`; 23 resolve against exactly one of them and that one matches the declared entry; the 3 `...` resolve against none.

## The documents pin (follow-ups 2 and 3: cause found, then re-pinned on the lead's call)

The render-guard test "CLI checks the real reading set and reports its counts" compares the checker's pinned document set with `checkedDocuments` in `.github/scripts/research_contract.current-edition.json` (count 145, sha256 `e77bfdb7…`, `atCommit` `9b54c62`). The pinned set is every Markdown file the research checker reads, minus the files inside a `records/runs/<folder>/` run folder. Counts come from the real checker, run in a temporary detached worktree at each commit (since removed), and from a script that applies each commit's own `program_scope.json` to `git ls-tree` at that commit; the two agree.

- **Who set the pin, and what it pinned.** Commit `d01d3a8` (2026-11-08 15:08 -0600, author "Tutor (Letta agent)", "Fix the two remaining Architecture defects: price parsing and unavailable evidence roots") re-pinned it from 125 to 145, with `atCommit` its parent `9b54c62` (2026-11-08 14:59, same author). The pinned set then: theory/ 96, research/ 12, root files 8, .claude/ 6, records/ 6, design/ 5, package/ 4, .github/ 2, studies/ 2, tools/ 2, models/ 1, papers/ 1. The commit message says theory/ was unchanged at 96 and research/ (12) was added for "the operating instrument". The pinned set at `d01d3a8` is the same 145 with the same sha256.
- **What grew it, research/ from 12 to 169 (+157) and theory/ from 96 to 104 (+8).** Pinned files were only added (no deletions) by seven commits, all with author "William Miller" in git:

| Commit | Date (-0600) | research/ | theory/ | Subject (start) |
|---|---|---|---|---|---|
| `260eebb` | 2026-11-09 10:18 | +1 | 0 | Specify the semantic-compiler contract |
| `b296db0` | 2026-11-09 19:25 | +1 | +1 | Carry W-082/W-083 activation ruling and W-073 … |
| `ca8f29b` | 2026-11-09 19:25 | +1 | 0 | Add ledger reconciliation and span manifest … |
| `da48e2a` | 2026-11-09 19:26 | +138 | 0 | Fold held-out application experiments into research … (of the 138 in the pinned set: 123 under `research/experiments/system-cycles-20261031/`, 13 under `research/experiments/obelisk-experiments-20261012/`, plus `research/experiments/RETRIEVAL-PATHS.md` and `research/proposals/experiments-fold-in-inventory-2026-11-10.md`; the commit added more Markdown under `system-cycles-20261031/inputs/theory/`, which `5b95917` later excluded) |
| `6860954` | 2026-11-10 08:19 | +12 | 0 | Record the 2026-11-10 lead change, the state o… |
| `6dc5ee2` | 2026-11-11 00:02 | +4 | +5 | Record the 2026-11-10/11 work of session 62d1a55c … |
| `de2e8b1` | 2026-11-11 10:45 | 0 | +2 | Seal session 62d1a55c: TC-037, TC-038 … |

  Sum: research +157, theory +8, the other folders unchanged; 145 + 165 = 310.
- **Did the scope definition change, or only the files?** Only the files. Since the pin, `check_research.mjs` is unchanged and `checkedDocuments.runRecordPattern` is unchanged. `program_scope.json` changed twice, and both times it only added exclusions, which can only make the set smaller: `5b95917` (2026-11-09 20:56, William Miller) excluded `research/experiments/system-cycles-20261031/inputs/theory/`, and `cb46d45` (2026-11-10 08:19, William Miller) excluded `research/handoffs/`. Neither removed any of the 145. My `linkBases` key changes no document's membership: it is 310 with and without my change.
- **Was it already failing on `main` at `ada0dae`?** Yes. `main` is at `ada0dae`. At `ada0dae` the checker reports 10 link errors and a pinned set of 310 (sha256 `c1fe3cad…`). The test asserts no errors first, so it stopped there; set the link errors aside and the next assertion (310 against 145) fails. The pin has been out of date since `260eebb` (2026-11-09 10:18), where the checker runs with 0 errors and a pinned set of 146. From that commit until the link errors arrived, the pin was the test's only failing assertion and was visible. It was hidden behind row 1 only after the 10 link errors arrived, which RECONCILIATION row 1 dates to the files committed in `de2e8b1`. So this failure is older than row 1 and was not caused by this work.
- **Re-pin (follow-up 3).** Before re-pinning I checked membership. The pinned set from the index with the current scope equals the set in the `ada0dae` tree: 310 names, sha256 `c1fe3cad…`. Nothing has been removed since the 145 pin. The 165 additions are research/ 157 and theory/ 8, and every one of them was added by one of the seven commits above. No untracked or staged-new file is in the set. One thing for the lead to know: ten files that were in the set already (named and committed) have uncommitted content edits in the shared checkout right now, from other sessions, not mine except LOCAL_CHECKS.md. They are `.github/scripts/LOCAL_CHECKS.md`, `CLAUDE.md`, `CURRENT.md`, `STATUS.md`, `research/history/README.md`, four `theory/changes/TC-0xx` records and `theory/proofs/CLAIM-MAP.md`. The pin hashes path names only, not content, so they do not affect it; I read the condition as being about membership and went ahead. The pin now reads: `atCommit` `ada0dae`, `count` 310, `sha256` `c1fe3cada4256f72cd19a66410d2e9550eaef62413f4f02ab0ae9da425a18aba`, `byTopFolder` updated consistently. A pin-history entry is appended to `note` in the earlier entries' form: old and new value, the seven commits with dates and per-folder counts, the unchanged scope, the date, and "agent-written; ratchet for session e13cf057, tracker #149". No other pin (theory blocks, bibliography, register) was touched.

## Row 51: what I checked for each refresh block

Script: `verify_refresh_blocks.py` in this folder (read-only). Output: `logs/verify_refresh_blocks.log`. For each of the four blocks:

- marked `"bindsTheoryText": true`, and the marked blocks in key order are exactly the eight listed ones followed by these four;
- the same keys as `tc028Refresh` (the last listed block), with `note` in place of `scope`;
- its authority says it "records hashes only and adopts nothing", and every W- number it cites (W-085 to W-089, W-091, W-092) is a row of `theory/APPROVALS.jsonl`;
- its `record` and `change` files exist (`theory/changes/TC-032…`, `TC-033…`, `TC-034…`, `TC-036…`, `TC-037…`, `records/runs/20261110-archive-envelope/RESULTS.md`);
- its `sourceCommit` is a commit;
- `theorySha256.predecessor` equals the previous block's successor (an unbroken chain from `tc028Refresh` to `tc037Refresh`), and `tc037Refresh`'s successor equals the sha256 of today's `theory/THEORY.md`;
- each `predecessorSections` digest equals the digest in force before the block, and it names the same sections as `sections`;
- theory math unchanged (164 tokens, the same hash as `tc028Refresh`), as each note says;
- where the successor file exists in git (`tc036Refresh` at `6dc5ee2`, `tc037Refresh` at `de2e8b1`): each section digest is the digest of that file's section, and no other frozen section differs from the chain.

All checks pass except two, both "a THEORY.md with the successor sha256 exists" for `tc032Refresh` and `tc034Refresh`. For comparison, every earlier listed block with a whole-file hash (`tc022CarrierRefresh` to `tc028Refresh`) has its successor in a commit. What still covers them: the chain links them, and the committed file at `6dc5ee2` confirms the digests they set that no later block replaced (`tc032Refresh`'s §10, `tc034Refresh`'s §1, and `tc034Refresh`'s §4 as in force until `tc037Refresh`). `tc032Refresh`'s digests for §4, §8 and §11 were replaced by later blocks before any commit and cannot be checked against a file. The checker reads only the newest value, so these are documentary. I judged that this does not make them a different kind of block, and added all four; a reviewer may weigh it differently.

## Before and after

Logs: `logs/before/` (2026-11-11T21:27:35Z), `logs/after/` (21:33Z, the first pass) `logs/after-followup/` (21:39Z, after follow-ups 1 and 2) `logs/after-repin/` (21:45Z, after the re-pin) and `logs/after-review/` (22:00Z, after the review fixes). `check_all.py` evidence folders (its own behaviour): `.arkenos/runs/20261111T212735899599-local-checks/` (before) and `.arkenos/runs/20261111T213315346499-local-checks/` (after); `.arkenos/runs/20261111T213958501365-local-checks/` (after follow-ups 1 and 2), `.arkenos/runs/20261111T214522695146-local-checks/` (after the re-pin), `.arkenos/runs/20261111T220050836146-local-checks/` (after the review fixes); their `summary.json` files are copied into the matching log folders.

| Check | Before | After (first pass) | After follow-ups 1-2 | After re-pin | After review fixes |
|---|---|---|---|---|---|
| `node .github/scripts/check_research.mjs` | FAIL, exit 1, 10 errors, 25 unavailable-link warnings | PASS, exit 0, 25 warnings | PASS, exit 0, 25 warnings | PASS, exit 0 | PASS, exit 0 |
| `python3 .github/scripts/check_docs.py` (alone) | exit 1, 26 missing | exit 1, 3 missing | PASS, exit 0 | PASS (within check_all) | exit 1: 4 links in review.md (see below) |
| `python3 .github/scripts/check_all.py` | exit 1 | exit 1 | exit 1 (lanes below) | exit 1: only register/statements, register/check, register-tests fail | exit 1: register lanes and docs/links (review.md) |
| `make check` | exit 0 (101 + 241 tests OK, 2 skipped; verifiers passed) | exit 0, same | exit 0, same | exit 0, same | exit 0, same |
| `python3 -B -m unittest test_check_docs test_check_all` (in `.github/scripts`) | not run | 31 OK | 34 OK | 34 OK | 36 OK |
| `node --test test_*.mjs` (in `.github/scripts`) | 16 pass, 2 fail (CLI counts; refresh allow-list) | 18 pass, 1 fail (CLI counts, on the pin) | 18 pass, 1 fail, same | 19 pass, 0 fail | 20 pass, 0 fail |

`check_all.py` lanes, before -> after: core-python UNAVAILABLE -> PASS; worlds UNAVAILABLE -> PASS; viewer UNAVAILABLE (reading not run) -> PASS; proofs-structure PASS -> PASS; register FAIL -> FAIL; register-tests FAIL -> FAIL; docs FAIL -> FAIL; context-offline PASS -> PASS. Within docs: links FAIL (26) -> FAIL (3) -> PASS; render-guards FAIL (2 tests) -> FAIL (1 test) -> same; render FAIL -> PASS -> PASS.

After the re-pin (21:45Z): docs PASS (guards, scope, links, render-guards, render all pass); core-python, worlds, viewer, proofs-structure and context-offline PASS; register FAIL and register-tests FAIL. Overall exit 1, from the register lanes only.

After the review fixes (22:00Z): `check_all.py` exit 1. It fails on the three register lanes and on docs/links. docs/links now fails only on four links in `records/runs/20261111-check-configuration/review.md`, the reviewer's file. That file shows its test inputs as link text inside code spans (lines 46-48 and finding 3), and `check_docs.py` reads code spans. I did not edit the review, which is not mine to change. The fix belongs to the reviewer or the lead: reword those spans so they do not read as links (for example drop the brackets), and docs/links passes again. Every other lane passes.

**Note by the lead, 2026-11-11 22:11Z (agent-written, session `e13cf057`).** The paragraph above is overtaken. On the recheck the reviewer reworded the four link-shaped test inputs in `review.md`, and `docs/links` passes again (957 documents). The recheck's verdict is **pass**. Its run of `check_all.py` (evidence `.arkenos/runs/20261111T220902653275-local-checks/`) fails on the three claims-list lanes (tracker #48) and, newly, on `proofs-structure`: the cause is `theory/proofs/lean/Obelisk/SurfaceBook.lean`, a proof file being written for tracker #158 that is not yet listed in the proof checker. That is this session's own work in progress, not a fault in the check settings; it is listed when that file has been reviewed, or removed.

**Second note by the lead, 2026-11-11 22:49Z (the time first written here, 23:05Z, was typed by hand and ran ahead of the clock; agent-written, session `e13cf057`; not independently reviewed).** Once the work was committed, the research check failed on one file that it had not read while the file was untracked: `records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/VERIFY-M.md`, a copy of another session's notes, where dollar amounts such as "$958.5M" are read as unclosed mathematics. The copy is not edited. The two snapshot folders of other sessions' notes are now listed in `program_scope.json` under `excluded` (read, not linted), the same treatment the frozen handoffs and recovered records have. After that: the research check passes; the documentation link check passes on 918 documents (the 44 snapshot files are no longer linted); the script tests pass (20 of 20; 36 OK). This is one more line in the scope file beyond the bytes the reviewer pinned.

## Known remaining failures

| Check | Cause | Whose | Since when |
|---|---|---|---|
| `check_all.py` register/statements, register/check, register-tests/unittest | The claims register is stale against the carriers and its pins (sha256 `2af9624e…` vs pinned `1a0eda34…`; the builder refuses 27 carrier lines, not 26; snapshot differences) | Will (tracker #48; reconciliation rows 4 to 6). Untouched, as the brief requires | Before this work. Not dated here |
| `check_all.py` docs/links | Four link-shaped code spans in `records/runs/20261111-check-configuration/review.md` (the reviewer's demonstration inputs `README.md`, `THEORY.md`, `PROOFS.md`, `changes/TC-099-nope.md`); `check_docs.py` reads code spans | Reviewer or lead (reword the review; not mine to edit) | Since review.md was written, 2026-11-11 |

Fixed by this work, no longer failing: docs/links (26 -> 0), docs/render (10 errors -> 0), docs/render-guards (the refresh allow-list; and the documents pin, stale on `main` since `260eebb`, 2026-11-09, re-pinned to 310). The run after the re-pin showed the register lanes as the only failures of `check_all.py`. The run after the review fixes adds docs/links, for the review.md cause above.

**Known open point (bookkeeping, not decided here).** Nobody asked, when `da48e2a` was committed, whether its 138 held-out application experiment files belong in the program reading set at all, or should be excluded the way `research/handoffs/` is. The re-pin records which files are members; it does not settle that question.

## Declined or not done

- How `check_docs.py` treats code spans is unchanged (the lead's word). `elided` applies to the one declaring file only.
- Re-pinned only `checkedDocuments`, on the lead's call. No other pin touched; nothing of the claims register.
- Not touched: the claims register, `claims_register.py`, its tests and pins; `check_proofs.py`; `theory/`; `CLAUDE.md`; `AGENTS.md`; `.claude/agents/`; any run record outside this folder. `claims_register.py build` not run. `OBELISK_FETCH_CACHE` not set. No install, download, commit or push. No tracker write. The temporary worktree used to run the checker at old commits was created in the session scratchpad and removed (`git worktree list` no longer shows it).

## Not run or not verified

- `python -m pytest package/tests` (the agent definition's default) was not run: system Python has no pytest-ready environment here and the brief names `make check` as the repository check. `make check` ran (above).
- The Windows branch of `default_package_python()` is tested only by substituting the platform name, against a literal expected path. It has not been run on Windows.
- `tc032Refresh`'s replaced section digests (§4, §8, §11) and the two intermediate whole-file hashes could not be checked against any file (above).
- Not reviewed. Reviewer named in the brief: starscream.

## For the commit (the lead's; review finding 1)

The review's verdict applies to the reviewed bytes. These files have changed since then, so their new hashes are below for a recheck of only what changed. Commit discipline is the lead's: commit these files unchanged and compare their hashes before closing. Put this run folder in the same commit, because the pin note in `research_contract.current-edition.json` cites its RESULTS.md. Keep any other new Markdown outside `records/runs/` out of that commit, since it would change the pinned set. Changed since the review:

| File | sha256 |
|---|---|
| `.github/scripts/check_docs.py` | `d0ad87a1ee5b5f4f02e7287cae92092f5c32417d4f6533d5f117435550d3740e` |
| `.github/scripts/check_research.mjs` | `af84f4c1f34c367c8e9b7b64569716698244cd2e1a896f9c31a10d0136e4d4f1` |
| `.github/scripts/program_scope.json` | `36c168c8a9ca5eaff3418ae286656a25c959a7e61267f17d52819ece7f942927` |
| `.github/scripts/test_check_docs.py` | `48ec24646a269813a200f08a4132e0a439cdbee6ab5da677f33c54c4b41c0937` |
| `.github/scripts/test_research.mjs` | `e590893185adee5af31079892dca07ab2547c135fd854312e87979d2edd635f2` |
| `.github/scripts/test_check_all.py` | `5ba91d1008077e1a43e0c3b118333cc3268c6389d435d04cde1380f066feb39b` |

Unchanged since the review: `check_all.py`, `LOCAL_CHECKS.md`, `research_contract.current-edition.json` and `verify_refresh_blocks.py`. RESULTS.md itself has changed.

## How to reproduce

```bash
cd /Users/will/Developer/obelisk
node .github/scripts/check_research.mjs
python3 .github/scripts/check_docs.py
python3 .github/scripts/check_all.py            # writes a new evidence folder under .arkenos/runs/
make check
(cd .github/scripts && python3 -B -m unittest test_check_docs test_check_all -v && node --test test_*.mjs)
python3 records/runs/20261111-check-configuration/verify_refresh_blocks.py   # exits 1: the two tc032/tc034 file checks
```
