# Predictions: mixed populations at population level (tracker #74)

```text
tracker: #74   owner: quintus-prime (second instance)   reviewer: starscream (named in the issue; never the owner)
written: 2026-10-27, BEFORE the run (mixed74.py run). The head commits this file and mixed74.py before the run;
  the run prints HEAD, this file's sha256 and the commit that last touched it.
what was computed before writing this (disclosed):
  - plan: `mixed74.py plan` (plan-output.txt, plan74.json): 150 planning stands on keys "plan74" (not the run's
    stands or noise). Noise-free records and scores of every kind; pass probabilities of W, M and G1 by adding
    Gaussian noise at 0.01 to the noise-free looks (no flow call on any blurred record; G2 not modelled); a
    pooled model that takes the noise-free argmin of the summed scores over the stands that pass, with the
    movers' symptom drawn at #64's measured per-truth rate. The model ignores the noise in the scores, so it
    predicts no error at all for pure movers (#64 measured 1% for the tent at N = 20). It is a rough guide.
  - a wiring test of the run path on keys "smoke74" (120 stands, other stands and noise). Its printed output was
    discarded unread; I looked only at the exit status, the wall time (about 0.24 s per stand with 4 workers)
    and the stage lines.
  - #64's results.json and run-output.txt (the pure-mover rows this run must reproduce, and the slowing drift's
    rows), #64's reviewer probe output (review-probe-mixed64-output.txt), #55's RESULTS.md.
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers.
```

## 1. The design, frozen (also in mixed74.py's docstring)

- **Stands.** pilot64's default (D) pool on its own keys ("rm64"), so every stand has #64's start, pace and
  blur. Block A is stands 0-1999 (exactly #64's); block B is stands 2000-3999 (new stands, the same key
  scheme). Four dated looks per stand (three windows), blur 0.01 in (height, departure), azimuth exact.
