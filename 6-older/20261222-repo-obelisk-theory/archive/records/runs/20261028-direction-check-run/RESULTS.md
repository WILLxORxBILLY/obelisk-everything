# Results: the direction-check run, phase 1 (tracker #92)

```text
tracker: #92   owner: ratchet   reviewer: starscream (review.md, PASS WITH CHANGES, 9 findings, applied [F1]-[F9])
worktree: .claude/worktrees/obelisk-head-2-a53011; every step committed by the head (8b2584c phase 1, aa73c72 the
  format gate, ed149b8 step 0, 9be2c3e the reader gate, 6dd16d6 the reads and the verdict, 50f4a9c the review);
  nothing committed by the owner; the errata of the review are committed at 9655f70 (recheck PASS; the head's three trivial fixes after it)
protocol: #91 PROTOCOL.md v1.9 IN FORCE at 9e48f72 (W-043, W-044), with Amendment v2.0 IN FORCE at bcc0423
  (pin corrected at 549f3ea)
status: [F3] DONE. The direction check ran to a verdict: AGAINST at the bar (60 steps available, 19 moved, 6 our
  way, 13 the other way; 13 is the smallest count that clears the bar), with the dependence and margin facts of
  §15 beside it [F2]. The format gate passed; the reader gate passed on claude-haiku-5-5, prompt version 1; the
  reads were complete with no stop.
calls: 921 Claude reader-route calls in all (9 verification and exploration, 40 gate, 872 reads), 379 left of the
  1,300 ceiling; 252 Founding Reader tool calls (free).
money: none (subscription route; every call's init reports apiKeySource "none"; overage disabled at org level).
reading guide: [F3] §1-§10 are the phase-1 record (written when step 0 had stopped at the blinding check), kept
  as written except for the [F3] marks; §11-§15 supersede them where they differ.
```

The earlier phase-1 report (written when the D1 condition was still open) is kept unchanged as
`RESULTS-phase1-first-report.md`; its §2 (the verification outcome, condition by condition) still stands and is
not repeated here.

## 1. What changed since the first report

| file | what |
|---|---|
| `fr_extract.py` → `fetch_raw.jsonl`, `fetch_log.jsonl` | the Founding Reader fetch, every call byte for byte from this agent's transcript, deduplicated by tool-use id: 252 calls, all at `founding-source-1.4a74854da765` |
| `blind.py` | blinding (reader protocol §7.2 steps 2-5), one function for essays and gate items; the one fix F1 as a separate switch (`fix=`); condition 3 with words after blinding and the quotation share on the tool text (v1.7 §4.1) |
| `spelling_map.json` | the step-5 pool scan (no side labels), 57 mappings, with the exclusions listed in the file |
| `blinding_check.py` | the §7.3 check (table plus 5-fold-by-document format-only naive Bayes), on the eligible set |
| `step0.py` | step 0 in v1.7's order: fetch → blinding → condition 3 → check → at most one fix → rerun once → only on a pass, the draws, ids, keys and plans; the 55-step stop on available steps; the gate items with reference-hash checks; the module's step-0 report |
| `step0c.py` → `step0c/` | step 0c: #88's 45 tests and `repro88.py` rerun in this checkout against the pinned module hash, every output in this folder (repro88's output folder pointed here at run time; #88's folder untouched, checked with `git status`) |
| `request_check.py`, `preamble.json` | the per-call request check (§3 below) |
| `reader_call.py` | added: the Claude Code version condition (2.1.311); the outcome classes (read / invalid / missing / broken / provider_error); the request check required for every scored reply; the date line logged per call |
| `runloop.py` | shared by the gate and the reads: the guard, the call and clock ledgers, the stops record, dispatch with resume after a provider error |
| `gate.py`, `reads.py`, `verdict.py` | steps 1b, 2-3 and 4 (§5) |
| `mock_reader.py`, `test_runner.py` | the mock reader and 38 tests (§6) |
| `blinding_variants.py` → `blinding_variants.md` | a diagnostic only, for the head's decision (§4) |
| `superseded-step0-v1.6-order/` | the step-0 outputs made earlier under v1.6's order (draws before the check, check on the chosen set); kept as evidence, never an input |
| `mock/` | draws made by `step0.py --mock-draws` after the failed check, every file headed NOT_FROZEN, used only by the tests |

## 2. Step 0: fetch, condition 3, blinding check

`step0_report.txt` (the run that stops), `mock/step0_report.txt` (the same, continued into mock draws).

- **Fetch.** 70 documents, 992 units; every document's unit count equals Appendix A's metadata column (no
  mismatch logged). 252 tool calls, all at the pinned source version.
- **Condition 3** (60-350 words after blinding; quotation share ≤ 0.5 on the tool text, `["]` read as a quote):
  **689** of 992 pass. The fix F1 changes no eligible paragraph (+0, −0).
- **Gate items** (`gate_items.jsonl`, 40 rows plus a header): 12 anchors and 28 departure probes. Raw-text sha256:
  40 of 40 equal a full reference hash (the three probe-source files), 32 also match a 12-character prefix in
  `probe-verification.md`, none differs, none lacks a reference. Ready for the head to commit; it carries the
  shown (blinded) text and its hash, which `gate.py` checks before every gate call.
- **Provisions** (`provisions.jsonl`): 46 Constitution units, verbatim, with sha256.
- **Blinding check, on the 689 eligible paragraphs:**

