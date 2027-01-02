# Results: the error floor with many looks is mostly the rule's lean, not the data's limit (tracker #49)

```text
owner: ratchet          tracker: #49          reviewer: starscream (review.md: pass with changes, 8 findings)
commits: 0ee0beb (predictions and script, before the run); 00f58d6 (run results); review.md committed by the head after
  00f58d6 (its hash was not known when this revision was written); this revision applies F1-F8, uncommitted when written
  [status correction 2026-10-29, tracker #104: review.md and this revision are committed at 49ae2a0; the recheck at c765b53; both on main.]
committed before the run: 0ee0beb (predictions.md sha256 9fa75ad2..., rule_floor.py blob 88d9c1a9..., plan.json, brief.md); predictions.md now hashes to 254f52fe... after the post-run count correction (F4), so `rule_floor.py check` no longer prints 9fa75ad2..., which belongs to the 0ee0beb version
run: 2026-10-27 14:46:49 to 15:11:38 -0500, HEAD 0ee0beb, /usr/bin/python3 3.9.6, 5 workers; outcome COMPLETE, no cuts
pins (printed and checked at start, run-output.txt): flow.py e95d53385ea6, polar.py d218bc27c520, regions.py 6fff659ebe70,
  worlds/flow_world.py f2e499c779e5, cells.py d38ca69ad3b9, geometry.py bfa15e79a747, lik.py c94086e7cf8a, _load.py c7c55fb3b956;
  sector cache git hash-object 5ec09901ab5199ccddd8946c2c515a40c839dfb9 (as required)
```

## 1. In plain words

*Revised after starscream's review (review.md, pass with changes). Changes are marked with the finding number [F1]-[F8].*

**The question.** In #29, a cell was observed through blur, and the timing of its move was used to tell the tent, the sector and the sweep apart. Taking more independent looks at the same starting place stopped helping. At blur 0.03 (three hundredths of the cone's height), one look picked the wrong drawing about 32% of the time, and a hundred looks still did about 14% of the time. The head's guess was that this floor comes from the rule, not from what the blurred positions can tell us.

**What the rule does wrong.** The protocol's rule takes the blurred starting place as if it were exact. From there it predicts where the cell should be a quarter of a time unit later under each drawing, and picks the drawing whose prediction lies nearest the blurred end place.

- Where the three drawings' predictions nearly coincide (low cells close to the cone's surface), that rule has a fixed lean. It prefers the drawing whose motion squeezes nearby starting places together most. That drawing is usually the sweep.
- Each look brings its own blurred start, so the lean is paid again at every look, and adding looks does not remove it.
- Measured: at the lowest start near the surface, with a hundred looks at blur 0.03, the rule picked the sweep in all twelve groups of looks, whatever the true drawing was.

**The rule that allows for the start's own blur has the same problem.** The brief proposed a better-founded rule: it allows for the blur of the start, one look at a time. Within each single look it is the right correction. But summed over looks at the same start, it treats every look as coming from a new, unknown start, so it leans toward the squeezing drawing by a fixed amount each time, just as the first rule does.
- Measured: with a hundred looks its error equals the first rule's (13.2% against 13.2% at blur 0.03).
- The Monte-Carlo version of that look-by-look rule behaves the same way (39.6% against 39.6% at blur 0.03 on the four starts of the Monte-Carlo check).
- [F2] This is what the expected-score arithmetic says. The look-by-look lean grows with the number of looks, just as the evidence does, so it never washes out. It was written down before the run (predictions.md §0), and the run confirms it and measures its size; it is not a discovery of the run.

**Pooling the starts lowers the floor clearly at larger blur, less clearly at 0.03 [F2].** The fix is to use the fact that the looks share one start: average the blurred starts first, then predict once. With a hundred looks:

| blur | rule that pools the start | first rule |
|---:|---:|---:|
| 0.1 | 16-17% | 34-35% |
| 0.05 | about 9% | about 17% |
| 0.03 | 8-9% | 13% |

- **Blur 0.03 is the weak case [F2].** The pooled error went 9.9% → 7.0% → 8.8% between 32, 64 and 100 looks. It flattened instead of falling as predicted, and the prediction about its shape failed.
- **Where the remaining error goes.**
  - At blur 0.03 the wrong answers at the hard low starts spread over the three drawings rather than all going to the sweep.
  - At blur 0.1 the two lowest starts still lean one way, toward the sweep, even with pooling: 10 or 11 of 12 decisions, and the same for the pooled Monte-Carlo rule.
- That the pooled error keeps falling beyond a hundred looks is what the planning model expects. This run did not measure it.
- **Head to head (counted after the run, post-hoc) [F6].** Where the two rules disagree, the pooling rule wins far more often. Counting groups of looks that share the same blur (the honest unit [F3]):

