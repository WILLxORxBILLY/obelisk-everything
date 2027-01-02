# Scope, revision 2.1: the first test on real motion as a population design (tracker #64)

```text
tracker: #64   owner: quintus-prime   reviewer: starscream (to be named by the head; never the owner)
worktree: .claude/worktrees/obelisk-head-handover-a8d468 (brief at a8c5aa0; v2 written at HEAD c27c2f7); the
  owner commits nothing
status: a SCOPE, not a frozen protocol. Nothing is adopted. The drawing rule stays unselected (tracker #8).
  It revises #43's SCOPE.md (records/runs/20261027-real-motion-scope/SCOPE.md, which is NOT edited and stays
  the standing record of everything this file does not change).
  v2 (d55f6e8): predictions and script committed by the head before the pilot ran. [F8] The pilot has since
  run (c2e982e; RESULTS.md).
  v2.1 (this version): starscream's review (review.md, d10f7e1: pass with changes, 8 findings) applied with no
  rerun; each change is marked [F1]-[F8]. On F1 the head decided that the batch-level check family may NOT
  govern without a mixed-batch criterion: every stand must pass the motion and drift checks on its own before
  its score enters the pooled decision (§3.6).
inputs: theory/APPROVALS.jsonl W-030..W-035; #43 SCOPE.md and pilots v1-v4; #49 rule-floor RESULTS.md;
  #55 own-target RESULTS.md and review.md; #56 neighbour-map RESULTS.md and PROPOSED-RULE.md; #52 AUDIT.md
  items 1-5, 9, 11 and probe_blur.py; #50/#58 BLUR-STUDY.md addendum A; #53 ADVICE.md §8 items 1-3.
```

Three layers are kept apart, as in #43: **Ruled** (Will's words, quoted from `theory/APPROVALS.jsonl`),
**Found** (measured or derived, with its record), **Proposed** (this scope's suggestions; they bind nothing
until the head takes them to Will or into a protocol).

## 0. What Will has ruled, in his words

- **W-030**, "okay agreed": the shrink-fastest motion adopted "ONLY as a declared synthetic law for driving
  test worlds and experiments: it is labelled ours and is not a claim about real systems".
- **W-031**: "Keep the tent as the working default; let a test on real motion decide the drawing."
- **W-032**, "Ok", to "positions known to a hundredth of the cone's height; three hundredths only with five
  looks in a row."
- **W-033**, "go", to "let it use speed, but report the route-only answer beside it every time, so we always
  see how much rests on our speed choice."
- **W-034**, "we can determine later": activation stays out of the motion.
- **W-035**, "ok", to "lone cells only for the first real-motion test, since one cell already decides the
  drawing at a hundredth of blur, and pairs come afterwards as their own test with their own budget."

Nothing here changes a ruling. The bar (W-032) is a bar on each position's blur; pooling stands does not
loosen it. The population design keeps W-035's lone stands: it pools many lone stands, it does not watch
pairs.

**The bridge premise, stated (AUDIT item 1; not ruled, not testable by any synthetic run).** W-030 says
the law is not a claim about real systems; W-031 lets real motion decide the drawing. Together they need
the premise that real stands move by our law under the drawing the theory should use. Every answer in this
scope is conditional on it. The sign test (§3.4) is the first and cheapest evidence on it, and it comes
before any precision work.

## 1. What changes from #43, and why

