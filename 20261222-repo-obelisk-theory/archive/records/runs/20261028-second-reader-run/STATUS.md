# STATUS: the second-reader replicate (tracker #95), 2026-10-28: the gate under Amendment v4.0 (script change tracker #96)

**Where it stands.** Amendment v4.0 went in force at a8577b5. The gate ran from scratch under `--word a8577b5`, and its
files were committed at 6984a52.
- All 12 anchor calls held every condition, and each matched the kept template. The two settings restored the
  token-budget line: every record has `total_tokens_reminder` padded-countdown, `total_tokens_reminder_budget` 15000000
  and `request_matches_preamble` true.
- **G0 FAILED on prompt version 1.** const-p025, the Constitution's own taxing clause proposed as itself (expected
  departure 0), scored 2. Its note read the proposal as lacking the capitation rule, which is another clause. The other
  11 anchors were in range.
- No version 2 exists, so the gate stopped before the probes and before any essay. **No essay was read, and there is no
  R2 verdict.**
- Calls: 14 of 1,078 (capture 1, the stopped first run 1, this gate 12), 17.016 s counted, no money.
- RESULTS.md §8 has both readers' anchor tables, the predictions scored, and the three plain sentences for Will.
- **Next is the head's and Will's:** a head-written prompt version 2 or 3 (changing none of KIND, DEPARTURE or HEIGHT; a
  pass under it holds for Will before any essay, S6), or the stop recorded as final (S4, to Will). No third model
  without Will's word, and no reread of the failed anchor.

## The script change of Amendment v4.0 (tracker #96): committed at 863d9cd and 92e418d, frozen by the in-force commit a8577b5

**Changed** (DIFF.md has every line against 8cef71a; the closed list of A4.6 (a), plus make_diff.py):
- `reader_call.py`: `--settings` is exactly
  `{"enabledPlugins":{...three false...},"totalTokensReminder":"padded-countdown","totalTokensReminderBudget":15000000}`;
  each call record names both values (`total_tokens_reminder`, `total_tokens_reminder_budget`).
- `request_check.py`: on a mismatch, a masked unified diff per differing key (context 1, at most 120 lines and 4,000
  characters), or `<withheld: the diff of <key> still held <kind> after masking>`, the kinds including any address's
  local part of 4 or more characters (review of the scripts, finding 2). Reasons unchanged.
- `capture_sonnet_template.py`: the capture record logs `usage` (no capture is made under v4.0).
- `runloop.py`: `calls_spent()` = capture records + every `gate_log-run<n>-stopped.jsonl` record (2 now; cap 1,076);
  the gate and the reads refuse unless both stopped logs are present with their sha256 and committed; the gate refuses
  unless `gate_log.jsonl` and `stops.jsonl` are absent or empty (a resume after its own pause aside); clock records
  carry `run`.
- `inforce.py`: the v4.0 guard (A4.5 items 1-7), no key-move exception, the three reviewed-state constants set to
  c16dc53 (section c8372dc0…fcceb) and predictions96.md 5b21e600…a08b, the v3.0 text pinned to 8cef71a (c9bcb808…0e55).
- `verdict.py`, `compare.py`: A4.1 (d)'s sentence, A3.0 items 9-10, and the stopped call's cost and version beside R2's
  verdict (review96 note 6).
- `dry_checks.py`: `command_check()` allows the model and the two settings keys only. `mock_reader.py`: two faults.
- `pin_inputs.py`: pins predictions96.md, the capture log and the two stopped logs. `make_diff.py`: DIFF.md against
  8cef71a (not on A4.6's list; named for the head).
- Tests: 106 passed (`tests-output-96b.txt`; the first pass `tests-output-96.txt`). Dry checks PASS, `claude --version` 2.1.311 (`dry_checks-output-4.txt`).
  `hashes.json` re-pinned at c16dc53: 38 files, 2 absent, 16 R2 scripts.

**Then not run, now settled by the gate's calls.** That 2.1.311 honours both keys under `--setting-sources ''` was
untested at the desk. S0, the first gate call, tested it, and it passed (RESULTS.md §8.1). The masked diff has still
run on mock bodies only, because no mismatch occurred.

tracker #95; tracker #96