- **Decision.** pilot64.decide_batch unchanged: the sign test, the zone, then W, M, G1 and G2 **stand by
  stand** at check blur 1.25 × 0.01; at least k_min(N) = 3 stands must pass on their own; the pooled timed
  answer (each stand's own fitted pace) governs, the pooled route-only answer beside it (W-033).
- **N** 20 and 40; batch t holds stands tN … tN + N − 1. With both blocks: 200 batches at N = 20 and 100 at
  N = 40, per truth, kind and fraction (block A alone: 100 and 50).
- **Truths.** Tent, sector, sweep: the drawing the movers follow.
- **Kinds** (the rest of each batch are true movers under the truth):
  - *chord_truth*: a writer settling straight toward a target of his own, each step 0.6 of the last (#55's
    own_chord). The target is where the truth drawing's route from his start reaches his own departure d*,
    drawn once per stand from 0.1-0.5.
  - *route_truth*: the rule's own motion under the truth at his own pace, stopped at that target (#55's
    own_route).
  - *chord_random*: the straight settle toward a target placed at random inward and downward, off every
    route (#55 reviewer's off_quad). The same whatever the truth.
  - *route_random*: the rule's own motion under a drawing drawn at random for that writer, stopped at d*.
    The same whatever the truth.
  - *decel*: #43's slowing straight drift (row 12). The same whatever the truth.
- **Fractions** 0, 25, 50, 75, 100% of the N slots; the slots are chosen by a key that holds neither the truth
  nor the kind, nested in the fraction. A settler or drifter keeps the start, pace and blur of the mover it
  replaces (paired).
- **Order, budget, stops.** Block A, then block B; one job per stand builds and scores every kind (no kind can
  survive a cut another does not). Wall cap 35 minutes from process start. A cut in block A: INCOMPLETE, no
  rate computed. A cut in block B: block B is dropped whole and every table uses block A only. That choice
  depends on the clock, never on a result. 4 workers.

## 2. Rules fixed before the run

**Gate.** Block A at fraction 0 must reproduce #64's rows `D|gauss|0.01|n3|x1.25|PS|all|N20` and `|N40`
exactly: per truth, batches named, the timed and route-only confusion, decided stands, the symptom count and
the pooled disagreement. Otherwise nothing is interpreted (the script, not the system, is suspect).

**The symptom.** For each decided stand: its own timed answer differs from its own route-only answer. Counted,
never used to remove a stand (SCOPE-V2 §3.5).

**The threshold rule (R_s, governing).** A named batch is *flagged* when the number s of its K decided stands
that show the symptom is so large that, if each showed it independently with chance 0.08, a count of s or more
would happen at most 1 time in 100: P(Binomial(K, 0.08) ≥ s) ≤ 0.01. The 0.08 is #64's highest per-truth rate
on pure movers (tent, 7.5%), rounded up, so the rule needs no knowledge of the truth. For example, with K = 7 it
flags at s ≥ 4; with K = 20 at s ≥ 6.
**R_p (secondary).** A named batch is flagged when its pooled timed and pooled route-only answers differ.

**Separation** (per N, kind and fraction above 0). The rule *separates* the mixed population from pure movers
iff, **under each truth separately**: (i) pure movers are flagged in at most 5% of named batches, and (ii) the
mixed population is flagged in at least 80% of named batches, with at least 10 named. If (i) holds and (ii)
fails only for want of 10 named batches under some truth, the verdict is "too few named"; otherwise "no".
Self-test before scoring (`sep_selftest`, printed): "flags everything, pure movers too", "flags nothing",
"flags the mixed batches under the tent only", "79% under one truth" and "pure movers flagged 6% under one
truth" must give "no"; "named only 5 times under one truth" must give "too few named"; "90% under each truth,
pure 1%" must give "yes". The run stops if any case misbehaves.

**Coverage of wrong answers** (reported, does not gate): of the named batches whose timed answer is wrong,
pooled over truths, the share flagged by R_s and by R_p. Read where at least 10 batches are wrong.

**Where the mix bends and decides** (per N, kind, truth): the smallest fraction at which the timed answer is
wrong in more than 5% (bends) and more than 50% (decides) of named batches, among fractions with at least 10
named batches; "never" if none.

## 3. What follows from the construction (not findings; the run only confirms the code)

- **E1.** Fraction 0 is pure movers. On block A it is #64's rows exactly (the gate), so its symptom base rate
  is already known: 50/663 decided stands for the tent (7.5%), 13/836 for the sector (1.6%), 106/1935 for the
  sweep (5.5%) at N = 20, with pooled disagreement in 1 of 299 named batches.
- **E2.** For chord_truth and route_truth under the sector and the sweep, the settler's target lies on the
  truth's own route, so the route-only answer is the truth by placement (#55 F2), and #55 found the timed
  answer names the truth too. Such a mix cannot be wrong for long and the symptom has nothing to show. So the
  separation verdict for these kinds is "no" under the per-truth rule **by construction**, and carries no
  information about the symptom's power. The informative questions are therefore (1) how wrong the answer goes
  under the tent and for the random-direction kinds and the drifters, and (2) whether the wrong answers carry
  a flag (coverage), not whether harmless mixes are flagged.
- **E3.** A route_truth settler not stopped within the four looks *is* a mover (same records, same blur). In
  planning, 59% (tent), 53% (sector) and 85% (sweep) of route settlers are stopped within the four looks
  (those already at their target at the first look included); 13% of chord settlers are already at their
  target (they do not move and fail M).
- **E4.** At 100%, chord_random, route_random and decel batches contain no movers and are identical under the
  three truths, so each names the same drawing whatever the truth; the error under truth X is one minus the
  share of batches naming X.

## 4. Predictions

Ranges are stated before the run; a value outside its range is a miss. Where the planning model sits within
about ten points of a threshold, the prediction is marked **(coin flip)** and counted, but a miss there says
little.

**P1. Gate.** Passes: block A at fraction 0 reproduces #64's two rows exactly.

**P2. Base rate on pure movers (both blocks).** Per-stand symptom: tent 5-10%, sector 0.5-3%, sweep 4-7% of
decided stands, at each N. R_s flags at most 3% of named pure-mover batches under each truth and N; R_p at
most 2%.

**P3. Stands passing on their own (all stands, per truth tent / sector / sweep).** Movers 28-40 / 35-48 /
90-99%. chord_truth 42-62% under each truth. chord_random 45-65%. route_truth 28-42 / 38-52 / 66-84%.
route_random 44-60%. decel 8-16%. (Planning, without G2: 34/38/95, 59/57/60, 62, 38/48/78, 56, 14.)

**P4. What a passing settler says on its own.**
- chord_truth, tent target: timed names the sweep in at least 55% and route-only names the tent in at least
  85%; the symptom shows in at least 80%.
- chord_truth, sector target: both name the sector in at least 85%; symptom at most 10%.
- chord_truth, sweep target: both name the sweep in at least 70%; symptom at most 20%.
- chord_random: timed names the sector or the sweep in at least 90%; symptom 5-35%.
- route_random: symptom 15-40%. decel: symptom 25-60%.

**P5. chord_truth in populations (timed error among named, %).** Under the sector and the sweep: at most 3% at
every fraction and N. Under the tent:

| N | 25% | 50% | 75% | 100% |
|---|---|---|---|---|
| 20 | 2-25 | 20-60 | 55-95 | ≥ 95 (sweep named) |
| 40 | 0-15 | 10-50 | 55-95 | ≥ 95 (sweep named) |

The route-only error is at most 3% in every cell (the route-only answer stays the truth).

**P6. route_truth in populations.** Under the sector and the sweep: at most 3% at every fraction and N. Under
the tent:

| N | 25% | 50% | 75% | 100% |
|---|---|---|---|---|
| 20 | 2-25 | 12-50 | 40-80 | 65-95 |
| 40 | 0-15 | 10-50 | 45-85 | 70-97 |

Route-only error at most 3% everywhere.

**P7. chord_random in populations.** Under the tent: 25%: 8-40% (N 20), 2-25% (N 40); 75%: at least 55%. Under
the sector: at most 10% at 25%, 5-35% at 75%. Under the sweep: at most 3% at 25% and 50%. At 100% (one set of
batches, E4): the tent is named in at most 10% of named batches, and the sector and the sweep each in at
least 25%.

**P8. route_random in populations.** Under the tent: 25%: 30-75% (both N) **(coin flip on whether it passes
50%)**. Under the sector: at most 12% at 25%, 40-80% at 75%. Under the sweep: at most 3% at 25% and 50%,
at most 25% at 75%. At 100%: the sweep is named in at least 65% of named batches.

**P9. decel in populations.** At 25% and 50%: timed error at most 5% under every truth and N, and named in at
least 80% (N 20) and 95% (N 40) of batches. At 75%: error at most 10%; named in 60-95% (N 20, tent and sector)
of batches. At 100% (E4; #64 named 45/100 and 46/50, mostly the sector): named in 30-60% (N 20) and 80-100%
(N 40) of batches; the sector is the most often named drawing; error under the tent at least 60%, under the
sweep at least 55%, under the sector 25-65%.

**P10. Separation verdict (R_s and R_p).** "no" in every one of the 40 cells (2 N × 5 kinds × 4 fractions) for
both rules. For the truth-direction kinds this follows from E2. For chord_random, route_random and decel it is
a prediction: their settlers show the symptom too rarely (P4) for 80% of batches to be flagged under every truth.
Missed if any cell is "yes".

**P11. Coverage of wrong answers** (cells with at least 10 wrong batches):
- chord_truth and route_truth: R_p flags at least 95% of wrong batches at every fraction (the route-only answer
  stays the truth while the timed answer moves); R_s at least 80% at 50% and above, and 40-100% at 25%.
- chord_random: R_s at most 15%; R_p 25-75%.
- route_random: R_s at most 40%; R_p 35-90%.
- decel (only 75% and 100% can have 10 wrong): R_s at most 40%; R_p 30-85%.

**P12. Where the mix decides the answer** (the smallest fraction with timed error above 50%):

| kind | tent | sector | sweep |
|---|---|---|---|
| chord_truth | 75% (both N) | never | never |
| route_truth | 75% (both N) | never | never |
| chord_random | 50% (N 20), 75% (N 40) | never or 100% (coin flip) | 100% or never (coin flip) |
| route_random | 25% or 50% (both N) | 75% | never |
| decel | 100% | never or 100% (coin flip) | 100% |

**P13. The symptom count tracks the settlers only where the answer can go wrong.** For chord_truth and
route_truth under the tent, the symptom share among decided stands rises with the fraction, from the movers'
7.5% to at least 60% at 75%. Under the sector it stays at most 3% at every fraction.

**P14. Runtime.** Both blocks complete; process wall 12-25 minutes.

## 5. What the outcomes would mean (fixed now)

- If P10 holds and P11 holds for the truth-direction kinds but not for the random kinds and decel: the per-stand
  symptom catches settlers only when they slow toward a target on the tent's route; it does not separate mixed
  populations from pure movers in general, and a wrong pooled answer driven by random-direction settlers or
  slowing drifters mostly comes with no symptom flag. The route-only answer beside it (R_p) is the more useful
  warning, and it too misses a share.
- If any separation cell is "yes" for chord_random, route_random or decel, the symptom count is a usable
  population-level warning for that kind at that fraction, and SCOPE-V2 §3.5 could gain a threshold (for the
  head and Will; nothing is adopted here).
- If the gate fails, nothing is interpreted.
- Whatever happens, this is the declared synthetic system at one blur, one pool and four looks: it says what
  the decision does with such writers, not whether real writers settle.
