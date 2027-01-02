# Review of Amendment v4.0 (tracker #96)

```text
tracker: #96 (the amendment and the script change; the run is #95)   owner: quintus-prime   reviewer: starscream
reviewed: commit 608a049. In PROTOCOL.md: line 1, the top block's lines 10-11, and the "## Amendment v4.0" section.
  Also predictions96.md and brief96.md. DIAGNOSIS.md (b45337e) was read for its §3.2 code path, §5 and §6.
not reviewed: ratchet's uncommitted script edits in records/runs/20261028-second-reader-run/ (the M files; to be
  reviewed once committed). I looked only at which files they touch and at the staged renames.
verdict: PASS WITH CHANGES (10 findings: 4 minor, 6 notes). No call, no claude process, no commit.
probe: review96-probe-pins.py / .out (git and file reads only).
file: this is a new review96.md, not an appendix to review94.md.
```

## What I rebuilt

- **A4.5 item 7.** 8cef71a's v3.0 section, read as `inforce.section` reads it, has **627 lines** and sha256
  **c9bcb808d80f64e4ffe7a755e68a8d621ac81426d17470b96ddad5fe64d50e55**, as the owner reports. In 608a049, the lines
  from the v3.0 heading up to, not including, the v4.0 heading are byte-equal to it. The one empty line before the
  v4.0 heading takes the place of the old file's final newline.
- **The in-force lines.** `AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)` appears on a line of its own 0 times. The
  candidate's first block line starts `AMENDMENT v4.0 STATUS: NOT IN FORCE (tracker #96)`. The v3.0 in-force line
  appears once, as history.
- **The six stopped-run files.** All six sha256 values in A4.4 match the files as ratchet has now moved them. In the
  worktree, `gate_log`, `stops`, `gate-stdout` and `gate-run-start` are already staged as renames, and
  `gate_report-run1-stopped.txt` and `gate_result-run1-stopped.json` are untracked. The committed `stops.jsonl` holds
  the one broken stop, and `clock.jsonl` holds 4.335 s plus 2.638 s.
- **The setting string.** The committed `BUILTIN_OFF` is compact JSON (`separators=(',', ':')`). Both R1's logged
  calls and the stopped R2 call carry `{"enabledPlugins":{…}}` in exactly that form. A4.1 (a)'s string is that string
  plus `,"totalTokensReminder":"padded-countdown"`, so T12 is satisfiable.
- **The token line.** `<total_tokens>15000000 tokens left</total_tokens>` is in both R1's `preamble.json` and the kept
  Sonnet template. Under the setting, a matching request makes R2's block equal R1's apart from the model line, as
  the committed `template_diff.txt` shows.
- **Arithmetic.** CALLS_SPENT 1 + 1 = 2. The cap is min(1,077, 1,076) = 1,076, and 2 + 1,076 = 1,078. Across both
  readers 921 + 1,078 = 1,999. Expected use 914, at most 938 before retries, headroom 140. All correct.
- **predictions96.** The four ways S0 can fire (a2-a5, 11-26%) add up to 1 − a1 (10-25%). Every row has odds and a
  basis, and a1 at 83% is presented as inference. The predictions94 rows it lists as scorable are listed only;
  predictions94.md is unchanged (85373e26…d147).

## Sound as written (no finding)

- **Authority.** W-046's words and binding cover the following:
  - the one `--settings` key;
  - the reissued amendment with its own line and guard;
  - the restart from scratch;
  - the two calls counted;
  - the stopped run kept.

  The other additions are marked as the head's: the budget reading, the stopped-run hash check and the
  usage-window choice. The one exception is finding 10.
- **The setting.** It is rightly described as a host setting about the harness's own text, not an instruction to the
  reader. DIAGNOSIS §3.2 shows `snn().explicit` taking the setting ahead of client data, with the same mode,
  "padded-countdown", that R1's calls got by default. The same mode gives the same line and the same message shape.
  It was honoured under `--setting-sources ''` for the plugin key, and S0 tests that it is honoured for this key too.
