# RUNBOOK: the second-reader replicate, restarted under Amendment v4.0 (tracker #95; the change is tracker #96)

Built to Amendment v4.0 as reviewed: v4.3, commit `c16dc53` (NOT IN FORCE when this was written). Every command runs
from this folder with the system `python3` (3.9.6 at `/usr/bin/python3`) in isolated mode. Only (d) and (e) make
calls, and each refuses without a `--word <commit>` that passes the guard. `git add` and every commit are the head's.
There is no capture step: the Sonnet template, `template_diff.txt` and the capture log stand as committed at 6056d7b
(A4.2), and `stage_reasons('capture')` refuses because the template exists.

```bash
cd /Users/agent/Documents/obelisk/obelisk-repo/.claude/worktrees/obelisk-head-2-a53011/records/runs/20261028-second-reader-run
```

## What the guard checks before every call (S1, A4.5)

`runloop.guard` refuses, with no call and the reasons printed (exit 2), unless all of these hold:
- the `--word` commit is in HEAD's history, step 0 passed, the step's frozen inputs are committed and unchanged;
- every pin in `hashes.json` holds: 38 files by sha256 and git blob (now with predictions96.md, the capture log and
  the stopped run's two logs), 2 files absent, 16 R2 scripts by sha256; the key through git only; `hashes.json`
  committed; #92's folder clean;
- at the word commit, PROTOCOL.md's "## Amendment v4.0" block starts with exactly
  `AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)`, once in the file on a line of its own; the candidate's NOT IN FORCE
  line does not pass;
- HEAD's v4.0 section (heading to end of file) is byte-identical to the word commit's;
- the in-force commit (the first in HEAD's history whose v4.0 block starts with the line) differs from its parent and
  from the reviewed state `inforce.REVIEWED_COMMIT` (c16dc53, section sha256 `inforce.REVIEWED_SECTION_SHA`
  c8372dc0…fcceb) in that first line only;
- predictions94.md (85373e26…d147) and predictions96.md (`inforce.PREDICTIONS96_SHA`, 5b21e600…a08b) at the word
  commit and at HEAD;
- the lines from "## Amendment v3.0" up to "## Amendment v4.0" are byte for byte 8cef71a's v3.0 section (sha256
  c9bcb808…0e55), at the word commit and at HEAD;
- every R2 script and `hashes.json` committed at the word commit, equal in the worktree, unchanged to HEAD, and equal
  to the v4.0 in-force commit's **with no exception** (no key move under v4.0; review96 finding 2);
- the stage's needs (`runloop.stage_reasons`):
  - gate and reads: `gate_log-run1-stopped.jsonl` (3201f1c5…2ded) and `stops-run1-stopped.jsonl` (6594194b…12ee)
    present with those sha256 values and committed at the word commit (A4.4); the template written by the last
    capture record, and the template, `template_diff.txt` and the capture log committed at the word commit;
  - gate: `gate_log.jsonl` and `stops.jsonl` absent or empty at the word commit, and in the worktree unless this run
    logged a pause (a resume); the gate restarts from scratch;
  - reads: also `gate_result.json` committed at the word commit.

## The order (A4.6, review96 note 8)

1. **Done:** the v4.0 text through v4.3 (`c16dc53`, the reviewed state), predictions96.md and brief96.md committed;
   the six stopped-run files already committed under their `-run1-stopped` names (118900b, 393d98f; v4.2 A4.4 records
   that this was before the script commit). Do not move anything again, and do not restore the committed v3.0
   scripts in the worktree: until the script commit lands, no calling script is run.
2. **The head commits ratchet's script change at once (S; first pass 863d9cd, this final pass next)**, everything in this folder as it stands: the scripts,
   `hashes.json` (pinned at c16dc53), DIFF.md (against 8cef71a), the test and dry-check outputs, RUNBOOK, STATUS,
   RESULTS. `inforce.py`'s three constants are already set to the reviewed state (c16dc53, c8372dc0…fcceb,
   5b21e600…a08b); nothing is left for the head to set unless the text changes again.
