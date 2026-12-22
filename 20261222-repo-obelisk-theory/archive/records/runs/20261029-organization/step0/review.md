# Review of step 0 of the organization exercise (tracker #104)

Reviewer: starscream. Date: 2026-10-29 (about 20:00 to 20:40 UTC). Owner of the work: the head, with ratchet for the software and bookkeeping items.

**Verdict: PASS WITH FIXES.** Nothing in the diff deletes a tracked file, sends anything out of the project, or changes `CLAUDE.md`, `.claude/agents/`, the tracker protocol or any theory text. The record corrections I sampled are true, dated and status-only. But six things must be fixed before the commit. Two are outright problems. The package was re-installed, which goes beyond Will's word and the plan. And committing the new pages as they stand breaks a check that passes today. The other four are fidelity problems on the page meant for Will and in the notes the next head reads.

**What was reviewed.** This review does not cover a commit. The work is uncommitted on top of HEAD `1d2af3d` in the worktree `obelisk-head-handover-a8d468`. My standing rule is to review only committed work. I went ahead because the lead's brief asked for a review before the commit. I pinned the version I read: `git diff | shasum -a 256` gave `decb544f5181434931a36f6f62bd3da85be21cbddc18affad10840216ed5e4ba`, and the 128 untracked files concatenated in sorted order gave `866b19e12d0b22ca432ae18790f4063ce4751c5c7b78029ad5e47ca15c9878ef`, both at 20:03 UTC. The commit should be this state plus the fixes below, and the recheck should run on the commit.

**One change I made.** The brief allowed me to run the index generator. `records_index.py --check` failed on the `INDEX.md` as I found it (sha1 `c3871895…`), so the generator rewrote it (now `4b2f6948…`, and `--check` passes). I did not keep the old file. This file, `review.md`, is my only other write.

## Findings, most serious first

### F1 (high). The package was re-installed, which goes beyond Will's word and against the plan

- **What happened.** `~/.venvs/obelisk` now holds an editable install of this worktree. `direct_url.json` names `.claude/worktrees/obelisk-head-handover-a8d468/package`, and the dist-info is stamped 14:59:31 local (19:59 UTC). From any folder, plain `import obelisk` now loads the head's working copy, uncommitted edits included. I checked this from `/tmp`.
- **What the word covered.** W-060's own binding says "the editable install removed after the import check". ORGANIZATION.md §5 step 0 item 2 says the same: "removing the editable install and setting import paths". §4.3 says "No installed copy of the package at all … an install that followed the head's folder instead would bring the same trap back in every task worktree". My F6 on the plan said the same thing. CLAUDE.md principle 2 says to ask before installs. Nothing here was downloaded, so the change does not break the "no download" condition. It is still an install that Will was never asked about.
- **Was anything downloaded?** I found no evidence that it was. Hatchling and the build's other needs have sat in `~/.cache/uv/wheels-v6/pypi/` since 10-22. At 14:59 the only new cache entries are the build of obelisk itself and an interpreter record.
- **The reason given is real, but it does not force this choice.** `package/src/obelisk/__init__.py:13` reads `__version__ = version("obelisk")`, so the package does need installed metadata in order to import. SETUP.md line 16 says so. Keeping the dist-info and dropping the path line from `_editable_impl_obelisk.pth` would satisfy that need with no install. It would also give the plan's behaviour: a run that forgets `PYTHONPATH` fails loudly instead of silently testing the head's folder. The other options are a non-editable snapshot, or putting the question to Will.
- **SETUP.md misstates the proposal.** Its table row (line 92) says ORGANIZATION §4.3 proposes that "the install follows the permanent head worktree". §4.3 says the opposite.
- **Fix.** Do one of two things. Either undo the re-install (keep the metadata, remove the path), or put the question to Will in plain words before committing. Then correct SETUP.md lines 16 and 92 and RESULTS-head.md item 4.
- **Test counts.** I measured them as they stand: 238 passed, 1 failed, 2 skipped, with `PYTHONPATH=package/src` and again without it. The one failure is the known `test_console_example_writes_a_synthetic_reading` ("Cannot read or write the window file"). The check-script suite gave 21 failed and 114 passed. Both match the reports.

### F2 (high). Committing as is breaks the research checker's pinned document set

