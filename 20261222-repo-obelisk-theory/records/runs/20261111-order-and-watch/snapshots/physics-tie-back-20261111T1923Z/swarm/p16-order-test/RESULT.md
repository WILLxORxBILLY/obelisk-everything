# p16-order-test: an order-only test for a cone (claim R12)

Agent-written, 2026-11-11, package `p16-order-test`. Nothing here is the owner's words. No
dataset was downloaded; every number comes from a script in this folder (the folder is
`/private/tmp/claude-501/-Users-will-Developer-obelisk/d4e1903d-3bf1-4bc1-9d3d-f31bea4fa4ad/scratchpad/swarm/p16-order-test/`,
written `./` below). All scripts are run as
`cd ./ && PYTHONDONTWRITEBYTECODE=1 /Users/will/Developer/obelisk/package/.venv/bin/python <script>`.

Claim under test (brief, section 4, R12): "From 'which came before which' alone one can recover a
cone structure: dimension estimates near 3, and a signature of one time-like and two space-like
directions against a random-order baseline."

## Verdicts

| id | verdict | label | one line |
|---|---|---|---|
| R12 (as stated) | FAILS AS STATED, REPAIRED VERSION HOLDS | COMPUTED | "Dimension near 3 plus a (1 time, 2 space) signature" also accepts a three-faceted (product-order) cone in 30 of 30 worlds; adding a held-out round-versus-faceted comparison and calibrated bands repairs it (2+1 round cone: 28-29 of 30 SUPPORT; faceted cone: 28 of 30 REFUTATION). |
| R12-a | HOLDS | COMPUTED | Both dimension estimators recover D = 3 for points sprinkled in a 2+1 cone; Myrheim-Meyer is unbiased at every size tried, midpoint is biased upward (3.31 at interval size 120-180). |
| R12-b | HOLDS | PROVED | Every interval between two points inside the solid A-cone is a full causal diamond lying inside the cone, so interval-based estimators apply exactly to a sprinkle in the cone. |
| R12-c | HOLDS | PROVED + COMPUTED | Counting statistics cannot tell a round 2+1 cone from a three-faceted cone at modest sizes: the faceted cone has Myrheim-Meyer dimension 2.889 and the same 3-chain ratio within 1.6 percent. |
| R12-d | HOLDS UNDER STATED CONDITIONS | COMPUTED | Held-out link prediction beats "tomorrow looks like today" by about 0.31 in AUC for a true 2+1 cone order, but only after a refinement step; raw Lorentzian MDS coordinates beat it by only 0.01-0.02. |
| R12-e | HOLDS UNDER STATED CONDITIONS | COMPUTED | The frozen battery rejects every random-order and wrong-dimension world tried (1+1, 1+3, random DAG, Price model: 0 SUPPORT in 240 worlds) and keeps a 2+1 cone with density graded toward A (30 of 30). |
| R12-f | FAILS AS STATED, REPAIRED VERSION HOLDS | COMPUTED | With 20 percent of the records' direct links missing, a true 2+1 cone is wrongly refuted in 9-10 of 30 worlds; the repaired rule turns a failure of the count-based dimension alone into NO RESULT, but missing links remain the main false-refutation risk. |

## Exact statements

**Setting.** A record set is a finite set E with a relation "x came before y" (y builds on x,
directly or through others), and a time stamp per record. After transitive completion the
relation is a strict partial order R (R[x,y] true when x came before y), and the time stamps are
a linear extension of it. An interval [a,b] is the set of records z with a before z before b; its
interior size is the number of such z.

**The model's cone used for the positive worlds.** [INFERENCE, from the brief's coordinates]
Height h in [0,1], apex A at h = 1, base radius 1, interior r < 1 - h. Put t = h - 1 in [-1,0]
and space x in the plane; the solid cone is K = {(t,x): |x| <= -t, t >= -1}, the past light cone
of A at light speed 1 (45 degrees), cut at the base. A "2+1 cone order" is: n points drawn
independently and uniformly (by volume) in K, plus A itself as a top element, with y after x iff
t_y - t_x > |x_y - x_x|.

