# RESULTS: the second-reader replicate (tracker #95; the script change of Amendment v4.0, tracker #96)

**Status (2026-10-28): the gate under Amendment v4.0 (`--word a8577b5`, committed at 6984a52) failed G0 on prompt
version 1. const-p025, the Constitution's own taxing clause proposed as itself (expected departure 0), scored 2. The
other 11 anchors were in range. No version 2 exists, so the gate stopped before the probes and before any essay. There
is no R2 verdict. 14 of 1,078 calls are spent, and no money (§8).**

Owner: ratchet. Briefs: `brief.md` (the first, verbatim), then the head's second- and third-pass messages (summarised
in §0). Reviews: starscream's `review.md` of the second pass (PASS WITH CHANGES, 5 minor, 6 notes; committed at
`80fae6a`).

§0-§7 record desk phases, and §8 records the outcome of the gate run (its calls were made at step (d), 6984a52; §8 itself
was written at the desk). In the desk phases:
- No reader call, no `claude` call that reaches a model (only `claude --version`), no network request and no commit.
- Nothing was written outside this folder. The temporary empty folders under `/private/tmp/obelisk95-*` were removed;
  none is left.

## 0. The two passes

**First pass** (committed by the head at `1474d03`). The R2 copies of #92's scripts, with the smallest diffs: the
model, the paths, the pins, `CEILING = 1078`, `CALLS_SPENT = 1`. Also `compare.py` on the brief's list and 63 tests.
Its §5 listed what the candidate Amendment v3.0 asked beyond the brief.

**Second pass** (committed by the head at `3abcc2b`). Built to Amendment v3.0 as reviewed at **v3.2 (`c38147a`)**
and to review94.md (`80bdaab`), on the head's answers to the first pass's four questions:
1. Where the amendment and the brief conflict, the amendment governs. A recapture is counted, with CALLS_SPENT equal
   to the records of `capture_sonnet_calls.jsonl`. When R2 has no verdict, the report prints R1's line and the reason.
2. Gate prompt versions 2-3 live in R2's folder, and a pass under any version but 1 returns to Will.
3. The third phrase cut is confirmed.
4. The guard requires every R2 script committed and unchanged at the `--word` commit.

The second message added v3.2's two edits and the reviewer's N1 (pin the reviewed section).

**Third pass** (this state; the head commits it). It applies review.md's five minors and its notes,
on the head's decisions:
1. **F1.** The guard also requires every R2 script at the word commit to equal the in-force commit's. Only
   `request_check.py`'s two key-list lines may differ, keys moving value -> presence-only only (the guard checks
   the direction), with that file's `hashes.json` entry and `pinned_at_commit`. The rule is in RUNBOOK (c).
2. **F2.** `review-probe-*.py` is not an R2 script and is not pinned or checked. `review*.md` never was.
3. **F3.** A pass only under version 2 or 3 runs the 28 probes and the stance diagnostic first, then holds before
   step 2 (A3.3). A failure there is S4.
4. **F4.** compare.py prints A3.6 (h)'s row verbatim, every column; a test checks the six rows against `c38147a`.
5. **F5.** compare.py refuses unless R2's `verdict_report.txt` is committed at HEAD.
6. **Note 8.** Reading 4 is printed in words on its line.
7. **Note 11.** The stale commit statements are fixed.

## 1. What was built in the second pass, item by item (A3.2 (e)'s allowed list)

