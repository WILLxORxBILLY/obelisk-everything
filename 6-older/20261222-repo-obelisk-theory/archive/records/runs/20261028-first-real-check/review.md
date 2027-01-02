# Review: the first real check, re-scoped to the runs that exist (tracker #85)

```text
tracker: #85   owner: quintus-prime   reviewer: starscream
reviewed: records/runs/20261028-first-real-check/ at commit cf7db73 (the last commit touching it; folder clean)
kind: desk only. No reader, model, web or Founding Reader call. Scripts run with /usr/bin/python3 -I from
  copies in the reviewer's scratchpad (runs85.py writes runs85.json beside itself, so it was not run in place).
probes: /private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev85/
  indep_runs.py (+ .out), probe_ownse.py (+ .out), probe_badreader.py (+ .out), run/ (the rerun copies and outputs)
```

## Verdict: PASS WITH CHANGES (10 findings)

The counts are right and reproduce, the draft is marked NOT IN FORCE, nothing is called adopted, the
W-030 scope is quoted word for word, and the dollar figures are labelled as unchecked prices. The changes
below concern what an AGAINST may be taken to mean, how the second change to #58's rule is labelled, an
ordering conflict under the draft's own option (a), and what the line for Will leaves out. F1, F3 and F4
should be fixed before the line goes to Will. The rest are wording.

## What was reproduced

- **runs85.py**, rerun: output and json byte-identical to the committed `runs85-output.txt` and `runs85.json`.
  Both input hashes check out.
- **Independent rederivation** (`indep_runs.py`, which reads only the metadata json and not count81.py):
  40 runs with two or more dated essays; 33 stands after merging identical essay lists; 8 runs with four or
  more looks under A, 7 after merging; 61 distinct steps, 43 of them Publius; 70 essays, 32 core and 38
  widening; 366 and 479 paragraphs at the 15-per-essay cap. Calls: 1,045 for the cheapest form, 2,309 for
  #58's multiplicity, 845 for the date probe. Against the 1,400 cap that is 0.746 and 1.649. All match.
- **Against #81**: the four-or-more table matches #81 §3.4 row for row (essays, dates and gaps). Six-look
  supply: 2 under A (Hamilton taxes, Madison apportionment), 1 under B, 0 under C. Section grain: 10 at four,
  5 at six, also matching.
- **Reading B as written** (looks ≥ 3, first gap > 14 days and ≥ 3 × the longest later gap) is applied
  correctly. Madison apportionment 82 ≥ 9 gives 5; armies 28 ≥ 6 gives 4; House elections 78 ≥ 30 gives 3;
  Hamilton taxes 15 < 48 stays at 7; section I.3 107 < 243 keeps 4, which is #82's "four or three" under
  a rule that compares gaps. Reading C and the sensitivity lines check out.
- **"Five looks in a row"**: #29 (ident-test-v4 RESULTS line 18) tabulates "five windows", so the draft is
  right that five steps between six essays is "what #29 measured".
- **Thresholds**: V ≥ 13 at W = 61, since P(X ≥ 12) = 0.0165 and P(X ≥ 13) = 0.0066; 13 at W = 58 and 10 at
  W = 41. WITH at 7/8, 9/10, 15/20, 23/30 and 46/61. All correct.
- **Single-writer arithmetic**, spot-checked: four looks under B, 317 paragraphs: 4·317 + 40 + 17.6·325
  = 7,028; R2 = 317 + 8·642 + 8·325 + 317 = 8,370. Both follow #50 §4's formulas.
- **Units and prices**: 1,045 × 1.54k = 1.61M tokens in and 0.59M out, giving $0.46 and $9.14 at the
  reader protocol's D1 prices. Those prices are marked unchecked in RESULTS §4, PROTOCOL §7 and the line
  for Will. The caps of 1,400 and 1,750 are as in reader protocol §10.
- **Pins**: every git blob in PROTOCOL-DRAFT §2 matches at 675bdb3 and at cf7db73. The sha256 values of
  PROTOCOL.md (d5fcfad3…) and BLUR-STUDY.md (90144726…) match.
- **W-030**: the scope quoted in PROTOCOL-DRAFT §1 is identical to `theory/APPROVALS.jsonl`. W-031 to W-035
  and W-040 are paraphrased faithfully. **D5**'s alternative is stated correctly, matching reader protocol
  §11 D5: "one writer's stand on one subject as a single cell and his successive dated essays as looks".
