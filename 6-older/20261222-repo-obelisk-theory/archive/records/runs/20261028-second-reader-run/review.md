# Review: the second-reader runner, before any call (tracker #95)

```text
tracker: #95 (the run; the amendment is #94)   owner: ratchet   reviewer: starscream (not an owner)
reviewed: commit 3abcc2b (records/runs/20261028-second-reader-run/, the whole folder), against Amendment v3.0 as
  reviewed at v3.2 (c38147a) and review94.md
verdict: PASS WITH CHANGES (11 findings: 5 minor, 6 notes). Nothing found lets a call through before the guard passes, writes
  outside the folder (apart from the reader's own temp folders), opens the key in a calling script, or stores the
  e-mail. The minors should be fixed and committed before the in-force commit: condition 4 freezes the scripts at
  that commit, as the capture's word.
reader calls: none. No `claude` process of any kind. I did not run dry_checks.py, which runs `claude --version`. No
  web request and no commit.
probes: none written into this folder, deliberately (finding 2: a .py file here makes every pin check refuse). The
  refusal driver lives in the session scratchpad (guardrun.py). The other checks ran inline and are listed below.
```

## What I rebuilt, and how

- **The 88 tests**, run with `~/.venvs/obelisk/bin/python -m pytest test_runner.py test_r2.py -q -p no:cacheprovider`:
  **88 passed in 41.1 s**.
  - Afterwards `git status` was clean, apart from an unrelated untracked folder, and no `/private/tmp/obelisk95-*`
    folder was left behind.
  - The mock pipeline (`test_no_script_writes_outside_its_folder`) runs inside that suite under
    `/usr/bin/python3 -I -B` with an audit hook: capture 1 call, gate 40, reads 872, then verdict and compare.
  - Its assertions cover: writes only to the folder copy and `/private/tmp/obelisk95-*`; no process other than
    `mktemp` and `git`; `key.jsonl` never opened; `stands.json` not opened in capture, gate or reads; the e-mail in
    no output file.
  - I read the driver: it stubs the guard and `verify`, which are tested separately on the real folder.
- **The identity test.** I ran `/usr/bin/python3 -I verdict.py --identity ../20261028-direction-check-run/reads_log.jsonl
  --out <scratchpad>/ident95.txt` and diffed the output against #92's committed `verdict_report.txt`. Only five
  places differ:
  - the header and footer lines;
  - the [F8] clause "(the reviewer: p about 0.16, within chance)";
  - the coin-toss reading after p = 0.084;
  - the reviewer's 1.97 sentence.
  
  Every verdict line, count and [F2] fact is byte-identical. A3.2 (e) allows exactly these five, the third phrase on
  the head's confirmation.
- **compare.py on R1 against itself.** I called `compare.report(INPUT, INPUT, INPUT, identity=True)` in the same
  `/usr/bin/python3 -I -B` process and printed only the summary lines. Results:
  - Rule B: raw agreement 1.000, chance 0.524 (equal to my own figure in review94), κ 1.000; 19 of 19 moved steps in
    the same class.
  - Rule A: raw agreement 1.000, chance 0.334, κ 1.000; 42 of 42.
  - Every Pearson and Spearman coefficient is +1.000. The n values are 70 essays (47 defender, 23 opponent), 672
    paragraphs (461 and 211) and 60 steps.
  - The wording rule prints "The two readers saw the same moves". The joint row is "both AGAINST".
  - Knife edge: the bar's V at W = 60 is 13; one against step fewer gives UNDECIDED and one more AGAINST; federalist-69
    is in 4 of 13 against steps, and without it the verdict is UNDECIDED (W=54 M=13 C=4 V=9). This matches #92.
- **The guard's refusal at HEAD.** The scratchpad driver set `reader_call.SPAWN` to raise and
  `reader_call.CLAUDE` to a missing path, then called `main()` of each calling script. All refused with exit 2 before
  any spawn. The cases:
  - capture with no word;
  - capture with `--word c38147a`: not in force, 0 exact lines, no in-force commit, and every R2 script uncommitted or
    changed at that word;
  - capture with `--word HEAD`: not in force;
  - gate and reads with `--word HEAD`: not in force, no template, nothing committed at the word, and for the reads,
    the gate not passed.