| batch-2 finding | record | what it changes here |
|---|---|---|
| Many independent stands, one window each, summed, decide the drawing where many looks at one stand cannot, **under two conditions**: blur independent from stand to stand, and stands not concentrated low near the surface (there the rule's lean makes the pooled answer confidently wrong: 63% error at 300 stands, the error of always saying "sweep") | #49 RESULTS §1, §6 | the design is a population (§2); conditions (a) and (b) are checked from the data before the decision (§3.1, §3.2) |
| A writer settling on a target of his own short of the surface passes every per-stand guard; so do inward-and-downward targets off every route; timed vs route-only disagreement is a symptom, agreement clears nothing | #55 RESULTS §1, §8; review F1 | condition (e): the symptom is counted per stand and reported beside the answer, never used to remove stands (§3.5); row 17 of §5.4 is not caught |
| "Lone" cannot be an angle; it is a bound on the full-run displacement a neighbour causes, with covered neighbours counted as present | #56 PROPOSED-RULE.md | condition (c) replaces #43's "within about 30 degrees" (§3.3) |
| The blur a reader produces is not #29's: height and departure each blurred, rounding to tenths leans the decision toward the tent, a departure step of 0.25 toward the sector | #52 AUDIT item 3, probe A | the pilot blurs in the reader's coordinates; the rounding model is tested; #43's checks are restated in those coordinates (§3.6) |
| The sign test (do stands move inward and downward at all?) needs no conversion, clock or hundredth, and comes first | #58 BLUR-STUDY A.1 | condition (d), first on the blur study's stands, then on the population's windows (§3.4) |

**Found while writing this scope (equations plus a 400,000-draw check; not a pilot result).** [F5] That
pre-run check was not kept in the record (dev/ holds only the timing script). The figures are confirmed by
falsepass64.py (post-hoc, 200,000 draws per row) and in closed form by the reviewer (review.md: 4.11% and
4.72%). #43's checks
M and G1 compare distances in (x, y, h) with chi-square points for three independent coordinates. Under the
reader's blur (height and departure each σ, azimuth exact) the axis distance r = d + 1 − h carries σ√2 and
is correlated with height, so the statistic is not chi-square(3): under stationary looks M passes **4.1%**
of stands, not 1%, and G1 (four looks) **4.7%**, not 1%. §3.6 restates both in (height, departure).

## 2. The population design (proposed)

**Unit.** A *stand* is one writer's stand on one subject, as #43 §1.1 (the motion reading of the reader
protocol's D5). A *look* is one dated piece of that writer with at least one paragraph on that subject; its
place is the mean of the paragraphs' placements. A *window* is two consecutive looks.

**Population.** N stands, each with L ≥ 2 looks (L − 1 windows). Their list is counted mechanically and
frozen before anything is read (§4, S0). The pilot (§6) tested one window (L = 2) and three (L = 4).

**The pooled decision** (#49 design B, with #43's per-stand pace):
- **Timed (governing arm).** For each stand i and drawing X, S_i(X) = min over the stand's own rate k of
  Σ over its kept windows |R_{w+1} − P_X(R_w, k·Δt_w)|², with Δt_w the window's date gap. Each stand gets its
  own pace (#43 §3.2: safe whether or not writers keep one pace). The batch's answer is argmin over X of
  Σ_i S_i(X). Exact ties are broken by a seeded draw whose key contains no truth.
- **Route-only (beside it, W-033).** The same sum with each window's squared distance to X's route from its
  start (lik.route_distance), no rate.
- **The rule does not pool starts.** #49's pooled-start rules need looks that share one start; a stand's
  windows start where the last ended. The per-window linearised rule with a fitted rate needs four extra
  integrations per window, drawing and rate. Neither is used (§8).

**Facts from the equations (labelled; not findings).**
- E1 (#43). With one window, a stand's fitted-rate answer is its route answer.
- E8. The plug-in rule's lean (σ²-sized, toward the more contracting flow at low starts near the surface)
  is summed over stands exactly as the signal is. Pooling helps only where the pool's mean signal beats its
  mean lean (#49 §6); hence condition (b).
- E9. A bias shared by every stand (a reader offset, a date-linked drift, a rounding pattern) is added N
  times. Pooling makes such an answer more confident, not less; hence condition (a).
- E10. A per-stand check whose pass rate depends on the drawing (G: the tent's nearly straight paths pass
  less often) selects stands by drawing. Pooled gates (§3.6, family PB) do not select stands, but they still
  decide whether a batch is named, and that can depend on the drawing.
- E11. The sign test needs at least 8 moved windows (A.1). A population of N stands with one window each
  has at most N windows, so N = 5 with one window can never pass it.

## 3. The conditions, and how each is checked from the data before the decision is read

All checks use σ_look's **upper bound** (#43 R3; the pilot uses 1.25 × the true σ). Every check is applied
in the frozen order of §4 and before any pooled score is formed. Each failure has its own NO RESULT form
(§5.2).

### 3.1 (a) Blur independent from stand to stand

Two parts, because two different things break independence.

**(a1) Quantisation (rounding is a fixed function of position).** *What:* the reader's placements lie on a
lattice of step q (in cone units, after the declared conversion), and re-reads do not dither across steps
enough to make the rounding error random. *Checked from:* the blur study's re-reads (#50 step 1: five reads
per paragraph; the dither share and whether both neighbouring steps occur). *Rule (proposed):* if the
placements lie on a lattice, (a1) passes only if the re-read jitter σ_r ≥ q/2 (Gaussian dither of half a
step leaves a position-dependent bias of about 0.007·q/π ≈ 0.0002 at q = 0.1). Otherwise (a1) fails:
NO RESULT (rounding). For a placement on a continuous scale (the fine reader of #43 §2.2), (a1) passes
trivially. *Cost:* no extra calls; the re-reads are the blur study's. *Pilot:* the rounding model has jitter
0.01 or 0.03 under a step of 0.1, so it fails (a1) by construction; the pilot measures what pooling would
have answered had (a1) been ignored (ablation `no_a`).

**(a2) A bias shared across stands.** *What:* an error common to many stands (a reader that places every
stand too high; a reader whose placements drift with the date it infers; a conversion error). Re-reads of
one reader cannot see it: they share it. *Checked from:* a second, unrelated reader placing every look of
the population (#50 steps 4-5), and the date-guessing probe (#58 A.3). Three tests, each at 1%:
- the mean of the two readers' differences in height, and in departure, over all looks (a shared offset of
  one reader against the other);
- the correlation of the per-window differences of the two readers' displacements with the window's date
  (one reader's date-linked drift);
- the date probe: if either reader guesses dates above chance, the shared-drift path is open (A.3) and the
  report says so beside any answer.

A failure of either of the first two is NO RESULT (shared bias). *Limit (#43 S2):* a drift both readers share
is invisible to their differences. The date probe shows whether that path is open; only a reader that is
not a language model (the reader protocol's lexical control, or a person on 10-20 paragraphs, #53 item 13)
can close it. *Cost:* the second reader on every look doubles the population's placement calls (§7), plus
one date call per paragraph per reader. *Pilot:* not exercised (no shared-bias world was run; §8).

### 3.2 (b) Stands not concentrated low near the surface

*What:* #49 found the pooled answer goes confidently wrong when stands sit mostly at low heights near the
surface, where the three drawings' predictions nearly coincide and the plug-in rule leans. #49's own map
(design A, blur 0.03, 100 looks): every start with any error had height 0.3 or below (starts 0, 1, 2, 5, 9).
*Rule (proposed; frozen in the pilot):* a stand whose **first** placed look has height below **0.35** is
excluded from the pooled sum (all its windows). Using the first look only means the exclusion cannot depend
on the drawing in force (the three truths share it). Check W (#43) still drops any window whose start lies
within 3σ_look of the surface or the floor. If fewer than k_min(N) stands remain, the batch is NO RESULT
(pool in the lean zone). k_min(N) is #43's: 2 for N = 5 and 10, 3 for N = 20 and 40.
[F4] *What "first look only" does and does not cover.* It makes the exclusion independent of the drawing in
force, as claimed. It does not cover three things:
- **Later windows can still sit in the lean zone.** A stand that starts above 0.35 and descends below it in its
  later windows keeps those windows in the sum.
- **W drops windows by drawing-dependent positions.** W tests each window's start, and every start after the
  first depends on the drawing in force. So the set of scored windows depends on the drawing (E10 at the
  window level, under either check family).
- **Selecting on a blurred first look biases the first window near the threshold.** The kept stands near 0.35
  are those whose first-look error pushed them up, so their first window's fall in height is biased downward.
The twin (S5) must apply (b) and W exactly as the real decision does, so that all three enter its error.

*Cost, in stands:* every excluded stand. In the pilot's pools: none in the default pool, about a fifth in the
surface-rich pool, about 60% in the floor-rich pool (predictions P9). On real text, the floor (reader height
0: concrete factual claims, #52 item 11) is where the exclusion bites. *Not covered:* a lean at heights above
0.35, which #49 measured only at blur 0.1 (starts 11, 12, 13, 14, 16, 18, 23).

### 3.3 (c) Loneness by #56's full-run rule, covered neighbours present

*What:* a stand counts as lone for a window only if no other stand present at the window's start can move
its predicted end by as much as f·b (b the bar that applies, 0.01 or 0.03; f proposed 0.3, so 0.003 at the
bar), under **every** drawing and **every** declared conversion, at the placed positions and at the blur
box's worst corners, with the largest rate in the declared range (#56 PROPOSED-RULE step 2). A covered
neighbour (inside the stand's own region) counts as present and is run in full, because it can leave the
region during the window and then pull (shifts up to 0.057). Step 1 (no wedge contact) is exact and cheap and
skips step 2 when it holds for every present stand. A window that passes under one drawing and fails under
another is not lone (step 3), so the rule cannot pick a drawing.
*Checked from:* every present stand's placed height, departure **and azimuth** at the window's start; the
dates; σ_look's upper bounds; the declared rate range.
*Needs before it can run (open; for the head and Will):* a declared conversion from the reader's direction
items to an azimuth (none exists, #43 §2.2); the meaning of "present" (#56's options (a)-(c)); f.
*Cost:* §7 (compute, not calls; every present stand must already be placed, so the population's own looks
serve). The cheapest protocol, "a step-1 failure is not lone, no step 2", sets aside almost every pair within
about 90 degrees (#56). *Failure:* windows set aside are reported with the shift per drawing and the neighbour
that caused it; if fewer than k_min(N) stands keep a lone window, NO RESULT (not lone).
*Pilot:* not exercised (every synthetic stand is lone by construction).

### 3.4 (d) The sign test, passed first

*What (#58 A.1):* under all three drawings a lone stand moves only inward (departure falls) and downward
(height falls). A window is *moved* if either coordinate changes by more than t = max(1.96·√(se₁² + se₂²),
one step / min(q₁, q₂)); *with the rule* if neither coordinate rises, *against* if either rises.
"With our rule" needs at least 8 moved windows, C/M ≥ 0.75, and a one-sided binomial p ≤ 0.05 against 0.5;
"against" needs V/M ≥ 0.5 and p ≤ 0.01 against the rule's ceiling of 0.10. It uses no conversion between
height and departure, no clock and no step sizes beyond t, and prints no ratio of inward to downward moves.
*Applied twice:* (1) on the blur study's stands (A.1, with its widening rule), **before** any precision
step is bought: "against" or "no count" there stops the motion route and is reported to Will; (2) on the
population's windows after they are read and before any check that touches the drawing. Only "with" lets
the decision be read. *What it licenses:* that the premise is not contradicted by signs, nothing more
(a reader drifting inward and downward with the date it guesses also passes; #43 row 12).
*Cost:* no calls. *Pilot:* applied per batch to all its stands' windows (se = σ_look upper bound, one read
per look; t's step floor 0.1 under rounding).

### 3.5 (e) The own-target symptom, reported per stand, never used to filter

*What (#55):* for each decided stand, its own timed answer (fitted pace) against its own route-only answer.
A stand where they differ shows the symptom; agreement clears nothing (for targets on the sector's or the
sweep's route, and for off-route targets in the reviewer's any-inward variant, the two agreed). *Reported:*
the count of decided stands showing it, beside the pooled answer, and whether the pooled timed and pooled
route-only answers differ. *Never* used to remove a stand or a batch: removing the stands that disagree would
select by an outcome of the decision. *Base rate:* the twin (§4, S5) gives the count expected if every stand
moved by the rule; only a count well above it is informative. The pilot measures that base rate in the
synthetic system (predictions P12).

### 3.6 W, M and G in the population, in the reader's coordinates

#43's per-stand checks stay, restated where the reader's blur requires (§1, Found):
- **W** (per window, as #43): a window whose start lies within 3σ_look of the surface or the floor is dropped.
- **M** (motion): (Δh² + Δd²)/(2σ²) between a stand's first and last look against chi-square(2) at 99%
  (9.210), not (x, y, h) against chi-square(3).
- **G1** (not a straight line at constant speed): least-squares line in (height, departure) against the
  looks' dates; SSE/σ² against chi-square(2L − 4) at 99% (13.277 for four looks). Needs L ≥ 3.
- **G2** (the rule beats the line): the best drawing's fitted-rate misfit over 6σ² per kept window, below
  SSE over (2L − 4)σ².

Two ways to apply them were measured side by side in the pilot:
- **PS (stand by stand; #43 as is):** a stand failing M, G1 or G2 is dropped; at least k_min(N) must pass;
  only those are decided.
- **PB (batch-level gates):** M, G1 and G2 summed over the W-kept stands, one gate per batch (chi-square
  points with the summed degrees of freedom); every W-kept stand is decided.

**[F1] The stand-by-stand family (PS) governs.** The record, stated honestly:
- **The rule as fixed** (predictions.md §0) chose PB: under PB no pure batch of stationary stands or
  constant-speed drifters was named, and PB counted in 8 eligible settings against PS's 5.
- **The rule was incomplete.** It tested pure adversary batches only, and its second criterion ("counts in
  more settings") favours the more permissive family by construction.
- **The review's mixed batches** (review.md F1; `review-probe-mixed64.py`, a reviewer probe, not committed
  before it ran; D pool, 0.01, four looks per stand, N = 20, 200 batches per cell) show what PB lets through.
  With one true mover and 19 constant-speed drifters, the mover lifts the batch's summed statistics over
  their thresholds, every drifter then enters the pooled score, and the drifters' direction picks the
  drawing. For example, one sweep mover with 19 inward drifters was named in 150 of 200 batches and wrong in
  114. PS never named a batch with two or fewer movers (k_min(20) = 3 stands must pass on their own).
- **The head's decision:** PB may not govern without a mixed-batch criterion. So **every stand must pass M,
  G1 and G2 on its own before its score enters the pooled sum**, and at least k_min(N) must.
- **For any future revision, the choice rule gains a mixed-batch criterion** (proposed wording, to be fixed
  in that revision's predictions, not tested in advance here): for each N, each truth and each
  constant-speed drifter type, with m true movers and N − m drifters,
  - (i) for m < k_min(N), at most 5% of batches are named;
  - (ii) pooled over m ≥ k_min(N), the timed answer is wrong in at most 5% of named batches.

  Checked after the fact on the reviewer's probe only (N = 20, 0.01, m in {0, 1, 2, 4, 10, 20}; m = 3 not run): PS meets both (no batch named for
  m ≤ 2; at most 9 wrong of 344 named, 2.6%, for the tent with inward drifters, the worst case); PB fails (i)
  (for example 150 of 200 at m = 1).

**[F2] The check multiplier, and what it costs.**
- Under PB, the batch-level drift gate compares Σ SSE/(f²σ²) with the chi-square point for 4K degrees of
  freedom. For large K it names a batch only if the stands' mean noncentrality exceeds **4(f² − 1)**: 0 at
  f = 1.0, 0.84 at 1.1, 2.25 at 1.25, 5.0 at 1.5. This is an offset per stand, so **it does not shrink as
  stands are added**. At 0.03 the tent's mean noncentrality is 2.77 (median 0.67).
- Under PS (governing), the multiplier raises each stand's own G1 threshold, from 13.28 to 20.75 at f = 1.25.
  The tent's stands then rarely pass, and those that pass are selected by their noise (E10).
- So the real test's ability to name the tent at 0.03 depends on how tightly S1 knows σ_look's upper bound.
  RESULTS §3 gives the true-σ (×1.0) rows beside the ×1.25 rows.

**[F5] The restated checks assume uncorrelated height and departure errors with equal σ.** That is the pilot's
blur model. The real reader's errors may be correlated (#58 A.2 measures it), and a correlation would break
chi-square(2) and chi-square(2L − 4) the same way the reader's blur broke #43's chi-square(3). The real test
needs a covariance-aware (Mahalanobis) form of M and G1, using the per-coordinate σ and the correlation
measured in S1.

**One window per stand has no G.** A one-window population cannot be guarded against a straight drift at
constant speed (#43 row 11). So one-window designs do not count (§5.3), whatever their error; the pilot
reports their error as the price of that guard.

## 4. Order, ownership and stop propagation (proposed; replaces #43 §5.4 for this design)

- **S0. Count and freeze** (no calls). Count the stands with at least L looks mechanically (the reader
  protocol's §3 rule, the look rule, the date rule). Freeze, in a commit before any read: the stand list
  and its order; L; the subject boundaries; the date rule; the conversion and at least two alternatives
  that differ by at least the step that flips #52 probe A's lean; the (b) zone; f and "present" for (c);
  the check family (stand by stand, [F1] §3.6); the twin's range of paces; the predictions.
  **Stop:** if the counted population is smaller than the smallest N that counts in the pilot for its pool
  shape and bar, NO RESULT (population too small), before anything is read. #43 §1.2 expects tens of
  stands with two or more looks and few with six or more, so N = 40 stands of four looks may not exist.
- **S1. The blur study** (#50 with #58's addendum): the sign test on its stands (A.1) first; the blur in
  the reader's coordinates with the height-departure correlation (A.2); the date probe (A.3); the
  quantisation check (a1). **S1 is the shared baseline for every later answer, timed and route-only alike:
  a stop, cap or timeout in S1 blocks S2-S6.** If S1 ends NO RESULT (bar), NO COUNT, AGAINST or (a1)
  fails, nothing after it is bought.
- **S2. Bar classing** per stand (W-032), before any motion look of the population is read.
- **S3. Read the population's looks**, both readers, blind, one paragraph per fresh call, in the frozen
  order. **A cap in S3 makes the outcome INCOMPLETE**: no decision on a partial population; nothing is
  replaced or rerun.
- **S4. Checks**, in this order: (a2) shared bias; (d) the sign test on the population; (b) the zone;
  (c) loneness; W, M, G in the governing family. All at σ_look's upper bound. **A compute cap in (c) makes
  the outcome INCOMPLETE** (not "not lone" for the stands left over, which would let timing select the
  evidence). A NO RESULT here is reported and not overridden.
- **S5. The twin** (#43 §3.3), at the real starts, date gaps and measured blur (in the reader's
  coordinates, with the measured correlation and rounding pattern, #52 item 3), over the frozen pace range
  and at the fitted rates, applying S4's checks exactly. It gives the per-pair error and the symptom's base
  rate. **A timeout in S5 blocks S6.**
- **S6. The decision:** pooled timed, pooled route-only, the alternative conversions; the symptom count.
- **Budget owner:** the head, on Will's approval; each reader's calls are charged to its provider.

## 5. What the test can conclude

### 5.1 The conclusion form (proposed wording, to be frozen)

> Under our declared motion rule (W-030, ours, not a claim about real writers), the speed rule `gradient`,
> the clock rule [stated], the reader's conversion to cone distances [stated], and lone stands only (W-035),
> the pooled dated places of [N] stands, of which [K] were decided after the checks of blur independence,
> direction of motion, the lean zone, loneness and [PB / PS], are fitted best by the [tent / sector / sweep]
> drawing. Its pooled fit beats each of the other two by [margin per pair]. In a synthetic twin of this
> design (the same starts, date gaps and measured blur, over the declared range of paces) the chance of a
> margin this large when the other drawing is in force is [p per pair, the largest over the range]. The
> route-only answer is [the same / a different drawing / no result]. [s] of the [K] decided stands answer
> differently by timing and by route alone, against [b] expected in the twin if every stand moved by the
> rule; this count is reported, not used to remove stands, and agreement would clear nothing. The answer
> [does / does not] hold under the [two or three] other declared conversions. This drawing is **favoured
> under these declared choices; it is not chosen.**

Forms it cannot reach, whatever the data: "the tent (sector, sweep) is right"; "real writers move by the
shrink-fastest rule"; "the other drawings are refuted"; "Obelisk is empirically validated". Whether a
favoured drawing is recorded as Will's choice is his question (#43 §7 question 7).

### 5.2 What "no result" looks like

Each is reported with the numbers that produced it, and none is a pass:
- **NO RESULT (population too small)**: S0's count is below the smallest N that counts.
- **NO RESULT (bar)**: as #43 §4.
- **NO COUNT / AGAINST / UNDECIDED (sign test)**: from S1 or from the population (§3.4); AGAINST means no
  drawing can be decided by the motion route on stands defined this way.
- **NO RESULT (rounding)**: (a1) fails.
- **NO RESULT (shared bias)**: (a2) fails; the reader's offset or date trend is printed.
- **NO RESULT (pool in the lean zone)**: fewer than k_min(N) stands outside the zone.
- **NO RESULT (not lone)**: fewer than k_min(N) stands with a lone window.
- **NO RESULT (no motion) / (not the rule's motion)**: M or G fails (PB: the batch's gate; PS: fewer than
  k_min(N) stands pass).
- **NO RESULT (conversion)**: the answer changes between declared conversions.
- **NO RESULT (rule does not fit)**: the best drawing's pooled misfit is beyond what the blur explains.
- **INCOMPLETE**: a cap or timeout cut S3, S4 (loneness) or S5.

### 5.3 Which pilot settings count (fixed before the run; also predictions.md §0)

A pilot setting is (pool, blur model, σ, windows, N), read under the governing family at the check σ ×1.25
with every condition on. It **counts** iff: (C1) every condition can be checked on it (so no one-window
setting); (C2) condition (a) passes (so no rounding setting); (C3) under **each** truth, a drawing is named in
at least 80% of batches; (C4) under **each** truth, the timed answer is wrong in at most 5% of named batches
with a Clopper-Pearson 95% upper bound of at most 15%. The route-only error is reported beside it.
Acceptance is per truth (per claimed stratum): a rule that names the sweep perfectly and the tent at chance
must not count. The script tests the rule on seven adversarial score tables before scoring and stops if any
behaves wrongly (pilot64.py `rule_selftest`).

What the counting table is used for: the smallest N that counts for a pool shape and bar is S0's floor; a
bar or pool shape where nothing counts is a design the real test should not buy.

**[F1] What counts, under the governing stand-by-stand family** (the PS rows already in results.json; no
rerun): 5 of the 24 eligible settings.
- **Default pool, a hundredth:** N = 10, 20 and 40.
- **Surface-rich and floor-rich pools, a hundredth:** N = 40 only.
- **Three hundredths:** none, at the ×1.25 check σ and also at the true σ (×1.0). At ×1.0 with 40 stands the
  default pool names the tent in 40 of 50 batches but wrongly in 17. Stands are selected by a
  drawing-dependent check (E10), so the answer goes wrong, not merely quiet (RESULTS §3).
- So S0's floor is about **10 stands of four looks each** in a pool like the default one, and **about 40**
  in a pool rich in stands near the surface or the floor, at a hundredth. The batch-level family's 8
  settings, including "from 5 stands", no longer apply.

### 5.4 Adversarial table (additions to #43 §5.3; rows 1-13 stand)

| # | adversary | caught by (proposed) | tested? |
|---|---|---|---|
| 14 | a bias shared across stands (offset, date-linked drift, conversion error), which pooling makes confident (E9) | (a2): two readers' mean difference and its date trend; the date probe for the path both readers share; a non-LM reader for that path | no |
| 15 | rounding to a lattice without dither (a fixed function of position) | (a1) | yes, in the pilot (fails by construction; `no_a` shows what it would have answered) |
| 16 | a pool rich in stands low near the surface or on the floor | (b) and W | yes, in the pilot (surface- and floor-rich pools; `no_b` ablation) |
| 17 | writers settling on targets of their own (#55), on or off the drawings' routes | **not caught**; (e) reports the symptom beside the answer, never filters | #55 (per-stand checks); not re-run at population level |
| 18 | per-stand checks selecting stands by drawing (E10) | per-truth acceptance (§5.3); the twin; PB as the alternative | yes, in the pilot (PS against PB) |
| 19 | a neighbour moving a stand by more than f·b | (c), #56's full-run rule | no (stands lone by construction) |
| 20 | [F1] a batch mixing a few true movers with constant-speed straight drifters | **PB fails**: one mover lets the batch be named and the drifters pick the drawing (one sweep mover with 19 inward drifters: named in 150 of 200 batches, wrong in 114). PS, now governing, drops drifters stand by stand: no batch was named with two or fewer movers of 20 | yes, after the run, by the reviewer's probe (`review-probe-mixed64.py`; D pool, 0.01, N = 20 only). It enters the choice rule of any future revision (§3.6) |
| 21 | a slowing straight drift (row 12) at population level | not caught by either family. Under PS (governing) it was named in 51/400, 76/200, 45/100 and 46/50 batches at 0.01; under PB in 274/400, 193/200, 100/100 and 50/50. In the reviewer's mixed batches, slowing drifters were named under PS too | yes, in the pilot (decel_dd) and the reviewer's probe |

## 6. The pilot (synthetic system only; [F8] run at d55f6e8, results in RESULTS.md)

`pilot64.py`, reusing #43's `timescale_check.py` and `timescale_check_v2.py` and #29's `lik.py` unchanged by
import (their blob ids are printed), and the package for every world. Design, frozen in the script's
docstring and predictions.md:
- **Pools** (2,000 stands each): D, the package's start distribution (heights 0.4-0.85); SURF, 60% near the
  surface (departure 0.02-0.15, heights 0.1-0.9), else D; FLOOR, 60% near the floor (heights 0.02-0.15),
  else D. Paces 2^U(−1, 1) per stand, fitted per stand. Batches nested as #49 design B: 400, 200, 100 and 50
  per truth at N = 5, 10, 20, 40.
- **Windows** 1 and 3 (the same records). **Blur** 0.01 and 0.03, in the reader's coordinates: Gaussian,
  and #52 probe A's rounding to tenths after the Gaussian jitter. Noise shared by the three truths and both
  models.
- **Decisions:** pooled timed (per-stand rate) and pooled route-only; families PS and PB; ablations: all
  checks; without (a); without (b); without (d); none.
- **Adversaries** on the D stands: stationary, three constant-speed drifts (#43 v3), the slowing drift
  (#43 v4). **Gate:** #29's blur on the D pool against #43 v2 and #52 probe A.
- **Reported per setting:** per truth, batches named, timed and route-only error among named, the confusion
  matrix, the first check that rejected each unnamed batch, the symptom per stand and per batch.
- **Order and budget:** the stages run in a frozen order (the script's docstring), the gate and the choice
  rule's inputs first, the rounding stages last; a 38-minute cap stops dispatch and marks the stage in
  progress and every later stage INCOMPLETE with no rates on survivors; 4 workers.

## 7. Budget classes (counts, no prices)

**Placement calls for the population** (two readers, L looks per stand, m paragraphs per look, r re-reads,
p paraphrase reads; reads = 2·N·L·m·(1 + r + p), plus N·L·m·p paraphrase writes):

| class | N, L, m, r, p | reads + writes = calls |
|---|---|---|
| small | 10, 4, 6, 4, 2 | 3,360 + 480 = 3,840 (#43's "small motion test") |
| medium | 20, 4, 6, 4, 2 | 6,720 + 960 = 7,680 |
| large | 40, 4, 6, 4, 2 | 13,440 + 1,920 = 15,360 |
| any N, read once per reader (r = p = 0; the blur parts measured in S1 only) | N, 4, 6, 0, 0 | 48·N (960 at N = 20) |

Plus: the blur study (#50/#58: about 1,100-3,700 calls on Route 1, more with 16 comparisons); the date probe,
one call per paragraph per reader (2·N·L·m: 960 at N = 20 with m = 6); the (a2) check needs the second
reader on every look, which the table already counts (one reader only halves it and loses (a2)).

**Compute.** Loneness (c), per window: 3 drawings × C conversions × (1 + B) blur corners full runs with all
present stands; with C = 3, B = 4: 45 runs per window, at 1-60 s each (#56). N = 20 stands × 3 windows:
2,700 runs, 0.75-45 core-hours; N = 40: 5,400 runs, 1.5-90 core-hours. The cheap step-1-only form costs
nothing and sets aside most pairs within about 90 degrees. The twin: about the pilot's size per pace point
(predicted 20-35 minutes on 4 workers). The decision: seconds.

**People's time.** The date rule and subject boundaries; checking dates against the sources; a person
scoring 10-20 blinded paragraphs if the date probe shows the shared-drift path open (#53 item 13).

## 8. Not covered here

- Shared bias (row 14), off-route own targets at population level (row 17), neighbours (row 19), mixed
  populations under PB (row 20): not simulated.
- The pooled-start linearised rule and the per-window linearised rule with a fitted rate: not applicable /
  not cheap (§2).
- Five or more windows per stand; uneven date gaps (the twin's job); the `gradient_x_departure` speed law.
- The relaxed bar's "five looks in a row" (W-032): the pilot's 0.03 settings have four looks, so they are
  outside W-032's own words and are run to show the cost, not to propose a looser bar.
- Pairs (W-035), activation (W-034), choosing the drawing (#8), building the reader, any real text or call.
- No edit to #43's SCOPE.md, #50's or #55's files, the package, the theory carriers or Lean.

## 9. Open choices for the head (not for software; plain-word questions for Will go in RESULTS.md)

- f for (c), the azimuth conversion, and the meaning of "present" (#56).
- Whether the (b) zone's height (0.35) should be set from a measured lean map at 0.01 and 0.03 with fitted
  paces, rather than #49's known-rate map.
- Whether one reader may stand in for two when the date probe is at chance (it would halve the population's
  calls and give up (a2)).
- [F2] The check multiplier: what upper bound on σ_look S1 must deliver, and how tightly. At ×1.25 the tent is
  rarely named at 0.03. At ×1.0, under PS, the tent is named but wrongly.
- [F1] The mixed-batch criterion's exact form and its predictions, before any future change of check family.

## Files

- `brief.md`: the brief as received.
- `SCOPE-V2.md`: this document.
- `predictions.md`: predictions and the two rules fixed before the run (counting; PS against PB).
- `pilot64.py`: the pilot (`plan` mode: noise-free planning; `run` mode: the pilot).
- `plan-output.txt`, `plan.json`: the planning model's output (keys plan64), written before the predictions.
  Its preamble prints an earlier blob of pilot64.py: the planning code was not changed after it ran; only
  the counting rule's self-test was added afterwards, to the run mode.
- `dev/`: pre-run wiring test (keys smoke64) and timing (keys timing64), disclosed in predictions.md.
- After the run: `run-output.txt`, `results.json`, `RESULTS.md`, `falsepass64.py`, `posthoc64.py` and their
  outputs.
- Review: `review.md` (starscream, d10f7e1); `review-probe-repro64.py`, `review-probe-mixed64.py` and their
  outputs (the reviewer's probes, 4d41723; not committed before they ran).

Reproduce (from an EMPTY working directory):

```bash
W=/path/to/worktree; R=$W/records/runs/20261027-real-motion-scope-v2
mkdir -p /tmp/p64-empty && cd /tmp/p64-empty
/usr/bin/python3 -u $R/pilot64.py run $W/records/runs/20261027-ident-test-v5/work/sector_cache.json 4 > $R/run-output.txt
```

The sector cache is uncommitted; its git hash-object must be 5ec09901ab51… (the script stops otherwise); it is
rebuilt by `records/runs/20261024-ident-protocol/build_cache.py 0.005 0.005 1.9 5 <path>`.

## Errata applied in v2.1 (review.md, starscream, pass with changes; no rerun)

- **F1 (high).** The batch-level family let a batch of drifters be named once one true mover joined it. The
  head decided that it may not govern without a mixed-batch criterion, so the stand-by-stand family governs.
  - §3.6 records the pre-fixed rule's choice, why it was incomplete, the review's figures, and the criterion
    for future revisions.
  - §5.3 gives the 5 counting settings under the governing family.
  - §5.4 row 20 is now tested and fails under PB.
  - §4 S0 and §9 are updated to match.
- **F2 (medium).** §3.6 gives the multiplier's cost: 4(f² − 1) per stand under PB, which does not shrink with
  stands, and a raised per-stand threshold under PS. §9 asks how tightly S1 must know σ_look.
- **F4 (low).** §3.2 now states three limits of "first look only": later windows in the zone; W's
  drawing-dependent window selection; selection bias near the threshold.
- **F5 (low).**
  - §3.6 now says the restated checks assume uncorrelated, equal-σ height and departure errors, and that the
    real test needs a covariance-aware form.
  - §1 records that the pre-run 400,000-draw check was not kept.
- **F8 (low).** The header and the §6 heading now say the pilot has run.
- **F3, F6, F7** concern RESULTS.md and are applied there.
