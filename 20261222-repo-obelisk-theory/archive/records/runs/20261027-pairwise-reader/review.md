# Review: pairwise reader (tracker #50) and blur-study addendum A (tracker #58)

```text
tracker: #50, #58   owner: quintus-prime   reviewer: starscream
reviewed: d5a31ad (DESIGN.md, BLUR-STUDY.md v1, predictions.md, pairwise_sim.py, fisher_plan.py + output),
  afc0601 (RESULTS.md, pairwise_sim_output.txt, pairwise_sim_report.json, pairwise_sim_time.txt,
  check_predictions.py + output, diag_span.py + output), 84221e6 (BLUR-STUDY.md with the §7 corrections and
  addendum A). Run folder clean at 84221e6 when reviewed. Files were extracted with `git show` into an
  empty scratch directory, and everything ran from there with `python3 -I` and at most 3 workers.
verdict: PASS WITH CHANGES (13 findings). The simulation and its headline reproduce exactly. Findings
  F1 to F3 must be closed before BLUR-STUDY.md §7 or A.4 goes to Will or is frozen.
```

## What I reproduced

- **The predictions came before the run.** d5a31ad (14:48:45 −0500) holds predictions.md and
  pairwise_sim.py. The run started at 14:49:00. The output header prints:
  - predictions sha256 `24ca780d…efdb2a7`, which equals the committed blob and the current file;
  - script sha256 `2d89be9f…6d5f`, which equals the committed blob;
  - HEAD d5a31ad.

  The only untracked files at run time were the redirect targets. predictions.md has not changed since.
- **Self-test.** `--selftest` on the committed script gives 22 of 22 PASS. One of these is vacuous (F12).
- **Simulation subset.** I reran four cells from the committed functions and seeds:
  - N = 60, s = 0.1, random (100 replicates);
  - N = 60, s = 0.05, adaptive (100);
  - N = 200, s = 0.05, adaptive, m up to 128 (20). This is the headline cell;
  - the bias arm at N = 60, s = 0.05, adaptive (100).

  I compared every float field of `summarise()` (22 rows) with `pairwise_sim_report.json`. The **maximum
  absolute difference is 0**. Wall time was 258 s on 3 workers.
- **Scoring.** `check_predictions.py` rerun on the committed report gives output identical to the
  committed file.
- **Headline (item 4), as worded, holds within the declared comparator.**
  - With m ≤ 32, the best E_T is 0.0351 scale, which is 0.032 cone.
  - E_A in the same cell is 0.0165 scale, 0.015 cone.
  - At m = 128, E_A is 0.0129 scale, 0.0116 cone, and E_L is 0.0115 scale, 0.0104 cone.

  No cell with m ≤ 32 has E_T at or under 0.0111. "Pinned" means E_A, which is an *ideal* pinning (F9).
- **The equations-only claims (item 3), derived independently.**
  - The Fisher information of one probit comparison is at most φ(0)²/(¼s²) = (2/π)/s².
  - A rater with noise s/√2 carries 2/s².
  - At equal *total* calls, one comparison serves two passages, so the sd ratio is √(π/2) = 1.2533. ✓
  - With random partners of density 1, ∫φ²/(Φ(1−Φ)) du = 1.8064, so the information is 1.806/s per
    comparison and sd = √(s/(1.81m)). ✓ The rater ratio is 1/√(1.81s) = 3.33 at s = 0.05. ✓ The m for
    0.0111 is 225, 449 and 899. ✓
  - A per-passage bias b_i is a shift of the seen position, so the estimate converges to x_i + b_i and
    the bias does not shrink with m. ✓
  - Wording issues are in F8.
- **#29's independence assumption (item 6).** RESULTS §6 states it correctly. #29 used independent
  isotropic blur. A pairwise reader's errors share drift and a bend. Neither E_T nor E_L can stand in for
  #29's blur, and a twin under the correlated model is required. This matches SCOPE §2.4's own clause.
- **Budget arithmetic (item 7).** Every row of BLUR-STUDY §4 adds up:
  - steps 1–3 plus the date probe = 22.6N + P, giving 585 and 2,001;
  - step 4 = P + 8(N+P), giving 380 and 1,400;
  - step 5 = 8N;
  - totals 1,185 and 4,161.

  The *Will-facing* figures do not add up (F3).