- **If the budget figure varies,** the text no longer matches and the call stops (S0, S5, S8). A4.1 (e) states this
  and keeps A3.1 (e)'s F14 allowance for the head's reading of a diff only, which is correct.
- **The kept template and no recapture.** The warm stopped call differed from the cold capture in
  `system_message_0` only. So the request values recorded at the cold capture (thinking, max_tokens 128000, betas
  and the rest) are the warm values too, and a recapture would only lose the line.
- **S0.** It stops on any mismatch at the first call, keeps the masked diff, and has no restart or recapture without
  Will's word. Right, and it returns to the head, then Will.
- **The no-reuse rule.** No script reads a score from a `-run1-stopped` file. The restart is W-046's word, not a
  rerun under S5. The stopped call failed on a request condition before scoring, so the restart cannot select on its
  answer.
- **The v4.0 guard (items 1-8) is satisfiable** by this ordinary sequence:
  1. the final v4.x text and predictions96.md are committed (R);
  2. ratchet pins R's v4.0 section sha256 and predictions96.md's sha256 in `inforce.py`, and the scripts are
     committed (S, after the text is final) and reviewed;
  3. the in-force commit I, whose parent is S and whose section equals R's apart from line 1;
  4. the move committed, at S or later (finding 5);
  5. the gate under `--word I` or the move commit.

  Items 1-3 and 7 hold by construction, items 4-5 by the pins, and item 6 because the scripts are unchanged since I.
- **S2 and S3 void.** Right, since there is no capture and no new diff.
- **The joint-outcome and side-by-side rules are untouched.**
- **The owner's two additions are accepted:** six files rather than four, since `gate_result.json` is what the
  reads stage keys on, and both logs pinned by sha256 so CALLS_SPENT cannot fall to 1.
- **No wait for the usage window: fine.** A3.8's pause and 2-hour resume rules cover it. The five-hour window
  resets at 02:10Z, so the head should be reachable then if a pause comes.

## Findings, by severity

**1. (minor) A4.0's claim that the v3.0 guard "refuses every `--word`" once this section is committed is wrong.**
- The text: "HEAD's v3.0 section differs from that of any v3.0 word commit, so the v3.0 guard refuses every
  `--word`: no call can be made under v3.0 from the first commit of this text, in force or not".
- That holds for words before 608a049. For a word at or after it, the v3.0 section read to end of file is the same
  at the word and at HEAD. The probe ran the committed v3.0 `inforce.word_reasons('608a049')` and it returns **no
  reason**.
- What really blocks the old code:
  - its own script check, once ratchet's changes are committed, because the old scripts then no longer exist;
  - until the move, the committed `stops.jsonl` ("stopped earlier").
- The exposure: a commit that moves the stopped-run files **before** the script changes, with the old scripts still
  committed, would let the old `gate.py` start a fresh gate without the setting, under v3.0's counting.
- Smallest change: correct A4.0's sentence to this mechanism, and require the move to be committed in the same
  commit as ratchet's reviewed script changes, or later, never before (see finding 5).

**2. (minor) Guard item 6 keeps v3.0's key-move exception, although v4.0 has no step (c).**
- The text: "with the one exception v3.0 had (the head's key move at (c) …)".
- Under v4.0 the (c) decision stands (no key moved, A4.2), and nothing authorises a later move. The exception would
  still let a request key move to presence-only in any commit after the v4.0 in-force commit, between the gate and
  the reads for instance, with no review. That loosens the per-call check.
- Smallest change: item 6 reads "with no exception: the (c) decision of v3.0 stands and no key moves under v4.0", and
  T1 (v4.0) adds that case as refused.

**3. (minor) A4.6 (a)'s closed list of script changes leaves out two files ratchet is already changing.**
- `git status` shows `dry_checks.py` and `mock_reader.py` modified, alongside the listed files.
- `dry_checks.py` checks that "the command line differs from #92's only in the model", so it has to change for the
  setting.
