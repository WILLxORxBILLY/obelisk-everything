# Design: a reader that only orders passages (tracker #50)

```text
tracker: #50   owner: quintus-prime   reviewer: starscream (to be named by the head; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468, base HEAD 8b77aa7; nothing committed by the owner
status: a DESIGN, not a frozen protocol. Nothing adopted. No model called. pairwise_sim.py ran at
  afc0601 (RESULTS.md). Starscream's review (review.md, 13 findings) applied in place; every change is
  marked "applied after review (Fn)". The v2 simulation (pairwise_sim_v2.py, predictions-v2.md,
  committed at c7a6e99) ran after that; its figures are filled in and marked "v2" (RESULTS.md §12).
  Three design changes it suggests are marked "proposed after v2, for review"; they are not applied.
  Starscream's recheck (review.md, R1-R5) applied in wording and tables only, marked "recheck Rn".
inputs: records/runs/20261027-real-motion-scope/SCOPE.md (v4; §1.1, §2.2-2.5, §6, §7 questions 1, 5,
  6, 8); records/runs/20261022-ratification-reader/PROTOCOL.md v3.7 (draft; §3, §4, §5.3, §6.1, §7.2,
  §9 step 3, §10, §13) and probes.jsonl; records/runs/20261025-ident-test-v4/RESULTS.md (#29);
  theory/APPROVALS.jsonl W-031, W-032, W-035.
files (updated, recheck R5): brief.md, DESIGN.md (this), predictions.md, pairwise_sim.py,
  fisher_plan.py, fisher_plan_output.txt, BLUR-STUDY.md; after the v1 run: pairwise_sim_output.txt,
  pairwise_sim_report.json, pairwise_sim_time.txt, check_predictions.py (+ output), diag_span.py
  (+ output), RESULTS.md; after review: review.md, predictions-v2.md, pairwise_sim_v2.py; after the
  v2 run: pairwise_sim_v2_output.txt, pairwise_sim_v2_report.json, pairwise_sim_v2_time.txt,
  check_predictions_v2.py (+ output).
```

Three layers are kept apart. **Ruled** is what Will decided, quoted from `theory/APPROVALS.jsonl`.
**Found** is what a record measured or derived. **Proposed** is this design's own suggestion, which
binds nothing until the head takes it to Will or into a protocol.

## 1. The question and the bar

**Ruled (W-032, 2026-10-26).** Will answered "Ok" to the head's offer to record his ruling "in the
words \"positions known to a hundredth of the cone's height; three hundredths only with five looks in a
row.\"" The record reads it as a bar on blur in positions, approved not ratified.

**Found (SCOPE §2.2).** The present reader rounds height to tenths of the cone (h = score/10). If true
heights fall evenly within a step, rounding alone gives a spread of about 0.1/√12 ≈ 0.029: nearly three
times the bar. Departure (0–4) has no distance per step at all.