- **Quotations (item 8).**
  - W-030's scope text "ONLY as a declared synthetic law for driving test worlds and experiments: it is
    labelled ours and is not a claim about real systems" matches `theory/APPROVALS.jsonl` word for word.
    It is the record's reading, attributed as such; Will's words were "okay agreed".
  - W-031's verbatim matches.
  - W-032's wording "positions known to a hundredth of the cone's height; three hundredths only with
    five looks in a row." matches. The W-032 line was added once (09eed73) and never edited.
- **Nothing is stated as adopted (item 9).** Every ruling is quoted with its "approved, not ratified"
  status. The conversion is "declared, not adopted" throughout.

## Findings, by severity

### Major

**F1. The fit's squeeze is the prior's work, and the blur study cannot reproduce that prior on real data.**
I regenerated the random arm's outcomes from the committed seeds without fitting and checked two things.

- **m = 2.** The comparison graph (two perfect matchings) is disconnected. It has 2.7 components on
  average at N = 60 and 3.5 at N = 200, so the offsets between components are set only by the prior.
- **Larger m (Ford 1957; Zermelo 1929).** The win digraph is strongly connected, which is when an
  unpenalised Thurstone or Bradley–Terry ML estimate exists, in:
  - 0 of 100 runs at N = 60 for s ≤ 0.1 and m ≤ 16;
  - 4 of 100 runs at s = 0.1, m = 32;
  - 0 of 20 runs at N = 200 for s ≤ 0.1 and every m ≤ 32.

So in the regime the blur study uses (m = 8), the positions are a MAP fit to data that do not determine
them. The span is set by the prior N(0.5, 0.5²) in *scale units with s known*.

This answers item 5:
- **Is the shrinkage a known property?** Yes. It is the expected behaviour of a penalised (MAP)
  paired-comparison fit under separation, not a new property of the method. The outward bias of
  finite-sample ML (the bias Firth 1993 corrects) is a plausible extra cause of the stretch.
- **Is the stretch a selection effect?** The run did not show that. The random arm also stretches: the
  slope is 1.04 at s = 0.05, m = 32 and 1.04 at s = 0.2, m = 16.
- **Is pinning the cure, or should the fit be penalised?** Pinning removes only the straight-line part
  of the bend. The more basic cure is to choose a fit whose shrinkage is modelled and invariant to the
  unknown s, then simulate that exact fit, and pin as well for units. Two options:
  - estimate the variance of the positions' prior from the data (empirical or hierarchical Bayes);
  - use a Jeffreys or Firth penalty, with a design that keeps the win graph connected.

Consequences:
- **DESIGN.md §3 is wrong in the regime that matters.** It says "the simulation's fit with s known
  matches the anchored real fit up to the anchoring error". On real data the fit is made at s = 1 with an
  unspecified "weak prior". A N(0.5, 0.5²) prior at s = 1 is a prior of sd 0.5·s in scale units, which is
  20 times tighter at s = 0.05. The squeeze would then differ by a large, s-dependent factor.
- **The blur study's step 2 depends on that prior.** It reads s "through the simulation" using the
  slopes (0.71 / 0.97), and it checks E_S against the simulation's E_S. Both depend on the prior *in
  units of s*, which on real data requires knowing s. That is circular. The precondition rerun that
  BLUR-STUDY asks for (slopes for every s at m = 8) does not fix this unless the real fit's prior is
  specified first and the simulation uses exactly it.

**F2. The model check compares a pinned measured figure with an unpinned simulated one (BLUR-STUDY step
2).**
- Step 2 measures "the replicate error at m = 8 after pinning (E_S)". The check compares it with "the
  simulation's E_S", which is computed on the raw, mean-removed fits (`metric_between`, with no affine
  map).
- Pinning each run onto fixed targets undoes the shared squeeze, and so it inflates the run-to-run
  difference by about 1/slope. That is about 1.4 at s = 0.05, m = 8, random (slope 0.71).
- A reader behaving exactly as modelled would then land outside the ±25% band and produce NO PROJECTION.
  This is the same class of error that the §7 correction (E_T to E_S) fixed one level up.
