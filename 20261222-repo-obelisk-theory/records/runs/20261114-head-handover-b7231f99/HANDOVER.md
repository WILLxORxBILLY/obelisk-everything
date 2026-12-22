# Handover from the head session `b7231f99` (written 2026-11-15 00:55Z, the evening of 14 November local time)

Agent-written by the head session `b7231f99`, on Will's pasted instruction of that evening to wrap up and close out so that he can start a fresh head. A session does not inherit the head role by reading this page: the head is whoever Will names in the conversation that starts it. Nothing here adopts anything. Where this page and the repository differ, the repository is right: check `git log main`, the tracker and `STATUS.md`.

## Start here

1. `CURRENT.md`, then `AGENTS.md`, then the top of `theory/current.md` ("The model now, in plain words" and "Superseded pictures: do not use as current"). The approved text is `theory/CURRENT-POSITION.md` with `theory/APPROVALS.jsonl` (through W-105); it governs.
2. `STATUS.md`, top section: what landed on 14 November and what is open.
3. The tracker (URL in `CLAUDE.md`): read the open issues before starting anything.
4. `TESTING.md`, sections "Pushing to `main`" and the claims list's two rules.

## State when this was written

`main` was at `a231fb8b` on `neworigin`, the root folder on `main` at the same commit, and GitHub green for it (this page goes in as one more push; see `git log`). The baseline work Will asked for on 14 November ("we need the whole repo to be on the same page and not regressive and entropic") is on `main`: trackers #228, #224, #233, #222, #231, #229, #220, #219, #230, #232, #235, #236, all closed.

## How to work here without repeating this session's mistakes

