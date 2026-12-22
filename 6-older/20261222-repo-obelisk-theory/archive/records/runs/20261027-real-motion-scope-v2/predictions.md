# Predictions: population pilot (tracker #64)

```text
tracker: #64   owner: quintus-prime   reviewer: starscream (to be named by the head; never the owner)
written: 2026-10-27, BEFORE the run (pilot64.py run). The head commits this file and pilot64.py before the
  run; the run prints HEAD, this file's sha256 and the commit that last touched it.
what was computed before writing this (disclosed, F7 practice from #49):
  - plan: `pilot64.py plan` (output plan-output.txt, plan.json): 200 planning stands per pool on keys
    "plan64" (not the run's stands, not the run's keys). Noise-free records from the package; noise-free
    scores (fitted-rate misfit of each wrong drawing = the separation delta); check pass rates by adding
    Gaussian noise in (height, departure) to the noise-free looks (no flow call on any blurred record); the
    pooled error from a linear-Gaussian approximation, z = sqrt(sum of delta^2) / (2 sqrt(2) sigma). The
    model ignores the plug-in rule's lean (#49), check G2, rounding, and the noise in the start. At N = 1
    it OVERESTIMATES the measured error of #43 v2 (model 23% average at 0.01 one window vs v2's 20.9%;
    55% vs 42% at 0.03), so it is a rough guide, not a calibrated one.
  - a wiring test (PILOT64_SMOKE=1): 40 stands per pool on keys "smoke64" (different stands and noise),
    output kept in dev/smoke-output.txt. I looked at it for wiring; a few of its lines show decisions on
    those 40 stands (for example decel_dd named under PB). No figure below is taken from it.
  - noise-free timing of generation and scoring (scratch, keys "timing64").
nothing below is adopted; all of it is about the declared synthetic system (W-030), not real writers.
```

## 0. Rules fixed before the run (also in SCOPE-V2.md §5.3 and §3.6)

**The counting rule** (which pilot settings count as a population design the real test could use). A
setting is (pool, blur model, sigma, windows, N), read under the governing check family at check sigma
x1.25 with every condition on. It **counts** iff all of:
- C1. Every condition of SCOPE-V2 can be checked on it. One-window settings cannot (guard G needs three
  dated looks), so **no one-window setting counts**, whatever its error.
- C2. Condition (a) passes. Under the rounding model it fails by construction, so **no rounding setting
  counts**.
- C3. Under **each** truth separately, a drawing is named in at least 80% of batches.
- C4. Under **each** truth separately, the timed answer is wrong in at most 5% of named batches, and the
  Clopper-Pearson 95% upper bound on that rate is at most 15%.
The route-only answer is reported beside every setting (W-033) and does not gate. The rule was run on
adversarial score tables before any scoring (pilot64.py `rule_selftest`, printed by the run): "always
names the sweep", "tent-sweep perfect with tent-sector at chance", "tent rarely named but never wrong"
and "6% wrong under one truth" must not count; "1 in 50 wrong under each truth" must. All seven cases
behave as required (checked while writing; the run checks again and stops otherwise).

So 24 settings are eligible: 3 pools x 2 sigmas x 4 N, Gaussian, three windows.

**The choice between the two check families** (SCOPE-V2 §3.6). PS = #43's checks per stand (failing
stands dropped; at least k_min(N) must pass). PB = the same statistics summed over the batch, one gate per
batch, every W-kept stand decided. **PB governs SCOPE-V2 iff both:**
1. under PB, three windows, x1.25, the share of batches naming a drawing is at most 5% for each of the
   stationary and the three constant-speed drift adversaries, at each sigma and each N; and