- `mock_reader.py` is a test helper that "the tests" arguably covers.
- Smallest change: add both to the list, `dry_checks.py` as its own item ("the command check allows A4.1 (a)'s key
  too"). That way the review of the scripts has a complete list to check against.

**4. (minor) A4.W states an inferred cause as fact.**
- The text: "The cause was in the program, not in the check or in the reader: the very first test call made the
  program download a setting …".
- DIAGNOSIS §7 and A4.0 both say the cause is "inferred, not seen", and predictions96 a1 gives about one chance in
  six that the first call still does not match.
- Smallest change: "As far as we can tell without making another call, the cause was in the program …". The rest of
  the paragraph is honest and free of labels Will did not make up.

**5. (note) Where the move fits in the order.**
- A4.6 (d) puts the move of the six files "at the in-force commit or in a later commit". Ratchet has it staged now,
  together with the uncommitted script edits.
- Committing both in one reviewed commit before the in-force commit is safe, because the scripts are then the new
  ones. It is also the order finding 1 needs.
- Smallest change: (d) "at ratchet's reviewed script commit or later, never before it".

**6. (note) The notional cost and version lines beside R2's verdict will leave out the counted stopped call.**
- `verdict.beside_r2` reads the capture, gate and reads logs, so the counted stopped call (0.007168, 2.1.311) will
  be missing.
- A4.4's "no score is read" does not forbid listing its cost and version. Print it as "the stopped first run: 1 call,
  counted, not scored", so the sum matches CALLS_SPENT.

**7. (note) The budget figure, without a pin (the head's decision).**
- The decision is defensible and correctly marked. Its cost: a server change of the budget during the reads ends
  the replicate INCOMPLETE (S8), with no rerun.
- A second key, `"totalTokensReminderBudget":15000000`, would make the figure equal R1's by construction. It would
  add no text R1's calls lacked, only the means by which their text is matched.
- My view is to pin it, because the first setting is already the departure that has to be named. It remains the
  head's call.

**8. (note) The pins in `inforce.py` can only be written after the text is final.**
- `inforce.py` must pin the reviewed v4.0 section's sha256 and predictions96.md's sha256. Both are known only once
  this review's errata and the recheck are committed.
- So ratchet's `inforce.py` and the script review come after the recheck commit, as in the sequence above.
- RUNBOOK should name that order.

**9. (note) No unnamed change to the first run or to v3.0's rules.** A4.8 lists every change. The only addition
beyond W-046's items is finding 10's.

**10. (note) A4.3 (the masked diff, the capture's `usage`) and A4.4's renames are beyond W-046's words.**
- Both are sensible record-keeping, and W-046's "nothing else changes" list does not cover them.
- They are not marked as the head's. Mark them "[head's judgement, provisional; Will may reverse]", as A4.4's hash
  check already is.

## What I could not check

- Whether 2.1.311 honours `totalTokensReminder` from `--settings` under `--setting-sources ''`. That needs a call,
  and S0 is the test.
- The effect of `silent_turn_reminder`.
- ratchet's uncommitted script edits, which will be reviewed once committed.
- The v4.0 guard's behaviour in code, since it is not written yet.
- The tracker.

REVIEW: pass with changes (10 findings)

tracker #96

---

## Recheck: Amendment v4.1 at 393d98f (tracker #96)

```text
rechecked: commit 393d98f against 608a049 (PROTOCOL.md's v4.0 section and top lines; brief96.md), plus that commit's
  changes in the run folder. Only what changed.
verdict: PASS WITH CHANGES (3 findings: 1 minor, 2 notes). Every finding of the review is closed, as asked or
  acceptably. The minor is new: the commit itself breaks the order rule v4.1 adds. No call, no commit.
```

**Still holding at 393d98f:**
- A4.5 item 7: the v3.0 text up to the v4.0 heading is byte-equal to 8cef71a's section.
- The exact v4.0 line appears 0 times on a line of its own, and the candidate line is unchanged.
- predictions96.md is unchanged, sha256 5b21e600…a08b.

**The review's findings:**

| # | closed? | how |
|---|---|---|
| 1 | closed in the text | A4.0 now states the real mechanism: the old guard accepts words at or after 608a049; what blocks the v3.0 scripts is `stops.jsonl`, then their own script check. A4.0, A4.4 and A4.6 (d) require the move "in ratchet's reviewed script commit or later, never before it". But see R1. |
| 2 | closed | Item 6 is "with no exception". T1 adds a key-list change after the in-force commit, a move toward presence-only included, as refused. |
| 3 | closed | `dry_checks.py` and `mock_reader.py` are now items 7 and 8. See N2. |
| 4 | closed | A4.W: "As far as we can tell without making another call, …". |
| 5 | closed | Covered by finding 1's wording. |
| 6 | closed | The stopped call's cost and version are listed beside R2's verdict as "counted, not scored". |
| 7 | applied on the head's decision | See below. |
| 8 | closed | The order is written into A4.6 (a). See below. |
| 9 | nothing needed | |
| 10 | closed | The masked diff and the renames are marked as the head's. |

On finding 7:
- The string is the plugin JSON plus `"totalTokensReminder":"padded-countdown","totalTokensReminderBudget":15000000`.
- A4.1 (a′) says why, says the text the reader sees is unchanged, and names the route it does not close (a
  per-model `tengu_rippling_tulip`).
- The A4.1 (d) sentence names both settings, A4.W says "with the same number in it the first reader saw", and
  predictions96 is rightly left unedited, with the scorer noting a4 and a8.
- One risk: if 2.1.311 rejected an integer here and ignored the whole `--settings` string, the plugins would come
  back on and the first call would break. S0 would catch that before any essay.

**The order is consistent with the guard.** The sequence is:
1. R: the recheck commit (or a v4.2 commit), which leaves the v4.0 section final;
2. ratchet writes R's v4.0 section sha256 and predictions96's sha256 into `inforce.py`;
3. S: the scripts are committed, and I review them;
4. I: the in-force commit, whose first parent has the same section as R;
5. the gate under `--word I`.

Item 3 holds against both the parent and R, item 6 because the scripts at I are frozen from S, and item 8's
stopped-run logs are committed with their hashes. A v4.2 limited to R1's sentence just becomes R. Its section sha256
is the one `inforce.py` pins.

### Remaining

**R1. (minor) 393d98f itself commits the move of all six stopped-run files, before ratchet's script commit.**
- `git ls-tree 393d98f` shows the four renames and the two new `-run1-stopped` files. `stops.jsonl` and
  `gate_log.jsonl` are gone from HEAD.
- Meanwhile the committed scripts are still the v3.0 ones, and ratchet's edits are uncommitted.
- That is exactly the order A4.0, A4.4 and A4.6 (d) now forbid ("never before it"). The finding-1 exposure is live:
  the committed v3.0 guard accepts `--word 393d98f` on its text checks, and with `stops.jsonl` gone nothing in the
  old `gate.py` refuses a fresh start.
- Today the only thing blocking a call is that the worktree's scripts differ from their committed blobs. If anyone
  restored the committed scripts (`git checkout -- .`, `git stash`) and ran `gate.py --word 393d98f`, the old code
  would start a gate without the setting. Its first call would stop on the missing line, but it would be a third
  call that v4.0's CALLS_SPENT does not count, plus a new `gate_log.jsonl` that v4.0 requires absent.
- No harm has occurred: no call was made.
- Smallest change, all of it:
  - one sentence in A4.4 (a v4.2): "The move was committed at 393d98f, before ratchet's script commit; from 393d98f
    until that commit no calling script is run and the worktree's script edits are not reverted";
  - ratchet commits S without restoring the old scripts;
  - S follows R promptly.
  
  The guard needs no change: it checks only the stopped logs' presence and hashes, and that `gate_log.jsonl` and
  `stops.jsonl` are absent.

**N1. (note) A typo in the predictions96.md hash.** The amendment's header block gives predictions96.md as
"5b21e600…f08b". The file, the A4.9 text and the commit message all have …a08b. Fix it in the same v4.2.

**N2. (note) `pin_inputs.py` is also modified in the worktree but is not on A4.6 (a)'s closed list.** It writes
`hashes.json`, which item 9 names. Either add it as its own item or have ratchet revert it. I will check it against
the list when the scripts come.

REVIEW: pass with changes (3 findings)

tracker #96

---

## Review of the v4.0 scripts at 863d9cd (tracker #96)

```text
reviewed: commit 863d9cd, the run folder's scripts against their blobs at 8cef71a, built to v4.2 (4e963eb). I made my
  own diffs rather than relying on DIFF.md.
also confirmed: 4e963eb (v4.2) applies exactly my v4.1 recheck's three edits (the A4.4 sentence on what happened, the
  …a08b hash, pin_inputs.py listed). Its v4.0 section's sha256 is 11d6afba…1f39, equal to the pinned
  REVIEWED_SECTION_SHA, and HEAD's section is the same.
verdict: PASS WITH CHANGES (3 findings: 2 minor, 1 note). No call; no claude process; no commit.
probes: records/runs/20261028-second-reader-run/review-probe-maskdiff.py / .out (made-up bodies only).
```

**Reruns.**
- **Tests:** `~/.venvs/obelisk/bin/python -m pytest test_runner.py test_r2.py -q -p no:cacheprovider` gives **106
  passed** (52.7 s). That includes the mock pipeline driver under `/usr/bin/python3 -I -B`, in both modes.
  - The restart mode (T15) runs a first gate that stops at its first call, then the move, then a fresh gate of 40
    calls and 872 reads, then the verdict and compare: 1 + 1 + 40 + 872 calls in all.
  - It asserts no write outside the folder and `/private/tmp/obelisk95-*`, no `claude` process, `key.jsonl` never
    opened, and the e-mail in no output.
  - Afterwards `git status` was clean and no temp folder was left.
- **Identity test:** `verdict.py --identity` on R1's log, diffed against #92's report, differs only in the header and
  footer and the three cut phrases. Every verdict line is byte-identical. The new beside-R2 lines are not reached in
  identity mode.
- **compare on R1 against itself:** κ 1 under rule B (chance 0.524) and under rule A (chance 0.334), as before.
- **The guard at HEAD,** read-only with `gate.py`'s own arguments, refuses:
  - `--word HEAD`: not in force, 0 exact lines, no in-force commit;
  - `--word 8cef71a` and `--word 6056d7b`: no v4.0 section, every changed script differs, the stopped logs not
    committed there.
- **Calls:** CALLS_SPENT is 2 and the cap is 1,076.

**Against A4.1-A4.7 (what holds).**
- **`reader_call.py`.** `BUILTIN_OFF` is byte-equal to A4.1 (a)'s exact string, both keys included, compact.
  `command()` and `child_env()` are otherwise unchanged, so the settings string is the only change to the command
  line. Each call record adds `total_tokens_reminder` and `total_tokens_reminder_budget`, both parsed from the logged
  command.
- **`request_check.py`.**
  - The reasons list is computed exactly as before. The diff is built only when a `diffs` dict is passed, and an
    exception there gives a withheld sentence, never a changed verdict.
  - Each diff has context 1, at most 120 lines and 4,000 characters, and is masked again.
  - The withhold check is wider than A4.3, which is good: it also catches any `@` between non-space characters, the
    e-mail's domain, the cwd's folder name and the billing ids.
- **`capture_sonnet_template.py`** logs `usage` (T14). The capture stays refused because the template exists.
- **`runloop.py`.**
  - `calls_spent` = capture records + every `gate_log-run*-stopped.jsonl` record.
  - `stopped_reasons` checks both logs at their A4.4 sha256 and committed at the word.
  - `fresh_reasons` requires `gate_log.jsonl` and `stops.jsonl` empty or absent at the word, and in the worktree too
    unless this run logged a pause, which is the A3.8 resume.
  - Clock records gain `run`.
- **`inforce.py`.**
  - The v4.0 heading and exact line are tested as the first block line; the candidate line fails, and the line must
    occur once.
  - HEAD's v4.0 section must equal the word's, and the in-force commit must be one line apart from its parent and
    from the pinned reviewed section.
  - Both predictions files are pinned at the word and at HEAD.
  - The v3.0 text up to the v4.0 heading must equal 8cef71a's section (sha c9bcb808…).
  - Scripts at the word must equal the in-force commit's byte for byte, with **no** exception.
  - The three head's constants refuse while unset.
- **`verdict.py` and `compare.py`.**
  - `SETTING_SENTENCE` is A4.1 (d) of v4.2 verbatim, whitespace-normalised.
  - It is printed beside R2's verdict and beside R1's line in compare, after it when R2 has no verdict.
  - Items 9 and 10 are added to A3.0's list.
  - The stopped call appears as "counted, not scored", with cost and version only.
- **`dry_checks.py`'s `command_check`** accepts the model and the settings string differing only by the two keys, and
  refuses anything else (T12).
- **`mock_reader.py`** gains two faults, `pin_inputs.py` adds predictions96, the capture log and the two stopped logs,
  and `gate.py`, `reads.py` and `inputs.py` are unchanged.
- **No path calls before the guard.** The calling entry points are unchanged and still guard first. No calling script
  opens `key.jsonl` or `stands.json`; the pipeline asserts it.

**Ratchet's three flags, judged.**
- **(1) `make_diff.py` changed but is not on the closed list.** It is record-making only: it writes DIFF.md, which
  item 9 names, and no step runs it. The head's lean is right: add it in a v4.3 (finding 1).
- **(2) The stopped log is opened by `runloop.stopped_logs`,** for the count, and by `verdict.beside_r2`, for its cost
  and version. That is what A4.4 v4.1 (note 6) requires. T15's sentence "`verdict.py` and `compare.py` never open
  them" now contradicts A4.4. The code is right; T15's wording is not. compare.py does not open them (finding 1).
- **(3) The extra record fields and the wider withhold check:** all record-keeping, or stricter than the text. They
  should be named in the same v4.3 (finding 1).

### Findings

**1. (minor) v4.3: name what the scripts do beyond A4.6 (a)'s closed list, in one paragraph.**
- Add `make_diff.py` (DIFF.md against 8cef71a; record-making) to the closed list.
- Reword T15 to "`compare.py` never opens them; `runloop.stopped_logs` reads them for their record count and
  `verdict.py`'s beside-lines for the stopped call's cost and version only; no score is read from them".
- Name as record-keeping: the per-call `total_tokens_reminder` and `total_tokens_reminder_budget` fields, the `run`
  field on clock records, and the withhold check's wider kinds (any `@`, the domain, the cwd's folder name, the billing
  ids).
- This is text only. Then the three constants are reset to the v4.3 commit, and the scripts re-pinned and committed
  with finding 2's fix.

**2. (minor) The masked diff can keep the e-mail's local part.**
- With the e-mail written in standard form, everywhere I tried (in the environment block, in a parameter value, even
  inside the cwd), it is masked or the diff is withheld. Probe cases 1, 6 and 7 leak nothing. URL-encoded and
  full-width `@` forms are caught by the domain check (cases 2-3).
- But if a differing key carries the local part without a recognisable domain, the kept diff holds the local part:
  "mock.reader (at) example dot org" (case 4) or the bare "mock.reader" (case 5). The harness never writes the
  address that way, but the review question was "can never carry the e-mail".
- Smallest change: `survivors()` also reports "an e-mail address" when any address's local part of 4 or more
  characters is in the text. Add T13 cases for the bare local part and for the spaced form.

**3. (note) `inforce.py`'s module docstring still says "the key move at (c) excepted, as before".** The code and the
comment above `scripts_reasons` say there is no exception. Fix the docstring with finding 2's commit.

**The sequence is satisfiable as planned.**
1. The v4.3 text commit becomes the reviewed state.
2. ratchet sets `REVIEWED_COMMIT` to it, `REVIEWED_SECTION_SHA` to `section_sha(<v4.3>)` and `PREDICTIONS96_SHA`
   (unchanged), applies findings 2 and 3, re-pins `hashes.json`, runs the tests, and makes the script commit.
3. I confirm the diff.
4. The head gives Will A4.W and makes the one-line in-force commit, which touches no script.
5. The gate runs under `--word <in-force commit>`.

Along that sequence the guard's conditions hold:
- items 1-3: the in-force commit is one line apart from its parent and from v4.3;
- items 4-5: both predictions pins;
- item 6: the scripts are frozen at the in-force commit;
- item 7: the v3.0 text is untouched;
- item 8: the stopped logs are committed with their hashes, and `gate_log.jsonl` and `stops.jsonl` are absent at the
  word and in the worktree;
- the stage needs: the template, diff and capture log are committed (6056d7b).

**What I could not check:**
- whether 2.1.311 honours both keys under `--setting-sources ''`, and in particular the integer budget (S0 tests it);
- the guard on a real in-force commit (that needs a commit; T1 covers it on a made-up repository);
- `dry_checks.py` itself, which runs `claude --version`;
- DIFF.md line by line (I diffed myself instead);
- the tracker.

REVIEW: pass with changes (3 findings)

tracker #96

---

## Diff confirmation, before the in-force commit (tracker #96)

Checked at HEAD 92e418d, against 863d9cd and the v4.3 text c16dc53. No call, no commit.

**The diff against 863d9cd contains only the asked changes.**
- `inforce.py`: the three constants are reset to c16dc53, and the stale "(the key move at (c) excepted)" line in the
  docstring is gone.
- `request_check.survivors()`: one added set, the local parts of 4 or more characters, plus its `any()` term and the
  docstring.
- `test_r2.py`: three T13 cases.
- `hashes.json`: only `pinned_at_commit` and the three changed scripts' sha256 values.
- The rest is the docs, the test output, and my own `review-probe-maskdiff.py` and `.out`, which are excluded from
  the pins.
- c16dc53's v4.3 text adds exactly finding 1's paragraph: `make_diff.py` on the list, T15 reworded, and the record
  fields and wider withhold check named. One small slip: it calls the per-call fields "`total_tokens_reminder` (the
  two settings values)", when the records carry two fields, `total_tokens_reminder` and
  `total_tokens_reminder_budget`. That is wording only, not worth another round; RESULTS can name both.