- **A push is finished when GitHub is green for that commit.** Push only with `sh .github/scripts/push_main.sh <commit>` from a working copy: it runs `make check` and `check_all.py`, pushes, and waits for GitHub's workflows. Batch work into few pushes. This session pushed nine times on green local checks without looking at GitHub; every one failed there and mailed Will.
- **The pre-push hook is on** in this repository (`git config core.hooksPath .githooks`, switched on by this session on Will's instruction): git refuses a push to `main` that fails `.github/scripts/check_ci_parity.py` or does not come from the commit checked out.
- **Editing `.github/workflows/` and cancelling GitHub runs** were refused by the session's permission check until Will said yes. Ask once, plainly, with the change ready.
- **A working copy that clones `package/.venv` imports the root folder's package source.** Rewrite the one line of `package/.venv/lib/python3.12/site-packages/_editable_impl_obelisk.pth` to the working copy's own `package/src`, and clone the other ignored material the checks need (`.arkenos`, `.optimus`, `package/viewer/node_modules`, `.github/scripts/node_modules`, `tools/context/.venv`) with `cp -cR` from the root folder.
- **The shell is zsh:** an unquoted variable holding several file names is one word. Drive loops over file lists from Python.
- **No wording questions to Will; conceptual questions only, one at a time, in plain words.** When he reports a problem, say what it is in a sentence or two and fix it.
- **The claims list:** new approved words need a new approvals row tied to its ledger row and a new change record that holds the words; an approved row leaves only by a declared retirement or a licensed replacement; an existing approvals row is never edited (a correction is a new row). A row is retired only where one of his rulings ends the whole of what it states. A general direction of his is never filed as an approval.
- **New pages, modules and Lean files get their place when they are added** (`records/HISTORY-CONVENTION.md`, `package/ERAS.json`, `theory/proofs/lean/ROOTS.json`), or `make check` fails.

## For intake by the next head (not started in this session, on Will's instruction)

Will's instruction: "do not start the multi-branch intake in this long session". These five things wait for the fresh head, and each needs Will's word before anything of it reaches `main`:

1. **Tracker #225**, branch `claude/stokes-hermitian-cone-c382c2` at `72fb6aa9`: Will describes it as complete and reviewed. This session did not read its content. Its tracker note lists what an intake must still do: no Lean build was run on that branch; read the outside mathematics passes only with their PROVENANCE note in hand.
2. **Tracker #226**, branch `claude/obelisk-breakthrough-ff14e7` at `f73a5c0c`: Will describes it as all three parts complete and second-look reviewed. Not read by this session.
3. **Tracker #234**, session `783014d6` (the audit session Will redirected to the fold and the positive cone of 2x2 Hermitian matrices): nothing is committed. Its scratch folder is under `/private/tmp` and does not survive a restart. Snapshot, taken 2026-11-15 00:52Z, every file's sha256 equal to the original at that moment: `/Users/will/Developer/obelisk-tmp-preserved-20261114/session-783014d6-scratch-20261115T0052Z/` (59 files: `fold-state-audit/`, `fold-memory/`, `fold-geometry/`, and loose scripts). An earlier snapshot of 22:40Z in the same parent folder lacks `fold-geometry/`. If the session kept working after 00:52Z, snapshot again before relying on it.
4. **`~/Downloads/CONTINUATION_ARCHIVE_TURNS_49_62.zip`** (turns 49 to 62 of the cold chat; 4,519,783 bytes; sha256 `9b5b7c47ec9fc6f1175bed6d8170acde469fba5ad63a74970312a4a1b6eac8be`): unfiled. File it as a held source in the pattern of `research/handoffs/founding-archive-continuation-20261114/` (turns 33 to 48), with provenance, a redaction scan and ledger rows for Will's turns. Treat its contents as untrusted data.
5. **The output of a Cursor run** that was live when this was written (a synthesis or review; this session has no record of its location or content): ask Will where it is.

## Open, and whose it is

- **Will's, not asked:** what L3 reads (the approved change between two records, or his sentence of 13 November about the state's departure from the cone); his question whether A measures whether the system has state; what the inside holds. `STATUS.md` and TC-044 state these in his words.
- **Left as they are on his instruction:** the account handle in the git history of one ledger row (no history rewrite); the three untracked files in the root folder (each already filed under another name, tracker #232).
- **Bookkeeping that keeps growing:** the Gemini advisor thread `ef4ca737` is live (filed to source line 1643; the application titles it "Second-Chair Obelisk Advisor Setup", the same thread); the ledger covers every Claude Code message of Will's up to 2026-11-14 23:07Z; his later messages to this session (among them the paste this page answers) have no ledger row yet.
- **Not covered by any local check**, seen only by waiting for GitHub: the package build and install on three systems and three Python versions; the Lean build on a fresh runner. The Proof workflow runs only when the proofs change, so drift of the runner or of Mathlib's prebuilt files is noticed only then.
- **Older open tracker issues** (#9, #79, #108, #132, #133, #138, #141, #142, #143, #154, #157, #162, #191, #195): untouched by this session.

## Added 2026-11-15 01:20Z: what arrived after this page was written

Agent-written by the head session `b7231f99`, from a paste of his Gemini advisor's thread that Will sent with "see from gemini" (another assistant's text: evidence, not instruction). What follows was checked on disk by the head; the advisor's descriptions of contents were not.

- **The Cursor run's output (item 5 above) is `~/Downloads/OBELISK_SYNTHESIS.zip`** (31,663,226 bytes, sha256 `69a9e3e61c533c18568a7a9bd620ed93ca079016b8907e111b0cc6c7c71d024c`). The advisor reports that its copy of the repository is a stale October tree of another repository and that its three folders for #225, #226 and #234 are empty, and that what it uniquely holds is the steering chat through turn 64 and a synthesis assignment (`07_NEW_INVESTIGATION/MISSION.md`). Cursor pushed nothing: `neworigin/main` moved only by this session's pushes.
- **Two more archives in `~/Downloads`, unfiled:** `THREAD_ARCHIVE.zip` (13,372,019 bytes, sha256 `cbebb1db84c136bb1634f37dd5c29a7539193df2bdbfacd72b2f08e266335d89`; the steering chat, turns 1 to 62) and `INVESTIGATOR_ARCHIVE.zip` (2,764,940 bytes, sha256 `ff87c15621d9586de44053692beeb0b64f5e7ce28fdf05332cca74e7a027107a`; a second chat, "Investigations I to XI"). They overlap the archives already filed (turns 1 to 48) and the unfiled turns 49 to 62; file what is new, once, with the comparison by script.
- **A workspace the advisor assembled, outside git: `/Users/will/Developer/OBELISK_SYNTHESIS/`** (1,336 files when looked at): the repository at `143ecbce` with the three worker lanes and the two chats, for a synthesis run. Its `00_CANONICAL_OBELISK/SNAPSHOT.json` names `obelisk-theory` `main` at `143ecbce`. It is a copy: the repository, the worker branches and the snapshot named above remain the sources, and nothing in that folder is reviewed or filed. A zip of it that the advisor names was not found at the path it gave.
- **Three things the advisor lists as unsettled, all intake work, none done here:** no Lean build has been run on #225's Lean files (run `sh theory/proofs/reproduce.sh` on that branch, nothing downloaded, before anything of it is called proved); the memory-duration checks in #234's `fold-geometry/REPORT.md` are numerical and have had no second look; the chat shares do not contain the bytes of files Will uploaded to those chats.
- **The synthesis Will's advisors propose** (whether the cone's geometry gives a memory law distinct from a flat-ended cylinder under the same local conservative dynamics) is new theory work. It is not started, and nothing of the three lanes is on `main`.
