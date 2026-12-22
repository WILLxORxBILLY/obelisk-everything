# Predictions for the rival-dynamics run, written before anything runs (tracker #98)

```text
tracker:   #98 (protocol owner quintus-prime; reviewer starscream); scored by ratchet in RESULTS.md (#99)
protocol:  records/runs/20261029-rival-dynamics/PROTOCOL.md v3
version:   3 (2026-10-29), revised with the protocol after starscream's recheck of v2 (review.md, "Recheck of
           v2"); v2 followed the HOLD on v1. Nothing has run: every change below follows the protocol's changes
           or the review's points on this file, not a result.
written:   after the timing and numerics checks of PROTOCOL §13 only; no estimand computed on any start of §4.
           These are reasoned expectations, not computations; none was fitted to a number from a run.
```

Each row has a "hit if" test that ratchet scores from `report.json` as HIT, MISS or NOT SCORABLE (a stratum INCOMPLETE, the observable not validated by V1, the stratum cut by the ladder, or the run STOPPED). E is the excess disagreement of PROTOCOL §7, μ the many-look offset; "sector pairs" means tent–sector and sector–sweep. A miss is information about the made-up worlds and about my reasoning, not about the theory.

## Changes from v1 and v2 (nothing has run)

| row | change | why |
|---|---|---|
| §0 | "the planted sign survives shuffling" corrected to "agreement across drawings survives"; the shuffle share (old PC4) and the exact zero of the shared-key null moved here | review: §0 was wrong; PC4 and K2 are fixed by keys or construction (protocol §2.3, §9.3) |
| §1 "Power" | rewritten: AGREE is reachable above zero blur | protocol §2.12, review finding 4 |
| PR1, PR2 | marked as resting on the near-surface picture; PR1 given per-n ranges | protocol §2.6, review finding 7 and the note on PR1 |
| PM1–PM4, PM8 | per-cell end height and departure replaced by the pair's mean | protocol §6.1 (chatter, §2.10) |
| PM2 | now scored from S9 | review: needed an output |
| PM5 (end-height order), PM11, PM12 (n = 3) | dropped | M6 and the n = 3 motion stratum are gone |
| PM9 | now the pair's bearing at the end | M5 redefined |
| PM10 | now the pair's departure under the reversed law | end heights are not used under D2 (protocol §2.11) |
| PM13, PM14 | added: M7 under the reversed law; which observables pass V1 | new observable and new validation |
| PR6 | given a number | review: unscoreable |
| PR7 | per driving drawing; scored from S7's window indices | protocol §6.2 strata; review: needed an output |
| PC2–PC8 | revised to v2's checks; PC4 dropped (now §0); N1, N2 added; ladder expectation from the formula | protocol §9, §10.4 |
| headlines | each given a "hit if"; odds revised now that every convention outcome is live | review |
| PM4 (v3) | the many-look part now uses the blurred, independent-label offset; N_looks given a range | protocol v3 §7 (recheck R1) |
| PM14 (v3) | restated for step 0.005, M1 and M2 not tested on the symmetric pair | protocol v3 §3.2, §9.2 (recheck R2, m3; at 0.01 it was a likely miss) |
| PC2 (v3) | scored on the run's own worlds only | recheck m2: V1's P1 guaranteed it |
| PC7, PC8 (v3) | the ladder's new threshold and the longer run | protocol v3 §10.4 |
| reading odds (v3) | kept: a reading convention is reachable because capped cells leave the headline | protocol v3 §8.2 (recheck R4) |

## 0. What is not a prediction, because it follows from the equations, the construction or the keys (PROTOCOL §2)

Recorded so that nobody counts them as hits:
- The motion family is empty under bounded confidence and the drift.
- A world read by its own driving drawing has the planted sign under ours and reversed. After shuffling, what survives is the **agreement of the three drawings' self-read signs**; the planted sign itself holds only in the share of shuffled windows fixed by the permutations (C1, computed from the keys in the selftest).
- The State Law outcome is "reading" in every window under every drawing.
- Sign and order are the same under both normalizations.
- For a two-valued observable, E = (p_X − p_Y)² ≥ 0.
- Each built drawing holds every cell.
- Bounded-confidence worlds with no pair within ε never move; which starts interact is known from the keys (protocol §4.2).
- The shared-key scorer null N1 gives E = 0 exactly for a correct scorer.
- Near the surface, a cell that rises toward A at the same departure makes the tent and the sweep report growth and the sector report shrinking.

What is predicted below is how often, under which rules, and through how much blur.

## 1. The reasoning the rows rest on

