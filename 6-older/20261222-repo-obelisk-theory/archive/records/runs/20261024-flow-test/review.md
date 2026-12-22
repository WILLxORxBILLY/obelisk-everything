# Review: results of the frozen flow-test run (tracker #26)

```text
reviewer: starscream          owner: ratchet          tracker: #26
reviewed: branch claude/flow-test-run-f86d00 at 5bb347f (RESULTS.md, criteria.md/json, out/, jobs.json, run.log)
protocol: records/runs/20261024-flow-protocol/PROTOCOL.md v3          date: 2026-10-25
```

## Verdict: pass with changes

The criteria table, the overall answer and the budget are correct. I reproduced them independently from the JSONs and by rerunning four jobs bit for bit. The overall answer "no" follows from §5.6. The R5 and C10 failures are real and their mechanisms are as described. The errata below are about how far the diagnoses reach. One is about the C12-1-tent cost diagnosis, which my measurement contradicts in its main point. None of them changes a verdict or the overall answer. Nothing is stated as adopted, and nothing is claimed about real systems or drawings.

## Findings (ranked; F1–F3 are errata the owner must apply, F4–F6 are small corrections)

**F1 (medium). The C12-1-tent cost diagnosis is not established, and the measured path contradicts "near the floor".** RESULTS says the cost comes from both cells hovering near the floor together, where a tent gradient takes 241 s. I timed one tent `flow.drawn_gap` (a single volume, not a gradient) at configurations on the sweep run's recorded path (`out/C12-1-sweep.json`; geometry only, no motion computed). The cost climbs steadily as the pair descends, long before the floor:

| step | t | both heights | one tent volume (CPU) |
|---|---|---|---|
| 0 | 0.00 | 0.45 | 0.05 s |
| 18 | 0.21 | 0.294 | 0.8 s |
| 27 | 0.36 | 0.219 | 1.3 s |
| 36 | 0.55 | 0.146 | 5.1 s |
| 40 | 0.65 | 0.114 | 17.8 s |
| 45 | 0.79 | 0.075 | 55.4 s |