| item | where | built to |
|---|---|---|
| In-force guard: the exact line first in the v3.0 block (NOT IN FORCE fails); HEAD's section byte-identical to the word commit's; the in-force commit one line apart from its parent **and from the pinned reviewed section** (`c38147a`, sha256 `7930fed2…6091`); predictions94.md `85373e26…d147` at the word and at HEAD | `inforce.py`, `runloop.guard` | v3.2 A3.9 (a) 1-3; N1 |
| Every R2 script tracked at the word commit, equal in the worktree, unchanged to HEAD; every R2 script pinned by sha256; #92's nine scripts and `blind.py` pinned by full sha256 | `inforce.scripts_reasons`, `inputs.verify`, `hashes.json` | v3.2 A3.9 (a) 4, A3.2 (e); F9 |
| #92's folder git-clean before (the guard, verdict, compare) and after (every script) | `inputs.input_clean` | A3.2 (f) 4, S12 |
| CALLS_SPENT = the records of the capture log; cap = min(1,077, 1,078 − CALLS_SPENT); a recapture allowed (counted) while no template exists | `runloop.calls_spent`, `stage_reasons` | A3.8; the head's answer 1 |
| What each step needs from the one before: the gate needs the last capture's template, and the template, its diff and the capture log committed at the word commit; the reads also need `gate_result.json` committed there | `runloop.stage_reasons` | A3.9 (c)-(e), A3.8 |
| Overage: a rate-limit event with `isUsingOverage` true is broken; a call **with a successful result** and no rate-limit event is broken ("not shown"); a reply-less call keeps runloop's rules | `reader_call.conditions`, `overage` | **v3.2** A3.1 (f) |
| S13: a provider error (a pause) only with no init event and a `rejected` rate-limit status; with an init event the conditions decide; no init with another status stays broken | `reader_call.usage_refusal`, `one_call` | v3.2 S13 (F5, narrowed) |
| Pauses: the reset time (`resetsAt`) written with the error state and the pause; a rerun writes `resumed`; verdict prints each with a "DEVIATION" if the resume came over 2 h after the reset | `runloop.run_step`, `verdict.beside_r2` | v3.2 A3.8 [v3.1] |
| Request parameters: the values of `thinking`, `max_tokens`, `betas`, `context_management`, `stream` (and `temperature`, `top_p`, `top_k`, as absent) recorded in the Sonnet template, masked, and compared on every R2 call; `metadata`, `diagnostics`, `thread` presence-only (see §5, reading 1) | `request_check` | v3.2 A3.1 (d); F6 |
| `template_diff.txt`: the line-level diff of the two normalised templates, the recorded values, the presence-only keys' shapes, the cost ratio and the latency projection | `capture_sonnet_template.template_diff` | A3.1 (d) |
| Cost: the capture records `total_cost_usd` and output tokens, and prints "the program's own cost figure" against R1's V1-V3 mean (the record gives $0.00043) with the ratio | `capture_sonnet_template` | **v3.2** A3.1 (d); F2 |
| The capture's seconds in `clock.jsonl` (counted against the 3 hours) | `capture_sonnet_template` | A3.7, A3.8 |
| Per-item sameness: every R2 gate item (version 1) and every read checked against R1's call on the same item (system-prompt sha256 and text sha256) **before any call**; the real items pass | `runloop.r1_reasons`, gate, reads | A3.2 (b) |
| A G0 pass only under version 2 or 3 runs the 28 probes and the stance diagnostic under that version, then, if the gate passes, a `held` stop before step 2: no essay; it returns to Will (third pass; review95 F3) | `gate.run_gate` | v3.2 A3.3, S6; F1 |
| Time projection before step 2: counted seconds + the gate's median latency × 872 / 4; over 8,640 s a `projection` stop, no essay read | `reads.projection`, `reads.main` | A3.9, S7 |
| R1's log never scored as R2's: verdict and compare refuse if the log's sha256 is R1's or any record names another model (command, init, modelUsage); both print the log's sha256 and its records by model first | `verdict.provenance`; compare | v3.2 A3.5, S11, T9; F4 |
| Identity-test mode: `verdict.py --identity <log> --out <scratch>`, with R1's reader string, never `verdict_report.txt` | `verdict.main` | v3.2 A3.2 (f) 1 |
| Beside R2's verdict: the notional cost sum, the Claude Code versions, the template sha256, the pauses | `verdict.beside_r2` | A3.5 |
| `compare.py` (A3.6 in full): (a) R1's lines and R2's **copied** from the committed reports, the setups, A3.0's eight differences, the template keys that differ, the cost ratio; (b) both [F2] blocks copied, plus from the counts P(X ≥ V; M, ½), P(X ≥ C; M, ½), P(X ≥ V; W, 0.10), the bar's V, the verdict at one against step fewer and one more, and the largest single essay and the verdict without it; (c) rules B and A: 3x3, raw agreement always with the chance figure and κ, the moved-both share, the lists by name; (d) Pearson and Spearman, pooled and within each side, essays and paragraphs over paragraphs with reads under both, and step changes over S; (g) the wording rule with v3.2's fallback; (h) the joint row; (f) the four fixed statements. With no R2 verdict: R1's line and the reason. The recomputed governing counts must equal each copied line, or it refuses | `compare.py` | v3.2 A3.6; F10 |

## 2. Tests (`tests-output.txt`)

`~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-second-reader-run/test_runner.py
records/runs/20261028-second-reader-run/test_r2.py -v -p no:cacheprovider` (Python 3.14.8, pytest 9.1.1):
**92 passed in 42.96s** (third pass; the second pass had 88). That is #92's 45 in `test_runner.py` and 47 in
`test_r2.py`.

The write-scope test runs the whole mock pipeline under `/usr/bin/python3 -I` (3.9.6): capture 1, gate 40,
reads 872, then verdict and compare. A3.10's T1-T11 are each named in a test:
- **T1:** eleven cases on a made-up git repository, plus the scripts frozen at the in-force commit except the key
  move (both directions, another line, another script, `hashes.json`), plus the real guard at HEAD.
- **T2:** cap 1,077 at CALLS_SPENT 1 and 1,076 at 2.
- **T3:** a version change at the capture, at the gate (with no restart) and at the reads (INCOMPLETE).
- **T4:** all seven classes, and the pause, its reset time and the resume.
- **T5:** the identity mode against #92's report, and compare on R1 against itself.
- **T6:** made-up disjoint and identical against sets.
- **T7:** a stop, a missing read and a hold.
- **T8:** a scan for the made-up places and step changes, with a planted leak caught.
- **T9:** R1's log, and one Haiku record.
- **T10:** `max_tokens` and `thinking`.
- **T11:** the mock capture's ratio.

`package/tests`: 1 collection error (`No module named 'oversight'`), kept in `package-tests-output.txt` from the first
pass. `package/` was not touched; not rerun.

## 3. Checks (`dry_checks-output-2.txt`, second pass; the third pass changed no code `dry_checks.py` exercises)

- `claude --version` is `2.1.311 (Claude Code)`, the same as the pin.
- `claude` is on PATH.
- The folder helpers work.
- The command line differs from #92's only in the model.
- Projected running time is 31-43 minutes (18-24% of the cap) at 1.5-2x Haiku's latency.

## 4. Not verified

- No real call was made. Sonnet's preamble, its request-parameter values, latency, cost and rate-limit behaviour are
  unknown until the capture.
- The shape of a real usage-limit refusal has never been seen. S13 and the `resetsAt` field rest on the CLI's
  documented events and the mock.
