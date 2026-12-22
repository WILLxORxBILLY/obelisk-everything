# Review: close the real-text line and cut the queue (tracker #97)

Reviewer: starscream. Date: 2026-10-29. Reviewed version: commit `810645e` on `claude/obelisk-head-2-a53011` (brief.md, LESSON.md, QUEUE-CUT.md, pictures/, the W-049 row). The sha256 sums of brief.md, LESSON.md and QUEUE-CUT.md at 810645e equal the ones I recorded on the uncommitted files. `main` is `13afad7`.

First pass: a hold, because the inputs were not committed. That is cleared by 810645e, and this review replaces it.

## Verdict: pass with changes (3 major, 7 medium, 12 minor)

The lesson's main conclusion holds on the records. The failure goes to the instrument first, and the instrument was never qualified to carry the test. That is shown by the ladder (PROGRAM-DESIGN §5.1: a hypothesis may be tested only with an instrument at rung 4, and neither reader reached it) and by the reader plan's own precision page (§13, committed 2026-10-26 at 272451e, two days before any essay was read). Nothing in the records reaches the core. No decision in QUEUE-CUT.md adopts a claim, selects a drawing, spends, runs the register builder or puts an experiment protocol in force.

Three statements are wrong, though:

- one item marked [done] is not done;
- one Will item is credited to the wrong W- row and then left out of the table;
- the lesson's reopening condition rewrites Will's precision bar, and its logic runs backwards.

Several pieces of routing evidence are mis-cited, or say more than their record does. All the fixes are text edits to LESSON.md and QUEUE-CUT.md. None needs a rerun.

## What I did