A midpoint step costs two gradients, and each gradient needs about twelve such volumes for a pair. On this path the tent job would therefore have used up most of its 5400 s at heights around 0.1–0.08. It may well have timed out before either cell got near the floor. The tent path itself was never recorded, so neither story is established for the tent job. I did confirm the near-point sections at z = h on the hover configurations (inner radii 0 and 4.4e-7, or 0 and 0, at steps 60, 63 and 70). However, that is at best the tail of the cost, not its cause. There is also no script in the run folder for the 241 s / 10.5 s / 430 969-piece measurement.
*Required:* reword the cause as "observed on the sweep path; the tent job's own path is unknown". Add the table above (or the owner's own equivalent), and put the measurement script into the run folder. Reword follow-up 2: "extend the tie test to a vanishing small arc" may not address the dominant cost, which grows as two cells of nearly equal height descend together.

**F2 (medium). The R5 diagnosis is right for the failing records, but two of its framing claims are wrong or too narrow.** I reproduced the diagnosis from the recorded configurations (`out/world-104-sector.json` record 27, `out/world-102-sweep.json` record 7). A single essential sector cell sits at R = 1.0000000000000004, which is 1 + 4.4e-16, not "1 + 1e-16". `regions.gap_one_cell` gives −2.3572e-9 and −1.7037e-9 there, and `drawing_rule(...).gap` gives 0.0. All 28 violations are in the sector entry, as stated.
- *"Outside the #26 fix" is misleading.* The one-cell closed form is unchanged. But the mismatch is a clamp asymmetry: `polar.RuleVolume.gap` returns `max(0, volume − empty)`, while `flow.drawn_gap` sums `gap_one_cell` unclamped. The two now meet only because the #26 fix routed lone cells in `drawing_rule` through `gap_one_cell` (its "one decomposition"). The fix's claim that the reported and descended gaps agree missed this clamp. Say so.
- *The defect is not limited to landed cells.* Holding h fixed and varying departure, the sector closed form has the wrong sign or is badly off well above R − 1 ≈ 1e-16. At h = 0.3585 it gives −4.4e-10 at d = 1e-14, −1.4e-12 at d = 1e-9, and at d = 1e-8 it is 4.0e-14, about 4× below its d^1.5 trend. It is accurate from d ≈ 1e-7 up. h = 0.2 and h = 0.6 behave the same way. Tent and sweep are only at the 1e-15 level. Unlanded sector cells pass through d ∈ (1e-9, 1e-7) on their final approach. So "it touches no motion" is true only of the failing records, and follow-up 1 (clamp, or snap landed cells) would not repair the closed form's loss of precision below d ≈ 1e-7. Reword follow-up 1 to cover the closed form near R = 1, not only the clamp. (C5 checks d ≥ 1e-5, where the closed form is fine, so no criterion is affected.)

**F3 (medium-low). C10: add the step-size observation that the same data show.** `flow._step_size` skips any cell whose start velocity is zero, so a frozen cell's midpoint-driven move is not bounded by `max_step`. Under the tent, p moved 0.01206 and 0.01216 in single steps (steps 53 and 56), against the declared `max_step` 0.01. §2.4 says "each step moves a cell at most `max_step`". This is a second declared-numerics deviation behind the same failure, and it should be stated beside the stencil explanation. Note also that the failure follows from the declared stencil alone: a ±1e-4 central difference across a membership edge gives a nonzero pull to a covered cell. The protocol's two C10 clauses therefore do not cohere at these settings. Follow-up 3 already treats this as a protocol question, and I agree it is one. The rest of the C10 account checks out: the stillness clause has 0 violations under all three drawings; tent moves at 53 and 56, never uncovered; sweep moves at 49, uncovered at 51; sector uncovered at 50, moves at 51. In each offending step `robust_start` is True and `robust_mid` is False, and p's height fell 0.6 → 0.5763.

**F4 (low). The split-inadequacy counts use a different denominator from §5.5.** The driver marks a split inadequate when `consistency_gap > 0.05·|net_from_gaps|` (run_protocol.py line 1215). §5.5 says "5 % of |net|", the split's own net. With |net| the counts are 11 / 6 / 7, not 13 / 5 / 8. This is recorded, not checked, so no verdict moves. State which denominator was used, or give both.

**F5 (low). The pair-run timing sentence is wrong.** "The other eleven pair runs took 79–162 s": leaving out C12-1-tent and C12-1-sweep there are ten. The sector runs took 4–8 s; only the tent and sweep runs took 79–162 s.

**F6 (low). Partial output of the killed job.** §7.3 says a killed job's partial output is kept. None exists: the job writes only on completion, and `logs/C12-1-tent.log` is empty. Say so in RESULTS.

## What I reran and reproduced

- **Reruns** with `run_protocol.py job <ID> --out <scratch>`, compared on the `result` section: `C11-sector` (2.7 s), `C10-sweep` (140 s, a FAIL job), `world-104-sector` (12 s), and `read-104-sector` (115 s, fed from my rerun world; it is the R5-failing stratum's world). **All four are bit-identical** (`==` on the parsed result and on sorted JSON text).
- **Independent recomputation** with my own script (not the Evaluator; package `regions.components` used only to classify windows as interacting) of C1 (windows and every step-level file), C13, R1, R2, R3, R4, R4b and R5 for all three driving strata. Every check count and violation count equals criteria.md: R5 2064/0, 2064/4, 2064/24; C1 interacting 257/441/392 and lone 1094/1182/1297, all 0 violations; R1 176/308/150; R3 816/420/894; and so on. Also reproduced: coverage 32/41/16 interacting windows; resolved 86/148/72; below-resolution 2/6/3; still 136/70/149; interacting steps 225/400/376. There were no rises above 0 in any window. The largest step rises were 1.5e-13, 2.95e-12 and 1.0e-13. Non-driving drawings fell in 86/86, 148/148 and 72/72 resolved windows. Tent splits with gained > 0: 12, with largest share 0.015. C12 initial/final separations, the C10 uncovering times, and the C5 ratios match RESULTS.
- **Settings and pins.** The driver changed only the regions.py pin since the reviewed version (`git diff bd1f853 0e0df54`). Its constants match PROTOCOL v3: seeds, grids, step sizes, tolerances (1e-12, 1e-15, 1e-9, 1e-3, 1.5e-3, 2e-3, 0.5 %, 1 %, 1e-6°, 1e-3°, 0.5×, 3n), timeouts, caps, 5 workers, split 4 windows at 45 × 45. The run.log CHECK line shows the v3 blobs and python 3.9.6.
- **Outcome logic.** 68 PASS, 4 FAIL and 5 INCOMPLETE rows. "No" is correct under §5.6, because any FAIL gives "no" even with INCOMPLETE strata. Attribution under §1 is correct: no window fails C1, so the R5 failure is reading-side by the protocol's rule, while RESULTS rightly says the cause lies in `flow.drawn_gap`. C10 is F, and its failure is put down to numerics.
- **Budget.** CPU is 17 240 s = 4.79 core-h (per-job sum 17 234.5 s, from `wait4` rusage, so process start-up is included), and wall is 7191 s. By family: worlds 0.90, readings 1.35, step 0.11, C12 2.16 and others 0.27 core-h. Status: 149 DONE, 2 INCOMPLETE. All agree with RESULTS. The LAW_STATUS string is present in every reading result; RESULTS quotes W-030 and notes the string is stale.
- **Claims scope.** Nothing is adopted, and nothing is said about real systems, drawings, H1, the speed law or activation. "Established" is limited to the declared settings.

## What I did not check

- I did not rerun C12-1-tent (as instructed) or any tent world or reading job. I did not time a full tent gradient at the floor hover (my run was stopped before steps 54 and 63), so the 241 s figure is unverified.
- I did not independently recompute C0, C2–C9, C11 or C12 from raw rows beyond the spot checks above, nor C7(a), C8 deviations or the cluster and covered-cell reports. Their counts agree with the driver's evaluator, which I reviewed earlier (driver-review.md).
- I did not check whether the sector closed-form imprecision (F2) changed any sector landing point measurably.
- I did not check the tracker issue.