**R12-a.** For n points iid uniform in a causal diamond of D-dimensional Minkowski space, the
expected fraction of related pairs is r(D) = Gamma(D+1) Gamma(D/2) / (2 Gamma(3D/2)), so
r(2) = 1/2, r(3) = 8/35 = 0.22857, r(4) = 1/10. The Myrheim-Meyer estimate is the D solving
r(D) = (related interior pairs) / C(n,2). The midpoint estimate is log2(n / m), where m is the
largest value, over records c on a longest chain from a to b, of min(interior of [a,c], interior
of [c,b]). Statement: on 2+1 cone sprinkles, intervals of interior size 120-180 give
Myrheim-Meyer 3.016 (sd 0.145 per interval) and midpoint 3.312 (sd 0.303).

**R12-b.** If x, y lie in K and x came before y, then the whole diamond J+(x) ∩ J-(y) lies in K.
Hence, conditional on the points of [x,y], they are iid uniform in a diamond.

**R12-c.** For n iid uniform points in [0,1]^k with the product order (y after x iff every
coordinate increases), the fraction of related pairs is 2^(1-k), and the probability that a given
n-set forms a chain is n! (1/n!)^k. For k = 2 the order has the same law as a 1+1 Minkowski
diamond sprinkle. For k = 3 the related fraction is 1/4, which Myrheim-Meyer reads as D = 2.889,
and the ratio p3/p2^2 is 0.4444 against 0.4375 for a round 2+1 diamond.

**R12-d.** In a time-split held-out test on one interval of interior size 300-420 (latest 10 per
cent of interior records held out; for each held-out record, half its direct links shown, the
other relations to be predicted among earlier training records not already implied), a predictor
that places the held-out record at the earliest point inside the future cones of its shown
parents, using coordinates from Lorentzian MDS refined to respect the order, reaches AUC 0.97-0.99
on 2+1 cone sprinkles, against 0.64-0.68 for recent popularity ("tomorrow looks like today") and
0.55-0.59 for "older is more likely an ancestor". Without the refinement it reaches 0.65-0.70.

**R12-e and R12-f.** The frozen battery and its decision rule (next section) give the rates in
the tables below on synthetic worlds of known kind.

### The frozen test design

Everything in this box is fixed before any real record set is looked at. Constants are those in
`./ordertest.py` (`PROTOCOL`) and the bands are those printed by `./evaluate.py` from the 40
calibration worlds (seeds 1000-1039).

1. **Preparation.** Build the directed graph "y builds on x". Remove links that lie on directed
   cycles; if more than 1 percent of links are removed, stop: NO RESULT (the relation is not an
   order). (The 1 percent mirrors Clough & Evans, arXiv 1408.1274, who removed under 1 percent
   of acausal edges.) Take the transitive completion. Add nothing else; in particular do not add
   an artificial top record unless the record set has one (for the A-cone, the records stating A
   play the role of the apex).
2. **Interval sampling.** Draw, uniformly at random among all related pairs, 20 intervals with
   interior size 120-180, and 1 interval with interior size 300-420 whose records all carry time
   stamps. Fewer available: NO RESULT.
3. **Dimension (T1, T2).** On each of the 20 intervals compute the Myrheim-Meyer dimension on the
   interior (exact finite-n related fraction) and the midpoint dimension. T1 = median
   Myrheim-Meyer, T2 = median midpoint.
4. **Signature (T3, T4).** On the first 6 of those intervals (endpoints included) build the
   Clough-Evans separation matrix: related pairs get -(longest chain length)^2; unrelated pairs
   get +(longest chain between the pair in their common past and common future that minimises
   it)^2 ("naive spatial distance"). Double-centre, B = -1/2 J S J, take eigenvalues. With
   positive eigenvalues l1 >= l2 >= l3 >= l4 and negative ones m1 <= m2:
   G = log(l2/l3) - max(log(l1/l2), log(l3/l4)) (positive when the clearest gap sits after
   exactly two space-like directions), T = log(|m1|/|m2|) (one dominant time-like direction).
   T3 = median G, T4 = median T.