- The simulation must report E_S after the protocol's *actual* pinning rule (F5), not after the oracle
  map, and the check must compare like with like.

**F3. Route 2 reads motion looks before the conversion is fixed, and the call counts given to Will are
wrong.**
- **Item 8's question.** Route 2 does read motion looks: Set C (the stands' looks) gets five step-1 reads
  plus the date probe before the conversion is fixed. Only the *analysis* is sealed.
- **This contradicts BLUR-STUDY §2's own opening rule.** "The study must not read any look of a cell the
  motion test could later use, unless the conversions … are declared first". A.0 calls that rule "Route
  2's".
- **No sealing mechanism is specified.** The design does not say who holds the raw per-paragraph scores
  in the call logs, whether they are hashed or withheld, or whether they are reused by the later motion
  test. Per-stand counts with 2 to 5 windows each are printed.
- **§7, the question to Will, understates Route 2's cost.** It says it "describes Route 2" and quotes
  "about 600 to 2,000 calls". That omits Set C's 6C = 240–900 calls (§4's own Route 2 row). The true
  figure is about 825–2,900. The "full" option (1,200–4,200) also omits Set C.
- **A.4 understates it too.** It tells Will the sign test comes "at no or little extra cost". Under Route
  2 it costs up to about 45% more than steps 1–3.
- **The Route 1 note is wrong as well.** §7's closing note says Route 1 runs "at the same cost". Under
  Route 1, P becomes the stands' paragraphs (C ≈ 40–150), so N ≈ C + 7 anchors. Steps 1–3 plus the
  probe then cost 22.6N + P ≈ 1,100–3,700, not 600–2,000.

These are figures Will decides on. They must be corrected before either question goes to him.

### Medium

**F4. As specified, the sign test will most likely return NO COUNT, and its "against" branch has no
error rate.**
- **The window count depends on choices still open.** The maximum is 11 windows (4 + 2 + 5) only if the
  Federal Farmer on the House has 6 looks. The reader protocol's spot check assigns only Federal Farmer
  IX–X to that subject (SCOPE §1.2). Under a publication-date clock (SCOPE §7 question 3, still open),
  II–III (pamphlet 1) and VII–X (pamphlet 2) each collapse to one look. In both cases that stand gives 1
  window and the total is 7 < 8, so the outcome is **NO COUNT by construction**.
- **The design should say so, and pre-state the widening.** BLUR-STUDY notes "2 looks and 1 window" but
  not this consequence.
- **"At most 3 stands" is a restriction, not a count of what exists.** It is the audit's chosen stands.
  Hamilton on taxes (5 looks, 4 windows; SCOPE example B) exists and is excluded, defensibly, as a stand
  near the surface. Say that it is a choice.
- **"With our rule" is held to a stricter standard than "against".**
  - "With" needs C/M ≥ 0.75 and a binomial p ≤ 0.05: C ≥ 7 of 8, or C ≥ 9 of 11.
  - "Against" needs only V ≥ C, with no stated error rate under the rule, on at most 11 dependent windows
    from at most 3 stands.
  - Yet "against" licenses "no drawing can be decided by the motion route on stands defined this way".
    The hedge is there. The asymmetry should be stated, or "against" given its own test.
- **The jitter threshold t counts only re-read jitter.** Any change of content between essays reads as
  motion of random sign, which pushes toward V. This is acknowledged via SCOPE example A, but it means
  "against" also fires for a static writer whose essays cover different clauses.
- **The half-step floor fails for q = 1 looks.** It is meant to stop "a one-step change of a single
  paragraph" from counting as a move. With q = 1, a one-step change is 0.1 h > 0.05, so it does count.
- **The claim that the pooled count "cannot carry a drawing's signature" is slightly too strong.** M
  depends on step sizes against t, and the share of still coordinates (which sets the chance of a
  crossing against the rule) depends on which coordinate moves. The leak is small. Word it as "carries no
  usable signature".

**F5. Step P (pinning) is not well defined, and its error is not captured.**
- **Departure, the two-point pin.** The map is fixed entirely by the 1787 anchor and the Confederation
  anchor. Bootstrapping items does not move it. Bootstrapping the anchors' five step-1 reads varies only
  the *target* value, not the anchors' own pairwise positions in the run. At m = 8 those positions carry
  roughly the run's whole error, larger at the scale's ends. So σ_pin is understated by construction.