| blur | looks | pooling rule better | first rule better | p |
|---:|---:|---:|---:|---:|
| 0.1 | 100 | 33 | 0 | |
| 0.05 | 100 | 15 | 1 | |
| 0.03 | 64 | 17 | 3 | 0.003 |
| 0.03 | 100 | 10 to 11 | 3 | 0.06-0.09 |

**Pooling over many different cells (stands) works with the protocol's rule, under two conditions [F1].** Use different cells, one look each, from the default range of starting places, and add up their evidence. At blur 0.03:

| stands | error |
|---:|---:|
| one | 20% |
| three | 5% |
| ten | 0.1% |
| thirty or a hundred | none in 900 trials |

At blur 0.1, a hundred stands bring the error to 0.7%. The reviewer reweighted the whole grid of starts, including landed cells and cells on the floor: ten stands then gave 0.8%, and thirty or more gave none. This works because most starting places carry plenty of information, which outweighs the lean of the hard ones. It is not because the leans cancel; at the hard starts they all point to the sweep. Two conditions:

1. **The blur must be independent from stand to stand.** A bias the reader shares across stands is not covered, for example a systematic offset or rounding to a grid. Rounding is a fixed function of position, so it does not even give independent repeat looks at one place, which the looks-at-one-start results assume.
2. **The stands must not sit mostly low near the surface.** If all stands are at the lowest height, or at the four low starts near the surface, the protocol's rule and the look-by-look linearised rule grow surer of "sweep" as stands are added, whatever the truth. The reviewer measured an error of 63% at 300 stands, which is also the error of always answering "sweep": a confident wrong answer, not near-guessing (review.md F1).

**What this means, as a statement about the synthetic observer [F1].** Take an observer in this system whose blur is about 0.03 and independent from look to look and from stand to stand. Its situation is not hopeless:
- about ten independent stands from the default range of starts are enough with the protocol's rule;
- many looks at one start help when they are combined by a rule that pools the start, less clearly at 0.03 than at larger blur.

