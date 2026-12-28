# Predictions, written before the run (tracker #49)

```text
owner: ratchet          tracker: #49          written 2026-10-27, before any blurred record of this run was scored
script: rule_floor.py (this folder); planning model: `rule_floor.py plan` -> plan.json, plan-output.txt
inputs to these numbers: #29's published tables (records/runs/20261025-ident-test-v4/RESULTS.md, report.json)
  and the planning model below. No decision on a blurred record of this run's keys has been formed.
```

## 0. What the planning model is, and what it already says

`rule_floor.py plan` computes, at the noise-free true starts only, each drawing's predicted end place and its Jacobian (central differences, step 1e-3 in (r, h); stable to about 1e-4 relative from 3e-5 to 3e-3, measured at G starts 0, 5, 9, 12, 24), and then simulates looks in a **linear-Gaussian model**: noisy start = true start + e0, noisy end = true end + e1, prediction from the noisy start = prediction from the true start + J e0. No package call is made on a blurred place and no blurred record of the run exists yet. The model ignores the projection of noisy starts onto the cone and the floor, and the curvature of the flow maps. Design A used 2,000 simulated looks per (start, truth, blur); design B resampled the 200 default starts of #29 (seeds 0-199, noise-free).

Check of the model against #29's measured plug-in look table (pooled, 19 informative grid starts):

| blur | #29 measured k = 1 / k = 100 | model k = 1 / k = 100 |
|---:|---:|---:|
| 0.01 | 15.4% / 4.6% | 15.4% / 4.1% |
| 0.03 | 31.6% / 14.5% | 31.6% / 12.8% |
| 0.05 | 40.8% / 18.9% | 40.5% / 18.5% |
| 0.1 | 51.7% / 33.1% | 51.9% / 34.0% |

So the linear-Gaussian model reproduces the floor. Per start it disagrees with #29 at grid start 9 (height 0.3, departure 2.0): #29 measured 29% at k = 100 at blur 0.03, the model gives 12%. Something the model leaves out (curvature, or the sector grid) matters there.

**What the model says about the brief's rules, and why I added three rules.** In the model, at the low starts near the surface (grid starts 0, 1, 2, 5), with 100 looks at blur 0.03 the plug-in rule decides "sweep" for every truth: the floor is a one-sided pull, as protocol §5.5 item 1 says. But the brief's linearised rule, with its per-look scores summed over the looks, has **the same floor** (12.7% against 12.8% at blur 0.03, k = 100) and the same one-sided "sweep" decisions. The reason: the per-look linearised score is the likelihood of a look whose start is unknown and *new for every look*. Under every hypothesis X, the residual from the noisy start has covariance σ²(I + J_X J_Xᵀ) whichever drawing is true. The log-determinant term then rewards the more contracting flow by the same fixed amount at every look, while the separation it should weigh against is tiny at those starts. Summing per-look Monte-Carlo marginals has the same structure, since the brief's MC is that per-look likelihood without the linearisation. So in design A neither of the brief's alternative rules can show whether the floor is the rule's.

In design A the k looks share **one** start. A rule that uses this fact pools the k noisy starts into one start estimate, whose blur shrinks like σ/√k. The pull then stays fixed while the evidence grows with k. In the model the floor disappears for it (table below). I added three such rules to design A, **for the head to keep or strike before the run**: `pplug` (plug-in from the pooled start), `plin` (the linearised joint likelihood of k looks sharing a start) and `mcj` (the joint Monte-Carlo marginal of the k looks, on the MC subset). Definitions are in rule_floor.py's header. At k = 1 they are the brief's rules. Design B is unchanged: independent stands have independent starts, so per-stand scores summed over stands are the right construction there for plug-in and for lin.

Model, design A, pooled over the 19 informative grid starts:

