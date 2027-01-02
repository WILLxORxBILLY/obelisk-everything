# Results: the step-classing code for the first real check (tracker #88)

```text
tracker: #88   owner: ratchet   reviewer: starscream (review.md)
worktree: .claude/worktrees/obelisk-head-2-a53011; first version at HEAD 20ce464 (committed by the head as a7ac011);
  errata at HEAD c718267; nothing committed by the owner
kind: DESK ONLY. No reader call, no language-model call, no web request, no Founding Reader call, no real score.
  Nothing written outside this folder; nothing in package/.
serves: tracker #85's PROTOCOL-DRAFT.md (NOT IN FORCE), review finding F10 ("the governing classing ... has no
  code yet"); its §6 step 0 says step 0 must write, commit and test this code.
files: stepclass88.py (the module), test_stepclass88.py (45 tests), repro88.py (reproduction of #85's made-up
  tables), dryrun88.py (synthetic dry run), and their outputs (below).
errata: starscream's review (review.md, PASS WITH CHANGES, F1-F6) applied in stepclass88.py, test_stepclass88.py
  and this file, each change marked [F<n>] here and in the module's docstring; repro88.py and dryrun88.py changed
  only where the new required arguments reach them; tests, reproduction and dry run rerun (§5, §6, §11).
addition [E2]: #85's draft at c718267 (§5.3 [E2], [E3]) coded at the head's request: under rule B a look of fewer
  than two paragraphs is not computed and its steps are "not available", left out of rule B's counts, with the
  number printed; the dry run declares the pooled reading the draft now states. Marked [E2] here and in the
  docstring; tests, reproduction and dry run rerun.
```

## 1. In plain words

The first real check asks whether a writer's successive essays move toward the Constitution's text and toward
the concrete more often than away. Before any essay is read, two pieces of arithmetic have to exist: how far an
essay's placement must move before the move counts (from the essay's own error), and the gate that checks the
reader on fixed passages first. Neither existed; #85's review found the gap. This folder supplies both, as a
small standard-library module, and shows that it reproduces every made-up score table #85 and its reviewer
recorded, under the frozen definition of an essay's error and under the proposed one.

It reads nothing and decides nothing. Every rule in it is quoted from the draft, #58's addendum or the reader
protocol; where they leave something open (four places, §4), the code stops and says so instead of choosing.
The dry run over #81's 70 essays uses made-up scores and is labelled as such on every line.

## 2. What the module does and does not do

**Does** (`stepclass88.py`):
1. A data shape: `Paragraph(pid, reads=[(height, departure), ...], words, planned_reads)`, `Essay(doc_id,
   date, writer, side, paragraphs)`, `Stand(writer, subjects, essays)`; looks are essays of one stand on one
   date (`looks_of`). [F3] A paragraph id listed twice in an essay, a look or a stand stops the run with the
   ids named, so q cannot be inflated. [F2] A paragraph with fewer reads than planned, including a failed call
   with no read at all, makes its step incomplete; the step is not placed and counts against the 90% rule.
2. A look's place and its error under **rule A** (#58 A.1 as frozen, re-read wobble only, with the pooled
   wobble at its one-sided 95% upper bound from the jitter sample) and **rule B** (§11's proposal, the look's
   own standard error). [F1] For a paragraph read more than once, rule A needs a declared reading
   (`repeat_variance='own'` or `'pooled'`, no default); undeclared, it stops at the first such paragraph.
   [E2] Under rule B a look of fewer than two paragraphs has no error ("not available"); every step it
   enters is left out of rule B's counts, and each reading prints how many steps it left out. Rule A, which
   governs, is unaffected.