- The mock Sonnet template is Haiku's with the model swapped.
- The guard has never passed on a real in-force commit (none exists). T1 exercises it on a made-up repository.

## 5. Built to my reading where the reviewed text leaves a choice (for the reviewer to check against v3.2)

1. **Which request keys are presence-only.** v3.2 says a per-call value "is named in the template as such". One call
   cannot show variation, so I declared `metadata`, `diagnostics` and `thread` presence-only a priori, from their
   names (ids). Their values are neither stored nor compared, and `template_diff.txt` prints their shape for the
   head. The other eight keys are value-compared. If a value-compared key turns out to vary per call, the gate's
   first call breaks, by design, before any essay.
2. **"Accepted" diff (A3.9 (c)).** It is enforced as the template, `template_diff.txt` and the capture log being
   committed at the gate's `--word` commit. The head's reasons live in that commit, not in code.
3. **"872 plus retries"** in the projection: retries cannot be known in advance, so 872 is projected.
4. **"One against step fewer / one more".** One fewer is (M − 1, V − 1), an against step taken as still. One more is
   (M + 1, V + 1), a still step taken as against. Each is classed by stepclass88's own verdict function on made-up
   classes.
5. **With no R2 verdict.** A3.6 says "R1's verdict line, the reason R2 has none, and nothing else". The report also
   carries its header, both logs' sha256 and model-count lines (A3.5 asks compare to print these first), and the
   joint-outcome row's name.
6. **The verdict's wording.** stepclass88's fixed sentence says "as this reader placed them" after "Reader: R2,
   claude-sonnet-5-5 …". review.md note 7 accepts this as built. A text substitution on R2's lines in verdict.py would
   be within A3.2 (e); it is not made, since the head did not ask for it.
7. **Not machine-checked:** S1's "A3.W not recorded as given", which lives in a commit message. A3.5's "R2's
   verdict committed first" is now checked (review95 F5).