| blur | plug k=1 / k=100 | lin k=1 / k=100 | pplug k=100 | plin k=100 |
|---:|---:|---:|---:|---:|
| 0.01 | 15.4 / 4.1 | 15.3 / 3.8 | 1.8 | 1.8 |
| 0.03 | 31.6 / 12.8 | 31.3 / 12.7 | 6.8 | 7.3 |
| 0.05 | 40.5 / 18.5 | 40.3 / 17.8 | 8.8 | 9.4 |
| 0.1 | 51.9 / 34.0 | 51.5 / 33.1 | 14.6 | 15.0 |

Model, design B (error at N = 1, 3, 10, 30, 100 stands): blur 0.01 plug 1.9, 0, 0, 0, 0; blur 0.03 plug 20.0, 4.7, 0.2, 0, 0; blur 0.05 plug 30.9, 14.9, 3.2, 0.2, 0; blur 0.1 plug 47.3, 33.7, 18.4, 7.0, 0.7. Lin is within 1.5 points of plug everywhere.

## 1. Design A: looks at one start (19 informative grid starts, 400 draws, 3 truths)

Decisions: ~~1,140~~ **22,800** at k = 1 and 228 at k = 100 per (rule, blur). *[Post-run correction of a count, review F4, 2026-10-27: 19 starts × 3 truths × 400 draws = 22,800 decisions at k = 1. No prediction is changed; the intervals given below for k = 1 were sized on the wrong count and are wider than the count warrants. The pre-run text is at 0ee0beb.]* An exact 95% interval at k = 100 is about ±4-6 points.

| blur | plug k=1 | plug k=100 | lin k=1 | lin k=100 | pplug k=100 | plin k=100 |
|---:|---:|---:|---:|---:|---:|---:|
| 0.01 | 15% (13-18) | 4% (2-7) | within 1 pt of plug | 4% (2-7) | 2% (0-4) | 2% (0-4) |
| 0.03 | 31% (28-35) | 14% (11-18) | within 1 pt | 13% (10-18) | 8% (5-12) | 8% (5-12) |
| 0.05 | 41% (37-44) | 19% (15-23) | within 1 pt | 18% (14-23) | 10% (7-15) | 10% (7-15) |
| 0.1 | 52% (49-55) | 33% (29-38) | within 1 pt | 33% (28-38) | 16% (11-21) | 16% (11-21) |

The pooled-start values are moved up from the model by about one point at blur 0.03 and above, for the start-9 effect the model misses.

Shape:
- plug and lin are flat from k = 32 to k = 100 (within ±3 points) at blur 0.03, 0.05 and 0.1.
- pplug and plin still fall from k = 32 to k = 100 at every blur: the k = 100 error is at most two-thirds of the k = 32 error at 0.03, 0.05 and 0.1.
- The k = 1 decisions of plug and lin agree in at least 95% of draws at every blur.

Per start, at blur 0.03 and k = 100:
- plug and lin err about two times in three at starts 0, 1 and 5 (0.1/0.05, 0.1/0.2, 0.3/0.05), with nearly every decision "sweep" whatever the truth.
- pplug and plin err 25-55% there, with the decisions spread over the three drawings.
- Every start at height 0.5 or above errs at most once in 12 under every rule.

## 2. Design A, Monte-Carlo subset (grid starts 0, 5, 9, 12; blur 0.03 and 0.1; M = 200)

Chosen before the run from #29's per-start table. Starts 0, 5 and 9 carry #29's floor at 0.03 (k = 100: 67%, 67%, 29%); start 12 has none at 0.03 and some at 0.1. Decisions: ~~1,200~~ **4,800** at k = 1 and 48 at k = 100 per (rule, blur). *[Post-run correction of a count, review F4: 4 starts × 3 truths × 400 draws. No prediction is changed. The pre-run text is at 0ee0beb.]* At k = 100 the interval is about ±14 points, so the subset can only show large effects.

