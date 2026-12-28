# Survey: consistency of the records and standing pages

Agent-written 2026-11-10 (local; 2026-11-11 UTC) by Starscream (Opus 5.5), a read-only subagent of the Claude Code session `62d1a55c`. No tracker issue: the brief says this line of work does not use one (see item 30 on that). I read the working tree, uncommitted, on top of `ce12dcf`. Apart from this file I edited, committed and wrote nothing. Classes: **(a)** bookkeeping the head can fix; **(b)** needs Will's word; **(c)** research.

## What I did myself

- I machine-checked every quote in ledger rows 138 to 210 (`research/history/decisions.jsonl`) against the user-typed text of the six Claude Code transcripts in `~/.claude/projects/-Users-will-Developer-obelisk/`, after normalising quote marks and whitespace. Every quote is verbatim in some transcript. Rows 199 and 202 are mid-turn messages; I found them verbatim in the raw transcript lines. Row 141 and the twelve quotes in row 157 are verbatim in `research/handoffs/`. Row 142 is a fact row with no quote. Every `verbatim` field of W-085 to W-091 in `theory/APPROVALS.jsonl` is also verbatim. No row id is duplicated and no quote is repeated.
- I listed Will's typed turns in the cylinder-talk transcript (`cee128fc`) and compared them with the ledger.
- I read the git state, the reflog of `neworigin/main` and the side-session notes folder.

## Findings

1. **research/history/README.md:10. The count sentence and the itemisation disagree.** "One more row was appended … (210 in the file)" is followed by a list of 37 rows (174 to 210). The head's addendum says "21 rows were appended … (158 rows in the file)" but itemises only about 13 (seven directions, one correction, one answer, two ideas, one relayed correction, one fact row). Rows 151 to 158 are never itemised. The totals are right: 137, 158, 172, 173 and 210 match the file, and `wc -l` gives 210. The sentence is one 1,900-word run-on, and line 3 and `status.json` still describe the 137-row state. **(a)**

2. **decisions.jsonl rows 187–210: a second schema.** These 24 rows have no `supersedes`, `partition`, `authorship` or `current_paths` field. Their quotes sit in a new top-level `quotes` list. Their `evidence` is a free-text string, not a locator object. They use `disposition: "recorded"`, where rows 138 to 186 use `recorded_here`, and new kinds (`owner_click`, `owner_question`). README:10 says every row carries `supersedes`. Any tool that reads `evidence[].quote` sees no quote in these rows. **(a)**

3. **decisions.jsonl rows 163, 164, 165, 170, 173, 184 and 193: dispositions and open_work are stale.** Rows 164 and 165 say "Change record and theory-text edit in progress; nothing committed", but TC-032 has `status: applied`. Row 163 says "carry it into APPROVALS and the theory text only on his word", but W-088 is in APPROVALS and TC-033 is applied (CURRENT-POSITION line 69). Row 184 is `in_progress`, and TC-035:111 says "on application its disposition and current_paths follow", which was not done. Row 193 says "Apply … only on his word", but row 204 is his click and TC-036 is applied. Row 173 is `in_progress`, but TC-034 is applied. **(a)**

4. **decisions.jsonl rows 174, 184, 185 and 201: the cylinder-talk session has inconsistent identifiers.** Row 174's `session_id` is `claude-code-32401ea9-…`, but no transcript has that id. The transcript is `cee128fc`, and `local_32401ea9` is the desktop id. Row 184 puts both into one `session_id` string. Row 201's statement says cee128fc while its evidence says local_32401ea9. The session's notes folder is keyed by a third id, `local_3c5da124-…` (item 26). One mapping line would settle it. **(a)**

5. **decisions.jsonl rows 209 and 210: the id date does not match event_date.** The ids are `dec-20261111-…` but `event_date` is `2026-11-10`. The run folders mix the two conventions in the same way: `20261111-interior-dynamics/review.md` is dated 2026-11-10, its `lean-RESULTS.md` 2026-11-11. The ids use the UTC date and event_date uses the local date, and nothing says so. **(a)**