3. **starscream reviews S** (DIFF.md: every changed script against 8cef71a; the tests' output). Errata are a further
   commit, re-pinned (`python3 -I pin_inputs.py`), retested, `make_diff.py` rerun, and rechecked the same way.
4. **If the v4.0 text changes after c16dc53** (a further erratum): set `inforce.REVIEWED_COMMIT` to the new reviewed
   commit, `REVIEWED_SECTION_SHA` to `python3 -I -B -c "import inforce as I; print(I.section_sha('<commit>'))"`, and
   `PREDICTIONS96_SHA` if predictions96.md changed; then re-pin, rerun the tests and `make_diff.py`, and commit.
5. **Tests:** `~/.venvs/obelisk/bin/python -m pytest test_runner.py test_r2.py -q -p no:cacheprovider` must end
   `106 passed`. No test makes a call.
6. **Dry checks:** `python3 -I -B dry_checks.py > dry_checks-output-5.txt 2>&1; cat dry_checks-output-5.txt` must end
   `dry checks: PASS` (claude --version 2.1.311; the command differs from #92's in the model and the two settings keys
   only; CALLS_SPENT 2, cap 1,076).
7. **The head gives Will A4.W, then commits the in-force line (I):** the v4.0 block's first line becomes exactly
   `AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)`, nothing else in the section changes, the commit message names
   the reviewed state and that A4.W was given. No R2 script changes in I.

## (d) the reader gate from scratch: 40 calls at version 1, at most 64; `--word` = I

```bash
date -u +%Y-%m-%dT%H:%M:%SZ > gate-run-start.txt
python3 -I gate.py --word <I> > gate-stdout.txt 2>&1; echo "exit $?" >> gate-stdout.txt; cat gate-stdout.txt
```

- Before any call: every version-1 item's prompt and text against R1's call on the same item.
- **The first call is dispatched alone (S0).** If its request check fails against the kept template (any key, the
  budget figure included), or any other condition breaks on it: no further call; the record's `request_check` holds
  `diffs`, one masked diff per differing key (or the withheld sentence); the head reads it, then Will. No restart and
  no recapture without Will's word.
- Every call record carries the command (with the settings string) and `total_tokens_reminder`,
  `total_tokens_reminder_budget`; its clock records carry `run: 2` (the two earlier clock lines, without `run`, are
  the capture and the stopped first run).
- Then A3.3 as written: G0 pass, the probes, the gate verdict; a pass only under version 2 or 3 holds (S6); later
  breaks are S5. Pauses: rerun the same command within 2 hours of the logged reset time.
- The head commits the gate's outputs.

## (e) the reads: 872 calls; `--word` = the commit recording the new gate result

```bash
date -u +%Y-%m-%dT%H:%M:%SZ > reads-run-start.txt
python3 -I reads.py --word <commit of the gate result> > reads-stdout.txt 2>&1; echo "exit $?" >> reads-stdout.txt; cat reads-stdout.txt
```

- **Before step 2:**
  - the time projection: the counted seconds plus the gate's median latency × 872 / 4. Over 8,640 s, it prints
    `STOP before step 2, no essay read` and writes a `projection` stop (S7, returns to the head);
  - then every read's prompt and text are checked against R1's call on the same item.
- **Done (exit 0):** `reads: {'step2': 'done', 'step3': 'done'}`.
- **Stopped (exit 1):** `broken`, `cap`, `time` or `outage_unresolved`: INCOMPLETE, nothing rerun (S8, S9).
- **Paused:** rerun the same command within 2 hours of the logged reset time.
- **Exit 3:** S12.

## (f) the verdict for R2, then the side-by-side report: no call

```bash
python3 -I verdict.py > verdict-stdout.txt 2>&1; echo "exit $?" >> verdict-stdout.txt; cat verdict-stdout.txt
# the head commits verdict_report.txt, then:
python3 -I compare.py > compare-stdout.txt 2>&1; echo "exit $?" >> compare-stdout.txt; cat compare-stdout.txt
```

- **verdict.py**
  - Its first lines are the reads log's sha256 and its records by model.
  - `STOP, no verdict (S11)` if the log is R1's or names another model.
  - Then #92's order: stops first; the plan check; the pins (and #92 clean); the key.
  - Beside R2's lines: the notional cost sum and the Claude Code versions (with the stopped first run's call, and its
    own line "the stopped first run: 1 call, counted, not scored"), the template sha256, every pause with its reset and
    resume times (a resume over 2 h late is named a deviation), and A4.1 (d)'s sentence on the two settings.
- **compare.py**
  - It refuses (exit 2, nothing written) on a pin, an R1 log or another model in R2's log, or reads that do not
    reproduce a committed governing line.
  - If R2 has no verdict, it writes R1's line, the reason and the row name `no second reading`.
  - Otherwise it writes the full A3.6 report, with A3.6 (h)'s row printed verbatim in every column, A3.0's list with
    items 9-10, and A4.1 (d)'s sentence after R1's lines.
  - It refuses unless R2's `verdict_report.txt` is committed at HEAD as it stands (A3.5, review95 F5), so the head
    commits R2's verdict first.
- **Identity check (A3.2 (f) 1):**
  `python3 -I verdict.py --identity ../20261028-direction-check-run/reads_log.jsonl --out /tmp/<scratch>.txt`. The
  `--out` file must be outside this folder and #92's. The test `test_T5_identity_mode_…` runs it.

tracker #95; tracker #96