- **k = 1 (the brief's MC):**
  - error at 0.03 about 47% (plug ±3 points), at 0.1 about 59% (plug ±3 points);
  - mc's decisions agree with lin's in at least 90% of draws at 0.03 and at least 85% at 0.1, and with plug's slightly less.
  - At one look there is no floor to remove, so agreement here says nothing about the floor.
- **k = 100:**
  - **mc** (per-look log marginals summed): 35-42% at 0.03, 45-50% at 0.1; the same one-sided floor as plug and lin at starts 0 and 5.
  - **mcj** (joint): 15-25% at 0.03, 25-35% at 0.1.
  - **pplug** and **plin**: within the interval of mcj.
- **Joint MC's effective sample size:** at least 20 in 95% of groups (the samples are drawn at the pooled start's own blur).

## 3. Design B: pooling over stands (default-start distribution, 300 trials per truth, 900 decisions per cell)

| blur | plug N=1 | plug N=100 | lin N=1 | lin N=100 | also |
|---:|---:|---:|---:|---:|---|
| 0.01 | 2% (1-3) | 0% (upper ≤ 0.5) | within 1 pt | 0% | N = 3: ≤ 0.5% |
| 0.03 | 20% (17-23) | 0% (≤ 0.5) | within 1.5 pt | 0% | N = 3: 3-7%; N = 10: ≤ 1% |
| 0.05 | 31% (28-34) | ≤ 1% | within 1.5 pt | ≤ 1% | N = 10: 2-5% |
| 0.1 | 47% (44-51) | ≤ 3% | within 2 pt | ≤ 3% | N = 10: 15-21%; N = 30: 4-10% |

- Every stand's first window is informative (#29: 200 of 200 default starts).
- The projection onto the cone at blur 0.1 is outside the model. It may add a one-sided lean for one truth, which is why N = 100 at 0.1 is given as "≤ 3%" rather than the model's 0.7%.

## 4. What would refute the hypothesis ("the floor belongs to the rule, not to the data")

**The brief's two examples, as written, are predicted to occur and would not refute it.**
- *The linearised rule's floor is no lower* (predicted: lin within 2 points of plug at k = 100). The per-look linearised rule carries the same pull (§0), so this does not test the hypothesis.
- *The MC reference agrees with plug-in*. Predicted at k = 1 (at least 85-90% agreement) and for the per-look summed mc at k = 100. At k = 1 there is no floor to remove, and summing per-look marginals keeps the pull.

I ask the head to rule which criteria govern before the run. My proposal:

- **Refutation 1:** in design A, at blur 0.03, the pooled-start rules are no better than plug-in at k = 100. That is, pplug's or plin's k = 100 error is at least 12% and its 95% interval overlaps plug-in's, or it does not fall from k = 32 to k = 100.
- **Refutation 2:** the joint Monte-Carlo reference also shows the floor. That is, on the MC subset at blur 0.03, mcj's k = 100 error is at least as high as plug's, with one-sided decisions at starts 0 and 5 (at least 10 of 12 decisions the same drawing whatever the truth).

**For the part of the hypothesis about many stands:** design B at blur 0.03 with N = 100 errs at 5% or more under plug-in. That would point to a pull that does not average out over the default starts. Then "a reader with blur near 0.03 is not hopeless given enough stands" would fail for this rule.

If refutations 1 and 2 both fail to occur and design B behaves as above, the reading is this. The plug-in rule's floor with looks at one start is the rule's. It comes from treating each look's noisy start as exact, or as new. A rule that pools the start keeps improving with looks, except at a few low starts near the surface, which need many more than 100 looks at blur 0.03. Pooling over independent stands removes the error even with the plug-in rule.

## 5. What these predictions do not cover

- The protocol's rule is the plug-in rule. Every other rule here is an instrument for this question. It is not the protocol's rule, and it changes nothing in #29's record.
- This is a synthetic system only (W-030 scope). Nothing is claimed about real text or about Will's bar (W-032).