**The pins.**
- `section_sha('c16dc53')` equals `REVIEWED_SECTION_SHA` (c8372dc0…cceb), and HEAD's v4.0 section is the same.
- The v3.0 text is intact at HEAD (8cef71a's bytes).
- `inputs.verify()` is clean.
- CALLS_SPENT is 2.

**Tests:** 106 passed (52.2 s), including both mock-pipeline modes under `/usr/bin/python3 -I`.

**My probe, rerun:** none of the eight cases keeps any form of the mock e-mail now. The spaced form and the bare
local part are withheld as the fix intends.

**The guard refuses at HEAD.** Read-only, with `gate.py`'s own arguments and `--word HEAD`, it gives three reasons:
not in force, 0 exact lines, and no in-force commit.

**Noted:** an untracked `dry_checks-output-5.txt` has appeared in the run folder; I did not make it. It is not a
script, so it does not touch the pins. The head should commit it or remove it before the in-force commit, so the
record is clean.

**GO for the in-force commit,** on these conditions:
- it replaces only the v4.0 block's first line with `AMENDMENT v4.0 STATUS: IN FORCE (tracker #96)`;
- it touches no R2 script;
- A4.W is given to Will first and recorded;
- the gate then runs under `--word <that commit>`;
- the first call goes alone and is checked (S0).

REVIEW: pass (diff confirmation: GO for the in-force commit)

tracker #96
