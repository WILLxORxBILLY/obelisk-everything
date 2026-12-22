# Register locator repair, 2026-11-10

Register repair 2026-11-10 (no tracker issue; lead session 346801cb). Bookkeeping only. Owner: ratchet, on the lead's brief.

Four rows of `theory/CLAIMS.jsonl` now point at the line that states their sentence. Only line numbers changed: 8 integers in 4 rows. No statement, status, kind, approval key or quote changed. No theory file was touched. Nothing was committed or staged, and `claims_register.py build` was not run. No pin was re-pinned, for the reason given under "Pins" below.

Input: the reconciliation's sections 1, 2.3 and 5 (`research/proposals/reconciliation-end-to-end-2026-11-10.md`). Tree: HEAD `5b95917`, with other sessions' uncommitted edits present and left alone. `theory/CLAIMS.jsonl` was clean against HEAD at the start, sha256 `8b5bd476...114b`.

## Rule

This is the reconciliation's rule. For a row's stored locator (its first carrier with a path; otherwise a location or source that has a line), collapse whitespace and strip `**` and backticks in the statement and in the file's lines. The row is complete when its statement is a substring of the cited line or lines. A row was changed only when all of these held:

1. Its statement is not on its cited line.
2. It is on exactly one line of the same file.
3. The register's own convention for that row's kind uses a line number.

The test ran across all 285 rows. Under it, 112 rows are incomplete before the repair and 108 after. That count is broader than the reconciliation's 71: this test also counts retired rows and every claim-map row without a line range. Either way, only four rows meet all three conditions.

## Changed, row by row

| row | file | old line | new line | matched text (line `new`) |
|---|---|---|---|---|
| CL-089 | theory/CURRENT-POSITION.md | 277 | 285 | "The separation of geometry and L2/L3 into reading sections does not assert independent mechanisms. ... This is reading organization, not an additional primitive structure." |
| CL-090 | theory/CURRENT-POSITION.md | 279 | 287 | "Source coverage has separate limits. ... The record does not claim complete recovery or complete interpretation of every historical source." |
| CL-091 | theory/CURRENT-POSITION.md | 281 | 289 | "Open research does not authorize an invented measurement method, assumption, or result merely to finish the record." |
| CL-198 | theory/CURRENT-POSITION.md | 275 | 283 | "The geometric state space surrounds the cone and the configuration's expressions, stays between base and apex levels, and has finite volume. Its drawing rule stays open (§12); configuration-dependence is retained." |

In each row two fields changed: `carriers[0].lines` went from `[old, old]` to `[new, new]`, and `approval.carrier.line` went from `old` to `new`. Each row has exactly one carrier, in the same file, and no `source` field. The THEORY.md `locations` on these rows were not touched, because they are a different file.

How each change was checked:

- **Text.** The edit was a pure digit substitution at the same length. Characters changed: 6, 6, 3 and 6.
- **Parse.** Each edited row parses equal to the old row with only those two fields set.
- **Diff.** `git diff --stat -- theory/CLAIMS.jsonl` shows `1 file changed, 4 insertions(+), 4 deletions(-)`.
- **Key order.** 60 rows of the register are hand-edited and not in the builder's sorted key order. Re-serializing would have rewritten them, so the edit was made in place on the text and those rows are byte-for-byte unchanged.
- **Builder.** A scratch rebuild (`check --statements --rebuild-out`, written outside the repository) put CL-089, CL-090 and CL-091 at 285, 287 and 289. Those match the lines found above.
- **CL-198.** The builder does not place this row: the rebuild retires it, and it is one of the 19 "gone" rows. Its sentence is still on line 283 and on no other line. Line 283 is one of the 28 refused lines, so CL-198 stays in the "gone" bucket. The new line number fixes where the row points. It does not settle that bucket.

## Left, and why