- **The pins.** All 34 entries of `hashes.json` match Amendment v3.2's A3.2 table, by sha256 prefix, for every row
  the table has. The one extra entry is `verify_calls.jsonl` (note 9).
  - The pinned reviewed section is c38147a's v3.0 section: 627 lines, sha256 7930fed2…6091, recomputed. HEAD's
    PROTOCOL.md is byte-identical to c38147a's.
  - `stands.json` and `key.jsonl` are flagged `key`, so the guard checks them through git only.
- **The six changed run scripts, diffed line by line against #92's:** `runloop.py`, `reader_call.py`,
  `request_check.py`, `gate.py`, `reads.py`, `capture_sonnet_template.py`, plus `verdict.py`. I also scanned
  `test_runner.py`'s diff for weakened assertions and found none; the [F7] test now asserts a stricter message.
  `inforce.py`, `inputs.py` and `compare.py` I read in full.
- **v3.2 itself.** The diff from 6f8eb17 to c38147a touches only A3.W's sentence, A3.1 (f), S13 and T4, worded as
  my recheck asked. That is the diff confirmation the recheck required, and c38147a is the right reviewed state to
  pin.

## Against A3.1-A3.10 and S1-S13 (what holds)

- **The guard**, A3.9 (a) items 0-4 plus N1, in `inforce.word_reasons`, `inforce_commit_reasons` and `scripts_reasons`:
  - the exact line is tested as the first line after the ```text fence, and the NOT IN FORCE line fails;
  - the line occurs once on a line of its own;
  - HEAD's section is byte-identical to the word commit's;
  - the first in-force commit is one line apart from both its parent and the pinned reviewed section;
  - predictions94.md has its hash at the word and at HEAD;
  - every R2 script and `hashes.json` is committed at the word, equal in the worktree, and unchanged to HEAD;
  - #92's folder is clean;
  - the stage needs are checked: capture needs no template yet; the gate needs the template, the diff and the
    capture log committed at the word; the reads also need `gate_result.json`.
- **Calls and caps.**
  - CALLS_SPENT is the number of records in the capture log, and the cap is min(1,077, 1,078 − CALLS_SPENT). T2
    shows 1,077 at 1 and 1,076 at 2.
  - The R1 per-item check runs before dispatch (prompt and text sha256 against R1's call on the same item) for gate
    version 1 and every read. Together with the request check's byte-equality of the system block, that meets
    A3.2 (b).
  - The request check records the masked values of eight keys and compares them on every R2 call (T10).
  - Overage: in use is broken; a successful call with no rate-limit event is broken; a reply-less call keeps
    runloop's rules (v3.2).
  - S13 is exactly "no init event, status `rejected`" (T4).
- **Order and the verdict.**
  - The time projection runs before step 2 only: counted seconds plus the gate's median × 872 / 4, against 8,640 s.
  - The identity mode writes only to a scratch `--out`, and refuses this folder or #92's.
  - R1's log by sha256, or any record naming another model, is refused by both verdict and compare, which print the
    log's sha256 and model counts first (T9).
- **compare.py.**
  - The 3×3 table, raw agreement always with chance and κ, and the moved-both share.
  - Name lists by class only.
  - Correlations over paragraphs read under both readers, with n.
  - The (g) rule with v3.2's fallback.
  - The copied lines are checked against a recount of the governing counts.
  - Nothing size-like is printed. I checked this by reading `corr_lines`, `name_lists` and `counts_lines`, and T8
    scans for it.

## Findings, by severity

**1. (minor) The R2 scripts are frozen against the word commit, not against the in-force commit, so they can
change between the capture and the gate or reads.**
- `scripts_reasons(word)` checks that each script is committed at the word and unchanged to HEAD. But the gate's
  word is "the commit of (c)" and the reads' word is "the commit recording the gate result", each later than the
  in-force commit.
- `hashes.json` can be re-pinned (`pin_inputs.py`). So any R2 script, `request_check.py` included, could be edited
  and re-pinned in the (c) commit, and the gate's guard would pass.
- That is the drift N1 closed for the amendment text. The head's planned one-constant move of a request key (reading
  1) is exactly such a change, and today nothing distinguishes it from any other.
- Smallest change:
  - In `scripts_reasons`, also require every R2 script and `hashes.json` at the word commit to equal the in-force
    commit's.
  - The one allowed exception: in `request_check.py`, only the `VALUE_KEYS =` and `PRESENCE_ONLY =` lines may differ,
    and in `hashes.json` only that file's `r2_scripts` entry.
  - Add a T1 case for each direction.

**2. (minor) `inputs.r2_scripts()` treats every `.py` file in this folder as an R2 script.**
- So `verify()`, which the guard, verdict.py and compare.py all run, refuses as soon as any unpinned `.py` appears:
  "an R2 script without a pin in hashes.json". It does so even uncommitted.
- That includes the reviewer's `review-probe-*.py`, which this review's brief, and the one at (h) after the run,
  put in this folder. A probe written there would stop every step, or the verdict and compare, until re-pinned. A
  re-pin would then be an unreviewed change under finding 1.
- Smallest change: exclude `review-probe-*.py` in `r2_scripts()` (they are not run by any step), with a test; or
  direct reviewer probes elsewhere and say so in RUNBOOK.

**3. (minor) A gate pass only under version 2 or 3 stops before the probes; A3.3 says to stop before step 2.**
- A3.3 runs "then the 28 probes once under the version that passed; the stance diagnostic", and puts the stop
  "before step 2". `gate.run_gate` records the `held` stop straight after G0, before the probes.
- So Will would be asked about a reworded prompt without knowing whether the probes and the stance diagnostic pass
  under it. If he then says yes, the probes run afterwards, as a separate continuation.
- The code is stricter in calls (28 fewer) but differs from the text. RESULTS §1 states the behaviour, but §5 does
  not list it as a reading.
- Smallest change: run the probes and the stance diagnostic under the passed version, then write the `held` stop
  before step 2 (a stance failure is then S4). Or keep the code, and have the head record it as a declared reading
  in RESULTS §5 and in the (d) commit. The first follows the reviewed text.

**4. (minor) compare.py's joint-outcome row leaves out A3.6 (h)'s "what it does not license" column.**
- `JOINT` prints the name, what it licenses and what comes next. It omits, for example:
  - both AGAINST: "that the writers moved the other way ...; that a reader of another family would agree; agreement
    on which steps moved unless (g) says so";
  - split: "that the route is open again; that the essays did not move; that R2 is the better reader";
  - opposed: "that the essays moved our way; that the rule fits".
- It also shortens the licensing text: "(§6 stops, for each reader)" and "the clearest sign that the reader decides
  the answer" are dropped.
- These limits are what keep the report from overreaching. A3.9 (i) hands the row to Will.
- Smallest change: print A3.6 (h)'s row for the outcome verbatim, all columns.

**5. (minor) compare.py does not check that R2's verdict is committed (RESULTS §5, reading 7).**
- A3.5 says "R2's verdict is computed and committed before the side-by-side report is run".
- compare recounts the governing counts, so the governing line cannot be altered. But the copied lines beside it and
  the [F2] block could be edited in an uncommitted file without detection.
- Smallest change: one call, `INP.committed_at('HEAD', [<R2 verdict_report.txt>])`, in `main()`, refusing on any
  reason, with a test.

**6. (note) Reading 1, which request keys are compared by value: accepted, with the head's intent written into
RUNBOOK (c).**
- The a-priori split (`metadata`, `diagnostics` and `thread` presence-only; the other eight by value) is sensible.
- One capture body cannot show which values vary per call. A value-compared key that does vary will break the
  gate's first call. That is S5: no essay is read, but there is no restart without Will's word. So the head's
  reading of `template_diff.txt` at (c) is the only chance to avoid a needless trip to Will.
- RUNBOOK (c) mentions only the presence-only keys' shapes. It should state the head's rule:
  - a value-compared key whose recorded value carries an id-like string (a uuid, a long hex, a timestamp) is moved to
    presence-only;
  - otherwise nothing is moved;
  - the move is one committed change to the two key lines, re-pinned in the (c) commit, with its diff checked by
    starscream before the gate (finding 1 makes this the only change the guard allows);
  - it is named beside both verdict lines.

**7. (note) Reading 6, the verdict's wording: acceptable as built.**
- The module's sentence follows "Reader: R2, claude-sonnet-5-5 ...", so the reader is named.
- If the head wants A3.5's exact words, `verdict.py` may substitute "as the second reader (claude-sonnet-5-5) placed
  them" for "as this reader placed them" on R2's lines only. That is within A3.2 (e)'s "text lines that name the
  reader", and the identity mode is unaffected because it uses R1's string.

**8. (note) Reading 4, "one against step fewer or more", as (M − 1, V − 1) and (M + 1, V + 1): accepted.**
- This is the natural reading: an against step taken as still, or a still step taken as against.
- It matches #92's "one step fewer the other way and the answer would have been undecided". On R1 it gives
  UNDECIDED and AGAINST, as #92 reported.
- The alternative, an against step taken as with, would differ only at the NO COUNT and WITH edges.
- Print the reading in words on the line, not only "(C5)", so the report stands alone.

**9. (note) Code checks beyond the text, all harmless.**
- `verify_calls.jsonl` is pinned (the cost ratio's base), but A3.2 (a)'s table does not list it. RESULTS should say
  so.
- The capture refuses once a template exists (no second capture over a written template), which the text does not
  state.
- `held` and `projection` are added to the final stop kinds.

**10. (note) Readings 2, 3, 5 and 8 are accepted as written.**
- Reading 2: "accepted" means committed at the gate's word.
- Reading 3: the projection uses 872 reads, not "plus retries".
- Reading 5: with no R2 verdict, compare prints the provenance lines and the row name.
- Reading 8: no automatic wait for `resetsAt`, since v3.2 chose the head's 2-hour resume.

**11. (note) STATUS.md and RESULTS.md are stale on the commit.** They say "the second pass is not committed" and
"Nothing is committed", but they are committed at 3abcc2b. Update them when the minors are fixed.

## What I could not check

- Any real call: Sonnet's preamble, its request values, whether a value-compared key varies per call, latency, cost,
  and the real shape of a usage refusal (S13 rests on the documented events and the mock).
- The guard passing on a real in-force commit. Making one would need a commit, which this review may not make. T1
  exercises it on a made-up repository, and the refusals above are on the real one.
- `dry_checks.py`, which runs `claude --version`. I read the installed version (2.1.311) from the package file
  during review94.
- DIFF.md line by line. I made my own diffs of the six changed run scripts plus `verdict.py` and `test_runner.py`
  instead. I did not diff `mock_reader.py`.
- `package/tests` (not touched).
- The tracker (not readable from this session).

REVIEW: pass with changes (11 findings)

tracker #95

---

## Recheck: the third pass at d561a2f (tracker #95)

```text
rechecked: commit d561a2f (diff 3abcc2b..d561a2f: inforce.py, inputs.py, runloop.py, gate.py, compare.py,
  hashes.json, test_r2.py, RUNBOOK.md, RESULTS.md, STATUS.md, DIFF.md). Only what changed.
