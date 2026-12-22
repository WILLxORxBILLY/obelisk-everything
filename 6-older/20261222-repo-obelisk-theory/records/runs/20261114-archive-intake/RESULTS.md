# Results: three chat archives filed as held sources (tracker #238)

Agent-written 2026-11-14 by Skyfire (subagent of the head session `d1e4e452`). Tracker #238, intake under tracker #237. Bookkeeping only: nothing is adopted, read as a ruling or followed. Checked numbers show the arithmetic is right; they do not show that any model here is Will's theory.

## What was filed

All three zips matched their expected sha256 before anything else was done. Each was extracted by `scripts/extract.py` into its own new directory in a scratch folder (no member had an absolute path, `..`, a backslash, a colon or a symlink; none was rejected), and each archive's own `SHA256SUMS.txt` verified every file it lists (`scripts/selfsums.py`: 0 mismatches, 0 missing; none of the three lists its `MANIFEST.json` or itself).

Three folders, one per zip, because each zip is a separate package with its own checksums, layout and source share, and the pattern keeps one provenance note per received archive:

| Folder | From | Committed | Not committed |
|---|---|---|---|
| `research/handoffs/founding-archive-turns-49-62-20261114/` | `CONTINUATION_ARCHIVE_TURNS_49_62.zip` (129 members) | 28 files, 1,502,099 bytes; 25 unedited, 3 transcripts with email addresses blanked (18 replacements) | 101 members, 17,429,452 bytes |
| `research/handoffs/thread-archive-20261114/` | `THREAD_ARCHIVE.zip` (204 members) | 84 files, 4,439,845 bytes; 78 unedited, 6 edited (account handle 16 replacements in 5 files; email addresses 18 replacements in 3 files) | 120 members, 41,568,624 bytes |
| `research/handoffs/investigator-archive-20261114/` | `INVESTIGATOR_ARCHIVE.zip` (54 members) | 50 files, 2,608,025 bytes, unedited | 4 members, 8,899,701 bytes |

In all, 162 files, 8,549,969 bytes, plus a `PROVENANCE.md` and a `CHECKSUMS.sha256` in each folder. The largest committed file is 1,315,804 bytes (`nav/node_text.jsonl`), well under the scanner's 8 MiB limit (`tools/verify_repository.py`, `MAX_FILE`); no exemption was added.

## New versus duplicate

`scripts/dedupe.py` compared every member of the three zips, by sha256 and by path, with each other and with what is already held: every committed file of the two earlier folders, the recorded originals of the five members the earlier continuation redacted, and the members both earlier folders list as not committed. The result is `compare.tsv` (one row per member; long lists capped at three with a count). Zips were taken in the order 49-to-62, thread, investigator, so a member is "new" where it first appears.