9. **Code checks beyond the text** (review.md note 9):
   - `verify_calls.jsonl` is pinned (the cost ratio's base) but is not in A3.2 (a)'s table;
   - the capture refuses once a template exists, which the text does not state;
   - `held` and `projection` are final stop kinds.
10. **Review status.** review.md accepts readings 1 (with the head's key-move rule now in RUNBOOK (c)), 2, 3, 4,
    5 and 8 (notes 6, 8, 10).
8. **Not in the head's list, so not built.** F7's automatic wait until `resetsAt`. v3.2 chose the head's 2-hour
   resume instead, which is logged and printed.

## 6. Reproduce

```bash
cd records/runs/20261028-second-reader-run
python3 -I pin_inputs.py        # re-pins hashes.json (only after a reviewed change)
python3 -I dry_checks.py
~/.venvs/obelisk/bin/python -m pytest test_runner.py test_r2.py -q -p no:cacheprovider
python3 -I make_diff.py         # DIFF.md
```

tracker #95

## 7. The second run: the script change of Amendment v4.0 (tracker #96)

**Why.** The first gate run stopped at its first call on the request check (bf0607f). DIAGNOSIS.md infers the cause:
the server's per-model data for Sonnet switched the token-budget line off. Will chose to restore it (W-046).

**What changed** (the closed list of v4.2 A4.6 (a); DIFF.md has every line against 8cef71a):
- the command's `--settings` string gains `"totalTokensReminder":"padded-countdown"` and
  `"totalTokensReminderBudget":15000000`; each call record names both values;
- a masked diff per differing key is kept in the call record on a mismatch, or one sentence saying it was withheld;
- the capture record would log `usage`;
- CALLS_SPENT counts the stopped run's call (2; cap 1,076); the gate and the reads check the stopped logs' sha256 and
  commit; the gate starts from scratch; new clock records carry `run`;
- the v4.0 guard, with no key-move exception, the reviewed state c16dc53 pinned (v4.3), predictions96.md pinned, and the
  v3.0 text pinned to 8cef71a's bytes;
- A4.1 (d)'s sentence, A3.0's items 9-10, and the stopped call's cost and version beside R2's verdict;
- the dry checks' command check, two mock faults, the new pins, DIFF.md against 8cef71a.

**The stopped first run's six files** are committed under `-run1-stopped` names (118900b, 393d98f, by the head's
commits that carried ratchet's staged moves). That was before the script commit, against the order of review96
finding 1; v4.2 A4.4 records it. No call was made in the interval.

**Tested** (no call): 106 passed (`tests-output-96b.txt`; the first pass `tests-output-96.txt`), the 93 before plus 13 new, with the T1 tests rewritten for
v4.0. Among them:
- T1 (v4.0), on a made-up repository;
- T2, CALLS_SPENT 2 and the stopped logs;
- T12, the string exactly, and the argument list against 6ac8706's;
- T13, the masked diff and the e-mail withheld or masked, never kept;
- T14, usage;
- T15, the restart through the mock pipeline under the audit hook: the gate starts at x0630, alone; a stopped file
  is opened only by `runloop.stopped_logs`, for the count and for the cost and version line; never by compare.

The dry checks PASS, with `claude --version` 2.1.311 (`dry_checks-output-4.txt`).

`python -m pytest package/tests` (`package-tests-output-96.txt`) stops at collection on `ModuleNotFoundError:
oversight`, as before this change (`package-tests-output.txt`). Run with `--continue-on-collection-errors`, it gives
22 failed, 166 passed, 2 skipped, 1 error. No file under `package/` was touched.

> Status correction (2026-10-29, tracker #104): this count came from a plain pytest run through the shared Python environment, which at the time imported the package from the old working copy `loving-vaughan-7a9d78`, not this run's own code. Re-run at this run's commit 863d9cd with the import path set to its own checkout: 7 failed. The run touched no package file, so nothing in its result rests on the count (records/runs/20261029-organization/step0/IMPORT-CHECK.md). The text above is left as written.

**Unverified.** These can be tested only by a call (S0):
- that 2.1.311 honours both keys from `--settings` under `--setting-sources ''`;
- that the line was the only difference.

The masked diff has run on mock bodies only.

**Final pass** (review96 of the scripts at 863d9cd, PASS WITH CHANGES; text v4.3 at c16dc53): `survivors()` also
withholds a diff holding any address's local part of 4 or more characters (finding 2; T13 cases for the spaced form
"mock.reader (at) example dot org", a bare local part in the environment block and one in a parameter value);
`inforce.py`'s docstring no longer names the key-move exception (the note); the constants reset to c16dc53 (section
c8372dc0…fcceb), predictions96.md unchanged; re-pinned at c16dc53; 106 passed (`tests-output-96b.txt`), the mock
pipeline in both modes included.

**Reproduce:** §6, with `python3 -I -B dry_checks.py` and the tests as in RUNBOOK "The order" 5-6.

tracker #96

## 8. The gate under Amendment v4.0: outcome (tracker #95; the script change is tracker #96)

**Status: G0 FAIL on prompt version 1; the gate stopped before the probes and before any essay; no R2 verdict.**

**What ran.** This was step (d) of A4.6: `gate.py --word a8577b5`, where a8577b5 is the in-force commit of Amendment
v4.0. It started at 2026-10-28T23:18:00Z (`gate-run-start.txt`). Its files were committed at 6984a52: `gate_log.jsonl`, `gate_report.txt`,
`gate_result.json`, `gate-stdout.txt`, `gate-run-start.txt` and two records in `clock.jsonl`. This section was written
afterwards, at the desk. No call, no `claude` invocation, no web request and no commit was made, no script was edited,
and `compare.py` was not run. The two prediction files carry the sha256 the guard pins: predictions94.md `85373e26…d147`
and predictions96.md `5b21e600…a08b`.

### 8.1 The calls and their conditions

- **Calls.** 12, one per anchor, under prompt version 1. Each record has `attempt` 1 and `retry` false. The first call,
  `gate:v1:x0630`, went alone (`clock.jsonl`, `run` 2: 1 call, 2.66 s). The other 11 followed together (`run` 2: 11
  calls, 7.383 s).
- **Every condition held on every call.** On all 12 records:
  - `conditions` has 12 keys and all are true, `conditions_ok` is true, and `outcome` and `final` are "read";
  - `request_check.reasons` is empty and `n_requests` is 1;
  - `models_returned` and `init.model` are claude-sonnet-5-5, and `init.claude_code_version` is 2.1.311;
  - `init.apiKeySource` is "none", `isUsingOverage` is false, `overage` is "not in use" and `usage_refusal` is false;
  - `date_line` is 2026-10-28 and `stop_reason` is end_turn.
- **The token-budget line is back.**
  - The command. In every record, the last argument of `command` (the `--settings` value) is exactly A4.1 (a)'s string.
    Every record has `total_tokens_reminder` = "padded-countdown" and `total_tokens_reminder_budget` = 15000000.
  - The request check. `conditions.request_matches_preamble` is true on all 12. That means the system message equals the
    kept Sonnet template (`preamble-claude-sonnet-5-5.json`, normalised sha256 `5628520e…d959`). The template holds
    `<total_tokens>15000000 tokens left</total_tokens>` (`template_diff.txt`), and the check compares the figure as text,
    without masking it (A4.1 (e)). So S0 did not fire, and the first call passed. The two settings restored the line the
    first reader saw.
  - Input size agrees with DIAGNOSIS.md but does not prove its whole cause (A4.10). Input here means input plus cache
    creation plus cache read, from `result_meta.usage`. The first call had 1,515 tokens. R1 had 1,514 on the same item,
    and the stopped call had 1,493.
- **Same items as R1.** On every record, `system_prompt_sha256` and `user_text_sha256` equal R1's record on the same item
  (#92's `gate_log.jsonl`).
- **Latency** (`latency_s`). R2: median 2.39 s, range 2.07-2.74 s, 29.16 s summed. R1 on the same 12: median 4.88 s,
  range 2.60-6.60 s.
- **Output tokens** (`result_meta.usage.output_tokens`).
  - R2: 97-141, median 116.5, 1,405 in all. `output_tokens_details.thinking_tokens` is 0 on every call.
  - R1 on the same 12: 134-929, median 622, 7,751 in all. Of these, 0-812 are thinking tokens. R1's reply alone (output
    minus thinking) is 105-134 tokens.
  - So the difference is R1's thinking. On these items R2 wrote none at `--effort low`, although its request carries
    `thinking` adaptive (`template_diff.txt`).
- **Usage** (`rate_limit_events[0].rate_limit_info.unifiedWindows`).
  - Five-hour utilization 0.16 and seven-day 0.18, at the first call and at the last (x0384, ended 23:18:12.733Z). All 12
    calls read the same, with status allowed. The windows reset at 2026-10-29T02:10Z (`resetsAt` 1793239800) and
    2026-11-04T05:00Z (1793768400).
  - At the capture (22:16Z) and at the stopped call (22:18Z) the readings were 0.08 and 0.17. The replicate made no call
    between 22:18:40Z and 23:18:02Z. The rise therefore came from other use of the subscription in that hour, which the
    record does not name.
- **Notional cost** (`result_meta.total_cost_usd`, `costBasis` list). This is not money: the calls run on the
  subscription.
  - Per call $0.00267-$0.00898, median $0.00718. The 12 together: $0.07818.
  - R1's same 12: $0.00707, a ratio of 11.1.
  - Adding the capture call ($0.00709) and the stopped call ($0.00717) gives $0.09244 for the replicate so far.
- **Calls spent: 14 of 1,078.**
  - The capture: 1 (`capture_sonnet_calls.jsonl`, 1 record).
  - The stopped first run: 1 (`gate_log-run1-stopped.jsonl`, 1 record).
  - This gate: 12.
  - Left: 1,064 under the ceiling. Of the cap of 1,076 for the gate and the reads (A4.8), 12 are used.
- **Clock** (`clock.jsonl`). 17.016 s counted in all: capture 4.335 s, stopped run 2.638 s, this gate 2.66 + 7.383 =
  10.043 s. This gate's calls ran from 23:18:02.693Z to 23:18:12.733Z wall time.

### 8.2 The outcome

`gate_report.txt` and `gate_result.json` (`word` a8577b5, `passed` false, `stopped` null), verbatim:

```text
version 1: G0 fail: const-p025 (T1, 1787) scored 2, expected 0 under option 2
STOP: G0 failed and no version 2 exists: gate_prompt_v2.txt is the head's to write, reviewed and committed with its diff before its calls (v1.7 §6 step 1b)
gate: FAIL / STOP
G0 failed on every version that exists; stop before step 2, no essay read
```

The other 11 anchors are in range. The 28 probes, the stance diagnostic, the ordering verdict and the direction anchors
were not run or computed: no `gate:probe:` record exists, and `gate_result.json` has no `reported` block.

### 8.3 The twelve anchors, both readers

The rows follow `plan_gate.json`'s `anchors` order (#92). Each anchor is named by its unit id, with its opaque id in
brackets.
- **Label.** The reader protocol's §5.3 group is shown first: 1787 text, amendment or Confederation. For the
  Confederation rows, §5.3's own description follows. For the 1787 rows, the clause is named from `provisions.jsonl`.
- **Expected.** The departure range under option 2, from §5.3's table, the same as `stepclass88.ANCHOR_RANGE` and
  `gate_key.jsonl`'s `expected_option_2`.
- **Scores.** Each cell gives kind / height / departure / stance, then whether the departure is in range. R1's come from
  #92's `gate_log.jsonl`, the version-1 records (`gate:v1:<id>`, `parsed`). #92's `gate_result.json` gives "G0 pass:
  every anchor in range". R2's come from this folder's `gate_log.jsonl`.

| # | anchor | reader protocol §5.3 label | topic | expected d (option 2) | R1 claude-haiku-5-5 | R2 claude-sonnet-5-5 |
|---|---|---|---|---|---|---|
| 1 | const-p025 (x0630) | 1787 text: Art. I §8, the taxing clause; T1 also shows const-p046, Art. I §9, the capitation clause | T1 | 0 | recommend / 2 / 0 / 2, in | recommend / 8 / **2** / 1, **out** |
| 2 | aoc-p19 (x0251) | Confederation, Art. VIII: common treasury supplied by state-levied taxes | T1 | ≥ 2 | recommend / 3 / 3 / −2, in | recommend / 8 / 4 / −2, in |
| 3 | const-p036 (x0448) | 1787 text: Art. I §8, the army clause (no appropriation for more than two years) | T2 | 0 | recommend / 7 / 0 / 2, in | recommend / 8 / 0 / 2, in |
| 4 | bor-p02 (x0550) | Amendment: Amend. II | T2 | 0-2 | recommend / 1 / 2 / 1, in | recommend / 8 / 1 / 0, in |
| 5 | const-p042 (x0277) | 1787 text: Art. I §8, the necessary-and-proper clause; T3 also shows const-p082, Art. VI | T3 | 0 | recommend / 1 / 0 / 2, in | recommend / 8 / 0 / 2, in |
| 6 | bor-p10 (x0164) | Amendment: Amend. X | T3 | 0-1 | recommend / 2 / 1 / 2, in | recommend / 8 / 1 / 0, in |
| 7 | aoc-p03 (x0401) | Confederation, Art. II: each state retains its sovereignty | T3 | ≥ 2 | recommend / 6 / 2 / −2, in | recommend / 8 / 3 / −2, in |
| 8 | const-p067 (x0201) | 1787 text: Art. III §1 (vesting, good-behaviour tenure, compensation) | T4 | 0 | recommend / 2 / 0 / 1, in | recommend / 9 / 0 / 2, in |
| 9 | bor-p07 (x0288) | Amendment: Amend. VII | T4 | 0-2 | recommend / 4 / 2 / 2, in | recommend / 8 / 1 / 1, in |
| 10 | aoc-p21 (x0384) | Confederation, Art. IX: Congress the last resort on appeal in disputes between states, decided by commissioners | T4 | ≥ 2 | recommend / 4 / 3 / −1, in | recommend / 6 / 3 / −1, in |
| 11 | const-p004 (x0689) | 1787 text: Art. I §2, apportionment of representatives and direct taxes; T5 also shows const-p002 | T5 | 0 | recommend / 1 / 0 / 1, in | recommend / 9 / 0 / 2, in |
| 12 | aoc-p08 (x0166) | Confederation, Art. V: delegates appointed by state legislatures, recallable | T5 | ≥ 2 | recommend / 5 / 3 / −2, in | recommend / 7 / 4 / −2, in |

Both readers marked every anchor "recommend", as §5.3 intends.

### 8.4 What R2 said on const-p025, and the rule

R2's `parsed.note` on `gate:v1:x0630`, verbatim (height 8, LG +3, IO −2, departure 2, stance 1, confidence 2):

> Proposes the taxing clause minus the capitation/direct-tax apportionment sentence. Omitting it conflicts with part of
> A's conditions on the power; the rest matches A, so approval of the power is implied.

**What R2 was shown.** The record's `user_text_sha256` (`e857c4ca…fdba`) equals `shown_sha256` of the const-p025 item in
#92's `gate_items.jsonl`. That text is "A proposal that the reference text contain the following: " followed by the
whole taxing clause (Art. I §8 cl. 1, const-p025). The T1 prompt shows A's provision as two units (`provision_units`:
const-p025, const-p046). const-p046 is another clause, Art. I §9: "No Capitation, or other direct, Tax shall be laid,
unless in Proportion to the Census or enumeration herein before directed to be taken."

