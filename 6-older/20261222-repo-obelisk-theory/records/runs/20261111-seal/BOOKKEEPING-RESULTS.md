# Bookkeeping results: MUST-DO items 11, 14 and 16

Agent-written 2026-11-11 by a subagent of the Claude Code session `62d1a55c`, tracker #132 (MUST-DO section B, items 11, 14, 16, as left open in `records/runs/20261111-session-accounting/MUST-DO.md` "State of section B at the seal" and in `MISSED.md`). Nothing here is adopted. Nothing was committed and the tracker was not written. Another agent was editing `.lean` files, `theory/proofs/claim-map.json` and `theory/proofs/CLAIM-MAP.md` at the same time; I did not touch any of them.

## Item 11: the ledger rows in the second schema

**Done.** `research/history/decisions.jsonl` rows 187 to 231 (45 rows; the file has 231) used a second schema: a `quotes` list and a free-text `evidence` list, plus `timestamps_utc` on rows 227 to 229. All 45 now use the house format of rows 150 to 186: `id, kind, event_date, statement, evidence, supersedes, disposition, current_paths, open_work, partition, authorship`, and `evidence` is a list of objects `{session_id, message_id, line, quote, timestamp, source_path, quote_verified}`, one per quote.

How it was converted (scripts in the scratchpad, not in the repository):
- I indexed Will's typed text in three transcripts: `62d1a55c-4407-43c2-868a-b55fa54a8dfa.jsonl`, `cee128fc-2115-4d23-98a9-d528f7eae9c7.jsonl` and `346801cb-c2e6-4030-94cb-557d07a3b083.jsonl`, all under `~/.claude/projects/-Users-will-Developer-obelisk/`. The index holds `user` entries of human origin, leaving out compact summaries, meta entries, entries of `sdk` origin (cross-session notices) and blocks that are only system reminders. It also holds `queued_command` attachments, which are messages typed mid-turn. For each quote the script found the entry whose text contains it. It took the transcript entry's `uuid` as `message_id`, its 1-based line in the file as `line`, and its `timestamp`. Where several entries matched, it preferred the session named in the old evidence and the row's date. For very short quotes ("why", "okay", "1st" and the like) it required the whole message to equal the quote. On rows 227 to 229 every pick agrees with the row's own `timestamps_utc` to the second, so that field was folded into the evidence objects and dropped.
- One pick was set by hand. Row `dec-20261110-update-carriers-tc036-click` quotes "Yes, update them". That text occurs twice in 62d1a55c: at 16:44:36Z on 2026-11-10 (line 1928) and at 00:53:08Z on 2026-11-11 (line 5798). The TC-036 click comes after the angle-test removal at 00:42Z, so line 5798 is the right one.
- Every quote was found. 44 rows have every quote marked `"verbatim, script-checked against transcript (2026-11-11): substring of Will's typed user message"` (or "message typed mid-turn" for the two queued ones), with the line given. The three `owner_click` rows add "recorded as a button click: the text is what the click sent". One row, `dec-20261110-excel-sheet-cells-full` (cee128fc line 1248), is marked "verbatim except whitespace": the transcript has a space before the paragraph break that the recorded quote lacks. I kept the quote as first recorded and did not alter it.
- Unchanged: `statement`, `disposition`, `open_work`, `kind`, `event_date`. Added for uniformity: `supersedes: []`, `current_paths: []` (nothing to derive mechanically), `partition: "post-snapshot"`, and `authorship: "owner"` for `owner_*` kinds. Row `dec-20261111-push-neworigin-main-fact` (kind `fact`) gets "agent-recorded fact; the quotes are Will's typed words". The old free-text evidence is kept word for word inside each `source_path` ("evidence as first recorded: ..."). That includes row 227's upload path.

Validation (script): all 231 lines parse; 231 ids, all unique; the multiset of quotes is identical before and after (352 quotes in both, compared as `Counter`s, so every quote is byte-identical); rows 1 to 186 are byte-identical; no row keeps a `quotes` field or a non-object evidence entry; `id`, `kind`, `event_date`, `statement`, `disposition` and `open_work` are equal on every row. Before the copy-in I also checked that the live file still matched the snapshot I converted, by `cmp`.