**The question (brief).** Can a reader that only orders passages ("which of these two is more X on
this axis") give fine positions with blur at or under a hundredth, and at what cost in calls?

**What the equations already say (stated, not a finding; predictions.md E0–E2).**
- A comparator that orders two passages correctly with probability Φ(Δ/s) carries, per call, at most
  (2/π)/s² of Fisher information, and that about the difference of the two positions. A continuous
  rater whose per-call noise is s/√2 (the rater that, compared with itself, would give the same Φ(Δ/s))
  carries 2/s² per call about one position. At equal **total** calls this makes the pairwise error at
  least about 1.25 times the rater's under ideal pairing, and about 1/√(1.81·s) times it under random
  pairing (3.3 times at s = 0.05). (*Applied after review (F8):* the earlier text said "at equal calls
  per passage". Comparing equal comparisons per passage with equal rater calls per passage gives √π ≈
  1.77 under ideal pairing, because one comparison serves two passages.) **At equal calls and matched noise, ordering is never more precise
  than rating.** A pairwise
  reader wins only if comparing is genuinely sharper than rating for these readers (a smaller s than √2
  times a rater's noise), or because it avoids a rater's rounding and drift. "Comparative judgement is
  more reliable than absolute rating" is reported for human judges; it is **not shown for these
  readers**, and the simulation cannot test it: it takes s as given.
- With random partners, only partners within about 2s of a passage are informative, so the error falls
  as √(s/m), not as s/√m (predictions.md E1). *Applied after review (F8):* this is an **asymptotic**
  statement. The simulation's random arm at s = 0.05 never reached it in the grid: 0.051 against 0.029
  at 32 comparisons, and 0.021 against 0.015 at 128 (RESULTS §3). predictions.md's "the simulation's
  random arm at large m mostly confirms this arithmetic" did not hold.
- A bias a reader carries for one passage in every comparison moves that passage's position by the bias
  whatever the number of comparisons. A bias two readers share is invisible to any comparison.
  *Applied after review (F8):* a bias carried by only one of two readers is in principle visible in
  their difference, but the simulation showed it is **not visible in practice** unless it is comparable
  to the comparator's own error. A bias of 0.01 under errors of about 0.04 raised the two-reader
  difference by at most 0.002 (RESULTS §3).

So the decisive unknown is s for a real reader. The simulation turns any measured s into a blur and a
call count; the blur study (BLUR-STUDY.md) measures s.

## 2. What the reader is asked (proposed)

**One pair, one axis, one call.** Each call shows two blinded paragraphs (the reader protocol's §7.2
blinding script) and the topic's provision text (the units of its §3 table, verbatim, as in §6.1), in a
fresh context with no tools, and asks one question. One axis per call keeps a judgement on one axis
from colouring another (a halo). Asking all axes in one call is cheaper by the number of axes and is
the fallback if the budget forces it; it is then labelled as such.

**Prompt (draft, to be frozen with the protocol that uses it).**

> You will see two paragraphs of 18th-century political writing, PARAGRAPH 1 and PARAGRAPH 2, and a fixed
> reference text, A: the United States Constitution as signed on 17 September 1787, with no
> amendments. Both paragraphs discuss this part of A: {provision text(s), verbatim}. For each paragraph,
> consider its own central claim; if it reports a claim in order to answer it, consider the answer. Do
> not try to identify the authors. {AXIS QUESTION} Answer even if the two seem equal. Reply with JSON
> only: {"answer": 1|2, "confidence": 1|2|3}.

The axis questions reuse the rubric of the reader protocol's §6.1 word for word where possible, so that
the pairwise reader is the same declared mapping, read comparatively:

- **Height.** "Which paragraph's central claim could be shown false by less possible evidence: closer
  to a principle or definition no observation could overturn, further from a concrete, checkable claim
  about facts, numbers, mechanisms or named events?"
- **Departure** (the D7 option Will picks; the default text, shown here, is **provisional** until he
  answers; *applied after review (F13)*, which corrected "the D7 option in force"). "Which paragraph's central claim is
  harder to hold together with A as written? This is not whether the author approves of A." followed by
  the §6.1 DEPARTURE item's guidance for describe and recommend, unchanged. Under D7 option 1, pairs are
  formed only within one KIND (describe with describe, recommend with recommend), because the two kinds
  are then read on different questions; under option 2, across kinds. KIND is read once per paragraph by
  the present reader's prompt (one call), not by the pairwise reader.
- **Direction, LG.** "Which paragraph's central claim is more about the union as a whole, the national
  government or the country among nations, and less about the several states, their governments, courts
  and communities?"
- **Direction, IO.** "Which paragraph's central claim is more about ends (effects, purposes, outcomes)
  and less about means (powers, resources, revenue, officers, procedures)?"

**Forced choice, no "equal".** Under the Thurstone model a near-tie is answered at random, which is
what the fit expects; an "equal" option would need a tie model (Rao–Kupper or Davidson) and a frozen
rule for its use.

**Display order.** Which paragraph is shown first is drawn by a frozen seed and logged; the fit carries
one extra parameter β for an advantage of the first-shown paragraph, with prior N(0, 1) in comparator
units. A tenth of pairs is asked a second time in the swapped order (§5), which measures the position
effect directly. Those repeats are **excluded from the fit**.

**Two frozen stops (applied after review, F7).**
- **Order stop:** STOP (order) if the swapped repeats are answered for the other passage in 60% or more
  of cases, or if |β̂| ≥ 1 comparator unit.
  - Why: a comparator that always picks the first-shown paragraph gives a reversal rate of 1. Its β then
    runs off, the positions collapse to the prior, and no other check gives a clean verdict.
  - A reader behaving as modelled reverses at most half the time on any pair.
- **Length stop:** STOP (length) if the Spearman correlation between word count and (pinned pairwise
  position − the present reader's mean position) has |ρ| ≥ 0.3 with two-sided p ≤ 0.01.
  - Why: a comparator that prefers the longer passage is *exactly* a Thurstone case V comparator on a
    shifted scale, so every model-based check passes it.
  - The control compares the pairwise reader with the present reader. **A length preference both share
    is invisible to it**, as any shared bias is (§7).
  - The reader protocol's own word-count partial correlation (its §5) is reported beside it.

**Counting convention for stop events (recheck R4; the same in RESULTS §12).** Stops are counted per
**run snapshot**: run A of one replicate at one reported number of comparisons. "Good comparator" means
the good comparator and the length comparator at γ = 0, and nothing else. On that convention, v2 has
**3,500 good-comparator snapshots**, from 1,220 distinct replicates.

**What v2 measured (RESULTS §12).**
- **Length stop:**
  - **Against the adversary:** fires in 199 of 200 snapshots at a strong length preference (γ = 0.1, a
    third of the passages' spread) and in 39 of 200 at a weak one (γ = 0.03).
  - **False alarms:** **32 of the 3,500 good-comparator snapshots** (0.9%).
- **Order stop:**
  - **Against the adversary:** fires in 50 of 50 always-first snapshots.
  - **False alarms:** **1 of the 3,500 good-comparator snapshots**. It came at 4 comparisons in a pool
    of 31, where only about 6 pairs are asked twice. It never fired in the 2,900 snapshots at 8 or more
    comparisons.
- *Proposed after v2, for review:* require at least 20 swapped repeats before the 60% threshold
  applies, or replace the threshold by a one-sided binomial test against one half at p ≤ 0.01.

**Proposed: fine pairwise reading on height and departure only.** For a lone cell under W-030's rule
the direction around the axis does not change, so direction carries no drawing information; the
direction items serve only to check that a cell is lone (SCOPE §1.1). The present reader's coarse items
suffice for that check, and pairwise direction doubles the cost. Pairwise direction is described above
so that it can be added if the lone-cell check turns out to need finer direction.

## 3. How position is recovered (proposed)

- **Pools.** One pool per topic and axis: the paragraphs to be placed in that topic, the topic's anchor
  passages (§4) and, in a blur study, the measurement items (paraphrases, §5). Departure is defined
  against the topic's provision, so comparisons across topics are not made. All looks of all cells in a
  topic go into one pool, so a step of motion is a difference between passages that are compared with
  each other or with common partners.
- **Pairing.** In rounds; each round pairs every passage once (a perfect matching), so m rounds give m
  comparisons per passage and N·m/2 calls per pool and axis. *Applied after review (F6, F5):* **no
  pair is ever compared twice within a run.** A language model's answers to a repeated pair are not
  independent, so a repeat is not a new comparison. Two schemes:
  - *random*: a **random round robin**. The passages are relabelled at random; the circle method gives
    N − 1 rounds without any repeat (N rounds when N is odd); the rounds are taken in a random order. In
    an **odd-sized pool** the passage matched with the circle method's empty slot sits out that round,
    so each passage sits out once in N rounds. m ≤ N − 1.
  - *adaptive* (Swiss): round 1 random; later rounds pair each passage with the nearest passage in the
    running estimate that it has not met. A passage with no unmet partner left sits out that round,
    and is counted. Concentrates calls where they are informative, but builds the scale from a chain of
    local comparisons, so it can let the whole scale drift slowly (§5.3). It needs m rounds in sequence.

  *Applied after review (F6):* the v1 simulation did **not** follow this rule. It counted every repeat
  as an independent comparison. Repeats were 22% of comparisons in the random arm at N = 60, m = 32 and
  26% at N = 200, m = 128; in the adaptive arm, 7% and 9%. Every v1 projection (RESULTS §3) comes from
  that design. The v2 simulation reran the projections without repeats (predictions-v2.md, G2; RESULTS
  §12; *recheck R5* replaced "pending v2"). Which scheme, and m, are frozen after the blur study.
- **Fit (applied after review, F1; replaces the v1 text).** The fit never uses s.
  - **Model.** Thurstone case V (probit) in the comparator's own units: P(i judged above j) = Φ(x_i −
    x_j + β·[i shown first] − β·[j shown first]).
  - **Prior.** An **empirical-Bayes** prior on positions, x ~ N(μ, τ²), with μ and τ estimated from the
    data, and β ~ N(0, 1).
  - **Fitting.** The MAP is found by Newton's method. μ and τ are then updated by the Laplace rule with a
    diagonal posterior variance, and the two steps alternate until τ settles.
  - **Why it is invariant to s.** Multiplying every true position by a constant and dividing s by it
    gives the same comparisons, hence the same fit. So the fit cannot depend on the unknown s.
  - **Units.** They come only from pinning (§4).
  - Bradley–Terry (logistic) is an equivalent choice; probit is used because the declared comparator is
    probit.
  - **Why the v1 fit was wrong.** It used a prior N(0.5, 0.5²) in scale units with s known. A real fit
    cannot do that: a N(0.5, 0.5²) prior at s = 1 is a prior of sd 0.5·s in scale units, 20 times tighter
    at s = 0.05. v1's statement that "the simulation's fit with s known matches the anchored real fit up
    to the anchoring error" was **wrong in the regime that matters** (review F1).
- **The regime (applied after review, F1).** At the blur study's 8 comparisons per passage, no
  unpenalised fit exists.
  - The reviewer counted the win graphs of the v1 runs. They were strongly connected, which is when an
    unpenalised Thurstone or Bradley–Terry estimate exists (Ford 1957), in:
    - **0 of 100 runs** at N = 60 for s ≤ 0.1 and m ≤ 16;
    - 4 of 100 at s = 0.1, m = 32;
    - 0 of 20 at N = 200 for s ≤ 0.1 and every m ≤ 32.
  - At 2 comparisons the comparison graph itself is disconnected.
  - **So at the study's setting the spread of the recovered scale is set by the prior.** With an
    empirical-Bayes prior that spread is estimated from the data, not imposed. It still differs from the
    true spread. v2 measured by how much. With 8 comparisons per passage and the sharp reader, the
    fitted spread is about 0.06 of the scale against a true 0.29, so the apparent unit is 6.0 times s
    (RESULTS §12; Q3 missed: predicted 1.1–1.6).
  - *Recheck R1.* Because the fit is invariant when positions and s are scaled together, every such
    figure is a function of the **pool's spread measured in units of s**, together with N, m and the
    pool's shape. It is not a function of s alone.
    - v2 simulated only pools spread over the whole scale (sd 0.289), so its tables cover spread/s =
      1.44, 2.89 and 5.77 for that shape only (RESULTS §12.2, the re-indexed table).
    - A pool of another shape, for example narrow relative to its anchors, is not covered.
    - BLUR-STUDY.md step 2 reads the tables by spread/s and says what happens outside them.
  - **Pinning (§4) removes only the straight-line part of that distortion.** A curved remainder stays in
    the error after pinning.
  - A Firth (Jeffreys) penalty is the alternative with a known small-sample behaviour. It is not used
    here because its cost per fit grows as the cube of the pool size.
- **What the fit assumes (case V).** One s along the whole scale; independent comparisons (hence no
  repeated pairs); no ties. If a
  real reader is sharper in the middle of the scale than at its ends, the recovered scale is stretched
  where it is sharp: a smooth distortion, which is calibration (SCOPE §2.3), not blur, and which more
  comparisons do not remove.

## 4. How the scale is anchored (proposed)

The fit gives positions in the comparator's units up to a shift. Two numbers per pool and axis (a shift
and a unit) must be fixed from outside. Neither fixes the conversion to cone units (§6).

- **Departure: the protocol's anchors give both ends where a topic has them.** Each topic's 1787 text
  (const-p025, -p036, -p042, -p067, -p004), presented as "A proposal that the reference text contain the
  following: …" (PROTOCOL §5.3), sits at departure 0 by the rubric: A's own text holds within A. The
  Confederation anchors (T1 aoc-p19, T3 aoc-p03, T4 aoc-p21, T5 aoc-p08) sit at the far end (expected ≥ 2
  of 4 under option 2, ≥ 3 under option 1). **T2 has no Confederation anchor** (aoc-p24 was dropped in
  v3.3), so T2's departure has no upper reference; the amendment anchor bor-p02 (expected 0–2) is too
  close to the lower end to serve. T2 either borrows the unit from the regression below or is left out
  of fine departure. The amendment anchors (bor-p02, -p07, -p10) are checks of order (1787 ≤ amendment ≤
  Confederation), not reference points.
- **Height: the protocol has no height anchor.** Proposed: fix the shift and unit by regressing the
  present reader's mean height score of a pool's passages (several re-reads each, BLUR-STUDY.md step 1),
  mapped by the declared h = score/10, on the pairwise positions.
  - Over a pool of tens of passages, the present reader's rounding enters the regression as independent
    noise in the target and mostly averages out.
  - *Applied after review (F5):* the regressor, the pairwise positions, is itself noisy. Plain least
    squares then attenuates the slope and compresses the pinned scale. The pin therefore divides the
    least-squares slope by the positions' **reliability**, R = 1 − v/var(p), where v is half the
    variance of the two independent runs' difference. It is **NO PIN** if R < 0.2. This is the PIN-R rule
    simulated in v2. It costs almost nothing over an ideal pin onto the truth: at 32 comparisons, adaptive
    pairing, 200 passages, the sharp reader, the error is 0.0213 with this pin against 0.0212 ideal; at
    8 comparisons in a pool of 61, 0.105 against 0.101 (RESULTS §12).
    *A declared consequence, not a finding about the pin (recheck R3).* The simulated present reader is
    unbiased, linear in the truth and dithered (0.5-step jitter), so regressing on its means over a whole
    pool is nearly an oracle. This says nothing about a real present reader's calibration, which PIN-R
    imports whole.
  - The remaining error of the fitted unit is a shared stretch of the scale (calibration), reported, not
    counted as blur.
  - The alternative, two declared height-anchor passages chosen and reviewed like the probes, does not
    exist yet.
- **Departure, the same regression** on the present reader's mean departure score is the fallback for
  T2 and the check on the two-anchor unit elsewhere. Both put departure in the present reader's step
  units (0–4), which still have no distance on the cone.
- **The two-anchor pin and its error (applied after review, F5).** The two-anchor map is fixed entirely
  by the two anchors' positions in the run.
  - Bootstrapping passages does not move it, so a bootstrap over passages understates its error.
  - Instead, **each run is pinned on its own**. The run-to-run difference of the pinned positions then
    includes the pin's own run-to-run error: the anchors' positions differ between runs, and at the
    scale's ends they are the least well placed.
  - The part shared by both runs, the Confederation anchor's target from the present reader, is reported
    separately as calibration. It is the standard error of the mean of its re-reads.
  - v2 simulated this rule (PIN-2) beside PIN-R. It is **1.5–1.7 times worse** at 8 comparisons. At
    large m it has a **floor of about 0.05** that PIN-R does not have: 0.051 at 128 comparisons against
    0.015. The floor comes from the shared noise of the Confederation anchor's five-read target, which
    no replicate run can see: PIN-2's run-to-run figure there is 0.020. *Proposed after v2, for review:*
    pin departure by PIN-R as well, and keep the two anchors as the order check; or read the anchor's
    target many more times (the floor falls as one over the square root of the reads).
    *A declared consequence, not a finding about the pin (recheck R3).* The floor follows from the
    declarations alone. A1's five-read target at 3.2 steps with 0.5-step jitter has sd 0.063 of the scale,
    so the unit's relative error is 0.079, and the RMS of u × 0.079 over uniform u is 0.079/√3 ≈ 0.046,
    against 0.051 measured. A real reader with little jitter would instead give a fixed rounding bias:
    round(3.2) = 3 is a 6% unit error.
- **Anchors for the fallback topics (applied after review, F5).**
  - T3: const-p042 (1787), aoc-p03 (Confederation), bor-p10 (amendment, order check).
  - T5: const-p004, aoc-p08.
  - T2 has no Confederation anchor, so it can be pinned only by the regression rule (PIN-R) on departure
    as well, flagged.
- **Direction.** The LG direction anchors (aoc-p03, aoc-p08, aoc-p19 local; const-p025, -p036, -p042,
  -p067 global) would give LG's ends; IO has none. Not needed under §2's proposal.
- **The scale's ends.** The anchored scale's ends are the present reader's ends: height 0 and 9 (h = 0
  and 0.9), departure 0 and 4. Passages beyond the anchors are extrapolated linearly. Nothing is placed
  at A's level (h ≤ 0.9, the protocol's A13 reading).

