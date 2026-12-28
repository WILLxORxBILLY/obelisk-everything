# What the 388 reading packs leave out

Agent-written, 2026-12-22. Measured on a rebuild of the first session's packs (same 388 packs, same sizes, same drop counts as its log: obl 53,795,674; history-dup 12,654,438; C 8,653,215; tiny 20,368 characters).

## 1. Fuller copies of sessions were dropped as duplicates

`packs.py` drops every `GrandRead/history/<digits>` file ("history-dup", 12.65 MB). For many sessions that file is the fuller copy and `Grand150/src/<N>` is shorter. Examples: session file 18 is 10 KB in `src` and 230 KB in `history`; 67 is 6.7 KB and 170 KB; 133 is 3.6 KB and 131 KB; 22 is 19 KB and 39 KB; 53 is 124 KB and 358 KB.

Check: every line of every user message (U) and final answer (A) in the dropped files was compared with every line of all 388 packs, after the `[L..]` and `<n> <loc> <role>` prefixes were removed. Lines of more than 25 letters and digits that match no pack line:

- final answers (A): **642,340 characters** in 185 messages
- user messages (U): **73,091 characters** in 57 messages
- 67 files are affected. The full list is in `coverage/session-text-in-no-pack.jsonl`.

The files with the most text in no pack (path below `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/`):

| File | U characters | A characters |
|---|---|---|
| `GrandRead/history/67` | 14,616 | 52,886 |
| `GrandRead/history/62` | 0 | 49,810 |
| `GrandRead/history/27` | 0 | 43,471 |
| `GrandRead/history/133` | 2,694 | 40,350 |
| `GrandRead/history/65` | 0 | 39,790 |
| `GrandRead/history/17` | 16,255 | 22,576 |
| `GrandRead/history/135` | 953 | 29,639 |
| `GrandRead/history/36` | 0 | 30,483 |
| `GrandRead/history/37` | 3,857 | 19,609 |
| `GrandRead/history/34` | 0 | 20,572 |
| `GrandRead/history/39` | 13,858 | 3,594 |
| `GrandRead/history/33` | 0 | 15,000 |
| `GrandRead/history/76` | 0 | 14,886 |
| `GrandRead/history/147` | 0 | 14,697 |
| `GrandRead/history/4` | 0 | 14,521 |
| `GrandRead/history/6` | 0 | 14,479 |
| `GrandRead/history/145` | 0 | 13,858 |
| `GrandRead/history/85` | 0 | 12,336 |
| `GrandRead/history/98` | 0 | 12,336 |
| `GrandRead/history/99` | 0 | 12,336 |
| `GrandRead/history/40` | 0 | 10,935 |
| `GrandRead/history/22` | 820 | 9,590 |
| `GrandRead/history/8` | 0 | 9,852 |
| `GrandRead/history/2` | 0 | 8,438 |
| `GrandRead/history/28` | 0 | 8,344 |

Limit of this check: it works by whole lines. A line that differs from a pack line by one character counts as missing.

## 2. File types that are not in the packs

The packs take `.md`, `.txt`, `.tex`, and the session files without an extension. Distinct text of other types in the collection:

| Type | Distinct files | Size | Note |
|---|---|---|---|
| `.json` | 9,430 | 1,593 MB | includes captured chat messages with a role field |
| `.csv` | 500 | 620 MB | mostly data |
| `.lean` | 5,870 | 424 MB | proofs |
| `.html` | 348 | 345 MB | includes prints of sessions |
| `.jsonl` | 327 | 300 MB | includes whole session logs |
| `.tsv` | 382 | 178 MB | mostly data |
| `.obl` | 3,282 | 54 MB | dropped by `packs.py`; 435 of these files are in `1-obl-language` |
| `.py` | about 3,800 | 28 MB | includes the engine code |
| `.pdf` | 309 | 220 MB | not text files; includes prints of sessions |
| `.png` | 11,868 | 3,381 MB | most are screen-recording frames of the Codex recovery |
| `.jpg` | 186 | 33 MB | includes the handwritten notebook page |

Conversation records found in these types so far (a first search for speaker markers, not complete):

- `6-older/20261222-repo-obelisk-theory/research/handoffs/measurement-pass-20261112/transcript/session-export-20261112.zip`: a session log of 21.6 MB and about 35 more logs
- `2-core-and-proofs/earlier/claude-science/-Users-wrm-claude-science-obelisk-v6/8247b2d2-1365-49f0-9726-9b32dd0cd188.jsonl`
- `6-older/20261222-repo-obelisk-theory/origin/origin-2026-09/proof-bundle-and-session-seal/obelisk-session-seal-2026-09-23-v2/prior-seal/sources/`: September sessions as JSON
- `6-older/20261222-repo-obelisk-theory/theory/sources/` (two-lane, l2-closure, l3-closure, geometry-20260930, reconciliation)
- `6-older/20261222-repo-obelisk-theory/research/handoffs/`: thread-archive-20261114, founding-archive-20261114 and its two continuations, investigator-archive-20261114
- `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/*.js` and `obelisk-integrated-20261220/pdf/Sessions.pdf`
- `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/Five-01a289a3/*/Book.html` and `conversation/messages.jsonl`

## 3. What was not measured

- Whether each JSON, CSV or HTML file repeats text that a pack already has in another form. Much of it probably does.
- The 11,868 PNG frames. Nobody here has looked at them one by one.

## Update, 2026-12-22 22:30 UTC

The numbers above were measured against the first 388 packs. The first session has since added packs, and it answered the note this session sent it:

- Packs `J-extra` and `K-older-extra` now hold text found only in PDFs, HTML, JSON, JSONL, CSV, TSV and Lean comments. The session logs and the September files listed in section 2 are in them.
- Pack `M-gap-000` holds 343 KB of the session text of section 1. The first session reports that the rest of the 642 KB was already in its later packs.
- Packs `N-notes-000` to `010` hold the progress notes of the sessions.
- Still in no pack of the first session, by its own pack list at commit `96ba1cf1`: program code (`.py`, `.rs`, `.swift`) and `.obl` files. Its write-up says it read no image except the notebook page.

This session read those parts: see `code-and-dropped-text/` and `typed-messages/17-images.md`.

## Update, 2026-12-22 23:55 UTC: the live Google Drive

All numbers above are about the repo. Until 22:50 UTC neither the measurements nor the account were checked against the live Drive folder.

- The repo copy of the Drive folder is complete for its date: 5,806 of the 5,807 files in `20261222-drive-obelisk.sha256` are in this session's scan by checksum. The last one is an older version of the recovery zip.
- Seven files reached the live folder at 22:53 UTC and are not in the repo. `drive-live-20261222/` lists them and holds what readers found in them.
- The recovery now counts 121 open gaps in the overnight sessions. The repo copy says 177 of 891.
- The newest material is the set of overnight sessions of 2026-12-21, rebuilt from phone recordings. The 99 source reports of that set were read again in full by this session, with the question of what they say the algorithm is.

## Update, 2026-12-23 01:30 UTC

- The live Drive folder was listed three more times. Nine more files and eight parts of the version 11 archive are there and not in the repo: `drive-live-20261223/`.
- A script searched 48,058 different file contents for the name "Obelisk algorithm", with every file inside the zips and the text of 309 PDFs: `coverage/NAME-SEARCH.md`. Images were not searched.
- The register of the language (`1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/`, D1 to D7 and F1 to F22) was read in full, first-hand, for the part "A joined reading" of the account.