2. PB counts in strictly more of the 24 eligible settings than PS.
Otherwise PS governs (the standing #43 checks). If any input stage is INCOMPLETE, PS governs by default.

## 1. Facts from the rules alone (not findings; the run only confirms the code)

- R1. **N = 5 with one window: every batch is NO RESULT (sign test, no count)**, in every pool, model and
  family with the sign test on: 5 windows < the 8 moved windows the count needs.
- R2. **Rounding model: every batch ends at condition (a)** under the governing checks (0 named).
- R3. **No one-window setting counts** (C1), so the counting table has 24 eligible rows.
- R4. With one window a stand's fitted-rate (timed) answer is its route answer up to the rate grid and the
  route's polyline (E1 of #43). Predicted: the per-stand symptom (timed vs route disagreement) is at most
  3% of decided stands in every one-window setting.
- R5. Stationary looks: the sign test sees only noise moves (each coordinate beyond 1.96 sqrt 2 x 1.25 sigma
  about 1.4% of the time), so fewer than 8 moved windows in nearly every batch: **0 stationary batches
  named, in both families, at both sigmas, every N.**

## 2. Gate (counter-result K1 if missed: nothing else is interpreted)

- P0. iso3 blur, D pool, one window, N = 1, no checks: timed and route errors within 6 points of #43 v2's
  mixed-pace figures, 20.9 / 20.7% at 0.01 and 42.0 / 42.6% at 0.03. Reader-coordinate Gaussian, route,
  0.01: within 6 points of #52 probe A's 31.0%. Most likely: 19-23% and 39-45% (iso3), 27-35% (reader).

## 3. The counting table (the central prediction)

Most likely sets of N that count, three windows, Gaussian, x1.25 (from the plan, widened):

| pool | sigma | PB counts at | PS counts at | why it fails elsewhere |
|---|---|---|---|---|
| D | 0.01 | 10, 20, 40 (5 possible) | 20, 40 (10 possible) | small N: the tent's stands pass G less often, so tent-truth batches are named < 80% (PS) |
| D | 0.03 | none | none | tent-truth batches named in at most 35% at every N, both families (G at x1.25; #43 v3/v4 asymmetry) |
| SURF | 0.01 | 20, 40 (10 possible) | 40 (20 possible) | sector-truth batches named < 80% at small N (slow near-surface stands; sign test and W) |
| SURF | 0.03 | none | none | as D 0.03, and the sign test fails often at N = 5 |
| FLOOR | 0.01 | 20, 40 | 40 | after (b) only about 40% of stands remain; tent-truth named < 80% below N = 20 (PB), 40 (PS) |
| FLOOR | 0.03 | none | none | as D 0.03 |

- P1. **Totals: PB counts in 7 settings (range 5-9), PS in 4 (range 2-6). No setting at sigma 0.03 counts
  in either family.** Counter-result K3: any 0.03 setting counts.
- P2. **The choice rule picks PB** (P1 and P4).
- P3. Where a three-window setting is named under every truth at 0.03, the tent truth is named least often
  (both families), as #43 v3/v4 found per cell. Predicted tent-truth named share at 0.03, D, PB: 2-25% at
  N = 5, 5-35% at N = 40; the sweep's at least 90% at N >= 10.

## 4. Adversaries (three windows unless stated; x1.25)

- P4. **Constant-speed straight drifts** (drift_dd, drift_in, drift_down): at most 2% of batches named,
  in each family, sigma and N. (Their (height, departure) path is a straight line at constant speed, so
  G1's statistic is chi-square under the null, and the x1.25 margin shrinks it further.)
- P5. **Stationary**: 0 named (R5).
- P6. **The slowing straight drift decel_dd (row 12, expected NOT caught):** at 0.01, named in at least
  60% of batches at N >= 10 under PB and at least 40% under PS. (Noise-free G1 noncentrality about 6 per
  stand at 0.01 x1.25: per-stand G1 pass about a quarter; summed over a batch it passes almost always.)
  At 0.03: PB 5-50% of batches at N = 40, PS at most 15%. **So PB is more permissive than PS to row 12's
  slowing drift at 0.01**; this is a cost of PB, reported beside the choice, and not part of the choice
  rule (row 12 is caught by neither).
- P7. One window (no G): every drift adversary is named in at least 70% of batches at 0.01 for N >= 20
  in both families. This is why one-window settings cannot count (C1).

## 5. The conditions' rejection rates on true motion (Gaussian, three windows, x1.25)

- P8. **Sign test (d)** fails or gives no count: at most 5% of batches for N >= 20 in every pool and sigma.
  At N = 5: D 0.03, sector truth 10-45%; SURF 0.03, 60-95% under every truth; FLOOR 0.03, 20-60%.
- P9. **(b), the lean zone**: share of stands excluded: D at most 2%; SURF 15-25%; FLOOR 55-65%.
  Batches ending "b_few" (fewer than k_min(N) = 2 stands left): FLOOR N = 5, 15-40% (about 0.34 of the
  batches that pass the sign test, from Binomial(5, 0.4)); D and SURF at most 2%.
- P10. **(b)'s effect** (no_b against all): at 0.01, the timed error with and without (b) differ by at most
  2 points in every setting where both are named in at least 80% of batches (the lean is small at 0.01).
  At 0.03, one window, FLOOR, N >= 20: no_b's error under the tent truth is at least all's, and the extra
  wrong answers go to the sector or the sweep (the lean away from the tent; #49, #29's null control).
  Weak prediction; counter-result: the tent truth's no_b error is lower than all's.

## 6. Arms beside the decision

- P11. **Route-only beside the timed answer**, D 0.01, three windows, PB, N >= 20: route-only error at most
  5% under every truth. Where both are named at 0.03, the route-only error is at least the timed error,
  averaged over truths.
- P12. **The own-target symptom's base rate under true motion** (three windows, governing family,
  Gaussian, decided stands): per-stand timed vs route disagreement 5-25% of decided stands at 0.01 and
  15-45% at 0.03; pooled (batch) disagreement at most 5% of named batches for D 0.01 at N >= 10. So a
  real population will show the symptom in some stands even if every stand moves by the rule; only a
  rate well above this base rate is informative (and agreement clears nothing, #55).

## 7. Rounding with condition (a) ignored (no_a; three windows, PB, sigma 0.01, N = 40)

- P13. Weak: in at least one pool, one truth's error is at least 20% while another truth's is at most 5%:
  a lean set by the rounding, not blur (#52 probe A: rounding to tenths read sector truths wrong 38%,
  mostly as the tent). Counter-result: every truth at most 5% in every pool, which would mean the pooled
  rule shrugs off rounding at this level here; (a) would then cost stands without a benefit shown in this
  system, and that is reported.

## 8. Runtime

- P14. 20-35 minutes of wall time on 4 workers (smoke and timing: generation about 0.1 s per D stand and
  about 0.9 s per floor-rich stand per worker; scoring about 3 ms per window and drawing). No cut.
  The cap is 38 minutes; the frozen order puts the rounding stages last, so a cut there leaves the
  counting table and the choice intact.

## 9. Counter-results named in advance

- K1. The gate (P0) misses: the script, not the system, is suspect; nothing is interpreted.
- K2. A constant-speed drift is named in more than 5% of PB batches at some (sigma, N): PB is not adopted
  (the choice rule), and SCOPE-V2 keeps #43's per-stand checks.
- K3. Any setting at sigma 0.03 counts: the #43 asymmetry against the tent does not carry over to pooled
  designs, and SCOPE-V2's statement that 0.03 needs more than three windows is withdrawn.
- K4. D 0.01 PB fails to count at N = 40: pooling many three-window stands does not rescue the design even
  at the bar; the population route would then need more windows per stand, which the corpus may not have.