**Where the drawings part.** For one cell, write t = 1 − h for the height below A and d for the departure.
- Near the surface the gaps go like tent ∝ d^{3/2} t^{−1/2}; sweep = tent × (1 + h + h²); sector ∝ d^{3/2} t^{3/2}. All three rise with departure at the same rate there.
- On height they split. The tent and, more strongly, the sweep get *bigger* as the cell rises at fixed departure; the sector gets *smaller*.
- **This is the near-surface picture.** Far from the surface the sector also gets bigger as a cell rises (starscream: at 16 of 224 points of the start box, the low, far cells), so there all three agree. PR1, PR2 and PR11 rest on the near-surface picture and will overstate the sector's oddness if many cells are low and far.
- For a small random step, the chance that two drawings disagree on the sign is about the angle between their gradients over 180°. With the start distribution this gives very roughly 2–10% for tent–sweep, 8–35% for tent–sector and 10–40% for sector–sweep, less where cells are low and far.

**What our law does with that.**
- Velocity is minus the gradient. Under the tent and the sweep a cell descends while it closes on the surface (the sweep faster); under the sector it descends less or rises.
- The one window seen while timing fits this: a pair at height 0.5 went to 0.430 under the tent and 0.465 under the sector.
- Expect pairs to settle lowest under the sweep, highest under the sector, the tent between. Lone-cell separations after one window in the identifiability run were 0.06 to 0.16 (medians).
- Pairs that meet chatter. A pair's mean place is robust to that (protocol §2.10); at step 0.005 the recheck found the pair-level observables within their tolerances on both meeting pairs.

**What blur does.**
- A pair-mean height difference Δ is visible against two looks at σ with chance about P(|Δ + N(0, σ²)| > 2σ). For Δ = 0.05 that is about 1.0 at σ = 0.01 and about 0.08 at σ = 0.1.
- Under the drift (step 0.05 per window), the sign of a window's change is mostly signal at σ = 0.01 and mostly noise at σ = 0.1.
- Bounded-confidence worlds (interacting starts only) move most in their first windows and little later.

**Power (corrected from v1).**
- Because blur draws are shared, E is exactly 0 on any unit where the drawings agree draw by draw. So AGREE is reachable above zero blur wherever the drawings agree, and UNINFORMATIVE wherever blur swamps the observable.
- What the counts cannot do is show agreement where the drawings differ a little: those cells come out SMALL or INCONCLUSIVE.
- With 24 pair starts for ours and 10 for reversed, a motion cell is DIFFER only for a large excess.

## 2. Motion family (ours, n = 2; reversed, n = 2)

| id | stratum | prediction | hit if |
|---|---|---|---|
| PM1 | ours, M3 pair's mean end height, σ = 0 | every pair's mean end height differs between every two drawings by more than τ_M3 | E ≥ 0.95 for all three pairs |
| PM2 | ours, S9 per-cell order, σ = 0 | sweep < tent < sector for most cells | the S9 share ≥ 0.80 |
| PM3 | ours, M3, σ = 0.01 | DIFFER for all three pairs; sector–sweep the largest | all three DIFFER; sector–sweep's E ≥ the other two and ≥ 0.4 |
| PM4 | ours, M3, σ = 0.1 | one look rarely shows it, but many looks do for the sweep pairs (24 pairs × 20 independent looks per drawing) | tent–sweep and sector–sweep: E < 0.15, μ's interval (independent-label draws) excludes 0, and N_looks between 20 and 400; tent–sector not DIFFER |
| PM6 | ours, M1 which moves first, σ = 0 | some flips | E between 0.05 and 0.30 for at least one pair |
| PM7 | ours, M1, σ = 0.1 | the blur decides who looks first | UNINFORMATIVE for every pair |
| PM8 | ours, M4 pair's mean departure, σ = 0.01 | visible differences in how close pairs get to the surface | E between 0.1 and 0.7 for at least one pair |
| PM9 | ours, M5 pair's bearing at the end, σ = 0.01 | equal pairs meet in the middle under every drawing; unequal pairs meet at drawing-dependent bearings, but by little | no pair DIFFER; at least one pair SMALL or INCONCLUSIVE |
| PM10 | reversed, M4 pair's mean departure, σ = 0.01 | pairs move out at drawing-dependent rates | at least one pair DIFFER |
| PM13 | reversed, M7 when cells reach the ceiling, σ = 0 | tent and sweep cells reach it early, sector cells later or never | sector pairs E ≥ 0.3 |
| PM14 | V1 at step 0.005 (D1) and 0.02 (D2) | everything passes: the recheck's P1, P2 figures pass at 0.005, M1 and M2 are not tested on P1, and P3 (a random pair) and P4 (the reversed law, which does not chatter) should be easier | M1–M5 and M7 all verdict-bearing |

**Motion headlines.**
- **σ = 0.01: "The drawings differ observably at this precision"** (through M3, M4). Confidence about 85%. Hit if that headline.
- **σ = 0.1:** "Not settled" about 45%; "differ" about 30%; "Convention for one look at a time" about 15%; either other convention form about 10%. **Predicted: "Not settled at this precision".** Hit if that headline.
- σ\* for M3 sector–sweep: 0.03. Hit if the largest σ with DIFFER for that cell is 0.03.

## 3. Reading family