What these results do not show:
- They say nothing about a reader whose error is a shared bias or rounding, such as the present reader (#43); that was not tested.
- They do not cover stands concentrated low near the surface.
- Everything here is a property of the declared synthetic system and of these rules (§6).

[F6] The planning model written before the run predicted the headline numbers within its stated ranges (§3). Seven secondary predictions failed and one held only in part (§4).

## 2. Against the criteria that govern (predictions.md §4; the head's ruling at 0ee0beb)

| criterion | refuted if | measured | refuted? |
|---|---|---|---|
| Refutation 1 (design A, blur 0.03) | a pooled-start rule's k = 100 error ≥ 12% with a 95% interval overlapping plug-in's, **or** it does not fall from k = 32 to k = 100 | pplug 8.8% [5.4, 13.2], plin 7.9% [4.7, 12.2] (plug 13.2% [9.1, 18.2]); k = 32 → 100: pplug 9.9 → 8.8, plin 9.9 → 7.9 | **no** |
| Refutation 2 (MC subset, blur 0.03) | the joint MC's k = 100 error ≥ plug-in's, with one-sided decisions at starts 0 and 5 (≥ 10 of 12 the same drawing whatever the truth) | mcj 20.8% [10.5, 35.0] against plug 39.6% [25.8, 54.7]; mcj splits start 0 [[1,2,1],[1,3,0],[3,0,1]] and start 5 [[3,1,0],[0,4,0],[1,0,3]] (posthoc §2), not one-sided | **no** |
| Design-B check | plug-in at blur 0.03, N = 100 errs ≥ 5% | 0 of 900 [0, 0.4%] | **no** |

The hypothesis is not refuted on the criteria fixed before the run. Two cautions:

- At blur 0.03, the fall from k = 32 to k = 100 is small (pplug 9.9 → 8.8) and lies within the noise. The k = 64 value (7.0%) is lower than k = 100's.
- At blur 0.03 the pooled rules' k = 100 interval overlaps plug-in's. The criterion's first clause needs both conditions, so it is not met.

The separation at blur 0.03 rests on the post-hoc paired test. [F3] The three truths of a look share the same noise, so the first version of that test (which counted them as independent) was anti-conservative. Counted by (start, group) clusters (§5, posthoc §4), it gives p = 0.029 at k = 32, 0.003 at k = 64 and 0.06-0.09 at k = 100, all in the same direction. At blur 0.05 and 0.1 the separation is large and clear (cluster p ≤ 0.001 at k = 100). [F2] So refutation 1 is passed at blur 0.03 by a fall of 1.1 points between k = 32 and k = 100, which is within the noise. The run confirms the analytic expectation clearly at 0.05 and 0.1 and only weakly at 0.03.

## 3. Tables: predicted (planning model, predictions.md) beside measured

Notation from here on: σ = blur, k = looks at one start, N = stands.

**Rules:**
- *Brief's rules:* `plug` (the protocol's plug-in, #29's clock arm), `lin` (linearised errors-in-variables), `mc` (per-look Monte-Carlo marginal), each summed over the k looks.
- *Additions* (ruled kept by the head at 0ee0beb, marked as additions): `pplug`, `plin`, `mcj`. They are the pooled-start versions of plug, lin and mc, identical to them at k = 1.

Intervals are exact Clopper–Pearson 95%. [F3] They treat the three truths of a look as independent decisions. They are not independent: the noise key has no truth in it, so the three truths share the same blur on both records. The intervals are therefore too narrow. Cluster-bootstrap intervals for k = 32, 64 and 100, with the (start, group) cluster as the unit, are in posthoc-output.txt §4. For example, plug at blur 0.03, k = 100: 13.2% [7.9, 18.9] by clusters, against [9.1, 18.2] by Clopper–Pearson.

### 3.1 Design A, looks at one start: the brief's rules

Pooled over #29's 19 informative grid starts, which were read from `records/runs/20261025-ident-test-v4/report.json`, `k_look[*].per_start[g].informative`, and checked at run time: starts 0, 1, 2, 5, 6, 7, 8, 9, 11, 12, 13, 14, 16, 17, 18, 19, 22, 23 and 24. There were 400 draws per (start, truth, σ), giving 22,800 decisions at k = 1 [F4: corrected from 1,140] and 228 at k = 100 (76 clusters of three [F3]).

| σ | rule | k=1 | 2 | 4 | 8 | 16 | 32 | 64 | 100 |
|---:|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 0.01 | plug | 15.2 | 12.1 | 9.8 | 7.7 | 6.2 | 5.4 | 6.1 | 4.8 [2.4, 8.5] |
| 0.01 | lin | 15.1 | 12.0 | 9.6 | 7.8 | 6.4 | 5.3 | 5.3 | 3.9 [1.8, 7.4] |
| 0.03 | plug | 31.7 | 26.4 | 21.4 | 17.7 | 14.2 | 13.3 | 12.3 | 13.2 [9.1, 18.2] |
| 0.03 | lin | 31.6 | 26.0 | 21.1 | 17.3 | 15.0 | 13.3 | 12.3 | 13.2 [9.1, 18.2] |
| 0.05 | plug | 40.5 | 35.4 | 30.1 | 25.9 | 22.0 | 19.7 | 17.8 | 17.5 [12.8, 23.1] |
| 0.05 | lin | 40.5 | 35.1 | 29.9 | 25.6 | 22.3 | 19.2 | 16.7 | 16.7 [12.1, 22.2] |
| 0.1 | plug | 51.8 | 47.4 | 42.2 | 37.7 | 35.1 | 33.0 | 33.6 | 35.1 [28.9, 41.7] |
| 0.1 | lin | 51.4 | 47.1 | 42.4 | 38.2 | 35.2 | 33.0 | 33.9 | 33.8 [27.7, 40.3] |

### 3.2 Design A: the additions (pooled-start rules)

The k = 1 column equals plug and lin above.

| σ | rule | k=2 | 4 | 8 | 16 | 32 | 64 | 100 |
|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 0.01 | pplug | 11.9 | 9.8 | 7.1 | 5.1 | 4.2 | 2.0 | 2.6 [1.0, 5.6] |
| 0.01 | plin | 12.0 | 9.7 | 7.1 | 5.3 | 4.4 | 2.0 | 2.6 [1.0, 5.6] |
| 0.03 | pplug | 26.1 | 20.7 | 16.9 | 12.7 | 9.9 | 7.0 | 8.8 [5.4, 13.2] |
| 0.03 | plin | 25.9 | 20.8 | 15.8 | 12.8 | 9.9 | 6.7 | 7.9 [4.7, 12.2] |
| 0.05 | pplug | 34.9 | 29.4 | 23.5 | 19.0 | 13.2 | 10.5 | 9.2 [5.8, 13.7] |
| 0.05 | plin | 34.7 | 29.3 | 23.8 | 18.2 | 13.9 | 11.1 | 9.2 [5.8, 13.7] |
| 0.1 | pplug | 46.9 | 40.6 | 34.8 | 29.3 | 25.0 | 18.7 | 16.2 [11.7, 21.7] |
| 0.1 | plin | 46.3 | 40.9 | 34.6 | 29.4 | 25.4 | 18.7 | 16.7 [12.1, 22.2] |

### 3.3 Design A: planning model, predictions and measurements at k = 1 and k = 100

#29's measured plug-in values are on its own keys with 800 draws. The "predicted" column is the range in predictions.md §1.

| σ | rule | model k=1 / k=100 | predicted k=100 | measured k=1 / k=100 | #29 plug k=1 / k=100 |
|---:|---|---:|---:|---:|---:|
| 0.01 | plug | 15.4 / 4.1 | 4 (2-7) | 15.2 / 4.8 | 15.4 / 4.6 |
| 0.01 | lin | 15.3 / 3.8 | 4 (2-7) | 15.1 / 3.9 | |
| 0.01 | pplug / plin | — / 1.8, 1.8 | 2 (0-4) | — / 2.6, 2.6 | |
| 0.03 | plug | 31.6 / 12.8 | 14 (11-18) | 31.7 / 13.2 | 31.6 / 14.5 |
| 0.03 | lin | 31.3 / 12.7 | 13 (10-18) | 31.6 / 13.2 | |
| 0.03 | pplug / plin | — / 6.8, 7.3 | 8 (5-12) | — / 8.8, 7.9 | |
| 0.05 | plug | 40.5 / 18.5 | 19 (15-23) | 40.5 / 17.5 | 40.8 / 18.9 |
| 0.05 | lin | 40.3 / 17.8 | 18 (14-23) | 40.5 / 16.7 | |
| 0.05 | pplug / plin | — / 8.8, 9.4 | 10 (7-15) | — / 9.2, 9.2 | |
| 0.1 | plug | 51.9 / 34.0 | 33 (29-38) | 51.8 / 35.1 | 51.7 / 33.1 |
| 0.1 | lin | 51.5 / 33.1 | 33 (28-38) | 51.4 / 33.8 | |
| 0.1 | pplug / plin | — / 14.6, 15.0 | 16 (11-21) | — / 16.2, 16.7 | |

**Where the error sits: errors out of 12 decisions at k = 100, starts with any error.**

| σ | plug | lin | pplug | plin |
|---:|---|---|---|---|
| 0.03 | 0: 8, 1: 6, 2: 5, 5: 8, 9: 3 | same as plug | 0: 7, 1: 7, 2: 3, 5: 2, 9: 1 | 0: 7, 1: 7, 2: 1, 5: 2, 9: 1 |
| 0.1 | 0: 8, 1: 8, 2: 8, 5: 8, 6: 7, 7: 5, 8: 5, 9: 4, 11: 8, 12: 4, 13: 2, 14: 2, 16: 8, 18: 1, 23: 2 | similar | 0: 6, 1: 7, 2: 5, 5: 6, 6: 4, 7: 3, 8: 2, 9: 1, 12: 2, 13: 1 | similar to pplug |

**Pooled confusion at blur 0.03, k = 100** (rows: true tent / sector / sweep; columns: decided):

| rule | true tent | true sector | true sweep |
|---|---|---|---|
| plug | 65 / 0 / 11 | 5 / 57 / 14 | 0 / 0 / 76 |
| pplug | 69 / 6 / 1 | 2 / 73 / 1 | 4 / 6 / 66 |

Under plug, every pulled error goes to the sweep. Under the pooled rule the errors spread.

### 3.4 Design A, Monte-Carlo subset

The subset is grid starts 0, 5, 9 and 12 (chosen before the run; predictions.md §2), with M = 200 samples and common random numbers. There are 4,800 decisions at k = 1 [F4: corrected from 1,200] and 48 at k = 100 (16 clusters of three [F3]).

| σ | rule | k=1 | 8 | 32 | 64 | 100 | predicted k=100 |
|---:|---|---:|---:|---:|---:|---:|---|
| 0.03 | mc (brief) | 46.5 [45.1, 47.9] | 38.7 | 33.3 | 36.1 | 39.6 [25.8, 54.7] | 35-42 |
| 0.03 | mcj (addition) | = mc | 35.7 | 27.8 | 15.3 | 20.8 [10.5, 35.0] | 15-25 |
| 0.03 | plug / lin | 46.9 / 47.1 | 39.0 / 39.0 | 36.1 / 36.8 | 33.3 / 36.1 | 39.6 / 39.6 | |
| 0.03 | pplug / plin | | 37.7 / 35.3 | 27.8 / 27.8 | 16.7 / 15.3 | 20.8 / 20.8 | within mcj's interval |
| 0.1 | mc (brief) | 58.9 [57.4, 60.3] | 52.3 | 47.2 | 48.6 | 47.9 [33.3, 62.8] | 45-50 |
| 0.1 | mcj (addition) | = mc | 49.3 | 41.0 | 37.5 | 37.5 [24.0, 52.6] | 25-35 |
| 0.1 | plug / lin | 59.6 / 59.5 | 52.2 / 53.2 | 47.2 / 47.2 | 48.6 / 48.6 | 50.0 / 47.9 | |
| 0.1 | pplug / plin | | 49.5 / 49.8 | 41.0 / 42.4 | 34.7 / 37.5 | 31.2 / 37.5 | within mcj's interval |

**k = 1 agreement** of mc's decisions: with lin 89.5% (σ 0.03) and 79.6% (0.1); with plug 82.8% and 71.8%.

**Effective sample size.**

| | true hypothesis only, 5th percentile (post-hoc) | true hypothesis only, median | all nine truth–hypothesis pairs, 5th percentile |
|---|---:|---:|---:|
| per-look | 16.8 | 79.5 | 3.7 (σ 0.03); 15.4 (σ 0.1) |
| joint | 16.6 | 78.8 | 1.3 (σ 0.03); 7.4 (σ 0.1) |

### 3.5 Design B, pooling over stands

**Setup.**
- Stands: seeds 4,900,000 + i, i < 30,000, drawn with the package's own start sampler (PROTOCOL §3.1's default distribution).
- 300 trials per truth, so 900 decisions per cell.
- Trial t at N uses stands tN .. tN + N − 1. Within a cell, trials use disjoint stands; cells with different N share stands.
- 29,863 of 30,000 stands have an informative first window.

