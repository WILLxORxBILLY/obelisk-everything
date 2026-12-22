# Step 0, software and bookkeeping items: results (tracker #104)

Owner: ratchet. Date: 2026-10-29. Worktree `obelisk-head-handover-a8d468`, HEAD `1d2af3d`. Brief: the head's message of 2026-10-29, on Will's word W-060 ("Yes, go"). Nothing committed; the head commits. Nothing installed, downloaded, re-pointed or deleted. No network, no `pip`, no `claims_register.py build`. Nothing in `theory/` or `package/src/` was touched, and in `records/` only the files listed below.

While I worked, another writer (the head) was editing about 30 run-record files and adding `STATUS.md`, `records/tracker/export-20261029/` and `step0/RESULTS-corrections.md` in the same worktree. Those changes are not mine.

## What I wrote

| # | File | What it is |
|---|---|---|
| 1 | `records/runs/20261029-organization/step0/IMPORT-CHECK.md` and `step0/ratchet-import-check/` | The stale-import check: verdict, method, table; probe script, per-script results (`probe-results.tsv`, 291 rows), re-run outputs |
| 2 | `SETUP.md` (worktree root) | One page: which Python, the commands, expected results, what is fragile; verification logs in `step0/ratchet-verify/` |
| 3 | `.claude/hooks/tracker-reminder.sh` (changed) | Branch list by `git cherry`; "could not read branches" when git fails |
| 4 | `.gitignore` (changed) | The new ignore list |
| 5 | `.github/scripts/records_index.py`, `records/runs/INDEX.md`, `records/runs/STATUS-WORDS.tsv` | Records index generator, its output, and the hand-kept status words |
| 6 | `records/tracker/COMMITS-WITHOUT-ISSUE.tsv` | 76 commits without an issue number, each with the issue to assign |
| – | `step0/ratchet-scripts/` | The two one-off scripts that produced the TSV of item 6 and the seed of STATUS-WORDS.tsv |

## 1. The import check