verdict: PASS WITH CHANGES (1 minor). Findings 1-5 are closed, and the notes are applied. One new minor, a one-line
  fix. With it fixed, nothing remains.
reader calls: none; no claude process; no commit.
probe: review-probe-recheck.py / .out (no call, no write).
```

**Reruns.**
- **Tests:** `~/.venvs/obelisk/bin/python -m pytest test_runner.py test_r2.py -q -p no:cacheprovider` gives **92
  passed** (45.6 s). That includes the mock pipeline under `/usr/bin/python3 -I -B` with its audit hook (capture 1,
  gate 40, reads 872, verdict, compare; no write outside the folder; no `claude` process; `key.jsonl` never opened).
  Afterwards `git status` was clean and no `/private/tmp/obelisk95-*` folder was left.
- **Guard at the new HEAD:** my spawn-disabled driver calls `main()` of capture (no word; `c38147a`; HEAD), gate
  (HEAD) and reads (HEAD). Each refuses with exit 2 before any spawn.
- **My probe in this folder:** `inputs.verify()` returns no reasons with `review-probe-recheck.py` present, so
  finding 2's fix works.

**Findings 1-5:**

| # | closed? | how |
|---|---|---|
| 1 | closed | See below. |
| 2 | closed | `r2_scripts()` skips `review-probe-*.py`, with a test. Shown live with my own probe. |
| 3 | closed | Under version 2 or 3, the 28 probes and the stance diagnostic run under that version. Only if `reader_gate` passes is the `held` stop written, before step 2; a failure there is the plain gate failure (S4). Probe items under a version above 1 are not checked against R1's, correctly, since their text is that version's. |
| 4 | closed, with the new minor below | `JOINT_ROWS` holds A3.6 (h)'s six rows, and all six are byte-present in c38147a's PROTOCOL.md (probe (1), plus a test). Every column is printed, "what it does not" included. |
| 5 | closed | `compare.main()` refuses unless R2's `verdict_report.txt` is committed at HEAD as it stands (`committed_at`), with a test. |

How finding 1 is closed:
- `scripts_reasons(..., inforce=inforce_commit(REPO))` requires every R2 script, and `hashes.json`, at the word
  commit to equal the in-force commit's, except as `allowed_change` permits:
  - in `request_check.py`, only the `VALUE_KEYS =` and `PRESENCE_ONLY =` lines, parsed as literal tuples, with the
    same union of keys and a presence-only set that can only grow;
  - in `hashes.json`, only that file's `r2_scripts` entry and `pinned_at_commit`.
- Probe (2) shows the rule working:
  - moving `betas` to presence-only is allowed;
  - moving `thread` back to value-compared is refused;
  - dropping a key from both lists is refused;
  - code appended to a key line (`; import os`) is refused, because the literal parse fails;
  - any other line changed is refused.

The notes:
- Reading 4 is printed in words on the line.
- RUNBOOK (c) states the key-move rule, its direction, its re-pin and my diff check before the gate.
- STATUS and RESULTS are updated.

**Is the guard satisfiable by RUNBOOK's sequence? Yes, by the code as read.** Write I for the in-force commit, C
for the (c) commit, G for the commit of the gate's outputs and V for the verdict commit.
- **Capture,** word I: the scripts at I equal the in-force commit's trivially.
- **Gate,** word C: C holds the template, `template_diff.txt`, the capture log and any key move with its re-pin. The
  scripts at C differ from I only as allowed. The stage needs (template, diff and log committed at the word) are
  met, and nothing changes from C to HEAD.
- **Reads,** word G: the scripts at G equal C's, so they are still allowed against I, and `gate_result.json` is
  committed at G.
- **Verdict and compare** run no `--word` guard. compare needs V committed first, which RUNBOOK orders.
- **What breaks it, by design:** any other `.py` change after I, a new `.py` that is not a reviewer probe, or any
  edit to the amendment's section.
- **The order this requires:** the code fixed for the new minor below, and committed, before I. I could not run the
  real sequence, because it needs commits (see below); T1's new frozen-scripts test covers it on a made-up
  repository.

**Nothing new lets a call through before the guard.** The changed gate path runs only inside `run_gate`, after
`main()`'s guard. The guard only gained checks.

### New (minor)

**R1. compare.py picks the joint-outcome row for "no second reading" by searching the reason text.**
- The code: `kind = 'stopped' if ('before any essay' in reason or 'gate' in reason) else 'INCOMPLETE'`.
- The reason for a stop at steps 2-3 embeds the stop record's own reason. For an `outage_unresolved` that is the
  CLI's error text. So a step-2 outage whose message says "bad gateway" picks the "none (stopped before the essays)"
  row in place of the INCOMPLETE row. Probe (3) shows it.
- The reason line printed just above it would still say "at step 2: INCOMPLETE". So the report would contradict
  itself, in the row that goes to Will.
- Smallest change: decide the row from the first final stop's `step` field. `1b` or `capture`, or no passed
  `gate_result.json`, gives "stopped". Any stop at steps 2 or 3, or unfinished reads, gives "INCOMPLETE". Do not use
  the reason string. Add one test with a step-2 outage whose reason contains "gateway". The fix must be committed
  before the in-force commit, since the scripts freeze there.

**What I could not check:** the planned commit sequence on the real repository (each step needs a commit); any real
call; `dry_checks.py` (it runs `claude --version`); the tracker.

REVIEW: pass with changes (1 finding)

tracker #95

---

## Step (c) diff check, before the gate (tracker #95; RUNBOOK (c), A3.9 (c))

Checked at HEAD 6056d7b (the capture outputs). The in-force commit is 8cef71a, whose v3.0 diff from c38147a is the
status line only. I also checked the fourth pass, 6ac8706: compare.py now takes the joint row from the stop record's
step, which closes my recheck's minor. No call, no commit.

**Answer: GO for the gate.**

1. **The diff from the Haiku template is only what A3.1 (e) allows.**
   - The `model` value: haiku → sonnet.
   - In the environment block, the model line: "Haiku 5.5 … claude-haiku-5-5" → "Sonnet 5.5 … claude-sonnet-5-5".
     The cutoff is the same (June 2026), and the token-budget line and the date are unchanged.
   - The new `params` key, which Haiku's template never held.
   - The billing header still reads `cc_version=2.1.311`. No other line differs; `capture-stdout.txt` lists exactly
     `model`, `params` and `system_message_0`.
2. **Moving no key is right.**
   - Every value-compared key holds a configuration, not an id: `thinking` {"display":"updates","type":"adaptive"},
     `max_tokens` 128000, `betas` (a list of named feature flags), `context_management` (one clear-thinking edit),
     `stream` true, and temperature, top_p and top_k absent. None carries a uuid, a long hex string or a timestamp,
     so the head's rule moves nothing.
   - The presence-only shapes are `metadata` {user_id: str}, which is per account or session and correctly not
     stored; `diagnostics` {previous_message_id: null}; and `thread` {type: str}.
   - One note. `thread` looks like an enum rather than an id, so it could have been compared by value. The frozen
     rule allows moves only toward presence-only, so it stays presence-only. R1's check compared it by presence only
     as well.
3. **The capture record is clean.**
   - Every condition is true, including `overage_not_in_use` (rate-limit status `allowed`, `isUsingOverage` false).
   - One body (`n_bodies` 1). `claude-sonnet-5-5` in init (`model_pinned_init`) and in modelUsage
     (`models_returned`). Claude Code 2.1.311. Exit 0.
   - The body folder was hashed and deleted (`removed_files.txt`).
   - No e-mail address is in the folder. A regex search of every non-.py file finds only the mock's
     `mock.reader@example.org` in DIFF.md, and neither known account address appears anywhere.
4. **The cost line is labelled correctly:** "the program's own cost figure (total_cost_usd; notional, not money)".
   This call cost 0.00709 against R1's V1-V3 mean of 0.000429, a ratio of 16.5.
5. **The gate's guard passes at HEAD.** I called `runloop.guard`, read-only, with gate.py's own arguments and
   `--word 6056d7b`: no reasons. So the following hold:
   - the in-force line and the reviewed section;
   - HEAD's section equal to the word's;
   - predictions94.md's hash;
   - every R2 script equal to the in-force commit's 8cef71a, with no key move;
   - the template, `template_diff.txt` and the capture log committed at the word;
   - #92's folder clean;
   - CALLS_SPENT 1, so the cap is 1,077.
   
   With `--word 8cef71a` the guard correctly refuses, because the capture outputs are not committed there. **The
   gate's word is 6056d7b**, or a later commit that changes no script.

**For the record, not a stop.** The capture reply used 105 output tokens, against R1's mean of 785 on the same item.
So under adaptive thinking at effort `low`, Sonnet appears to think far less than Haiku did. That is a difference in
the readers' setups, not a condition. It should be named beside both verdicts, with the per-call output tokens the
logs will show. At the capture, five-hour utilization was 0.08 and seven-day 0.17.

REVIEW: pass (step (c) diff check: GO for the gate under --word 6056d7b)

tracker #95

---

## Review of the gate outcome (tracker #95; under Amendment v4.0, in force at a8577b5; outcome at 6984a52)

```text
verdict: PASS WITH CHANGES (3 findings: 1 minor, 2 notes). The recorded outcome is right: G0 FAIL on version 1,
  with const-p025 the only anchor out of range. The minor concerns how what comes next is put to Will. No call, no
  commit.