Predicted values are in brackets; measured intervals are 95%.

| σ | rule | N=1 | N=3 | N=10 | N=30 | N=100 |
|---:|---|---:|---:|---:|---:|---:|
| 0.01 | plug | 2.1 (2) | 0.0 | 0.0 | 0.0 | 0.0 [0, 0.4] (0) |
| 0.01 | lin | 2.0 | 0.0 | 0.0 | 0.0 | 0.0 |
| 0.03 | plug | 20.4 [17.9, 23.2] (20) | 5.2 (3-7) | 0.1 (≤ 1) | 0.0 | 0.0 [0, 0.4] (0) |
| 0.03 | lin | 21.3 | 5.4 | 0.0 | 0.0 | 0.0 |
| 0.05 | plug | 32.8 (31) | 15.4 | 3.1 (2-5) | 0.4 | 0.0 (≤ 1) |
| 0.05 | lin | 32.3 | 14.8 | 3.1 | 0.4 | 0.0 |
| 0.1 | plug | 48.1 (47) | 32.3 | 17.9 (15-21) | 8.4 (4-10) | 0.7 [0.2, 1.4] (≤ 3) |
| 0.1 | lin | 46.4 | 33.6 | 17.7 | 8.1 | 1.0 [0.5, 1.9] |

For comparison, the planning model gave for plug: σ 0.03 20.0, 4.7, 0.2, 0, 0; σ 0.1 47.3, 33.7, 18.4, 7.0, 0.7.