| id | stratum | prediction | hit if |
|---|---|---|---|
| PR1 | drift, R1, σ = 0, each n separately (near-surface picture) | the sector is the odd one out | at each of n = 2, 3, 5, 6: tent–sweep E between 0.02 and 0.12; tent–sector and sector–sweep each between 0.08 and 0.40 and DIFFER |
| PR2 | drift, R1, σ = 0, S7 pattern pooled over n (near-surface picture) | when the three disagree, tent and sweep side together against the sector | share "tent = sweep ≠ sector" ≥ 0.65 of disagreeing moving windows |
| PR3 | drift, R1, σ = 0.01 | most of PR1 survives | each sector pair's E at σ = 0.01 is between 0.6 and 1.0 times its σ = 0 value at n = 2 and n = 3, and DIFFER there |
| PR4 | drift, R1, R2, R4, σ = 0.1 | blur swamps the drift's steps | UNINFORMATIVE in every cell of these three observables |
| PR5 | bounded confidence (D3a, D3b), R1, σ = 0 | mostly agree: windows shrink under all three (overlap grows, departures average) | tent–sweep E ≤ 0.05 in every D3 stratum; sector pairs E between 0.01 and 0.15, DIFFER or SMALL in at least one D3 stratum |
| PR6 | bounded confidence, R1, σ = 0.1 | nothing decisive; tent and sweep agree look by look | no D3 R1 cell DIFFER, and tent–sweep AGREE or UNINFORMATIVE in at least 6 of its 8 D3 strata |
| PR7 | ours-records/X, R1, σ = 0 | cross-read disagreement mostly in window 0, mostly sector pairs | sector pairs E between 0.02 and 0.20 in at least two of the three driving strata; at least half of all disagreeing windows (S7 indices) are window 0 |
| PR8 | ours-records/X and bounded confidence, R2, σ = 0 | change slows under all three, so the order agrees | E ≤ 0.10 for every pair in every such stratum |
| PR9 | drift, R2, σ = 0 | the order of random stretches disagrees like the sign | sector pairs E between 0.10 and 0.35 at every n |
| PR10 | R3b whole-run change across worlds, σ = 0 | heights differ between worlds, and height is where the drawings part | sector pairs E between 0.03 and 0.25 and DIFFER in at least one stratum; tent–sweep E ≤ 0.10 everywhere |
| PR11 | R4, drift, σ = 0 (near-surface picture) | as the sign | sector pairs E between 0.10 and 0.40 at every n |
| PR12 | shuffled (S2), R1 under the rivals, σ = 0 | the sign of a change between two records does not care about time | each sector pair's shuffled E within ±0.10 of its unshuffled E, in every rival stratum |

**Reading headlines.**
- **σ = 0.01: "The drawings differ observably at this precision"** (through R1 under the drift, then R3, R4). Confidence about 95%. Hit if that headline.
- **σ = 0.1:** "Not settled" about 45%; "differ" (through R3b across bounded-confidence worlds) about 35%; "because nothing is seen" about 10%; plain "Convention" about 10%. **Predicted: "Not settled at this precision".** Hit if that headline.
- σ\* for R1 drift sector pairs: 0.03. Hit if the largest σ with DIFFER for those cells is 0.03 at n = 2.

## 4. Checks, controls and the run

| id | prediction | hit if |
|---|---|---|
| PC1 | every check passes: F1–F9, V0, V2, N1, N2, K3, K4, C1; rule 0 not triggered | none FAIL |
| PC2 | F3's chatter: rises occur under the tent and the sweep and end inside the band | at least one counted rise among J1's own worlds (V1's worlds not counted), and no F3 FAIL |
| PC3 | V2: reduced quadrature | largest gap difference ≤ 5e-5 except the near-apex cases (≤ 1e-4), and 200 of 200 signs equal |
| PC5 | N2: no DIFFER; the shares of intervals entirely below or above 0 near 2.5% | each share ≤ 5% in each family |
| PC6 | S5: under the drift the gap grows on average (the wall at the surface pushes cells out; the gaps are convex in departure) while shrinking windows stay near half | mean Δgap < 0 (gap grows) under every drawing at σ = 0, its interval excluding 0 for at least one; share of shrinking windows between 0.40 and 0.50 |
| PC7 | the ladder (threshold 70 minutes) | steps applied = {L1, L2} |
| PC8 | the outcome | COMPLETE, wall under 110 minutes from the pilot's start |

## 5. The answer I expect, in plain words

**At a tenth of the cone's height: not settled.** Most of what the drawings disagree about should be hidden by the blur one look at a time. Pooled over many looks, where pairs of cells settle may still show a difference between the sweep and the others. The run will give a bound and a rough size for a later test.

**At a hundredth: they differ, in two ways that mean different things.**
- **Motion.** If cells really moved by our made-up rule, pairs of cells would settle visibly lower under the sweep and higher under the sector. So a test that watched where cells settle to about a hundredth could tell the drawings apart under that rule.
- **Reading.** Even with the motion fixed, the drawings would report opposite directions of change when a cell near the surface moves up or down against its distance from the surface, with the sector the odd one out. That makes the choice more than a convention for what gets reported, though no test of this kind can say which report is right.