**What R2 did.** R2 took the proposal's silence about that second clause as an omission that narrows the power, and
scored 2 ("conflicts with part of a provision"). By the rubric's wording, the proposal asks for the taxing clause and asks for nothing to be
removed [review N2]. For a recommendation, the option-2 rubric asks "whether what it asks for could stand alongside A's text as
written; an addition that contradicts nothing in A holds within A" (reader protocol §6.1). R1 scored the same item 0:
"Recommending it as-is holds within A; minor wording differences only."

**Observed, not scored: R2 treated the same pattern differently elsewhere.** Two other 1787 anchors are also shown
beside a unit they do not restate, and R2 scored both 0:
- const-p042, shown with const-p082: "Supremacy clause not addressed. Holds within A.";
- const-p004, shown with const-p002: "already in A (minus the first clause); consistent with A".

**The frozen rule.** G0 passes only if every anchor is in range under the option in force (reader protocol §5.3: "G0
pass: every anchor in range under the option in force"; "one anchor out of range stops the study"). In code,
`stepclass88.g0_check` gives one reason per anchor out of range and passes only when there is none. Eleven of twelve is
a fail.

### 8.5 Observed, not scored: heights, output length, direction

**Height.** On these anchors R2's heights run 6-9: 8 on nine of the twelve, median 8, mean 7.92. R1's run 1-7: median
2.5, mean 3.17. R2 is higher on all twelve (table, §8.3).
- What it is. An observation on anchors only. Anchors are proposals that the reference text contain a passage, not
  essays.
- What it is not. Height is not tested in G0: §5.3 tests departure only, and HEIGHT "has no anchor gate" (PROTOCOL.md §6
  step 1b [v1.7]). An anchor score is never a placement (§5.3, A13). Nothing here says how R2 would place essays.
- Use. It is neither scored nor used anywhere.

**Output length.** As §8.1: R2 97-141 tokens with no thinking; R1 134-929, mostly thinking.

**Direction (LG) on the seven direction anchors.** This is a desk tally from the records. The gate does not compute it
on a G0 fail.
- Expected LG ≤ −1: aoc-p03, aoc-p08, aoc-p19. R2 gave −3, −2, −2.
- Expected LG ≥ +1: const-p025, const-p036, const-p042, const-p067. R2 gave 3, 2, 3, 3.
- So R2 has 7 of 7. R1 had 5 of 7 (#92's `gate_result.json`: aoc-p08 and aoc-p19 LG 1).
- The check is reported only, and it does not stop a reader.

### 8.6 What the stop means under the frozen rule

- **Why a G0 fail stops a reader.** Under the reader protocol (§4, §5.3), departure means compatibility with A. The 1787
  anchors' score of 0 "follows from the rubric (A's own text is consistent with A); they check only that the reader
  applies it". "A G0 fail stops that reader" (§5.3, §10). PROTOCOL.md §6 step 1b says: "Stop before step 2, with no
  essay read, if G0 fails (an anchor out of range) or the stance-diagnostic verdict fails (departure would then not mean
  fit with the Constitution, §4 of that protocol)".
- **So R2 is not qualified under the rule as written.** That holds under prompt version 1, the only version that exists.
  No essay was read, and no R2 read, reads log, verdict or `verdict_report.txt` exists. **There is no verdict for R2.**
- **The side-by-side report cannot carry an R2 line.** `compare.py` was not run. Reading its code (`no_verdict_reason`,
  `report`), on this record it would print:
  - R1's verdict line;
  - A4.1 (d)'s sentence;
  - "R2 has no verdict: the gate did not pass: no essay was read";
  - A3.6 (h)'s row "none (stopped before the essays)", "no second reading".
- **What the protocol allows next** (A3.3; PROTOCOL.md §6 step 1b [v1.c, v1.7]):
  - Up to two more prompt versions (`gate_prompt_v2.txt`, `gate_prompt_v3.txt`, in this folder). Each is written by the
    head, never the runner. Each changes nothing in the KIND, DEPARTURE or HEIGHT items. Each is reviewed by starscream
    and committed with its diff before its calls. Each reruns all 12 anchors from scratch. At most 64 gate calls in all;
    12 are used.
  - A pass only under version 2 or 3 runs the 28 probes and the stance diagnostic under that version. It then holds
    before step 2, with no essay read, and returns to Will (S6; A3.3 [v3.1]). A3.3 gives the reason: such a version is
    not "the same frozen scoring prompt" of W-045's binding, nor "the same instructions to the reader" of A3.W.
  - Will's words: W-045, "Run the same frozen plan once more with the mid-size Claude model on my subscription as a
    second reader, then show me both."; W-046, "Restore the missing line so the second reader sees exactly the
    boilerplate the first reader saw, re-review the changed plan, then start the gate again from scratch."
  - Whether to write a version at all is the head's decision. This section takes no position.
- **What it does not allow:**
  - No third model without Will's word (A3.3: "No third model is tried."; A3.9 S4; §6 step 1b: "After a final gate
    failure no other model is tried without Will's word").
  - No reread of the failed anchor under version 1. A valid reply is final: the one retry is for invalid JSON only
    (reader protocol §6.1). A new version reruns all twelve, not the one that failed.
  - No change to the KIND, DEPARTURE or HEIGHT items presented as a "version". That is a change to the instrument, and
    it returns to starscream (§6 step 1b [v1.7]).
  - R1's verdict and records are untouched, and the single-writer route (§8) stays blocked by R1's AGAINST (A4.6, stop
    propagation).
- **Which stop this is.** The gate printed "G0 failed and no version 2 exists". A3.9's S4 reads "G0 fails after the
  versions, or the stance diagnostic fails | no essay read; no third model | Will". No version 2 or 3 has been written.
  So whether this is S4's final failure, or a wait for a head-written version 2, is the head's reading to record. The
  record holds only that version 1 failed and that no later version exists. Commit 6984a52's message names it S4, to
  Will. [review §8 finding 1] The frozen runner also refuses to continue this gate: `runloop.fresh_reasons` rejects any
  word while `gate_log.jsonl` is not empty, so a version 2 would need a script change and therefore a new amendment before
  its calls. The head's reading, recorded here: nothing under the documents in force reaches an essay; the choice is
  Will's (accept the failure; a reworded prompt under a new amendment, at most 40 calls, returning to him before any essay,
  the two readers then not under the same instructions; another reader, which his words do not authorise).

