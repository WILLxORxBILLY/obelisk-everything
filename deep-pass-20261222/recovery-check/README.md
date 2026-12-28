# The recovery's open list, checked against this repo

Agent-written, 2026-12-23, about 21:00 UTC. This check only reads. No collected file was changed.

## What was checked

`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv`, from `Codex-Obelisk-recursive-memory-observation-20261223.zip` on Billy's Drive (19:52 UTC). It has 12,600 rows. Each row is a source file that the historical source map declares, with its SHA-256 and what the Codex recovery has done with it.

Each hash was looked up in an index of every file in this repo, members of zips and tarballs included. Script: `../tools/recovery_crosswalk_check.py`. Output: `summary.json`, `unmatched-found-here.tsv`, `index-only.tsv`.

## Results

1. **The recovery's "unmatched" files are all here.** It lists 8,808 rows (6,234 different files) as "declared archive copy unmatched in examined custody". All 6,234 distinct contents (8,808 path references) are in this repo, byte for byte; for four GrandRead documents (Language2.md, Research2.md, Foundations2.md, output/pdf/Observatory.pdf) only the later version is here, not the version the source map audited (corrected Dec 28, audit L5-13: four, not six; the other two are baseline rows). 200 of them were hashed again on disk: all 200 match. Each also has the same file name here. Where each one is: `unmatched-found-here.tsv`.
2. **The two Lean files that the 20:24 UTC synthesis could not fetch are here.** That synthesis says `compression86/Blocks.lean` and `exterior9222/Arithmetic.lean` "could not be fetched after transport closure". Both are in this repo, with the SHA-256 values that the crosswalk records:
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/compression86/Blocks.lean`
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/exterior9222/Arithmetic.lean`
3. **Files the recovery knows only by name.** 245 rows are "index only" or "remote reference": the recovery has a name, and for 221 of them a hash (186 only in `audit_sha256`), but not the file; 24 have no hash.
   - 41 are in this repo, byte for byte.
   - For 55 more, all session transcripts, this repo has the session's messages in another form: `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/` (62 sessions, Dec 4 to Dec 20; that capture ends at 18:48:16 UTC on Dec 20).
   - The other 149 are mapped one by one in `name-only-map.tsv`. 66 are session files. For 25 of them a copy is in the Observatory folder `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/`: 10 are sessions of `Grand150` (text in `Grand150/src/<i>`, map in `Grand150/close.json`), 15 are parts of Grand150 sessions, and for 4 more an excerpt of the session was found word for word in a session copy. The Grand150 copies are short and withhold some messages (session 67 entirely); the withheld text is in GrandRead/history or the packs. For the other 37 this check has so far found only index rows and excerpts (for example the "Session excerpts" in `obelisk-results-20261220/index.html` and the list `obl-reconciliation-20261220/claude/code-sessions.tsv`). `GrandRead/history` also holds several hundred more transcripts under the Observatory's own names (series C, D, E, H, L, M, P and others: Codex helper sessions, Claude chats, ChatGPT shares, PDF exports) that this check has not yet tied to the recovery's session ids. The remaining 83 rows are files, not sessions, and were not checked here.
4. **The overnight sessions.** They ran on the Mac mini on Dec 21, after the Pass62 capture ends; their record is the screen recordings. The recordings themselves (S06 to S14, `ScreenRecording_12-21-2026 ... .MP4`) are on Billy's Drive inside the v11 recovery master: `Codex-original-media-01-of-03.zip` to `03-of-03.zip`, the frames rebuilt at the full frame rate (`Codex-v10-native-frame-reconstruction-01-of-04.zip` to `04-of-04.zip`), and 21 picture packages. They are in parts 5 to 14 of the 15 parts. This session has not opened them: the Drive connector here stops at 10 MB, and each part is 805 MB. (Corrected Dec 28, audit L5-11: the v10 full-rate frames, 3,766, are in this repo, in `new-in-3.26GB-version.zip`; the post-v10 pixel packages, sprints 30l to 30n, are only in v11 on the Drive.) The 121 that the recovery counts are open boundaries in the recorded material, places where the native dialogue is not recovered; by the recovery's own words they are not a full count of what is missing: "These are boundaries in recorded material, not a count of all original native turns or all missing files." (`V11-RECOVERY-SCOPE-AND-VERSIONS.md` on the Drive, 00:50 UTC).

## What it means

At the level of source files, every file the recovery lists as unmatched is in this repo. (Corrected 2026-12-26: the full-rate frames are in this repo too; see the last section.) (Corrected Dec 28, audit L5-11: only the v10 full-rate frames, 3,766, are here; the post-v10 pixel packages, sprints 30l to 30n, are only in v11 on the Drive.) The overnight screen recordings and full-rate frames are on the Drive, in the v11 master; whether they hold the text at the 121 open boundaries is not known. An earlier version of this note said that the session text was most likely only on a Mac and called the 121 "missing messages". The first was wrong, and "missing messages" was loose; Billy said "It's all there". Whether the v11 recordings hold the text at these 121 places is not checked here (the recovery already reviewed them).

## Checked again with the 21:15 UTC crosswalk

`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv` in `Codex-Obelisk-public-record-invariant-recovery-20261223.zip` (21:15 UTC) lists 6,653 rows (5,268 different files) as unmatched. All 5,268 are in this repo, byte for byte (`summary-2115.json`, `unmatched-found-here-2115.tsv`). The 20:52 UTC pack again lists `compression86/Blocks.lean` and `exterior9222/Arithmetic.lean` as fetch failures; both are here (result 2 above). The index-only rows are the same as before.

