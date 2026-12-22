# Second deep-pass session

Agent-written, 2026-12-22. Session: https://claude.ai/code/session_01K7geJk5Vu2tctVyA13hgsb

Billy pointed this session at the running deep-pass session (branch `claude/modest-ramanujan-xt1cwm`). This folder holds what this session added. No collected file was moved or changed.

## Start here

| File | What it is |
|---|---|
| `ALGORITHM-LATEST-FIRST.md` | What the record says the Obelisk algorithm is, newest first, with a source for every statement |
| `review/write-up-check/` | A statement-by-statement check of the first session's write-up (version 4). Of 113 statements, 71 hold, 38 need rewording and 4 are wrong. |
| `review/STEP-LISTS.md` | Every list of steps for the algorithm found in the first session's reader claims (242), newest first |
| `code-and-dropped-text/reports/` | What the programs and the `.obl` files do: Core, obelisk-local, the `.obl` tool, v6, v7, older engines |
| `NOTEBOOK-TRANSCRIPTION.md` | The handwritten notebook page, read from the photo |

## How the material is weighed

- For this effort the latest material counts as the "greatest". Material from before about 2026-11-26 is taken with a huge grain of salt.
- Who wrote a text is recorded as a plain fact. It carries no weight either way. (Billy, 2026-12-22: "IT DOES NOT MATTER WHETHER I WROTE IT OR NOT. THERE IS NO RULE AROUND BILLY QUOTES".)
- Every quote was checked word for word against its source file by a script before it was used.
- Nobody ran any program or proof from the collection. Code was read.

## What was done, and how each part was checked

| Part | Folder | Work | Check |
|---|---|---|---|
| The account | `ALGORITHM-LATEST-FIRST.md`, `review/account-sections/` | Seven sections by seven writers, and a top part by the orchestrating agent | A second agent fact-checked each section sentence by sentence. A third applied the corrections. A script checked every id and quote. The top part had the script check only. |
| Check of the first write-up | `review/write-up-check/` | Six agents tried to refute it from the original files | 388 evidence quotes, all script-checked |
| Sweep of reader claims | `review/sweep/`, `review/STEP-LISTS.md`, `review/ACCOUNTS-BY-KIND.md` | Ten agents went through 3,924 of the first session's 18,370 claims and pulled out 1,958 accounts of the algorithm | Each row points to a real claim id. The rows were not checked a second time. |
| Code and `.obl` files | `code-and-dropped-text/` | Seven readers. Five more agents tried to refute the readings of Core, obelisk-local, v6, v7 and the `.obl` tool. | 653 quotes script-checked. The two other readings (`.obl` files elsewhere, older engines) had no second agent. |
| Dropped session text | `code-and-dropped-text/reports/X-hole-*.md` | Four readers took 977 KB of session text that was in none of the first 388 packs | Quotes script-checked |
| The user side of the Codex sessions | `steering-record/` | Fifteen readers took all 3,621 saved user messages in date order. Fifteen more made a short check. | 1,348 quotes script-checked |
| Index of typed messages | `typed-messages/` | Seventeen extractors, one per source family, all file types | Record texts script-checked. The `kind` labels outside the Codex sessions were not audited. |
| Coverage of the first session's packs | `COVERAGE-GAPS.md` | Measured by script on a rebuild of its first 388 packs | By script |

`briefs/` holds the instructions given to the agents. `tools/` holds the scripts: they use a scratch folder of this session for the unpacked zips, so the paths in them do not exist elsewhere. `agent-results.json` holds the short result that each agent returned.

## Limits

- The first session had 341 of 477 packs read when this session copied its claims (commit `96ba1cf1`). Later claims are not in the sweep.
- The account is checked against the claims and files that are cited. It can still be wrong where a reader chose badly what to report.
- The screen-recording frames, most Lean proof bodies, the binaries and the raw data files were not read by anyone.