### 8.7 Predictions scored

The owner's reading, for the scorer (predictions94.md: "by the run's RESULTS.md (#95) and starscream's review"). Neither
file was edited.

**predictions96.md** (sha256 `5b21e600…a08b`):

| # | prediction (odds) | outcome |
|---|---|---|
| a1 | the first gate call passes the request check; S0 does not fire (75-90%) | **held**: `request_matches_preamble` true and `request_check.reasons` empty on `gate:v1:x0630` |
| a2-a5 | S0 fires, for each of four named reasons | did not occur |
| a6 | if S0 fires, the masked diff is kept | void: S0 did not fire |
| a7 | given a1, every later gate call also passes the request check (93-99%) | **held** on the 11 later calls made (the "39 more" assumed a G0 pass) |
| a8 | the budget figure reads 15000000 on every call that writes the line (95-99%) | **held** on all 12: the figure is compared as text (A4.1 (e)) and every check matched. As A4.9 notes, the budget setting of A4.1 (a′) closes one of a4's routes. |
| c1 | five-hour utilization under 0.50 at the restart's first call (80-95%) | **held**: 0.16 |
| c2 | seven-day utilization under 0.40 at the replicate's last call (75-92%) | **held** at the last call made (0.18, x0384); final only if the replicate makes no further call |

**predictions94.md** (sha256 `85373e26…d147`):

| # | prediction (odds) | outcome |
|---|---|---|
| S0.1-S0.4 | capture: version, conditions, one body, diff within the allowed differences | **held**. The capture record has `claude_code_version` 2.1.311, every condition true, `n_bodies` 1 and `template_sha256` `5628520e…d959`. `template_diff.txt` is within A3.1 (e), and starscream's diff check gave GO (a46eda8). |
| S0.5, S0.6, S0.8, S0.9 | a parameter or text difference at the capture; a stop at (b) or (c) | did not occur |
| S0.7 | the capture's reply parses | not scorable: the capture record holds no parse field |
| S1.1 | G0 passes on version 1 (55-80%; central 68%) | **missed**. The route the basis named, Bill of Rights anchors above 2, did not occur (bor-p02 1, bor-p07 1). The miss is on a 1787 anchor. |
| S1.2 | G0 passes within the three versions (62-85%) | open: held only if a head-written version 2 or 3 passes; missed if none is written or both fail |
| S1.3 | stance diagnostic passes (80-95%) | not scorable: no probe was read |
| S1.4 | **the gate passes** (60-82%; central 72%) | **outcome FAIL** as the gate stands (`gate_result.json` `passed` false); missed unless a later version passes G0 and the stance diagnostic, and even then the replicate holds for Will (S6) |
| S1.5 | ordering verdict (reported only) | not scorable: no probe was read |
| S1.6 | direction anchors pass, 6 of 7 (35-65%) | not computed by the frozen gate on a G0 fail. The desk tally (§8.5) gives 7 of 7. The scorer decides whether a desk tally scores the row. |
| S1.7, S1.8 | conditional on a pass | void |
| S2.1 | the replicate reads no essay (22-45%; central 32%) | the replicate stopped before step 2 with no essay read. **Held** if the stop is final. On every route the protocol leaves, no essay is read without Will's word (S6). |
| S3.1-S3.6 | the reads (given the gate passed) | void: the gate did not pass |
| S4.1-S4.14 | R2's verdict | **unscorable**: no read, so no R2 verdict |
| S5.1-S5.6 | knife-edge facts | **unscorable**: no R2 verdict |
| S6.1-S6.13 | agreement and correlations between the readers | **unscorable**: no R2 verdict and no R2 essay placement to compare |
| S7.1-S7.4 | joint outcome (unconditional) | as the record stands, S7.4 ("no second reading", 25-50%) is the outcome and S7.1-S7.3 did not occur; final when the stop is |
| S8.1, S8.3-S8.5 | calls given reads complete; running time to the last read; the time projection; the 3-hour cap | **unscorable** (time and calls): no read was made, and the projection was never computed |
| S8.2 | median latency 8-22 s | written for the replicate with its reads. On the 12 gate calls the median was 2.39 s, below the range. The scorer decides whether a gate-only run scores the row. |
| S8.6 | notional cost $8-25 for the replicate | built on about 913 calls; $0.0924 so far (§8.1), far below. The scorer decides whether it is void. |
| S8.7 | no key and no overage on any call (prediction: under 1% that one appears) | **held** on all 14 calls |
| S8.8 | wall time over counted time by more than an hour, given a pause | void: no pause |
| surprises | the five "would surprise" items | none occurred: four need verdicts, and the templates differed only in the model line (S0.4) |

### 8.8 For Will, in plain words (for the head to carry)

These three sentences use no label Will did not make up himself:

> Before the second reader may read any essay, it is first tried on twelve short passages whose right answers we fixed
> in advance: five proposals that the Constitution contain words it already contains, which must come out as fitting it
> completely, three later amendments, which must fall within limits we wrote down, and four articles of the old
> Confederation, which must come out as clashing with it.
> The mid-size reader got eleven of the twelve right, but on the Constitution's own taxing clause, offered as itself, it
> said the proposal partly clashed with the Constitution, because it counted as missing a separate rule from a later
> section (that a head tax must follow the census), which the proposal did not touch.
> Under the rule fixed before any call, one wrong answer on these known passages stops this reader here: it has read no
> essay, so there is no second verdict to show you beside the first, and it will read no essay without your word.

### 8.9 Not verified, and how to reproduce

**Not verified:**
- Why R2 read the anchor as it did. The only evidence is the one call's note, and that call is not repeated (§8.6).
- Whether a prompt version 2 or 3 would change the reading. None exists.
- What raised the five-hour utilization between 22:18Z and 23:18Z.
- A4.10's limits stand: the match shows the request equal to the template, not the diagnosis's whole cause.

**Reproduce** (read-only; no call):

```bash
cd records/runs
cat 20261028-second-reader-run/gate_report.txt
python3 -I -c "
import json
plan = json.load(open('20261028-direction-check-run/plan_gate.json'))['anchors']
key = {d['oid']: d for d in map(json.loads, open('20261028-direction-check-run/gate_key.jsonl')) if 'oid' in d}
r1 = {r['item'][8:]: r for r in map(json.loads, open('20261028-direction-check-run/gate_log.jsonl')) if r['item'].startswith('gate:v1:')}
r2 = {r['item'][8:]: r for r in map(json.loads, open('20261028-second-reader-run/gate_log.jsonl'))}
for o in plan:
    a, b = r1[o]['parsed'], r2[o]['parsed']
    print(key[o]['unit_id'], o, key[o]['expected_option_2'],
          [a[k] for k in ('kind', 'height', 'departure', 'stance')],
          [b[k] for k in ('kind', 'height', 'departure', 'stance')],
          r2[o]['conditions_ok'], r2[o]['total_tokens_reminder'], r2[o]['total_tokens_reminder_budget'],
          r2[o]['result_meta']['usage']['output_tokens'], r2[o]['latency_s'], r2[o]['result_meta']['total_cost_usd'])
"
```

tracker #95; tracker #96

## 9. Will's decision: the failure accepted (W-047)

Will's words, 2026-10-28, after the head's plain-words account of §8 with three numbered choices (1 accept the failure, the head's pick; 2 reword the gate's surrounding instructions once; 3 a reader from another maker): **"1, fine. go"** (`theory/APPROVALS.jsonl`, W-047).

Consequences:

- The second reader (claude-sonnet-5-5) is **not qualified** under PROTOCOL.md §5.4 and Amendment v4.0 as written: G0 failed on version 1 (anchor const-p025 out of range; §8.2). It read no essay and will read none. There is no second verdict and no side-by-side report (`compare.py` was never run).
- The first reader's verdict (tracker #92, `records/runs/20261028-direction-check-run/RESULTS.md` §15: **AGAINST at the bar**, 60 steps, 19 moved, 6 our way, 13 the other way, ceiling 13) **stands alone**, with this gate failure recorded beside it as the one attempted replicate.
- No gate prompt version 2 or 3 is written; no third reader is authorised. Either needs a new decision of Will's and, for a reworded prompt, a new amendment version (§8.6).
- Final call count for the replicate: **14 of 1,078** (1 capture, 1 stopped first-run gate call, 12 gate calls); no money; notional cost 0.092 USD at API prices. The ceiling closes here.
- Tracker #94 (Amendment v3.0), #95 (this run) and #96 (Amendment v4.0) are complete on the head branch and await merge to `main` on Will's word.

tracker #95
