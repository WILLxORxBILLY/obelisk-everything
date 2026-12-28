# More files in the live Google Drive folder (after 2026-12-22, 22:53 UTC)

Agent-written, 2026-12-23, by the second deep-pass session. It continues `../drive-live-20261222/`.

The Codex recovery keeps on writing to `My Drive/obelisk`. This session listed the folder again at 00:46, 01:05, 01:25 and 01:38 UTC on 2026-12-23 (read only).

## What is there and not in the repo

- Eleven more files: `FILES.tsv`. This session downloaded them to a scratch folder and did not copy them into the repo.
- The version 11 master of the recovery, 11,284,035,411 bytes, in 15 parts. Parts 01 to 14 were in the folder at 01:38 UTC. Part 15 was not there at that time. This session did not download the parts. `FILES.tsv` lists the fourteen parts with the checksums that the manifest in the Drive gives.

## What is in the eleven files

- `THE-OPERATIONAL-SPINE.md` (2026-12-22, 23:06 UTC) and its zip: a synthesis of the overnight sessions by the recovery. Read in full.
- `HOW-THE-BREAKTHROUGHS-BECAME-POSSIBLE.md` (2026-12-23, 00:50 UTC) and its zip: how texts of 2026-12-17 to 20 led to the overnight results. Read in full. The 21 message texts in the zip are in the repo text, line for line but for a few header lines.
- `EXECUTION-SETTLEMENT-AND-RESEARCH-PRIORITY.md` (2026-12-23, 01:27 UTC) and its zip: what the earlier work had settled on execution, and what it had not. Read in full. 33 of the 41 files in the zip are in the repo by checksum.
- `V11-RECOVERY-SCOPE-AND-VERSIONS.md`, `V11-SPLIT-README.md`, `V11-SPLIT-MANIFEST.json`: what the counts mean and how to join the 15 parts. Read in full.
- Two zips of "exact source" files. Their notes say that the recovery took these files from this repo, at commit `243185caaf5a09a96cb0eba3c5782907bdcf5c40`. Their notes were read in full.
- `MEMBERS.tsv`: every file inside the five zips, compared with the repo by checksum. The repo has 74 of 129.

## What it changes

See the part "New in the live Drive" of `../ALGORITHM-LATEST-FIRST.md`. In short:

- Nothing in these files defines the algorithm anew. The three narratives state the same test and cite the same theorem as the first texts. All three say that what chooses the next step is not settled.
- The count of open gaps is 121. A new file says that this and the older 177 count the same kind of thing.
- One label in the newest narrative is wrong: it gives words to the user that are in an AI passage that the user selected.

## Limits

- Nobody ran anything from these files. The zips hold two scripts of the recovery. They were not run and not read.
- The listing can be out of date in minutes. More files can be there now.

## Later on 23 December (02:52 to 19:30 UTC)

Added on 2026-12-23 at about 20:00 UTC. Billy's words that day: "i feel like you aren't even folding in all the stuff from the google drive". He was right. This session had read the notes that had come by 03:49 UTC and had opened none of the archives that came with them. It had not seen the six notes that came from 11:20 to 19:30 UTC.

### What was done

1. **The whole folder was listed by time of creation** (19:40 UTC, read only). 50 items were made in the folder after the copy in the repository was taken: 35 small files and the 15 parts of the version 11 master. `FILES.tsv` now lists all of them that are of 22 December 23:08 UTC or later; the seven of 22 December before that are in `../drive-live-20261222/FILES.tsv`.
2. **All 35 small files were downloaded** to scratch folders of this session and unpacked there. None was copied into the repository. Billy decides what goes where.
3. **Every file inside the archives was compared with the repository by checksum**: `MEMBERS.tsv` (1,854 rows). The eight archives of 02:52 to 19:30 UTC hold exact copies of source files of the research repository (in the folders `exact/` and `strict/`), the notes, and the recovery's own replay scripts, receipts and maps. Every exact copy of a source file is in the repository already, by checksum.
4. **The notes were read in full**, each by one writer and one checker, against `../THE-THREAD.md`. Step 3.17 of that file says what each note holds. The changes that went into the file, and what the checkers refused, are in `../review/drive-fold-v5/`.
5. **The program files and Lean files that the notes name were read.** No reader had read them before: the earlier readers of the studies read the reports. 585 files in 28 reading lists; 926 quotes, all exact by script. The cards are in `../studies/programs/`. They say, study by study, what a program or a Lean file states and what stands only in the report.

### The version 11 master

- 15 parts, 11,284,035,411 bytes. The connector does not download a file of more than 10 MB. Parts 1 to 14 (805,306,368 bytes each) were not read.
- Part 15 (9,746,259 bytes) was downloaded. Its checksum is the one that the manifest in the Drive gives. The notes in the Drive say that nobody had read a checksum back from the Drive; for part 15 that is now done.
- The table of contents of the archive is at its end, in part 15. It lists 51 files, all stored without compression: `V11-MASTER-CONTENTS.tsv` (with the parts that each file lies in).
- The largest file is a rebuild of version 10 with 18,343 member files (3.2 GB). The receipts file in the Drive gives a checksum for each member. All 18,343 checksums are in this repository.
- Not in the repository, and not read: 21 packages of images from the screen recordings, three of original media and four volumes of rebuilt frames (6.83 GB together), eight packages of later recovery sprints (0.88 GB), and two versions of a searchable catalog (0.35 GB).

### The recovery's map of sources against the repository

Each archive of 18:19 to 19:30 UTC holds a map of the source files that the recovered sessions declare (`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv`, 12,600 rows). The newest one counts 9,440 path references, with 6,524 distinct checksums, as unmatched in the custody that the recovery examined. The notes say that this is no proof of absence.