6. **decisions.jsonl rows that contradict later rows without a forward note.**
   - Row 148 ("A.": a cell slides straight in) is contradicted by row 184 (W-090, a cell is "a fixed place") and by row 206 ("slide" is a made-up convention). Row 148's open_work still reads "A W-number and any change to theory text await his word."
   - Row 163 (W-088, the cylinder is an invariant) is contradicted by row 195 ("there is no cylinder"). Row 195 points back to 163, but 163 has no forward note.
   - Row 168 ("L3 is measured at a single moment") sits beside row 183 ("a reading. no "moment""). Neither notes the other. Row 183 only says "R-1, R-2, R-3 held".

   Class: the forward notes are **(a)**. Whether 195 replaces W-088's wording is **(b)** (also item 20).

7. **The cylinder-talk session: what was relayed and what was not.** Its three rulings are all in the ledger: W-089 (row 173), "Live text only" (row 174) and "a fixed place" (row 184). So are three statements (185, 200, 201). The following typed turns are in neither the ledger nor APPROVALS (UTC times):
   - 17:34, the accounting direction ("you need to actually reconcile all of the various things…");
   - 19:10 and 19:19, each cell "a cone unto itself" and the aperture "what if";
   - 20:25, "the space is lattice coordinates that is characterized by waves of charge or expression";
   - 20:43 and 20:53, moments as "the classical meaning of moments of distribution … diffusion being the countervailing force";
   - 21:01 and 21:04, "is activation indeed = L2 = the measurement of state of expressionspace?";
   - 21:06, the seam-pass direction;
   - 00:30 and 00:32 on 11-11, "what made you draw a cyllinder?" and "the cylinder is no longer a rule in itself is it?";
   - 00:59, "why does z "height"? ???? constitutive???? what are you thinking".

   The ledger records statements of the same kind from `62d1a55c` (rows 187–192), so coverage is uneven. Two of these bear directly on open items: 00:32 on W-088 (item 20), and 00:59, which questions the height axis itself (CP's material 0 to constitutive 1). Recording them is **(a)**. What 00:59 means for height is **(b)/(c)**.

8. **STATUS.md:1. The head's notice is stale and contradicts the blocks below it.** It says "`main` is `5b95917` … GitHub (`neworigin`) is one commit behind". `main` is `ce12dcf` and `neworigin/main` is `ce12dcf` (`git status -sb`: `main...neworigin/main`, nothing ahead). The notice also says "this page is stale below this notice", and by that wording it marks stale the three `62d1a55c` blocks that sit below it. **(a)**

9. **STATUS.md:30 and 32 versus the reflog: the push is not recorded anywhere.** STATUS:30 says "committed on `main` … and not pushed". The reflog shows `ce12dcf refs/remotes/neworigin/main@{2026-11-10 08:31:23 -0600}: update by push`. The `346801cb` transcript shows `git push neworigin main` at 14:31:15Z. It ran after the head wrote "Nothing is pushed; say the word when you want `main` on GitHub" and Will answered "okay", then "why wouldnt i?". That push was done on the head's reading of "why wouldnt i?". No ledger row, STATUS line or standing page records it. Recording it and marking the reading as the head's is **(a)**. Whether that was his word to push can only be confirmed by him **(b)**.

10. **STATUS.md:32. "Not touched: the theory text, the build root…" is now false.** `ce12dcf` changed the build root (row 156), and TC-032 to TC-036 changed `theory/CURRENT-POSITION.md` (git diff: 62 lines changed). **(a)**

11. **STATUS.md:3. "Left open for you: … W-021 …, register R-17" is overtaken.** REGISTER R-17 now reads "closed as moot on his statement of 2026-11-10" (row 207). The closure is the session's reading of a statement, not a ruling, and STATUS does not list it under "decided for you". **(a)**

12. **STATUS.md:3–31. Things decided alone that are missing from "decided for you".**
    - Applying TC-033 and TC-034 to the theory text. TC-034 was applied by `cee128fc`. Only TC-032, TC-035 and TC-036 have blocks.
    - Closing R-17 as moot.
    - Writing about 21 new out-of-root Lean modules (item 18).
    - The push (item 9).
    - Correcting the Gemini attribution (item 16).

    The page also still ends with the 2026-10-29 sections, which say cells change height (STATUS §1, "a cell's height may change from moment to moment"). That was withdrawn by W-090. **(a)**

13. **STATUS.md:28. The safety copy is stale.** It says the copy holds "every uncommitted file" and should be deleted "once things are committed". The tar (`obelisk-uncommitted-backup-20261110.tar.gz`) dates from 01:55 local. It predates every 62d1a55c and cee128fc edit: TC-032 to TC-036 applied to the theory text, 7 new APPROVALS rows, 55 new ledger rows, 21 new Lean modules with their axiom checks, and about 20 run folders. All of that now exists only as uncommitted files (54 modified tracked files, 170 untracked files outside `viewer-dist/`), with no backup. Deleting the tar needs his word (CLAUDE.md, "anything deleted"). Committing is also his word. Updating the line is **(a)**. Commit, backup or delete is **(b)**.

14. **research/proposals/standing-2026-11-10/WHERE-EVERYTHING-STANDS.md is out of date, yet AGENTS.md:23 and the CLAUDE.md header still call it the current state.** Line by line:
    - L3, "Nothing here was committed": it is committed in `6860954`.
    - L21, "130 rows": APPROVALS has 137.
    - L23, "Nothing is placed inside … height and direction may change": W-089 and W-090.
    - L34, "Nothing he said from 2026-11-07 to 2026-11-09 is recorded": overtaken by row 157 and `research/handoffs/gemini-thread-20261109/`.
    - L60, ConeDynamics "untracked … imported … in an uncommitted edit": committed, `ce12dcf`.
    - L97, the dossier "staged, uncommitted": committed, `1b6c335`.
    - L134, "`main` at `5b95917`, one commit ahead": `ce12dcf`, pushed.
    - L135–136, the uncommitted lists: committed.
    - L141, the ledger "nothing from Claude Code": 73 Claude Code rows.
    - §8 items 1 and 3: ConeDynamics and commit-and-push were decided on rows 155 and 156 and the push (item 9).
    - Nothing on W-085 to W-091 or TC-032 to TC-036.

    It is a dated inventory. The fix is a dated "overtaken" banner pointing to a current page. Which page counts as current is the head's to choose. **(a)**

15. **CONNECTIONS.md: rulings have overtaken it.**
    - L21, "May differ between moments", and L22, "Can change" (W-024) [his]: both withdrawn by W-090.
    - L25, "The gap | The volume of a drawn region": the drawings are archived (W-085 to W-087). The Minneapolis gap figures are "under the tent drawing".
    - L50–54 and §3 compare law and placement on cells that move, a premise W-090 removes.

    The banner is **(a)**. What the comparison means with fixed places is **(c)**.

16. **TRANSCRIPT-FINDINGS.md:18 and 30, 43.**
    - L18 says "They are not corrected here", but WHERE:104 and CONNECTIONS:60 now carry dated corrections (git diff), and REGISTER R-10 says so.
    - L30 says "that is Gemini's, and W-016 governs". W-016 is withdrawn (W-089).
    - L43 says "Item 4's question to him stands". He answered "this is a research question so lets research it" (row 160) and gave the correction in row 161.
    - §4 (L35–39) quotes six of his thread sentences that are not in the ledger: "keep claude on track", "caveats come at the end", "not the time to like merge with obelisk yet", "not overfitting", "flickering dots", "potential activation and excitement can lie dormant". Row 157 holds twelve others. The dormancy one feeds open item MERGED §5.10.

    **(a)**

17. **TOMORROW.md, NEXT-SESSION-BRIEF.md, THREAD-NOTES.md, FOLD-IN.md and COMMIT-GROUPS.md are stale and carry no banners.**
    - TOMORROW L3 and L55 say "nothing is committed", and L20–31 state the move table on the tent, sector and sweep drawings (archived). Its question 1, "What may a cell's move be?", was answered with "A." and then made moot by W-090. Question 2 was overtaken by W-085 to W-087.
    - NEXT-SESSION-BRIEF L20 says "The drawing is a parameter … all three built drawings" (archived). L24 says "Nothing is placed inside as a cell (W-016)" (withdrawn). L30 says "slides straight in" (W-090; row 206). L31 says the cylinder is "His ideas, not rulings" (W-088 made it a ruling). L49 and L55–56 say "ask, one question" (row 161). NEXT-SESSION-BRIEF and THREAD-NOTES are untracked, while their neighbours are committed.
    - THREAD-NOTES L26–31 still read "In Lean as of 2026-11-10 … Nothing" for stale factspace, persuasion and noise. `StaleFactspace`, `PersuasionCoupling` and `SignalNoise` now exist.
    - FOLD-IN L9 says "all untracked": committed in `63f6847`.
    - COMMIT-GROUPS L3 says "Nothing here has been committed … `main` is `5b95917`".

    **(a)**

18. **LEAN-MODEL-SUMMARY.md.**
    - L3 says "Nothing is committed" (true). But its items 1, 2, 3 and 5 rest on the cylinder, the slide and drawn volumes. Those are archived or moot (W-086, W-090, row 206), and the page does not say so.
    - The "What waits on you" list starts at item 3. Items 1 and 2 are missing.
    - Item 3 (the cylinder) was ruled by W-088 and then questioned by row 195.
    - Item 7 ("whether the three pages … should be corrected") is done for two of the three (item 16).
    - L38, "None of the six modules is in … the build root": the count of out-of-root modules is now 25. That is 21 untracked (ConeField, ContentLink, CylinderModel, DepartureMeasures, Expressionspace, FactSaturation, FixedCells, GatedSlide, InsideInfluence, InsideToOutside, InteriorDynamics, OutsideComplexity, PersuasionCoupling, PixelNodes, RightAngleLaw, SignalNoise, SlideLaw, StaleFactspace, TwoPartState, VersionCandidates, VersionReadings2) plus 4 committed (WedgeLorentz, LevelMotionFacts, CandidateLawFacts, MoveKinds).

    **(a)**

19. **records/runs/20261110-reconciliation/REGISTER.md:35–37 and 31–33.**
    - "Settled: None yet." But R-17 is "closed as moot", R-13 is "ruled; applied as TC-035", R-10 is "corrected", and R-15 is "settled for the text by TC-036". All four still sit in the open table.
    - "Items from the cylinder-talk session (to merge): Pending its verified list." That list exists: `SEAMS-VERIFIED.md` (15:37 local), in the notes folder outside the repository. R-13 is in fact that session's seam 1. No S-items were ever merged.
    - R-11 says "16 out-of-root modules". There are now 25.
    - R-12 cites TC-034:62's "held" Lean comments. Those have since been changed (Geometry.lean no longer cites W-016), and R-12 says so, but the item stays open.

    **(a)**

20. **REGISTER.md:5 (routing rule) versus rows 161 and 199.** The register says "Conflicts go to Will one at a time" and marks R-5 and R-8 "open, to put to Will". Row 161 ("I TOLD YOU I DO NOT HAVE ANSWERS YET WE NEED TO RESEARCH AND DELIBERATE") and row 199 ("apparently i'm the one that needs to reconcile everything in my head even though you have the whole repo in front of you") say reconciling is the session's job. Rewording the routing is **(a)**. R-5 and R-8 stay **(b)**: whether cells must lie inside the cylinder is in W-088's wording, and the build root is his.

21. **REGISTER R-4/R-5, CURRENT-POSITION.md:69 and APPROVALS W-088 versus ledger row 195.** The theory text now carries W-088's cylinder as an invariant. His later typed statement is "there is no cylinder. there is only the law…". MERGED §5.5 shows the two coincide for points on or outside the cone (`RightAngleLaw.law_iff_cylinder`, which I did not rebuild). His 00:32 question in cylinder-talk, "the cylinder is no longer a rule in itself is it?", is unrecorded (item 7). Whether W-088's wording changes is **(b)**.

22. **records/runs/20261110-inventory/MERGED.md:13 and 56.**
    - L13 says the angle test is "draft TC-036, not applied". TC-036 has `status: applied` (row 204, the click "Yes, apply it"; STATUS:3).
    - L56, item 9 ("Bookkeeping: correct the attribution") is done: WHERE:104 and CONNECTIONS:60 are corrected, and REGISTER R-10 says so.
    - MERGED has no review file. Only `right-angle-review.md` exists, and it covers one section.

    **(a)**

23. **TC-032, TC-033 and TC-035 contradict themselves.** The frontmatter says `status: applied`, and the body has an "Applied 2026-11-10" section. But line 12 of each still reads "Draft … Nothing applied, nothing committed. When applied, this file becomes …". The run-folder `SUPERSEDED-ADDITIONS.md` files (archive-envelope, fixed-cells and angle-test-out, line 3 of each) say "Not applied", although `theory/history/CURRENT-POSITION-superseded.md` carries TC-032, TC-035 and TC-036 text (21 mentions). **(a)**

24. **Run folders with missing pieces.**
    - `20261110-angle-test-out`: no `brief.md` and no `RESULTS.md`. It has CARRIERS-RESULTS, LEAN-NOTES-RESULTS and reviews.
    - `20261110-fixed-cells`: no `RESULTS.md` (it has lean-RESULTS).
    - `20261110-dynamics-activation-placement`: INVENTORY and brief only, no review.
    - `20261110-reconciliation`: no brief and no review, for either REGISTER or LEAN-SIDE.
    - `20261110-inventory/MERGED.md`: no review.
    - `20261111-interior-dynamics`, `-pixel-nodes`, `-two-part-state`: no `brief.md`, although their RESULTS cite "the brief says so".
    - `20261111-session-accounting`: LEDGER-part2 is missing (part1 and part3 exist). This is presumably still in progress here.

    Every folder dated 20261110 or 20261111 is untracked except `20261110-fold-in`. **(a)**

25. **Reviews written of uncommitted work.** Every starscream review in the 20261110/11 folders reviewed an untracked working tree. For example, `20261111-interior-dynamics/review.md`:4 says "The standing rule to review only committed versions could not be met". The reviews say so honestly. But no commit pins what was reviewed, and several later edits ("applied by the lead") came after the review. **(b)**: only a commit can fix it, and committing is his word.

26. **The side-session notes folder is outside the repository and no repository file names its path.** It is `~/Library/Application Support/Claude/side-session-notes/local_3c5da124-…/`. It holds SESSION-ACCOUNTING.md, SEAMS-A/-B/-VERIFIED.md, CELL-CONES-FIVE-LENSES.md, CONE-INSIDE-AND-SURFACE-ACCOUNTING.md, SEAM-PASS-INPUTS.md and `cone-casts-3d.html`, the 3D viewer he asked for. REGISTER:5 and 7 cite "its notes folder" and file names without a path. Only `raw-part*.jsonl` in this folder mentions it. Its own summary (SESSION-ACCOUNTING.md lines 273–290) agrees with the ledger on the three rulings. Copying it into the repository is outside the project's boundary for Claude-app data and is the head's call to propose. Recording the path is **(a)**. Importing the notes is **(b)**.

27. **AGENTS.md:23, 24 and 27 ("State on 2026-11-10").**
    - L23 names WHERE as the current map (item 14).
    - L24 says "`theory/APPROVALS.jsonl` stops at 2026-10-30". It now runs to W-091 (2026-11-10).
    - L27 says the history "covers arkenOS sessions through 2026-11-06 plus seven rows added on 2026-11-10. Claude Code, Letta and Cursor sessions are not in it." There are 73 rows from Claude Code sessions (`346801cb`, `62d1a55c`, `cee128fc`).
    - L25 cites "The theory itself does not say how cells move" as current text. Check whether TC-035 kept it: STATUS:10 lists line 275 as kept and the register lists it as open.

    AGENTS.md is a rules file. CLAUDE.md says it governs where the two conflict, and its "State" section is a state report, not a rule. Which of the two needs his word is unclear. Reported, not resolved. **(b)** to change it.

28. **CURRENT.md:5 and `research/operating-state.json`.** "Owner: claude-code-head-346801cb". The `346801cb` transcript last changed at 08:44 local. All later work, including TC-032 to TC-036, is by `62d1a55c` and `cee128fc`. Row 159 records that Will did not say whether `62d1a55c` holds the lead. CURRENT.md lists no direction from 2026-11-10 after the head's three, though the ledger has dozens (for example the inclusion bar, row 208; "research, don't ask", row 161). Regenerating it is **(a)**. Who the lead is, is **(b)**.

29. **CLAUDE.md: header, body and lead.** The 2026-11-10 header names `346801cb` as head and says the current state is WHERE-EVERYTHING-STANDS.md (stale, item 14). The body's "Checks" section still says `python -m pytest package/tests`. The header flags this, and AGENTS.md:58 says pytest fails and the command is `make check`. The lead is ambiguous: CLAUDE.md, CURRENT.md and the direction register say `346801cb`, but the active line of work is run by `62d1a55c`, which "answers only to him" (row 159). Only Will can edit CLAUDE.md and name the lead. **(b)**

30. **The tracker rule in CLAUDE.md versus this line of work.** CLAUDE.md's "Tracker protocol" is binding: every deliverable gets an issue, and every review names a commit. The SessionStart hook still says `eval/cone-dynamics` and `preserve/gitlab-scaffold` "must map to an open issue". Every 20261110/11 brief and result says "Will's rules for this line of work do not use the tracker". I found no typed word of his saying so. I searched the user text of all six Claude Code transcripts and the 2026-11-09 handoff for "tracker" and found nothing. The rule restatement in row 159 omits the tracker without exempting this work from it. The exemption is an inference from silence. Reported, not resolved. **(b)**

31. **Git state, for the record.** `main` = `neworigin/main` = `ce12dcf`. 54 tracked files are modified (+1,602 / −317). 181 untracked files: 170 outside the old `viewer-dist/`, including 21 Lean modules and 21 axiom checks, TC-032 to TC-036, 4 standing pages, 20 run folders and `research/handoffs/gemini-thread-20261109/`. Branches not merged into `main`: `eval/cone-dynamics` and `preserve/gitlab-scaffold`. WHERE:138 lists five "branches with no accounting"; `fold/`, `reconcile/`, `claude/suite-runnable-20261107` and `recovery/…` are merged ancestors, so WHERE overcounts. Row 157's handoff source (`gemini-thread-20261109/`) is untracked, while the ledger that cites it is a tracked file. Updating the counts is **(a)**. What gets committed, and the two branches, are **(b)**.

32. **The research tensions the records now carry.** These are not record errors, so they are not counted twice above.
    - L3 as the approved "signed change over a window" against "measured at a single moment" (row 168) and "a reading, no moment" (row 183). Register R-1 to R-3 hold this.
    - CP's height axis against his 00:59 question.
    - Every motion result against fixed places (MERGED §4).
    - ConeDynamics in the build root while its motion leaves the space (R-8).

    **(c)**

## Counts

- (a) bookkeeping the head can fix: 22 (items 1, 2, 3, 4, 5, 6, 7, 8, 10, 11, 12, 14, 15, 16, 17, 18, 19, 20, 22, 23, 24, 31). Each item is counted once, by its main class. Items 9, 13 and 26 also have a part the head can record, but they are counted under (b).
- (b) needs Will's word: 9 (items 9, 13, 21, 25, 26, 27, 28, 29, 30).
- (c) research: 1 (item 32; item 7's question about height also feeds it).

Total: 32 items.

## Not checked

- I did not rebuild Lean or run `make check`. The claims about `RightAngleLaw` and the module counts come from the files, not from a build.
- I did not reread the theory text sentence by sentence against the TCs.
- I did not open the tracker.
- I did not read the `.arkenos/` records, the Letta or Cursor records, or the MacBook logs.
- I did not read LEAN-SIDE.md, A/B/C-lean.md or the readers/ reports in full.
- I did not verify the ledger rows before 138.
- I did not inspect the content of the uncommitted Lean edits to existing modules.

STATUS: survey complete, 32 items (a 22, b 9, c 1); every 2026-11-10/11 ledger quote and every W-085 to W-091 verbatim checked word for word against the transcripts and found; unrecorded: the 14:31Z push, about 12 cylinder-talk turns, and 6 Gemini-thread sentences. `/Users/will/Developer/obelisk/records/runs/20261111-session-accounting/SURVEY-records.md`