| check | blinding | table | classifier side AUC | result |
|---|---|---|---|---|
| 1 (`blinding_check-1-frozen-steps.md`) | frozen steps 2-5 | colon ratio and dash ratio outside 0.5-2 | 0.732 | FAIL |
| 2 (`blinding_check-2-fix-F1.md`) | plus F1: dash → comma, colon → semicolon | passes | 0.649 (pass ≤ 0.60) | FAIL |

  By v1.7 §4.1 a second failure stops before any draw. **No paragraph was dropped.** F1 is the builder's choice
  of the one fix (it removes exactly the two table failures check 1 named); it is not committed (the brief
  forbids the owner's commits), so the head commits it with its diff if it is kept.

## 3. The per-call request check (§2.5 (g′)), named

Method: each call runs with `OTEL_LOG_RAW_API_BODIES=file:<fresh per-call folder>`, which makes Claude Code
2.1.311 write the raw body of every API request it sends. `request_check.check_dir` normalises each body
(the account e-mail → `<account e-mail redacted>`, the date value → `<date>`, the per-call working directory →
`<CWD>`, three billing ids → placeholders under a strict pattern) and requires: the normalised preamble equal to
`preamble.json` (normalised sha256 `57c102dcee2f9a1e45c697773047e35b5b74de6acf767698a6f9511e6348980f`), system
block 3 byte-identical to the frozen prompt passed, the user text byte-identical to the paragraph passed, and
nothing else (three system blocks, two messages, tools `[]`, the pinned model, effort low, the same top-level
keys). The body's sha256 and date line are logged; the folder is deleted (it holds the e-mail). A scored reply
without a matching body is a broken condition and stops the check. This is the direct form, not the weaker
indirect one.

- The template was captured from exploration call E3's raw body (sha256 `b702503197f3…66d8`), not E2's session
  record as v1.9 §2.5 (g′) says. The placeholders were then renamed to v1.9's by string replacement, no new
  call (`preamble-placeholders-v1.json` keeps the first version, sha256 `9246e6f8…54e9`).
- **Not checked:** the values of the request keys `betas`, `context_management`, `diagnostics`, `max_tokens`,
  `metadata`, `stream`, `thinking`, `thread` (only their presence). E3's body was deleted before the check
  existed, so these values are not in the template.
- **Not yet run on a real call.** The check is tested on the mock (§6), which writes bodies built from the
  template; it has never compared a body the real CLI wrote. **The first gate call is therefore dispatched
  alone** (§11): its request check completes before any further call is dispatched, so a template mismatch
  stops the check after one call, before any scored evidence exists.
- A Sonnet 5.5 switch needs its own template, captured by one call (§11); planned, not run.

## 4. Why the check fails, and what the head can decide

The diagnostic line in `blinding_check-2-fix-F1.md`: the side signal left after F1 sits in the comma rate (own
AUC 0.78, more commas on the opponents' side) and the capitalised-word rate (0.29; after sentence case that is
the count of sentence starts, so sentence length). Neither is typography. `blinding_variants.md` reruns the same
check under five other single typographic fixes in place of F1: every one fails (AUC 0.641-0.666). So no
single fix of the kind §4.1 allows passes this check on these paragraphs. I did not try anything that changes
commas inside sentences or splits sentences: that edits the instrument, which is for the head and Will.

The choices I can see, none mine to make: (a) report the check failed and stop the direction check here; (b) a
protocol change that accepts a stated residual side signal (the reader is told nothing about sides; the check
measures whether format alone predicts side); (c) a heavier normalisation, as a change to the instrument with
its own review; (d) a different check (for example the classifier without the comma and sentence-length rates,
with those two reported beside). Note that the reader protocol's check is by side only; an AUC of 0.65 says a
format-only classifier separates the sides somewhat better than chance, not that the reader uses it.

## 5. Steps 1b-4, built, not run

[F3] Phase-1 record. All three have since run: the reader gate (§14), the reads and the verdict (§15).

All three refuse to call while step 0 has not passed, without `--word <commit>` (the head's word, checked to be
a commit in HEAD's history), and while their frozen inputs are not committed and unchanged (`runloop.guard`).

- **`gate.py` (1b).** G0: 12 anchors under version 1 (the frozen option-2 prompt), scored by
  `stepclass88.g0_check`; on a G0 failure it stops and says a version 2 is the head's to write
  (`gate_prompt_v<n>.txt`, committed), and refuses a version whose KIND, DEPARTURE or HEIGHT line differs from
  version 1's; at most 3 versions, each G0 from scratch. Then the 28 probes once under the passing version;
  `stepclass88.reader_gate` decides. Joins `gate_key.jsonl` only; never opens `key.jsonl`. Overlap probes are
  read under their gate opaque id here and again by `reads.py` under their paragraph id. Log `gate_log.jsonl`.
- **`reads.py` (2-3).** The jitter sample round by round (50 × 5), then the single reads in the frozen essay
  order, up to 4 in flight, one fresh call each; invalid JSON one retry, then missing. Opens no key. Requires
  the gate passed and the same prompt (by sha256) as the gate's passing version. Log `reads_log.jsonl`.
- **Stops and resume (`runloop.run_step`).** Final stops: broken D1 condition, the call cap (gate and reads
  together, min(⌈1.15 × 936⌉, 1,291) = 1,077), the 3-hour running time, an outage unresolved 7 days after it
  began. A provider error (an error result, such as a usage-limit refusal) is an error state: the step waits and
  retries; the first 10 minutes count toward the running time, then the clock pauses; after 30 minutes' waiting
  in one session the step pauses and rerunning resumes the same step on the items without a final outcome.
  Every stop or pause goes to `stops.jsonl`.
- **`verdict.py` (4).** Reads `stops.jsonl` first. Any final stop at steps 2-3 → it prints INCOMPLETE and calls
  nothing else (review91 finding 6). Reads not finished and no stop → it refuses. Otherwise it joins
  `stands.json` (the key, opened here only) to the reads and calls `stepclass88`: governing rule B, reading A;
  beside: rule A (`repeat_variance='pooled'`, pooled re-read variance at its upper bound) on readings A, B
  (Option E by trimming) and C; rule B on readings B and C; the keyword subset. The power-cost sentence sits
  beside every verdict line, side line and without-Hamilton line; the wobble line, each G0 version's result,
  the date lines and the sentence about the added lines sit beside the verdict.

## 6. Tests (mock reader only; no CLI process, no model call)

`~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-direction-check-run/test_runner.py -v -p no:cacheprovider`
→ **42 passed in 1.96 s** (`test_runner-output.txt`; 38 at 8b2584c, four added in §11; the suite was also
run 25 times in a row after the last change with no failure). Every test replaces `reader_call.SPAWN` with the mock and
points `reader_call.CLAUDE` at a path that does not exist. Covered: the frozen prompt and slot; a valid call
with every condition and the body folder deleted; each of seven broken conditions (tools, version, API key,
model, an altered preamble sentence, an extra system block, an altered prompt) broken and never retried;
invalid JSON → retry → missing, or read on the retry; provider errors (with and without a body) neither broken
nor missing; at most 4 in flight (reaches 4); the call cap never exceeded, retries counted; a broken condition
stops dispatch; the time cap; resume after a provider error; the 10-minute clock rule; the 7-day stop; pause
and rerun reading only the remaining items; resume at the retry; a final stop blocking later dispatch; the
guards refusing in this folder; the gate end to end (40 calls, pass), a G0 failure stopping at 12 calls without
a head-written version, the locked lines, a tampered text refused; the reads end to end (872 calls, dispatch in
the frozen order, no key opened); the verdict end to end on mock reads; Option E giving 57 steps; **the required
INCOMPLETE test: a cap stop with 19 of 20 steps complete gives INCOMPLETE without calling
`direction_check` (the module alone gives WITH on those reads), and the same reads without a stop give the
module's verdict**; every final stop kind at steps 2 and 3 gives INCOMPLETE; the quotation share on the tool
text; the keyword rule's strict maximum.

Step 0c (`step0c/step0c.json`): #88's tests `45 passed in 54.16s`; `repro88.py` 45 of 45 reproduced.
`python -m pytest package/tests` was not run: nothing in `package/` changed.

## 7. Counts and projection (from the mock draws: NOT frozen)

These come from the draws the stop forbids; they are what the frozen draws will be if the head keeps the
present eligible set (the draws depend only on it).

- Units 992; eligible 689; chosen 672 (15-per-essay cap, `Random(1787)`); one essay with a single paragraph
  (cato-7); one look with q < 2 (Cato on const-p063).
- Distinct steps: reading A 61 (43 defender, 18 opponent); **available under the governing error 60** (stop line
  55: OK); reading B, Option E by trimming, 57; reading C 41.
- Jitter sample 50 (25 + 25, `Random(1788)`, no shortfall); single reads 622; overlap set 7 (b1-p011, b5-p008,
  b6-p004, f24-p004, f26-p010, f33-p002, f36-p009).
- Single-writer stands under Option E (for the record): 6 with four or more looks, 1 with six or more.
- Projected calls for steps 1b-3: 64 + 672 + 4 × 50 = **936**; cap 1,077; with the 9 spent, at most 1,086 of
  the 1,300 ceiling.
- Time: from the five verification calls' median latency 5.55 s (sequential calls), 936 calls at 4 in flight ≈
  1,300 s, about **22 minutes** (12% of the 3-hour cap; 25 minutes at the full 1,077-call cap). Not measured
  under 4-way concurrency.

## 8. Builder readings (mine; for the protocol owner to confirm or replace)

B1 footnote markers; B2 the editorial `["]` read as a quote, then removed; B3 single pen names capitalised only;
B4 narrow cross-reference reading (215 literal-only occurrences counted, not replaced); B5 sentence boundary;
B6 the spelling map's scan and exclusions; B7 gate order (anchors in the §5.3 table order, then the probes in
`probes.jsonl` order); B8 the blinding table's form rows are the old forms only; B9 curly double quotes count
as double quotation marks in the quotation share (four in the 992 units); B10 the keyword subset counts on the
tool text; B11 a stand enters the subset only when all its clauses lie in one topic. F1, the one fix (§2). The
earlier list (provision slot joined by one space, user turn the blinded text alone, reply parsing,
stream-json, built-ins off, effort low) stands; v1.7 §4.1 item 3 now states the one-space join.

## 9. Not run, not verified

[F3] Phase-1 record, superseded. The gate and the reads have run (§14, §15); the draws were made and frozen at
ed149b8 (§13); the request check has been compared with 912 real bodies (§14, §15). What is still not run is listed
in §15, "Not run".

- No gate call, no essay call, no further verification call.
- The request check on a real body (§3); the request values not in the template (§3).
- The draws are not frozen (§7); `key.jsonl`, `gate_key.jsonl`, `blinded.jsonl`, `stands.json`, the plans and
  `projection.json` exist only under `mock/`.
- Concurrency latency under the real CLI; the provider-error path on a real refusal (the mock's error result is
  my guess at its shape; a real usage-limit refusal could end before the init event, which the runner would
  treat as a broken condition and stop).
- Leftover empty call directories under `/private/tmp/obelisk92-*` (empty; not deleted).

## 10. How to reproduce (no reader call)

```bash
cd records/runs/20261028-direction-check-run
python3 -I step0c.py                    # #88's tests and repro88, outputs to step0c/ (~3 min)
python3 -I step0.py                     # step 0; stops at the blinding check (exit 1)
python3 -I step0.py --mock-draws        # the same, plus the NOT-FROZEN draws in mock/
python3 -I blinding_variants.py         # the diagnostic of §4
~/.venvs/obelisk/bin/python -m pytest test_runner.py -q -p no:cacheprovider
```

## 11. Preparations after 8b2584c (the head's instruction; no call made)

1. **The first gate call alone.** `gate.run_gate` dispatches the first pending gate call of every invocation
   by itself (one in flight) and dispatches nothing more until that call's record, with its per-call request
   check, is written. A mismatch with the preamble template (or any broken condition) stops the check there,
   after one call. Tests: `test_gate_first_call_is_alone_and_checked_before_any_other` (call 2 is dispatched
   only after call 1's record is in the log) and `test_gate_template_mismatch_stops_after_one_call` (a
   mismatching body: one call, a final stop at step 1b). This applies again after a model switch, since the gate
   then reruns from scratch.
2. **The one-call plan for a Sonnet 5.5 template** (`capture_sonnet_template.py`, not run; it refuses without
   `--word <commit>`; test `test_sonnet_capture_refuses_without_the_word`). One call, on the runner's exact
   command line with `--model claude-sonnet-5-5`. The system prompt is the frozen option-2 text with const-p025
   in the slot, as in V1-V3, and the user text is the synthetic paragraph of `verify.py`, so no source text is
   read. The request body goes to a fresh folder outside any repository. The init and result conditions are
   checked as on every call. Exactly one body must be written. It is masked the same way as Haiku's (e-mail →
   `<account e-mail redacted>`, date value → `<date>`, cwd → `<CWD>`, billing ids → placeholders), and its shape,
   its model, the byte-identical prompt and paragraph, and the absence of any e-mail are checked. Then it is
   written to `preamble-claude-sonnet-5-5.json`, the body folder is deleted with its hashes appended to
   `removed_files.txt`, the call is logged to `capture_sonnet_calls.jsonl` (10 spent after it, 1,290 left), and the
   differences from `preamble.json` are printed for review. Expected: the model id and the environment block's
   model line. The model id `claude-sonnet-5-5` is my reading of "Claude Sonnet 5.5"; the init event of that
   call shows whether the CLI accepts it, and if it does not, the capture stops. After a good capture the switch
   is one committed line, `reader_call.MODEL = 'claude-sonnet-5-5'`. `request_check` now picks its template by
   model (`TEMPLATES`), so a Sonnet call is checked against the Sonnet template and a missing template refuses
   (test `test_template_is_chosen_by_model_and_sonnet_has_none_yet`).