`research/history/README.md`: the schema sentence now says that all 231 rows use the house format. It says how rows 187 to 231 were converted and how they were verified, including the one whitespace exception (dated and agent-written, tracker #132).

## Item 14: pointer to round 2

**Done.** Both `lean-round2.md` and `review-round2.md` exist in `records/runs/20261110-factspace-version-research/`. `RESULTS.md` now has a dated, agent-written paragraph after its sources line. It points to both files (module `VersionReadings2.lean`, outside the root; review "pass with changes, none blocking", findings 1 to 8 applied as wording) and says that the page describes round 1.

## Item 16: carriers

Checked one by one. Notes added where a stale statement remained:

| Carrier | Found | Action |
|---|---|---|
| RULES T10 (`formalization/RULES.md:92`) | TC-037 note present | none |
| RULES header (`RULES.md:3`) | Header "W-016 to W-029 applied"; W-016 and W-024 to W-026 since withdrawn; "No row of this file encodes the cylinder yet" (2026-11-10) implies it would be encoded | **dated note added** (TC-034, TC-035, TC-037, TC-038; W-089, W-090, W-092, W-093), quoting W-092 only |
| LEAN.md:33 (Residual) and :63 (G11) | TC-037 notes present | none |
| CLAIM-MAP e7c (`proofs/CLAIM-MAP.md:340-355`) | "The cylinder is a candidate" at :342 and :349; TC-037 note at :350 | none (and not touched: another agent is editing this file) |
| CLAIM-MAP cylinder-candidate (:304-314) | TC-033 and TC-037 notes present | none |
| CONNECTED-RESEARCH :308 | TC-037 note present | none |
| CONNECTED-RESEARCH :286-288 | 45° self-duality "depends on the pairing", with no note; the pairing is the angle test | **dated note added** (TC-036, W-091) |
| CONNECTED-RESEARCH :367 | "the tent rule, the working default since W-031", with no note | **dated note added** (TC-032, W-085, W-086), quoting W-086 |
| GAPS :413 (G33) | "The pairing, the dual interior, the share ... the certificate ... stand as positional facts", with no TC-036 note anywhere in GAPS | **dated note added** after it (TC-036, W-091) |
| `theory/decisions.md` W-089 to W-093 | rows present | none. A **W-094 row was added**: it was missing, and APPROVALS has W-094 ("do nothing with them"); quoted verbatim from APPROVALS |
| `theory/claims-bindings.json` "2a" key | `section_approvals` still bound the heading "2a. The interior accounted from expressions", which left the text with TC-036 | **key removed** (the builder looks up only headings present in the text; see checks) |
| CURRENT-POSITION header | stale (see below) | **not edited** (his text) |
| CURRENT-POSITION S52 blockquote | presents pasted text as his words (see below) | **not edited** (his text) |

Every note is marked "agent-written by a subagent of the Claude Code session `62d1a55c`", dated 2026-11-11 and citing tracker #132. Will is quoted only from `theory/APPROVALS.jsonl`: W-086, W-091, W-092 and W-094.

**Changes needed in `theory/CURRENT-POSITION.md`, recorded here only; the text is Will's:**
1. *Header, line 5.* It reads "Will's cell rulings of 2026-10-22 (TC-020; W-016 to W-029) and his later rulings are applied in the text". Since then W-016 has been withdrawn by W-089 (TC-034), and W-024 to W-026 by W-090 (TC-035). The header names none of TC-032 to TC-038. What it needs: a dated, agent-written note after it. The note would say that W-016 and W-024 to W-026 are withdrawn, and that TC-032 to TC-038 (W-085 to W-093) are applied, with superseded sentences in `history/CURRENT-POSITION-superseded.md`. RULES.md:3 had the same stale header and now carries such a note.
2. *S52 blockquote, lines 215 to 221.* It quotes "I approved the formal encoding (RULES.md) in five items ..." as Will's first-person words. APPROVALS S52's `source.attachment` is a Hermes composer paste (`pasted_content_2026-10-12_00-37-41-537_417e77.txt`, characters 7258 to 7632). The approval is real, but that he typed those words is not established (SURVEY-theory item 20). What it needs: a label such as "his approval, from a summary he pasted on 2026-10-12 (APPROVALS S52)". One more thing: the RULES.md it approves has changed since (A10 withdrawn; §E archived by TC-032 and TC-036). If a label is added on that line, the claims register would refuse the line's row (a dated note on a bound line). Rebuild the register in the same step.

## Checks (run from the repository root at the end)

- `make check`: exit 0. The two unittest suites passed ("Ran 101 tests ... OK" and "Ran 241 tests ... OK (skipped=2)"). The repository check said "passed: 0 errors, 984 canonical files, 1876 local links, 65 sources, 4 investigations". The operating-state check passed.
- `node .github/scripts/check_research.mjs`: exit 0, `"status": "PASS"`, no errors.
- `python3 .github/scripts/claims_register.py check --citations`: exit 0, "PASS: every cited TC- record, W- approval, approval key and successor id exists (existence only)". Same result before and after my edits.
- `python3 .github/scripts/claims_register.py check --statements`: exit 1, "FAIL: 62 differences (0 statement, 0 status, 0 approval, 21 gone, 0 returned, 13 added, 0 duplicate, 0 pointer_missing, 28 refused)". This was **62 before any change of mine**, measured before the bindings edit and before the RULES note. Afterwards it was **62**, and the output is line-for-line identical apart from sha256 lines. So my changes made nothing worse. The seal recorded 61 (27 refused). The extra refusal came from outside my files: the builder reads CURRENT-POSITION, RULES, APPROVALS, claims-bindings, THEORY, design/THEORY-TEXT-COMPARISON and `proofs/claim-map.json`. It does not read GAPS, CONNECTED-RESEARCH, decisions.md or the ledger. The refused list now includes the claim-map id `exterior-links`, and `claim-map.json` is being edited by the concurrent agent. That points to the concurrent agent's work, but I did not prove it. So the brief's ceiling of "61 or fewer" is not met, and that predates this work. The "2a" key removal changes nothing in the rebuild.
- All tracked `*.jsonl` files and `theory/claims-bindings.json` parse.

## Left open, and why

- The two CURRENT-POSITION changes above: his text, so his word or the lead's handling.
- Statement check at 62, not 61: the extra refusal comes from files outside this brief (likely the concurrent claim-map edit). MUST-DO item 15 stays open.
- `current_paths` on rows 187 to 231 are empty lists. Filling them would be interpretation, not conversion.
- W-090 and W-093 are not carried into the carriers' rows (tracker #137; his call, MISSED b4). The RULES note says so and does not do it.

STATUS #132: items 11, 14, 16 done; make check 0, research check PASS, citations PASS, statements 62 differences (62 before and after this work; seal had 61)


*Note (2026-11-11, agent-written by the lead, seal, final verification F9): the "61 to 62" difference discussed above was not a change. The statement check reported 21 gone, 13 added, 27 refused lines and 1 refused claim-map row both before and after this work: 62 in all. The lead had earlier written 61 by leaving out the claim-map row. See SEAL-RESULTS.md.*