- **Fallback pools have no anchors.** T2 has no Confederation anchor, and T3's anchors are not listed in
  Set A, so step P is undefined if T2 or T3 is added.
- **Height, the least-squares pin.** "The least-squares line from the run's positions to [step-1 means]"
  regresses the means on noisy positions. That is errors-in-variables in the attenuating direction. With
  m = 8 errors comparable to the true spread of a narrow, three-pamphlet Set B pool, the pinned scale is
  compressed and the pinned errors are understated. Use a Deming or reliability-corrected fit (both
  error variances are measured in the study) and simulate the rule (F2).
- **Odd pools.** A pool with an odd number of items has no perfect matching, and no rule is given for
  the odd item. The simulation used only even N.

**F6. Repeat pairs: the simulated design differs from the protocol's.**
- **The simulation treats every repeat as an independent comparison.** The shares of repeat pairs were:
  - random arm: 22% at N = 60, m = 32 (214 of 960) and 26% at N = 200, m = 128;
  - adaptive arm: 7% (N = 60, m = 32) and 9% (N = 200, m = 128, the 0.0116 headline cell).
- **The documents disagree.** BLUR-STUDY now forbids repeats. DESIGN.md §3 and §7 still allow them: the
  random arm's matchings are unconstrained, and the adaptive arm "uses a repeat only when no new partner
  is left". The owner noted this.
- **RESULTS §4 understates the issue.** It mentions only the adaptive arm's 6–7%.
- **The projections are therefore from a different design.** Check A (m = 32, 64, 128) projects from a
  simulated design that the protocol forbids. Rerun the projection cells without repeats. At N = 60, m
  can be at most 59.

**F7. Adversarial case: a comparator that prefers the longer passage passes every check in the design.**
- **Why it passes.** If the comparator answers on x + γ·length, it is *exactly* a Thurstone case V
  comparator on a shifted scale. So:
  - the swapped-order tenth sees reversal rates that match the model;
  - the model check, E_S and E_2 all pass;
  - if both readers are language models with the same preference, nothing distinguishes it from signal,
    and a small apparent s could lead to "build".
- **What the design does with it.** It names "a bias shared by both readers" as invisible (DESIGN §7) and
  stops there. Yet the reader protocol already carries a word-count-rank partial correlation (its §5),
  which could serve as a cheap control. A frozen check is missing: for example, the correlation of word
  count with the pinned pairwise position minus the present reader's mean, or length-matched pairing.
  Length (verbosity) and order effects are documented for language-model judges.
- **The first-shown variant.** A comparator that always picks the paragraph shown first gives a 100%
  reversal rate on the swapped tenth. The fitted order effect β then diverges; its prior is unspecified.
  The positions collapse to the prior mean, the height pin's regression is degenerate, and s lies outside
  the grid. The design reaches no clean verdict: it neither passes nor stops cleanly. Freeze a reversal
  threshold and a β bound that give a named STOP.

### Low

**F8. E0–E2 wording.**
- **E0.** "At equal calls per passage" should be "at equal total calls". With equal comparisons per
  passage against equal rater calls per passage, the ratio is √π = 1.77, not 1.25.
- **E1 is an asymptotic statement.** The random arm at s = 0.05 never reaches it in the grid: 0.051
  against 0.029 at m = 32, and 0.021 against 0.015 at m = 128. predictions.md's "the simulation's random
  arm at large m mostly confirms this arithmetic" did not hold. The misses table records this; DESIGN §1
  still states the √(s/m) law without the qualifier.
- **E2's "a second reader … sees it" was refuted by the run.** RESULTS and BLUR-STUDY say so. DESIGN §1
  and §5.1 still say it.

