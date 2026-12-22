# Results: GitHub's workflows and the push procedure (tracker #236)

Agent-written 2026-11-14 by the head session `b7231f99`. Checked numbers show what ran; they do not show that any model is the theory.

## What happened

The head session pushed to `main` nine times on 2026-11-14. Each push passed `make check` and `check_all.py` locally. Each started three GitHub workflows, and from 17:12Z on at least one failed on every push, with a failure email to Will each time. The head never looked at GitHub's result. That is the mistake; the three causes below are what it let through.

| Workflow | Failing step | Cause | First seen |
|---|---|---|---|
| Architecture checks | Check committed whitespace (`git diff --check <before> HEAD`) | Logs with trailing spaces merged in run folders (last: `records/runs/20261114-lean-roots/audit/usage.txt`), and one blank line at the end of `TESTING.md` | before this session (2026-11-13 runs fail the same step); nine of this day's pushes |
| Package checks | Build and test both distribution types, on Windows only | `package/tests/test_eras.py` built its file list with `str(path.relative_to(ROOT))`, which gives backslashes on Windows; 17 tests fail on each of three Python versions | `6cc2c06c` (the software labels, tracker #231) |
| Proof checks | Reproduce the Lean build | Since tracker #222, `reproduce.sh` stops when a package pinned in `lake-manifest.json` is absent; a fresh runner has none | `931f1f9d` |

Before `931f1f9d` the Proof workflow did not fail fast: it compiled Mathlib from source on every push, which takes hours. It had not finished once in two days, and ten of its runs were still compiling when this was found.

## What is fixed in this change

1. `package/tests/test_eras.py` and `test_source_tree.py` use `.as_posix()`.
2. `.gitattributes` marks `records/runs/**`, `research/handoffs/**` and `theory/history/**` as `-whitespace`: verbatim evidence keeps its bytes, and `git diff --check` skips it, on GitHub as here. `TESTING.md` no longer ends in a blank line.
3. `.github/scripts/check_ci_parity.py`, run by `make check`, with seven tests: the workflow's whitespace command over the commits not yet on the remote's main and over the working tree; platform path separators in `package/tests`.
4. `.github/scripts/push_main.sh`: refuses unless that check is clean, pushes, waits for every run GitHub starts for the commit, exits non-zero if one does not succeed.
5. `TESTING.md`, "Pushing to `main`", and an agent-recorded note under the commit rule at the top of `CLAUDE.md`: a push is finished when GitHub is green for that commit.

## The workflow files (applied on Will's yes)

The session's permission check first refused edits to `.github/workflows/` and refused `gh run cancel`, so both waited on Will. His typed answer of 2026-11-14: "Yes — apply the workflow patch, cancel the queued old GitHub runs, push once, and watch all three workflows until green." Applied as proposed (`workflows-proposed.patch` in this folder is the change):

- every workflow: a newer push cancels the older run of the same workflow, and every job has a time limit;
- Proof checks: runs only when `theory/proofs/**`, its checker or the workflow file change; and a provisioning step (`lake exe cache get`) on the runner before `reproduce.sh`, so the pinned packages and Mathlib's prebuilt files are fetched there in place of a build from source. `reproduce.sh` itself still runs no download command, and nothing changes on a developer's machine.

`check_ci_parity.py` now also fails when a workflow lacks the cancellation block or a job's time limit, or when a workflow that runs `reproduce.sh` does not provision the runner first (ten tests in all).

The ten Proof runs still compiling on GitHub were cancelled (`gh run cancel`, each acknowledged).

The provisioning step cannot be tested on this machine (nothing is downloaded here). It was tested by the push that carried it; the outcome is under "The push and GitHub's result".

## The push and GitHub's result

One push, `931f1f9d..fafc38ad`, with the first version of `push_main.sh`, after `make check` exit 0 and `check_all.py` exit 0 on `fafc38ad` (run by the head before the push; the first version of the script did not run them itself).

| Workflow | Result for `fafc38ad` | Time |
|---|---|---|
| Package checks | success, all nine jobs (Linux, macOS, Windows; Python 3.12, 3.13, 3.14) | 3 min 39 s |
| Architecture checks | success, the whitespace step included | 6 min 26 s |
| Proof checks | success: provisioning (`lake exe cache get`) 3 min 0 s; `reproduce.sh` 25 min 26 s | 28 min 49 s |

This is the first Proof run to finish in days. No run was left active on GitHub.

## Review and what it changed

Reviewed by starscream (`review.md` in this folder): pass with changes, ten findings, two must-fix. The three causes are fixed and GitHub is green; "checks what GitHub checks" and "not repeatable" were overstated, and the push script could exit 0 on a result it had not read. Applied:

1. (must-fix) `push_main.sh` no longer swallows a `gh` failure and no longer exits 0 when no run appears: it checks before pushing that `gh` can read the repository, and exits 3, "GitHub's result is NOT known", if the Architecture run (which every push to main starts) does not appear within ten minutes or `gh` cannot be read.
2. (must-fix) It no longer stops at the first listing that shows any run: the list must hold still for a minute with the Architecture run in it, and after waiting it looks again for runs that started late.
3. `check_ci_parity.py` takes `--remote NAME` (the push script passes the remote it pushes to); without it the push remote's main (`neworigin`) is used, not whichever remote main is closest.
4. `push_main.sh` runs `make check` and `check_all.py` itself. A tracked hook, `.githooks/pre-push`, refuses a push to main that fails the parity check; it is in force only where `git config core.hooksPath .githooks` has been run (not run by the head: a change to the repository's git configuration is Will's).
5. It pushes the commit first and moves local `main` only after the push is accepted.
6. The separator lint reads the syntax tree: the result of `.relative_to(...)` used as text (through `str`, an f-string, `%`, `+`, or a name it was stored under), `os.sep` and `os.path.relpath` are flagged; a relative path used as a path is not. The package build, install and tests on three systems and three Python versions cannot be run here (they need downloads): stated in TESTING.md as covered only by the wait.
7. Not changed: the whitespace step stays the last step of the Architecture workflow without `if: always()`, and a push that cancels an older run leaves that run's range unchecked on GitHub. The local parity check covers the whole range not yet on the remote before every push, so the gap needs a push that bypasses it.
8. The note in `CLAUDE.md` now says what it is: three working rules the head adds on Will's words, agent-recorded and reversible by his "undo". His words are being entered in the ledger under tracker #232.
9. This file and TESTING.md no longer say the check "checks what GitHub checks": it checks three things; the rest is seen only by waiting.
10. The workflow lint also reads `.yaml` files and ignores commented lines. Not done: a schedule for the Proof workflow, so drift of the runner image, the toolchain installer or Mathlib's prebuilt files is noticed only at the next change to the proofs.

Tests: `test_check_ci_parity.py` 14, `test_push_main.py` 13 (a stand-in for `gh` scripted call by call: unreadable before the push; no run; only a filtered workflow's run; unreadable after the push; a run that starts late; failed; cancelled; still in progress; a refused push; failing local checks; trailing whitespace; run from the root folder). Both are in `make check`.

## Checks

Local exit codes for each commit are in this file's sections above and in the tracker issue's notes; GitHub's are in the table above.