- Read CLAUDE.md, brief.md, LESSON.md, QUEUE-CUT.md, the OODA memo, and every record the brief names. Also read the reader protocol §2, §3 and §13, the first-real-check PROTOCOL.md (§2.5 (a), W-040/W-042/W-043 notes, line 990), batch 11, the register reconciliation (#60) and TC-024.
- Checked every number and quotation in LESSON.md against its record (results below).
- Checked every [done] item against `git log main` and `git show main:` (results below).
- Matched each queue row's plain words to the batch report it came from: batches 1-10, plus batch 11 for item 42.
- Picture:
  - Regenerated both files from the scripts at 810645e. The PNG and the SVG reproduce byte for byte. The documented command fails without an installed `obelisk` distribution; I put a stub metadata folder in my scratchpad.
  - Wrote an independent 2D membership test from the regions.py docstring (tent and sweep as "some μ with (1−h_q) − μ(1−h_p) ≥ |x_q − μ x_p|", with μ capped at h_q/h_p for the tent; sector as within p's distance from A and inside the fan). It agrees with `obelisk.regions.member` at all 7,200 grid points for each of the three drawings.
  - Computed the three gaps for the picture's two cells with `all_drawings`, to see whether blue area in the cut ranks the drawings the same way the 3D gap does.

## Findings, ranked

### Major

**M1. QUEUE-CUT item 20 is marked [done], but the work was not done.** The line reads: `| 20 | Six old claim-map entries need register rows (#60) | **[done]** TC-024, six tc_applied fields; merged in merge 1. |`

These are two different sixes:

- **What item 20 asks for.** Batch 2's item 20 is the six claim-map ids that have no register row: `cells`, `cell-rules`, `week-facts`, `heredity`, `never-raises-instances`, `cell-admissibility` (register-reconciliation RECONCILIATION.md rows 49-54 and line 102; RESULTS.md line 50, "they need register rows ... the register owner's call and not Will's").
- **What TC-024 did.** It added one `tc_applied` note to each of six *approved* rows whose carrier lines TC-020 had amended: CL-029, CL-044, CL-045, CL-104, CL-179, CL-203.
- **What main shows.** On main `13afad7` no row of `theory/CLAIMS.jsonl` carries any of the six ids, in `claim_map` or anywhere else (checked).

*Correction:* mark item 20 **[head's judgement]**, not [done]. Either add the six unapproved rows by hand (the reconciliation says this is the head's call, involves no approval, and is not the builder), or leave them for a rebuild, noted beside item 24.

**M2. Item 38 is credited to the wrong W- row and then left out of the table.** QUEUE-CUT line 3 says "36-38 by W-042 to W-044". That is wrong for 38:

- W-044 answers the reader route and model ("accept the boilerplate. use a cheap model ..."). That question was never numbered in the queue.
- W-042's binding says: "Queue item 38 (which variance a paragraph read several times uses) remains open."
- The first-real-check PROTOCOL.md line 990 says: "Queue item 38 ... is Will's; §2.5 (d) is the head's provisional answer, and under the adopted error it changes nothing that governs."

Item 38 then appears in no row of the table, so an open item of Will's drops out without a mark.

*Correction:* change line 3 to "36 by W-042, 37 by W-043 (W-044 answered the unnumbered route question)". Add a row for 38: **[retired with the line]**. It is moot for the governing rule B (direction-check RESULTS §15: rule B "needs no such reading"); the beside-lines used the pooled variance on the head's provisional §2.5 (d).

**M3. The reopening condition rewrites Will's precision bar, and its logic is reversed.** LESSON §3 item 3 says:

> "a precision in cone-height units at or below what the synthetic loop (#98, #99) says the test needs (if the loop finds the drawings agree at a tenth, the bar drops to a tenth and the question changes)"

Two problems:

- **It overrides W-032.** The bar for the real-motion test is Will's: W-032, "Ok", to "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row". The lesson never cites W-032, and makes the bar move on a loop result without his word.
- **The parenthesis runs backwards.** If the drawings *agree* on everything at a tenth, then no test at a tenth can tell them apart. The bar cannot "drop to a tenth" on that finding. It can only drop if the loop finds an observable on which they *differ* at a tenth.

*Correction:*

- Cite W-032 as the bar in force.
- Reword to: "if the loop finds an observable on which the drawings differ at a coarser blur, that is put to Will as a possible change to his bar (W-032); if they agree on everything at a tenth, no test at that precision can decide the drawing, and the question becomes whether the choice is a convention (Q1)".
- Add W-032 to §2 fact 1. It is the strongest evidence there: Will's own bar was a hundredth, and the reader gives a tenth at best.

### Medium

**m1. LESSON §2 fact 2 contradicts the record and fact 3.** It says "no test-retest, no cross-family agreement was ever measured". Test-retest was measured on the first reader: the jitter sample of 50 paragraphs × 5 re-reads gave a pooled re-read sd of 0.061 h for height and 0.358 steps for departure (direction-check RESULTS §15, "Reader wobble"). Fact 3 itself rests on "the reader's re-reads wobble".

*Correction:* "re-read scatter was measured on one reader (0.061 of the cone's height), but no reliability floor was declared or passed (§5.4 items 6-7); cross-family agreement was never measured; the one attempt at a second reader of a different size failed the known-answers quiz".

**m2. LESSON §2 fact 4 cites the wrong section and uses an observation its record says not to use.** "6-9 vs 1-7" is second-reader RESULTS **§8.5**, not §8.4. §8.5 says of it: "An observation on anchors only ... Nothing here says how R2 would place essays ... It is neither scored nor used anywhere." The inference drawn from it also misses its target. The direction check is a sign test within one reader, so a level offset between two readers does not bear on its "higher on the cone".

*Correction:* drop fact 4, or restate it as an anchor-only observation that is not evidence about essay placements. The instrument routing stands on facts 1-3.

**m3. The mapping paragraph lists conventions the verdict does not depend on, leaves out one the record names, and cites a section that does not exist.**

- **The citation.** "direction-check RESULTS §5, 'What this establishes, and what it does not'" does not exist. That heading is corpus-count RESULTS §5; direction-check §5 is "Steps 1b-4, built, not run".
- **Conventions listed that the verdict does not depend on.** By the check's own protocol, its verdict depends on none of the conversion, the look-counting rule or "five looks" beyond a monotone map (W-043 binding; PROTOCOL §2.5 (a)). It uses no clock, so item 39 (days to the rule's time) does not bear on it. Every essay is a look, so items 34/35 bear only through the beside readings. The conversion bears only through the error bands, which are computed on the reader's own scale.
- **The convention left out.** The one the record itself names is the subject as the editors' clause links define it (§15: "the editors' links also catch passing mentions, so one 'subject' is really several").

*Correction:* cite §15. The beside table shows rule B with reading C UNDECIDED, rule A with reading B UNDECIDED, and "The check cannot say why the essays moved". List what actually bears on the verdict: one paragraph per cell (reader PROTOCOL **§3**, not §7), the subject defined by clause links, the essay's error rule (W-042), the look readings, and error bands on the reader's scale. Item 39 moves to "returns with any real-text domain", where QUEUE-CUT already puts it.

**m4. Routing: two of the "not this level" steps need evidence or a better reason.**

- **Not the open choice.** "drawing-free by design" is stated with no source. The evidence exists: PROTOCOL's W-040 note says "our rule moves a lone stand only inward and downward (#58 A.1, 'all three drawings', from the equations), so the direction check is the same under those three". The same note adds that what the fin requires of the signs "is unknown until it is defined". Cite both.
- **Not an auxiliary.** "A test-world law read against real essays through an unqualified reader does not implicate itself" is an assertion. The design's rule is that the *first* implicated level gets the lesson. So the dynamic, as a description of real writers, is neither cleared nor implicated: it was not tested, because the instrument could not carry the test (§5.1).
- *Correction:* say exactly that, rather than "does not implicate itself". Also, the W-030 quotation is cut short. The record reads "for driving test worlds **and experiments**".

**m5. Adversarial reading: four items carry [retired with the line] although their own notes say they serve more than the line.** The mark is defined as "the item served only the real-text line".

- **Item 9** retires all eight questions of the real-motion SCOPE §7. Question 7 is not about the line: "If the test favours one drawing under all of the choices above, should that be recorded as the drawing chosen, or as the drawing favoured on this evidence, with the choice still yours?" It governs any test that favours a drawing, including MEMO step 4's computable-mapping domain, and it bears on how #98 is reported. It belongs with Q1.
- **Items 26 and 28** (the disagreement warning and the settler count, #74/#76) and **item 41** (no shared pace assumed) say "kept for any future motion test" or "the principle stands". By the mark's own definition they are design principles to keep, not retirements.

*Correction:* split question 7 out of item 9 and fold it into Q1. Re-mark 26, 28 and 41 as **[head's judgement]**: kept as principles for any motion test, nothing scheduled.

**m6. Item 9 calls the blur question answered.** It says "The first question was answered on the way: the blur is a tenth at best (LESSON §2)". The blur was argued, not measured: it was never measured against known placements. LESSON §4 says so itself ("rests on reader PROTOCOL §13 and the pairwise-reader simulation, not on a measurement"). What was measured is the re-read scatter, 0.061 h.

*Correction:* "argued from the reader's ordinal steps (reader PROTOCOL §13), not measured; the re-read scatter of one reader was 0.061 of the cone's height (direction-check RESULTS §15)".

**m7. The Q1 picture: the shapes are right, but the presentation is not ready for Will.**

- **Fidelity: pass.** The three panels are exactly the package's membership regions in the cut y = 0, K ∪ W(p₁) ∪ W(p₂). The files reproduce byte for byte. My independent formulation agrees at every grid point. All three regions lie in the slab 0 ≤ h ≤ 1, so cropping at z ∈ [0, 1] hides nothing. Both cells are outside the cone and below A. In the PNG the order is tent, sector, sweep from left to right.
- **"Blue is the gap": faithful for ordering.** The gaps are sweep 0.233 > tent 0.129 > sector 0.061. The blue areas in the cut rank the same way: 0.477 > 0.315 > 0.211. The ratios differ (3.9 for volume against 2.3 for the cut, sweep over sector), so "the gap" is the room counted all the way round, not the blue area.
- **"None of the three is chosen": faithful.**
- **Changes needed:**
  - (a) **Not to scale.** Height is stretched about 2.0× in the SVG (250 px per unit up, about 124 across) and about 2.3× in the PNG (240 against about 106). The 45° cone shows at about 64-66°. Draw it 1:1, or say it is stretched.
  - (b) **Labels break the plain-words rule.** "the sector" and "the sweep" are package names that never appear in Will's words; "tent" does (W-031). Use plain descriptions, such as "out to the cell's own distance from the top point" and "hanging down to the floor", or the theory text's names that Will answered "The four" to.
  - (c) **The fourth drawing is not mentioned.** The caption says "three ways" but not that a fourth drawing (the thin standing one) is in play and unbuilt. The head's own item 30 decision requires saying so "beside any result that compares the three built drawings".
  - (d) **The two files are laid out differently.** The PNG carries no labels or caption. The SVG stacks the panels top to bottom, not left to right. Whichever file goes to Will must carry the labels and the caption.

### Minor

1. **LESSON §1:** "the rule's ceiling for 'the other way' was 13". 13 is the *smallest* count that calls "the other way" (direction-check RESULTS header: "13 is the smallest count that clears the bar"). "Ceiling" comes from second-reader §9, which has the same slip. Use "bar".
2. **LESSON §2 fact 1:** "a lone cell's path tells the three built drawings apart with about 2% error". 1.910% and 47.979% are the *timed* one-window arm (ident-v5 report.md headline, "clock n=1"). Path alone (the route arm) is 19.7% and 60.0%. Say "timed motion", and add "in the declared synthetic system, under the test-world law" (W-031's scope wording). The numbers themselves match report.md and handover line 26.
3. **LESSON §2:** "CURRENT-POSITION §'Open work'". No such section exists. The text is §12, "What this edition leaves open", and LESSON's sentence paraphrases it rather than quoting it.
4. **LESSON §2 fact 3:** cite Will's words where they are recorded: design/PROGRAM-DESIGN.md line 53, message 1557105617796079688, not "quoted in the OODA memo". Note that the literal double negative ("would never not have two different results") is read as "same result".
5. **LESSON §2, "The supply wall":** add "at clause level". The section-level reading reaches ten only if long runs are shortened (eight if not), and the frozen rule set it aside (corpus-count RESULTS §1, §6). The quoted counts (four; seven if shortened; all Hamilton or Madison; no opponent with four) match.
6. **LESSON §2, "Not the record":** true, but listing the record-level faults the direction check had and fixed would strengthen it. None changed a verdict line:
   - the mistyped A2.3 pin;
   - the format-gate crash;
   - the draw files' wrong NOT_FROZEN banner [F4];
   - verdict.py edited during the reads;
   - [F7], the silent averaging of an unplanned read.
7. **LESSON §3 item 5:** "a frozen runner that compares scripts to the first in-force commit needs a new amendment version for any change". The record (second-reader §8.6) says `runloop.fresh_reasons` refuses any word while `gate_log.jsonl` is not empty, so a version 2 needs a script change and therefore a new amendment. Quote that.
8. **LESSON header:** "authority: W-049". W-049's binding is the head's text, and it states the routing conclusion before this lesson was written. Add one line: W-049 closes the line; it does not approve this routing, which is the head's reading. Also, "Ok. Go." answered the whole pick, not only "§3 step 1".
9. **QUEUE-CUT item 7:**
   - #39 re-pinned *both* the flow and identifiability protocols to version 5 (ident-v5 RESULTS line 27, "for both protocols"). The row names only the identifiability protocol.
   - "The earlier results count" was Will's open question by name (ident-v5 RESULTS line 15). W-049 lets the head take it. Word it as "count as evidence in the declared synthetic system; nothing adopted".
10. **QUEUE-CUT item 16:** "The declaration stays in the reader plan's text". It does not: the reader plan says "Operativity is not assessed and not needed (no reading is produced)" (§2). Batch 2's pick was never written in. Say "the batch-2 pick stays on record in head-batch-2 REPORT item 16".
11. **QUEUE-CUT items 6 and 23** are [done] and on main:
    - item 6: #35 at 1ea4291 to ef17e3c;
    - item 23: `Obelisk/Attraction.lean` at 2686827, present in `main:`.

    Both were the head's picks, carried out before Will's ok (MORNING §3; #35's recheck lists "Will's ok" as open). Mark them "[done; head's judgement]". Item 12 is correctly [done] (W-040; TC-025 on main).
12. **QUEUE-CUT line 3:**
    - Items 43 and 44 are numbered in no record. Batch 11 numbers only 42, and W-046/W-047 do not use numbers. Say "the two gate questions after item 42, numbered 43 and 44 here".
    - The MORNING note names the batch reports only up to item 41. Item 42 is in head-batch-11.
    - Cite W-041's "queue items 6-41 remain Will's", and say that W-049, the later word, hands the belt-level ones to the head.

## Check-by-check summary

1. **Numbers and quotations in LESSON.md:**
   - **Match their records:** the direction check (60 / 19 / 13 / 6, 921 calls, no money, Federalist 69 the start of 4 of 13, mostly Hamilton, 13 of 19 near a coin toss with p 0.084); the second reader (one anchor of 12, const-p025 expected 0 scored 2, 14 of 1,078, W-045 to W-047 verbatim); the corpus count; the reader protocol §13 quotation (verbatim, written 2026-10-26); the identifiability figures; W-030, W-031 and W-042 to W-044 verbatim.
   - **Wrong or overstated:** minor 1, minor 2, m1, m2, m3.
2. **Routing:** instrument first is right and evidenced. Mapping second is right once the list is corrected (m3). Nothing goes higher: open choice needs its citation, and auxiliary is untested rather than cleared (m4). The record level is cleared with evidence (minor 6).
3. **Will-only actions:** none found.
   - Nothing is adopted, selected, spent, built or put in force.
   - Item 33's "in force" is an agent conduct rule. It is stricter than before, sits within the lead's authority over `.claude/agents/`, and is not an experiment protocol.
   - Item 7 *declines* to put version 5 in force.
   - Every decision is marked and reversible by Will's word, apart from the missing item 38 row (M2) and the four wrong marks (m5). M3 is a lesson text that would move a Will ruling, not a queue decision.
4. **[done] items and W- rows:** items 6, 12 and 23 are on main. Item 20 is not done (M1). Items 1-5, 11, 36, 37 and 42 match their rows. Item 38 does not (M2). Items 43 and 44 match W-046 and W-047, but nothing numbers them (minor 12).
5. **Plain-words summaries against the batch reports:** all match in substance. Item 7 narrows to one protocol (minor 9).
6. **Adversarial reading:** m5. Question 7 of item 9, and items 26, 28 and 41, are not specific to the real-text line.

## Not checked

- **The tracker.** No ArtifactData access in this session, so I could not confirm the tracker text: that #97 names this folder, #3/#4/#5/#12's state, or "#9 D4/D5" as tracker issue numbers. D4/D5 "Unsure" themselves match TC-020 lines 47-48.
- **The head's programme-check count** (LESSON §2, "belt changes many"). It is flagged there as not an audit.
- **"every such brief since #84"** (item 33). Only skyfire.md was checked; it carries the rule.
- **The briefs for #98 and #100** in the same commit, beyond reading the #98 brief for the adversarial check. They get their own reviews.
- **Package tests and Lean.** The commit changes no code and no Lean, so neither was rerun.
- **Q2-Q4 wording** as it will be put to Will. One note for when Q4 is asked: the 2026-10-22 record says computing L2 from cells would reverse three earlier rulings of Will's (what-occupies RECORD-PROPOSAL line 89). The question should say so in plain words.

tracker #97

## Recheck at d9c28de (2026-10-29)

Scope: what changed between 810645e and d9c28de in LESSON.md, QUEUE-CUT.md and pictures/. The #100 files in the same commit were not checked here.

### Verdict: pass with changes (2 minor, both introduced by the corrections; no further recheck needed)

All 22 findings are closed. The two small slips below are wording against records already cited. The owner can apply them without coming back to me.

### Closed

- **M1.** Item 20 is now **[head's judgement]**: not done, and left for a rebuild. The ids are named and the confusion with TC-024 is stated. The reason for not adding the rows by hand is recorded, and it is a judgement within the head's call.
- **M2.**
  - Line 3 now credits each item to its own row: 36 to W-042, 37 to W-043, and W-044 to the unnumbered route question.
  - Item 38 has its own row, with its moot status and its sources.
  - W-041's "items 6-41 remain Will's" is quoted, and W-049 is named as the later word that supersedes it.
- **M3.** The reopening condition now names W-032 as the bar in force, says the loop does not move it, and has the logic the right way round. W-032 (2026-10-26, "Ok") was checked against `theory/APPROVALS.jsonl`.
- **m1 to m6.** All applied as asked:
  - the re-read scatter, 0.061 and 0.358, is named;
  - the anchor heights are an observation, cited at §8.5;
  - the mapping list is as the record gives it, with the clause links as the subject and the conventions the verdict does not depend on listed apart;
  - the open-choice step cites the protocol's W-040 note;
  - the auxiliary step reads "neither cleared nor implicated";
  - W-030 is quoted whole;
  - item 9's question 7 goes to Q1;
  - items 26, 28 and 41 are re-marked;
  - item 9 now says "argued, not measured".
- **m7 (picture).**
  - Both files regenerate byte for byte from the d9c28de scripts, using a stub `obelisk` metadata folder as before.
  - Both are 1:1: 220 px per unit each way in the SVG and 120 in the PNG. The cone now shows at 45°.
  - No region reaches the narrower crop. I tested |x| = 1.5 at 201 heights for each drawing: no point is inside.
  - The membership code is unchanged. My earlier independent check covered the wider range, x from −1.7 to 1.7.
  - The labels are the names on TC-025 line 33: "the tent", "the own-distance drawing", "the slid cone". The caption now says the gap is the room counted all the way round, not the blue area, and names the unbuilt fourth drawing ("A fourth drawing, the thin standing blade, is in play but not built. None of the four is chosen.").
  - The PNG stays an unlabelled companion, with its panel order stated in both scripts' docstrings. That is acceptable provided the SVG is the file shown to Will.
- **Minor 1 to 12.** All applied. Q4's added quotations match what-occupies RECORD-PROPOSAL line 89. Item 7 names both protocols. Items 6 and 23 now read "[done; head's judgement]" with their commits.

### Not closed (new, minor)

1. **LESSON §2, "Not the record".** The line reads: "The record-level faults the direction check did have were each found and fixed before the verdict ...". Not all were found before the verdict:
   - [F4] (the banner) and [F7] (the silent averaging, shown on a scratch copy; the real log never had it) were found in the review *after* the verdict, at 50f4a9c. Their errata came at 9655f70.
   - "verdict.py edited during the reads" was not a fix. It was the fault: a text-only edit, made before any key was joined.

   *Correction:* "... were found and fixed before the verdict (the A2.3 pin, the format gate's crash) or in its review afterwards ([F4], [F7]); the text-only edit to verdict.py during the reads came before any key was joined; none changed a verdict line (direction-check RESULTS §12-§15)".
2. **LESSON §2, the mapping paragraph.** It says: "the verdict under the governing rule stands, the beside readings come out undecided". Of the five beside lines, three are UNDECIDED (rule B reading C; rule A readings B and C), two are AGAINST (rule B reading B; rule A reading A), and the keyword subset is NO COUNT (direction-check RESULTS §15, the table).

   *Correction:* "some beside readings come out undecided (rule B with reading C; rule A with readings B and C), others agree with it".

Trivial, no action needed: LESSON §2 fact 1 says "one timed look". The identifiability arm "clock n=1" is one timed *window* (reader PROTOCOL §13: "from one window"), which takes two looks.

### Not rechecked

The tracker. The #100 files (ADVICE.md, SOURCES.md, requests.log). Everything unchanged since 810645e.

tracker #97