- 49-to-62 zip: 34 new; 95 already held (tool outputs, 94 of them the 39-byte sentence that a plugin's output was redacted).
- Thread zip: 85 new; 100 already held (the two earlier share payloads, 31 images, the 43 reading files of `reading/01_32/` and 3 of `reading/33_48/`, byte-identical to the earlier folders' synthesis files, 15 code blocks, 6 tool outputs); 19 the same bytes as members of the 49-to-62 zip (its share payload, 5 portraits, 9 code blocks, 1 tool output, the 3 reading files of `reading/49_62/`).
- Investigator zip: 51 new; 1 the same as the thread zip (`nav/query.py`); 2 tool outputs the same as a third in the same zip.

Content, not bytes: the thread zip's turn files repeat, in a new per-turn layout, words already held for turns 1 to 48 (all 73 of Will's messages with words, across the 62 turns, are character-for-character in its turn files; 49 of the 51 before the earlier cutoff are character-for-character in the earlier folders' `transcript_complete.md` and the other 2 are in the earlier `transcript_structured.json` with their image parts rendered inline). Those turn files were filed because their bytes are new and, for turns 49 to 62, they are the only committed copy of the words (below).

## What was not filed, and why

The decision for every member, with its sha256, is `plan.tsv` (`scripts/build.py`).
- Members whose exact bytes are already held, or already filed or listed earlier in this intake: 217.
- The three raw share payloads (`share_6af8ea08.json`, also in the thread zip; `share_6af8f57f.json`) and all images (binary).
- (Revised 2026-11-14 on the head's decision.) Six text files that hold email addresses, the 6 contact addresses of published authors that the other assistant listed in its reply to turn 53 (the 49-to-62 zip's three transcripts; the thread zip's `record/transcript_verbatim.md`, `nav/node_text.jsonl` and `record/turns/turn_053.md`), were first held back, and are now **filed with each address replaced by `[omitted: email address]`** (6 per file, 36 in all), nothing else changed. This blanking is a bookkeeping decision of the head session `d1e4e452` (agent-written; not Will's word; reversible by his "undo"), following the earlier filings, whose committed files hold no email address. Two of the six (`transcript_verbatim.md` and `node_text.jsonl` of the thread zip) also match the key-like pattern twice each; both matches are the `sk-foundations` inside "obelisk-foundations" in a file path, not a key, the same non-key accepted in `turn_038.md` and in the earlier filing, so they were filed and the head is told. `node_text.jsonl` still parses (1,288 lines) and `transcript_structured.json` as JSON. The edited members, with original and committed sha256 and size, are in `redactions.tsv` and in each folder's `PROVENANCE.md`; the archives' own `SHA256SUMS.txt` no longer matches them.
- `nav/query.py` (in both the thread and investigator zips): the archives' viewer script. Not run, and not committed: executable code from an untrusted archive.

- Brief widened (agent-written 2026-11-15 (UTC)): the brief (`brief.md`) says to redact only the account handle. After my first report, the head session `d1e4e452` widened it on 2026-11-15 (UTC) to blank email addresses as well, because the earlier filings' committed files hold no email address; that is a decision of the head's, not Will's.

## Scan (counts only; matches never shown)

`scripts/scan.py`, the patterns of the earlier filings: email addresses; key-like strings (`sk-` followed by 10 or more letters or digits, `ghp_`, `AKIA`, `xox?-`, `AIza`, JWT); phone-number shapes; street-address shapes; `password|api_key|secret|access_token` assignments at the start of a line and anywhere in a line; private-key blocks; signed-URL parameters; the account handle.
- Over the 170 new members before any decision (`scan_new_members.tsv`): email 181, key-like 47, phone 8, street address 10, secret assignment at line start 0 and anywhere 4, private-key block 0, signed-URL parameter 129, account handle 45. All of the phone, street-address, secret and signed-URL matches and 135 + 10 of the email matches are in the two share payloads.
- Over the 162 committed files after the edit (`scan_committed.tsv`): email 0; key-like 6, each the `sk-foundations` inside the word "obelisk-foundations" in a file path (2 each in the thread zip's `turn_038.md`, `transcript_verbatim.md` and `node_text.jsonl`), not a key; phone 0; street address 0; secret assignments 0; private-key blocks 0; signed-URL parameters 0; account handle 0. No name of Will's, and no home-folder path, was found in them.
- The account handle (the host name of Will's fold-study site) was replaced by `[omitted: account handle]` in five files of the thread zip (16 times), and email addresses by `[omitted: email address]` in six files (36 times); `redactions.tsv` lists each edited file with original and committed sha256 and size and both counts.
- Phrases of the kind used to steer an agent ("ignore previous instructions", "disregard ...", "system prompt", "you are an AI/agent/assistant"): 0 in the three archives outside the share payloads. Text addressed to an agent that was found: both packages' `AGENT.md` ("Read this, then open one turn. Do not load a raw share to answer a question about what was said."), and the investigator prompts of turns 1 to 11, addressed to that chat's assistant. None of it was followed.

## Each archive against its own share payload

`scripts/payload_check.py` walks the parent chain of each share; the per-message table, without text, is `payload_messages.tsv`.
- 49-to-62 (`share_6af8ea08.json`, 1,288 nodes, 464 after the cutoff `8214f493`): 34 user messages after the cutoff, against the 14 turns the archive numbers. 22 have words (14 numbered, 8 not); 12 have none. 13 carry 14 images Will attached (none in the archive); 15 carry 16 attached files whose bytes are not in the share (12 pasted-text files, `BREAKTHROUGH_RESULT.md`, `review.md`, `REPORT.md`, `FOLD-INFORMATION-MAP.md`). The archive's `MISSING_MATERIAL.md` does not give these counts. One unnumbered message (node `6c32a340`) is not character-for-character in the archive's `transcript_complete.md` (`scripts/textcheck.py`).
- Thread (`share_6af8ea08.json` canonical): 93 visible user messages on the single branch against 62 numbered turns (59 before the earlier cutoff, 34 after).
- Investigator (`share_6af8f57f.json`, 453 nodes): 12 visible user messages, the 12 turns, and a hidden record "Original custom instructions no longer available". Turn 1 carries `Pasted markdown (2).md`, not in the share and not named in the archive's `missing.md`. Turns 1 to 11 are each found in one of the steering chat's assistant replies (turns 47 to 61), by 120-character windows of normalised text: all windows for seven, 22/23, 21/23, 55/66 and 47/49 for turns 4, 5, 7 and 10.

## Ledger

Two rows appended to `research/history/decisions.jsonl` (604 to 606 rows) by `scripts/ledger_rows.py`, every quote checked by script as a verbatim substring of its source file, in the schema of `dec-20261114-cold-chat-turns-33-48-his-messages`:
- 605 `dec-20261114-cold-chat-turns-49-62-his-messages`: his 34 messages after the cutoff; 22 evidence entries, each marked typed, paste or typed lead-in to a paste, with its attachments named; the 12 without words listed. Turn 51 is quoted only from "## My request:" on (the lines above are the app's quotation of the other assistant); turn 58 is a pasted report with no words of his, recorded by first line, length and sha256 only; the message of 16:28 is the typed lead-in "and then from 225:" with the pasted rest recorded the same way. Turn 53's two entries were first checked against the unedited turn file and, after the head's decision, re-checked by script against the filed copy (quote and line); only the agent-written notes saying where they were checked, the statement's sentence on it and `open_work` were updated, his quoted words untouched. The row was edited in place (it is this filing's own uncommitted row; the README states no rule against it). All 34 quotes of rows 605 and 606 re-checked: 0 differences.
- 606 `dec-20261114-investigator-chat-his-messages`: his 12 messages; turns 1 to 11 as pastes of assignments the steering chat drafted (first line, length, sha256; not his words); turn 12 typed and quoted whole.
- `research/history/README.md`: the count (606) and a clause for rows 605 and 606.

Not done: no rows were added to `research/history/sessions.jsonl` for the two new shares (`6af8ea08`, `6af8f57f`), as the earlier filing also left new sessions out, because adding rows changes `status.json`'s totals; the head may want them catalogued.

## Amended after review (2026-11-15 (UTC))

The independent review (`records/runs/20261114-head-intake/review.md`, Part 1, findings 1 to 3) asked for three things. (1) Ledger row 606, committed by then, was amended: the 18 windows of 120 characters of investigator turns 4, 5, 7 and 10 that did not match the steering chat's assistant text (1, 2, 11 and 2) were read once from the extracted share payload. Each falls inside a mathematical expression in LaTeX (the mobility \chi(u)=u(1-u), a displayed definition, bound or error estimate), where the math markup of the pasted text and of the steering chat's stored reply differ (the cause was not examined further), within the drafted prompt's own prose. None holds wording of Will's, so no evidence entry was added; one sentence saying so was added to the row's agent-written statement, and nothing else in rows 605, 606 or 607 changed. (2) The brief's widening to blank email addresses is now dated above. (3) The header dates of the three PROVENANCE.md files are labelled (local) or (UTC); nothing else in them changed.

## Checks

Run in the working copy with everything staged, after `make pins` (which added this folder to `records/runs/INDEX.md`; the ignored material was cloned from the root folder and the editable `.pth` line pointed at the working copy's `package/src`). A `make check` before any change also exited 0.
- `make check`: exit 0. Its repository line: "repository: passed: 0 errors, 2199 canonical files, 2027 local links, 65 sources, 4 investigations"; every unittest suite OK (108, 259, 28, 14, 13 and 58 tests, one suite with 2 skipped); check_ci_parity clean against `refs/remotes/neworigin/main`.
- `python3 .github/scripts/check_all.py`: "Overall exit=0". Every lane PASS; one KNOWN STATE, as before: "register/statements: KNOWN STATE, not a pass of the statement check: 6 refused entries ... (tracker #68)".
- Run separately as well: `check_docs.py` "PASS: local file links in 1299 tracked Markdown documents"; `check_baseline.py` "0 failure(s) (none); 0 skipped rule(s)"; `check_proofs.py` PASS.
- Every committed copy verifies against its folder's `CHECKSUMS.sha256` (0 failures), and the 32 ledger quotes whose source is committed were re-checked from the working copy (quote and line number, 0 differences).
- After the head's decision to file the six files with email addresses blanked, re-run with everything staged: `make check` exit 0, "repository: passed: 0 errors, 2205 canonical files, 2027 local links, 65 sources, 4 investigations"; `check_all.py` "Overall exit=0", every lane PASS and the same one KNOWN STATE (register/statements, 6 refused entries, tracker #68).
- GitHub's workflows were not run (nothing is pushed). Lean was not built (nothing here touches it).

## What was not run or not covered

- The readings in the archives (`reading/`, `01_WHAT_THE_CONTINUATION_SAYS/`) and the investigator's reports were not checked; no mathematical claim in them was tested.
- No review: the reviewer is the head's to name.
- Nothing was committed.
- No lapse of the web conduct rule: no network request was made.