- **signtest85.py and signtest85b.py**, rerun: both outputs byte-identical. The T8 miss shows in the
  committed output as "SOME FIXED TABLE UNEXPECTED", as predictions85.md says.

## Findings, by severity

**F1 (medium-high). An AGAINST is credited to the writers, with no check on the reader.**
The direction check runs no instrument gate: §2.2 marks reader protocol §5, the G0 anchors and probes, as
not used. AGAINST is said to license "no drawing can be decided by the motion route on stands defined this
way", and the only other cause it names is a subject that is too broad. Adversarial case
(`probe_badreader.py`): every stand is still and the rule holds, but the reader adds a fixed per-essay
offset, as a reader tracking each essay's length or vocabulary would. Using the draft's governing error and
the real look sizes, an offset of sd 0.05 h gives AGAINST in 18.5% of tables, 0.1 h (one scale step) in 80%,
and 0.2 h in 97%. The owner's own §9 reason for expecting AGAINST, "essays on one clause still differ in how
general they are", is this same mechanism. Needed: either add the G0 anchor and probe gate before step 2 (36
calls by the reader protocol's count, stated in the budget), or word AGAINST as "for these stands as this
reader reads them" and name the reader beside the subject as a cause.

**F2 (medium). The second change to #58's rule changes its meaning; it does not correct its wording.**
A.1 item 2 defines se² = Σ(read variance)/(reads·q²), the re-read jitter only, so nothing there was
ambiguous. Switching to the look's own standard error changes what "moved" means: before, "these
paragraphs' placement changed beyond reader noise"; after, "the stand's place, with paragraphs treated as
a sample, changed". It is well motivated by #43 §2.4's proposed σ_look, and the draft does say "Changed
from A.1's wording". But RESULTS §1 and the commit call both changes "corrections to the sign test's
wording" and "flaws in #58's wording". This one changes shared semantics, so it goes to the head to
integrate with #58. Its power cost should also be stated (`probe_ownse.py`, real look sizes, paragraph mix
0.15). Under the null it is safe: AGAINST 0% against 74% for the literal form. Against a rule that is false
(random-sign walk, 60% of looks), AGAINST falls from 88% to 32% at one-step moves, and from 98% to 86% at
two-step moves.

The first change is different. Counting "against" out of all steps is a fair disambiguation, because A.1
does not say what n is and states its 0.10 ceiling as "the rule's share of windows". It can stay labelled
as a wording fix.

**F3 (medium). Under option (a), the look-counting rule must be fixed before any read.**
§2.4(a) lets the essays count later only if "which essays are looks" is frozen first, which is #58 A.4
recheck R2. But §4 and RESULTS §6 say queue item 34 "governs only the single-writer route" and that the
stand list is recomputed afterwards if Will's wording differs. That recomputation is exactly what (a)
forbids. So under (a), queue item 34, and probably the "five looks in a row" question too, must be settled
before step 1, and the line for Will has to say so. Under (b), §2.4 itself says the single-writer route is
left "nothing to read", so a WITH unlocks nothing on this collection and the only outcome that changes
anything is a narrow AGAINST. The claim that "the direction check alone is worth having either way" is
asserted, not argued.

**F4 (medium). The case against spending at all is not fully put to Will.**
The line says a pass proves nothing and that unread essays would be used up. It leaves out three things:
- the owner's own guess, that the essays coming out "our way" is the least likely result (15%), and if it
  happens most likely rests on height alone;
- that the most likely "the other way" result is expected from a cause other than the rule (F1);
- that under (b) a pass leads nowhere on this collection (F3).

The question is also framed as "run only this first", not "run it, or read nothing from this collection
for now". In addition:
- D4 is assumed at its default without asking. The default is fine, but Will has not answered it.
- The proposed time cap (3 hours) and money caps ($2 or $15) are in RESULTS §6 but not in the line.
- The guess's reasons cite B6 and B7, which are tables classed without the paragraph mix, not the
  governing error.

**F5 (medium). Which kinds of WITH open the expensive route is not fixed in advance.**
§6 says "only WITH lets the head put §8 to Will". It does not say whether that holds for:
- a WITH whose inward bit fails, i.e. height only, which is the WITH the owner predicts is most likely (§9)
  and the one the B9 arc produces;
- a pooled WITH beside an opponents' AGAINST (T8's case);
- a pooled WITH that is UNDECIDED once Hamilton is removed.

Each of these could open a request for roughly 15,000 calls. The rule should be fixed now. The
per-coordinate bits never change the verdict, which is correct as designed, but they should gate this.