5. **Held-out prediction (T5, T6).** On the 300-420 interval: hold out the latest 10 percent of
   interior records by time stamp. Embed the rest by Lorentzian MDS (one time, two space), fit the
   light speed c by balanced accuracy on training pairs, then refine coordinates by gradient
   descent so that related pairs fall inside each other's light cone and unrelated ones outside
   (`refine_embedding`). For each held-out record x with at least 2 direct links into the
   training records, show a random half of them; candidates are earlier training records not
   already implied by the shown ones; the label is whether the candidate truly came before x.
   Scores: geometric = margin of the candidate inside the past cone of the earliest point that
   contains all shown parents in its past; persistence = number of direct links the candidate
   received from the most recent 20 percent of training records ("tomorrow looks like today");
   age = older first. T5 = AUC(geometric) - max(AUC(persistence), AUC(age)).
   Rival shape: fit the same training order with a three-faceted cone (product order in three
   coordinates, `refine_product`); its join of the shown parents is the coordinatewise maximum.
   T6 = AUC(round cone) - AUC(faceted cone).
6. **Bands (frozen).** T1 in [2.8617, 3.1748]; T2 in [2.9968, 3.5930]; T3 in [-0.0609, 0.6750];
   T4 in [0.3477, 0.9473] (each: calibration mean plus or minus 3 sd); T5 >= 0.2104; T6 >= 0.0136.
7. **Outcomes.**
   - **SUPPORT**: preparation and sampling succeed and all six statistics are inside their bands.
     Meaning: the record order is consistent, at this scale, with points spread evenly in a
     round 2+1 cone (one time-like, two space-like directions), and that geometry predicts
     tomorrow's links better than tomorrow-looks-like-today and better than a faceted cone.
   - **REFUTATION**: preparation and sampling succeed, and some statistic other than T1 alone is
     outside its band. The report names which: T1/T2 "not three-dimensional"; T3/T4 "no
     (1 time, 2 space) signature"; T5 "geometry does not out-predict persistence"; T6 "a
     faceted cone fits better than a round one".
   - **NO RESULT**: more than 1 percent of links on cycles; too few intervals of the frozen
     sizes; fewer than 200 positive held-out pairs; or T1 is the only statistic outside its band
     (count-based dimension is pushed up by missing links, see R12-f). Also NO RESULT if a power
     check fails: run the same protocol on 10 random-DAG worlds and 10 Price-model worlds matched
     to the data's related-pair fraction and mean direct-link count; if more than 1 of these 20
     returns SUPPORT, the test has no power at this size.
8. **Sample sizes.** 20 dimension intervals of interior 120-180, 6 signature intervals, 1
   prediction interval of interior 300-420 (about 30-40 held-out records, about 5,000-6,500
   candidate pairs and about 1,000 positives in the synthetic worlds). A record set needs on the
   order of 1,500 records with A-like tops (or many more without) to supply these.

## Proofs and computations

**Proof of R12-b.** [PROVED] Let K = {(t,x): t >= -1, |x| <= -t}; K is the set of points in the
causal past of A = (0,0) with t >= -1. Take x, y in K with x before y, and z in the diamond, so x
before z before y. Then z before y before A, so z is in the causal past of A (the causal relation
of Minkowski space is transitive). And t_z >= t_x >= -1 because "before" raises time. So z is in
K. Hence the diamond lies in K. Points iid uniform in K, conditioned on lying in a subset of
positive volume, are iid uniform in that subset; so the interior points of [x,y] are iid uniform
in the diamond, which is exactly the setting the estimators assume. []

**Proof of the finite-n Myrheim-Meyer step.** [PROVED, given the source formula] For n iid points
in a diamond, each of the C(n,2) pairs is related with the same probability p2; by linearity
E[related pairs] = C(n,2) p2, so related/C(n,2) is an unbiased estimate of p2. Clough & Evans
(arXiv 1408.1274, eq. 3, read in full) give <S2>/N^2 = Gamma(D+1)Gamma(D/2)/(4 Gamma(3D/2)) in
the large-N form, i.e. p2 = r(D) = 2 f(D). r is decreasing in D, so it inverts uniquely. The
script `./ordertest.py` (`mm_fraction`) reproduces r(2) = 0.5, r(3) = 0.22857, r(4) = 0.1
[COMPUTED, `./exact_numbers.py`, output `./out/exact_numbers.txt`].