## 5. How blur is measured, without knowing the truth (proposed)

### 5.1 The parts, against SCOPE §2.4

SCOPE §2.4 splits a look's blur into six parts. For a pairwise reader they become:

| part (SCOPE §2.4) | pairwise reader | how it is measured | falls with more comparisons? |
|---|---|---|---|
| quantisation | **gone**: the pairwise scale is continuous. Its place is taken by the comparator's own discrimination s, which appears in the next two rows | — | — |
| re-read jitter → **comparator error, local part** σ_loc | the error in the difference between passages close on the scale | two independent runs of the same reader on the same pool (fresh pairings, fresh calls): half the variance of the run-to-run difference, over pairs of passages within 0.05 of each other | yes, with m (the simulation gives how fast) |
| (new) **slow drift of the scale** σ_drift | the part of a run's error shared by nearby passages: the scale as a whole stretched or bent a little differently in each run | the same two runs: total run-to-run error minus its local part; after a best affine map, the part that is not a change of span | yes, but slowly under adaptive pairing; independent between runs |
| (new, *applied after review, F1*) **the fit's shared bend** | the squeeze or stretch the fit itself gives the scale (RESULTS §5), the same in every run and for every reader | **not** by any replicate or second reader; only through the simulation of the exact fit and pins in use (v2); pinning removes its straight-line part | yes, with m (it vanishes once the win graph is strongly connected and the data fix the spread) |
| wording sensitivity σ_para | the shift when a paragraph is replaced by a paraphrase | paraphrases (the reader protocol's §9 step 3 wording, written by the second model) placed as extra items in the same pool; the variance of (paragraph − its paraphrase), minus twice the comparator's own variance | over the number of paraphrases, if independent |
| reader-specific bias σ_bias | a passage seen a little high or low by this reader in every comparison | a second, unrelated reader's run on the same pool: half the variance of the two readers' difference, minus the comparator parts, assuming the readers are alike. *Applied after review (F8):* this bounds the bias only to about the comparator's own error; it cannot certify a smaller one (RESULTS §3) | **no** |
| within-look spread σ_within | unchanged: the q paragraphs of one essay on the subject differ | the spread of a look's q paragraph positions, minus the comparator part | over q, if the paragraphs differ independently |
| calibration | unchanged: not measurable by any re-reading; now includes the case-V assumption and the anchoring unit | declared; sensitivity under alternative declared conversions (SCOPE §2.3) | no |

(SCOPE §2.4 writes m for the paragraphs of a look; here m is comparisons per passage, as in the brief,
and the paragraphs of a look are q.)

**Split halves and repeat comparisons, the cheaper checks.** Splitting one run's comparisons into odd and
even rounds gives two half-fits whose difference estimates the error at m/2. It is valid under random
pairing only: under adaptive pairing the halves are not independent designs. A tenth of the pairs asked
again in swapped display order gives the position effect and the rate of reversals; under the model,
the reversal rate at the fitted distance between the two passages predicts s, so agreement much higher
than the model predicts signals a per-pair systematic error (a kind of bias), and agreement much lower
signals that repeated calls are noisier than the fit assumes. Neither replaces two independent runs.

### 5.2 The quantity checked against the bar (proposed; replaces SCOPE §2.4's formula for this reader)

For a look of q paragraphs, per coordinate, in cone units after the declared conversion:

  σ_look² = σ_bias² + σ_drift² + (σ_loc² + σ_para² + σ_within²) / q

σ_drift is not divided by q: the paragraphs of one look sit near each other on the scale and share it.
σ_bias is not divided by q on the conservative assumption that a reader's bias is shared by a writer's
paragraphs (SCOPE §2.4). The check of W-032's bar is made on this quantity per look, as SCOPE §2.5
proposes, with its open readings (best estimate or upper bound; essays or windows) left to Will.

### 5.3 Why the drift is kept apart

#29's table assumes independent blur at every record. A pairwise reader's errors are not independent:
nearby passages in one run share the slow drift. If all looks of a cell are in one run, the drift moves
them together, so a step of motion between two nearby looks is measured with about the local error,
but the run's scale is slightly bent, which acts like a calibration distortion of the field (SCOPE
§2.3) rather than like #29's blur. Two consequences, proposed:
- the bar is checked on the conservative σ_look above (drift counted in full), and the local figure is
  reported beside it;