**Which truth is missed.** The errors that remain at large N are the tent's (plug, σ 0.1, N = 30: tent 57, sector 19, sweep 0 of 300 each).

## 4. Predictions that failed (predictions.md, all others held)

[F4] predictions.md's two decision counts at k = 1 (1,140 and 1,200) were wrong; the correct counts are 22,800 and 4,800. They are corrected there, marked as a post-run correction of a count. No prediction changed; the pre-run text is at 0ee0beb. The k = 1 intervals in predictions.md were sized on the wrong count, so they are wider than the data warrant. Every k = 1 value fell inside them anyway.

- **Pooled rules' shape.** Predicted: the k = 100 error is at most two-thirds of the k = 32 error at blur 0.03, 0.05 and 0.1.
  - Failed at 0.03 (pplug 0.89, plin 0.80) and for pplug at 0.05 (0.70).
  - Held at 0.1 (0.65, 0.66) and for plin at 0.05 (0.66).
- **k = 1 agreement of plug and lin ≥ 95% at every blur.** Measured 97.5%, 92.1%, 88.2% and 81.0%; it held only at 0.01. Part of the disagreement is exact ties: noisy starts projected onto the cone, where both rules tie. Those ties were broken with independent random draws, because the tie key contains the rule's name; they are 5.6% of draws at 0.1. That part accounts for at most about 5 of the 19 points at 0.1. The rest is genuine.
- **mc agrees with lin at k = 1 in ≥ 90% (σ 0.03) and ≥ 85% (0.1).** Measured 89.5% and 79.6%.
- **mcj at blur 0.1, k = 100 within 25-35%.** Measured 37.5% [24.0, 52.6].
- **Joint MC effective sample size ≥ 20 in 95% of groups.** Measured fifth percentiles are 1.3 (σ 0.03) and 7.4 (0.1) over all pairs, and 16.6 for the true hypothesis alone. About 7% of true-hypothesis estimates rest on fewer than 20 effective samples. Those log marginals are noisier than intended, and the MC subset's numbers should be read with that in mind.
- **Pooled rules err 25-55% at starts 0, 1 and 5 (blur 0.03, k = 100).** Measured 58%, 58% and 17%. The spread of decisions there was predicted and held (§3.3).
- **"Every stand's first window is informative."** 137 of 30,000 were not (0.46%).
- **Partly held: plug and lin's one-sided "sweep" floor at starts 0, 1 and 5 at blur 0.03.**
  - Start 0: all 12 decisions were sweep.
  - Start 1: true tent and sector half to the sweep.
  - Start 5: true tent → sweep, but true sector → tent (posthoc §2).

