# Predictions for pairwise_sim_v2.py (tracker #50, #58), to be committed before it runs

Written by quintus-prime on 2026-10-27, after starscream's review (`review.md`, pass with changes, 13
findings). This file is written before `pairwise_sim_v2.py` exists. The head commits both in their own
commit before the run. The script prints this file's sha256, the HEAD commit and the last commit that
touched this file. No v2 figure existed when this was written.

**Why a rerun.** Four findings cannot be closed by wording:
- **F1:** the v1 fit's prior was set in scale units with s known. A real fit cannot do that.
- **F2:** the model check needs a *pinned* simulated replicate figure.
- **F5:** the pinning rules must be the protocol's own, including odd-sized pools.
- **F6:** the projections came from a design with repeated pairs, which the protocol now forbids.

F7's two adversaries are added so that their stops are measured, not argued.

## 1. The declared system of v2 (a simulation mapping, never a theory default)

**Pools.** A pool is n ordinary passages plus two anchors.
- The passages have true positions u drawn i.i.d. uniform on [0, 1].
- **Anchor A0** sits at u = 0 (the 1787 text: departure 0 by the rubric).
- **Anchor A1** sits at u = 0.8 (a Confederation anchor, declared at 3.2 of the 4 departure steps).
- Every item has a standardised length L ~ N(0, 1), i.i.d. and independent of u. L stands in for word
  count.
- Pool sizes N = n + 2:
  - the study regime uses N = 31 and 61, which are **odd** (F5);
  - the projections use N = 60 and 200.

**Display order.** Each comparison shows its pair in an order set by a fair, seeded coin.

**Comparators.**
- **Good:** P(first shown wins) = Φ((u_first − u_second)/s), with s ∈ {0.05, 0.1, 0.2}. Independent
  calls.
- **Length-preferring (F7):** as good, but on u + γL, with γ ∈ {0.03, 0.1}. The present reader is not
  length-biased.
- **Always-first (F7):** the first-shown passage always wins.

**Design (F6, F5).** Rounds. **No pair is ever compared twice within a run.**
- **Random arm: a random round robin.** Items are randomly relabelled; the circle method generates N − 1
  rounds (N even) or N rounds (N odd, with a dummy); the rounds are taken in a random order. In an odd
  pool, the item matched with the dummy **sits out** that round, and each item sits out once per N
  rounds. m is the number of rounds: m ≤ N − 1.
- **Adaptive arm.** The first round is the first round of a random round robin. Later rounds use Swiss
  pairing on the running estimate, never repeating a pair. An item with no unmet unpaired partner left
  sits out that round, and is counted.
- **Swapped repeats.** After each run, a tenth of its pairs (seeded, at least 1) are asked again in the
  reversed display order. They are **excluded from the fit** and give the reversal rate (the share
  answered for the other passage).

**Fit (F1): never uses s.**
- Parameters: positions x (all N items) and an order effect β.
- Model: P(first wins) = Φ(x_first − x_second + β), in the comparator's own units.
- Priors: x ~ N(μ, τ²) with **μ and τ estimated from the data** (empirical Bayes); β ~ N(0, 1).
- The loop:
  1. Fit the MAP by Newton with conjugate gradients, given μ and τ.
  2. Set μ = mean(x̂) and τ² = [Σ(x̂ − μ)² + Σ 1/H_ii] / N. H_ii is the diagonal of the negative Hessian:
     a declared diagonal approximation to the posterior variance.
  3. Repeat until τ changes by less than 1e-6 relatively, at most 200 times.
- Everything is in comparator units. Multiplying every true position by a constant and dividing s by it
  leaves the fitted positions unchanged up to that constant, so the fit is invariant to the unknown s.
- Under separation (no strongly connected win graph, the study's regime per the review's counts), the
  spread is set by the estimated prior. It is no longer set by a prior tied to s.

**The present reader (for pinning).**
- A K-step reader reads clip(round(K·u + e), 0, K), with e ~ N(0, 0.5²) steps.
- Each item is read 5 times; its target is the mean / K, in scale units.
- K = 9 for height; K = 4 for the departure anchor A1.

