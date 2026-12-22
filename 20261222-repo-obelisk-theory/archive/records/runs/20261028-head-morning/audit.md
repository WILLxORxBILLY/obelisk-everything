# Audit: the head's unattended night, batches 7-9 and the morning note (tracker #90)

```text
tracker:  #90
auditor:  starscream (independent of the owner; the owner of what is audited is the head, "Obelisk head 2")
audited:  branch claude/obelisk-head-2-a53011 at 8f329c1 ("Head batch 10 plan"); the explorer branch
          claude/3d-explorer-33b46c at bec441a; git log 99a201d..8f329c1 (71 commits)
scope:    batch 7/8/9 PLAN.md and REPORT.md; 20261028-head-morning/MORNING.md; the two night addenda of
          20261027-head-consolidated/MEMO.md; W-036..W-040 in theory/APPROVALS.jsonl and the QUESTIONS.md notes;
          the CLAUDE.md lead paragraph (99a201d); the run folders of #78-#88 (RESULTS.md, review.md, Recheck sections)
tracker:  the live tracker was NOT read (no ArtifactData access); tracker notes are audited only as quoted in the
          batch reports and commit messages
probes:   /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev90/: pytest88-rerun.txt, rule86-rerun.txt, lean-reachinsweep.txt (see "Reproduced")
```

## Verdict

**Pass with changes (17 findings: 1 high, 7 medium, 9 low).** The night's work is honestly bounded in the
main: nothing reached `main`, nothing was spent, no reader was called, nothing was put in force, every review
I traced was applied, and the night's own records (RESULTS.md files, reviews and rechecks) mostly carry their
qualifications. The problems are in what the head wrote *to Will* on top of them. (1) The morning note says
the explorer's reviewer saw what the reviewer explicitly did not. The reviewer's required check of the published
page was never done, there is no recheck, and the explorer still sits on the merge list as reviewed. (2) "One
fast-forward lands it all" is wrong on its face. (3) The new convention point from #87 (how days become the
rule's time) gets contradictory labels across the batch-9 report, the memo addendum and #87's own pick.
The memo states its consequence for Madison's run backwards. (4) Several of the reviewers' qualifications that
were required in the records' lines for Will were dropped from the queue items and the morning note. (5) The
morning note's list of the head's own decisions is incomplete, and its claim that every such decision carries
the bracket mark in the records does not hold. None of this needs a rerun. It is wording, a corrected merge
statement, and the explorer confirmation the review already asked for. Fix these before Will acts on MORNING.md §2
item 1 ("say 'merge'").

## Findings, by severity

### H1 (high). The explorer's verification is overstated to Will, and #79 is listed as reviewed without its required confirmation or a recheck