- if a protocol wants to rely on the local figure, it reruns the synthetic twin (SCOPE §3.3) under the
  measured correlated error, as SCOPE §2.4 already requires when the parts are correlated from look to
  look.

## 6. Conversion to cone units (declared, not adopted)

- **Height, in the simulation.** The unit scale [0, 1] is taken to span the present reader's height
  scores 0 to 9, mapped by the reader protocol's declared h = score/10 to h = 0 to 0.9. So
  **cone = 0.9 × scale**, and a hundredth of the cone is 0.0111 scale units. Under §4's regression
  anchoring, pairwise height is directly in h. This follows the scope's mapping; it is a declared
  choice, not a calibration, and it inherits everything SCOPE §2.3 says about calibration.
- **Departure.** No conversion exists (SCOPE §2.2; §7 question 5 is open). The simulation's departure
  figures are in scale units only. For any declared conversion c (cone heights per scale unit), the
  cone figure is c × the scale figure, and the bar needs c × σ ≤ 0.01. The results therefore print the
  largest c that would meet the bar at each setting, not a cone figure.

## 7. What this does not fix

- **The conversion of scale units to cone units** stays a declared choice (SCOPE §7 question 5). The
  pairwise reader makes blur small or not; it does not make the scale true. Choosing the conversion is
  close to choosing the drawing (SCOPE §2.3, recheck R1), and nothing here changes that.