**Pins (F2, F5), applied to each run separately.**
- **PIN-R (regression; height's rule).** Over all items, regress the targets T on the run's positions p,
  corrected for the error in p:
  - b = [cov(T, p) / var(p)] / R, with reliability R = 1 − v/var(p);
  - v = var(p_A − p_B)/2, from the two runs (the study has two runs);
  - a = mean(T) − b·mean(p); pinned = a + b·p.
  - **NO PIN** if R < 0.2.
- **PIN-2 (two anchors; departure's rule).** pinned = T_A1 · (p − p_A0)/(p_A1 − p_A0), where T_A1 is A1's
  K = 4 present-reader mean and A0's target is 0.
  - **NO PIN** if p_A1 ≤ p_A0.
- **The apparent unit.** b/s is the PIN-R slope in scale units per comparator unit, divided by the true
  s. On real data b is measured, and s is read off this table by inverting it (F1: step 2 never needs s).

**Metrics (ordinary passages only, scale units).**
- **Oracle, for continuity with v1:**
  - E_T* is the sd of (s·x̂ − u), with the mean removed;
  - E_A is the error after the best affine map onto the truth;
  - E_L is the local error (pairs within 0.05), on s·x̂;
  - E_S* is the unpinned replicate error on s·x̂, with the mean removed.
- **Real, per pin X ∈ {R, 2}:**
  - E_X is the RMS of (pinned − u), location included;
  - E_X,S is the RMS of (pinned_A − pinned_B)/√2;
  - E_X,L is the local error of the pinned positions.
- **Inflation:** E_R,S / E_S*.
- **Regime:** the share of runs whose win digraph (fit comparisons only) is strongly connected (Ford
  1957), and the mean τ̂·s.
- **Order:** the reversal rate and β̂. The **order stop** fires if the reversal rate is ≥ 0.6 or
  |β̂| ≥ 1.
- **Length control (F7):** the Spearman ρ between L and (pinned_R − T) over ordinary passages. The
  **length stop** fires if |ρ| ≥ 0.3 and the two-sided p ≤ 0.01 (t approximation).
- **Health:** fits not converged; repeats (must be 0); sit-outs; NO PIN counts.

**Grids.** All are random arm with the good comparator unless stated. Each replicate makes two
independent runs, A and B.
- **G1, the study regime:** N ∈ {31, 61}; s ∈ {0.05, 0.1, 0.2}; m ∈ {4, 8, 16}; 100 replicates.
- **G2, projections without repeats:**
  - N = 60: m ∈ {8, 16, 32}, 50 replicates;
  - N = 200: m ∈ {8, 16, 32, 64, 128}, 20 replicates;
  - s ∈ {0.05, 0.1, 0.2}; random and adaptive arms.
- **G3, adversaries:** N = 61, m = 8, s = 0.1. The length comparator with γ ∈ {0, 0.03, 0.1} (200
  replicates each); the always-first comparator (50 replicates).

## 2. Predictions

Each has a band. A value inside it counts as held.

| id | quantity | prediction |
|---|---|---|
| Q1 | strongly connected share at m = 8 (G1) | 0% at s ≤ 0.1 for both N; at most 20% at s = 0.2. This is a check on the reviewer's counts under v2's design, not a finding |
| Q2 | E_T* (empirical-Bayes fit, oracle s) against v1's E_T at the same s and m, random arm, N = 61 vs v1's 60 | ratio within 0.7–1.4 at m = 4, 8, 16 |
| Q3 | apparent unit b/s (PIN-R), G1 N = 61 | s = 0.05, m = 8: 1.1–1.6 (squeezed fit, so the pin's slope is larger than s). s = 0.2, m = 16: 0.9–1.15. b/s falls toward 1 as m grows, at every s |
| Q4 | pinned total error E_R, G1 N = 61, m = 8 | s = 0.05: 0.08–0.13; s = 0.1: 0.09–0.14; s = 0.2: 0.11–0.16 |
| Q5 | like with like: E_R,S / E_R at m = 8 | 0.75–1.05 at every s and both N |
| Q6 | inflation E_R,S / E_S* at m = 8 (the reviewer's "about 1.4") | s = 0.05: 1.1–1.6; s = 0.2: 0.95–1.2 |
| Q7 | two-anchor pin against regression pin, E_2 / E_R at m = 8 | 1.3–2.5 at every s and N (the anchors sit at the ends, where comparisons teach least, and two points carry the whole map) |
| Q8 | NO PIN rates | PIN-R: 0 at m ≥ 8; at most 5% at m = 4, s = 0.05. PIN-2: 0 at m ≥ 8 |
| Q9 | projections without repeats, random arm, N = 60, m = 32: E_A against v1's E_A (0.046, 0.052, 0.068) | ratio 0.75–1.05 at each s (repeats wasted comparisons in v1) |
| Q10 | projections without repeats, adaptive, N = 200 | E_A at m = 128: s = 0.05 in 0.010–0.016, s = 0.1 in 0.014–0.022. E_L at m = 128, s = 0.05: 0.009–0.014. No cell with m ≤ 32 has E_A ≤ 0.0111. At m = 128, s = 0.05, E_A ≤ 0.0111: about one chance in three |
| Q11 | pinned figures in G2 | E_R at m = 32, N = 200, adaptive, s = 0.05: 0.015–0.03 (above E_A by the pin's own error). No pinned cell at m ≤ 32 reaches 0.0111; none reaches it at m = 128 either (two chances in three) |
| Q12 | length stop (G3) | γ = 0.1: fires in at least 90% of replicates. γ = 0.03: 15–60%. γ = 0: at most 3% |
| Q13 | order stop | always-first: fires in 100% (reversal rate 1 by construction; this follows from the equations). Good comparator, every G1 and G3 replicate: mean reversal rate 0.1–0.3; the stop fires in 0 replicates; |β̂| < 1 in all |
| Q14 | fit health | the empirical-Bayes loop converges in every fit; repeat pairs 0 by construction; in odd pools exactly one sit-out per round in the random arm |

**What the equations already settle (not findings).**
- The always-first reversal rate is 1.
- Repeats are 0 by construction.
- The fit's invariance to s holds by construction, because the fit never sees s.
- **A length preference shared by the pairwise reader and the present reader is invisible to the length
  control.** That control compares the two readers; it is not simulated here.

## 3. Disclosed

Nothing in v2's grid has been run. The owner wrote this file first, then `pairwise_sim_v2.py`, then ran
four things.

- **`--selftest`.** The first run failed one check. The empirical-Bayes loop did not converge on the
  self-test's comparisons, which were pure noise: random outcomes. There τ correctly shrinks toward 0,
  and slowly. The check now uses comparisons drawn from the good comparator, and passes. All 14 checks
  pass, and no error figure was printed.
- **A convergence probe.** While debugging, the owner fitted four single runs with comparisons drawn
  from the good comparator. They were not the grid's seeds and had no pins. The probe printed the number
  of loop iterations and **τ̂·s**, the fitted prior spread in scale units:
  - N = 61, s = 0.05, m = 8: 0.060 (38 iterations);
  - N = 61, s = 0.2, m = 8: 0.203 (29);
  - N = 31, s = 0.05, m = 4: 0.039 (56);
  - N = 200, s = 0.05, m = 32: 0.174 (29).

  The true spread of positions is about 0.29 (uniform on [0, 1]). So at s = 0.05 and few comparisons,
  the empirical-Bayes fit squeezes the scale much more than Q3's band assumes. The apparent unit b/s
  there will probably be far above 1.6. **Q2, Q3, Q4 and Q6 were written before this probe and are
  left unchanged.** No figure against the truth (no error) was computed.
- **`--timing`.** One N = 200, s = 0.05 adaptive task took 59.4 s, wall time only. The whole run is
  expected to take about 15–30 minutes on 8 workers on a shared machine.