- **Where.** MORNING.md §1, "Your 3D explorer is ready" paragraph. Batch 7 REPORT §1 (#79) and §3. MORNING §2 item 1.
- **Evidence.**
  - MORNING §1 says: "all checked against the Python package on load. I did not view the rendered page
    myself ...; its headless checks and its reviewer did."
  - The reviewer did not see the page. The explorer review (`git show bec441a:records/runs/20261028-3d-explorer/review.md`)
    says line 7: "artifact: ... (NOT opened by the reviewer; see 'not checked')". Lines 170-172: "I did not open
    https://claude.ai/artifact/Qroke6o7ePhmCcGd2FZPJ3; that the published page equals `explorer.html`, that the
    grid fetch works, rendering, themes, phone width, and the in-page quick check are unverified by me".
  - The required confirmation was never done. Review F2 (moderate) required "confirm in the published artifact
    that the grid loads (the owner or the head opens it ...)". Its probe shows 4 population checks FAIL when the
    grid is missing. RESULTS §5 says the owner could not read the published frame either, and leaves the
    confirmation "to be confirmed by the head or Will". The head did not open it (MORNING §1, batch 7 §4).
    So nobody has confirmed the on-load check under claude.ai.
  - There is no Recheck section in the #79 review, unlike every other night issue.
  - Batch 7 §1 says "the reviewer's mutants are caught". RESULTS says all 11 reader mutants are caught but
    only 5 of 6 geometry mutants: a golden-section cut from 90 to 25 iterations still passes.
  - MORNING §4 ("headless checks only") is right, and it contradicts §1.
- **Change.**
  - In MORNING §1, replace "its headless checks and its reviewer did" with what the record says: headless
    checks only. Nobody has viewed the published page, and nobody has confirmed that its on-load check finds the
    grid. Ask Will to read the first line of the "Many writers" tab or the Fidelity tab when he opens it.
  - Say "16 of 17 mutants caught".
  - Either get the recheck of #79's errata (bec441a against a1e2b5e), or state on the merge list why there is none.

### M1 (medium). "Everything from #33 to #88 is reviewed. One fast-forward lands it all" is not true as stated

- **Where.** MORNING §2 item 1. The merge lists in batch reports 1-9.
- **Evidence.**
  - Merge lists. Taken together, the lists of batches 1-9 name every issue #33-#88 except **#48**, plus #5,
    with #79 named twice (batch 6 "when its session reports", batch 7). Batch 1 item 10 and batch 7 §1 treat
    #48 as a Will decision, held "provisional only".
  - #52 and #53 have no review.md. The head reviewed them itself, and the records say so: AUDIT.md "the head
    reviews the audit, there is no separate review.md"; ADVICE.md likewise. "Reviewed" there means reviewed by
    the head, not by starscream.
  - #79. Its work is on `claude/3d-explorer-33b46c`, which branches at c76ed6f and is not an ancestor of the
    head branch (checked: `merge-base --is-ancestor` fails). Landing it needs a second, separate merge, not one
    fast-forward. It also lacks its required confirmation (H1).
  - #35 and #39. Batch 1 item 11 lists them "after your answers" (queue items 6 and 7). The head proceeded on
    item 6 and reserved item 7. A single "merge" would land #39's v5 text, marked pending, and #35 on the head's
    pick. #39's own record keeps v5 "NOT IN FORCE" until Will's word, so the merge does not put it in force.
    The note should still say that "merge" does not answer items 6, 7 or 10.
- **Change.** Rewrite item 1 to say four things:
  - the head branch fast-forwards `main` with #33-#88 except #79;
  - #79 needs its own merge after H1 is settled;
  - #48 is a decision with nothing to merge;
  - #52 and #53 were reviewed by the head only.

### M2 (medium). Queue item 39 and MORNING §2 item 3 drop the qualification that #87's recheck required

- **Where.** Batch 9 REPORT §2 item 39. MORNING §2 item 3 ("My pick: measure after").
- **Evidence.**
  - #87's review, Recheck R3, says: "Nothing has shown that the days-to-time mapping can be measured from a
    writer's own 4-7 dated essays ... Add 'if it proves measurable; untested' to that option and to the pick."
    It also says that under the per-writer framing "only two things exist".
  - The head applied this in RESULTS §7 at 30381ed: "the 'measure it' option is untested".
  - Item 39 was written at b55bc56, before the recheck. It was not updated in 7fcdff4 ("complete") and still
    reads "Pick: measure it after the direction check". The morning note repeats it bare.
- **Change.** Add to item 39 and to MORNING §2 item 3: "nobody has shown it can be measured from a writer's
  four to seven essays; untested". Also say that reporting "under both framings" today covers only #82's
  six-essay calendars and one probe of single writers.

### M3 (medium). The days-to-time convention is labelled in contradictory ways, and the memo states its consequence for Madison backwards

- **Where.**
  - Batch 9 REPORT §1, "What this does to the earlier results".
  - MEMO.md addendum "after batches 8-9".
  - #87 RESULTS §7, the head's pick and its [recheck R3] bullet.
- **Evidence.**
  - **The labels conflict.**
    - Batch 9 says "This pilot, like #82, gave every run the same span of rule-time per look", and that #82's
      results "stand as measurements under the per-look convention".
    - #87's pick (the head's) says: "a fixed span per look count, as here, and a fixed span per writer's run,
      as in #82". R3 says the same.
    - #87 §1 calls the per-look-count convention "#82's convention".
    - For a full six-look run the two framings coincide: the whole run spans #78's five intervals. They part
      only when looks are set aside or counts differ. Nothing written to Will explains that.
  - **The memo gets the Madison result backwards.** It says: "Under the convention the pilots used (the same
    span of rule-time per look), more essays always look better and Madison's bunched run looks blind."
    - Under that convention #87 found the opposite for the counted burst. "Madison's burst read as five essays
      behaves almost like five evenly spaced essays", 7/8 kinds against #82's 0/0 (#87 §1, §6.4).
    - The blindness is #82's six-look reading, which keeps the lone essay.
    - On #82's frame for the whole run, i.e. the per-writer framing, the burst would again cover 2-20% of a
      settler's way. That comes from the equations and was not run (#87 §1 [F5], §8).
    - So the sentence makes it sound as if the convention caused the blindness. In fact, under that convention
      plus the set-aside rule, the burst is rescued.
  - "Always look better" is stronger than the record's "under the convention, longer runs see more", which was
    tested at four, five and six even looks.
  - Batch 9 and the memo also put "#86's supply counts" under the convention. #86 counts looks from gaps in
    days, and those counts do not depend on how days become rule time. What depends on it is whether a counted
    look is worth as much to the test.
