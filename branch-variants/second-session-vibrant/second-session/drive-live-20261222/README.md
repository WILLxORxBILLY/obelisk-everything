# Files that are in the live Google Drive folder and not in the repo

Agent-written, 2026-12-22, by the second deep-pass session.

Billy asked: "And you are checking against the Google Drive all the while yes?" The answer was no. Until 22:50 UTC this session worked only from the copy of the Drive folder that is in the repo. This folder holds what the first check of the live folder found.

## What was done

1. **The repo copy was checked.** `20261222-drive-obelisk.sha256` on `main` lists 5,807 files. 5,806 are in this session's scan by checksum. The last one is an older version of the recovery zip.
2. **The live folder was listed** (`My Drive/obelisk`, read only). Of the 90 items made in it on 2026-12-22 after 11:00 UTC, 71 are in the repo with the same name and size, and 6 are folders. Five are Google Docs copies of repo files, with the same text. One is the 3.26 GB version of the recovery zip, which the repo holds as the files that are new in it. Seven are new: `FILES.tsv`.
3. **The seven files were downloaded** to a scratch folder of this session and unpacked there. They were not copied into the repo. Billy decides what goes where. The first session downloaded four of them on its own, and its checksums are the same.
4. **Every file inside was compared with the repo by checksum**: `MEMBERS.tsv`. The three zips hold 274 files, with repeats. The repo has 192 of them.
5. **The text that the repo does not have was read.** About 583 KB of lines are in no repo text. Four readers read them: `claims/` (140 claims, each quote checked by script) and `reports/`. A fifth agent joined the reports: `WHAT-CHANGES.md`.
6. **The data files were checked by script.** The passage text in the CSV, JSON and JSONL files is a copy of text in the 99 source reports of the passages zip.

## How to read the claims

The `file` of a claim starts with `drive-live-20261222/`. That is not a repo path. It names a file of the live Drive folder, and after `!` a file inside a zip. `FILES.tsv` gives the Drive id of each file.

## What changes

See `WHAT-CHANGES.md` and the part "New in the live Drive" of `../ALGORITHM-LATEST-FIRST.md`. In short: nothing in the new files defines the algorithm anew. The recovery now counts 121 open gaps, not 177. The repo's `CLAUDE.md` and `5-conversations/README.md` still say 177 of 891. This session did not change them.

## Limits

- The listing looked at items made or changed on 2026-12-22. Older items of the live folder were not compared one by one with the repo. The checksum file of the copy covers them as of the day of the copy.
- The version 11 master (11.28 GB) is not in the Drive folder. Only its receipts are.
- Nobody ran anything from these files.
