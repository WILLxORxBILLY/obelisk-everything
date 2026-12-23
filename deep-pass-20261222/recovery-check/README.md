# The recovery's open list, checked against this repo

Agent-written, 2026-12-23, about 21:00 UTC. This check only reads. No collected file was changed.

## What was checked

`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv`, from `Codex-Obelisk-recursive-memory-observation-20261223.zip` on Billy's Drive (19:52 UTC). It has 12,600 rows. Each row is a source file that the historical source map declares, with its SHA-256 and what the Codex recovery has done with it.

Each hash was looked up in an index of every file in this repo, members of zips and tarballs included. Script: `../tools/recovery_crosswalk_check.py`. Output: `summary.json`, `unmatched-found-here.tsv`, `index-only.tsv`.

## Results

1. **The recovery's "unmatched" files are all here.** It lists 8,808 rows (6,234 different files) as "declared archive copy unmatched in examined custody". All 6,234 are in this repo, byte for byte. 200 of them were hashed again on disk: all 200 match. Each also has the same file name here. Where each one is: `unmatched-found-here.tsv`.
2. **The two Lean files that the 20:24 UTC synthesis could not fetch are here.** That synthesis says `compression86/Blocks.lean` and `exterior9222/Arithmetic.lean` "could not be fetched after transport closure". Both are in this repo, with the SHA-256 values that the crosswalk records:
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/compression86/Blocks.lean`
   - `3-studies/computation/multi-cut-complexity/hc4-mod16-and-hc5/s4-compose/joint54/exterior9222/Arithmetic.lean`
3. **Files the recovery knows only by name.** 245 rows are "index only" or "remote reference": the recovery has a name and a hash, but not the file.
   - 41 are in this repo, byte for byte.
   - For 55 more, all session transcripts, this repo has the session's messages in another form: `4-outside-problems/20261222-repo-obelisk-research-20261220/Pass62/sessions/` (62 sessions, Dec 4 to Dec 20; that capture ends at 18:48:16 UTC on Dec 20).
   - 149 are not here in either form. Most are Codex and Claude Code session files (`.codex/sessions`, `.claude/projects` under `/Users/will/`). Others are backup and worktree files. List: `index-only.tsv` (rows with `no` and no Pass62 mark).
4. **No raw Codex session file is here.** No file in this repo has `.codex/sessions` in its path or a `rollout-2026` name. The overnight sessions ran on the Mac mini on Dec 21, after the Pass62 capture ends. So these checks fill none of the 121 overnight message gaps that the recovery reports.

## What it means

At the level of source files, the recovery's open list is already closed by this repo. What stays open is session text: the 149 files above and the 121 overnight message gaps.

## Checked again with the 21:15 UTC crosswalk

`CUMULATIVE-SOURCE-MAP-CROSSWALK.csv` in `Codex-Obelisk-public-record-invariant-recovery-20261223.zip` (21:15 UTC) lists 6,653 rows (5,268 different files) as unmatched. All 5,268 are in this repo, byte for byte (`summary-2115.json`, `unmatched-found-here-2115.tsv`). The 20:52 UTC pack again lists `compression86/Blocks.lean` and `exterior9222/Arithmetic.lean` as fetch failures; both are here (result 2 above). The index-only rows are the same as before.

## The Drive, searched for the missing session text (21:30 UTC)

The whole Drive was searched, not only the `obelisk` folder. No file has a title with `rollout-2026-12`. The nine `.jsonl` files changed after Dec 10 are all in this repo with the same name and size (seven in `3-studies/whole-picture-and-reviews/earlier/tonight-theorems/catalog/`, two in a capacity dossier zip in `4-outside-problems`). A full-text search for three missing session ids finds them only inside the recovery's own zips. So the missing session text is not on the Drive either, as far as these searches show.