- **Change.**
  - Use one pair of names and say where they coincide.
  - Correct the memo sentence: under the per-look convention Madison's six-essay reading is blind and his
    five-essay burst is not; under a fixed span per writer the burst would be compressed (arithmetic, not run).
  - Drop "always".
  - Scope the #86 remark to what the counts are worth to the test, not the counts themselves.

### M4 (medium). MORNING §3 misses head's-judgement decisions, and the bracket mark is not "in the records" as claimed

- **Where.** MORNING.md opening ("every place I used my own judgement is marked **[head's judgement]** in the
  records and the tracker, and listed in section 3") and §3.
- **Evidence.** In the run folders the literal bracket mark appears only in #84 RESULTS (the conduct note) and in
  the batch reports and plans. In the git log since 99a201d it appears in two commits (49d8e4c, e2a7126).
  Elsewhere the records label the head's choices differently: "the head's pick", "the head's decision",
  "a reading ... chosen by the head". Decisions found in the records but not in §3:
  - **#85 E2 / #88.** The head decided that a look of fewer than two paragraphs makes its steps "not available"
    under the proposed error rule, and that those steps are left out of that rule's counts. It is marked
    "(the head's decision)" in stepclass88.py line 42 and "(the head's decision on counting)" in #88 RESULTS §3.
    The pick for item 36 is to adopt that rule, so this sets its denominators. Batch 9 §1 presents it as a gap
    "fixed", not as a choice.
  - **The head's picks that replaced the owners' drafts** in #82 §7, #85 §7 (R2) and #87 §7. Each is labelled
    in its record, but the class is not listed.
  - **The span convention.** The head's #87 brief fixed it ("gap ratios scaled to #78's even span, the
    convention #82 used and defended"), and it became #87's major finding. #82 predictions §1.2 had said no
    days-per-rule-time mapping is defensible.
  - **The head's own reading of what #87 does to #82 and #86** (batch 9 §1: "the head notes this as its own
    reading"), which went into the memo unmarked.
  - **Completing four check_all.py snapshot fields** (#80; batch 7 §4 marks it [head's judgement]). MORNING
    folds it into "re-pinned twice".
  - **Launching #84 on the web unattended.** This is the subject of M5.
- **Change.** Add these to §3. Reword the opening to say where the marks actually are: the batch reports, two
  commits, and "head's pick / head's decision" wording in the records.

### M5 (medium). The web scout (#84) was launched on the head's judgement, against the head's own stated line and outside its plan

- **Where.** Batch 7 PLAN.md (lists #79-#82 only, never updated). Batch 7 REPORT §2 item 31. MORNING §3 first bullet.
- **Evidence.**
  - At 23:44, while #84 was already running (its result landed at 49d8e4c, 23:56), the report wrote under item
    31: "look for a larger collection ... (outside sources, possibly new tools: asked first, never done on the
    head's judgement)".
  - #84's brief itself says "a larger collection, which means outside sources and asking him first. This scout
    prepares that decision".
  - Sending an agent to outside sites unattended was a judgement call. It is the one that produced the night's
    only harm (four conduct lapses). It has no pre-launch record: the plan omits #83 and #84, and no
    [head's judgement] mark precedes the launch. MORNING lists it only inside "Started batches 7-9".
- **Change.**
  - List "sent a read-only scout to outside websites unattended" as its own §3 decision.
  - Reconcile item 31's parenthesis: reading public pages was done; obtaining a collection is what is asked first.
  - Append #83 and #84 to batch 7's PLAN as added mid-batch.

### M6 (medium). #84: a claim marked "not to be relied on" reaches Will unmarked, and MORNING states three of the four lapses

- **Where.** Batch 7 REPORT §1 (#84 paragraph). MORNING §1, last paragraph.
- **Evidence.**
  - Batch 7 tells Will the DHRC "sits behind a browser check page by page". #84 RESULTS §9 lists "the
    page-by-page offer of the Commentaries volumes and the browser check" under "Not to be relied on". These come
    from the Wisconsin library site, whose robots file bars ClaudeBot (review F1, F3).
  - The batch 7 report states all four lapses as the review found them: 54, 7, the TAH index and delay, and 63
    curl requests. MORNING §1 does not. It names "requests to two sites whose robots files bar our crawler, and a
    browser-style user-agent on every request". That omits lapse (3) (TAH's disallowed `/wp-json/` index and its
    ten-second delay). It also widens lapse (4): the record says every *curl* request (63 requests in 43
    entries), not every request (sources.json totals 158).
- **Change.**
  - Mark the browser-check clause in batch 7 as resting on the barred site, or drop it.
  - In MORNING, state the four lapses as the conduct note does.

### M7 (medium). Queue items 36 and 37 lose qualifications that #85's review made mandatory in its line for Will

- **Where.** Batch 8 REPORT §2 items 36-37. MORNING §2 item 2.
- **Evidence.**
  - **Item 36 overstates the benefit.** Its reason is "the frozen rule calls a still writer 'the other way'
    three times in four". The record says this happens only to still writers *whose essays mix general and
    particular paragraphs* (#85 §1: 74% on real essay sizes; head's pick §7).
  - **Item 36 omits the cost.** #85 F2 put the power cost forward (a one-step false rule caught 88% → 32%).
    The head's own pick in #85 states it ("from about nine in ten to one in three"); item 36 gives no cost.
  - **Item 37 and MORNING item 2 omit the expected outcome.** #85 F4 made the Will line carry the owner's
    expected outcome: "our way" about one in seven; "the other way" about one in two, most likely because of
    the reader. Neither item carries it, though it bears directly on "whether to spend at all".
  - Smaller omissions. Batch 8 gives the single-writer cost as "about 7,000 more" without the 8,400
    second-model calls. Its "two or fifteen dollars" are caps; the expected cost is $0.50 or $10.
- **Change.** Carry the qualifier, the cost and the odds into items 36-37, or point those items at the record's
  Will line verbatim.

### L1 (low). Batch 9's description of the band shapes is wrong in one clause

- **Where.** Batch 9 REPORT §1: "the other three fail the strict test fixed in advance, two of them narrowly on
  one cell each".
- **Evidence.** In #87 §1, §5 and §6.2, only S50 (six essays, Article II §2) failed on one borderline cell.
  T50 (1:2:1) "costs", 64 → 38% on 565 paired writers, which is not narrow. T66 "costs, on three weak strata".
  Also: "the Senate clause" is a section-grain run (Article I §3). "Seven or eight" is 7 at 20 writers and 8 at 40.
- **Change.** "One narrowly on one case, one clearly, one on three weak points."

### L2 (low). Batch 7's #82 paragraph keeps pre-recheck wording and generalises one cell

- **Where.** Batch 7 REPORT §1 (#82 paragraph).
- **Evidence.**
  - "Two of the runs led by a long gap drop below four looks" predates R2. R2's text is "four or three" for
    Article I §3. Under the head's later lean (E at k = 3) only Madison on House elections drops (#86 §3.3: e3
    column, I.3 stays 4).
  - "About half the groups name the wrong drawing with no warning" is one cell: 47% with half a group of 20
    straight settlers on one path (#82 §1).
  - "No kind of mixed group is told from an honest one" is not scoped to the declared check as R1 required
    ("for the reading that ignores the dates we checked writers one by one only").
- **Change.** Bring the paragraph to the record's post-recheck wording.

### L3 (low). Supply statements across #81, #85 and #86 are not reconciled for Will

- **Where.** Batch 8 REPORT §1 (#86) and item 35. #85 PROTOCOL-DRAFT §5 reading B.
- **Evidence.**
  - **Ten runs.** Batch 8 says the section-grain ten is "exactly at the floor the made-up test needed", as
    #86's Will line does ("just the number our made-up test needed"). #81's Will line gives four reasons why
    "Ten runs at the coarser grouping does not count as enough". No report puts the two side by side.
  - **The set-aside rule.** #85's reading B sets the first essay aside only if the run has three or more
    essays and "the first gap is over 14 days and at least three times the longest later gap". #86's E at
    k = 3, the wording proposed in item 35, has no 14-day floor. The floor is exactly what #86 lists as E's
    weakness (X3, X4: a first essay set aside after a week or nine days).
  - On #81's real runs the two give the same counts (checked against #86 §3.3: no run has a first gap of 14
    days or less that is three times its longest later gap). But they are different texts, and one of them
    must be frozen before reading.
- **Change.**
  - Say beside item 35 which wording #85's draft would take.
  - Carry #81's "not enough" beside every "ten, at the floor".

### L4 (low). Batch 8 misstates E's first weakness

- **Where.** Batch 8 REPORT §1: "it keeps a lone essay that comes late".
- **Evidence.** #86 §7: "it keeps a lone first essay when a later gap is long (X1)". The example is Madison
  with one more essay four weeks after his burst.
- **Change.** Use the record's sentence.

### L5 (low). The memo addendum after batch 7 is firmer than #82

- **Where.** MEMO.md addendum "after batch 7", item 2.
- **Evidence.**
  - "On Hamilton's real calendar the test holds." #82: the frozen "this calendar costs nothing" did not
    pass, and groups wrong with no warning rose 37 → 47%.
  - "Looks should be counted by their spread in time under a rule fixed before reading" is the head's pick
    for item 34, pending Will. The memo states it as a finding.
- **Change.** "Holds writer by writer, but failed the strict test on one case." Mark the second sentence as the
  head's pick.

### L6 (low). Pointer and attribution slips in MORNING

- **Where.** MORNING §2 opening and §1.
- **Evidence.**
  - "`20261028-head-batch-8` for 35–38; `-9` for 39": item 38 is in batch 9.
  - §1 says "two problems in the sign test's frozen wording found on made-up tables and put to you". One of
    them, counting "against" out of all steps, is a clarification written into the draft, not put to Will
    (#85 §1).
- **Change.** Fix both.

### L7 (low). Labels Will did not make up, in questions and reports to him

- **Where.** Batch 7 items 30-31. Batch 8 items 35-36. Batch 9 §1. MORNING §1.
- **Evidence.**
  - "The blade" (item 30) has no description. It is the head's plain name: THEORY.md does not use the word,
    and no Will verbatim in APPROVALS.jsonl contains it. The "two blade shapes" are described only in #80's
    RESULTS.
  - Item 35: "the median rule". Item 36: "the sign-test addendum".
  - Item 31: "the problem #43 already found".
  - MORNING §1: "the gentle-settler blind spot".
  - Batch 9 §1: "that stratum a coin flip".
  - Batch 7 §1: "TC-025".
  - The records' own Will lines mostly avoid these, and #86's and #87's were cleaned by review F4/F7 and R2.
    The reports re-introduce them.
- **Change.** Use the records' plain descriptions in items 30, 31, 35 and 36.

### L8 (low). W-040's binding field carries more than "The four"

- **Where.** theory/APPROVALS.jsonl W-040.
- **Evidence.**
  - The question as quoted: "the four in the theory text, the three being tested, all five, or another set?"
    Will: "The four".
  - The binding also puts two things under the ruling. One is the straight-down cone's role as "a witness
    inside the proofs", which is the head's pick text and was not a choice offered. The other is a carrier
    directive: "are to be brought into line under ... TC-025". CLAUDE.md principle 3 asks that user-agreed
    revisions and carrier integration be kept apart.
  - `"tc": "TC-025 (to be written)"` is stale now that #80 wrote it.
  - The question's source (theory-place-fix RESULTS Item 3) has no "answered" note like the four QUESTIONS.md
    notes.
  - W-036 to W-039 check out. Each scope quotes the question as put and Will's word. Each binding stays within
    the option Will chose; for W-038 the question itself said what "No" means. The four QUESTIONS.md notes
    agree with the entries.
  - Disclosed, not a defect: W-036's "verbatim" is a button whose label the head wrote.
- **Change.** Split the binding into Will's ruling (four in play; nothing chosen; the others not candidates) and
  "integration consequence (head)". Update `tc`. Add the answered note.

### L9 (low). A stale line in #88's record

- **Where.** #88 RESULTS §9: "Reviewed once (review.md, PASS WITH CHANGES); the errata are not yet rechecked."
- **Evidence.** review.md line 164 onward: "Recheck verdict: PASS. F1-F6 CLOSED".
- **Change.** Update the line.

## Not findings (checked and in order)

- **Numbers traced and matching their records**, with qualifications kept:
  - #81: 4/7 at clause grain, 8/10 at section grain, two runs at six, "ten at the least, twenty of six".
  - #82: 93-99%, 75 against 80%, 37 → 47%, 22/13/56% pass, groups of 5 and 10.
  - #85: 40/33 runs, 61 steps, 43 by Publius, about 1,045 / 1,109 calls, ceiling 1,300, "a pass validates
    nothing".
  - #86: 24 wordings in nine families, 6/1 and 10/4, 8 of 15 runs in the 0.50-0.66 band, 18 other essays.
  - #87: the 35/34/71 against 51/61/87 fixed-span probe, with its writers-only limit stated in batch 9 §4; T66's
    6.2% on fresh stands.
  - #88: 45 of 45 tables reproduced; 45 tests.
  - #80: the Lean module's statement matches "for any set of places": `drawn_reach_subset_sweep` assumes
    `X ⊆ slab`, and cells' places are in the slab.
- **Queue items 30-38 against the records' picks.** Each pick matches the head's pick recorded in RESULTS §7:
  - 30: #80;
  - 31: #81 drafted, head's added "hear #84 first";
  - 32: #84 §9, plus the head's "whether it may be used";
  - 33: confirm;
  - 34: #82 §7;
  - 35: #86 head's lean E, k = 3;
  - 36 and 37: #85 [R2];
  - 38: #85 [E3] and #88 §8.
  - Item 39's pick matches but loses its qualifier (M2).
- **#84 conduct in batch 7** matches the reviewer's figures (54; 7; the TAH index and delay; 63 curl requests in
  43 entries, 20 first-try successes), and the recheck confirms them.
- **The explorer in batch 7** correctly says the head did not view the page (apart from H1's mutant count).
- **#61 and #71** were reviewed pass with changes, with no Recheck section. Their commits (55b12ea, d9df97d)
  record the fixes and say the findings were "low" or "record only". That is acceptable as a stated reason.
- **CLAUDE.md lead paragraph (99a201d).** It quotes the hand-off words and says the standing rule comes from
  Will's 2026-10-26 words, not new ones. It is transparent about the basis. The handover record exists.
- **Nothing on `main`** (main 779d15c, an ancestor of the head branch); no package file touched by #81-#88; no
  spending or reader calls appear in any night record.

## Reproduced (probes in /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev90/)

- `lake build` in theory/proofs/lean succeeds (8932 jobs). `check/ReachInSweepAxioms.lean`: all eight
  declarations depend only on `propext`, `Classical.choice` and `Quot.sound`. The diff 99a201d..HEAD adds no
  `sorry`, `admit` or `axiom` (lean-reachinsweep.txt).
- #88: `pytest records/runs/20261028-step-classing` gives 45 passed (pytest88-rerun.txt).
- #86: `rule86.py` rerun from an empty directory gives output identical to the committed rule86-output.txt,
  sha256 d0a63338… (rule86-rerun.txt).

## What I did not check

- The live tracker (no ArtifactData access). The wording of the questions Will actually saw for W-036..W-040,
  beyond the head's own quotations.
- The published explorer page, or anything that needs a browser.
- No simulation was rerun (#82 and #87 were rerun in full by their reviewer). No web request was repeated (#84).
- Batches 1-6 beyond their merge lists. The run folders of #33-#77 beyond whether a review.md and a recheck
  exist.
- Whether #83's contract checker still passes at 8f329c1. `python -m pytest package/tests` was not run.
- `.claude/agents/skyfire.md`'s new rules, beyond their being recorded as pending Will.

tracker #90

## Recheck (tracker #90; acf3272 against 8f329c1)

```text
scope:   the diff of acf3272. Files: MORNING.md; batch 7 PLAN and REPORT; batch 8 and batch 9 REPORTs; MEMO.md
         addenda; #88 RESULTS §9; theory-place-fix RESULTS Item 3; theory/APPROVALS.jsonl.
         The audit.md committed there is byte-identical to the one I wrote.
verdict: CLOSED. All 17 findings are applied.
         There is one new item (N1, low-medium): the APPROVALS.jsonl edit also rewrote the bytes of eight earlier
         rows. Restore their bytes; that needs no further recheck. Two cosmetic residuals (R1, R2) are optional.
checks:  - claims_register.py check: output identical at 8f329c1 and acf3272 (the known stale-register exit 1).
         - test_claims_register: 62 tests, 2 failures and 17 errors, i.e. the known baseline of 19.
         - Both archives were rebuilt from git archive in the scratchpad (check-*.txt, test-register-head.txt).
```

**Findings, one by one.**

- **H1: closed.** MORNING §1 now says:
  - nobody has viewed the published page;
  - the on-load grid check is unconfirmed;
  - 28 headless checks;
  - "16 of the reviewer's 17 deliberate mutants are caught";
  - no recheck yet, with the recheck requested.

  It also asks Will to report what the "Many writers" and "Fidelity" tabs say, and §4 agrees. Batch 7 §1's
  "mutants are caught" line was not changed, but MORNING carries the correct count (R1 below).
- **M1: closed.** MORNING §2 item 1 covers all four points:
  - the head branch fast-forwards with everything except #79;
  - #79 needs a second merge after its recheck and the grid check;
  - #48 is a decision with nothing to merge;
  - #52 and #53 were reviewed by the head only.

  It adds that "merge" does not answer items 6, 7 or 10, and that #39 stays not in force.
- **M2: closed.** Item 39 (batch 9) now reads "if it proves measurable: nobody has yet shown it can be measured
  from a writer's four to seven essays (#89 is testing that)". So do MORNING §2 item 3 and the memo addendum
  ("untested; #89").
- **M3: closed.**
  - **One pair of names.** Batch 9 §1 now says the pilots used "the same span of rule-time per look (for a full
    six-essay run that is the same as fixing the span per writer; the two part only when looks are set aside or
    counts differ)".
  - **The Madison correction.** It is made in both batch 9 ("What this does ... Madison's six-essay reading ...
    is blind; ... his five-essay burst ... is not. Under a span fixed per writer the burst would be compressed
    (arithmetic, not run)") and the memo addendum.
  - "Always" is gone ("longer runs see more").
  - The remark on #86 is scoped to "the worth of #86's counted looks (the counts themselves are from days and do
    not depend on it)".
  - #87 RESULTS §7 still says "a fixed span per writer's run, as in #82". With the coincidence now stated in the
    reports, that reads correctly, so this is not a residual.
- **M4: closed.** Every item I listed is now a bullet in MORNING §3:
  - E2's counting decision;
  - the picks that replaced the owners' drafts in #82, #85 and #87;
  - the span convention in #87's brief;
  - the head's own reading in the memo;
  - the four check_all.py fields;
  - the scout.

  The W-040 reading (the witness role and carrying the ruling into the carriers) is also listed, which goes
  beyond what I asked. The opening now says where the bracket mark is (the batch reports and two commits) and
  what wording the records use instead.
- **M5: closed.** MORNING §3 has its own bullet: "Sent a read-only scout to outside websites unattended (#84).
  That produced the night's only harm ...". Item 31 now separates reading public pages (done overnight) from
  obtaining a collection (asked first). Batch 7 PLAN carries an "Added mid-batch (recorded after the fact)" note
  for #83 and #84.
- **M6: closed.** MORNING §1 states the four lapses as the conduct note does: 54 with the robots file read
  afterwards; 7, undisclosed; the disallowed index and the delay; the browser-style user-agent on "every one of
  its 63 curl requests". The access terms are "unverified". Batch 7's browser-check clause now says those terms
  "come from a site whose robots file bars our crawler and are marked not to be relied on".
- **M7: closed.**
  - Item 36 has the qualifier (still writers "whose essays mix general and particular paragraphs") and the
    cost (about nine in ten to one in three).
  - Item 37 has the odds (one in seven "our way", one in two "the other way", most likely the reader's doing),
    "a pass validates nothing", the expected costs ($0.50 or $10, caps $2 or $15) and the 8,400 second-reader
    calls.
  - MORNING §1 gives the odds, and §2 item 2 points to #85 §7.
- **L1: closed.** "One fails the strict test narrowly on one case, one clearly, and one on three weak points";
  "seven ... with 20 writers and eight with 40"; "the clause about the Senate, counted by section".
- **L2: closed.**
  - The supply sentence now reads "under the head's later lean only Madison on House elections drops below four
    looks".
  - The group claim is scoped to the checks as set, with the date-blind reading checked writer by writer only.
  - The one-cell figure is stated as "in the worst case tried 47%" (but see R2).
- **L3: closed.** Batch 8 §1 puts #81's "does not count as enough, for four reasons" beside "exactly at the
  floor". Item 35 notes that #85's draft adds a fourteen-day floor and that one wording must be frozen. MORNING §2
  item 6 says the same.
- **L4: closed.** "It keeps a lone first essay when a later gap is long, as with Madison plus one more essay four
  weeks after his burst".
- **L5: closed.** The memo now has "holds writer by writer but failed the strict test fixed in advance on one
  case" and "The head's pick, pending you: count looks ...".
- **L6: closed.** The pointers now read "`-8` for 35–37; `-9` for 38–39". MORNING §1 separates the clarification
  written into the draft from the change put to Will.
- **L7: closed.**
  - Item 30 now describes the drawing: "a thin blade standing out from the cone toward the cell", two shapes,
    "the theory text's word is 'fin'". THEORY.md line 316 does name "fin", and #80 RESULTS line 16 says "a thin
    blade from the cone toward the cell".
  - "The median rule" is replaced by "compare it with the middle of his later gaps".
  - "The sign-test addendum" is replaced by "the earlier record of the sign test".
  - "The problem #43 already found" is replaced by the Brutus example.
  - "Gentle-settler" is replaced by "a writer who settles gently".
  - "Stratum" is replaced by "that part of the test".
  - Batch 9 §1 still says "settler" and "coin flip". The records' own lines for Will use both and explain them
    nearby, so I do not count either as a residual.
- **L8: closed, with the append-only point below.**
  - The W-040 binding now separates "Will's ruling" from "Integration consequence (the head's, not Will's
    words ...)".
  - It quotes the original binding: checked by program, the old text is contained exactly in the new binding.
  - `verbatim` ("The four"), `scope`, `key`, `topic`, `date` and `source` are unchanged.
  - `tc` reads "TC-025 (applied, tracker #80)".
  - theory-place-fix RESULTS Item 3 has the answered note, quoting the question and "The four".
- **L9: closed.** It now reads "recheck PASS (F1-F6 closed; the E2 coding accepted)".

**The append-only question.**
- **W-040.** This is the first in-place edit of an APPROVALS row in the file's history: none of the 40 earlier
  commits that touch the file removes or edits a row. The edit keeps Will's word and the question exactly, keeps
  the original binding verbatim inside the new one, and dates and attributes the change. Git keeps the old
  bytes. I accept it as respecting the convention's purpose, since nothing of Will's or of the first record is
  lost.
- **The cleaner form for next time** is an appended correction row (a new key that `rules_on` or points to
  W-040) rather than a rewrite. The lead should decide which form is the rule. A later refresh of the file from
  the private record (`claims_register.py approvals --rulings`) would also overwrite a hand edit. That was
  already true for every W-row the heads appended; this commit does not cause it.

**New item.**

- **N1 (low-medium; fix, no recheck needed). The edit rewrote the bytes of eight earlier rows: S34, S41, S42, S44,
  S45, S49, S50 and S54.**
  - What changed: `\uXXXX` escapes (–, ’, ′, ·, ∈, ≤, °, −, §) became literal characters, inside Will's verbatim
    fields among others.
  - What did not change: parsed as JSON, every value is identical (checked key by key). The register check
    output and the register test suite are unchanged.
  - Why it still matters: the commit message does not mention it, and the file is the verbatim record of Will's
    approvals. A byte-preserving record should change only the row it means to change.
  - Change: restore those eight lines to their 8f329c1 bytes, so that `git diff 8f329c1 -- theory/APPROVALS.jsonl`
    shows the W-040 row only. Or, if the normalisation is wanted, do it in its own commit that says so.

**Residuals (cosmetic, optional).**
- **R1.** MORNING §1 says the reviewer "could not see inside the artifact frame". The review says the reviewer
  did not open it ("NOT opened by the reviewer"), which is not the same as could not. Batch 7 §1 still says
  "the reviewer's mutants are caught"; MORNING has the correct 16 of 17.
- **R2.** Batch 7's "in the worst case tried 47%" is the worst case at 20 writers. At 40 writers the same cell is
  53% (#82 §4.6). Say "47% of groups of 20 and 53% of groups of 40".

Not rechecked: the explorer (its recheck and grid check are pending with its session, as MORNING says); the live
tracker; anything outside the acf3272 diff.

tracker #90

STATUS: recheck: CLOSED (one new item N1 to fix without recheck; R1-R2 optional), records/runs/20261028-head-morning/audit.md