## 5. Post-hoc (written after the run; `posthoc.py`, `posthoc-output.txt`; nothing here was predicted)

**Paired comparison, plug against a pooled rule on the same groups, counting the three truths as independent [F3: anti-conservative, kept as first reported].** b = decisions only plug got right; c = decisions only the pooled rule got right; p from an exact sign test.

| σ | k = 32 | k = 64 | k = 100 |
|---:|---|---|---|
| 0.01 | pplug b 9, c 17, p 0.17 | pplug b 1, c 15, p 0.0005 | pplug b 4, c 9, p 0.27 |
| 0.03 | pplug b 30, c 53, p 0.015; plin b 28, c 51, p 0.013 | pplug b 14, c 32, p 0.011; plin b 14, c 33, p 0.008 | pplug b 12, c 22, p 0.12; plin b 11, c 23, p 0.058 |
| 0.05 | pplug b 31, c 76, p 1.6e-5 | pplug b 13, c 38, p 6e-4 | pplug b 10, c 29, p 0.003; plin b 8, c 27, p 0.002 |
| 0.1 | pplug b 43, c 98, p 4e-6 | pplug b 16, c 67, p 1e-8 | pplug b 5, c 48, p 7e-10; plin b 3, c 45, p 1e-10 |

- lin against plug: b and c are both at most 7 at k = 64 and k = 100, at every blur. The two rules decide alike there.
- These p-values are not independent across k: the same draws are regrouped.

**[F3] The same comparison with the (start, group) cluster as the unit** (posthoc.py §4, added after the review). For each cluster, d = plug's errors minus the other rule's errors over the three truths. Columns: clusters where plug did better / where the other rule did better, the exact sign-test p on those clusters, and the error difference in points with a cluster-bootstrap 95% interval (2,000 resamples).

| σ | k | pplug | plin |
|---:|---:|---|---|
| 0.01 | 64 | 1 / 12, p 0.003, 4.1 [1.8, 6.7] | 1 / 11, p 0.006, 4.1 [1.5, 6.7] |
| 0.01 | 100 | 2 / 7, p 0.18, 2.2 [−0.9, 5.3] | same |
| 0.03 | 32 | 11 / 25, p 0.029, 3.4 [1.3, 5.6] | 10 / 24, p 0.024, 3.4 [1.3, 5.6] |
| 0.03 | 64 | 3 / 17, p 0.003, 5.3 [1.5, 9.1] | 3 / 17, p 0.003, 5.6 [1.8, 9.4] |
| 0.03 | 100 | 3 / 10, p 0.09, 4.4 [0.9, 8.3] | 3 / 11, p 0.057, 5.3 [1.3, 9.6] |
| 0.05 | 100 | 1 / 15, p 5e-4, 8.3 [3.9, 13.2] | 1 / 14, p 0.001, 8.3 [3.9, 13.2] |
| 0.1 | 64 | 4 / 43, p 3e-9, 14.9 [10.2, 19.6] | 4 / 42, p 5e-9, 14.9 [10.2, 19.6] |
| 0.1 | 100 | 0 / 33, p 2e-10, 18.9 [13.6, 24.1] | 0 / 31, p 9e-10, 18.4 [13.2, 24.1] |

These agree with the reviewer's review-probe-cluster.py in direction and size: p 0.029 at 32 looks, 0.003 at 64, 0.06-0.09 at 100 at blur 0.03. Design B has the same shared-noise structure (stand keys carry no truth). Its error counts are near zero at large N, so the effect matters little there; it is not re-analysed.