**F9. "Pinned" means pinned with the truth.**
- **What E_A is.** E_A is the least-squares map onto all true positions. The headline (0.015 and 0.0116)
  and RESULTS §1 ("after the scale was pinned at both ends"; three hundredths "within reach … once the
  scale is pinned") describe an oracle.
- **What is disclosed.** §10 discloses this.
- **Where the label is needed.** The plain-words section and the commit headline should say "ideal
  pinning". The real pin adds σ_pin (F5).

**F10. "Up to threefold" comes from m = 2, where the comparison graph is disconnected.** At the blur
study's m = 8, E_S/E_T is 0.6–1.0, an understatement of at most about 1.7 times.

**F11. The question to Will names the bar in the head's words.** BLUR-STUDY §7 says "as your ruling asks:
'positions known to …'". These are the head's offered words, which Will accepted with "Ok". "The words you
approved" would be exact. The question is otherwise clean of labels (principle 4).

**F12. One self-test check is vacuous.** "Swiss repeats counted … reps_total >= 0" always passes.

**F13. The D7 option is called "in force" while it is still open.** DESIGN §2 says "the D7 option in force;
default text shown", but BLUR-STUDY says D7 is still open and the default text is provisional. Say
"provisional".

## What I did not check

- **The reviewer probes that refit the model were not run.** A PreToolUse hook (ml-pipeline) blocked my
  script, reading the probit fit as ML training. I did not work around the hook or change its setting.
  Three probes were dropped:
  - refitting with prior sd 0.05 and 5;
  - redrawing the adaptive outcomes on fixed pairs, to test the selection explanation of the stretch;
  - a simulated length-biased comparator.

  F1's prior argument rests on the connectivity and Ford-condition counts, which I did run without
  fitting, and on algebra. F7 rests on the exact equivalence to case V.
- The other simulation cells, the full 1,120-task run, `diag_span.py` (its slopes are taken as reported)
  and `fisher_plan.py`'s band model for the adaptive arm.
- Whether the three drawings all require height and departure to be non-increasing (flow C2/C3; SCOPE
  §1.1). Taken as stated.
- The §3 topic rule was not run on the corpus, so the counts of Set B paragraphs, Set C paragraphs and
  stand looks are unverified. No Founding Reader tool was called.
- RESULTS §9's sequencing question beyond its plain-words form; the other prediction verdicts line by
  line (the scoring script reproduces); runtime accounting.

REVIEW: pass with changes (13 findings), records/runs/20261027-pairwise-reader/review.md

---

## Recheck (tracker #50, #58), after the errata and the v2 run

```text
rechecked: c7a6e99 (errata F1-F13; predictions-v2.md and pairwise_sim_v2.py committed before the run) and
  8524a51 (v2 results; DESIGN.md, BLUR-STUDY.md and RESULTS.md filled in). The run folder was clean apart
  from review.md. Files were extracted with `git show` into an empty scratch directory and run with
  `python3 -I`, at most 3 workers.
verdict: PASS WITH CHANGES (5 findings, R1 to R5). All 13 original findings are closed as worded. R1
  should be closed before step 2 is frozen. R2 should be closed before the question goes to Will.
```

### What I reproduced

- **predictions-v2 came before the run.** c7a6e99 (15:33:07) holds predictions-v2.md (sha256
  `25c6cd57…ba355`) and pairwise_sim_v2.py (`e4fb1135…b374`). The v2 output header prints both hashes,
  HEAD c7a6e99, and that c7a6e99 is the last commit touching predictions-v2.md. Only the redirect targets
  were untracked. The run took 15:33:18 to 15:50:09.
- **Self-test.** `--selftest` on the committed v2 script gives 14 of 14 PASS.
- **Four v2 conditions, rerun.**
  - G1: pool 61, s = 0.05, random, 100 replicates.
  - G2: pool 200, s = 0.05, adaptive, m up to 128, 20 replicates.
  - G3: always-first comparator (50 replicates) and length comparator at γ = 0.03 (200 replicates).

  The ml-pipeline hook did **not** fire this time. The driver calls the committed module's own `task()`
  and `summarise()` on the committed seeds, which is the same computation as the CLI restricted to those
  conditions, and no fit of my own. I compared 185 float fields with `pairwise_sim_v2_report.json`: the
  **maximum absolute difference is 0**, and every integer field (convergence, NO PIN and stop counts)
  matches. Wall time was 448 s.
- **The headline holds.**
  - With the regression pin, pool 200, adaptive, s = 0.05: E_R is 0.0150 scale (0.0135 cone) at m = 128
    and 0.0213 (0.019 cone) at m = 32.
  - No cell reaches 0.0111 scale at any m up to 128.
  - The two-anchor pin flattens out at 0.0506 scale (0.046 cone) at m = 64 and 128.
- **The stop rates hold.**
  - Length stop: 199/200 at γ = 0.1; 39/200 at γ = 0.03; 2/200 at γ = 0; 30 across the G1 and G2
    snapshots (R4).
  - Order stop: 50/50 always-first; one firing with a good comparator (pool 31, s = 0.2, m = 4).
- **Scoring is honest.** `check_predictions_v2.py` rerun on the committed report gives output identical
  to the committed file. RESULTS §12.3 reports the misses as scored:
  - Q2: 6 of 9 missed.
  - Q3: 2 of 3 parts missed.
  - Q6, Q8 (adaptive only) and Q14 (convergence) missed.
  - Q13: two of four parts missed.
- **The pre-run disclosure of Q3 is real.** predictions-v2 §3 discloses, before the run, the convergence
  probe and that b/s "will probably be far above 1.6". It also says Q2, Q3, Q4 and Q6 were left
  unchanged.
- **The scorer's timing is consistent but not provable.** `check_predictions_v2.py` entered git only with
  the results (8524a51). "Written before any v2 figure was seen" rests on its file time (15:34), before
  the run ended at 15:50. The v2 script prints nothing until all tasks finish, so the claim is consistent
  with the record, but git cannot prove it.

### The 13 findings, as worded

| finding | closed? | where |
|---|---|---|
| F1 squeeze from an s-tied prior | yes. The fit is empirical Bayes in comparator units and never uses s; "wrong in the regime that matters" is stated; the selection explanation is withdrawn; Firth is named. Residual: R1 | DESIGN §3, RESULTS §5, §12 |
| F2 pinned against unpinned | yes. The model check is pinned against pinned, and v2 shows E_RS/E_R at 0.92–1.01. The unpinned figure is now 2–6 times too small, and it is retired | BLUR-STUDY step 2 |
| F3 Route 2 and the call counts | yes. Route 2 is dropped. I verified every row of the Set B and Route 1 tables (Route 1: 1,102, 3,698, 736, 2,606, 376, 1,256, 2,254, 7,710). The question to Will and A.4 carry 600–2,000 / 1,100–3,700 and 1,200–4,200 / 2,300–7,700, plus the widening. Residual: R2 | BLUR-STUDY §2, §4, §7, A.0, A.4 |
| F4 the sign test | yes. 11 or 7 windows stated, "no count by construction" written down, the widening planned and costed. "Against" has its own binomial test against a ceiling of 0.10 at p ≤ 0.01, with an error rate. The floor is now one step / min(q). The signature is "no usable" signature. The three stands are called a choice | A.0, A.1 |
| F5 pinning | yes. PIN-R is corrected for reliability, with NO PIN if R < 0.2. PIN-2's error comes from pinning each run separately, and the shared target error is reported as calibration. Fallback anchors are named (T3, T5; T2 by PIN-R only). Odd pools sit out one item per round. Residual: R3 | DESIGN §4, BLUR-STUDY step P |
| F6 repeats | yes. No pair is repeated in either document or in v2 (0 repeats), and the v1 shares are disclosed | DESIGN §3, §7; RESULTS §4 |
| F7 adversaries | yes. Both stops are frozen and simulated. The length stop is stated to miss a preference shared with the present reader. Residual: R4 | DESIGN §2, BLUR-STUDY step 2 |
| F8 E0–E2 wording | yes | DESIGN §1 |
| F9 ideal against honest pinning | yes | RESULTS §1, §3, §8 |
| F10 "up to threefold" | yes | RESULTS §1, §8; BLUR-STUDY step P |
| F11 "the words you approved" | yes | BLUR-STUDY §7 |
| F12 vacuous self-test | yes (v2 checks sit-outs; I did not read that check line by line) | RESULTS §4 |
| F13 the D7 option | yes ("provisional") | DESIGN §2 |

**The three post-v2 changes are labelled correctly.** They are: 16 comparisons or more swapped repeats;
no adaptive figures from cells whose fits did not converge; departure pinned by PIN-R. Each is marked
"proposed after v2, for review (not applied)" in BLUR-STUDY step P and DESIGN §2 and §4, and RESULTS
§12.4 lists them as not applied. Step 2 still reads m = 8, so the applied design and the question's
numbers agree.

**Nothing is adopted, and W-032 is unchanged.** The W-032 line appears only as unchanged context in the
diff since 09eed73, and every quotation of it matches.

### New findings

**R1 (medium). The b/s table assumes a pool that spans the whole scale.**
- Step 2 reads s by inverting v2's table of the apparent unit b/s against s. The model check and check
  A both work "at the inverted s".
- The fit is invariant to scaling positions and s together, so b/s is a function of the pool's spread
  measured in units of s (with N, m and the distribution's shape), not of s alone.
- v2 tabulates it only for positions uniform on the whole scale (sd 0.29).
- A real Set B pool (three pamphlets, two topics) may span much less. Take a pool of sd about 0.1 at
  s = 0.05, a third of the full spread. It behaves like the full-scale table at s ≈ 0.14 and gives
  b ≈ 0.35 × 0.39 ≈ 0.14. That is below the table's m = 8 range (0.30–0.42), so the outcome is NO
  PROJECTION, or a wrong s if the table is stretched.
- The pool's spread can be estimated from the step-1 means. Index the tables by spread/s, or simulate
  the study's own pool with the step-1 means as truth, before step 2 is frozen.
- At m = 8 the table separates the readers weakly anyway: b is 0.30, 0.33 and 0.42 for s = 0.05, 0.1
  and 0.2. The owner says so in proposal 1.

**R2 (medium). The question to Will is missing one consequence and depends on one proposal.**
- **The Route 1 consequence.** BLUR-STUDY §6 adds that under Route 1, the stands read here must either
  have the cell list, look rule, subject boundaries and date rule frozen first, or be left out of the
  later motion decision. That is a consequential restriction on option 1, the head's pick. The question
  to Will (§7) and A.4 do not mention it. Principle 4 says such restrictions are put to Will.
- **The costs if proposal 1 is taken.** If the head takes proposal 1 (16 comparisons), steps 2–3 cost
  17.6N each. Steps 1–3 then come to about 1,000–3,500 calls on the pamphlets (40.2N + P) and about
  1,900–6,500 on the essays (40.2N + C). The question's numbers must change with it.

**R3 (low). Two pin results follow from the declared present reader.** State them as declared
consequences, not as findings about the pins.
- **PIN-R ≈ ideal (0.0150 against 0.0147).** The simulated present reader is unbiased, linear in the
  truth and dithered (0.5-step jitter), so regressing on 200 of its means is nearly an oracle. It says
  nothing about a real present reader's calibration, which PIN-R imports.
- **PIN-2's floor of about 0.05.** It can be computed from the declarations alone. A1's five-read target
  at 3.2 steps with 0.5-step jitter has sd 0.063 scale, so the unit's relative error is 0.079. The
  RMS of u × 0.079 over uniform u is **0.046**, matching the measured 0.0506. A real reader with little
  jitter would instead give a fixed rounding bias: round(3.2) = 3 is a 6% unit error.

**R4 (low). The stop-rate counts disagree and use snapshots as the unit.**
- DESIGN §2 says the order stop "fired once in 2,400 runs"; RESULTS §1 and §12.1 say 3,900.
- The 3,900 counts snapshots (each run once per reported m). It also counts the length-preferring
  comparators as "a good reader". The good-comparator snapshots alone number 3,500.
- "30 of 3,300 other runs" for the length stop is likewise snapshots of about 1,020 distinct replicate
  pairs, with the stop evaluated on run A.
- Say "run snapshots", and give one count.

**R5 (low). Some text is stale.**
- BLUR-STUDY's header still says v2 is "NOT YET RUN", and that every v2 figure "needs the v2 run first".
- DESIGN §3 says "(… G2; pending v2)".
- DESIGN's file list omits the v2 files.

### What I did not check in the recheck

- The other v2 conditions (G1 at pool 31 and at s = 0.1 and 0.2; the rest of G2; G3 at γ = 0 and 0.1).
- The empirical-Bayes update and the reliability correction, line by line.
- The widening's "a few hundred calls", an estimate that is counted only at step 0.
- Whether the v2 self-test's sit-out check is non-vacuous.

REVIEW: pass with changes (5 findings), records/runs/20261027-pairwise-reader/review.md
