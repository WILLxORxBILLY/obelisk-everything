# The recovery's open list, checked against this repo

Agent-written, 2026-12-23, about 21:00 UTC. This check only reads. No collected file was changed.

## What was checked

`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv`, from `Codex-Obelisk-recursive-memory-observation-20261223.zip` on Billy's Drive (19:52 UTC). It has 12,600 rows. Each row is a source file that the historical source map declares, with its SHA-256 and what the Codex recovery has done with it.

Each hash was looked up in an index of every file in this repo, members of zips and tarballs included. Script: `../tools/recovery_crosswalk_check.py`. Output: `summary.json`, `unmatched-found-here.tsv`, `index-only.tsv`.

## Results

1. **The recovery's "unmatched" files are all here.** It lists 8,808 rows (6,234 different files) as "declared archive copy unmatched in examined custody". All 6,234 distinct contents (8,808 path references) are in this repo, byte for byte; for six GrandRead documents only the later version is here, not the version the source map audited. 200 of them were hashed again on disk: all 200 match. Each also has the same file name here. Where each one is: `unmatched-found-here.tsv`.
2. **The two Lean files that the 20:24 UTC synthesis could not fetch are here.** That synthesis says `compression86/Blocks.lean` and `exterior9222/Arithmetic.lean` "could not be fetched after transport closure". Both are in this repo, with the SHA-256 values that the crosswalk records:
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/compression86/Blocks.lean`
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/exterior9222/Arithmetic.lean`
3. **Files the recovery knows only by name.** 245 rows are "index only" or "remote reference": the recovery has a name, and for 221 of them a hash (186 only in `audit_sha256`), but not the file; 24 have no hash.
   - 41 are in this repo, byte for byte.
   - For 55 more, all session transcripts, this repo has the session's messages in another form: `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/` (62 sessions, Dec 4 to Dec 20; that capture ends at 18:48:16 UTC on Dec 20).
   - The other 149 are mapped one by one in `name-only-map.tsv`. 66 are session files. For 25 of them a copy is in the Observatory folder `7-background/20261222-observatory-context-NOT-AUTHORITATIVE/`: 10 are sessions of `Grand150` (text in `Grand150/src/<i>`, map in `Grand150/close.json`), 15 are parts of Grand150 sessions, and for 4 more an excerpt of the session was found word for word in a session copy. The Grand150 copies are short and withhold some messages (session 67 entirely); the withheld text is in GrandRead/history or the packs. For the other 37 this check has so far found only index rows and excerpts (for example the "Session excerpts" in `obelisk-results-20261220/index.html` and the list `obl-reconciliation-20261220/claude/code-sessions.tsv`). `GrandRead/history` also holds several hundred more transcripts under the Observatory's own names (series C, D, E, H, L, M, P and others: Codex helper sessions, Claude chats, ChatGPT shares, PDF exports) that this check has not yet tied to the recovery's session ids. The remaining 83 rows are files, not sessions, and were not checked here.
4. **The overnight sessions.** They ran on the Mac mini on Dec 21, after the Pass62 capture ends; their record is the screen recordings. The recordings themselves (S06 to S14, `ScreenRecording_12-21-2026 ... .MP4`) are on Billy's Drive inside the v11 recovery master: `Codex-original-media-01-of-03.zip` to `03-of-03.zip`, the frames rebuilt at the full frame rate (`Codex-v10-native-frame-reconstruction-01-of-04.zip` to `04-of-04.zip`), and 21 picture packages. They are in parts 5 to 14 of the 15 parts. This session has not opened them: the Drive connector here stops at 10 MB, and each part is 805 MB. The 121 that the recovery counts are open boundaries in the recorded material, places where the native dialogue is not recovered; by the recovery's own words they are not a full count of what is missing: "These are boundaries in recorded material, not a count of all original native turns or all missing files." (`V11-RECOVERY-SCOPE-AND-VERSIONS.md` on the Drive, 00:50 UTC).

## What it means

At the level of source files, every file the recovery lists as unmatched is in this repo. (Corrected 2026-12-26: the full-rate frames are in this repo too; see the last section.) The overnight screen recordings and full-rate frames are on the Drive, in the v11 master; whether they hold the text at the 121 open boundaries is not known. An earlier version of this note said that the session text was most likely only on a Mac and called the 121 "missing messages". The first was wrong, and "missing messages" was loose; Billy said "It's all there". Whether the v11 recordings hold the text at these 121 places is not checked here (the recovery already reviewed them).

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
- **What v11 adds beyond v10:** the original screen recordings themselves. The v11 receipt: 11,284,035,411 bytes, 49 nested files, "original_native_transcript_gap_count": 121. Those recordings are only on the Drive, in 15 parts of about 805 MB each, which the connector cannot fetch.

So the frames and text recognition behind the 121 open boundaries are already here to read. Only the raw recordings are not.

**Drive folder, 2026-12-26.** All 93 files in the folder were listed. Every file is in this repo or was read in this pass, except four:
- the 15 v11 parts;
- the multi-cut archive (11.9 MB, over the connector's 10 MB limit; its note was read on Dec 23);
- three receipt files, read today: `V11-SPLIT-README.md`, `V11-MASTER-RECEIPT.json` and `V10-FULL-MEMBER-REBUILD-RESULT.json`, which confirm the counts above.

Nothing was created in the folder after 2026-12-23 21:15 UTC.

## What the open gaps are, and where their text may be (2026-12-26)

The recovery's newest ledger (`14-sprint30j/GAP-LEDGER-891-current.csv` in `new-in-3.26GB-version.zip`) has 177 of 891 gaps still open. For all 891, `original_token_recovery_status` is "not established". Every "verified" bridge is marked "capture continuity only" or "archived text continuity only". The 121 of the receipts count native dialogue boundaries, a different count over the same material.

**The recovery already read the frames that are here.** Its last checkpoint says that all 62 unregistered intervals were decoded at full rate (3,766 frames) and reviewed. What it names as left: "Remaining targets: crosswitnesses for horizontally clipped right columns, partial prior mosaics, and ten registration rejects; begin Beal 97 open." (Q355). Its counts give "open_with_archive": 0 (Q356). By its own categories, the 177 open gaps are:
- 90: horizontal clipping, "horizontal clipping; separate archive or alternate viewport preferred" (Q357);
- 33: partial, or reviewed only at the source rate;
- 29: unregistered, with no earlier note;
- 25: already targeted at full rate.

So re-reading these frames will not close them. Mostly, they need text that the screen never showed.

**Where that text may be (my reading).** The overnight sessions ran on the Mac mini, and the recovery says: "It does not equate the unrelated cloud sessions with the original Mac mini sessions. No Mini accessed, no goals interrupted, no repository writes." (Q354). Codex keeps each session's full text as a rollout file under `.codex/sessions/<date>/` on the machine it ran on. The collection's own links show this, for example ".codex/sessions/2026/12/11/rollout-2026-12-11T18-45-34" (Q358). So the overnight sessions' native rollout files may still be on the Mac mini. If so, they would close every open gap exactly. CLAUDE.md says the Mac mini is offline for about 10 days from 2026-12-22.

(Corrected: the previous version of `STATE.md` said the 121 boundaries "can be read from the frames here". The frames are here, but the recovery already read them.)
