# Results: how much blur the drawing survives, read off a lone cell's motion (tracker #29, protocol v4)

```text
owner: ratchet          reviewer: starscream (review.md)          tracker: #29
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md version 4 (main 20830bb)
driver: run_ident.py + ident_report.py at 1573b53 (= the v3 attempt's, with lik.py's v4 pin and the
  reduced wall cap; starscream changed-lines check: pass, driver-review.md)
started 2026-10-25T15:28:33-0500; ended 15:54:23 (run.log)
earlier attempt: records/runs/20261025-ident-test/ (protocol v3, STOPPED at F1 after 157 s; kept as is)
```

## Outcome and the answer in one paragraph

**COMPLETE** (PROTOCOL §8.5): V1, F1, F2, F3 and S1 passed and every block finished. All 1,956 jobs ended DONE.

Within our declared synthetic system (the W-030 law, speed law `gradient`, this start distribution, this blur model, PROTOCOL §1), the stated rule tells the tent, the sector and the sweep apart from one lone cell's motion as follows, on the default starts (D):

| blur | timed look, one window | timed look, five windows | untimed (route), one window | untimed (route), five windows |
|---:|---:|---:|---:|---:|
| 0.001 | 0.000% | 0.000% | 0.74% | 0.58% |
| 0.003 | 0.04% | 0.04% | 3.9% | 2.5% |
| 0.01 | 1.9% | 0.42% | 19.7% | 9.9% |
| 0.03 | 19.8% | 5.6% | 46.0% | 31.1% |
| 0.05 | 31.9% | 14.9% | 53.5% | 43.8% |
| 0.1 | 48.0% | 34.7% | 60.0% | 55.7% |

Chance is 66.7%. No blur was singled out when this was written: Will had not said which he would accept (§11). *Later ruling (2026-10-26, W-032, `theory/APPROVALS.jsonl`):* on the head's recommendation Will accepted ("Ok") the bar "positions known to a hundredth of the cone's height; three hundredths only with five looks in a row". That picks the 0.01 row (1.9%; 0.42% with five windows) as the bar a real-motion test must meet, and the 0.03 row only at five windows (5.6%). The table itself is unchanged.

What this is not:
- It is a property of this rule, which is a plug-in approximation and so an upper estimate of what the data allow (§1, §5.5).
- It is not evidence about real systems or about which drawing is right.
- Nothing is adopted.

## Checks

