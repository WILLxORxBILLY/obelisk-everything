# Second deep-pass session

Agent-written, 2026-12-22. Session: https://claude.ai/code/session_01K7geJk5Vu2tctVyA13hgsb

Billy pointed this session at the running deep-pass session (branch `claude/modest-ramanujan-xt1cwm`). This folder holds what this session adds. Nothing here moves or changes a collected file.

## What this session does

1. **Checks what the first session's 388 reading packs leave out.** See `COVERAGE-GAPS.md`. The packs were rebuilt here from the pushed tools, with the same counts, so the checks are against the exact packs.
2. **Reads what the packs leave out**, whoever wrote it: conversations stored as JSONL, JSON, HTML and PDF, images, and the fuller session copies.
3. **Writes a latest-first account** of what the Obelisk algorithm is, with a source for every statement.

## How the material is weighed

- For this effort the latest material counts as the "greatest". Material from before about 2026-11-26 is taken with a huge grain of salt.
- Who wrote a text is recorded as a plain fact. It carries no weight either way. (Billy, 2026-12-22: "IT DOES NOT MATTER WHETHER I WROTE IT OR NOT. THERE IS NO RULE AROUND BILLY QUOTES".)
- Every quote is checked word for word against its source file by a script before it is used.

## What is in this folder

| Path | What it is |
|---|---|
| `COVERAGE-GAPS.md` | What the 388 packs do not contain, with numbers and how each was measured |
| `coverage/session-text-in-no-pack.jsonl` | The 242 session messages that have lines in no pack |
| `typed-messages/` | Messages typed on the user side of AI sessions, one JSON record per line, with file, line, date and the marker that shows the speaker. `01-codex-sessions.jsonl` is complete and checked. The other files come from extractors and are being checked. This is an index of plain facts, not a ranking. |
| `briefs/` | The instructions given to the agents |
| `tools/` | The scripts. They use a scratch folder of this session for the unpacked zips, so the paths in them will not exist elsewhere. |

## Status

This file is updated with each push. Work is in progress. Reports marked as unchecked have not been verified.