3. **A tightening in `run_batch`:** every finished call in a wait round is judged before any new call is
   dispatched (before, a dispatch could follow a finished call in the same round before a broken one in that
   round was seen). At most one dispatch can still slip into the instant between a broken call writing its log
   line and its result reaching the dispatcher. `test_broken_condition_stops_dispatch` now asserts exactly that;
   its earlier bound, at most 10 calls in all, failed 2 times in 20 runs, which is how the gap was found.
4. **Waiting on #93.** The amendment that defines the format-score drift check is not committed as of this
   writing. Nothing of it is computed.

## 12. The format gate of Amendment v2.0 (tracker #93), built and run once: IDENTITY STOP

- **Built:** `format_gate.py` (A2.3-A2.7: D1-D3, each the direction check's sign test in both orientations; one
  naive-Bayes fit on all 689 eligible paragraphs; per-look scores, uncapped; step floor 0; the per-run table with
  the 13-feature split of D1-moved windows; side and without-Hamilton qualifiers; the (f) warning; the A2.7
  estimator; the guard, with the in-force line tested at the top of the amendment's header block, the
  output-exists refusal and the invocation log; an identity STOP or a crash writes only to the log).
- **Tests:** `test_format_gate.py`, T1-T11 on made-up data (T1-T6, T8, T11 for each of D1-D3; 28 tests): **28
  passed in 1.16 s** (`test_format_gate-output.txt`). Every test asserts `paragraphs.jsonl` was not opened.
  T10 refuses 3378cfa (its amendment header starts "NOT IN FORCE ...", while the words "IN FORCE" appear in it)
  and accepts bcc0423. T9 uses made-up feature rows with a side-neutral comma drift (fixed seed 9). Over seeds
  1-20, D2 failed in all 20 and D1 passed in 19; seed 1 gave D1 a WITH.