- **CL-087: two matches.** "No formula is selected." is on line 132 and on line 281, so it cannot be placed uniquely. Left at 273. For information only, not acted on: the builder's rebuild puts it at 281.
- **11 other non-retired carrier rows: no single line holds the statement.** CL-007 (27), CL-016 (49), CL-029 (77), CL-034 (91–98), CL-035 (100), CL-074 (217–219), CL-166 (RULES 139), CL-179 (RULES 159), CL-193 (31), CL-194 (35), CL-208 (102). One editorial row, CL-187 (THEORY 337–344), is in the same position. These lines were rewritten or annotated, so the stored sentence no longer appears whole on any line. Placing them would need a judgement about the sentence, which is outside this scope.
- **18 retired rows: no match.** CL-006, 009, 011, 026, 032, 036, 075, 086, 088, 176, 181, 184, 190, 196, 200, 201, 202, 204. Their text is gone from the carriers, which is why they are retired.
- **39 conjecture rows, C-001 to C-039: correct by convention.** The builder itself writes `"source": {"path": <record>, "line": 1}`, or `approval.carrier.line: 1` when approved, together with `locations: [{"path": <record>}]`. The row points at the record file, starting at line 1. The scratch rebuild reproduces those locators exactly (checked on C-002 and C-036). The substring rule does not apply to these rows. For information: the body text is on line 16 in C-002 to C-035, and no single line holds it in C-001, C-008, C-036, C-037, C-038 or C-039.
- **`full-cone-versus-bounded-solid`: correct by convention.** Claim-map rows locate by `{"path": "theory/proofs/claim-map.json", "id": ...}` and never by line. This row's `approval.carrier` was set that way by the builder's session-ruling step (W-001), and the scratch rebuild emits it unchanged. Its text does sit on one line of `claim-map.json` (line 502, the `summary` field), but adding a line range would be a field the builder never writes for this kind. Left. The other 19 claim-map rows have no line range for the same reason.
- **CL-182: correct by convention.** Its carrier is `theory/APPROVALS.jsonl` with `line: null`. The builder writes approval-text rows that way, and the rebuild agrees.
- **Out of scope, untouched.**
  - the 28 refused lines
  - the 19 rows a rebuild would retire (CL-198's line number aside)
  - the 10 rows a rebuild would add
  - CL-206's approval key
  - W-038 and W-050 (no rows)
  - H-001 to H-017 (paths outside the repository)

## Pins

No pin was changed. Four pins concern the register: `KNOWN_REGISTER_SHA256` in `test_claims_register.py`, its copy `REGISTER_SNAPSHOT` in `check_all.py` (the register hash, 56 differences, the differences hash and both map hashes), and `KNOWN_ENTRIES`. None of them was valid before this repair. They were last set at the TC-030 commit `01b4849` (register `1a0eda34...`). Commit `b296db0` then changed the register to `8b5bd476...` without re-pinning, and the statement check went from 56 to 58 differences. Those register lanes were already failing at the start of this job. This repair moves the register from `8b5bd476...` to `48b4e240...`. It does not change any value the snapshot compares:

- the committed map, `c22b8420...`, which matches the pin
- the rebuild map, `7fb7a58a...`
- the differences hash, `c924b574...`
- the 58 differences

So no pin that held before this job was broken by it. Re-pinning now would also absorb the unexplained `b296db0` drift, so that is left to the lead. If the lead re-pins, the values are:

- register `48b4e2403376b29f27d1df1c9c5b95d6915871c52e3efc57f3789eb5fd71fc34`
- 58 differences
- differences `c924b574e657c8d2e58856b008acb8e038e936e78cb6d00ec607dfd18857153b`
- rebuild map `7fb7a58afdce4aed1e461b2228987ed915c56eed4c2130c9c6164fd4d9663239`
- committed map `c22b8420d4b46b4e92c686160c07fd7083acb572fea702ea9472f8e8d4ea3f04`, unchanged

No other tracked file pins this file's hash, its row count or a line number from it. A grep for the old hash and for `CLAIMS` was run over `.github/scripts`, `tools`, `tests` and `sources`.

## Checks, before (07:14Z) and after (07:17Z), 2026-11-10

`python3 .github/scripts/claims_register.py check --statements`. The 58 is unchanged, and so is every difference category. The only change is in the information-only line: the count of rows whose `carriers` field differs from the rebuild went from 9 to 6, and the count whose `approval` field differs went from 8 to 5. Those are CL-089, CL-090 and CL-091, which now agree with the builder.

```text
before: FAIL: 58 differences (0 statement, 0 status, 1 approval, 19 gone, 0 returned, 10 added, 0 duplicate, 0 pointer_missing, 28 refused)
        register sha256 after: 8b5bd47635856516a6c73fb6bfc191e95686fc6b566d830ae16bd1c36018114b (unchanged)   exit 1
after:  FAIL: 58 differences (0 statement, 0 status, 1 approval, 19 gone, 0 returned, 10 added, 0 duplicate, 0 pointer_missing, 28 refused)
        register sha256 after: 48b4e2403376b29f27d1df1c9c5b95d6915871c52e3efc57f3789eb5fd71fc34 (unchanged)   exit 1
```

`check --citations`, before and after: `PASS: every cited TC- record, W- approval, approval key and successor id exists (existence only).` exit 0.

`make check`, before and after: 101 tests OK, then 241 tests OK (skipped=2), then `repository: passed: 0 errors, 922 canonical files, 1766 local links, 65 sources, 4 investigations` and `operating-state: check passed (structural checks only)`. Exit 0 both times.

`python3 .github/scripts/check_all.py` ran without installing anything. It exits 1 both times. With hashes masked, the lane-by-lane output before and after is identical:

- **register:** `register/statements` FAIL, `register/check` FAIL, `register-tests/unittest` FAIL. The test runner reports `62 run, 37 passed, 2 known failures, 17 known external errors, 6 unexpected`. The 8 failing test names are the same before and after.
- **proofs-structure:** `check` and `guards` FAIL, as before.
- **docs:** `links` and `render-guards` FAIL, as before.
- **unavailable:** `core-python` and `worlds` are UNAVAILABLE (prerequisites not present). `viewer/reading` is UNAVAILABLE.
- **passing:** the rest pass.

`python3 tools/research.py check` after the repair: exit 0.

Full logs are in the scratchpad, outside the repository and not durable:

- `before/` and `after/`: `statements.txt`, `citations.txt`, `make-check.txt`, `check_all.txt` and `check_all_out/`
- `locators.py`: the analysis
- `apply.py`: the edit with its assertions
- `CLAIMS.jsonl.orig`: the pre-repair copy

They are all under `/private/tmp/claude-501/-Users-will--claude-spares-spare-YGI0NO/346801cb-c2e6-4030-94cb-557d07a3b083/scratchpad/register/`.

## Undo

`theory/CLAIMS.jsonl` had no other uncommitted edit when this job started, so restoring it from HEAD undoes the repair exactly:

```bash
git -C /Users/will/Developer/obelisk checkout -- theory/CLAIMS.jsonl
rm /Users/will/Developer/obelisk/research/proposals/standing-2026-11-10/REGISTER-REPAIR.md
```