3. Per-step classing (height downward / upward / still; departure inward / outward / still; the step with /
   against / unmoved), distinct steps counted once, the three look readings A, B, C, and the verdict (WITH /
   AGAINST / UNDECIDED / NO COUNT, and INCOMPLETE under the completeness rule) with "against" counted out of
   all steps; the inward and downward flags; per-side, per-stand and without-Hamilton verdicts; qualified and
   unqualified WITH, each qualification named in plain words [F5]; the verdict sentence, which names the
   reader and says "as this reader placed them" (a WITH failing both flags reads "neither measure shown to
   fall on its own" [F5]); the jitter sample's completeness, computed from the sample when its paragraphs
   state their planned reads and otherwise taken from the caller, with the printout saying which [F2]; the
   three causes and the word-count Spearman printed beside every AGAINST. The printout shows counts and
   pass/fail flags only, never a look's place, a step size or the split of moved steps by coordinate.
4. The reader gate: `g0_check` / `g0_gate` (the 12 departure anchors, up to 3 prompt versions),
   `stance_diagnostic` (at least 4 of the 5 stance-diagnostic probes), and, reported only, `ordering_test`
   (18 same-clause pairs) and `direction_anchors` (6 of 7); `reader_gate` combines them and counts calls
   against the 64 allowed. Each returns pass/fail with its reasons. The D7 option (1 or 2) is a required
   argument: it is Will's open decision, and without it the gate raises. [F6] Every departure score must be a
   whole number 0-4 and every LG score a whole number -3 to +3 (the reader protocol's scales); anything else
   stops. The gate fails unless all 28 departure probes are scored, and refuses scores for ids that are not
   departure probes.
5. `step0_report`: prints what §6 step 0 says step 0 records (hashes of the analysis code and of
   signtest85.py; the protocol in force; predictions; the §2.4 decision; rule A's reading for a paragraph read
   more than once [F1]; under (a) the look-counting rule and
   "five looks in a row"; the source version; the fetch's tool-call count; the blinding check; the
   reproduction; essays and paragraphs; distinct steps under A, B, C by side; the single-writer lists at four
   and six looks; projected calls and the cap against the ceiling Will approves). A missing item is a STOP,
   never filled in.

**Does not:** call any reader or tool; fetch text; apply condition 3, blinding, the keyword subset or the
paragraph choice under the 15-per-essay cap (all need text, and the last two are not specified to the level of
code, §4); draw the jitter sample or the dispatch order (§4); run the date probe, the second reader, or anything
on the single-writer route; choose the D7 option, the §2.4 decision, the look-counting rule or Will's ceiling.
Nothing in it is a real score or a finding.

## 3. The formulas and their sources (line numbers at HEAD 20ce464)

DRAFT = `records/runs/20261028-first-real-check/PROTOCOL-DRAFT.md`; A1 = `records/runs/20261027-pairwise-reader/BLUR-STUDY.md` Addendum A.1; RP = `records/runs/20261022-ratification-reader/PROTOCOL.md` v3.7.

| what | formula as implemented | source |
|---|---|---|
| look's place | mean over the look's q paragraphs of each paragraph's mean read; h in score/10, d in reader steps | A1 550-552; DRAFT 169-170 |
| rule A (frozen) | se² = Σ_p var_p / (r_p · q²); var_p = the pooled re-read variance at its upper bound when r_p = 1; when r_p ≥ 2, as declared [F1]: the paragraph's own sample variance (n−1) (`'own'`) or the pooled upper bound (`'pooled'`) | A1 553-554; DRAFT 215-217 |
| pooled re-read variance | s² = ΣΣ(x − x̄_p)² / Σ(r_p − 1) over the jitter sample; upper bound df·s²/χ²₀.₀₅(df), df = 4J = 200 | DRAFT 202-204 |
| rule B (§11 proposal) | se = sd(paragraph means, n−1) / √q; [E2] q < 2: not computed, the step "not available" and left out of rule B's W, M, C, V (the head's decision on counting), the number left out printed | DRAFT 434-436, 217-218; §5.3 [E2] at c718267 |
| a step, per coordinate | t = max(1.96 √(se₁² + se₂²), one step / min(q₁, q₂)), one step 0.1 h or 1 departure step; falls if Δ < −t, rises if Δ > +t, still otherwise (Δ = ±t is still) | A1 555-563; DRAFT 223-224 |
| classes | moved if either coordinate moves; with if moved and neither rises; against if moved and either rises; a step shared by two stands counted once | A1 564-566; DRAFT 225-227 |
| verdict | NO COUNT if M < 8; AGAINST if V/M ≥ 0.5 and P(X ≥ V; W, 0.10) ≤ 0.01 (out of all steps W); WITH if C/M ≥ 0.75 and P(X ≥ C; M, 0.5) ≤ 0.05; else UNDECIDED | DRAFT 228-236; A1 596-599 |
| flags | inward (departure) / downward (height): among steps moved on it, falls beat rises at one-sided p ≤ 0.05; wording only | DRAFT 251-256 |
| wording | "the essays, as this reader placed them, moved the other way" / "... moved our way (signs only)"; the three causes and the Spearman beside an AGAINST | DRAFT 237-246 |
| qualified WITH | unqualified only if both flags pass, no side's own verdict is AGAINST, and the verdict without Hamilton is WITH | DRAFT 305-310 |
| completeness | a step counts only if every paragraph of both looks has its reads (a paragraph with no read included [F2]); under 90% of steps complete, or the jitter sample incomplete: INCOMPLETE | DRAFT 301-302 |
| look readings | A every dated essay; B the first look set aside if ≥ 3 looks, first gap > 14 days and ≥ 3 × the longest later gap; C steps across a gap > 14 days dropped | DRAFT 175-181 (B a stand-in, 184-186) |
| scales [F6] | departure a whole number 0-4; LG a whole number −3..+3; other values stop | RP 397, 399, 401 |
| G0 | every one of the 12 anchors in range under the option in force: 1787 text 0; Amend. X 0-1 (opt. 2) or 1-2 (opt. 1); Amend. II, VII 0-2 or 1-2; Confederation ≥ 2 or ≥ 3; at most 3 prompt versions | RP 213-232, 525; DRAFT 283-288 |
| stance diagnostic | at least 4 of 5 in range: b1-p011, pamin-p032, b5-p008 ≤ 1; b15-p004 ≤ 2; f26-p010 = 0 (both options) | RP 240-246, 272; probes.jsonl |
| the gate's probe set [F6] | all 28 departure probes scored, or the gate fails | RP 236; DRAFT 285 |
| ordering (reported) | same-clause (expected 0, expected 1) pairs, AUC with ties half; ≥ 0.75 each contested side and ≥ 0.85 pooled; expected-0 probes only if quote share and overlap ≤ 0.25 | RP 264, 274 |
| direction anchors (reported) | LG ≤ −1 for aoc-p03, -p08, -p19; ≥ +1 for const-p025, -p036, -p042, -p067; 6 of 7 | RP 234 |
| step-0 budget | projected R1 calls for steps 1b-3 = 64 + paragraphs + 4J; cap = min(⌈1.15 × projected⌉, Will's ceiling); stop if projected > ceiling | DRAFT 268-280, 323-340 |

## 4. Where the sources leave something open (for the head and the protocol's owner; none is Will's)

1. **Rule B with fewer than two paragraphs.** *Closed [E2].* The first version raised `NeedsDecision` unless
   a fallback was declared, because the draft named "the q < 2 fallback" (line 275) and stated none. #85's
   draft at c718267 (§5.3 [E2]) now states it: the §11 error is not computed for such a look, and the reading
   printed beside says "not available" for every step the look enters. The head decided how those steps
   count: they are left out of rule B's counts (not moved, not still, not against), and the reading prints how
   many it left out, so the two readings' denominators show side by side. Coded: `se_rule_b` returns None
   for q < 2; `class_step` returns the step as not available; `direction_check` leaves it out of every rule-B
   count (pooled, per side, per stand, without Hamilton) and reports `W_unavailable`; the printout gives the
   number on every reading line and per stand. Not-available steps count as complete for the 90% rule (their
   reads are all there). The `q1_fallback` argument is gone. Rule A is unaffected. On the 70 essays at the
   cap every look has q ≥ 3, so nothing is left out in the dry run; once condition 3 is applied to real text
   some may be.
2. **A look with no paragraph** (an essay whose paragraphs all fail condition 3, alone on its date). No source
   says whether the look is dropped or the check stops; the code raises `EmptyLook`, and `step0_report` stops
   on any essay with no paragraph.
3. **Rule A for a paragraph read more than once.** [F1] The code no longer picks a reading: `repeat_variance`
   must be declared, `'own'` (the paragraph's own sample variance over its own reads, A.1's literal wording) or
   `'pooled'` (the pooled upper bound, which fits the draft's reason for taking the upper bound), and rule A
   stops at the first paragraph read more than once until it is. Under both readings a five-read paragraph
   contributes less than a once-read one, because it divides by its five reads (correcting this item's first
   wording). The readings differ in two ways. The own variance is exactly zero whenever all five whole-number
   reads agree: three such paragraphs give a departure error of 0 against 0.141 under the pooled reading (test
   `test_F1_...`; the reviewer's probe). And the own variance is never upper-bounded. On the real design the
   difference is small (a look of 11 with one jitter paragraph: 0.1567 against 0.1583, review). #85's owner
   states the reading in the draft before step 0; the head decides whether it is a question of meaning for
   Will. *Since then:* #85's draft at c718267 (its erratum E3) states the pooled reading; the code still takes
   the reading as an argument, so step 0 declares `repeat_variance='pooled'` once the draft is in force.
   [E2] The dry run now declares `'pooled'` and prints that it follows the draft's E3; the module still
   requires the argument.
4. **The draws step 0 needs are not specified to the level of code:** the jitter sample ("drawn ... by
   random.Random(1788) from the step-0 paragraph list, alternating defender and opponent essays", line 199-200)
   and the paragraph choice under the cap ("chosen by random.Random(1787) over the sorted unit ids", line 166):
   one generator for all essays or one per essay, sample or shuffle, what "alternating" alternates. Not
   implemented; the dry run uses a declared stand-in.
5. **Wording, small:** DRAFT §6 step 4 (line 292) still says "A.1's literal se beside", which predates [F2];
   §5.3 and §11's last line make the frozen error govern, and the code follows them (the review's erratum E1
   for #85). [F5] A WITH failing both flags now gets one sentence, "neither measure shown to fall on its own"
   (the first version printed both one-measure phrases, which contradicted each other). When 90% or more of
   steps are complete, the verdict uses the complete steps as W (the draft does not say which W then; the
   review accepts it).

## 5. Test results

All tests and scripts run from this checkout (HEAD 20ce464); no file outside this folder was changed.

- **pytest after [E2]** (`~/.venvs/obelisk/bin/python`, Python 3.14.8; HEAD 1f884d5; 2026-10-28, ended
  07:27:25Z): **45 passed** in 67 s (`pytest88-output.txt`, module sha256 96b93c650566d1f5...): the 43 below
  less the replaced one-paragraph rule-B test, and 3 new [E2]: a one-paragraph look is not available under rule
  B and placed under rule A; a stand with two such steps among eight full ones leaves rule B at W = 8 (both
  left out, not counted as moved) beside rule A's W = 10, and the printout says "left out of the counts: 2" and
  "2 step(s) not available" for that stand; a zero-paragraph look still stops under both rules.
- **pytest after the errata** (HEAD c718267; ended 07:23:21Z): **43 passed** in 61 s (`pytest88-output-run4.txt`,
  module sha256 c3ed1319fb2a1f7b...): the 37 below, as amended, and 6 new [F1, F2 ×2, F3, F6 ×2]. An earlier
  errata run, ended 07:19:44Z, also 43 passed (`pytest88-output-run3.txt`); one docstring line of the module
  changed after it (a label), nothing else.
- **pytest before the errata** (ended 07:02:18Z): **37 passed** in 64 s (`pytest88-output-run2.txt`). The
  first run (ended 07:00:43Z) had **1 failed, 36 passed**: a bug in the test
  itself (`test_completeness_rule` built essays by one writer into another writer's stand, which the data
  shape refuses); its log is kept as `pytest88-output-run1-failed.txt`, the test was corrected, nothing in the
  module changed.
- **repro88.py after [E2]** (`python3 -I`, Python 3.9.6): **45 of 45**, from 07:26:15Z to 07:28:09Z, 115 s (`repro88-output.txt`, `repro88-results.json`): the signtest85 and signtest85b lines identical to the run before [E2], all 16 probe lines exact against the probes' own code in the same process, the .out comparison within Monte Carlo error. No reproduction reaches rule B with a look of fewer than two paragraphs (the made-up tables have q = 3, 11 and the real look sizes, at least 3), so [E2] changes none of them.
- **repro88.py after the errata** (`python3 -I`, Python 3.9.6; on the errata module before that one docstring
  line, sha256 79bf4d7f6558f655...; not rerun for it): **45 of 45**, from 07:18:33Z to 07:20:28Z, 115 s
  (`repro88-output-run3.txt`, `repro88-results-run3.json`). Its signtest85 and signtest85b lines are identical to run 2's;
  all 16 probe lines match the probes' own code exactly in the same process; the comparison with the .out
  files moves within Monte Carlo error, as before. The 43-test pytest run repeats the 45 on Python 3.14.8.
- **repro88.py before the errata** (`python3 -I`, Python 3.9.6): **45 of 45** recorded results reproduced; run 1 from 06:56:33Z
  to 06:58:15Z, 102 s (`repro88-output-run1.txt`, made before the script also wrote its JSON); run 2
  from 07:01:12Z to 07:03:01Z, 109 s (`repro88-output-run2.txt`, `repro88-results-run2.json`): its signtest85 and
  signtest85b lines are identical to run 1's, and its probe lines differ from run 1's within Monte Carlo
  error, which is the hashing effect described below, seen directly. The pytest run repeats the same 45 on
  Python 3.14.8.
  - **What the 45 test [F4].** The 22 signtest85 reproductions rebuild each signed step as a move of one whole
    unit (ten height steps) against a variance of 1e-6, so no error rule could class them differently: they
    test the verdict, the flags and the per-side layer, not rule A or rule B. The error rules are tested by
    the 6 signtest85b reproductions (exact, digit for digit) and the 16 probe lines (plus the probe's stand
    list, 17 in all). For the probes the strict test is the exact match with the probes' own sim()/run() in
    the same process at 40 tables (all 16 match exactly); the match with their .out files at 400 tables is
    loose (4.5 standard deviations of a difference, which admits about 15 points at a share near 0.35) and
    would not catch a moderate bias.
  - signtest85 (generators imported unchanged by running its own main() with recorders): the 11 fixed tables
    (T1-T8 and T8's two sides), each rebuilt as paragraphs and classed under rule A and rule B, give the
    recorded verdict under n = W and n = M, the recorded W, M, C, V and the recorded flags; T8's per-side
    verdicts also through `direction_check` under both rules (2); the nine Monte Carlo generators B1-B9 at
    20,000 tables, seed 85085, give the recorded percentages digit for digit, and their first 100 tables each,
    rebuilt as paragraphs, class to the same signs under both rules (9). Note: the recorded verdict of T8
    pooled is UNDECIDED (signtest85 expected WITH and printed "UNEXPECTED"); the code reproduces the record.
  - signtest85b (regenerated with its seed 85086 in its draw order): all six lines (three paragraph mixes,
    rule A = its (i), rule B = its (ii)) **digit for digit** at its 2,000 tables, and step by step against its
    own look() and cls() on the first 50 tables of each mix (6).
  - the two review probes (regenerated with their seeds 1 and 7): the stand list line exactly; each of the 12
    probe_ownse lines (6 configurations × rules A and B) and the 4 probe_badreader rule-B lines **exactly**
    against the probe's own sim()/run() in the same process at 40 tables, and against the recorded .out within
    Monte Carlo error at 400 tables (difference within 4.5 standard deviations of a difference of two
    estimates, at least 1 point: a tolerance chosen here for the test, not a protocol threshold) (17).
    **Why not exact against the .out:** both probes build their stand list by iterating over a set of clause
    ids, so their stand order, and hence which random numbers go to which stand, changes with Python's string
    hashing from one process to the next. The probes' numbers are reproducible only within Monte Carlo error.
    The ownse "own_t" lines use a t quantile, which is neither rule; not reproduced. probe_badreader recorded
    rule B only; its rule A tallies are new (still writers with a per-essay reader offset of sd 0, 0.05, 0.1
    and 0.2: AGAINST in 67.5%, 88.8%, 97.2% and 99.8% of tables in run 1, 65.5%, 86.8%, 97.8% and 99.8% in run 2),
    printed beside, compared with nothing.
- Unit and adversarial tests: an empty essay (alone on its date it raises; beside another essay on the same
  date it adds nothing); one paragraph (rule A: a one-step move is still and two steps move, as A.1 line
  562-563 says; rule B raises without a declared fallback); identical dates (one look; a stand all on one date
  has no step and gives NO COUNT); zero movement (still on both, under both rules); ties (Δ = ±t is still and
  one floating-point step beyond moves; V/M = 0.5 with V = 13 of 61 is AGAINST; C/M = 0.75 at M = 8 is
  UNDECIDED; the draft's WITH minima 7 of 8, 9 of 10, 15 of 20, 23 of 30, 46 of 61 and its AGAINST minimum
  V ≥ 13 of 61; flags fail on a tie); "against" out of all steps (signtest85 T2); qualified and unqualified
  WITH; the printout carries no step size; completeness at 9 and 8 of 10 steps; a shared step counted once;
  bad data refused; Spearman with ties; the look readings on the draft's Appendix B runs (Hamilton on taxing
  7/7/5 with 4 steps under C, Madison on apportionment 6/5/5, Hamilton on armies 5/4/4, Madison on House
  elections 4/3/3); the dry-run inputs give the draft's 61 / 58 / 41 steps, 43 defender and 18 opponent, 28
  without Hamilton, 845 paragraphs.
- Errata tests: [F1] three paragraphs read five times identically give 0 (own) against 0.141 (pooled), and
  rule A stops undeclared; [F2] a failed call (no read) in 1 of 10 steps leaves 9 complete and a verdict, in 2
  of 10 gives INCOMPLETE; jitter completeness computed from the sample (a 3-of-5 paragraph gives INCOMPLETE),
  taken from the caller when the sample does not state its planned reads (and printed so), and a stop when
  neither is known; [F3] a paragraph listed four times in one essay, the same paragraph id under two doc ids on
  one date, and ids repeated across dates in a stand all stop with the ids named, while one essay in two
  stands is accepted; [F5] the qualification is named: height only; the opponents' own AGAINST; UNDECIDED
  without Hamilton (the reviewer's adv88c case); [F6] scores 99, 0.5, −1, 5, True and 2.0 stop G0 and the
  stance check, LG 4, −4 and 1.5 stop the direction anchors, the gate fails with only the five stance probes
  scored ("23 of the 28 departure probes not scored") and refuses an LG probe id or a score of 7.
- The reviewer's probes `review-probe-adv88.py`, `-adv88b.py` and `-adv88c.py`, rerun unchanged against the
  errata module (`errata88-probe-*.out`): the repeated-id cases now stop (F3), the 99 / 0.5 / −1 scores now
  stop (F6), the both-flags-fail sentence is consistent (F5), and the literal-against-pooled case stops for
  want of a declared reading (F1). Their direction_check and reader_gate cases now stop earlier, at the new
  required arguments (jitter completeness; the probe list), so they no longer reach the F2 and F6 cases; those
  cases are covered by the errata tests above.
- Gate tests, from the reader protocol's own examples: under option 2 the 1787 and amendment anchors may tie
  at 0 and Amend. II or VII may tie the Confederation anchors at 2 (pass); the same scores fail under option 1,
  naming the five anchors out of range; one Confederation anchor read 1 stops (the reason aoc-p24 was dropped);
  a missing anchor is undefined, not pass; at most three prompt versions; a pure side reader that misses
  b1-p011, pamin-p032 and b5-p008 fails the stance diagnostic; a working reader with 95% hits per probe passes
  with probability 0.98 (exact enumeration: 0.977); the embedded tables match probes.jsonl (git blob 7fdf2933,
  as the draft pins; 28 departure probes; aoc-p21's ranges); the ordering test forms 7 Federalist-contested and
  11 Anti-Federalist-contested pairs and a reader scoring every description 1 fails it with AUC 0.5, while the
  gate still passes (reported only); 12 + 28 = 40 gate calls with one G0 version, 64 with three.

## 6. The dry run (synthetic scores; `dryrun88-output.txt`)

Over #81's run list through #85's runs85.json: 33 stands (the 40 runs, identical essay lists merged), 70
essays, 845 paragraphs at the cap; 61 distinct steps under reading A (43 defender, 18 opponent), 58 under B
(40, 18), 41 under C (31, 10); 6 single-writer stands at four looks under B and 1 at six; projected R1 calls
for steps 1b-3: 64 + 845 + 200 = 1,109, as the draft's §7. The step-0 report prints STOP, correctly: the draft
is not in force and the source version, fetch, blinding check, §2.4 decision and Will's ceiling are not
supplied (and, after the errata, rule A's reading for a paragraph read more than once [F1]). Jitter
completeness is now computed from the sample [F2]. [E2] Rule A's reading for a paragraph read more than once is now declared as `'pooled'`, as the draft states it (§5.3 [E3], c718267), and printed so; every reading line prints its denominator and how many steps it left out as not available (none here: every look has q ≥ 3 at the cap). The verdicts and counts are the same as under both readings before. Verdicts, made-up
scores from a declared generator (seed 88088), error rule A and reading A: "still" writers UNDECIDED; writers
drifting "our way" UNDECIDED (with rule B beside: WITH); essays with random offsets AGAINST, all as before the
errata.
These say only that the code runs end to end on the real run list; they are not a prediction or a finding.

## 7. What would move into package/, and under what issue

Nothing moves without Will's word (the brief). If he gives it, the candidates are:
- `stepclass88.py`'s data shape, place and error (rules A and B), classing, verdict and the chi-square
  quantile, as a module such as `package/src/obelisk/signtest.py`, with the unit tests from
  `test_stepclass88.py` moved to `package/tests/test_signtest.py`;
- the reader-gate checks as their own module (`obelisk/readergate.py`), since they belong to the reader
  protocol, not to this check;
- not the reproduction (`repro88.py`) or the dry run, which depend on run folders and stay as records.
It would need **a new tracker issue** (not #88, which is desk-only and confined to this folder), opened by the
head, best after the four open points of §4 are settled and the protocol comes into force, since moving the
code into the package makes its semantics shared.

## 8. For Will

Nothing here needs Will's decision. The two things it depends on that are his were already put to him through
#85 (which way to measure a paragraph asking for change, and whether an essay's error should include its
paragraphs' spread); the code takes either answer as an argument. [F1] The reading of an essay's wobble for a
paragraph read several times is for #85's owner to state; the head decides whether it is a question of
meaning for Will.

## 9. What was not done or not verified

- No reader, model, web or Founding Reader call; no real score; no text; condition 3, blinding and the keyword
  subset not applied.
- The step-0 draws (jitter sample, paragraph choice, dispatch order) not implemented (§4 item 4).
- The repository's own check (`python -m pytest package/tests`) was not run: package/ was not touched.
- Reviewed (review.md, PASS WITH CHANGES), errata applied, recheck PASS (F1-F6 closed; the E2 coding accepted) [audit #90 L9]. The reproduction tolerance
  for the probes (§5) is this owner's choice.
- pytest has not run under Python 3.9 (no pytest there); the module runs on 3.9 through repro88.py and
  dryrun88.py.
- No commit, no tracker write.

## 10. How to reproduce

From the worktree root:

```bash
PYTHONDONTWRITEBYTECODE=1 PYTHONPATH=package/src ~/.venvs/obelisk/bin/python -m pytest records/runs/20261028-step-classing -q -p no:cacheprovider
python3 -I records/runs/20261028-step-classing/repro88.py     # about 100 s; writes repro88-results.json
python3 -I records/runs/20261028-step-classing/dryrun88.py    # reads repro88-results.json if present
```

## 11. Errata map (starscream's review, F1-F6; line numbers in the errata version of stepclass88.py)

| finding | what changed | where |
|---|---|---|
| F1 | rule A's reading for a paragraph read more than once is the argument `repeat_variance` ('own' or 'pooled'), no default; undeclared, rule A raises `NeedsDecision` at the first such paragraph; threaded through rule B's fallback, `class_step`, `classify_stands`, `direction_check`; a step-0 item; the dry run prints both readings | docstring 29-34; `REPEAT_VARIANCE` and `se_rule_a` 437-466; `se_rule_b`, `look_se` 468-497; `class_step` 529; `step0_report` item; tests `test_F1_...` and the amended `test_rule_a_...`; §2, §3, §4 item 3, §8 |
| F2 | a paragraph with no read is never complete; an incomplete step is returned unplaced and counts in the 90% rule; jitter completeness computed from the sample when its paragraphs state their planned reads, else taken from the caller (printed which), else a stop | docstring 16-18, 62-63; `Paragraph.complete` 185-187; `class_step` 532-535; `jitter_completeness` 641-648; `direction_check` 651-680; `report_direction`; tests `test_F2_...` (2) |
| F3 | a paragraph id repeated in an essay, a look or a stand stops with the ids named | docstring 14-16; `_no_repeated_pids` 190-198, called at 213, 230, 242; test `test_F3_...` |
| F4 | what the 45 reproductions test, and strict against loose matches | §5 ("What the 45 test") |
| F5 | a WITH failing both flags: "neither measure shown to fall on its own"; each qualification of a qualified WITH named in plain words and printed | docstring 60-61; `wording` 604-611; `direction_check` 692-708; `report_direction`; `test_wording_...` and `test_qualified_...` amended |
| F6 | departure scores whole numbers 0-4 and LG −3..+3, else a stop; the gate fails unless all 28 departure probes are scored and refuses other ids; `probes` now a required argument of `reader_gate` | docstring 74-77; `DEP_SCALE`, `LG_SCALE`, `N_DEPARTURE_PROBES` 773-774; `_score` 794-798, used at 833, 870, 905-906, 929, 948; `reader_gate` 937-970; tests `test_F6_...` (2) |

| E2 | rule B for a look of fewer than two paragraphs, as #85's draft states it at c718267, counted as the head decided: not computed, the step not available and left out of rule B's counts, the number printed; `q1_fallback` removed; the dry run declares `repeat_variance='pooled'` (the draft's E3) | docstring 40-44; `se_rule_b`, `look_se`; `StepClass.available`, `status`, `labels`; `class_step` (an empty look stops first; rule B with q < 2 not available); `direction_check` (`W_unavailable`, `per_stand_unavailable`); `report_direction` and `_na`; tests `test_E2_...` (3); dryrun88.py |

Diff against the committed first version (b5d6e25): stepclass88.py +155 −48 lines, test_stepclass88.py +123 −18,
RESULTS.md about +110 −35, repro88.py +1 −1 (one call passes `jitter_complete=True`), dryrun88.py +12 −4 (both F1
readings, jitter completeness from the sample).

## Files

- `brief.md`: the brief, verbatim.
- `stepclass88.py`: the module. `test_stepclass88.py`: 45 tests.
- `repro88.py`; `repro88-output.txt`, `repro88-results.json` (after [E2]); `repro88-output-run3.txt`,
  `repro88-results-run3.json` (after the errata, before [E2]); `repro88-output-run1.txt`,
  `repro88-output-run2.txt`, `repro88-results-run2.json` (before the errata).
- `dryrun88.py`; `dryrun88-output.txt` (after [E2]); `dryrun88-output-run3.txt` (after the errata, both F1
  readings); `dryrun88-output-run2.txt` (errata module before the docstring line); `dryrun88-output-run1.txt`
  (before the errata).
- `pytest88-output.txt` (45 passed, after [E2]); `pytest88-output-run4.txt` (43 passed, after the errata);
  `pytest88-output-run3.txt` (43 passed, before the docstring line); `pytest88-output-run2.txt` (37 passed,
  before the errata);
  `pytest88-output-run1-failed.txt` (the first run, 1 failed in a test).
- `review.md`, `review-probe-*`: starscream's review and probes (not the owner's).
- `errata88-probe-adv88.out`, `-adv88b.out`, `-adv88c.out`: the reviewer's probes rerun against the errata module.

tracker #88

STATUS: done (errata F1-F6 and the [E2] addition), records/runs/20261028-step-classing/; not committed by the owner; not rechecked.
*Status correction (2026-10-29, tracker #104):* rechecked: PASS at b44a9a5 (F1-F6 closed, the E2 coding accepted); the errata are committed at 1f884d5 and 53d3b55 (all on main).