| check | result |
|---|---|
| pins, interpreter, `obelisk.flow` resolution, gate | OK (run.log: package regions 6fff659ebe70, flow 694ee7f4f492, polar 18dc8c661cb8; lik.py c94086e7cf8a, build_cache.py 9f6ead3aa121, _load.py c7c55fb3b956; gate rows as brief.md) |
| V1(a) | 200/200 grid nodes bit-identical |
| V1(b) | tent 6.3e-12, sweep 6.6e-12 (bound 1e-9); sector 1.8e-5 (bound 1e-4) |
| V1(c), V1(d) | 1.8e-5 (300 noisy sector starts), 1.5e-5 (675 landing forecasts); bound 1e-4 |
| **F1** | **PASS**: 10,800 bounds, 0 exceeded; 0 errors in 8,088 separated checks. The v3 attempt's 34 route-arm violations are gone under v4's route rule |
| F2 | PASS in every scoring job: the canary decision identical across the three truths of every draw; record 0 identical |
| F3 | PASS: every payload checked in every job, no assertion |
| **S1** (§7.3) | **no stop**. σ = 0.003: 6 errors in 14,400 (stop at ≥ 26; planning ≈ 7). σ = 0.01: 275 in 14,400 (stop at ≤ 152 or ≥ 819; planning ≈ 374, the review's calibration ≈ 281). 99% intervals: 0.011–0.109% and 1.63–2.22% |

Also:
- Decision-side `bound_exhausted`: 0.
- Calls outside the sector grid's cover: 0.
- Generating-side landing exclusions: 0 under every drawing.
- Decision-side landing forecasts not landed by the horizon: 9, scored at the horizon (§5.5 item 7).
- Ties: none for the clock arm at σ ≤ 0.01; 6, 15 and 120 at σ = 0.03, 0.05 and 0.1 (D, n = 1).

## E1 and E3: errors, confusion matrices, two-way errors

The full tables are in `report.md` and `report.json`, per stratum (D, G), blur (0 and the six), arm (clock, route, clock_dep, route_dep, landing, start_only), n = 1..5, all trials and informative-prefix trials. Each cell gives the count, the rate, an exact 95% interval, ties, the 3 × 3 confusion matrix and the three two-way errors. The key rows follow.

**D, clock arm, n = 1: confusion (true rows × decided tent / sector / sweep) and two-way errors**

| blur | tent → | sector → | sweep → | tent–sector | tent–sweep | sector–sweep |
|---:|---|---|---|---:|---:|---:|
| 0.003 | 4798 / 0 / 2 | 0 / 4800 / 0 | 4 / 0 / 4796 | 0.000% | 0.062% | 0.000% |
| 0.01 | 4654 / 104 / 42 | 99 / 4701 / 0 | 29 / 1 / 4770 | 2.12% | 0.75% | 0.05% |
| 0.03 | 3395 / 1071 / 334 | 939 / 3749 / 112 | 268 / 133 / 4399 | 21.7% | 7.2% | 4.3% |
| 0.1 | 1703 / 1814 / 1283 | 1159 / 2601 / 1040 | 727 / 886 / 3187 | 40.7% | 29.3% | 27.5% |

Every arm, D, n = 1, all trials:

| blur | clock | route | clock_dep (wrong speed law) | route_dep | landing only | start-only canary |
|---:|---:|---:|---:|---:|---:|---:|
| 0 (no blur) | 0.00% | 0.00% | 24.8% | 0.00% | 5.0% | 66.67% |
| 0.001 | 0.00% | 0.74% | 25.2% | 0.74% | 5.6% | 66.67% |
| 0.01 | 1.91% | 19.7% | 25.3% | 19.7% | 14.7% | 66.67% |
| 0.1 | 48.0% | 60.0% | 48.4% | 59.7% | 51.1% | 66.67% |

The canary's accuracy is exactly 1/3 at every blur, as F2 requires.

**G (grid starts), clock arm, n = 1:**
- informative starts: 1.7%, 6.3%, 15.6%, 30.7%, 39.0%, 51.9% at the six blurs;
- all 25 starts: 7.5%, 12.3%, 21.4%, 36.4%, 44.0%, 54.4%.

Where the errors sit (D, σ = 0.01, clock, n = 1): 82 of 200 starts have at least one error. The worst are seeds 22 (28 of 72), 197 (21) and 157 (13). Per start and blur, see `report.json`, `per_start_D_clock_n1`.

## E2: how many looks bring the error under 5%

**n_world** (consecutive windows of one world; smallest n with point error ≤ 5%, and with 95% upper bound ≤ 5%):

| | 0.001 | 0.003 | 0.01 | 0.03 | 0.05 | 0.1 |
|---|---|---|---|---|---|---|
| D clock, all | 1 / 1 | 1 / 1 | 1 / 1 | > 5 | > 5 | > 5 |
| D clock, informative | 1 / 1 | 1 / 1 | 1 / 1 | 3 / 4 | > 5 | > 5 |
| D route, all | 1 / 1 | 1 / 1 | > 5 | > 5 | > 5 | > 5 |
| D route, informative | 1 / 1 | 1 / 1 | 3 / 3 | > 5 | > 5 | > 5 |
| G clock, informative | 1 / 1 | 2 / 2 | 3 / 3 | > 5 | > 5 | > 5 |
| G route, informative | 2 / 2 | 2 / 3 | 4 / 4 | > 5 | > 5 | > 5 |

G over all starts is "> 5" at every blur, because the non-informative grid starts (floor riders and landed cells) carry an error that does not fall with n. Every (stratum, blur, arm) combination is in `report.md`.

**k_look** (G, clock, window 0; independent looks at the same start; pooled over the 19 informative starts):

| blur | k = 1 | 2 | 4 | 8 | 16 | 32 | 64 | 100 | first k ≤ 5% |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---|
| 0.001 | 1.6% | 0.7% | 0.2% | 0.04% | 0 | 0 | 0 | 0 | 1 |
| 0.003 | 6.6% | 4.7% | 3.2% | 2.0% | 1.1% | 0.9% | 0.4% | 0 | 2 |
| 0.01 | 15.4% | 12.3% | 9.7% | 7.8% | 6.0% | 5.3% | 4.8% | 4.6% | 64 |
| 0.03 | 31.6% | 26.1% | 21.1% | 17.3% | 15.1% | 14.6% | 14.2% | 14.5% | > 100 |
| 0.05 | 40.8% | 34.9% | 29.9% | 24.8% | 22.0% | 19.5% | 20.0% | 18.9% | > 100 |
| 0.1 | 51.7% | 47.2% | 42.3% | 37.7% | 34.4% | 33.6% | 33.3% | 33.1% | > 100 |

Per start, at σ = 0.01, 2 of the 19 informative starts do not reach 5% by k = 100, and 2 more first reach it at k = 100 (`report.md`).

## The numbers beside the predictions written before the run (§7)

**§7.1, D, clock, n = 1 (planning union bound):**

| blur | predicted | measured |
|---:|---:|---:|
| 0.001 | 0.000% | 0.000% |
| 0.003 | 0.050% | 0.042% |
| 0.01 | 2.60% | 1.91% |
| 0.03 | 24.1% | 19.8% |
| 0.05 | 42.3% | 31.9% |
| 0.1 | 62.1% | 48.0% |

Pairs at σ = 0.01: predicted 2.69 / 1.09 / 0.12%, measured 2.12 / 0.75 / 0.05%.

**G informative, clock, n = 1:** predicted 2.4, 8.4, 19.1, 37.8, 49.0, 61.5%; measured 1.7, 6.3, 15.6, 30.7, 39.0, 51.9%. Below the bound at every blur.

**k_look:**
- predicted: below 5% from k = 1 at σ = 0.001, k = 4 at 0.003, k = 64 at 0.01, and not by k = 100 above;
- measured: k = 1, **2**, 64, and not by 100.
- At large blur the measured pooled error at k = 100 (14.5%, 18.9%, 33.1%) is **above** the planning figure (8.4%, 12.2%, 19.1%). This is consistent with the plug-in approximation of §5.5 item 1: the planning formula assumes the separation grows like √k, and the rule's sum of plug-in scores need not get that.

**§7.2 recorded expectations, one by one:**

| expectation | held? |
|---|---|
| Error falls with n in every arm | yes for clock, route and route_dep (D σ = 0.01: clock 1.91% → 0.42%). The "more slowly than √n" part is not tested here (review advisory) |
| clock_dep falls with n | over all trials no: it rises (D σ = 0.01: 25.3% → 36.1%). Over informative-prefix trials yes: 25.3, 25.7, 19.1, 15.4, 11.1% for n = 1..5. The rise comes from windows where cells are landed or on the floor |
| The clock-free arm errs more than the clock arm at every σ > 0 | yes |
| The speed-law arm errs more than the clock arm and may be worse than chance in places | it errs more: 24.8% already at zero blur (149 of 600 on the default starts). That is the direct cost of predicting with the wrong speed law, not of blur. No pooled cell is worse than chance (66.7%; the largest is 58.0%). One default start, in one cell (blur 0.05, n = 5), is (review R1, R2) |
| The landing arm is weaker than the clock arm at small σ, and better than the clock-free arm at large σ | yes: 5.6% vs 0.0% at 0.001; 51% vs 60% at 0.1. Its error is already 5.0% (default) and 24% (grid) at zero blur, mostly where all three drawings land at the same place on the floor's rim (review R2) |
| Tent–sector carries most of the error at σ = 0.01; tent–sweep at σ = 0.003 | yes |
| The rule's error is below the planning bound at σ ≥ 0.03 | yes, for one window (D and G) |
| The null control leans toward the sector and the sweep on information-free windows | yes. At σ = 0.01, of the 1,200 landed windows, the route arm decided tent 252 / sector 458 / sweep 490, and the clock arm 341 / 451 / 408 (ties 739 and 604, broken at random). Among the route arm's non-tied decisions the split is 0 / 231 / 230: it never chose the tent (review advisory) |
| In the all-trials rows at n > 1, the tent's error exceeds the sector's by more than the informative rows show | yes, as the null control's lean implies (review advisory: the second half of this expectation held) |
| Route and route_dep decisions agree in ≥ 99% of trials at every σ | **no**. D at n = 1: 99.99, 100, 99.97, 99.03, 97.52 and 91.87% at the six blurs. G at n = 1: 83.8–97.7%. At n = 5 every value is ≥ 96.7%. A conjecture, not tested: the two integrations differ at the step error, and under large blur many routes start near the surface, where the two speed laws' step sequences differ most. A recorded expectation, not a check |

**Informative windows (§3.2).** The driver's definition and `predict.py`'s looser one give the same counts. D: 200, 183, 142, 107 and 70 of 200 starts informative for windows 0–4. G: 19, 11, 7, 5 and 3 of 25.

## Budget (§9.4) and Will's two hours

| | this run | the v3 attempt | total against Will's "at most two hours" |
|---|---:|---:|---:|
| wall | 1,550 s (25.8 min) on the driver's clock, plus about 40 s of report writing after it | 157 s, plus a few seconds | **at least about 1,750 s (29 min) of 7,200 s, about 24%** |
| CPU (whole-process: parent + reaped children, startup included) | 2.05 core-hours (estimate 2.1–2.2) | 0.16 | 2.21 core-hours (reported, not capped) |

- The wall cap was enforced at 7,043 s (2 h less the v3 attempt). Nothing came near it, and no job timed out.
- Longest jobs: scoring 23 s, truth 13 s, look 12 s, all against timeouts of 2–5 minutes.
- "At least": the driver's clock starts after imports and the pin and gate checks, and stops before the report is written (about 40 s here; review R4). The protocol owner's diagnostics and pilots (`diag_f1.py`, `route_check.py`, the v4 pilot of PROTOCOL §12) also used computer time and are not counted here.

## What this establishes and what it does not

- **Established:**
  - With the declared rule and blur model, one window of a lone cell's timed motion tells the three drawings apart with error 0.04% at blur 0.003 and 1.9% at 0.01, on the default starts. That is about the brief's and scope's planning figures, slightly better.
  - Five windows bring σ = 0.01 to 0.4%, and σ = 0.03 to 5.6%.
  - Without the clock (route only), the error is one to two orders of magnitude larger at blur 0.003 (3.9% against 0.04%; the clock arm's 6 errors make the ratio uncertain, roughly 36–370) and about 10 times larger at 0.01.
  - With the wrong speed law the timed rule fails badly: 24.8% even with no blur at all. The timed separation rests on our declared speed law.
  - The landing place alone errs 5.0% on the default starts already with no blur, where landing places coincide at the floor's rim, and 5.6% at blur 0.001.
  - Low starts at any distance, and starts near the surface, carry most of the error. Far starts at height 0.5 and above made no errors at blur 0.01 (review R3, checked at that blur).
- **Not established:**
  - anything about real systems, real data or which drawing is right;
  - the optimal rule's error (this plug-in rule is an upper estimate);
  - other speed laws, activation as speed, or neighbouring cells (§11).
- **Disclosure.** The run's D starts (seeds 0–199) were the planning prediction's starts, on purpose (§3.1). The protocol owner's `route_check.py` recomputed noise-free route statistics on the v3 attempt's records, and its v4 pilot (PROTOCOL §12) scored seeds 0–39 and the grid starts with blur, outcome-blind. No decision on a blurred record of the run's starts with the run's keys was formed before this run.
- `flow.LAW_STATUS` is stale on "not ruled by Will"; the current status is W-030's scope (PROTOCOL §0).

## Files

- `run.log`, `START.txt`, `run-stdout.txt`.
- `state.json.gz`: checks, job statuses and timings, noise-free worlds and labels.
- `out/`: 1,956 gzip JSONs with decisions and the parent's id maps.
- `report.json` and `report.md`: every table of §6.
- `brief.md`, `driver-review.md`.
- The sector grid (`work/`, 3 MB) is not committed; every run rebuilds it.

## Review (review.md, starscream: pass with changes) and what changed

Starscream reproduced four jobs bit for bit from rebuilt payloads: score-D-22-0.01, score-G-4-0.003, look-G-12-0.01 and look-G-4-0.003, plus two truth jobs. It recounted all 616 report cells from `out/`, and every one matches. It recomputed F1 (0 violations), F2 (all 1,575 scoring jobs), S1 and the pin and gate check. Errata applied above:

- **R1:** "exceeds chance" withdrawn. No pooled cell of the wrong-speed-law arm is worse than chance.
- **R2:** the zero-blur errors of the wrong-speed-law arm (24.8%) and the landing arm (5.0%, 24%) are given, with their sources.
- **R3:** where the error sits, corrected.
- **R4:** budget total at least about 1,750 s.
- Advisories: the null control's non-tied split; the second half of the last expectation; the agreement explanation labelled a conjecture; "one to two orders of magnitude"; the k_look plateau "consistent with" the plug-in approximation; clock_dep falls on informative trials; the √n clause dropped; the §12 pilot cited.

No outcome or headline number moved: COMPLETE.