`.github/scripts/research_contract.current-edition.json` pins every tracked Markdown file outside a run folder: count 114, sha256 `59151b41…`. I recomputed this at HEAD and it matches exactly. `records/runs/INDEX.md` does not match `^records/runs/[^/]+/`, and `STATUS.md` and `SETUP.md` sit at the root. So all three are pinned documents. After the commit the set becomes 117 files (`08b05d4a…`). `check_research.mjs` would then report a different `pinnedDocuments`, and `test_research.mjs:26` would fail. The contract's own note says such an addition "needs a re-pin here", and it records five earlier re-pins. RESULTS-corrections.md's pin check looked only at edited files, not at new ones. ratchet's `check_all` run could not see the gap either, because the checker reads `git ls-files` and these files were untracked.

**Fix.** Re-pin in the same commit, with a history line in the note in the existing style ("117 at <commit> (tracker #104), adding STATUS.md, SETUP.md, records/runs/INDEX.md"). The re-pin edits a check's configuration, so name it in the commit message as such. As a cross-check, I staged everything into a scratch index and ran `check_docs.py`: all local links in 528 tracked documents pass. The real index was untouched.

### F3 (medium). STATUS.md §4, "Decided for you", misstates some of the head's decisions and leaves others out

- **Wrong.** Line 52 says items 26, 28, 31, 34, 35, 38 and 41 were "retired with the real-text line". QUEUE-CUT.md marks only 34, 35 and 38 that way. The others were decided by the head and kept:
  - Item 26: "Kept as a design principle for any motion test" (disagreeing answers count as no answer; carry a settler count).
  - Item 28: "Kept as a design principle" (carry both warnings beside a favoured drawing).
  - Item 31: "set aside … no larger collection is sought".
  - Item 41: "Kept as a principle" (no shared pace assumed).

  So Will is told that rules were dropped when the head in fact kept them.
- **Missing, from QUEUE-CUT's [head's judgement] marks.**
  - Item 20: six claim-map entries left without a register row.
  - Item 24: the register builder stays stopped.
  - Item 7's main decision: the earlier results count as evidence in the made-up system. Line 46 says only "v4 governs".
