# Results: taking in the measurement session's hand-over (tracker #197)

Agent-written 2026-11-12 by the Claude Code session `e13cf057`. Not independently reviewed. Nothing here is adopted, and no record, panel brief or theory text was changed. Everything in the hand-over is a worker session's findings; what follows is this session's reading of it. The hand-over folder is outside the repository (path in `brief.md`); file names below are relative to it unless they start with `records/` or `theory/`.

## 1. What was read

`HANDOVER.md` in full; `rain/RAIN-TEST-RESULT.md`; `SURFACE-TEST-PROTOCOL.md` from "The pilot: the result that matters" to the end; `scout2/SCOUT2-RANKING.md`; `PANEL-EVIDENCE-SHEET.md`; `rain/CHECK-rain-result.md`; `rain/rain_run.py` in full and the first 284 lines of `rain/rain_test.py` (every function the real run uses; the made-up-experiment generator below that was not read). Not read: the transcript, the reviews, the scout's six notes, the first-pass files. A true-or-false scan of all 590 files for key-like strings found four, all under `scratch-copy/`; none was opened.

## 2. The rain-plot check

**The verdict reproduces.** The two scripts read one table and print; they open nothing else and use no network. Run on a byte copy of `rain/` (hashes of the two scripts and the table match the session's frozen list):

- `rain_test.py selfcheck`: passed (`check/rain_selfcheck_tail.txt`).
- `rain_run.py rain`: identical, line for line, to the session's saved `rain_result.txt` (`check/rain_run_rerun.txt`). Test C: "does not rise", index −0.108 (range −0.237 to 0.101), 55 experiments at 14 sites. Test B: "undecided". Under the plan as first written: "cannot say".
- A crude reader of my own, sharing no code with the session's and with no "settled" rule (`check/crude.py`, `check/crude_output.txt`): index −0.10 anchored on the dry run's plateau (103 experiments), and +0.18 anchored on the wet run's own first step (55 experiments). These match the session's −0.11 and its checker's +0.20.

**What I think it is worth.**

1. *As a demonstration it is solid.* A test of a kind the records name was written down first, run once on a public record with identical arrivals, and came out against. That answers "can these tests be run, and can they fail": yes.
2. *As evidence about one law it is real but narrower than its headline.* What it counts against is one formula: the rest curve of C-045 item 1 (rate taken in at rest = I/(1 + I/m)). The planned measure mixes two things, as the session's own checker found: the plots take in less in the second run at the same rate, and the rain then gets harder. With the first removed, the plots show about a fifth of the rise that formula needs and the same rule returns "undecided". Both readings agree that the rise is far below the formula's; neither shows it is zero.
3. *As evidence about the theory it carries little weight either way.* The mapping (plot as place, rain as arrival, soaked-in water as store) is the worker session's; nothing in the theory names soil as an application, and C-045 says of itself that each law in it "is one named member of a family, not a law of the theory".
4. *The cleaner sign against "one rest" is one the plan only described.* At the same rate, the second run's plateau share sent back is 0.11 higher (0.08 to 0.14, 73 experiments). Under any law in C-045 items 1 and 2 with the light held fixed, the same rate gives the same rest. Either the plots had not reached rest in 45 minutes, or something slower than the one store is at work. It was not a planned test, so it has no verdict.
5. *My reading, not checked by anyone: the result does not reach C-045 item 2.* Item 2's law is ds/dt = k(1 − r(s))I − λs with any share r that never falls as the store grows. At rest the rate taken in is λs/k, and item 2 proves the resting store is larger under brighter light. So every member predicts some rise; only the plain member (r = s) predicts this much. A share that stays low until the store is nearly full and then climbs steeply gives a rise as small as one likes, and a fixed capacity is its limit. The plots look like that kind of member. This is a statement that could be proved (how fast the rate taken in at rest can rise with the light, in terms of how steep r is); it is not proved.
6. *Limits I would not let a panel sentence outrun:* 55 of 276 experiments usable, the ones that settle fast; holds at a 5% error in recorded rain rates, not 10%; the order "rules fitted, then outcomes" rests on the session's word; nearly half of consecutive readings are equal; soil wetness was not measured; one record, one kind of ground.

**Corrections after the independent review (added 2026-11-13; `review.md` in this folder, findings M2, M3, M5, M7, M8, M13).** The points above are left as first written; these correct them.

- *The crude reader.* Its −0.10 and +0.18 lie close to the session's −0.11 and its checker's +0.20, on different sets (103 and 55 experiments, with no "settled" rule). They support those figures; they do not reproduce them.
- *Point 1.* "Written down first" is true of the plan and not of the four rules fitted to the table's layout afterwards; that those were fitted before any outcome rests on the session's word.
- *Point 2.* "About a fifth" should be "between about a tenth and a fifth", and "far below the formula's" holds for the medians only: the range of the second reading reaches 0.62. The hand-over's "about 32 predicted, about 1 observed" is from 80 experiments, not the 55 behind the index; on the 55 the medians are about 41 and about −5.
- *Point 4.* "The cleaner sign against one rest" overstates it. Not being at rest is the plain law's own transient and no departure from it, and 43 of the 73 experiments behind the gap fail the plan's guard against a first run still creeping upward. The gap is a sign against "these plateaus are rests of one unchanged store". And "something slower" is too narrow: a change in the plot between runs is another reading. The reviewer checked that the two starting rates agree within 2%, and that the session's own made-up one-rest world gives a gap of −0.03 to −0.05 through the same pipeline.
- *Point 5.* "Only the plain member predicts this much" is false: a constant share is a member and predicts more. "A fixed capacity is its limit" holds only for arrival rates above the store's capacity, and the limit is not itself a member. "The plots look like that kind of member" goes further than the data: the planned reading's median is negative, which no member predicts. What can be said is that the second-run reading lies in the range such members give. The question is now settled in Lean for rests (C-076, tracker #200).
- *Point 6.* "The ones that settle fast" is wrong for this test. The 55 are plots whose first run had flattened by its end and which send back little at the base rate; 41 of them fail the plan's own guard against a first run still creeping upward.

**The Langmuir note stays held (added 2026-11-13).** A source check (`LANGMUIR-SOURCE-CHECK.md` in this folder) found all three behaviours documented, but read the measurement papers as abstracts only, and found no source read in full that says the plain law is the exception or how common it is. The fetch tool also saved one paper's file to this session's tool-results folder outside the repository, against the brief's rule; it has not been deleted, since deleting is Will's to say.

## 3. Where the repository is out of step

Against the hand-over's section 5:

| The hand-over says | What I find | Agree? |
|---|---|---|
| The panel brief's line "None of these has been run on real records" needs a qualification | That sentence (`PANEL-BRIEF.md` line 82) is about three tests it has just named: the neighbour test (C-048), the loop-current test (C-046, C-050) and the sent-back test (C-040). None of those three has been run; the third was piloted and no comparison was made. So that sentence is still true as written. The lines that are now too broad are elsewhere: `PANEL-BRIEF.md` line 114 ("Nothing has been tested on real records"), `FORMAL-STATEMENT.md` line 195 ("Nothing here has been tested on real records") and the summary of the brief in `STATUS.md`. A test of C-045 item 1's rest curve has been run. | In substance yes; the place is different |
| The surface record's "sharpest design on file" came from the first pass and that design is now closed | `theory/conjectures/C-040-the-surface-ledger.md` line 36 states the design generally (edits reverted or kept, proposed changes rejected or merged) and ends "Nothing has been run on real records." What closed is one instance of it, on one encyclopedia, on Will's click "Yes, record and stop": 3 of 833 qualifying arrivals were sent back, so it cannot be decided there at a responsible size. No comparison was run, so the last sentence is still true. The design itself is not closed. Two things the record does not yet say: that it was piloted and where it failed; and that in that record how often an arrival is sent back varies about tenfold with who brings it, so the design's list of things to control for is short by one. | Partly: an instance closed, not the design |
| The store record's "Known law" note says item 1 is Langmuir's law "in the setting where it began", and there the plain law is the exception | The sentence in `C-045` is accurate as history. The scout's addition (on crystal surfaces most systems hold their share until nearly full, some follow the plain law, some take in more as they fill) is mostly at abstract depth; one case was confirmed in the paper. It matches what I recall of that field, which is not a source. A panel reading "the setting where it began" could take the plain law for the norm there. `PRIOR-ART.md` already carries the sharpest question on this ("Langmuir assumed identical sites that do not interact"). | Yes, once the sources are read in full |

What else I see:

1. `C-045`, "Why it matters for tests", first bullet ("two patches under the same arrivals converge to the same hardness") has now met a record in which the same arrival rate, repeated after a pause, was answered differently. The record carries no note of any test.
2. `C-040`'s pointer "Source of the design, unreviewed" is to a snapshot of the first pass (`records/runs/20261111-order-and-watch/snapshots/measurement-first-pass-20261111T2131Z/`). The hand-over says the first pass is superseded in parts.
3. The panel evidence sheet reports that others have run a sent-back test on an encyclopedia (the longer the displaced words had stood, the more often the edit was undone, with ownership measured separately). Neither `C-040` nor the panel brief mentions it. I have not read that paper.
4. The hand-over's observation 4 (two resting states under a steady feed, in two physical systems) bears on C-049 and C-052, which prove when a hardening patch in a loop has more than one resting state. `PRIOR-ART.md` lists no observed instance.
5. None of the hand-over is in the repository. The run that a panel answer would cite exists only in a notes folder outside it.

## 4. The five observations: which to look at

My pick is the third, then the second.

- **Third (arrivals that are sent back can still change the place).** The surface conjecture, in Will's words in the approved text, is about energy: what is not reflected is absorbed, and absorbed energy is work that changes the inside. The tests count arrivals, each either kept or sent back. In the three systems the scout names, an arrival that is sent back leaves something behind. Counted in energy that need not conflict with his sentence (an arrival can come back with less than it brought); counted in arrivals it breaks the session's "kept, not bounced" prediction. Whether the ledger is kept in energy or in arrivals decides what every surface test measures. That is his to say, and no record says it.
- **Second (the sign can depend on what arrives).** Every store law in C-045 makes the share sent back a function of the place's store alone. The encyclopedia pilot (tenfold by who arrives) and the one confirmed surface-science case both have it depend on the arrival as well.
- First: bears only on the "Known law" note above. Fourth: instances for C-049, as above. Fifth (one forgetting rate fits nowhere measured closely): bears on C-045 item 1's single λ; the rain plan's own test of it was undecided.

## 5. What I would propose (nothing is done; each needs Will's word where marked)

1. **A dated sentence in the three "nothing has been tested" places** (panel brief line 114, formal statement line 195, the STATUS summary): one test of the plain hardening law's rest curve was run on one public record by a worker session, with its verdict, its second reading and its limits; one pilot showed the surface test cannot be decided on one encyclopedia. *His word needed: the panel brief.*
2. **A dated note in C-040**: the design was piloted once and where it failed; the kind of arrival must be held fixed. *His word needed if he counts the records with the theory text; otherwise a dated note is bookkeeping.*
3. **Two dated notes in C-045**: under "Known law", that in its home setting the plain law is one of three behaviours on record, after a source scout has read the sources in full; under the tests, the rain run with its limits.
4. **An independent review before any of that wording goes in**: of the rain result's wording, of the evidence sheet's rain section (which the hand-over says was not reviewed), and of points 4 and 5 in section 2 above.
5. **Pin the hand-over's working files in the repository as a held source**, with hashes: the note, the rain folder with its public-domain table, the evidence sheet, the scout's ranking and verification, the surface protocol with its reviews. Not the transcript (it holds a contact address he typed) and not `scratch-copy/`.
6. **Enter his typed words from that session in the ledger**, by script from its transcript, leaving out the contact address; his clicks as clicks.
7. **One small formal piece**: the statement in section 2 point 5, as a Lean theorem beside C-045 item 2, so that "the result goes against the plain member and not against the family" is a proved sentence or a refuted one.

Not proposed: any new test on real records. The hand-over ranks three candidates; data access for the first is unverified.

## 6. Left unsettled by the hand-over, and still unsettled

The rain test's after-the-fact number (two codes disagree: about 0.18 against about 0.08 of the law's rise). The last fixes to the encyclopedia reader, never looked at a third time. The scout's claims, mostly at abstract depth. Data access for the yeast panels and the seed plots. The wording of the evidence sheet's rain section. Test B's prediction, recomputed by no one but its author. I checked none of these.

STATUS: done for steps 1 to 3. Independently reviewed 2026-11-13 (`review.md`: pass with changes, 13 findings); corrections noted under section 2. Proposals 1, 2, 4, 5, 6 and 7 acted on under tracker #198 to #200 on Will's pasted direction; proposal 3 in part (the same-rate note is in; the Langmuir note is held).