- **A bias shared by both readers** is not removed by more comparisons, more readers of the same kind,
  paraphrases or anything else in §5. It is a calibration error and is invisible to every measurement
  above.
- **The present reader's rounding is replaced, not removed:** the comparator's own error takes its place.
  Whether that is smaller depends on s, which no simulation can give (§1).
- **Reader-specific bias** is measurable only with a second reader and only under the assumption that the
  two readers are alike (SCOPE §2.4).
- **Case V's assumptions** (one s along the scale; independent comparisons; no position effect beyond
  the fitted constant) are declared. Repeated comparisons of the same pair by a language model are
  probably not independent. *Applied after review (F6):* the design therefore never repeats a pair. The
  earlier text let the adaptive arm "use a repeat only when no new partner is left"; now that passage
  sits out the round instead.
- **Within-look spread** is a property of the texts and the cell definition (SCOPE §7 question 2), not
  of the reader; a finer reader does not reduce it.
- **Repeated pairs are forbidden** (*applied after review, F6*). A repeat is never counted as a new
  comparison: within a run no pair is asked twice. The only deliberate repeats are the swapped-order
  tenth, which is excluded from the fit (§2, §3).
- **A length preference** (*applied after review, F7*) is a shift of the scale that every model-based
  check passes. The length stop of §2 catches it only if the present reader does not share it.