- **Missing, from head-note §4.** These are the "decided by the head" items with the most at stake for Will:
  - The run's budget was raised from two to three hours.
  - The head ruled on the builder's four open points.
  - The head dropped three trailing approval tags from the claims register.
  - The old activation-from-cells study (#12) was judged moot and its branch is "to be dropped unless you say otherwise". STATUS lists #12 only as open.
- **Contradiction.** Line 45 says the reader plan's seven decisions (#5) were "retired". Yet #5 was set to "waiting on Will", INDEX/STATUS-WORDS say "D1-D7 still Will's", and #5 does not appear under "waits on you".
- **Fix.** Correct line 52. Add the missing items, one plain line each. For #5, either list it under "waits on you" as "confirm the reader plan's choices are retired" or drop the "waiting on Will" status. The first is what my F1 on the plan asked for.

### F4 (medium). STATUS.md is not yet written in Will's own words throughout

- **Citations next to his words.** A short code after a quotation of his own words, as in ("Favored only", W-051), is acceptable on a page for him. The rule (principle 4) is about what is put to him, and the quotation comes first. It reads better if the codes move to one "for the record" line at the end of each section, or to footnotes. Either way is fine.
- **Codes with no words of his beside them must go:**
  - Line 9 has "W-004, W-006, W-009, W-011" with no words of his. Quote them ("4. recommended revision", "nix the last sentence", "and okay", "2. approve revision") or describe them in plain words.
  - "D1–D7" (line 45), "Items 26, 28, 31, 34, 35, 38, 41 of the old queue" (line 52), "version 5", "v4 governs", "NOT in force" (line 46), "as written in ORGANIZATION.md section 4.4" (line 31), and the bare tracker numbers through §3 and §4. Say each in plain words, and keep the numbers for the records.
- **Quotations to repair.**
  - Line 7: "we're ditching the fixity of the height" cuts W-017 mid-sentence. The full words are "… when measuring the departure ray." Quote the whole sentence or mark the cut.
  - Line 63: "real copy is arken" loses the second half, "i mean claude code is running in founder", which changes the sense. Quote it whole.
  - Line 37: Will said "Leave them for later" about two questions only (the meaning of "asymptotic limit" and distance from the centre line; tracker #100 note, 04:50). The head added the other four to that list (the #9 note "added … on his word"). Say so.
- **Verified against their sources.** The identifiability figures: 1.9% and 48.0%, timed look, one window, at blurs 0.01 and 0.1 (`20261025-ident-test-v4/RESULTS.md` lines 18–25), against guessing at 2 in 3. The flow test's "77 of 77" (rerun line 13, v5 line 10). The loop's tally of "16 borne out, 16 failed, 4 not scoreable" (`20261029-rival-dynamics/RESULTS.md` line 613). Lean's 26 modules and 11,944 lines, with no `sorry` or `admit`. The four 15 October wordings, absent from CURRENT-POSITION.md and THEORY.md. Every quotation in §1 matches its APPROVALS row.
  - One qualifier is missing. Line 16 should say that the 2 in 100 holds when the timing of each step is known. Read from the route alone, the error is 19.7% at a hundredth.
- **Completeness.**
  - "What waits on you" matches ORGANIZATION §6 questions 3–19.
  - The six meaning questions match H §4 M1–M6. The five #9 questions match QUEUE-CUT line 52 ("D8 …; D11-D14"). ORGANIZATION §6 Q7 and §7 say "six" and are the ones that are wrong.
  - H's practical P2 (land the W-058 row and the head-change note on `main`) is not on the page. The closing line implies it, but it should be listed.

### F5 (medium). INDEX.md is out of date the moment it is committed

As handed over, `--check` failed: the file predated the head's last record edits. I regenerated it, and it now passes. I then staged everything into a scratch index and ran `--check` again. It fails, because sizes and file counts come from `git ls-files`, and the organization folder grows once `step0/` is tracked. **Fix:** stage everything, regenerate, stage `INDEX.md` again, and run `--check` before committing. The generator's other properties hold: it is deterministic, it writes only `INDEX.md`, it runs under 3.9 and 3.14, and all 153 links resolve.

### F6 (medium). The "one current" memory note is already stale, and four notes link to archived files

The archive is complete. `~/Documents/obelisk-archive/claude-memory-20261029/` holds all 15 files. It was stamped 14:39:24, before the live folder changed at 14:39:52. The six removed notes are the three state notes and the leads of 10-23, 10-26 and 10-27. Each of the six unchanged live files is byte-identical to its archived copy. But `obelisk-lead-20261029.md` was not updated after step 0, and it now says things that are false:
- the venv "loads the package from worktree `loving-vaughan-7a9d78` (do not delete that worktree before re-pointing)";
- the GitHub copies are for "Will to confirm" (W-059 answered that);
- there are "13 questions" (there are now 19);
- the first question is "start step 0?".

The next head reads these as facts. There are also dangling links: `[[obelisk-lead-20261027]]` appears in three notes, and `[[obelisk-state-20261022]]` in `will-working-style.md`. `obelisk-3d-explorer.md` gives the cache rebuild command without the output argument that SETUP.md shows is needed. Nothing that remains contradicts CLAUDE.md. `will-working-style.md` and `web-conduct-rule.md` now carry their open points honestly. **Fix:** rewrite the current note to the state after step 0, and point the dangling links at the archive path or remove them.

### F7 (low). Record corrections: the sample passes, with three small gaps

- **Checked.** I took ten of the corrections plus the rival-dynamics header. Each was checked against `git show --stat` and `git merge-base --is-ancestor … main`. Every one of the 31 hashes cited is on `main`, and each names the right commit (for example: 08d6c81 review 5 findings, 6472d69 review 6, 331f4f5 review 13, b056fd3 review 7, c765b53 adds `scores.json.gz` at 38,251,269 bytes, 49ae2a0, b44a9a5, c386fd6, b619c35, 280ae5b, e78b461, 93d472e with times 04:15:57–05:35:25).
- **Content.** All 39 lines in the 28 files are additions. No result, number or finding changed. The 12 lines removed in the whole diff are the old hook (7), the old ignore line (1) and four dollar-sign rewordings.
- **Pins.** No edited file is pinned by a hash. The PROTOCOL files and CLAIMS.jsonl cite them by path only.
- **Gaps:**
  - The two "Superseded by …" top lines carry neither "(2026-10-29, tracker #104)" nor a date of writing, although the report says every line is so marked. Add the mark.
  - Twelve top lines and both supersession lines sit above the H1 heading. Moving them below the heading keeps each file's title on line 1.
  - The inserted lines shift line numbers cited by reviews: `20261022-worlds-viewer-cells/REVIEW.md` (RESULTS.md:158, 259–260, 275–299, 296–298) and `20261029-rival-dynamics/review.md` (lines 340, 344, 463). Those reviews name their commits, so no fix is needed. Say so in RESULTS-corrections.md.

### F8 (low). Small things that are undisclosed or stale

- `.gitignore` also removed the old `.worktrees/` line. It is harmless, since no such folder exists, but it is not in ratchet's report.
- My earlier `review.md`, `ORGANIZATION.md` and inventory E were edited (dollar signs spelled out) without a note in each file. Add one dated line to each.
- ORGANIZATION.md §3 still says the mirror will not be refreshed "until Will has answered". It was refreshed after W-059, so it needs a status line like the others.
- SETUP.md line 75 still counts "3 files of the organization exercise" among the files that trip the renderer, which the head says were fixed.
- `records/tracker/export-20261029/` shows the statuses before the rewording (#5 "awaiting Will (v3.7, D1-D7)", and #39, #84, #85, #86 in their old free text). Say in the folder that this is the state before the rewording, or export again.

### F9 (low). COMMITS-WITHOUT-ISSUE.tsv uses #104 as a catch-all

I spot-checked six assignments and they hold: a3c8a32 to #8, db026fa to #16, dc78f89 to #15, e887e9e to #7, 21b654b to #6, and c3b3007 to #97 (on the head branch only). But 32 commits are assigned to "#104 housekeeping", including commits from 10-22 that predate #104 (9f2cd84, "predates the tracker"). Use a separate value such as "none (before the tracker)" or "head bookkeeping", so #104's history is not padded.

### F10 (observation, needs one answer). A download today that I could not attribute

`~/.cache/uv/wheels-v6/pypi/pymupdf/2.0-…http` records a fetch from `files.pythonhosted.org` at 14:49:40–14:50:00 local (19:49 UTC), together with `pymupdf4llm`. That is nine minutes before the offline install. The package is not installed in `~/.venvs/obelisk`. A synced plugin skill (`deep-review/scripts/extract_pdf_text.py`) uses it. The obelisk install did not cause this fetch. The head should say whether any session or agent under it ran that tool. If one did, that is a download no word of Will's covered, and it should be recorded.

### F11 (observation). The mirror now carries every branch

The mirror's README says "every branch fetched". The head branch, with the inventories that say where the old API key and the notes vault are, is now in the world-readable `/Users/Shared/obelisk-claude-review/repo`. W-059's binding covers "branch pointers and visible files", and the public edition names only `origin/main` as its source. So nothing is published by this. It does belong with questions 13–14 when they are put to Will.

## Point 1 of the brief: every file changed outside `records/`

| File | Kind | Within the word? |
|---|---|---|
| `.claude/hooks/tracker-reminder.sh` | config (start-up hook) | yes; named in W-060's binding. Tested: valid JSON; it lists head, explorer, head 2 (2), the backup (2) and the arkenOS task branch. With a bad directory it prints "could not read branches". |
| `.gitignore` | config | yes. `git ls-files -ci --exclude-standard` prints nothing. No tracked file on any local branch matches a new pattern (I checked every branch's tree). The rule-floor exception is correct. |
| `.github/scripts/records_index.py` (new) | tooling, read-only generator | yes |
| `STATUS.md`, `SETUP.md` (new) | draft page, setup page | yes, as content; but see F2 |
| committed earlier: `README.md` front note (b218b18), `theory/APPROVALS.jsonl` W-059 and W-060 (b218b18, 1d2af3d) | bookkeeping; two appended rows | yes; no other theory file changed |
| outside the project: memory notes; `~/.venvs/obelisk`; mirror; tracker statuses | as stated in step 0 | memory and mirror yes (F6, F11); **venv no** (F1); tracker statuses not verified by me |

`CLAUDE.md`, `.claude/agents/*` and `.claude/settings.json` are unchanged.

## What I did not check

- The live tracker. I have no tracker tool, so the five rewordings are unverified.
- The viewer tests, the long tests, a Lean compile, the cache rebuild, and `check_all.py` (render lanes; the Node modules are borrowed).
- The 29 correction lines outside my sample, beyond their hashes.
- STATUS-WORDS.tsv beyond five rows. These match inventory B: flow-test, ident-test, corpus-count, ident-test-v5 and rule-floor.
- ratchet's 291-script import probe. I read its method and tables but did not rerun it.
- Whether the mirror refresh copied anything beyond `main` and the branch pointers.
- Who caused the pymupdf fetch.

REVIEW: pass with changes (11 findings)