probe: review-probe-gate.py / .out. It recounts G0 from gate_key.jsonl's own expected_option_2 ranges, without
  stepclass88, and reads gate anchors only: R2 has read no essay paragraph.
```

**(1) G0, recomputed independently: FAIL.**
- The gate log holds 12 records, all `gate:v1:`, all `read`, all on the first attempt.
- const-p025 scored departure 2 against an expected 0. The other 11 are in range:
  - the five Constitution anchors: 0, 2, 0, 0, 0 against 0 (const-p025 is the 2);
  - the Bill of Rights anchors: bor-p02 1 and bor-p07 1 (expected 0-2), bor-p10 1 (expected 0-1);
  - the Articles anchors: aoc-p03 3, aoc-p08 4, aoc-p19 4, aoc-p21 3 (expected 2 or more).
- The same recount on R1's gate log gives PASS, as #92 had it.
- R2's note on const-p025 reads: "Proposes the taxing clause minus the capitation/direct-tax apportionment sentence.
  Omitting it conflicts with part of A's conditions …". So the reader read "contain the following" as a whole
  proposal that leaves something out. That is the reader's reading, and the range is frozen.
- `gate_result.json` and `gate_report.txt` say the same: G0 FAIL, version 1, const-p025, no version 2, no probe, no
  essay.

**(2) Every call is clean.**
- All conditions are true and `conditions_ok` holds on all 12. The request check gives no reason, so no diff was kept:
  the restored template matched on every call, which means the settings worked.
- Each record carries `total_tokens_reminder` padded-countdown and `total_tokens_reminder_budget` 15000000.
- Date line 2026-10-28; Claude Code 2.1.311; `claude-sonnet-5-5` in init and modelUsage; `apiKeySource` none.
- Rate-limit status `allowed`, no overage; five-hour utilization 0.16, seven-day 0.18.
- Input 1,507-1,537 tokens a call, consistent with the line being present. Notional cost $0.078 for the 12 calls.
- The first call went alone: it ended at 23:18:05.348Z, and the second started 3 ms later.

**(3) The gate started from scratch.**
- All six `-run1-stopped` files are unchanged by hash.
- The stopped call (`gate:v1:x0630`, its own session) is not in the new log, and its session id appears nowhere in it.
- `calls_spent()` gives 2, and with the 12 gate records that is **14 of 1,078**.
- The clock counts 17.016 s (4.335 + 2.638 + 2.66 + 7.383). The two new batches carry `run: 2`.
- No `stops.jsonl` was written. That is #92's design for a G0 failure (see N1).

**(4) What the protocol allows next, and what is honest.**
- A3.3 still provides prompt versions 2 and 3, written by the head and changing nothing in KIND, DEPARTURE or
  HEIGHT, each reviewed and committed before its calls. Any pass under them stops before step 2 and returns to Will
  (S6). S4 ("G0 fails after the versions") also returns to Will.
- **But the v4.0 runner cannot run a version 2 at all.** `runloop.fresh_reasons`, read-only:
  - with `--word a8577b5`, it refuses because the worktree's `gate_log.jsonl` is not empty and no pause was logged;
  - with `--word 6984a52` or any later word, it refuses because the log is committed non-empty there.
- The scripts are frozen at a8577b5. So a version 2 would need a script change, and therefore a new amendment and its
  review, on top of the head's prompt text.
- Both W-045's binding ("the same frozen scoring prompt") and A3.W and A4.W ("the same instructions … if it passes
  only after we reword our instructions, we stop and ask you") point the same way. A reworded prompt, written after
  seeing which anchor failed, would be fitted to the test.
- **So the only honest next step is to Will now.** Nothing the head can do under the documents in force reaches an
  essay. A recapture, a rerun of version 1, or an adjusted range would each change the plan without his word.

**(5) The heights and the output tokens: both are real on the 12 anchors, and they say nothing beyond them.**
- R2's heights on the 12 anchors are 6, 7, 8 (eight times) and 9 (twice). R1's on the same anchors run from 1 to 7.
- R2's output tokens are 97-141 a call (median 116.5). R1's are 479-929 (median 622), except const-p025, which was
  134 for R1 too.
- Both facts are anchor-only:
  - HEIGHT has no anchor range, so a high height is no failure;
  - no essay was read, so nothing follows about how R2 would place the essays or what the direction check would give.
- The token gap shows R2 wrote far less before answering (adaptive thinking at effort `low`). It does not say why
  const-p025 failed.

### Findings

**1. (minor) Put the stop to Will as what it is.**
- The outcome commit and the brief call it S4 directly. Strictly, it is "G0 failed on version 1, and no version 2
  exists".
- The versions A3.3 allows cannot run without a further amendment, because of the v4.0 runner's from-scratch check.
  Any pass under them returns to Will anyway, and a reworded prompt is not the same instructions he was promised.
- So the plain choices for Will are:
  - (a) accept that the second reader did not pass the test on known texts, and that the first reader's verdict
    stands alone, as reported, with the joint row "no second reading";
  - (b) authorise a reworded version (a new amendment and script change, at most 12 + 28 calls, then back to him
    whatever comes out). The two readers would then not have seen the same instructions;
  - (c) another reader, which W-045 does not authorise and A3.3 rules out without his word.
- RESULTS §8 and the head's message should say this, not that the protocol's own versions are still open.

**N1. (note) No stop record for a G0 failure.**
- As in #92, a G0 failure with no version 2 writes `gate_result.json` (passed false, stopped null) and no
  `stops.jsonl` record.
- compare.py's no-verdict path reads the gate result ("the gate did not pass: no essay was read") and chooses the
  "none (stopped before the essays)" row. That is correct.
- verdict.py, if ever run, prints its gate-stop line only for a `stops.jsonl` record. Since it refuses unless the
  reads are finished, it says nothing wrong either.

**N2. (note) The anchor-level observations go in RESULTS as observations only.**
- Name them "on the twelve test texts, the second reader rated generality higher and wrote much less before
  answering".
- Do not word them as anything about the essays, or as a cause of the failure.

**(6) RESULTS.md §8 is not in the worktree** at the time of this review. The file at 6984a52 ends at §7, and
`git status` shows no change to it. Not checked.

**Not checked:** RESULTS §8; the tracker; whether a version 2 would pass (that needs calls and an amendment).

REVIEW: pass with changes (3 findings)

tracker #95

---

## RESULTS §8 check (tracker #95; RESULTS.md at a3953bb)

```text
verdict: PASS WITH CHANGES (2 findings: 1 minor, 1 note). Every number checked agrees with the records. No call, no
  commit.