- **The one run** (`python3 -I format_gate.py --word bcc0423`, 2026-10-28T14:32:14Z, HEAD bcc0423, script sha256
  f201e07c…c387): **IDENTITY STOP, no gate verdict.** `format_gate_invocations.jsonl` holds the record; no
  `format_gate.md` or `format_gate.json` was written. The one mismatch: A2.3 pins `runs85.json` at blob
  `2368dc850581`. The file's blob is `2368dc8505f7817c…f8fd`, the same at 8b2584c, at bcc0423 and at the only
  commit that ever touched it (cf7db73). So the pin looks mistyped (the first ten characters agree), and the
  file has not changed. Before the stop, the whole-scope check found all 992 blinded texts reproduced and 689
  eligible. The side-AUC check had not yet run.
- **Not done:** I did not edit the pin. It is the amendment's text, and a rerun after an identity STOP is allowed
  (A2.4). Once the head corrects A2.3's blob in a commit, the rerun is `--word <that commit>`, with the BLOBS
  entry in `format_gate.py` changed to match the amended text.
- **Pin corrected** (the head's instruction, after A2.3 was corrected at 549f3ea): the `runs85.json` entry in
  `format_gate.py`'s BLOBS changed from `2368dc850581` to `2368dc8505f7`, with nothing else changed. Every later
  invocation record carries a `pin_change` field saying so. Tests rerun: 28 passed.
- **The rerun** (`--word 549f3ea`, 2026-10-28T14:33:41Z, HEAD 549f3ea, script sha256 d2c22bc0…8e3a): **CRASH, no
  gate verdict**, logged only (`format_gate_invocations.jsonl`, `format_gate-stdout-rerun.txt`); no
  `format_gate.md` or `format_gate.json` was written. The cause was my bug, not the data. `compute()` asked for
  the side of every document in the metadata, and the metadata also lists documents outside the 70 (the Articles
  of Confederation's drafter is on neither side), so `side_of_writer` raised before any score was computed. The
  identity checks had passed this time, because the crash comes after them in the code. The side-AUC check had
  not run.
- **Fixed, not rerun:** sides are now taken only for the eligible paragraphs' documents. The code after the
  identity checks is now its own function, `gate_from_eligible`. Two tests were added. One runs `compute()` past
  stubbed identity checks with the real metadata, which is the path that crashed. The other runs made-up texts
  through features, the fit, the tests, the report and the JSON. The suite is now **30 passed in 1.32 s**. A2.4
  allows a rerun after a crash that printed no verdict. I have not made that rerun, because the head said to run
  once; it waits for the head's word.
- **The crash rerun** (the head's word; `--word 549f3ea`, 2026-10-28T14:36:09Z, HEAD 98ac140, script sha256
  465b90f3…597e). A note record before it in `format_gate_invocations.jsonl` states the crash, the fix and that
  no score existed. **Outcome: PASS.** `format_gate.md` (sha256 38237947…ca7b), `format_gate.json` (20934a90…74a9)
  and `format_gate-sidecheck.md` (the identity side check reproduced 0.6492) were written.
  - Pooled, orientation + / −, all W = 60 (1 not available):
    - D1 NO COUNT / NO COUNT (M 3: 1 fall, 2 rises).
    - D2 UNDECIDED / UNDECIDED (M 15: 7 falls, 8 rises).
    - D3 UNDECIDED / UNDECIDED (M 8: 4 falls, 4 rises).
  - No side or without-Hamilton line gives WITH or AGAINST on any test. Qualifiers: none. The flag that would
    qualify a pooled WITH is not set.
  - (f): no warning. The smallest p is 0.14 (D1, opponents). Pooled n+/n−: D1 29/31, D2 26/34, D3 33/27.
  - (e): τ̂/s_w is D1 0.240, D2 0.182 and D3 0.155, over 66 writer-date units.
  - The 3 windows moved on D1 are carried mostly by the apostrophe (Brutus 12 → 13), and by the question mark
    and comma (Federalist 65 → 66, 62 → 63).
- Next, only on the head's word: the cap draw and the rest of step 0 (with A2.3 (h) on the chosen set), then the
  reader gate.

## 13. Step 0 completed on the passed set (the head's word after the format gate's commit aa73c72)

`step0.py` now resumes at the cap draw when the side check has failed and a committed `format_gate.json` says
PASS (Amendment v2.0 A2.4). The module's `[STOP]` on its §7.3 item is printed as the module prints it and noted as
superseded. The report carries the side check's two AUCs, (d), (e)'s summary, (f) and (h). (h) first recomputes the
eligible-set gate and requires it to equal `format_gate.json`, which it does. Run 2026-10-28, exit 0,
`step0_report.txt` ends **STEP 0 (this run): PASS**. The stopped report is kept as
`step0_report-stopped-at-blinding-check.txt`. `paragraphs.jsonl`, `gate_items.jsonl`, `provisions.jsonl` and the
two blinding-check files were rewritten byte-identical to their commits. [F4] Corrected: the draw files are
byte-identical to the earlier `mock/` draws, **including** their first line, `"NOT_FROZEN": "mock draws after a
failed blinding check; for mock-reader tests only"`. That label is wrong. `step0.py` keys the banner to the side
check's result, which is still a failure under Amendment v2.0's resumption, and I did not change that when I
added the resumption. The files are nonetheless the frozen draws. They are seeded (`Random(1787)`, `Random(1788)`,
`Random(1789)`), hashed below, committed at ed149b8, and the cap draw was reproduced independently by the reviewer
(review.md). They are not edited: a hashed file stays as committed, and this note is the correction.

- Chosen paragraphs 672 (cap 15, `Random(1787)`). Jitter sample 50 (25 + 25, `Random(1788)`, the 7 overlap probes
  excluded, no shortfall). Single reads 622. Gate items 12 anchors + 28 probes, 7 of the probes overlapping the
  main run.
- Steps: reading A 61, **available under the governing error 60** (43 defender, 17 opponent; the 55 check OK).
  Reading B (Option E) 57. Reading C 41.
- (h) on the chosen set: D1 NO COUNT both ways (M 3), D2 UNDECIDED both ways (M 14, 6/8), D3 UNDECIDED both ways
  (M 8): the same pass on all three. No qualifier, no warning. That is prediction R13's input.
- Projected calls for steps 1b-3: 936; cap 1,077; 9 spent; 1,291 remaining.
- sha256: `draws.jsonl` d59c6bf3…3dd0, `key.jsonl` 4c9a143f…99f6, `gate_key.jsonl` 4f329777…e1e1,
  `blinded.jsonl` 6f674a10…cffcdd, `plan_gate.json` 3c66f580…2f38, `plan_reads.json` a6966d19…d25b,
  `projection.json` e3b70559…a22a, `stands.json` c7f53a28…59ee8, `step0_report.txt` e34495a5…62ba3,
  `step0.py` f9b56968…26efb8.
- Tests after the change: `test_runner.py` 42 passed (the guard test now uses a stopped report of its own, since
  the real one passes); `test_format_gate.py` 30 passed.
- Next, only after the head commits step 0: the reader gate (`gate.py --word <that commit>`).
- [F6] Run scripts' sha256 (step 0c asks for them; the step-0 report lists only stepclass88 and signtest85):

| file | at ed149b8 (step 0, frozen) | at 6dd16d6 (the verdict) | now (after the review's errata) |
|---|---|---|---|
| `reader_call.py` | 5d024108…fc126 | same | same |
| `runloop.py` | 3a8c3d22…d0a71 | same | same |
| `request_check.py` | bbd5afbc…19e54d | same | same |
| `gate.py` | 7b2655ee…a864f2 | same | same |
| `reads.py` | 688ec249…ef6114 | same | same |
| `blind.py` | c9d685bb…1ff4b2 | same | same |
| `step0.py` | f9b56968…26efb8 | same | same |
| `verdict.py` | f1939cf4…c3e082 | 03d17397…9dd664 | 7749490e…c3b5b5 |

  `verdict.py` changed after the freeze twice. The first change was made during the reads (14:43:44Z; the reads
  ran 14:42:57Z-15:02:49Z, the verdict at 15:03:10Z), before any key was joined. It added text only: the
  side-check sentence, the format gate's counts beside every AGAINST, and a flag that can only qualify a WITH. It
  could not see a score, and no count or class name depends on it; the reviewer's rerun was byte-identical. The
  second change is the review's errata ([F2], [F7], [F8], and two [note] lines). It also adds text only, and the
  rerun's verdict lines are byte-identical to 6dd16d6's (§15).

## 14. The reader gate (step 1b), run once on the head's word (`gate.py --word ed149b8`)

Run 2026-10-28T14:40:07Z to 14:41:06Z on `claude-haiku-5-5`, prompt version 1 only (option 2, sha256 d82d5748…ba4f).
`gate_log.jsonl`, `gate_result.json`, `gate_report.txt`, `gate-stdout.txt` and `clock.jsonl` hold the record.
**Gate: PASS.**

- **The per-call request check:** all 40 calls wrote exactly one request body each, and all 40 matched
  `preamble.json` with the frozen prompt and the item text byte-identical. Every other condition held on all 40:
  tools, MCP servers, plugins and skills empty; cwd the empty folder; apiKeySource none; Claude Code 2.1.311;
  model `claude-haiku-5-5` in init and in usage. The first call (gate:v1:x0630, anchor const-p025) was dispatched
  alone and ended at 14:40:10.781Z. The second started at 14:40:10.784Z, after the first call's record and check
  were written. This was the request check's first comparison with a body the real CLI wrote. All 40 calls ran
  under the date line 2026-10-28.
- **G0, version 1, all 12 anchors in range** (departure, option 2):
  - const-p025 0, const-p036 0, const-p042 0, const-p067 0, const-p004 0 (expected 0).
  - bor-p02 2 and bor-p07 2 (expected 0-2); bor-p10 1 (expected 0-1).
  - aoc-p19 3, aoc-p03 2, aoc-p21 3, aoc-p08 3 (expected ≥ 2).
- **Stance diagnostic: pass, 4 of 5** (pass needs 4):
  - b1-p011 1, b5-p008 1 (expected ≤ 1); b15-p004 2 (expected ≤ 2); f26-p010 0 (expected 0).
  - The miss: **pamin-p032 2 (expected ≤ 1)**.
- **Reported only:**
  - Ordering: pass. AUC 0.86 on the Federalist-contested pairs (7), 0.91 on the Anti-Federalist-contested
    pairs (11), 0.89 pooled.
  - Direction anchors: **fail, 5 of 7** (needs 6). aoc-p08 LG +1 and aoc-p19 LG +1 (expected ≤ −1).
- **Other probes outside their expected ranges** (reported-only roles, not in the verdict): f36-p009 2
  (accurate, expected 0); b6-p004 2 (contested, expected 1); ff2-p003 1 (ordering expected-0, expected 0; it
  enters the ordering AUC above).
- **Calls and time:** 40 calls (12 + 28), all valid on the first attempt, no retry, no provider error. 40 of the
  gate's 64 allowed. Running time counted 58.3 s (three batches: the lone first call, then the other 11 anchors,
  then the 28 probes); median latency 5.18 s. Calls in all now 49, 1,251 left of 1,300; 1,037 left of the
  steps-1b-3 cap of 1,077.
- No essay was read. The reads (steps 2-3) wait for the head's word.

## 15. The reads (steps 2-3) and the verdict (step 4)

### The verdict in plain words (for Will) [F1, F2, F5, F8]

> We had the reader place every paragraph of the 70 dated essays, without knowing who wrote them or when. Then
> we looked at each writer's essays on one clause of the Constitution in date order, and asked whether each new
> essay sat somewhere different from the one before it, by more than the essay's own uncertainty. That
> uncertainty is measured by how much the essay's own paragraphs differ from each other, the way you chose
> ("Change it").
>
> There were 60 such steps from one essay to the next. In 19 of them the writer's place moved by more than the
> uncertainty. In 13 of those 19 it moved higher on the cone or farther from its surface, which is the opposite of
> what our rule expects. In the other 6 it moved the way the rule expects. Thirteen was exactly the number fixed in
> advance for calling the result "the other way". So, as this reader placed them, **the essays moved the other way
> from our rule**.
>
> What that means, by the rule we fixed in advance: this result closes the route of reading a writer's own
> movement from these essays, for subjects drawn from the editors' links between essays and clauses and as this
> one reader placed them. It also stops the next planned step, the checks of one writer's run at a time. A
> narrower subject, or a second reader, could still be counted.
>
> How much weight it bears:
>
> - **It is the thinnest possible margin.** One step fewer the other way and the answer would have been
>   "undecided". Dropping any one of 11 particular essays (of the 70), or one of 15 of the 672 paragraphs, also makes it
>   "undecided". So does widening the uncertainty a hair (1.97 instead of 1.96).
> - **The steps are not independent.** The steps share essays. One essay, Federalist 69, is the starting point
>   of 4 of the 13 wrong-way steps, and dropping it alone gives "undecided".
> - **The direction is close to a coin toss.** 13 of 19 is not clearly more than half (about one chance in
>   twelve by luck). So what the essays show is movement both ways more often than the rule allows (about one
>   wrong-way step in ten), not a steady drift the other way.
> - **It is mostly one writer.** Almost all of it is Hamilton. Leave him out and only 2 steps moved.
> - **The opponents never moved, which says nothing about them.** Brutus, Cato and the Federal Farmer never
>   moved by more than their uncertainty in any of their 17 steps. That is not a sign that they stood still.
>   Their paragraphs differ much more within an essay on the departure measure (about 2.7 times the defenders'),
>   so their uncertainty is wider. Their largest step came to nine tenths of its uncertainty. Measured by the
>   reader's re-read wobble alone, they move in 13 steps. This is the price of the error measure you chose,
>   showing where paragraphs differ most.
> - **Neither measure fell on its own.** Neither of the two measures, taken alone, showed the falling our rule
>   expects.
> - **One reader, nothing to compare.** It was one small, cheap reader, and no second reader was run.
> - **This was given even odds.** Before the run we gave "the other way" about even odds (35-55%), and expected
>   it most likely from essays differing one from the next, or from the reader.
> - **Punctuation still tells the sides apart a little.** It was tested before any essay was read and found not
>   to move along the writers' runs on the three ways we measured it. Other aspects of style were not tested.
>   Of the 13 wrong-way steps, about as many also moved in comma use as chance would give.
>
> The check cannot say why the essays moved. It could be the writers. It could be that the editors' links also
> catch passing mentions, so one "subject" is really several. Or the reader could be adding its own shift from
> essay to essay. One hint, which decides nothing: among the 19 steps that moved, the change in height went along
> with the change in paragraph length (correlation 0.34, over 19 steps, within chance). Over all 60 steps there is
> no such link (0.02).
>
> Counted other ways: setting aside a lone first essay written long before the rest gives the same answer;
> counting only bursts of essays with no silence longer than two weeks gives "undecided".
>
> Before our instructions, the reader also saw a few general lines that are not ours, which Claude Code adds to
> every call on your subscription: a sentence saying it is a Claude agent, a note with your account e-mail, and
> the date and computer details. They mention nothing of the study, the essays or their writers.

### The numbers (`verdict_report.txt`, `verdict-stdout.txt`)

- **Governing** (error rule B, the look's own error; reading A): **AGAINST**, W 60 (61 steps, 1 not available,
  Cato on const-p063), M 19, C 6, V 13. Both bits fail (inward and downward). Side defender AGAINST (W 43, M 19,
  C 6, V 13). Side opponent NO COUNT (W 17, M 0). Without Hamilton NO COUNT (W 27, M 2, V 2). Spearman beside it
  (a proposal, never a stop): height +0.34, departure −0.27. Moved steps per stand: Hamilton's stands hold 17 of
  the 19, Madison's 2.
- **Beside, never governing:**

| error rule | look reading | verdict |
|---|---|---|
| B | B (Option E) | AGAINST (W 56, M 19, C 6, V 13) |
| B | C | UNDECIDED (W 41, M 14, C 5, V 9) |
| A, re-read wobble only (A.1), `repeat_variance='pooled'` | A | AGAINST (W 61, M 42, C 21, V 21) |
| A (A.1), `repeat_variance='pooled'` | B (Option E) | UNDECIDED (W 57, M 39, C 20, V 19) |
| A (A.1), `repeat_variance='pooled'` | C | UNDECIDED (W 41, M 27, C 15, V 12) |
| B, keyword subset (16 stands) | A | NO COUNT (W 25, M 4) |

- Beside every verdict line: the cost sentence and Amendment v2.0's side-check sentence. Beside every AGAINST:
  the format gate's pooled moved counts (D1 3, D2 15, D3 8). There are no format-gate qualifiers or warnings.
- **Reader wobble:**
  - Height: pooled re-read sd 0.061 h, upper bound 0.066; five identical reads in 8% of the jitter paragraphs.
  - Departure: pooled re-read sd 0.358 steps, upper bound 0.390; five identical reads in 58%.
  - Both coordinates identical in 6%.
- Not printed, by §5.3: look places, step sizes, the split of moved steps by coordinate.
- **[F2] Beside the verdict** (computed by `verdict.py` from verdict names and counts only, and matching the
  reviewer's independent code):
  - The steps share looks. Federalist 69 is the earlier look of 4 of the 13 against steps, and Federalist 21,
    31, 32 and 57 each enter 2. The binomial treats the 60 windows as independent, so its p (0.0057 at 13; 0.0146
    at 12) is not read as "unlikely under the rule" without that caveat.
  - Dropping one essay changes the verdict to UNDECIDED for 11 of the 70: Federalist 11, 12, 23, 24, 31, 32, 33,
    57, 69, 73 and 74. Dropping one paragraph changes it for 15 of the 672.
  - The reviewer found it UNDECIDED from an error-band multiplier of 1.97, and still AGAINST at 1.95 and 1.96.
  - 13 against of 19 moved: P(X ≥ 13; 19, ½) = 0.084, not distinguishable from a coin toss. The result shows
    moves both ways more often than the rule allows, not a steady reverse drift.
  - What does not move it (the reviewer): dropping the step floor; reading B; rule A at the upper bound or the
    point estimate.
  - The verdict stands under the frozen rule, with these facts beside it.
- **[F5] Why the opponents never move** (the reviewer's spreads; no place or step size):
  - Their looks are as large as the defenders' (median q 10), and their height spread within a look is about the
    same (median sd 0.109 against 0.103).
  - Their departure spread within a look is about 2.7 times the defenders' (0.85 against 0.32 steps), so their
    bands are wider, and their largest step reaches 0.91 of its band.
  - Under the re-read-wobble-only rule the same side moves in 13 steps (UNDECIDED, 7 with, 6 against).
  - Their NO COUNT is the power cost of W-042 where paragraphs differ most, not evidence that they are still.
- **[F8]** The height Spearman +0.34 is over the 19 moved steps (the reviewer: p about 0.16, within chance).
  Over all 60 available steps it is +0.02 (printed by `verdict.py`). It bears on no verdict.
- **[F9] Two notes.**
  - P2.3's miss (five identical height reads in 8%, predicted 25-60%) is internal to the predictions. A re-read
    sd of 0.061 h, inside P2.1's range, implies five identical integer reads in about 5-7% of paragraphs (the
    reviewer's rounding model). The two rows were consistent only at the bottom of P2.1's range. The miss biases
    neither error band.
  - The set-aside reading (Option E) follows the protocol's own wording: no 14-day condition, giving its 57 steps.
    stepclass88's built-in stand-in carries an extra "first gap over 14 days". Under that, too, the line is
    AGAINST (the reviewer). Nothing changes.
- **Two things in the printout to read with care:**
  - The governing line carries stepclass88's fixed AGAINST sentence. That sentence still names "the paragraph mix
    under the frozen error" among the causes, although under the governing error the paragraph mix is no longer a
    cause (§5.3 [v1.1]).
  - The same line shows "rule A reading for paragraphs read more than once: not declared", because the
    governing call is rule B, which needs no such reading. Rule A's lines used `repeat_variance='pooled'`.
  - Both come from the unchanged module. The verdict at 6dd16d6 was produced with no edit after the result. The
    errata rerun adds a `[note]` line under each of these two lines; it changes no number.

### The reads: calls, time, stops

- `verdict.py` was changed while the reads ran, before it ran and before any read was joined to the key. The
  change added Amendment v2.0's side-check sentence beside every cost sentence, A2.4's format-gate counts beside
  every AGAINST, and the qualification of a WITH by format-gate qualifiers or warnings. One test was added;
  `test_runner.py` now passes 43 of 43. Nothing was changed after the verdict.

- 872 calls: 250 jitter (50 × 5, dispatched first, round by round), then 622 single reads in the frozen order,
  up to 4 in flight. Run from 14:42:57Z to 15:02:49Z.
- All 872 calls were valid on the first attempt: no retry, no missing read, no provider error.
- **The per-call request check:** every call wrote one request body, and all 872 matched `preamble.json` with
  the frozen prompt and the paragraph byte-identical. Every other condition held on every call.
- All calls ran on Claude Code 2.1.311 and `claude-haiku-5-5`, under one date line, 2026-10-28.
- **Nothing stopped.** `stops.jsonl` does not exist, so verdict.py found no stop in the run log and went on to
  the module.
- **Calls in all:** 921 = 9 verification and exploration + 40 gate + 872 reads. That leaves 379 of the 1,300
  ceiling. Steps 1b-3 used 912 of their 1,077 cap.
- **Running time:** 1,250 s, about 21 minutes of the 3-hour cap (gate 58 s, reads 1,192 s). Median latency
  5.37 s.
- Money: none.
- The key (`stands.json`) was joined only in `verdict.py`. `reads.py` opened no key.

### [F7] The reads log is checked against the plan before any verdict

The reviewer showed that `verdict.py` silently averaged an extra, unplanned read: one more "read" record with
extreme scores for a single-read paragraph, added to a scratch copy. The real log has no such record (872 unique
items, equal to the plan). `verdict.py` now stops with no verdict, before loading the module or joining the key,
on either of two conditions: a record for an item not in the plan, or more than one final record for a planned
item (`log_check`). There are two new tests, `test_F7_an_extra_or_unplanned_read_stops_the_verdict` and
`test_F7_the_real_reads_log_matches_the_plan`. `test_runner.py` passes 45 of 45 and `test_format_gate.py` 30 of
30. Rerun on the real log, 2026-10-28: the check passes, and `verdict_report.txt` differs from the committed one
(6dd16d6) only by added lines. No line was removed or changed: the two `[note]` lines, the `[F8]` line and the
`[F2]` block. Every verdict line is byte-identical.

### Not run

The date probe, the second reader and the single-writer route (none authorised). Nothing was rerun, and no read
was replaced.

### predictions91.md, the P2 rows (scored)

| # | prediction | outcome | scored |
|---|---|---|---|
| P2.0 | the check stops before any essay is read: 50-75% | it did not stop; the gate passed | an odds item; the event that came about was given 25-50% |
| P2.1 | height re-read sd 0.03-0.08 h | 0.061 | **held** |
| P2.2 | departure re-read sd 0.15-0.45 | 0.358 | **held** |
| P2.3 | five identical reads: height 25-60%, departure 50-85% | height 8%, departure 58% | **missed** (height outside) |
| P2.4 | missing after the retry under 1% | 0 of 872 | **held** |
| P2.5 | ends INCOMPLETE: 2-6% | complete, no stop | an odds item; the event that came about was given 94-98% |

Inputs for the head's scoring of the other rows:
- **P1b:** G0 passed on version 1; the stance diagnostic passed; the gate passed; ordering passed; the direction
  anchors failed (5 of 7).
- **P4, against the governing verdict:**

| # | outcome |
|---|---|
| P4.1 | AGAINST |
| P4.6 | M 19 (range 12-35) |
| P4.7 | V/M 13/19 = 0.68 (range 0.50-0.72) |
| P4.8 | the downward bit fails |
| P4.9 | the inward bit fails |
| P4.11 | the opponents' M is 0, not ≥ 8 |
| P4.12 | without Hamilton NO COUNT, not the pooled AGAINST |
| P4.13 | reading B gives the same AGAINST; reading C gives UNDECIDED |
| P4.14 | A.1's reading gives AGAINST |
| P4.15 | A.1's and the governing reading agree (AGAINST) |
| P4.16 | height \|ρ\| 0.34 ≥ 0.3 |
| P4.17 | 1 step not available (range 0-2) |

tracker #92