## The Drive, searched for the missing session text (21:30 UTC)

The whole Drive was searched, not only the `obelisk` folder. No file has a title with `rollout-2026-12`. The nine `.jsonl` files changed after Dec 10 are all in this repo with the same name and size (seven in `3-studies/whole-picture-and-reviews/earlier/tonight-theorems/catalog/`, two in a capacity dossier zip in `4-outside-problems`). A full-text search for three missing session ids finds them only inside the recovery's own zips. These searches were by file name and found no raw session file. They missed the v11 master, whose parts carry other names (see result 4).

## The twelve priority boundaries, searched in the repo (Dec 24, 01:20 UTC)

`UNRESOLVED-RECAPTURE.md` in the recovery gives twelve places where text is missing, each with the visible text on both sides. Those landmark phrases were searched in the whole repo, inside zips, and in the text taken from PDFs. They occur only in the recovery's own OCR files, frame maps, ledgers and thread files, and in a few earlier documents where a phrase is general (for example "The complete foundational architecture"). No document in the repo carries the text between the two sides of any of the twelve. The recovery says it had already reviewed the frames at the full frame rate. So the next source for these places is the original recordings in the v11 master on the Drive.


## Every v10 member is in this repo (2026-12-26)

Check: `../tools/v10_members_check.py`, log `v10_members_check.log`. Source: `V10-FULL-MEMBER-REBUILD-RECEIPTS.csv` from Billy's Drive (file id `1Xph7lrrIakJ_983ylOdxBDj9YLL68gbK`, sha256 `6b8c43cd6626e7fd208da0470652faa66fdee176f346e3dbd420aa00f4b1a868`), read on 2026-12-26. It lists every member of the recovery's v10 member-complete reconstruction with its sha256.

- **18,343 members, 17,157 distinct contents.** All of them are in this repo, byte for byte. That includes the 3,766 frames "reconstructed from original source video" (they are in `5-conversations/20261222-codex-recovery-additions/new-in-3.26GB-version.zip`) and their text-recognition files.
- **300 sampled members re-hashed on disk:** all match.
- **What v11 adds beyond v10 (corrected after audit H):** the recovery work done after v10 (a consolidated package, the sprint 30k checkpoint, the sprint 30l to 30n deltas and about 20 full-rate pixel packages), which brought the open count from 177 to 121, and the original screen recordings. All of that is only on the Drive, in 15 parts of about 805 MB each, which the connector cannot fetch. The v11 receipt gives "original_native_transcript_gap_count": 121.

So the v10 frames are here: the 3,766 full-rate frames cover the 62 intervals that were unregistered at v9. The later frame work behind the current count of 121 is only in v11 on the Drive. (Corrected after audit H: this said the frames behind the 121 are all here.)

**Drive folder, 2026-12-26.** All 93 files in the folder were listed. Every file is in this repo, on branch `claude/charming-lamport-jwhw0a`, or was read in this pass, except 16:
- the 15 v11 parts;
- the multi-cut archive (11.9 MB, over the connector's 10 MB limit; its note was read on Dec 23).

Three receipt files were read today: `V11-SPLIT-README.md`, `V11-MASTER-RECEIPT.json` and `V10-FULL-MEMBER-REBUILD-RESULT.json`, which confirm the counts above. (corrected Dec 28, audit L5-12: the count was "four" for a list of 16 files plus three that were read)

Nothing was created in the folder after 2026-12-23 21:15 UTC.

## What the open gaps are, and where their text may be (2026-12-26, corrected after audit H)

**The current count is 121, not 177.** The ledger in this repo (`14-sprint30j/GAP-LEDGER-891-current.csv` in `new-in-3.26GB-version.zip`) is the v10 snapshot, with 177 of 891 open. The recovery's scope note on the Drive gives the current state: "Current reconstruction:** 121 remaining boundaries: Beal 70, Fork 29, Atlas 13, Blueprint 9, Portfolio 0." (Q366). Every thread went down after v10, through more full-rate frame work (sprints 30l to 30n) that is only in v11. So 121 is the newer count of the same kind of boundary, not a different measure. The first version of this section analysed the superseded 177.

**What the v10 snapshot said was left.** "Remaining targets: crosswitnesses for horizontally clipped right columns, partial prior mosaics, and ten registration rejects; begin Beal 97 open." (Q355); "open_with_archive": 0 (Q356). 90 of the 177 were clipped columns, for which the recovery preferred "horizontal clipping; separate archive or alternate viewport preferred" (Q357), that is, other frames showing the clipped column. The 56 boundaries closed after v10 show that frame work does close boundaries. (The first version said re-reading frames would not close them; that was wrong.) For all 891 the original wording is "not established": a verified bridge restores continuity, not the original text.

**Where more text may be (my reading).** The recovery did not use the Mac mini (Q354). The collection shows Codex rollout files under `/Users/will/.codex/sessions/YYYY/MM/DD/` holding user and assistant records, for example ".codex/sessions/2026/12/11/rollout-2026-12-11T18-45-34" (Q358). Which machine that path is, and whether those files hold the full text, is not shown. Two limits:
- a rollout's folder is dated by the session's start, so overnight sessions begun on Dec 20 would sit under `2026/12/20`, not only `2026/12/21`;
- a dossier records that the Mini "was asleep/offline at `03:45 CT` on `2026-12-21`" (Q367), and the recovery says of the Blueprint header: "It is not proof that any work continued on the Mini after disconnection." (Q368). Some work ran as Codex Cloud tasks.

So the Mini's rollout files may close some of the 121, not certainly all. CLAUDE.md says the Mac mini is offline for about 10 days from 2026-12-22.