**Proof of R12-c.** [PROVED] (i) Product order on [0,1]^k: coordinates of two independent
uniform points are independent and ties have probability 0, so P(x below y in every coordinate)
= (1/2)^k and the related fraction is 2 (1/2)^k. For n points, a fixed ordering holds in one
coordinate with probability 1/n!, in all k with (1/n!)^k, and there are n! orderings, so the
chain probability is n!(1/n!)^k. (ii) In 1+1 Minkowski put u = t + x, v = t - x; y is after x
iff Delta t > |Delta x| iff Delta u > 0 and Delta v > 0. The map is linear with constant
Jacobian and sends a diamond onto a square, so a uniform diamond sprinkle is a uniform square
sprinkle with the product order: the 2-cube order and the 1+1 order have the same law. []
Numbers [COMPUTED, `./exact_numbers.py` -> `./out/exact_numbers.txt`]: 3-cube related fraction
0.25 -> Myrheim-Meyer D = 2.8889; p3/p2^2 = 0.4444 (3-cube) vs 0.4375 (round 2+1, from the
Clough-Evans chain formula). [INFERENCE] The midpoint of the 3-cube's long diagonal cuts off a
sub-cube of volume 1/8, so the midpoint estimator also reads about 3; computed 3.231 against 3.312
for the round cone (`./out/sample_size.txt`). So both count-based estimators nearly agree on a
round 2+1 cone and on a three-faceted cone; this is why R12 as stated fails.

