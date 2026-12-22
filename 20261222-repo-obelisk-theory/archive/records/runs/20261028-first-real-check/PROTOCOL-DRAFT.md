# Protocol draft: the first real check, re-scoped to the runs that exist (tracker #85)

```text
NOT IN FORCE. A draft frozen for review, not a protocol anyone may run. It comes into force only on Will's word,
after starscream's review, and after the decisions in §0 are made. No reader call, language-model call, web
request or spend was made in writing it.
errata: starscream's review (review.md, PASS WITH CHANGES, F1-F10) applied in place; each change is marked
[F<n>]. No script rerun; errata85.py (new, reads runs85.json only) gives the one new number ([F9]).

tracker: #85   owner: quintus-prime   reviewer: starscream (as the issue names; never the owner)
worktree: .claude/worktrees/obelisk-head-2-a53011, HEAD 675bdb3; nothing committed by the owner
depends on Will, before any reader call (plain-word versions in RESULTS.md §6):
  - spending: the call ceilings in §7 and the route that pays for them;
  - reader protocol D1 (how the Claude reader is run): needed by every step;
  - reader protocol D3 (ceilings on calls, money and time): replaced for this check by §7, which needs his word;
  - reader protocol D4 (the reference text): the whole Constitution as signed is assumed (its default); Will
    has not answered it, and it is put to him (RESULTS §7) [F4];
  - reader protocol D5 (what one placed thing is): this check needs D5's ALTERNATIVE, one writer's stand on one
    subject followed across his dated essays; the default (each paragraph its own thing) cannot carry it;
  - reader protocol D7 (how a paragraph asking for change is measured): the departure signs mean different
    things under its two options; the option in force must be fixed before any read;
  - reader protocol D2 (the second, non-Claude model): needed only by the optional replicate (§5.4) and by
    the single-writer route's later steps (§8), not by the direction check alone;
  - reader protocol D6 (outside check of the word lists): not needed (the lexical control is not used);
  - the conversion from reader numbers to distances on the cone (#43 SCOPE §7 question 5), or the choice to
    spend these essays (§2.4);
  - the look-counting rule (head's queue item 34; its wording is #86's) and what "five looks in a row" counts
    (#43 SCOPE §7 question 6): under §2.4 (a) both are settled BEFORE any read; under (b) neither is needed,
    because the single-writer route then has nothing to read [F3];
  - the proposed change to #58's definition of an essay's error (§11): a separate question for Will, not part
    of this protocol [F2].
inputs read: CLAUDE.md; MEMO.md (§1 and addenda); #81 RESULTS.md and corpus-metadata.json; #82 RESULTS.md §7;
  #50/#58 BLUR-STUDY.md (§2-§7, Addendum A); #43 SCOPE.md; #64 SCOPE-V2.md; reader protocol v3.7;
  theory/APPROVALS.jsonl W-030 to W-035 and W-040.
code: runs85.py (stand lists, readings, call counts; output runs85-output.txt, runs85.json); errata85.py ([F9]);
  signtest85.py and
  signtest85b.py (the verdict rule on already-classed declared score tables; outputs beside them);
  predictions85.md (written before each script's first run, scored after). The classing code (look error,
  thresholds t) does not exist yet; step 0 must write and test it [F10].
```

## 0. What this is, in one paragraph

Two checks on real dated essays, in a fixed order. **First, the direction check:** across successive dated
essays of one writer on one clause, do the reader's placements move toward fitting the Constitution's text
(departure falls) and toward the concrete (height falls) more often than away? It needs only successive pairs,
no conversion between the two measures, no clock and no hundredth, so every run of two or more essays counts.
**Second, and only if the first passes and Will separately approves the spend, the single-writer checks:**
the per-stand motion and drift checks of #43 and #64, the settler tests of #76 and #78, and the lone-cell
check of W-035, on the six runs with four or more looks (one with six). The population test of many writers
(#64) is not part of this draft: by #81's count this collection cannot supply it. [F1] The direction check
first passes the reader protocol's own reader gate (§6 step 1b); its verdicts name the reader ("the essays, as
this reader placed them, ..."), because a reader can produce them as well as the writers. [F2] The direction
check uses #58's definitions as frozen; a proposed change to one of them is carried separately in §11.

## 1. Rulings that bind, quoted from `theory/APPROVALS.jsonl`

- **W-030**, Will's words "okay agreed". Its recorded scope, word for word:
  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest'
  > as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing
  > more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is
  > labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic
  > limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient,
  > or gradient scaled by departure) and whether activation enters at all stay explicit declared choices,
  > activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The
  > drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as
  > well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed
  > before any run.
- **W-031**: "Keep the tent as the working default; let a test on real motion decide the drawing."
- **W-032**, "Ok", to "positions known to a hundredth of the cone's height; three hundredths only with five
  looks in a row." It binds the single-writer route (§8). The direction check uses no positions at that
  precision and does not claim the bar.
- **W-033**, "go", to "let it use speed, but report the route-only answer beside it every time, so we always
  see how much rests on our speed choice." Binds §8. The direction check uses neither speed nor route.
- **W-034**, "we can determine later": activation stays out.
- **W-035**, "ok", to "lone cells only for the first real-motion test, since one cell already decides the
  drawing at a hundredth of blur, and pairs come afterwards as their own test with their own budget." Binds §8.