Decision splits at the hard starts, for every blur and rule, are in `posthoc-output.txt` §2. [F2] At blur 0.1 the pooled rules stay one-sided at the two lowest starts: pplug at start 1 decides sweep in 10 of 12; plin at start 0 in 11 of 12; the joint Monte-Carlo rule at start 0 in 11 of 12.

## 6. What this establishes and what it does not

**Establishes, within the declared synthetic system:**
- With many looks at one start, the plug-in rule's plateau is largely a one-sided lean of the rule, toward the more contracting flow, usually the sweep. [F2] This confirms what the expected-score algebra says (written before the run, predictions.md §0). The run measures how large the effect is at up to 100 looks; it does not discover it.
- A rule that pools the start across looks lowers the 100-look error clearly at blur 0.05 and 0.1, and modestly at 0.03 (§2, §5). [F2] At 0.03 the pooled error flattens between 32 and 100 looks (9.9 → 7.0 → 8.8). Pooling removes the one-sidedness at 0.03, but not at 0.1 at the lowest starts. That the error keeps falling beyond 100 looks is the model's expectation, not measured.
- The brief's linearised rule and its Monte-Carlo version, summed look by look, do not remove the lean. At k = 100, lin differs from plug-in by at most 1.3 points; mc differs by at most 2.1 points on its subset (47.9 against 50.0 at blur 0.1) [F5].
- Pooling one look each from many independent stands removes the error even with the plug-in rule, for the default start mix: at blur 0.03, ten stands give 0.1%, and a hundred give 0 of 900. The reviewer's reweighting of the whole G grid gives 0.8% at ten stands and 0 at thirty or more. [F1] This needs blur independent from stand to stand. It needs a start mix whose average signal beats its average lean. For stands at the lowest height, or at the four low starts near the surface, the plug-in and linearised rules grow surer of "sweep" as stands are added, whatever the truth (reviewer: 63% error at 300 stands at the lowest height).
- The planning model, a linear-Gaussian model fed only noise-free quantities, predicted the pooled numbers within its stated ranges throughout design A and design B. Its misses are listed in §4.