- **Nothing here is a reader that has been built or called**, and nothing here bears on which drawing is
  right (W-031: "Keep the tent as the working default; let a test on real motion decide the drawing.").

## 8. The simulation (pairwise_sim.py; declared synthetic system)

A simulation mapping, declared here and in the script's docstring; never a theory default.

- **Truth.** N ∈ {60, 200} passages, positions i.i.d. uniform on [0, 1]; the same truth for every s and
  arm at a given N and replicate (common random numbers).
- **Comparator.** P(i above j) = Φ((x_i − x_j)/s), s ∈ {0.05, 0.1, 0.2}; independent comparisons; no
  ties, no position effect.
- **Design.** m ∈ {2, 4, 8, 16, 32} comparisons per passage (the brief's grid), made in rounds of perfect
  matchings; for N = 200 also m = 64 and 128, an exploratory extension labelled as such. Results at a
  smaller m are the first m rounds of the longest run (checked in the self-test). Random and adaptive
  arms as §3. Replicates: 100 at N = 60, 20 at N = 200; each replicate makes two independent runs.
- **Fit.** MAP probit with s known, prior N(0.5, 0.5²), Newton with a conjugate-gradient solve, to
  convergence at every reported m; the adaptive arm's running estimate between rounds uses at most 3
  Newton steps.
- **Metrics.** E_T (sd of recovered − true after removing the mean; primary), E_I (interior passages),
  E_A (after the best affine map), E_L (local: pairs within 0.05), E_S (two runs, no truth), all in scale
  units, pooled over replicates; cone = 0.9 × scale for height.
- **Bias adversary.** N = 60, s ∈ {0.05, 0.1}, both arms, 100 replicates: each of two readers carries its
  own per-passage bias, sd 0.01; reported E_T, E_S (same reader, two runs) and E_2 (two readers). The
  acceptance it tests: a one-reader measurement must not pass a "within the bar" verdict that the truth
  does not support (BLUR-STUDY.md uses this to forbid a "build" verdict before the second reader).
- **Not modelled.** Position effects, ties, a scale-dependent s, correlated repeats, paraphrase effects,
  shared bias. Each is a reason the simulation's figures are a floor for a real reader, not a forecast.
- **What the review found in v1 (applied after review, F1, F6).**
  - Its prior was tied to s. A real fit cannot do that.
  - It counted repeated pairs as independent comparisons.
  - Its pins were ideal: E_A maps onto the truth itself.

  **v2 (`pairwise_sim_v2.py`, `predictions-v2.md`; run after c7a6e99; RESULTS §12)** replaces these. It has an
  empirical-Bayes fit that never sees s; a random round robin and Swiss pairing without repeats; odd
  pools of 31 and 61; the protocol's two pins (PIN-R and PIN-2) with pinned replicate errors; display
  order with a fitted β and swapped repeats; and the length-preferring and always-first adversaries with
  the frozen stops of §2.
- **Order and budget.** All tasks run, or none is reported; there is no stop rule inside the run and no
  result depends on the order of tasks or the number of workers. The self-test and a timing task were
  run after predictions.md was written; neither prints an error figure.

## 9. Calls

**Per pool and axis, one run: N·m/2 calls** (one comparison per call).

| N | m = 2 | 4 | 8 | 16 | 32 | 64 | 128 |
|---|---|---|---|---|---|---|---|
| 60 | 60 | 120 | 240 | 480 | 960 | — | — |
| 200 | 200 | 400 | 800 | 1,600 | 3,200 | 6,400 | 12,800 |

A placement needs height and departure (two axes; four with direction). Measuring its blur needs a
second independent run, and the bias part a second reader. So for the placed passages of a test:

  calls ≈ (passages + anchors) × m/2 × axes × (1 + 1 replicate run + 1 second-reader run) + paraphrase items

For example, the scope's "small motion test" (SCOPE §6: 10 cells × 4 looks × about 6 paragraphs = 240
paragraphs, plus anchors) at m = 32 on two axes costs about 7,700 calls to place once, about 15,400
with the replicate run and about 23,000 with the second reader, against 3,840 calls for the whole test
with the present reader. These are counts, not prices. A hundredth needs well over 32 comparisons per
passage even for the sharpest simulated reader (RESULTS §3), so these counts are a lower bound for
reaching the bar, not a plan.

## 10. What must be frozen before a real pairwise reader is used (proposed)

The prompt texts and the D7 option Will picks; the axes read pairwise; pools; the pairing scheme and m;
the seeds for pairing and display order; the no-repeat rule and the sit-out rule for odd pools; the
fit (model, empirical-Bayes prior, order effect and its prior); the order and length stops (§2); the anchoring rule and
the anchors' declared positions; the conversion(s) to cone units (SCOPE §2.3: before any look is read);
the blur quantities and the bar check (§5.2); call caps per step with the stop propagation of
BLUR-STUDY.md §6. Nothing else.