**Computations.** All worlds are built by `./run_worlds.py FAMILY SEED0 N OUT`. Families: C3
(1,500 points in the 2+1 A-cone, uniform), C3g (density proportional to h, thinning toward the
base), C3d (C3 with 20 percent of direct links deleted and the order re-completed: incomplete
records), M2 (1+1 cone, 1,500), M4 (1+3 cone, 4,000), CUBE3 (product order on 1,500 points of the
unit cube), RDAG (Erdős-Rényi DAG on a random order, p = 0.005, completed; related fraction 0.10,
matched to C3's 0.10), PRICE (cumulative-advantage model, 4 links per record, completed). Every
world gets one top element. Parameters were set by `./tune_nulls.py` and `./tune_nulls2.py`.

Calibration: `run_worlds.py C3 1000 40 out/calib_C3.jsonl`. Bands: `./evaluate.py` ->
`./out/evaluation.txt`. Calibration means: T1 3.018 (sd 0.052), T2 3.295 (0.099), T3 0.307
(0.123), T4 0.648 (0.100), T5 0.314 (0.035), T6 0.125 (0.037).

Validation, first run (seeds 2000-2029, 30 worlds each; `./evaluate.py`, `./final_rule.py`,
`./evaluate_extra.py` -> `./out/evaluation.txt`, `./out/final_rule.txt`,
`./out/evaluation_extra.txt`) [COMPUTED]:

| family | naive R12 rule SUPPORT | battery without T6 SUPPORT | frozen rule: SUPPORT / NO RESULT / REFUTATION |
|---|---|---|---|
| C3 round 2+1, uniform | 30 | 29 | 29 / 1 / 0 |
| C3g round 2+1, graded | 30 | 30 | 30 / 0 / 0 |
| C3d round 2+1, 20% links missing | 28 | 13 | 13 / 8 / 9 |
| CUBE3 three-faceted cone | **30** | 8 | 1 / 1 / 28 |
| M2 1+1 | 0 | 0 | 0 / 0 / 30 |
| M4 1+3 | 0 | 0 | 0 / 0 / 30 |
| PRICE | 2 | 0 | 0 / 0 / 30 |
| RDAG | 0 | 0 | 0 / 0 / 30 |

("Naive R12 rule": median Myrheim-Meyer within 0.3 of 3 and the largest positive-eigenvalue gap
after the second eigenvalue in at least half the signature intervals.)

**Disclosure.** T6 and the "T1 alone -> NO RESULT" clause were added after seeing the first run
(T6 because the faceted cone passed; the clause because of C3d). The first run is therefore not
an independent validation of the final rule. A confirmation run with fresh seeds 5000-5029 was
done after freezing (`./final_rule_confirm.py` -> `./out/confirm/final_rule_confirm.txt`,
failing statistics in `./out/confirm/which_failed.txt`) [COMPUTED]:

| family | SUPPORT | NO RESULT | REFUTATION |
|---|---|---|---|
| C3 | 28 | 1 | 1 |
| C3g | 30 | 0 | 0 |
| C3d | 9 | 11 | 10 |
| CUBE3 | 1 | 1 | 28 |
| M2, M4, PRICE, RDAG | 0 each | 0 each | 30 each |

So, on fresh worlds: a true uniform 2+1 cone order is supported 28/30 (93 percent; the one
refutation failed T1 and T2 together); every random-order and wrong-dimension world (120) is
refuted; the three-faceted cone is refuted 28/30, supported 1/30. Wilson 95 percent interval for
the first-run C3 support rate 29/30: 0.833-0.994 (`./out/evaluation_extra.txt`).

Which statistic does the work [COMPUTED, `./out/evaluation.txt`, first run, rejections out of 30]:
1+1 is caught by all six; 1+3 by T1, T2, T5; random DAG and Price by T1, T5 and most others; the
faceted cone mainly by T6 (28), weakly by T5 (14) and T1 (9). In the C3d worlds T1 does most of
the false rejecting (14), because missing links lower the related fraction and Myrheim-Meyer
reads that as more dimensions (median 3.165).

**Link prediction diagnostic** (`./diag_lp.py`) [COMPUTED]: with raw Lorentzian MDS coordinates
the geometric AUC was 0.699, 0.654, 0.663 against persistence 0.677, 0.639, 0.653; with the
refinement 0.992, 0.992, 0.967; with true coordinates (also refined) 0.991, 0.995, 0.976. The
naive spatial distance is the weak link, as Clough & Evans (arXiv 1602.03103, read in full)
warn: it "fails in more than two dimensions for large graphs".

**Sample sizes** (`./sample_size.py` -> `./out/sample_size.txt`) [COMPUTED]: per-interval sd of
Myrheim-Meyer for the round 2+1 cone falls from 0.247 (interior 40-60) to 0.145 (120-180) to 0.083
(250-350). The gap to the faceted cone is about 0.13, so with 20 intervals the count-based
dimension separates the two only at the larger sizes; at 120-180 T6 is needed.

## Testable hypotheses

1. **H-R12 (the main one).** Measured: the six statistics of the frozen design on a record set
   with a "came before / builds on" relation. Predicted if the record order is a round 2+1 cone
   order: SUPPORT. Refuted by: REFUTATION under the frozen rule with the power check passing.
   Synthetic test: yes, done here (rates above). Note [INFERENCE]: a SUPPORT supports only the
   order geometry; it says nothing about energy, expression or activation.
2. **H-shape.** Measured: T6 on the same record set. Predicted: the round cone out-predicts a
   three-faceted cone (T6 >= 0.0136). Refuted by: T6 below the band while T1-T5 pass, which would
   say a cone is present but not a round one. Synthetic: yes (C3 vs CUBE3).
3. **H-dimension.** Measured: T1 and T2 on intervals of interior 250-350 (where they alone
   separate 2, 3, 4 and the faceted cone). Predicted: about 3.0 and 3.26. Refuted by: medians
   near 2 (as Clough & Evans report for hep-th) or near 4 and above (patents). Synthetic: yes.
4. **H-completeness** (a condition, not a model claim). Measured: T1 against T2-T6 on a record
   set where links are known to be partly missing. Predicted: T1 alone drifts upward. Refuted by:
   T1 inside its band while others fail. Synthetic: yes (C3d).
5. **H-scale.** Measured: T1 and T2 across interval-size bins. Predicted under a homogeneous cone:
   flat in size. Refuted by: a trend (Clough & Evans saw the Supreme Court set's dimension fall
   with interval size). Synthetic: yes, flat for C3 (`./out/sample_size.txt`).

## Candidate public record sets (not downloaded; for the owner to choose)

1. **arXiv high-energy-theory citations** (Stanford SNAP "cit-HepTh", from the KDD Cup 2003):
   27,770 papers, 352,807 citations, January 1993 to April 2003, submission dates provided
   [SOURCE, SNAP page read]. Would show: whether "builds on" in one research field is consistent
   with a round 2+1 cone order at fixed scale. Prior: Clough & Evans found this network's
   dimension "around 2" for large intervals [SOURCE, arXiv 1408.1274, read in full], so a
   REFUTATION on T1/T2 is the expected outcome. Would not show: anything about the fields
   between records; reference lists are incomplete (the C3d risk).
2. **US Supreme Court citations** (Fowler & Jeon 2008): about 25,000 decisions, 1754 to 2002
   [SOURCE, as described by Clough & Evans, arXiv 1408.1274; the original was not opened]. Would
   show: whether a very long record shows the same cone at every scale. Prior: its estimated
   dimension falls as interval size grows [SOURCE, same], so H-scale is the interesting test.
   Would not show: homogeneity; it is one institution's record.
3. **Version history of a large open-source code base** (for example the Linux kernel git
   history: about 1.06 million commits by the end of 2021 [SOURCE, a web-search summary of a
   GitStats report; the report itself was not opened]). Would show: an order whose "builds on"
   links (parent commits) are complete by construction, so the missing-link risk (R12-f) is
   absent; time stamps exist. Would not show: building-on in meaning beyond the merge topology;
   [INFERENCE] long linear stretches may make it look low-dimensional. Alternative of the same
   kind as 1: US patent citations (SNAP "cit-Patents", 3,774,768 patents, 16,518,948 citations,
   grants 1975-1999) [SOURCE, SNAP page read]; Clough & Evans report dimension about 5 there.

## What rests on what

- R12 and this design rest on S5 (depth below A read as time, distance across as space, light
  speed 1) and S3 (the 45 degree cone), which make the model's cone the past light cone of A in
  2+1 Minkowski space. [INFERENCE] Under that reading, "came before" = inside each other's light
  cone, and unrelated records = outside each other's cone. R13 (s^2 = d(d + 2(1-h))) would turn
  recovered coordinates into the model's (h, d), but this test does not use it.
- R12-b rests only on the brief's coordinates (apex at h = 1, base radius 1, r < 1 - h).
- The decision to test at all rests on the owner's bar: [OWNER] "the bar for inclusion is just
  whether there's a hypothesis and whether that's testable" (W14).
- The method rests on Clough & Evans (two papers, read in full via the paper tool) and, through
  them, on Myrheim (1978), Meyer (1988), Brightwell & Gregory (1991), Reid (2003), none of which
  I opened [the formulas used are as quoted by Clough & Evans].
- The refinement step, T3/T4/T6, the earliest-join predictor and the decision rule are mine
  [INFERENCE; validated only by the computations above].

## Not done

- No real record set was run (by instruction). The power check of step 7 was not exercised at a
  real data size; only the fixed null families were run. The cycle check (step 1) and the
  "at least 200 positive held-out pairs" check (step 7) are written into the design but not
  coded in `./ordertest.py` (synthetic worlds are acyclic and gave about 1,000 positives).
- Bands come from 40 calibration worlds with a normal mean plus or minus 3 sd rule; the tails are
  not well estimated. The signature uses 6 intervals per world and raw (unrefined) MDS.
- The Rideout-Wallden spatial distance and the spectral dimension (both cited by Clough & Evans)
  were not tried. Curved alternatives (de Sitter, hyperbolic growth) were not tried as rivals;
  only one faceted rival (three facets) was tried.
- The incomplete-record problem (C3d) is only flagged, not solved: the support rate there is
  9-13 of 30. A dropout-matched calibration was not built, because the dropout rate of a real
  record set is unknown.
- Only one non-uniform density (graded toward A) was tried; others (clustered, bursty in time)
  were not.
- The design was changed once after seeing results (disclosed above); the confirmation run is
  the honest rate.