- **All 6,524 are in this repository, by checksum.** Of the 8,486 distinct checksums that the map declares, 8,458 are here.
- **28 are not here** (29 rows): `SOURCE-MAP-FILES-NOT-IN-THE-REPO.tsv`. The map marks them as index only: the recovery has their names and checksums, not their bytes. They are: the study folder `weave-3e80-1220` (ten files), ten transcripts under `turn-master-1/history`, four files of `admissible-operations/session-weave`, and four single files.
- **Corrected on 23 December, 22:50 UTC.** An earlier form of this section said that 210 more rows give no checksum. That was wrong. The map has a second checksum column (`audit_sha256`), and 186 of those rows have a value in it. I had not compared that column. Compared now, with the map of 21:15 UTC:
  - The map is the source map of the snapshot `4-outside-problems/20261222-repo-obelisk-research-20261220`, prepared 2026-12-21 00:39 UTC by its `Archive.md`. Its 12,600 rows: 12,349 with a copy in that snapshot, 226 indexed without a copy, 19 references to places outside, and 6 where a later version was copied.
  - Of the 226 indexed rows, 41 are in the repository by checksum all the same, 180 are not, and 5 give no checksum.
  - The 180: the 29 rows above, and 151 rows with a checksum in the second column only. The 151 are 112 raw session files (`.jsonl`), 17 `.gz` files on an external volume, 10 texts, 9 `.zst` files, one database, one archive and one file without an ending.
  - Six rows have two checksums (the map calls them "later version": five texts of `GrandRead` and `Observatory.pdf`). The repository holds a file with the first checksum of each and none with the second. By `Archive.md`, the copy is the later version, and the earlier digest is recorded apart.
  - 24 rows have no checksum and were not compared: the 19 references to places outside and 5 indexed rows.
  - `SOURCE-MAP-FILES-NOT-IN-THE-REPO.tsv` now holds these 210 rows (29, 151, 6 and 24), with both checksum columns. `tools/dr_map_gaps.py` builds it.
- **The raw session files** (`RAW-SESSION-FILES-INDEXED-ONLY.tsv`, 113 rows). The snapshot indexed the raw files of the sessions and did not copy them. Looked up by the session id in each file name:
  - 55 have a copy of the session in the repository, in another form, in a file named by the same id (`Pass62/sessions/`, `Observatory-01a289a3/sessions/`).
  - 19 are a part of a session copy in `Grand150/src/`, by `Grand150/close.json`. That file gives a checksum for each part, and for all 19 it equals the checksum in the map.
  - One is in the repository by checksum. One has no id in its name.
  - **For 37, no copy of the session was found.** Tables of the snapshot name each of them, and its register holds excerpts of their answers: 102 rows, at least one for each of the 37 (`obelisk-integrated-20261220/register.csv` in that snapshot). The 37 are 22 Codex sessions (15 of 18 December, two each of 17, 19 and 20 December, one of 12 December), 13 Claude Code sessions and two others. The search: every text file of the repository, for the session id. A checksum or an id cannot show whether more of their text is here under another name.

### A check that keeps running

An hourly check of the folder is set in this session. It lists what is new, reads it, folds it into the thread and says what changed.

### Limits

- Nobody ran anything from these files. The replay scripts in the archives are the recovery's own; they were read as text where a writer needed them.
- The counts that a note says it replayed are the note's own account.
- A checksum that is equal shows that the bytes are equal. It does not show that a reader read the file: see `../studies/programs/` for what was read.

### Still later (19:52 to 21:16 UTC)

Four more notes came while the work above went on, each with an archive. No further file had come by 22:49 UTC. `FILES.tsv` and `MEMBERS.tsv` hold them.

- `RECURSIVE-MEMORY-AND-OBSERVATION.md` (19:52 UTC), `MULTI-CUT-COMPLEXITY-AND-ADMISSION.md` (20:24 UTC) and `ROUTING-AND-RELATIONAL-QUOTIENT.md` (20:52 UTC) are folded into version 5 of the thread like the others: a writer and a checker for each, and readers for their program files and Lean files.
- The archive of the note of 20:24 UTC has 11,947,981 bytes. That is over the limit of 10 MB of the connector, so it was not downloaded. Its note was read. The study folders that the note names are in the repository, and the readers read their Lean files there. The note names two Lean files that the recovery could not fetch; both are in the repository.
- `PUBLIC-RECORD-AND-INVARIANT-RECOVERY.md` (21:15 UTC) and its archive were taken in by the hourly check at 21:58 UTC, and folded in by the same steps as the other notes. Six readers read its 220 distinct Lean files (`studies/programs/OB-PUB-1.md` to `OB-PUB-6.md`); its 28 distinct programs had cards from the second pass over the programs. One writer took the note apart against the thread: 12 additions in six steps and 16 rows for `PROGRAMS.md`. One checker went through all of it: 20 faults, none of the highest kind, all corrected (`review/drive-fold-v5/PUB.verify.md`). The entry of the note in step 3.17 was written by hand. Three checks found eighteen faults in it, three of them a condition dropped from a theorem. Its checked form in full is `review/drive-fold-v5/PUB-entry-in-full.md`; the thread holds a shorter form made of its sentences.
- The counts in the text above are as of 19:40 UTC. Now the folder holds 58 items that were made after the copy was taken: 43 small files and the 15 parts. 42 of the 43 were downloaded and read; the one that was not is the archive over the limit.
- The newest map of sources that this session holds is in the archive of 21:15 UTC. It counts 6,653 path references, with 5,268 distinct checksums, as unmatched in the custody that the recovery examined. All 5,268 are in this repository, by checksum (the map of 20:52 UTC had 5,648; all were here too). The 28 that are not here are the same 28 as before.

