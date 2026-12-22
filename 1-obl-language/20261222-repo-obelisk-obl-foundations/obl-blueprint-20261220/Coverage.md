# Coverage, evidence grades and reproducibility

This is a private study dated 20 December 2026. Files in this folder are new. Existing workspaces, official specifications, conversation stores and frozen inputs were read in place. The work did not run native fixtures, execute archived instructions, rebuild the existing Lean or Rust projects, schedule jobs, publish or modify the Observatory.

## Sources checked

| Surface | Coverage and method |
|---|---|
| Codex | The parent pass screened 1,687 session files and 34 archive files, including 468 compressed Zstandard files in total. It matched language-family terms in 100 files. Search used visible user and assistant message content. These are file counts, not distinct sessions. Some user-role records are injected context or quotes. [Screen](survey.py) and [matching rollouts](matched-rollouts.tsv). |
| Principal threads | Extracted 104 + 75 visible records from both Rust/Lean segments, 40 from foundations and 265 from PLAN. Reviewed the course of the requests, revisions and selected substantive responses against the artifacts. [Physical line numbers, timestamps and text hashes](principal.tsv). Lines are one-based within each physical segment. |
| Screenshot | Separate pass over 56 thread IDs across 72 segments, including six compressed, in and around Pinned, MEASURE and sealed. 937,168 physical records, 18,459 screened public records. This overlaps the parent survey. The two top v8 sessions are additional to that roster. [Session map](pinned/coverage.tsv) and [findings](pinned/EVIDENCE.md). |
| ArkenOS | Direct author-session JSONL, PDF, product register, design, Git history, candidate and harvested evidence. Primary [author session](</Users/will/Library/Application Support/arkenOS/agent/sessions/Users-will-ArkenOS-qntm-oblsk/2026-12-18T20-46-41-091Z_chat_v4_1797626719704_2.jsonl>) lines 46, 58, 62, 117, 143, 161, 165, 173, 179, 201, 605. Also inspected the Dec 19 visualization continuation's user messages. See [R0](../../../ArkenOS/qntm-oblsk/obelisk/lab/candidates/README.md) at a687c0ef. |
| Gemini and Antigravity | Direct Antigravity DB screen of 155,342 step rows in 457 database occurrences, 363 unique conversation IDs including overlapping IDE and backup copies. Selected original steps and work products, local Gemini Markdown, a later [pasted continuation](</Users/will/.codex/attachments/0049127d-9128-4779-897d-d68dfc5b0ad0/Pasted text.txt>) and the prior Gemini concordance. Hosted account history was not independently enumerated. |
| Hermes | 38,070 message rows across the main and 17 profile databases, 282 represented session IDs. Focused reading of matched exchanges and artifacts. The [source appendix](outside/FINDINGS.md) distinguishes counters, claims and evidence. [Search coverage](outside/COVERAGE.md). |
| Planning Pages | Read the [founding Page](https://chatgpt.com/space/page_2c66fdab97448191bba0506d6ed4689b). For all nine linked chapters the live ordinary Markdown blocks, joined by two newlines, exactly matched the [local blueprint](../house-29203/blueprint.json) when compared. This covers page text, not all attachments or historical edits. |
| Downloads | Recursively screened selected text and code formats. Read excerpts from the checked-forgetting account, two v8 exports, dictionary, unified synthesis, Gemini snapshots, Dec 19–20 reports and ArkenOS material. Used PDF text extraction and the v8 design document's paragraphs and tables. Enumerated 160 ZIPs. Screened 12,482 text members of 96 topic-selected archives, with 4,457 repeated name/size/CRC keys skipped and 53 oversized members omitted. 23 matches. [Archive evidence](zip-matches.tsv) and [method](zip_screen.py). No recursive expansion of nested archives or universal OCR. |
| Other sources | Screened 1,641 Claude project log files with four matching files. Traced Claude's checked-forgetting session through its desktop metadata to [the source rollout](</Users/will/.claude/projects/-Users-will-Developer-obelisk-v6--claude-worktrees-suspicious-einstein-21bd05/02f4f4b5-6e1e-4507-9311-0518fef47df6.jsonl>). Also screened local Letta, Grok, Cursor, archives, worktrees, Desktop, YES, open-problems, developer and other research areas. Letta and Cursor matches included a v8 inventory and short repository inspection. They do not independently admit a language. [Root log](landscape.log) and [selected path clues](matches.tsv). |
| Actual programs | [Cross-cut scan](crosscut.py) covers Developer, ArkenOS, Downloads, YES, open-probs, Documents/Archives/Obelisk, Codex worktrees and Antigravity brain paths, skipping selected build/vendor directories. It compared stored receipt IDs without running programs. 133 standalone .cert.json paths included 115 with the expected fields, 7 invalid JSON and 11 with other shapes. The recognized files refer to 110 distinct sources. An unrecognized file is not a failed theorem. |

The broad filesystem screen is lexical and lossy. The [root log](landscape.log) records matching file counts, ripgrep exit code and diagnostic byte count per root. An exit code of 1 means no matches. Counts can include repeated generated documents and the in-progress study. Only relevant path clues are retained in the filtered list. Search did not access private service credentials, inspect all cloud accounts, read every text manually, inspect every binary or verify every underlying mathematical assertion. Work continued in other sessions. The saved Observatory and Hermes counts refer to different cuts and denominators.

Three concurrent Sol 6.2 researchers handled the session evidence, source implementation and external-session stores. The parent handled v8, PLAN, Pages, independent source checks, the graph audit, synthesis and delivery. This is the available four-slot team including the parent.

### Late additions

A second pass compared all 72 screenshot segments with the original uncompressed hashes. Seventy-one matched in full. The original 6,704-line prefix of 01a289a3 matched and new work was appended beginning at 18:20 UTC. I inspected the public additions through the final reply at line 7600 (18:40 UTC) and independently checked the adjacent study’s [replay ledger and ownership calculation](followup.json). These additions are outside the initial screen counts. The [completed adjacent study](../Observatory-01a289a3/index.html) also records a 62-thread selection. The overlap is substantial. Its own synthesis also draws on this blueprint, so I used its concrete new data and scripts, without counting its agreement on architecture as independent support.

### New finite contract

The two new standalone files [Encounter.rs](Encounter.rs) and [Encounter.lean](Encounter.lean) contain a proposed interaction on synthetic inputs. I compiled the Rust study file with the read-only local toolchain and ran the self-contained Lean file directly with Lean 4.36.0. No Lake invocation, prior fixture or product build was involved. [The harness](conformance.py) creates its scratch directory here, checks six streams for exact equality and writes [the receipt](conformance.json) and [one copy of the stream](encounters.txt). It also checks sender exchange, choice invariance to changes of hidden answers and support transitions exhaustively. Only this Mac was used.

## Recheck this snapshot

From this directory, the following commands check stored data and rebuild only study artifacts. The only programs compiled or evaluated are the new examples and checks in this study. Input or schema changes can cause intentional failures. The scripts use the locally present paths, and the artifact links are machine-local.

```sh
python3 -B audit.py | cmp - audit.json
python3 -B lineage.py | cmp - lineage.json
python3 -B crosscut.py
python3 -B followup.py | cmp - followup.json
python3 -B projection.py
sqlite3 -readonly evidence.sqlite < queries.sql
python3 -B proofview.py
python3 -B conformance.py
node render.mjs
```

The first check recomputes counts, source slices, case assignments, references and emitted-unit hashes. The second checks the two example chains and receipt bindings. The third is a live file count and can drift. The fourth checks the adjacent replay ledger, source hashes and ownership multiplicities. The fifth rebuilds an illustrative projection with append guards and checks historical reads, impact and orphan rejection. The proof view builder cross-checks 124 aligned sources, 660 judgments and their declaration links. It also screens the two source banks for token matches. It preserves raw string and number spellings. Its most permissive filter assigns first-appearance names to identifiers outside a limited reserved list. This is a heuristic, with no claim of semantic completeness. The conformance script compiles and runs only the new example described above. The final command builds the offline reader from the report and the saved register using the installed Markdown renderer. The [reader test](qa.mjs) also exercises 6,075 lookups and all proof selectors offline on this machine. A successful check does not prove the language implementation correct. Some machine-local line fragments require opening the named file in an editor and going to the given line. The reader embeds private passages and locators and is intended only for local use.