**Does not establish:**
- **Scope.** This is synthetic simulation only. W-030's recorded scope (`theory/APPROVALS.jsonl`), word for word:

  > Answers the question put in plain words: "Do we adopt 'each cell moves to shrink its drawn region fastest' as our own declared rule for test worlds?" after the lead's recommendation (yes, as a test rule and nothing more). Adopts the law ONLY as a declared synthetic law for driving test worlds and experiments: it is labelled ours and is not a claim about real systems; it says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law); the speed law (gradient, or gradient scaled by departure) and whether activation enters at all stay explicit declared choices, activation off unless Will says otherwise (standing fact: activation's relation to shape unspecified). The drawing rule stays unselected (D6, #8); the tent is the default selection for testing only (Will: 'tent as well', then 'Idk'). Next step on this ruling: a frozen protocol for the synthetic test with pass/fail fixed before any run.

- **The bar.** Will's bar, W-032 ("positions known to a hundredth of the cone's height; three hundredths only with five looks in a row", Will: "Ok"), is his ruling and is not changed by this. Whether any of these rules should count toward that bar is for Will.
- **Real text.** No claim about real text, the present reader (#43) or real systems. [F1] A reader whose error is a shared bias or rounding (a fixed function of position) breaks both the independent repeat looks of design A and the independent stands of design B. That case was not tested, and none of these results transfers to it.
- **Which drawing is right.** Not addressed.
- **The protocol and #29.** The linearised rule, the Monte-Carlo rules and the three pooled-start rules are not the protocol's rule. Nothing in #29's record or PROTOCOL.md changes.
- **Other choices.** One window per look, Δt = 0.25, speed law `gradient`, and isotropic Gaussian blur of known size. Other speed laws, unknown blur and neighbouring cells were not tested.
- **Pooling and the flat prior.** The pooled-start rules assume the looks come from one fixed start and use a flat prior on that start. Design B's per-stand rules assume independent starts. Each is right only for its own design.

## 7. Not run, or not verified

- **The MC subset is small.** At k = 100 it has 48 decisions per (rule, blur), so its intervals span about ±14 points. The joint MC's effective sample size is low in about 7% of true-hypothesis estimates (§4).
- **Design A at k = 100 has 228 decisions, in 76 clusters of three that share noise [F3].** At blur 0.03 the pooled rules' advantage at k = 100 alone is not significant (cluster p 0.06-0.09). It rests on k = 32 (p 0.03) and k = 64 (p 0.003) and on the larger blurs.
- **Review.** starscream reviewed the run: pass with changes, 8 findings (review.md), all applied here. The reviewer did not rerun the MC, mcj or pooled arms, or design A at blur 0.01, 0.05 or 0.1 (review.md, "What I did not check").
- **The stand result outside the default mix [F1].** It rests on the reviewer's reweighting from design A's per-draw scores (review-probe-adv_B.py, with replacement across trials). That is an estimate of the trend, not a design-B run on those mixes.
- **Uncommitted evidence.** `work/scores.json.gz` (37 MB: per-draw scores and noise-free stand records) is in the run folder but should not be committed unless the head says so. posthoc.py reads it.
- *Status correction (2026-10-29, tracker #104):* `work/scores.json.gz` (38,251,269 bytes) is committed, added at c765b53, and is on main.
- **Output capture.** The run was started as `/usr/bin/time -l /usr/bin/python3 rule_floor.py run > run-output.txt 2> time-output.txt` rather than `| tee run-output.txt`. Stdout is the same; stderr, `/usr/bin/time`'s accounting and the exit status (0) are in time-output.txt. No traceback occurred.

## 8. Runtime accounting

| item | wall | CPU |
|---|---:|---:|
| whole run process, startup included (`/usr/bin/time`) | **1,489.6 s (24.8 min)** of the 90-minute cap (28%) | user 6,123.8 s + sys 32.5 s = **6,156 s (1.71 core-hours)** |
| startup to first pool task (imports, pins, truths, V1) | 5.8 s | in parent's 15 s |
| A plug/lin | 31.6 s | 155 s |
| A pooled (pplug, plin) | 32.8 s | 151 s |
| MC per-look | 142.4 s | 568 s |
| MC joint | 227.1 s | 697 s |
| B generation (90,000 package worlds) | 911.0 s | 3,989 s |
| B scoring | 118.2 s | 568 s |
| tables and writing results.json and scores | 20.6 s | in parent's 15 s |

**Other compute.**
- *Not counted in the run:* the planning model (4 runs of 20-35 s each, one core), the wiring test (4 s), two timing scripts (about 1 min each) and posthoc.py (under 1 min; about 1 min with the cluster section).
- *Pre-run scripts [F7].* The two timing scripts and the wiring test's results are now recorded in `dev/` (dev/NOTES.txt says what each computed and on which keys, with their printed output transcribed). `dev_timing.py` used noise-free quantities only. `timing_rf.py` used the key prefix "timing49" and printed only CPU times. Its stand generation used the run's own stand seeds 4,900,000-4,900,149, noise-free only, with no blur on the run's keys. The wiring test used "smoke49". No blurred record on the run's "rf49" keys was scored before the run.
- *Load:* the machine was shared, with load averages around 8 during the run.
- *Memory [F8].* `/usr/bin/time -l` reports the parent process's peak resident size (about 484 MB, peak footprint 490 MB). The five forked workers' memory was not measured, and no memory claim is made.
- *Cuts:* none.
- *Measured checks:*
  - V1: the generating path equals #29's v5 records bit for bit (57 of 57 G worlds, 30 of 30 D worlds).
  - V2: plug-in predictions equal `lik.predict_end` bit for bit on 304 checked draws.
  - Calls outside the sector cache: 0.
  - Noisy starts projected onto the cone: design A, 636 of 30,400 draw-starts; design B, 0, 30, 81 and 310 of 30,000 at the four blurs.

## 9. Reproduce

```bash
cd records/runs/20261027-rule-floor
/usr/bin/python3 rule_floor.py check      # pins, cache hash, HEAD, predictions.md sha256
/usr/bin/python3 rule_floor.py plan       # planning model -> plan.json (deterministic; identical on rerun, checked)
/usr/bin/python3 rule_floor.py run        # results.json, work/scores.json.gz (deterministic keys "rf49-...")
/usr/bin/python3 posthoc.py               # post-hoc tables from work/scores.json.gz
```

The run needs the uncommitted sector cache `records/runs/20261027-ident-test-v5/work/sector_cache.json` (hash-object 5ec09901...). The script stops if it is missing or different.

**Files.**
- Before the run: brief.md, predictions.md, rule_floor.py, plan.json, plan-output.txt.
- From the run: run-output.txt, time-output.txt, start-time.txt, results.json.
- After the run: posthoc.py, posthoc-output.txt, RESULTS.md.
- After the review: review.md (starscream); posthoc.py §4 and posthoc-output.txt §4 (cluster level, F3); dev/ (pre-run scripts and wiring-test results, F7); predictions.md count correction (F4).
- Uncommitted: work/scores.json.gz.
- *Status correction (2026-10-29, tracker #104):* work/scores.json.gz is committed (added at c765b53, on main).