- **W-040**, "The four": the drawings in play are the tent, the own-distance drawing, the slid cone and the
  blade. [F6] Under the three drawings the package draws (the tent, the own-distance drawing, the slid cone),
  our rule moves a lone stand only inward and downward (#58 A.1, "all three drawings", from the equations), so
  the direction check is the same under those three. The blade is listed but unbuilt (#80) and no carrier
  defines it, so what it requires of the signs is unknown until it is defined. The single-writer route can
  compare only the three; every report names the blade as listed and unbuilt.

**The premise this check tests.** W-030 makes the motion rule ours and "not a claim about real systems";
W-031 lets real motion decide the drawing. Between them sits a premise no ruling states: that real stands move
by our rule at all (#52 AUDIT item 1). The direction check is the cheapest evidence on that premise and on
nothing else.

## 2. Inputs pinned

### 2.1 Source and metadata
- Source: The Founding Reader tools, `source_version` **founding-source-1.4a74854da765**. Step 0 stops if any
  tool call returns another version.
- Metadata: `records/runs/20261027-corpus-count/corpus-metadata.json`, sha256 `0f6d08b556f1…c760`, git blob
  `26722a1a`; read through `count81.py`, sha256 `822161b18614…34d0`, blob `0a11c850`. `runs85.py` checks both
  hashes and stops on a mismatch.
- Documents: the 70 listed in Appendix A, by `document_id`, with the dates the tool gives (`date_used`). No
  other document is read. 32 are core (in a stand with four or more dated essays), 38 are widening.

### 2.2 Reader protocol and study designs
- Reader protocol **v3.7**, `records/runs/20261022-ratification-reader/PROTOCOL.md`, sha256 `d5fcfad3…e563`,
  blob `344bf84b`, last changed at `bdfd571`. Used: §2 (A), §4 (axis readings), §6.1 (prompt text, with the D7
  option in force), §6.2 (R1 verification), §6.3 (R2), §7.2 (blinding), §7.3 (blinding check), §10 (outage and
  resume rules). Not used: §3's topic table and keyword rule as the subject definition (§3 below), §5, §7.1
  sampling, §8, §9.
- `probes.jsonl` blob `7fdf2933` (anchors only, for §8).
- Blur study and sign test: `records/runs/20261027-pairwise-reader/BLUR-STUDY.md`, sha256 `90144726…b2d5`,
  blob `f970acc8`, last changed at `3c81592` (§3 steps, §5, §6, Addendum A.1-A.3).
- Scopes: #43 `SCOPE.md` (§1.1 the motion reading, §2.4 blur parts, §2.5 the bar) and #64 `SCOPE-V2.md`
  (§3.3 loneness, §3.5 symptom, §3.6 checks W, M, G1, G2 stand by stand, §4 order).

### 2.3 Code the single-writer route would use (git blobs at 675bdb3)
`package/src/obelisk/flow.py` e95d5338, `drawing.py` f1c47970, `geometry.py` bfa15e79, `regions.py` 6fff659e,
`cells.py` d38ca69a, `worlds/flow_world.py` f2e499c7; `records/runs/20261024-ident-protocol/lik.py` c94086e7;
`20261027-real-motion-scope-v2/pilot64.py` e63ac53f; `20261027-mixed-populations/mixed74.py` b297c4d9;
`20261027-settler-test/settler76.py` 640c9795; `20261027-six-looks/six78.py` f587a66b;
`20261027-uneven-spacing/uneven82.py` 4be775f5; the sector grid blob `5ec09901ab51` as those runs asserted.
The direction check uses none of these: its arithmetic is `signtest85.py`'s `verdict`, to be wrapped by the
analysis script whose hash step 0 records.

### 2.4 Reading before the conversion is fixed (a decision, not a default)
BLUR-STUDY §2 and §6: no motion look is read before the conversion to cone distances is fixed, because a
look's direction together with the conversion nearly picks the drawing (#43 §2.3). The direction check prints
no step size and no split between inward and downward moves, but its reads are the looks themselves. So one of
two must be chosen before step 1:
- **(a)** the conversion and at least two alternatives are declared and committed first, and the four rules
  (which stands, which essays are looks, where a subject ends, which date counts; §3-§4 here) are frozen.
  [F3] "Which essays are looks" includes the look-counting rule: under (a) the wording Will approves under
  queue item 34, and his reading of "five looks in a row", are fixed and committed before step 1, and the
  single-writer stand list is computed from them at step 0. Then these essays may later count in the
  single-writer route; or
- **(b)** the essays read here are **spent**: they may not enter any later motion decision. On this
  collection that leaves the single-writer route nothing to read. [F3] So under (b) a WITH opens nothing on
  this collection, and the only outcome that changes anything is an AGAINST, which closes the route for stands
  so defined as this reader places them (§5.3, [F1]). Under (b) the check buys only this: whether this reader,
  on clause-linked essays, places a writer's successive essays our way at all, as input to whether a reading
  plan for a larger collection (#84) is worth building.

Drafted pick for the head [F3]: (a), if Will is willing to fix the conversion, the look-counting rule and the
reading of "five looks in a row" now. If not, do not spend on this collection yet: under (b) a pass leads
nowhere here and the likeliest result, an AGAINST, is as much about the reader as the writers (§9). The earlier
sentence, that the check "is worth having either way", is withdrawn: it was asserted, not argued.

## 3. Subject and stand (editorial metadata, named as such)

- **Subject = a clause, by the collection's own links.** A document addresses a clause when the Founding
  Reader's `addresses-provision` link from it anchors that paragraph of `constitution-1787`, counting anchors
  listed as omitted from display (#81's primary reading, its D1). These links are **the collection editors'
  selection, editorial metadata, not a reading of the text and not the reader protocol's keyword rule.** They
  are sparse for the opponents (#81 F2).
- **Writer** = the tool's attribution string (#81's W1): Hamilton, Madison and Jay apart; pen names as given;
  disputed numbers under the attributed author, flagged.
- **Stand** = (writer, clause). Two stands of one writer with identical essay lists are merged into one stand
  carrying all their clauses (five merges; runs85-output.txt). Grain: clause (governing). The section grain is
  the alternative; it adds 12 essays and is not bought by this draft.
- **What this definition cannot show:** that a stand is one object across its run. A clause link can cover a
  passing mention (Federalist 10 is linked to apportionment); #43 found Brutus moving between clauses inside
  one run. An AGAINST can therefore come from the subject being too broad, not from the writer (§9).

## 4. Looks, paragraphs and the three readings

- **Date** = the tool's `date_used` (publication date; the Federal Farmer's letters by their own dates; the
  Federalist's last numbers by the book date). Essays of one stand on one date make one look.
- **Paragraphs of an essay** = its paragraphs that pass the reader protocol's §3 condition 3 (60-350 words after
  blinding; not more than half inside quotation marks), at most 15 per essay, chosen by `random.Random(1787)`
  over the sorted unit ids when more pass. Counted mechanically at step 0 with free Founding Reader calls, which
  are tool calls, not reader calls. Every essay is read the same way whichever stands it belongs to.
- **A look's place**, per coordinate, = the mean over its paragraphs of each paragraph's mean read. Height in h
  (score/10), departure in the reader's steps.
- **Alternative paragraph rule, printed beside, never governing:** for stands whose clause lies in a reader
  protocol topic (T1-T5), the subset of the same paragraphs that the §3 keyword rule assigns to that topic. It
  costs no calls. Executive vesting (const-p054), treaties (const-p063) and nine other clauses have no topic
  and no subset.
- **Three ways to count looks** (all from the same reads, so the choice costs nothing):
  - **A, every dated essay a look.** Windows = every pair of successive looks.
  - **B, a lone early essay set aside (#82's head's pick; the rule applied here, pending #86's wording and
    queue item 34):** the first look is set aside when the run has at least three looks, the gap after it is
    more than 14 days, and that gap is at least three times the longest later gap. Applied once.
  - **C, only bursts (the strictest):** any gap of more than 14 days is a silence; windows across a silence are
    dropped; a run's look count is its longest burst.
- **Governing:** the direction check uses **A**, because it fits no pace (the reason for B, a long silence
  matched by a free pace, does not arise) and it is the reading no pending decision changes. B and C verdicts
  are printed beside. The single-writer route uses **B** (§8). [F3] B as stated here is a stand-in: under
  §2.4 (a) it is replaced, before step 1, by the wording Will approves under queue item 34, and the
  single-writer stand list is computed from that wording at step 0. No list is recomputed after any read.
  Under (b) the single-writer route has nothing to read and no rule is needed.

## 5. The direction check

### 5.1 Reader and prompt
R1 (Claude), run by the D1 route, verified on 3 recorded calls (§6.2 of the reader protocol) before any scored
call. Prompt: §6.1's text for the D7 option in force, one blinded paragraph per fresh call, with the provision
slot filled by every clause unit that the essay's links anchor (an essay linked to several clauses shows all of
them; a deviation from the reader protocol's topic table, declared here). Only HEIGHT and DEPARTURE enter the
check; KIND, LG, IO, STANCE are logged.

### 5.2 Reads
- **Jitter sample:** J = 50 paragraphs, drawn before any call by `random.Random(1788)` from the step-0 paragraph
  list, alternating defender and opponent essays; each read **5 times**.
- **Every other paragraph read once.**
- The pooled re-read variance per coordinate is taken from the jitter sample, at its one-sided 95% upper bound
  (chi-square on its 4J degrees of freedom), so that an underestimated jitter cannot manufacture moves
  (signtest85 B2, B3).
- [F8] **What the 200 repeat calls are for.** Under #58's frozen definition (§5.3) a look's error is the re-read
  jitter only, and a paragraph read once takes the pooled re-read variance; the jitter sample is its only
  source. Without it no threshold t can be computed, so the 845-call form (every paragraph once, no repeats) is
  not a valid form of this protocol. It would become one only under the proposed change of §11, where the
  look's own paragraph spread carries the error; the sample would then serve the A.1-literal verdict printed
  beside, and the dither check the single-writer route needs (#64 (a1)). Both costs are in §7.
- [F9] #58's read counts (core 5 times, widening once) applied to this draft's set are costed in §7 for
  comparison; they buy tighter look places and the single-writer route's first step.

### 5.3 Classing and verdict (#58 A.1; thresholds unchanged)
- **A look's error, frozen as #58 A.1 item 2 defines it [F2]:** se² = Σ over its q paragraphs of (read
  variance) / (reads · q²), the re-read jitter only; a paragraph read once takes the pooled re-read variance of
  §5.2 at its upper bound. [E3] *A reading of A.1 chosen by the head between two (#88's reviewer: on A.1's plain wording each paragraph's own variance is the other reading; the effect is about 1% of a look's error in this design); it goes to Will with the question on the frozen error rule, queue item 36:* a paragraph read several times (the jitter
  sample) also takes that pooled variance, the variance pooled across all the repeats at its upper bound, not
  its own variance, because the scores are whole numbers and five identical reads of one paragraph would
  otherwise give it zero error. The look's own standard error (the spread of its paragraph means over √q) is the
  **proposed change of §11**: computed and printed beside, never governing. [E2] For a look of fewer than two
  paragraphs the §11 error is not computed and the reading printed beside says "not available" for every window
  that look enters; the governing A.1 error is unaffected (it needs only the pooled variance). *Consequence, stated in advance:
  under the frozen definition, essays that mix general and particular paragraphs make still writers read as
  moving; with a paragraph mix of sd 0.15 that gives AGAINST in 68% of tables where every stand is still and
  the rule holds (signtest85b; 74% on the real look sizes, review probe). This is one reason an AGAINST names
  the essays and the reader, not the writers (below).*
- **A window** on each coordinate: falls if Δ < −t, rises if Δ > +t, still otherwise, with
  t = max(1.96 √(se₁² + se₂²), one step / min(q₁, q₂)), one step = 0.1 h or 1 departure step.
- **Classes:** moved if either coordinate falls or rises; with the rule if moved and neither rises; against
  if moved and either rises. Distinct windows are counted once (a window shared by two stands counts once:
  61 distinct windows under A, 58 under B, 41 under C).
- **Verdict** (W = all windows, M moved, C with, V = M − C):
  - **NO COUNT** if M < 8.
  - **AGAINST** if V/M ≥ 0.5 and the one-sided binomial P(X ≥ V; W, 0.10) ≤ 0.01. *The binomial counts V out
    of all W windows, because A.1's ceiling of 0.10 is stated per window ("the rule's share of windows against
    it"). Counting out of M instead calls AGAINST on a table where the rule holds and most stands are landed
    (T2; B1 15%, B2 54%).* With W = 61 this needs V ≥ 13 and V ≥ M/2. [F2] This is a clarification of #58's
    wording, which does not say what the binomial counts out of; it changes no definition.
  - **WITH** if C/M ≥ 0.75 and P(X ≥ C; M, 0.5) ≤ 0.05 (needs C ≥ 7 of 8, 9 of 10, 15 of 20, 23 of 30, 46 of 61).
  - **UNDECIDED** otherwise.
- **The verdict's words name the reader [F1].** AGAINST is reported as "the essays, as this reader placed
  them, moved the other way"; WITH as "the essays, as this reader placed them, moved our way (signs only)",
  never as a statement about the writers. Beside every AGAINST the report names three causes it cannot tell
  apart: the writers; the subject being too broad (§3); and the reader, either through a fixed per-essay offset
  (one that tracks an essay's length or vocabulary: an offset of sd 0.05, 0.1 and 0.2 h gives AGAINST in 18.5%,
  80% and 97% of tables on still writers, review probe_badreader) or through the paragraph mix under the frozen
  error (above). The gate of §6 step 1b catches a reader that misapplies the rubric to fixed texts; it cannot
  catch a per-essay offset, and height has no anchor gate at all. Printed beside, as a proposal and never a
  stop: the Spearman correlation, over moved windows, between each window's change and its change in mean
  paragraph word count.
- **Printed:** W, M, C, V pooled, per side (defenders: Hamilton, Madison, Jay; opponents: Brutus, Cato, the
  Federal Farmer) and per stand. A side's own verdict is computed where its M ≥ 8, and a side's AGAINST is
  reported as such beside a pooled WITH (T8). The pooled verdict without Hamilton is printed beside (he holds 33
  of the 61 windows).
- **Two bits per coordinate, printed as pass or fail only** (no counts, no ratio; the ratio of inward to
  downward travel bears on the drawing, A.1 item 5): the inward bit passes if, among windows moved on
  departure, falls beat rises at one-sided p ≤ 0.05; the downward bit likewise on height. They never change the
  verdict. They change its wording: a WITH with a failed inward bit is reported as "with our rule on height
  only; departure not shown to fall", and likewise for height (T4 is the adversary: every window falling on
  height, departure never moving, is a WITH under A.1's rule). *Flagged for review: two bits leak little, but
  they are more than A.1 printed.*
- **Not printed:** any look's mean position, any step size, the split of moved windows by coordinate.

### 5.4 Optional, each a separate approval
- **Date probe (A.3)** by R1: one call per paragraph (845 at the cap). Without it a WITH cannot rule out a
  reader whose placements drift with the date it infers.
- **Second reader replicate** (needs D2): the same reads by R2 (1,045 at the cap); the verdict is computed for
  each reader and reported side by side; neither overrides the other.

## 6. Order, ownership and stops (frozen)

0. **No reader calls.** Commit this protocol (in force), the analysis script with its sha256, `signtest85.py`
   as the verdict code, the predictions (§9, filled in) and the decision of §2.4. Fetch the 70 documents'
   paragraphs with the Founding Reader (free tool calls, capped at 2,000, logged with hashes; stop on another
   source version); apply condition 3 and the cap; blind (§7.2); run the blinding check (§7.3 of the reader
   protocol). The analysis script must reproduce every verdict of `signtest85-output.txt` and
   `signtest85b-output.txt` before any call; otherwise stop. [F10] The classing code does not exist yet
   (`signtest85.verdict` takes tables already classed): step 0 writes it (each look's error under the frozen
   definition and under the §11 proposal, the pooled jitter's upper bound, the step floor, and the §11 error's
   rule for a look of fewer than two paragraphs [E2]),
   commits it with its hash, and tests it on paragraph-level synthetic inputs: it must reproduce
   `signtest85b-output.txt` and the review's `review-probe-probe_ownse.out` and `review-probe-probe_badreader.out`
   within their Monte Carlo error. [F3] Under §2.4 (a), the look-counting rule and the reading of "five looks in
   a row" are committed here, before step 1. The step-0 paragraph count replaces the ceiling
   of §7 in the cap, and stops the check if it exceeds the ceiling Will approved.
1. **Verification:** 3 R1 calls (reader protocol §6.2). From their latency, project the running time; if over
   80% of the time cap, stop before any scored call.
1b. **Reader gate [F1]** (reader protocol §5.3, under the D7 option in force): the 12 departure anchors (G0;
   up to 3 prompt versions under that protocol's §10 rules, at most 36 calls) and its 28 departure probes (28
   calls). **Stop before step 2, with no essay read, if G0 fails (an anchor out of range) or the stance-diagnostic
   verdict fails** (departure would then not mean fit with the Constitution, §4 of that protocol). The ordering
   verdict and the direction anchors are reported only (a reader working as intended passes the ordering verdict
   about one time in four, by that protocol's guess). At most 64 calls.
2. **Jitter sample**, 250 calls, dispatched first, so a later stop leaves it whole.
3. **Single reads** of every other paragraph, dispatched in an order fixed at step 0 (essays shuffled by
   `random.Random(1787)`, paragraphs in order within an essay), one fresh call each, up to 4 in flight.
4. **Verdict**, pooled and per side, under #58 A.1's error (governing since [F2]), with B, C, the keyword subset
   and the §11 proposed error printed beside [E1].
5. Optional: date probe; R2 replicate (each after step 4, each with its own cap).

**Budget owner:** the head, on Will's approval; R1's calls charged to the D1 route, R2's to the D2 provider.
**Stops:**
- A failure at steps 0, 1 or 1b stops everything before any essay is read.
- **A call cap, a running-time cap or an outage unresolved in 7 days at steps 2-3 ends the check INCOMPLETE.**
  No verdict is computed on the survivors, nothing is replaced, nothing is rerun. Resume after a shorter
  outage continues the same step on the remaining items only (reader protocol §10).
- **Completeness:** a look counts only if every chosen paragraph has its reads; if fewer than 90% of the 61
  windows are complete, or the jitter sample is not complete, the verdict is null (INCOMPLETE).
- **The direction check is the shared baseline for everything after it.** INCOMPLETE, NO COUNT, AGAINST or
  UNDECIDED blocks the single-writer route.
- **[F5] What a WITH opens, fixed now.** An **unqualified WITH** (both bits pass; no side's own verdict is
  AGAINST; the verdict without Hamilton is still WITH) lets the head put §8 to Will as a separate spend. A
  **qualified WITH** is any other: height only or departure only (a bit fails); a pooled WITH beside a side's
  AGAINST; a WITH that becomes UNDECIDED or worse without Hamilton. It is reported to Will as qualified, with the
  qualification in plain words, and the head does not propose §8 on it. None of them, qualified or not, opens
  §8 without Will's own word. Under §2.4 (b) no WITH opens anything on this collection [F3].
- A stop of the optional steps nulls only them.
- The key joining placements to writers and dates is joined only at step 4, so the timing of a stop cannot
  select which windows survive.

## 7. Budget (counts from `runs85-output.txt`; units as the reader protocol states them)

Paragraph ceiling: every paragraph of every essay, at most 15 per essay (the governing rule's ceiling; condition
3 can only lower it). Beside it: every paragraph uncapped, and #43/#64's planning figure of 6 per look.

| | at most 15 per essay | every paragraph | 6 per essay |
|---|---|---|---|
| paragraphs, core / widening | 366 / 479 | 393 / 599 | 191 / 223 |
| reader gate, step 1b (anchors up to 3 versions + 28 probes) [F1] | ≤ 64 | ≤ 64 | ≤ 64 |
| **direction check, this draft (once + J = 50 re-read 4 more)** | **1,045** | 1,192 | 614 |
| **direction check with the gate** | **≤ 1,109** | ≤ 1,256 | ≤ 678 |
| only under §11's proposed change: every paragraph once, no repeats [F8] | 845 | 992 | 414 |
| #58's read counts (core ×5, widening ×1) applied to this draft's set [F9] | 2,309 | 2,564 | 1,178 |
| a hybrid: #58's five-times rule applied to every run of four or more looks within #58's widening scope (stands in T1, T4, T5 only: 10 stands, 32 essays, 24 windows; errata85.py) [F9; recheck R1] | 1,118 | | |
| #58 exactly as written: five reads of its three named runs only (Brutus on the courts, Brutus on taxes, the Federal Farmer on the House), the rest once (the reviewer's recount) [recheck R1] | 890 | | |
| date probe, optional | 845 | 992 | 414 |
| second-reader replicate, optional (R2) | 1,045 | 1,192 | 614 |

Declared units (reader protocol v3.7 §10-§11): calls per reader against caps of 1,400 (R1) and 1,750 (R2);
about 1.54k input and 0.57k output tokens per single-passage call (its 1.9M and 0.7M over about 1,235 calls);
money only on the pay-per-use routes, at the prices it reports and has not verified. The direction check at the
ceiling is 1,045 R1 calls, 0.75 of the R1 cap, about 1.6M input and 0.6M output tokens: no extra money on the
subscription route (it draws on Will's usage limits), about $0.46 at the reported small-model prices or $9.14
at the mid-size model's; the gate adds at most 64 calls (about 6%) [F1]. **Ceilings proposed for Will:**
step-0 count + 15%, and never above 1,300 R1 calls for steps 1b-3; 3 hours of running time; $2 (small model) or
$15 (mid-size). [F9] #58 widened only to stands in T1, T4 and T5; this draft widens to every clause-linked stand,
because its subject is the editors' clause links (§3), not the reader protocol's topics. The single-writer route is costed in
§8 and RESULTS §4; it is not part of this ceiling.

## 8. The single-writer route (only after an unqualified direction-check WITH and Will's separate word [F5])

**Stands** (clause grain, reading B; Appendix B):
- **At four looks (6 stands, 2 writers, 28 essays as looks, 317 paragraphs at most):** Hamilton on taxing (7),
  Madison on apportionment (5 once Federalist 10 is set aside; numbers once disputed), Hamilton on armies (4 once
  Federalist 8 is set aside), Hamilton on treaties and appointments (5), Hamilton on necessary-and-proper with
  supremacy (one stand, 4), Hamilton on executive vesting (4). Madison on House elections drops to 3.
- **At six looks (1 stand):** Hamilton on taxing (7 looks; 8 essays). Under reading A Madison's apportionment
  run also counts (6); under C nothing reaches six.
- **Three hundredths** (W-032: "only with five looks in a row"): if that means five steps between six dated
  essays, as #29 measured, only Hamilton on taxing; if it means five dated essays, also Madison on
  apportionment and Hamilton on treaties. Every other stand must meet a hundredth.

**Steps:** #50's Route 1 on these stands' paragraphs, with the anchors of T1, T2, T3 and T5 (8 items;
executive and treaties have none and are pinned by PIN-R only, flagged): step 1 completed by 4 more reads of
each paragraph (the direction check read it once) and 5 of each anchor; steps 2-3 pairwise at m = 8 (or 16);
checks A and B; "stop, too blurry" as #50 §5. Only a "build" verdict leads on, through a pairwise-reader protocol
not yet written, to placements at the bar. Then, per stand, at σ_look's upper bound: W, M, G1, G2 stand by
stand (#64 §3.6, covariance-aware as its F5 requires); the settler test (#76 at four looks, #78 at six); the
own-target symptom reported, never used to drop a stand (#64 §3.5); loneness (#64 §3.3), which needs the
azimuth conversion and the meaning of "present", and here can be checked only against the stands this protocol
reads, so it can establish at most "lone among the stands read"; the twin (#64 S5); the timed answer with the
route-only answer beside it (W-033), for the three drawings the software draws, the blade listed unbuilt.

**Cost at the ceiling (R1 increment after the direction check):** 7,028 calls at m = 8 (12,748 at m = 16) for
the six stands; 2,082 (3,771) for the six-look stand alone. The second model's steps 4-5: 8,370 (six stands) or
2,416. Projection, outside #50's routes: placements at m = 32 would take about 35.2 N calls per reader, 11,440
for the six stands. A lower bound for the present reader's own route (averaging coarse reads, if they dither):
at least (s/b)² reads per look, 100 at a hundredth and 12 at three hundredths for a per-read spread s of 0.1,
before the paragraph mix, which re-reads cannot average away.

**What a single stand's answer is:** a drawing favoured for that stand, under our rule, the declared conversion,
the clock and lone cells; never a pooled claim about writers (the supply cannot carry one, #81), never "chosen".

## 9. Predictions (template, fixed now; numbers are filled at step 0 and committed before step 1)

**What follows from the equations and is not a finding:** under our rule a lone stand never moves outward or
upward under the three drawings the package draws (#58 A.1); the blade is listed but unbuilt and undefined, so
nothing is claimed for it [F6]. So the signs carry no information about which of the three is right; stands that
already fit the text sit on the surface and do not move (#43 §1.1).

**Expected outcome, owner's guess, written before any read:** [F2] revised now that #58's frozen error governs:
AGAINST 55%, UNDECIDED 25%, WITH 15%, NO COUNT 5%. (The first guess, 35 / 35 / 15 / 15, was made with the
proposed own-error form governing.) Reasons: most windows are Hamilton's and Madison's, whose descriptions sit
near the surface where the rule predicts stillness; essays on one clause still differ in how general their
paragraphs are, and under the frozen error that difference reads as motion with no preferred sign (signtest85b
(i): AGAINST 68% on still writers at a mix of 0.15; B6, B7 for signs at random); a reader's offset per essay does
the same (review probe_badreader); the opponents' 18 windows will often fall short of their own M ≥ 8 when read
once. So the likeliest AGAINST has a cause other than the rule, and the verdict's words say so [F1]. [F7] A WITH
would most likely come from height alone, from series whose earlier essays are more general than their later
ones (a series-level arc: the order of paragraphs within one essay cannot move a look's mean). When height falls
in 95% of steps, such an arc gives WITH in every table (B9, by construction); at 80% it gives WITH in 13.1% and
UNDECIDED in 86.8% (B8). So the inward bit is expected to fail if WITH occurs.

**What each outcome looks like, with W = 61 (reading A):**

| outcome | what the numbers must show | what it licenses | what it does not |
|---|---|---|---|
| NO COUNT | fewer than 8 of the 61 windows moved | this collection, read this way, cannot show whether stands move by our rule | that the rule fits or fails |
| AGAINST | V ≥ 13 and V ≥ M/2; the gate passed | [F1] the essays, as this reader placed them, moved the other way; the motion route is not pursued on stands defined this way (clause links, these looks) with this reader; the single-writer route is not bought | that the writers moved the other way: a per-essay reader offset or the paragraph mix also gives AGAINST; that real writers never settle; that a narrower subject or another reader would fail too |
| WITH | C/M ≥ 0.75 and binomial p ≤ 0.05 (C ≥ 23 of 30 moved, for example), with both bits named | the essays, as this reader placed them, moved our way (signs only); an unqualified WITH may be put to Will for §8, a qualified one only reported (§6) [F5] | which drawing; that the rule's speed, timing or path fits; anything about the opponents if their stratum is undefined; anything if the date probe was not run or found the reader guessing dates; under §2.4 (b), anything at all on this collection [F3] |
| UNDECIDED | anything else | precision work waits; reported with the counts | |
| INCOMPLETE | a cap, timeout or outage cut steps 2-3, or under 90% of windows complete | nothing | |

The single-writer route's predictions are written in its own commit before any of its reads, in #43 §5.2's form.

**Adversarial score tables the analysis script must reproduce before step 1** (signtest85-output.txt):
all still gives NO COUNT; a landed population with eight jitter moves gives UNDECIDED, not AGAINST; random signs
give AGAINST; height falling everywhere with departure never moving gives WITH with the inward bit failed;
departure falling with height rising gives AGAINST; 6 of 8 gives UNDECIDED and 7 of 8 WITH; a pooled verdict
over defenders all "with" and opponents all "against" does not hide the opponents' AGAINST (printed per side).

## 10. What it establishes and what it does not

- **A pass validates nothing.** WITH says only that the signs do not contradict the premise. A reader drifting
  with the date it infers passes; a series whose earlier essays are more general than its later ones can pass
  (in every table when height falls in 95% of steps, in 13% at 80%) [F7]; neither involves our rule. W-030's scope stands: the rule "is labelled ours and is not a claim about real systems".
- **A fail is narrow too.** AGAINST closes the real-motion route for stands defined by the editors' clause
  links, looked at essay by essay, as this reader places them [F1]; a narrower subject, the §11 error or another
  reader could be counted again.
- **It is not the population test, not a blur measurement and not a drawing decision.** Nothing in it
  touches the hundredth (W-032), speed (W-033) or loneness (W-035).
- **Its sample is two writers in most of its windows.** 43 of 61 windows are Publius (33 Hamilton's), all
  defending the clauses they describe; 18 are opponents'. The side split is printed because a pooled verdict
  can hide a side.
- **It is not empirical validation of Obelisk,** and success of the desk checks here is simulation success on
  declared score tables, nothing more.

## 11. A proposed change to #58, carried separately (not part of this protocol) [F2]

**What it changes.** #58 A.1 item 2 defines a look's error as the re-read jitter only. The proposal: a look's
error is its own standard error, the spread of its paragraph means over √q, which holds both the jitter and the
paragraph mix (#43 §2.4's within-look spread, which under the motion reading is noise in "where the stand is on
that date"). This changes what "moved" means: from "these paragraphs' placements changed beyond reader noise"
to "the stand's place, its paragraphs taken as a sample, changed". It is a change of shared semantics, so it is
the head's to integrate with #58 and Will's to decide, as its own question.

**What it fixes.** Still writers whose essays mix general and particular paragraphs (mix sd 0.15) read as
AGAINST in 68% of tables under the frozen error and in 0% under the proposal (signtest85b, q = 11); on the real
look sizes, 74% and 0% (review probe_ownse).

**What it costs.** Power against a rule that is false (looks moving at random in sign, 60% of looks, review
probe_ownse): AGAINST falls from 88% to 32% when the moves are one scale step, from 98% to 86% at two steps,
and from 98.5% to 95% at three. It also makes the 845-call form valid (§5.2, §7).

**If Will adopts it,** this protocol is reissued with it governing, rechecked, and the guess of §9 is rewritten
before any read. Until then the frozen definition governs and the proposal is printed beside.

## Appendix A. The 70 documents (pinned; paragraph counts from the metadata)

| # | document id | date used | writer (tool attribution) | paragraphs (metadata) | read at most (cap 15) | set |
|---|---|---|---|---|---|---|
| 1 | federalist-8 | 1787-11-20 | Publius (Alexander Hamilton) | 14 | 14 | core |
| 2 | federalist-10 | 1787-11-22 | Publius (James Madison) | 23 | 15 | core |
| 3 | federalist-12 | 1787-11-27 | Publius (Alexander Hamilton) | 12 | 12 | core |
| 4 | federalist-15 | 1787-12-01 | Publius (Alexander Hamilton) | 15 | 15 | core |
| 5 | federalist-16 | 1787-12-04 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 6 | federalist-21 | 1787-12-12 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 7 | federalist-23 | 1787-12-18 | Publius (Alexander Hamilton) | 12 | 12 | core |
| 8 | federalist-24 | 1787-12-19 | Publius (Alexander Hamilton) | 13 | 13 | core |
| 9 | federalist-25 | 1787-12-21 | Publius (Alexander Hamilton) | 10 | 10 | core |
| 10 | federalist-26 | 1787-12-22 | Publius (Alexander Hamilton) | 14 | 14 | core |
| 11 | federalist-30 | 1787-12-28 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 12 | federalist-31 | 1788-01-01 | Publius (Alexander Hamilton) | 12 | 12 | core |
| 13 | federalist-32 | 1788-01-02 | Publius (Alexander Hamilton) | 5 | 5 | core |
| 14 | federalist-33 | 1788-01-02 | Publius (Alexander Hamilton) | 8 | 8 | core |
| 15 | federalist-34 | 1788-01-05 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 16 | federalist-35 | 1788-01-05 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 17 | federalist-36 | 1788-01-08 | Publius (Alexander Hamilton) | 18 | 15 | core |
| 18 | federalist-52 | 1788-02-08 | Publius (James Madison) | 9 | 9 | core |
| 19 | federalist-53 | 1788-02-09 | Publius (James Madison) | 11 | 11 | core |
| 20 | federalist-54 | 1788-02-12 | Publius (James Madison) | 11 | 11 | core |
| 21 | federalist-55 | 1788-02-13 | Publius (James Madison) | 9 | 9 | core |
| 22 | federalist-56 | 1788-02-16 | Publius (James Madison) | 10 | 10 | core |
| 23 | federalist-57 | 1788-02-19 | Publius (James Madison) | 21 | 15 | core |
| 24 | federalist-58 | 1788-02-20 | Publius (James Madison) | 15 | 15 | core |
| 25 | federalist-67 | 1788-03-11 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 26 | federalist-69 | 1788-03-14 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 27 | federalist-70 | 1788-03-15 | Publius (Alexander Hamilton) | 25 | 15 | core |
| 28 | federalist-71 | 1788-03-18 | Publius (Alexander Hamilton) | 7 | 7 | core |
| 29 | federalist-72 | 1788-03-19 | Publius (Alexander Hamilton) | 14 | 14 | core |
| 30 | federalist-75 | 1788-03-26 | Publius (Alexander Hamilton) | 7 | 7 | core |
| 31 | federalist-76 | 1788-04-01 | Publius (Alexander Hamilton) | 10 | 10 | core |
| 32 | federalist-77 | 1788-04-02 | Publius (Alexander Hamilton) | 11 | 11 | core |
| 33 | federal-farmer-3 | 1787-10-10 | The Federal Farmer | 21 | 15 | widening |
| 34 | brutus-1 | 1787-10-18 | Brutus | 28 | 15 | widening |
| 35 | brutus-2 | 1787-11-01 | Brutus | 18 | 15 | widening |
| 36 | federalist-3 | 1787-11-03 | Publius (John Jay) | 18 | 15 | widening |
| 37 | cato-4 | 1787-11-08 | Cato | 11 | 11 | widening |
| 38 | federalist-7 | 1787-11-15 | Publius (Alexander Hamilton) | 10 | 10 | widening |
| 39 | cato-5 | 1787-11-22 | Cato | 6 | 6 | widening |
| 40 | federalist-11 | 1787-11-24 | Publius (Alexander Hamilton) | 14 | 14 | widening |
| 41 | brutus-5 | 1787-12-13 | Brutus | 14 | 14 | widening |
| 42 | cato-6 | 1787-12-13 | Cato | 6 | 6 | widening |
| 43 | brutus-6 | 1787-12-27 | Brutus | 22 | 15 | widening |
| 44 | federal-farmer-7 | 1787-12-31 | The Federal Farmer | 19 | 15 | widening |
| 45 | brutus-7 | 1788-01-03 | Brutus | 10 | 10 | widening |
| 46 | cato-7 | 1788-01-03 | Cato | 3 | 3 | widening |
| 47 | federal-farmer-9 | 1788-01-04 | The Federal Farmer | 19 | 15 | widening |
| 48 | federal-farmer-10 | 1788-01-07 | The Federal Farmer | 17 | 15 | widening |
| 49 | brutus-8 | 1788-01-10 | Brutus | 12 | 12 | widening |
| 50 | federal-farmer-12 | 1788-01-12 | The Federal Farmer | 21 | 15 | widening |
| 51 | brutus-9 | 1788-01-17 | Brutus | 23 | 15 | widening |
| 52 | federal-farmer-15 | 1788-01-18 | The Federal Farmer | 14 | 14 | widening |
| 53 | federal-farmer-17 | 1788-01-23 | The Federal Farmer | 11 | 11 | widening |
| 54 | brutus-10 | 1788-01-24 | Brutus | 23 | 15 | widening |
| 55 | federal-farmer-18 | 1788-01-25 | The Federal Farmer | 18 | 15 | widening |
| 56 | brutus-11 | 1788-01-31 | Brutus | 32 | 15 | widening |
| 57 | brutus-12 | 1788-02-07 | Brutus | 26 | 15 | widening |
| 58 | brutus-13 | 1788-02-21 | Brutus | 12 | 12 | widening |
| 59 | federalist-59 | 1788-02-22 | Publius (Alexander Hamilton) | 10 | 10 | widening |
| 60 | federalist-60 | 1788-02-23 | Publius (Alexander Hamilton) | 12 | 12 | widening |
| 61 | federalist-61 | 1788-02-26 | Publius (Alexander Hamilton) | 6 | 6 | widening |
| 62 | federalist-62 | 1788-02-27 | Publius (James Madison) | 18 | 15 | widening |
| 63 | federalist-63 | 1788-03-01 | Publius (James Madison) | 21 | 15 | widening |
| 64 | federalist-64 | 1788-03-05 | Publius (John Jay) | 15 | 15 | widening |
| 65 | federalist-65 | 1788-03-07 | Publius (Alexander Hamilton) | 11 | 11 | widening |
| 66 | federalist-66 | 1788-03-08 | Publius (Alexander Hamilton) | 13 | 13 | widening |
| 67 | federalist-73 | 1788-03-21 | Publius (Alexander Hamilton) | 15 | 15 | widening |
| 68 | federalist-74 | 1788-03-25 | Publius (Alexander Hamilton) | 4 | 4 | widening |
| 69 | federalist-80 | 1788-05-28 | Publius (Alexander Hamilton) | 22 | 15 | widening |
| 70 | federalist-84 | 1788-05-28 | Publius (Alexander Hamilton) | 24 | 15 | widening |

## Appendix B. Runs with four or more looks (clause grain; full table of all 40 runs in RESULTS.md §2)

Dates month-day; November and December are 1787, January to April 1788. A, B, C are the three readings of §4.

| writer | clause | essays (dates) | gaps | A | B | C |
|---|---|---|---|---|---|---|
| Hamilton | taxing (const-p025) | F12 11-27, F21 12-12, F30 12-28, F31 1-1, F32 1-2, F34+35 1-5, F36 1-8 | 15, 16, 4, 1, 3, 3 | 7 | 7 | 5 |
| Madison (disputed exc. 10) | apportionment (const-p004) | F10 11-22, F54 2-12, F55 2-13, F56 2-16, F57 2-19, F58 2-20 | 82, 1, 3, 3, 1 | 6 | 5 | 5 |
| Hamilton | armies (const-p036) | F8 11-20, F23 12-18, F24 12-19, F25 12-21, F26 12-22 | 28, 1, 2, 1 | 5 | 4 | 4 |
| Hamilton | treaties, appointments (const-p063) | F67 3-11, F69 3-14, F75 3-26, F76 4-1, F77 4-2 | 3, 12, 6, 1 | 5 | 5 | 5 |
| Hamilton | necessary and proper + supremacy (p042, p082; merged) | F15 12-1, F16 12-4, F21 12-12, F33 1-2 | 3, 8, 21 | 4 | 4 | 3 |
| Hamilton | executive vesting (const-p054) | F69 3-14, F70 3-15, F71 3-18, F72 3-19 | 1, 3, 1 | 4 | 4 | 4 |
| Madison (disputed exc. 10) | House elections (const-p002) | F10 11-22, F52 2-8, F53 2-9, F57 2-19 | 78, 1, 10 | 4 | 3 | 3 |

tracker #85