**Verdict: no recorded result depended on the stale copy.** One recorded test count did. In `20261028-second-reader-run/RESULTS.md` (#95/#96), "22 failed, 166 passed" is the count for the old `loving-vaughan-7a9d78` copy. The run's own code gives 7 failed, which I reproduced at `863d9cd`. The run touched no package file, and nothing rests on that count. Six scripts with no path setting (five pictures in `20261029-real-text-close`, one probe in `20261027-drawings-in-play`) give byte-identical output under both copies. The other 285 scripts set their own path or import no package. Details and tables: `IMPORT-CHECK.md`.

## 2. SETUP.md: the commands as run today

| Command | Result 2026-10-29 | Expected | Log |
|---|---|---|---|
| `PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository` | 1 failed, 238 passed, 2 skipped, 38 subtests passed in 42.49 s; the failure is `test_installed.py::...test_console_example_writes_a_synthetic_reading` | same | `ratchet-verify/pkg.txt` |
| `PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider` | 21 failed, 114 passed, 76 subtests passed in 10.06 s (17 FixtureTests, 1 check_all name format, 1 whitespace, 2 register) | same | `ratchet-verify/scripts.txt` |
| `~/.elan/bin/lake build --no-build` in `theory/proofs/lean` | "All targets up-to-date (8932 jobs)", exit 0, 7 s, 33 warning lines | up to date | `ratchet-verify/lake.txt` |
| `check_all.py --python ~/.venvs/obelisk/bin/python --output <scratch>` with `OBELISK_NODE_MODULES` set | overall exit 1: PASS proofs-structure, register (with KNOWN), register-tests, docs guards/scope/links; FAIL docs render-guards and render (11 files with unclosed inline math: 8 run records plus `ORGANIZATION.md`, `review.md` and inventory E of this exercise); UNAVAILABLE core-python, worlds ("Installed source differs from checkout: polar.py"), viewer reading/build, context-offline. `git status` identical before and after | as described | `ratchet-verify/checkall.txt`, `checkall-summary.json` |
| Viewer `node --test` | **not run**: no `node_modules` in this worktree (the brief's condition) | – | – |
| Sector cache | md5 `785bade3bd4508ad64d813d7c850f3ab`, 3,093,085 bytes, git hash `5ec09901...`, the hash tracker #39 reproduced by rebuild. **Rebuild not run.** | – | – |

`which lake` prints "lake not found", as SETUP.md says. Corrections to the brief: the cache rebuild command needs a fifth argument, the output file (`build_cache.py DQ DH Q_MAX WORKERS OUT.json`), and SETUP.md gives it. The register statements lane now reports 59 known differences, matching its pin. SETUP.md and my other Markdown files contain no dollar sign, so they do not add to the render failure.

## 3. The start-up hook

Change: the branch list comes from `git cherry main <branch>`. A branch is listed only if it has `+` lines, and each listed branch shows its count of such commits. A failed `git branch` prints "could not read branches"; a failed `git cherry` on one branch prints "(could not compare)". The sentence now reads "Branches with commits not on main now (count of such commits): ...", where it used to read "Branches ahead of main now". Everything else is unchanged. The hook does not yet name the matching issue, which ORGANIZATION.md section 4.5 also proposes; that was not in this brief.

Test, the brief's command, run from the worktree root:

```text
CLAUDE_PROJECT_DIR=<worktree root> echo '{"hook_event_name":"SessionStart"}' | sh .claude/hooks/tracker-reminder.sh
{"hookSpecificOutput":{"hookEventName":"SessionStart","additionalContext":"TRACKER (binding; CLAUDE.md 'Tracker protocol'): https://claude.ai/artifact/KFp4UZV8JZ3UPdazM7515U . Read it with ArtifactData (collection: issues, status open) before scoping or starting anything. Every deliverable has an issue; 'tracker #N' goes in the brief, run folder, commits and review; an issue closes only in the same step as its merge to main. Branches with commits not on main now (count of such commits): backup/status-check-pre-rebase (2 not on main) claude/3d-explorer-33b46c (3 not on main) claude/obelisk-head-2-a53011 (2 not on main) claude/obelisk-head-handover-a8d468 (9 not on main) task/issue-78b212ea-ratchet-1533f03e/task-3f69ed9e-3a8c-41b7-9c4c-f883780506dd (1 not on main). Each must map to an open issue."}}
```

As expected: the head branch, the explorer, head 2 (2), the backup (2) and the arkenOS task branch. None of the seven fully landed branches appear: `cranky-ritchie-6f2cda`, `flow-test-run-f86d00`, `nlab-prior-art`, `obelisk-main-takeover-33ceb4`, `research-packet-905ad9`, `status-check-406531` and `tracker-discipline`, each with 0 `+` lines. The output is valid JSON (`jq .`) and took 0.8 s; the hook's limit is 15 s. With `CLAUDE_PROJECT_DIR=/nonexistent` the sentence ends "...: could not read branches. Each must map to an open issue."

## 4. .gitignore

Before:
```text
?? STATUS.md
?? records/runs/20261027-ident-test-v5/work/
?? records/tracker/
!! .claude/settings.local.json
!! package/.pytest_cache/
!! theory/proofs/lean/.lake/
```
After (`git status --porcelain --ignored`, with the head's ` M` record edits filtered out):
```text
?? .github/scripts/records_index.py
?? SETUP.md
?? STATUS.md
?? records/runs/20261029-organization/step0/
?? records/runs/INDEX.md
?? records/runs/STATUS-WORDS.tsv
?? records/tracker/
!! .claude/settings.local.json
!! package/.pytest_cache/
!! records/runs/20261027-ident-test-v5/work/
!! theory/proofs/lean/.lake/
```
The sector cache folder moved from untracked to ignored. `git ls-files -ci --exclude-standard` prints nothing.

**One addition beyond the brief's list:** `records/runs/*/work/` would also have covered a tracked file, `records/runs/20261027-rule-floor/work/scores.json.gz`, committed at `c765b53` on purpose. With the brief's list alone, `git ls-files -ci` printed that file. I added `!records/runs/20261027-rule-floor/work/` so that folder stays visible to git; after that the check prints nothing. `.arkenos/` and `.optimus/` are not in the file and stay in `.git/info/exclude`.

## 5. Records index

`/usr/bin/python3 -B .github/scripts/records_index.py` writes `records/runs/INDEX.md` (141 lines, 116 folders). `--check` writes nothing and exits 1 if INDEX.md is out of date; it passed under both Pythons (3.9 and 3.14). The script reads only `records/runs/` (plus `git ls-files` for sizes), writes only INDEX.md, and uses the standard library only.
- **Kinds** come from a mapping inside the script, copied folder by folder from inventory B section 1.6. Folders it does not list are "study" if they hold a RESULTS.md, else "other". So `20261029-predictions` and `20261029-real-text-close` show as "other". Counts: study 28, bookkeeping 25 (I put the organization folder here), tooling 10, packet 9, protocol 9, advice 8, ruling-application 8, lean 7, other 5, review-only 2.
- **Tracker numbers**: the folder's top-level `.md` files, `tracker #N` first. Only when a folder has none in that form are bare `#N` numbers shown, marked "(pattern)". The head's 2026-10-29 filing notes ("tracker #104 (organization exercise)", "(2026-10-29, tracker #104)", "status correction 2026-10-29, tracker #104") are not counted as #104, so #104 does not appear on every folder the head annotated today.
- **Status words**: `STATUS-WORDS.tsv`, 116 rows, seeded by `ratchet-scripts/make_status_words.py` from B section 1.3's State column and B section 3.2's list. Counts: current 9, in force 28, held 1, superseded 8, retired 13, history 57; none unclassified. The seed applies these rules. Section 3.2's "current state", "latest science" and the organization folder are *current*. Protocols v4, results of record, ruling records, carrier changes, Lean of record and live code are *in force*. The reader protocol is *held*. Eight supersessions are named in B section 1.3 or 3.2. Anything section 1.3 says was "retired with the line", plus the four real-motion pilots section 3.2 retires (rule-floor, own-target-pilot, settler-test, look-counting-rule), is *retired*. The rest is *history*. One conflict: B section 3.2 lists `20261027-corpus-count` both as "the supply fact" (still matters) and, through #81, among the retired pilots. I chose *current*. These words are my reading of B and are not reviewed.
- **Start here** lists B section 3.2's folders under its own headings.

## 6. Commits without an issue number

`records/tracker/COMMITS-WITHOUT-ISSUE.tsv`: 76 commits on `main` plus the head branch whose message has no `#N`, out of 611. Assignments: #104 housekeeping 32, #6 15 (TC-020 cell work), #16 11 (Perplexity triage rounds), #15 5 (Schreiber reading), #2 2, #7 2, #92 2 (W-043, W-044), and one each for #8 (W-031), #11, #12, #18, #21 (W-030), #80 (W-040) and #97 (W-058). I added a fifth column, "basis", saying where each assignment comes from; drop it if unwanted. Issue titles came from the head's untracked export `records/tracker/export-20261029/`. I did not query the live tracker. Judgement calls: W-030 goes to #21 because the approval row's record is that issue's run folder, although no merge record or batch report cites it. W-036 to W-039 go to #104 because the batch report items that carried them cite no issue. W-041, the merge authorization itself, goes to #104. Nothing was rewritten.

## What remains unverified

- Viewer tests, Lean compile (`--no-build` only), the long tests (`OBELISK_LONG=1`), and the cache rebuild were not run.
- The import check cannot see commands typed by hand and never recorded (IMPORT-CHECK.md, last section).
- In the #95/#96 reproduction, the skip count (3, against 2 recorded) was not explained.
- The status words, kinds and commit-to-issue assignments are first readings for the head to review.
- `ratchet-verify/checkall-summary.json` is a raw copy and carries no tracker line, because JSON has no comments. Its folder and this file cite tracker #104.

## How to reproduce

```sh
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest package/tests -q -p no:cacheprovider --ignore=package/tests/repository
PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -B -m pytest .github/scripts -q -p no:cacheprovider
/usr/bin/python3 -B .github/scripts/records_index.py --check
python3 records/runs/20261029-organization/step0/ratchet-scripts/make_commits_tsv.py
echo '{"hook_event_name":"SessionStart"}' | sh .claude/hooks/tracker-reminder.sh
git ls-files -ci --exclude-standard
```

The import probe: make a scratch copy with `git archive 1d2af3d records/runs package .github | tar -x -C <scratch>/copy`, set `S` in `ratchet-import-check/runall.sh` to the scratch folder, put `probe.py` and `scripts.txt` under `<scratch>/probe/`, and run `sh runall.sh`. The script runs each listed file only as far as its first package import, with the network and child processes blocked.

STATUS: done, not run: viewer tests (no node_modules in this worktree), Lean compile (checked up to date only), OBELISK_LONG tests, sector-cache rebuild
