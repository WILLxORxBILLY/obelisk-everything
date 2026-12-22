# Review: the measurement hand-over intake and the draft notes N1 to N5 (tracker #198, #197)

Agent-written 2026-11-12 by starscream (independent reviewer; not the owner of any of this work). Nothing here adopts anything or is a ruling; approval comes only from Will.

## What was reviewed, at which version

- `RESULTS.md`, `brief.md`, `check/` in this folder, at commit `a541c995` (branch `claude/session-e13cf057-20261111`; these files last changed in `203ce248`).
- N5 as committed in `theory/conjectures/C-045-the-interiors-store.md` at `a541c995`.
- `DRAFT-NOTES.md` (N1 to N4, and N5's text): **untracked**. My standing rule is to review only committed work, so this verdict binds to the file's content at sha256 `fb42bfdf77a54e2918ae2becf8f8448558f86e6627e139d99c996f33849a6ce6` and to nothing else. Commit it (with the changes below) before any note goes in, and cite that commit (M4).
- The hand-over folder outside the repository, read where it is, read-only: `HANDOVER.md`, `rain/RAIN-TEST-RESULT.md`, `rain/CHECK-rain-result.md`, `rain/RAIN-TEST-PLAN.md`, `rain/rain_test.py`, `rain/rain_run.py`, `rain/rain_result.txt`, `PANEL-EVIDENCE-SHEET.md`, `SURFACE-TEST-PROTOCOL.md` from "The pilot: what was fetched" to the end. Nothing under `transcript/` or `scratch-copy/` was opened.
- Targets: `PANEL-BRIEF.md` line 82 and section 7; `FORMAL-STATEMENT.md` "What is not established"; `C-040` "Why it matters for tests"; `C-045` items 1 and 2 and the new note; `InteriorStore.lean` (`plainRate`, `plain_rest_iff`, `storeRate`, `storeRate_strictAnti`, `storeRest_exists`, `storeRest_unique`, `storeRest_mono_light`, `storeRest_strictMono_light`).

## Verdicts

| Item | Verdict |
|---|---|
| N1 (panel brief, section 7) | pass with changes: M1, M2, M3, M4, M5, M6, M9, M12 must be applied; accepted wording below |
| N2 (formal statement) | pass with changes: M9 (and M3's "change" wording) |
| N3 (a) (STATUS bullet) | pass |
| N3 (b) (STATUS notice) | not reviewed: no wording exists (M10) |
| N4 (C-040) | pass with changes: M4, M9; accepted wording below |
| N5 (C-045, already committed) | pass with changes, minor: M11 |
| RESULTS section 2 | pass with changes: M3, M5, M7, M8, M13 |
| RESULTS section 3 | pass |

## What I ran (on a byte copy of `rain/` in my scratch space, `python3 -I`)

- Hashes of `rain_test.py` (`8bdee853...`), `rain_run.py` (`81a78917...`) and the table (`6db82e5c...`) match the frozen list and the checker's inputs.
- `rain_test.py selfcheck`: passed, eleven checks.
- `rain_run.py .`: identical, byte for byte, to the saved `rain_result.txt` and to `check/rain_run_rerun.txt`.
- `check/crude.py` on the table: identical to `check/crude_output.txt`.
- Probes of my own, importing the session's reader and `measure` (scratch `probe.py` to `probe4.py`; results quoted in the findings): medians on the exact 55 and 80 experiment sets; the wet/dry starting-rate ratio over the 73 plateau-gap experiments; how many of the 55 fail the plan's own "too slow to have settled" guard; the gap and index split by that guard; accounting of exclusions.
- Adversarial case: the session's own made-up generator, plain-law world (one rest by construction), adapted rules, 3 x 272 experiments under four conditions (default, like the table, like the table with slow settling, slow settling). Plateau gap median −0.028 to −0.047 in every condition; the two-store world gave +0.03 to +0.07, textbook soil +0.03. So the measuring pipeline does not manufacture the observed +0.11 out of a one-rest law, in the generator's worlds. That is a simulation assumption (the worlds are the session's guesses), not evidence about real plots.
- Lean: I did not rebuild. I read the statements and hypotheses only (see M8).

## Findings, ranked

### M1 (material; N1, and the same sentence in the hand-over and the evidence sheet). "under rules fixed first" is stated flatly.

N1: "was tested once, under rules fixed first, on a public record ...". The plan was written before the files were opened, but four rules (Addendum A) were fitted to the table's layout after it was opened; that they were fitted before any outcome was computed rests on the session's word alone (plan, reader, result and hash file carry one timestamp; the pre-addendum plan, hash `f4a8dd62...`, is not on disk: `CHECK-rain-result.md` section 4). Under the plan exactly as first written every verdict is "cannot say" (14 usable experiments). A panel member who asks "were the rules fixed first?" gets "partly, and the order rests on our word". The checker argues each change follows from structure, which is good mitigation, but the sentence must carry the fact. Wording I would accept: "under a plan written before the data were opened, with four rules then fitted to the table's layout before, by that session's account, any outcome was computed (the files cannot show the order); under the plan exactly as first written it could not say".

### M2 (material; N1, inherited from `RAIN-TEST-RESULT.md`, `HANDOVER.md` and the evidence sheet). The millimetre figures come from a different set from the one named, and "32" is an upper median.

N1: "where that law predicted the plots would take in about 32 mm an hour more at the top rate, they took in about 1 more (index −0.11, range −0.24 to 0.10, ...; 55 of 276 experiments, at 14 of 23 sites)". In `rain_result.txt` the 31.65 and 1.17 are from the 80 experiments with a usable top step (18 sites), not the 55 (14 sites) behind the index. Both are upper medians (`v[len(v)//2]` with n = 80): the true medians are 29.9 predicted and 0.9 observed. The checker corrected only the second. On the 55 the index actually uses, the true medians are about 41 mm an hour predicted and **−5.0** observed (they took in slightly less). A panel member who checks "about 1 more" against the 55 will find the opposite sign. Wording I would accept: "In mm an hour, over the 80 experiments with a usable top step (18 sites), the law's median predicted rise was about 30 and the median observed rise about 1." (Or give the 55's medians, about 41 and about −5, labelled as such.) Digits otherwise checked: −0.108 [−0.237, 0.101] gives "−0.11, range −0.24 to 0.10"; 55 of 276; 14 of 23 sites; "0 is a fixed capacity, 1 is the law": all correct.

### M3 (material; N1, RESULTS section 2 point 6, and the limit the brief proposed to add). "The usable ones are the plots that settle fast" is not right for test C, and the dry anchor may not be at rest.

`RAIN-TEST-RESULT.md` "Limits" explains the 55 with a list (74, 84, 51 "too slow to count as settled", 30) that sums to 239 and leaves 37: that is test B's set, not test C's. In `measure` the six-times guard ("under six times its time to half") excludes only from test B; test C keeps those plots. Of the 55, **41 carry that flag**; of the 73 plateau-gap experiments, 43. The plan introduced the guard because "a dry run still creeping upward passes the settled test". A first-run plateau still below rest makes the kept amount at the base rate too large, which raises the predicted rise and lowers the observed one: it pushes the index toward "does not rise" and the plateau gap upward. The split is suggestive: flagged experiments have index median −0.16 (41) against −0.00 (14 unflagged), and gap 0.12 (43) against 0.075 (30). The unflagged gap is still positive, so this does not explain everything, and the guard counts the wait before runoff begins, so it overstates slowness. But it means (i) the limit "the usable experiments are the fast-settling plots" should **not** be put in N1 in that form; what is true is that the 55 are plots whose first run had flattened by its end on the ten-minute rule and which send back less than most at the base rate (median share 0.27 against 0.31; the 15 mm an hour floor, checker 2e); and (ii) "a change between the two runs" is one of two readings of the gap. Wording I would accept in N1: "The plots sent back more of the same starting rain in the second run than at the end of the first, and the planned measure mixes that difference with the effect of harder rain ... Whether that difference is a change in the plots or first runs not yet at rest the record cannot say." In RESULTS point 6, replace "the ones that settle fast" with "plots whose first run had flattened by its end and which send back little at the base rate; most of them fail the plan's own guard against a first run still creeping upward".

### M4 (material, bookkeeping; N1, N4, N5). Pointers and records that do not exist yet in the repository.

N1 and N4 cite `research/handoffs/measurement-pass-20261112/`; that folder does not exist (proposal 5, tracker #199, is not done). A dangling pointer in a panel brief is the kind of thing a panel follows. The held source must be pinned and committed first, or the notes must name the outside folder. `DRAFT-NOTES.md` is untracked, and the ledger row it cites (`dec-20261113-measurement-proposals-go-ahead-pasted`) sits in an uncommitted change to `research/history/decisions.jsonl`, while N5 is already committed on the strength of it. Commit the ledger rows and the draft before the notes land.

### M5 (moderate; N1, N2, RESULTS section 2). The "+0.2" reading is carried without its count, its range or the unsettled reading beside it.

N1: "with that change taken out the index is about +0.2 and the same rule returns 'undecided'". +0.2 is a fair carry of the checker's anchor finding (+0.20, 32 experiments, range −0.11 to 0.62, verdict "undecided" because the range straddles 0.35). e13cf057's +0.18 is not the same number: 55 experiments, no "settled" rule, quartiles over experiments rather than a site-resampled range. It corroborates the neighbourhood; it does not reproduce the 32-experiment figure, which I did not recompute either. A neighbouring reading of the same idea, the rise inside the second run alone, is on the hand-over's unsettled list (about 0.18 in the author's code, 0.08 to 0.09 in the checker's). Saying only "about +0.2" picks the upper end of a set of readings that run from about 0.1 to 0.2. Wording I would accept: "read from the second run's own first step instead, the index is about +0.2 (32 experiments, range −0.11 to 0.62) and the same rule returns 'undecided'; a related reading inside the second run alone gives between about 0.08 and 0.18 and is unsettled." In RESULTS section 2: "These match the session's −0.11 and its checker's +0.20" should be "These lie close to ... (on different sets: 103 and 55 experiments, with no 'settled' rule)". Point 2's "about a fifth" should be "between about a tenth and a fifth", and "far below the formula's" holds for the medians only (the anchor range reaches 0.62).

### M6 (moderate; N1). Two things a careful panel member would raise that N1 leaves out.

(a) C-045's own assumption line says each law "is one named member of a family, **not a law of the theory**". N1 carries only "one member of a family". The second half is what protects the theory here; carry it. (b) The plan itself names the outcome as the expectation of ordinary soil physics ("A fixed capacity (ordinary soil physics) predicts no rise"), and the session's made-up "textbook soil" world gave about −0.1 to −0.2, close to what was observed. A hydrologist on the panel will say the plain law was never a likely description of ponded infiltration. That is not a defect of the test (a published 19-run study, read at abstract depth, reported a rise, so the outcome was not foregone), but it is why the result carries little weight for the theory, and N1 should say it in one clause: "This outcome is what the plan named as the expectation of ordinary soil physics."

### M7 (moderate; RESULTS section 2 point 5). One sentence is false, one needs a condition, one overreaches.

The algebra is right: at rest k(1 − r(s))I = λs, so the rate taken in is λs/k, and `storeRest_strictMono_light` (r monotone, values in [0, 1], k > 0, 0 ≤ I < I', λ > 0, r(s) < 1 at the lower rest) gives a strictly larger resting store under brighter light. So every member with r(s) < 1 predicts some rise. But:
- "only the plain member (r = s) predicts this much" is false. Fitted to the same first-run plateau, a member whose share rises more gently predicts more: a constant share (monotone, continuous, in [0, 1]) gives intake in proportion to the rain, about 78 mm an hour of rise against the plain member's 35 at a share of 0.31 from 65 to 178. The plain member sits inside the family's range, not at its top.
- "a fixed capacity is its limit" needs its condition: for shares that stay at 0 below a store S and climb ever more steeply to 1 above it, the intake at rest tends to min(I, λS/k). The limit is a fixed capacity only for rates above λS/k, and the limit itself is not a member (the step share is not continuous, and `storeRest_exists` needs continuity). "As small as one likes" needs both rates above that level.
- "The plots look like that kind of member" overreaches: the planned reading's median is negative (−0.11; −5 mm an hour on the 55), which no member predicts, and point 4's gap is something no member gives with the light fixed unless the first run was not at rest. Fair wording: "the second-run reading (about +0.2) lies in the range such members give".
It is fairly labelled as unproved ("it is not proved"), and #200 is the right place for it. Note for #200: the pasted direction asks about "an arbitrarily small within-run rise as rain steps up", which is a transient question; RESULTS point 5 is about rests. Those are different statements.

### M8 (moderate; RESULTS section 2 point 4). The Lean claim is right; the heading and the dichotomy are not quite.

The Lean says what the sentence needs, and with fewer hypotheses than one might fear. "At most one rest" follows from `storeRate_strictAnti`: r monotone, k·I ≥ 0, λ > 0, and **no continuity** (continuity and values in [0, 1] are needed only for existence, `storeRest_exists`). Item 1 is `plain_rest_iff` under κI + λ > 0. "The same rate" also means the same k, λ and r: an unchanged patch. I checked that the two rates really are the same: over the 73 experiments the wet/dry starting-rate ratio lies between 0.985 and 1.016 (median 1.000), and the plain-law share change that difference implies is at most 0.004. So rate mismatch is excluded. But:
- "the cleaner sign against 'one rest'" overstates it. Its first branch (not at rest) is item 1's own transient and no departure from it (M3: 41 of 55 and 43 of 73 fail the plan's creeping guard). The gap is a sign against "these plateaus are rests of one unchanged store", which is what N5 says.
- "something slower than the one store" is narrower than the alternatives. A change in the plot's parameters between runs (sealing of bare soil by rain is among the scout's observations) is not "slower". N5's "something other than one store answering one light" is the right breadth.
- Exhaustive? With rate mismatch excluded, yes, provided "not at rest" covers either run, and "readings that mislead" (45% of consecutive runoff readings identical; a transcribed chart?) is folded into it or named. The plan's remark that the operator ends the wet step early is a case of "not at rest", and it biases the gap down, against the observed sign (the checker's point). My adversarial run agrees: the one-rest world reads −0.03 to −0.05 through the same pipeline.

### M9 (moderate; N1 (b), N2, N4). The encyclopedia pilot is carried slightly too broadly.

- "The kind of arrival it needs was sent back 3 times in 833" (N1): the source says 3 sent back **by an ordinary editor** (4 before leaving out those within a day of a clean-up). Overall 9.6% of arrivals were sent back, half of them by tools, so the qualifier matters. N4 has it; N1 must too.
- "cannot be decided there at a responsible size" (N1, N2, N4): the source says "**As written**, it cannot be decided"; a widened set at about 1,000 articles was sketched (with a lean to repair and a new review). Add "as written".
- "C-040's" test (N1, N2): it is the worker session's version of the design C-040 states, and RESULTS section 3 itself insists that the instance closed, not the design. Say "that session's version of C-040's test".
- "the share sent back varied about tenfold with who brought the arrival (from 0.5% to 12%)" (N4): the column is the share sent back by an ordinary editor, and the range 0.5% to 12.1% runs across size classes as well as kinds of editor (12.1% is unregistered editors displacing more than 30 words). At the test's own size (1 to 30 words) it is 0.5% to 5.8%, about twelvefold; for additions only it is 2.4% to 8.0%. The table's base (854 + 4 + 1) is before the clean-up exclusion that gives 833, so its 0.5% and "3 of 833" are on slightly different bases. It is the session's observation ("mine, not a finding about the theory"), from 40 articles drawn on one day, an order of magnitude. Accepted wording below.

### M10 (moderate; N3 (b)). Not drafted, so not reviewed; one planned clause is already untrue.

N3 (b) says the notice will record "that the notes of N1, N2, N4 and N5 were added after review". N5 was committed before review (`a541c995`). The notice must say so. Its wording needs a check against the final N1 before it goes in (a diff check against this review is enough, not a new review).

### M11 (minor; N5). Two wording points; the numbers are right.

0.11, range 0.08 to 0.14, 73 experiments at 16 sites: correct (`plateau_gap: 0.110 [0.082, 0.136]`). "Under items 1 and 2, with the light held fixed, the same rate has one rest": correct (M8). The dichotomy is the right breadth, and "the record cannot say which" is right.
- "at its plateau the second run sent back ..." is ambiguous: the second run has several steps. Say "at the starting rate, on the plateau of its first step, the second run sent back ...". Optional and strengthening: "(the two rates agree within 2%)".
- "Neither result touches the wider sentence that taking in changes how a place answers" should be "Neither result counts against ...". The gap is, if anything, in that sentence's direction, and with the mapping only the worker session's it is evidence neither way. "Touches" invites both readings.

### M12 (minor; N1). Three precisions.

- "holds at a 5% error ... and not at 10%": it fails only if recorded top rates are 10% too low (index +0.31 at ×1.10, +0.51 at ×1.15), and survives if they are 10% too high. Say "fails if they are 10% too low".
- The range is a 90% range from resampling 14 sites, which the plan itself says is "probably too narrow". Say so in four words.
- "None of the three tests named in question 1 has been run": others have run a test of the sent-back kind on the same encyclopedia (Halfaker and others 2009, per the evidence sheet; not read here). Say "has been run for this theory" so the line does not read as "nobody has ever done this".

### M13 (minor; RESULTS section 2 points 1 to 3, and the source). Smaller points.

- Point 1, "written down first": true of the plan, not of the four adapted rules (M1). Point 6 lists this; point 1 should not contradict it.
- The source's exclusion accounting for test C is incomplete: 88 experiments pass the 5% to 95% floor, 80 have a top step and 1 is counted as "below 140", so 7 drop out with no counted reason (no settled step after the first). The plan promised "every count of what was left out". The checker's "every exclusion count matches the report" missed this. It does not move the verdict.
- Point 3 is fair.
- I agree that the 45% identical readings and "kept versus applied" need not be in N1: dropping the "settled" requirement leaves the verdict (−0.16, 87 experiments), and N1's mapping caveat covers the second. If room allows, "what the plots took in is rain minus runoff; soil wetness was not measured" is the useful form of the second.

## RESULTS section 3

- The reading of line 82 is right. "None of these has been run on real records" closes question 1's answer and refers to the three tests just named: the neighbour test (C-048), the loop-current test (C-046, C-050) and the sent-back test (C-040). The broad lines are `PANEL-BRIEF.md` line 114, `FORMAL-STATEMENT.md` line 195 and `STATUS.md` line 35. I checked all three.
- "An instance closed, not the design" is right. The closing note in `SURFACE-TEST-PROTOCOL.md` reads the click "Yes, record and stop" as stopping the encyclopedia test, and lists "widening the test, or trying another record" as not decided by it. C-040 line 36 states the design in general. The hand-over and RESULTS agree in substance (the hand-over's "that design" means the encyclopedia one).
- The Langmuir row is correctly held (recollection is labelled "not a source").

## The evidence sheet's rain section (never reviewed before; N1 draws on it)

It carries M1 ("under rules fixed in advance" in its heading, and "four rules then fitted ... before any outcome" stated as fact), M2 ("55 experiments at 14 sites" attached to the 32 and 1 figures) and M3 ("Only 55 of 276 experiments were usable", without saying which). "Checked independently" means the worker session's own checker, an agent of that session. It gives "272 experiments" for the record where the reader finds 276 keys. It should not be pinned as a source for the panel without those corrections being noted beside it.

## Standing and framing (F)

- Nothing in N1 to N5 or RESULTS is presented as adopted or as a ruling. Will's direction is recorded as a paste, not typed words, with its unknown authorship stated in the ledger row. Good. The row is uncommitted (M4).
- The mapping to the theory's terms is attributed to the worker session in N1, N5 and RESULTS. Good.
- Will's click is recorded as a click with its label ("Yes, record and stop") in N4. I checked the label against the hand-over and the protocol, not against the transcript, which I did not open.
- Nothing reads as activation or measures it. No meaning is proposed for anything he is holding. RESULTS section 4 leaves the choice between counting energy and counting arrivals to him.
- From the unsettled list: the after-the-fact number is not presented as settled, but N1's "+0.2" sits next to it unmarked (M5). Test B is not used. The evidence sheet's wording is taken over in part without the review it lacked (above).

## Accepted wording (if applied verbatim, no further review is needed beyond a diff check)

**N1.**
> *Added 2026-11-13 (agent-written; session `e13cf057`, tracker #198, on Will's pasted direction):* with two qualifications, both from a worker session whose notes are held and not adopted (`research/handoffs/measurement-pass-20261112/`). (a) One test has been run. The rest curve of the plain hardening law (C-045 item 1) was tested once on a public record of rain applied to plots at set rates. The plan was written before the data were opened, and four rules were then fitted to the table's layout before, by that session's account, any outcome was computed (the files cannot show the order); under the plan exactly as first written it could not say. The planned verdict went against the law. On the 55 of 276 experiments (14 of 23 sites) the measure could use, the observed rise in what the plots took in at the top rate, as a share of the rise the law predicted from each plot's first-run plateau, had median −0.11 (90% range from resampling sites −0.24 to 0.10, probably too narrow; 0 is a fixed capacity, 1 is the law). In mm an hour, over the 80 experiments with a usable top step, the law's median predicted rise was about 30 and the median observed rise about 1. This outcome is what the plan named as the expectation of ordinary soil physics. The plots sent back more of the same starting rain in the second run than at the end of the first, and the planned measure mixes that difference with the effect of harder rain. Read from the second run's own first step instead, the index is about +0.2 (32 experiments, range −0.11 to 0.62) and the same rule returns "undecided"; a related reading inside the second run alone gives between about 0.08 and 0.18 and is unsettled. Whether that difference is a change in the plots or first runs not yet at rest, the record cannot say. The verdict survives a 5% error in the recorded top rates and fails if they are 10% too low. The mapping from plot, rain and soaked-in water to place, arrival and store is that session's: no record names such an application, and C-045 calls each of its laws one member of a family, not a law of the theory. Rerun by this session with the same numbers (`records/runs/20261112-measurement-handover-intake/`). (b) One test was piloted and not run: that session's version of C-040's test, on one online encyclopedia (40 articles). Of 833 arrivals of the kind it needs, 3 were sent back by an ordinary editor, so as written it cannot be decided there at a responsible size; no comparison was made. None of the three tests named in question 1 has been run for this theory.

**N2.** As drafted, with "piloted C-040's test" changed to "piloted its own version of C-040's test", "where it cannot be decided" to "where as written it cannot be decided", and "with a change between the two runs taken out" to "read from the second run's own first step".

**N4.**
> *Added 2026-11-13 (agent-written; session `e13cf057`, tracker #198):* the design has since been piloted once, in a version written by the measurement session, on one online encyclopedia's edit histories (40 articles drawn at random on one day; its notes are held at `research/handoffs/measurement-pass-20261112/` and not adopted). No comparison was made. Among arrivals by editors established at the article (registered, at least three earlier arrivals there) that displace 1 to 30 words, 3 of 833 were sent back by an ordinary editor, so on that record the test as written cannot be decided at a responsible size. That instance was stopped in that session on Will's click "Yes, record and stop", which left widening the test or trying another record to his word. The design as stated here is not closed. The pilot suggests one more thing to hold fixed: in that record the share of arrivals sent back by an ordinary editor varied about tenfold with who brought them (for arrivals displacing 1 to 30 words, from 0.5% for editors established at the article to 5.8% for unregistered ones; 0.5% to 12% across all sizes), before anything about the place was asked. That is the session's observation from 40 articles, an order of magnitude and not a finding about the theory.

**N5.** Replace "at its plateau the second run sent back a share 0.11 higher than the first" with "at the starting rate, on the plateau of its first step, the second run sent back a share 0.11 higher than the first run's plateau", and "Neither result touches" with "Neither result counts against".

**RESULTS section 2.** Points 2, 4, 5 and 6 and the crude-reader line as in M3, M5, M7 and M8, or a dated note under the section pointing to this review.

Conditions before any note goes in: the held source exists at the cited path (#199); `DRAFT-NOTES.md` as revised and the ledger rows are committed; the commit is named when the notes land.

## What I did not check

The Lean build and axiom reports (I read statements only; C-045's "proved" rests on its own earlier review). The transcript, so the click labels were checked against the hand-over, not against his clicks. The checker's +0.20 from 32 experiments (not recomputed; only the crude 0.18 on 55 was rerun). The after-the-fact number and its reconciliation. Test B. The site-resampling ranges beyond the byte-identical rerun. The data paper, Stone 2008, Halfaker 2009, the scout, the Langmuir sources, the evidence sheet's main table. The encyclopedia pilot's counts (taken from the protocol; its raw archive was not opened). Whether the generator's made-up worlds resemble real soil.

STATUS: tracker #198 (and #197) reviewed at `a541c995` plus untracked `DRAFT-NOTES.md` sha256 `fb42bfdf...`; verdict pass with changes (13 findings).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `a541c995`, plus the untracked `DRAFT-NOTES.md` at sha256 `fb42bfdf…` (tracker #198, #197). The fixes are in `ee4753be` (the held source with its provenance note) and `d8524175` (the dated notes "in the reviewer's accepted wording"). The panel brief and the formal statement were read with `git show b7a8733e:`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| N1 wording (covers M1, M2, M3, M5, M6, M9, M12) | closed | The accepted wording is in `records/runs/20261111-defense-prior-art/PANEL-BRIEF.md` character for character. The line adds the lead-in "- Nothing has been tested on real records. " before it, which is the existing list item it qualifies. |
| N2 (M3, M9) | closed | `records/runs/20261111-formal-edition/FORMAL-STATEMENT.md` has "piloted its own version of C-040", "where as written it cannot be decided" and "read from the second run's own first step". The old phrases have 0 hits. |
| N4 (M4, M9) | closed | The accepted wording is in the C-040 record character for character. |
| N5 / M11 | closed | C-045 has "at the starting rate, on the plateau of its first step, the second run sent back a share 0.11 higher than the first run" and "Neither result counts against". "touches" has 0 hits. |
| M4. Pointers and records | closed | `research/handoffs/measurement-pass-20261112/` exists, with `CHECKSUMS.sha256`. `DRAFT-NOTES.md` was committed in `ee4753be`. The ledger row `dec-20261113-measurement-proposals-go-ahead-pasted` is in `research/history/decisions.jsonl`. |
| M7, M8, M13 (RESULTS §2) | closed | `RESULTS.md` line 26: "Corrections after the independent review (added 2026-11-13; … findings M2, M3, M5, M7, M8, M13)". |
| M10. STATUS notice | closed | The `STATUS.md` notice says the C-045 note "went in before the review, on your direction, and was corrected on two phrases after it". |
| Evidence sheet | closed | The held source's provenance note has "Corrections to read beside these files", citing M1 to M3 and the evidence-sheet section. |

RECHECK: 0 open
