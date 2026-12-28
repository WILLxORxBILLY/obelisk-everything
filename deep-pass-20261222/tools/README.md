# Tools for the deep pass

Agent-written, 2026-12-22. These scripts only read the collected files. Run each with `python3 -I`. `S` is a scratch folder outside the repo, and `REPO` is the repo folder.

| Order | Script | What it makes |
|---|---|---|
| 1 | `../../inventory-20261222/tools/scan.py`, once per top folder (`REPO/<folder>` into `S/scan/<folder>`) | Opens every zip and lists every file with its checksum |
| 2 | `corpus.py S` | `S/uniq.tsv`: one row per distinct file, marked text or not |
| 3 | `dedup.py`, then `packs.py` (both run in `S`) | Reading packs: repeated paragraphs removed, `[L..]` line numbers kept |
| 4 | `repack.py S/packs DEEP` | Leaves out files that are almost only numbers (`DATA-FILES-NOT-READ.csv`) |
| 5 | `extra.py S`, then `extrapacks.py S DEEP` | Packs J and K: text found only in PDFs, web pages, tables, data files and Lean comments |
| 6 | `message_times.py REPO S/message-times.tsv` | The time of each session message, from the saved session files |
| 7 | `withheld.py REPO S` | Packs L: requests and answers hidden as `[withheld]`, from the saved session files |
| 8 | `session_gap.py REPO S`, `notes_gap.py REPO S` | Packs M (text only in the longer history copies) and N (progress notes) |
| 9 | `verify_quotes.py LABELS CLAIMS OUT [EXTRACTED]` | Checks every quote word for word against its source file |
| 10 | `coverage.py`, `not_read.py`, `writeup_quotes.py` | `COVERAGE.csv`, `NOT-READ.md`, and the checked sources of `WRITE-UP.md` |

`LABELS` lists every file and its place on disk (made from the `all.tsv` files of step 1). For one saved session log (`session-export-20261112.zip!86df4ae0-0580-43bb-8d0c-9276b92c0719/subagents/agent-aa6d63043fcd08b7f.jsonl`), the extracted text also has a copy with the line numbers that a file-reading tool printed at the start of each line taken out. 12 quotes in `K-older-extra-024` match only that copy. `EXTRACTED` lists the text that steps 5, 7 and 8 took out of PDFs, data files and saved session files. `label_speakers.py` fills in a missing speaker label, and `users.py` lists every request in the saved sessions.

## Rebuilding and rechecking everything (added 2026-12-25)

`rebuild_and_check.sh SCRATCH [DRIVE_DIR]` runs, from a fresh checkout: `../../rejoin.sh`, `scan.py` on every top folder, `build_labels.py` (the quote index, with Drive copies if given), `verify_quotes.py` on `claims/WRITE-UP.jsonl` and `open-questions/q*.jsonl`, then every `*_check.py`, comparing each output with its `.log`. Drive sources: `../DRIVE-SOURCES-FOR-QUOTES.tsv`. Current state of the work: `../STATE.md`.