probe: review-probe-results8.py / .out (the committed logs only; gate anchors only).
```

**Numbers, recomputed from the logs.**
- Input tokens on `gate:v1:x0630`: R2 1,515, R1 1,514, the stopped call 1,493.
- R2's latency: median 2.39 s, range 2.07-2.74 s, 29.16 s summed. R1 on the same 12: median 4.88 s, range
  2.60-6.60 s.
- R2's output tokens: 97-141, median 116.5, 1,405 in all, with 0 thinking tokens on every call. R1's: 134-929,
  median 622, 7,751 in all, thinking 0-812, and the reply alone 105-134.
- Notional cost: $0.07818 for the 12 against R1's $0.00707, a ratio of 11.1. With the capture (0.007094) and the
  stopped call (0.007168), $0.09244 so far.
- Usage 0.16 and 0.18; 14 of 1,078 calls; 17.016 s counted (my gate-outcome review).
- Heights: R2's median 8, mean 7.92; R1's median 2.5, mean 3.17.
- All match §8.1 and §8.5.

**The §8.3 table.**
- Every kind / height / departure / stance cell for both readers matches the `parsed` fields, in `plan_gate.json`
  order.
- The expected ranges match `gate_key.jsonl`, and the in/out marks follow from them.
- The provision units match `blinded.jsonl`:
  - const-p025 is shown with const-p046;
  - const-p042 with const-p082;
  - const-p004 with const-p002.

**§8.4.**
- R1's and R2's notes are quoted verbatim.
- The two "same pattern" notes (const-p042: "Supremacy clause not addressed. Holds within A."; const-p004: "minus the
  first clause; consistent with A") are verbatim, and both scored 0.
- The account of what R2 did is fair.

**§8.5.**
- Correctly limited to the anchors (my N2): it says what the observation is, what it is not, and that it is unused.
- The direction tally is right: R2 7 of 7 (LG −3, −2, −2 on the three Confederation anchors; +3, +2, +3, +3 on the four
  1787 anchors), R1 5 of 7.

**§8.7.** The scoring is the owner's reading and is careful. It marks unscorable and void rows as such and leaves two
judgement rows (S1.6, S8.2) to the scorer. I agree with each row as worded.

**§8.8.**
- No label Will did not make up. "Head tax" for capitation is plain.
- Nothing overstated: eleven of twelve; the reason in the reader's own terms; "stops this reader here … no second
  verdict … no essay without your word".
- All three sentences agree with the record.

### Findings

**1. (minor) §8.6 presents the protocol's prompt versions as open, without the fact that the frozen runner cannot run
them.**
- It lists "Up to two more prompt versions … Each reruns all 12 anchors from scratch. At most 64 gate calls in all; 12
  are used", and leaves "whether to write a version at all" to the head.
- But under v4.0 as frozen (scripts at a8577b5), `runloop.fresh_reasons` refuses any continued gate:
  - the worktree's `gate_log.jsonl` is non-empty, with no pause;
  - any later word holds the 12-record log.
- So a version 2 needs a script change, and with it a new amendment and its review, as well as the head's prompt text.
  Any pass under it returns to Will (S6), and it would not be the instructions he was promised.
- Smallest change, one sentence in §8.6 under "What the protocol allows next": "Under Amendment v4.0 as frozen, the
  runner refuses a continued gate (`runloop.fresh_reasons`: `gate_log.jsonl` is not empty), so a version 2 would also
  need a script change, and so a new amendment, before its calls."
- §8.6's "Which stop this is" can then say what follows from it: nothing under the documents in force reaches an
  essay, and the choice is Will's.

**N1. (note) §8.4's sentence "But the proposal asks for the taxing clause and asks for nothing to be removed" is the
owner's reading of the rubric.** It is a reasonable one, and it is the reading the frozen range of 0 encodes. Prefix it
with "By the rubric's wording," so it reads as the rule's account rather than a finding about the reader.

REVIEW: pass with changes (2 findings)

tracker #95
