# Resume after the machine restart of 2026-11-13 (tracker #213, #214, #212)

Agent-written 2026-11-13 by the head session `b7231f99`, before Will restarted the machine. Everything below is committed. Nothing is on `main` yet; `main` = `neworigin/main` = `98cc235a`.

## Will's words that cover what is left

- "yes with the fourth 45° equivalence added too" (ledger row 477): TC-043, and the push.
- "sure" (row 480): commit freely; his approval of a change is his word to put it on `main` and push it once the checks pass (rule at the top of `CLAUDE.md`).
- "Yes, push it" (row 482, a reply-button label): the review's corrections to the approved text, keeping the three proved sentences, and the push.
- "definitely fucking fix number 2" (row 479): the checks stop needing hand re-pinning (tracker #214; check configuration is the head's under W-066).

No further question to Will is needed to finish. Ask only if a check fails in a way that touches the theory text.

## Where the work is

| Branch | Tip | What | State |
|---|---|---|---|
| `claude/head-b7231f99-20261113` (worktree `.claude/worktrees/head-b7231f99`) | this commit | #212 (3 commits), TC-043 applied (`5b4cd491`), review commit A (`cc34abe7`), commit B WIP (`06be791d`), ledger rows to 482 | B not finished |
| `claude/pin-removal-214` (same commit as `worktree-agent-afb4abc02c05ad82c`, worktree `.claude/worktrees/agent-afb4abc02c05ad82c`) | `8e472d5e` | #214, based on `094265ff` | WIP; `make check` and `check_all` exit 0 on it |

## Steps, in order

1. **Finish commit B (tracker #213; alpha-trion).** Its list is in the message of `06be791d` and in alpha-trion's report: TC-043 "Corrections after review" section (applied on row 482), the finding-3 note with the single-place counterexample, items 1/3/6 and lines 67 and 70 ("a pattern"), a part (c) pointer; dated finding-3 notes in C-081 and C-084:28, PLAIN-WORDS items 1, 3 and 6; finding 7 in `theory/current.md:65` and `PANEL-BRIEF.md:43`; the correction note in W-103's binding and the TC-043 row in `theory/changes/README.md`. The approved-text lines are already corrected in `06be791d`. Do not resync the register by the old procedure; step 3 replaces it.
2. **Finish #214 (ratchet).** `records/runs/20261113-pin-removal/RESUME.md` on `claude/pin-removal-214`: the bibliography-field cleanup in `migrate.py` with its test, run `records/runs/20261113-stable-refs/simulate.py` then `revert.py`, write RESULTS.md, `make pins`, commit.
3. **Merge #214 into the head branch.** On conflicts take the head branch's `theory/CLAIMS.jsonl`, `theory/claims-bindings.json`, `.github/scripts/research_contract.current-edition.json` and `records/runs/INDEX.md`, and #214's `.github/scripts/test_claims_register.py`; then `python3 records/runs/20261113-stable-refs/migrate.py`, `make pins`, `make check`, `python3 .github/scripts/check_all.py`. The corrected lines' register rows (CL-230, -231, -232, -234, -237, -238) are re-minted by `make pins`.
4. **Review (starscream):** a recheck of commit B against `records/runs/20261113-change-record-draft/review.md`, and a review of #214, including its list of loosened checks (`records/runs/20261113-stable-refs/evidence/removed-or-loosened.txt`; two to look at hard: a forged retired row or an id swap in CLAIMS.jsonl now fails no check; untracked files are no longer scanned for secrets).
5. **Push.** On clean checks: fast-forward `main` to the head branch tip after `git ls-remote neworigin main` still shows `98cc235a` (`git update-ref refs/heads/main <tip> 98cc235a`), `git push neworigin main`.
6. **Tracker.** Close #212, #213, #214 with the merge commit; update the issues of the eighteen-item list as #212 says (#4, #5, #48, #137, #140, #151, #152, #155, #156, #157). STATUS notice.

## What the restart removes

**Kept first (added before the restart):** every file in the temporary folders whose content exists nowhere else was copied (APFS clones, no extra space) to `/Users/will/Developer/obelisk-tmp-preserved-20261113/`, with its full original path kept; see its `MANIFEST.md`. That folder holds 6,329 files from the Claude scratch folders of every session, the margin record's full texts (`/private/tmp/src196/`, `src196tools/`), the other top-level temporary items, and the project folders from the per-user temporary folder. A record that names `/private/tmp/X` now finds it at `/Users/will/Developer/obelisk-tmp-preserved-20261113/private/tmp/X`.


Only the session's scratch folder under `/private/tmp` (about 17 GB of throwaway copies and logs) and the background agents' transcripts there. Some committed logs name paths in that folder as where a scratch copy was; those names stay as history and no check follows them. The scratch check copy `clean212`, which was registered as a git worktree there, was unregistered before the restart. The main checkout's four untracked files (`gemini-code-1794542414874.md`, `records/runs/20261108-link-disposition-checks/viewer-dist/`, the two polarity/catuskoti files in `research/proposals/`) are on disk and stay untouched, as before.