**F6 (low-medium). The claim about the motion's direction is extended to the blade, which nothing defines.**
§1 (the W-040 bullet) and §9 say a lone stand never moves outward or upward "under any of the four
drawings (#58 A.1)". A.1 says "all three drawings", and no carrier defines the blade
(`records/runs/20261027-drawings-in-play/RESULTS.md` line 133). Reword: the three built drawings, from the
equations; the blade unknown until it is defined.

**F7 (low-medium). The principles-first writer does not "always" pass, and the mechanism is misstated.**
RESULTS §1 says such a writer is read as "moving our way in every made-up table we tried", and the commit
says "passes always". Only B9, where height falls in 95% of steps, passes every time, and that is by
construction. B8, at 80%, gives WITH in 13.1% and UNDECIDED in 86.8%. Also, RESULTS §1 ("essays [that]
simply open with principles and end with details") and PROTOCOL §9 describe an order within each essay.
That cannot move a look's mean. The confound is at series level: earlier essays more general than later
ones. The line for Will states it correctly ("starts each series with principles").

**F8 (low). The jitter sample does nothing in the governing verdict.**
Once the look's own error governs, the 50 paragraphs read five times (200 of the 1,045 calls) feed only
A.1's literal verdict, printed beside. §5.2's reason for them ("so that an underestimated jitter cannot
manufacture moves", B2 and B3) applies only to that literal form. Either give the reads a governing use
(for example, checking dithering for the later route, or A.2's blur parts) or cost the 845-call form as
the cheapest option.

**F9 (low). The "#58 as written" row is not #58 as written.**
A.1's widening adds stands "in T1, T4 and T5". The draft adds every stand linked to a clause, including T2,
T3 and clauses with no topic, and it changes the subject definition (declared in §3). Relabel 2,309 as
"#58's read counts applied to this draft's set" and name the change to the widening.

**F10 (low). Two pieces of bookkeeping.**
- RESULTS §1's "Seven have four or more … This reproduces #81 exactly" should say: eight runs, as in #81;
  seven stands once Hamilton's necessary-and-proper and supremacy runs, which use the same essays, are
  merged.
- The governing classing (the look's own error, the fallback when q < 2, the jitter upper bound, the step
  floor) has no code yet. `signtest85.verdict` takes tables that are already classed. Step 0's
  reproduction check therefore covers the verdict but not the classing. Say that step 0 must commit and
  test the classing code itself, for example against signtest85b.

## On the specific questions in the brief

- **The made-up tables are fair as tests of the arithmetic.**
  - T2 and B1, the mostly-stopped rule-followers: four spurious rises in 61 windows, about what 2.5%
    crossings give.
  - signtest85b, the still writers with mixed paragraphs: the paragraph-mix sd of 0.15 is declared.
  - B9 passes by construction; see F7.
  - They say nothing about real essays, as the draft says.
- **The two new flags** (the inward and downward bits) change no verdict. Checked in T4 and T5. They change
  only the wording, and should also gate what a WITH opens (F5). The small leak beyond A.1 item 5 is
  flagged by the owner and acceptable in a draft.
- **NOT IN FORCE header, dependence on D1 to D7, budgets, stop rules, predictions template with #58's
  thresholds**: all present, and pass and fail are fixed in words. The D5 alternative is stated correctly.
- **The line for Will** uses no labels he did not make up, adopts nothing, and states calls, money and the
  subscription draw. What it omits is in F3 and F4.

## What I did not check

- #64 SCOPE-V2 §3.3 to §3.6 and #76 and #78, beyond the citations.
- #50 §7's route text, beyond §4's formulas.
- The six-look and section-grain costs, row by row.
- Whether predictions85.md was really written before each first run. Everything arrived in one commit,
  so git cannot show the order.
- The condition-3 paragraph counts. No text was fetched, by design.
- Model prices and latency.
- #86's look-counting wording, which was kept out as briefed.
- count81.py's internals; my independent rederivation agrees with its results.

tracker #85

## Recheck (tracker #85; commit 7d6cafc, the latest commit touching this folder)

Rechecked only what changed: the PROTOCOL-DRAFT.md and RESULTS.md diffs from f8fcc81 to 7d6cafc, and the new
errata85.py. errata85.py, rerun from a scratch copy with python3 -I, gives output byte-identical to
errata85-output.txt. Probe for the recount: `recheck_counts.py` (+ .out) in
/private/tmp/claude-503/-Users-agent-Documents-obelisk-obelisk-repo--claude-worktrees-obelisk-head-2-a53011/b67dc251-92ac-49b1-9f8f-82141317363a/scratchpad/rev85/.

**Numbers, checked against the metadata and the reader protocol**
- **Reader gate, at most 64 calls.** Reader protocol §10 gives "G0 ≤ 36 (12 anchors × 3 prompt versions)".
  `probes.jsonl` holds 28 departure probes: 12 ordering, 5 stance-diagnostic, 4 restatement, 4 accurate,
  2 contested and 1 recommendation-branch. 36 + 28 = 64. Correct.
- **Direction check with the gate: 1,109 calls** (1,045 + 64). The 15% margin gives 1,275, under the
  1,300 ceiling. Money: $0.49 and $9.70. Correct.
- **The 845-call form.** It is now valid only under §11, and the reason holds: under #58's frozen
  definition the 50-paragraph sample is the only source of the error for paragraphs read once. Correct.
- **#58's scope: 1,118 calls, 10 stands, 32 essays, 24 steps.** My independent recount from the metadata
  matches.
- **The guess.** The revised pre-read guess (55 / 25 / 15 / 5) is marked as revised, gives its reason
  (#58's frozen definition now governs) and keeps the first guess on record. Fine.

**The head's decisions, carried**
- **F1.** Step 1b, the gate, stops before any essay is read if G0 or the stance-diagnostic verdict fails.
  Every verdict now names the reader ("the essays, as this reader placed them"). AGAINST lists its three
  causes, which it cannot tell apart, and the draft says plainly that the gate cannot catch a per-essay
  offset. **CLOSED.**
- **F2.** #58 A.1's error is frozen and governs. The paragraph-spread version is §11, a separate proposed
  change, with what it fixes (74% → 0%) and what it costs (88% → 32% at one step, 98% → 86% at two). Counting
  out of all steps is labelled a clarification. **CLOSED.**
- **F3.** Under (a), the look-counting rule and the reading of "five looks in a row" are committed at step 0,
  before step 1, and nothing is recomputed after a read. Under (b), no WITH opens anything. The "worth having
  either way" sentence is withdrawn. **CLOSED.**
- **F4.** The line for Will now has: the owner's odds ("one time in seven" for "our way"), the reader and the
  paragraph mix as the likely cause of "the other way", the caps of 1,300 calls, 3 hours and $2 or $15, the
  reference text it assumes, and the choice of reading nothing. **CLOSED.**
- **F5.** An unqualified and a qualified WITH are defined in advance, and none opens the single-writer route
  without Will's own word. **CLOSED.**
- **F6, F7, F8, F10.** **CLOSED** as worded. For F10, step 0 must now also reproduce the review probes
  within their Monte Carlo error.
- **F9.** The scope is now named, but one label is left; see R1. **CLOSED** apart from R1.

**What remains (two items, wording; neither blocks)**
- **R1 (low).** The 1,118 row is labelled "#58's read counts on #58's own widening scope", but errata85.py
  reads five times the essays in stands with four or more looks, which is this draft's definition of core.
  #58's own five-read set was its three named stands: Brutus on the courts, Brutus on taxes, the Federal
  Farmer on the House. Read that way, with the rest of T1, T4 and T5 once, the count is **890**
  (`recheck_counts.out`). The mapping from topics to clauses is also this draft's stand-in for the reader
  protocol's keyword rule. Fix: label 1,118 as a hybrid, or give 890 beside it.
- **R2 (low-medium).** By the draft's own account, the likeliest result under the frozen rule (AGAINST, 55%)
  rests partly on a known artefact of that rule: 74% AGAINST on still writers when paragraphs are mixed. A
  pending question, §11, would remove that artefact. But §11 reaches Will only as a "separate question" in
  RESULTS §6. Neither the line for Will nor the drafted pick says that answering it first would remove one
  cause of a spurious "the other way". Fix: put §11 to Will in plain words beside the spending question, or
  have the pick say why spending before it is still worth it.

**Recheck verdict: PASS WITH CHANGES (2 findings, R1 and R2; wording only).** F1 to F10 are CLOSED.
Nothing is adopted and the draft stays NOT IN FORCE.

Not rechecked: unchanged sections; `review-probe-*` copies against my scratch originals beyond their names;
whether the gate's stance-diagnostic stop is right for this check (taken from the reader protocol as is).

tracker #85
