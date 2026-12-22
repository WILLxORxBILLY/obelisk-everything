# Review: identifiability run 20261025-ident-test, STOPPED at F1 (tracker #29)

```text
reviewer: starscream          owner: ratchet          reviewed: tip f87fab8 (RESULTS.md, diag_f1.py, run outputs)
protocol: records/runs/20261024-ident-protocol/PROTOCOL.md v3; lik.py 28d99db2b2fc
scratch scripts (outside the repo): rev_f1.py, rev_arc.py in the session scratchpad
```

## Verdict: pass with changes

The run stopped the way the protocol says it should. F1 failed after J2, no later block started, and the outcome is STOPPED. Every number in RESULTS that I checked against `state.json.gz`, `run.log` and `report.json` matches. No blurred trial was scored. The core diagnosis holds, and I confirmed it with a test RESULTS did not run: give the true drawing's route a longer arc-length target and all four violations disappear, with nothing else changed (same records, same integrator, same sector grid).

Several details of the diagnosis are wrong or broader than the evidence, though, and one of them undercuts one of the two fixes RESULTS proposes. The owner must apply errata E1 to E6 below. None of them changes the outcome or the attribution.

## Findings (ranked; errata the owner must apply)

**E1 (medium): "reaches the floor and turns to slide along it" is not true of all four cases, and the second fix would not cover one of them.** The protocol's records come from `generate_flow_world`, which restarts `run` at every record. On that path:
- G start 19 under the sweep, window 2, has a minimum height of 1.48e-3 and never touches the floor. The record labels this window **informative** at start level: `window_uninformative[2]` is False under all three drawings.
- G start 4 under the sweep, window 0, has a minimum height of 8.2e-4 and no floor contact either. The window is non-informative only because the sector world touches the floor.

So the cause is a sharp turn close to the floor, not floor contact as such. The second proposed fix ("exempt from F1(i) the floor-contact windows the record already labels non-informative") would still leave start 19's sweep violation, at prefixes n = 3, 4, 5, standing. It is not a fix as stated. RESULTS must correct the mechanism's wording and either drop that option or say it does not clear start 19.

**E2 (medium): `diag_f1.py` measures arc length on the wrong path for windows 1 to 4.** It runs one continuous `run(..., max_time=1.25)`. The records, however, come from a restart at every 0.25. From window 1 onward the two step sequences differ. Two consequences:
- Measured on the generator's own trajectory, the arc minus chord values are G19 sweep w2 **0.0165** (diag: 0.0177) and G9 sector w1 0.0157 (diag: 0.0156). Window 0 agrees (0.0238 and 0.0242).
- diag's "min height 0.000" for G19 w2 comes from the continuous run. That is the source of the floor-contact reading in E1.

The script should use `world.trajectory`. The "0.0156 to 0.0242" range should become "0.0157 to 0.0242", and start 19's figure should be 0.0165.

**E3 (low to medium): "the windows with arc − chord > 0.01 are exactly the windows whose route distance exceeds 2e-3" holds only inside the 20 windows diag looked at.** Over all 675 noise-free worlds, three further windows go past the margin and do not violate:
- G3 sweep w0: 0.0104, route distance 0;
- G9 sweep w1: 0.0111, route distance 1.58e-3;
- G14 sweep w1: 0.0117, route distance 6.3e-5.

Going past the margin is necessary for a violation in this run, but it is not sufficient. The sentence should be limited to the four violating (start, truth) cases, or reworded as "every violating window exceeds the margin".

**E4 (low to medium): RESULTS omits that the truncation changed decisions, not only bounds.** At σ = 0 the G route arm decides wrongly in **3 of 75** trials at n = 1 (2 of them ties), and route_dep does the same. Every one sits outside F1(ii)'s separated set, which is why F1(ii) passes. For the same reason the clean-decision claim should keep its qualifier "where well separated". This matters when the protocol owner weighs the fixes, because the biased statistic already flips noise-free decisions.

Related: RESULTS says `report.md` carries "only the checks and counts" for a stopped run. In fact it carries the full σ = 0 decision tables. These include the landing arm's 30 of 600 (D) and 18 of 75 (G) errors at σ = 0, all on non-separated, rim-like starts with many ties (§5.5 item 7). They are legitimate F1 inputs, but RESULTS should describe them accurately. "The clock and landing arms score the truth at zero" should read "within F1's bounds".

**E5 (low): the comparison with the anticipated corner cutting is overstated, and the remaining margin is thin.** The violations are 4.6e-3 to 1.4e-2 against the roughly 1.2e-3 of §5.5 item 6. That is 4 to 12 times larger, not "ten times". Separately, the polyline offset itself, with no truncation involved (the longer route leaves the distance unchanged), reaches **1.81e-3** in this run (route, D111 sweep w3) and 1.72e-3 (route_dep, G8 tent w3). Both are above the 1.2e-3 that item 6 anticipated and within 10% of F1's 2e-3. Even with unlimited length, G4 sector w0 still sits at 8.4e-4 (route) and 1.0e-3 (route_dep). RESULTS should hand the protocol owner this fact: lengthening alone would let F1(i) pass on these worlds, but only narrowly, at about 82% of the bound on n = 1.

**E6 (low): the first fix's trade-off should be stated too.** If the route is followed "to landing" or for an unlimited length, a long route of a wrong hypothesis is more likely to pass near the noisy end. That costs the arm discrimination, the same kind of bias RESULTS records for the second option. Both options and their costs are decisions for the protocol owner. RESULTS already frames them that way ("not mine to change", a new version per §8.5), and that framing is correct.

**Note (no change required): the attribution falls outside §8.4's two named causes, which are the forward model and the driver.** RESULTS attributes the failure to the frozen decision statistic, which lives in the protocol's `lik.py`. I agree with that attribution, and RESULTS routes it to the protocol owner. It would read more cleanly with one sentence saying that this is a third cause, which §8.4 does not list. For the record, the defect follows from the statistic's definition alone: at σ = 0, any window whose path is longer than its chord by more than 0.01 is truncated. A check of arc minus chord over the G grid before freezing would have caught it. The protocol review, including mine, did not.

## What I reproduced

1. **Stop and outcome.**
   - `run.log` contains PHASE lines only for J0/V1(a), J1, V1(b–d) and J2, then `F1` and `RUN end: STOPPED F1 failed; wall 157 s`.
   - It has 450 END lines, every one DONE.
   - Every score job named in the log is σ = 0.0. There are no look jobs and no J3.
   - `report.json` has 88 cells, all at σ = 0.0. Every E2, k_look, null control and per-start entry is INCOMPLETE.
   - `state.json.gz` gives outcome STOPPED, reason "F1 failed".
2. **V1 and F1 numbers.** V1(a) 200/200; V1(b) worst 6.34e-12, 1.77e-5, 6.56e-12; V1(c) 1.79e-5 over 300; V1(d) 1.55e-5. F1 checked: 10,800 bounds (675 worlds × 16) and 8,088 separated, with 34 violations. All match RESULTS.
3. **The F1 violations, independently.** For all 675 noise-free worlds and all five windows, I recomputed `lik.route_distance` under the true drawing at σ = 0 with both speed laws, from `state.json.gz`'s records and the J0 grid in `work/`.
   - All **6,750** window scores equal the in-job scores in `out/` bit for bit. So the driver passed the stored records and σ = 0 unchanged.
   - Summing the prefixes reproduces exactly the 34 violations: G4 sector 10, G4 sweep 10, G9 sector 8, G19 sweep 6.
   - The G stratum's stored records equal a fresh `generate_flow_world` bit for bit.
4. **Diagnosis by counterfactual.** I raised the route's arc-length target by 0.03, then by 1.0, keeping everything else.
   - The true route distance fell from 6.1e-3, 1.4e-2 and 4.6e-3 to 0 (roughly 1e-18) for G19 sweep, G4 sweep and G9 sector.
   - G4 sector fell from 1.22e-2 to 8.4e-4.
   - route_dep fell to 1.6e-4 or less, and to 1.0e-3 for G4 sector.
   - Every truncated route ended with status "arc", just past chord + 0.01.

   This rules out the alternatives:
   - the sector grid: two of the four cases are under the sweep, which uses no grid, and the sector cases clear with the same grid;
   - the integrator: the same `lik.flow` is used in every case, and V1(b) passes;
   - the driver: bit-identical scores, item 3.
5. **Not used:** no blurred record of the run's starts, no noise key and no decision. Everything above uses the noise-free worlds only.
6. **Budget.**
   - Wall: START 14:23:58 to end 14:26:35 is 157 s.
   - CPU: parent 48.6 s plus reaped children 525.9 s is 0.160 core-hours. The parent figure is `RUSAGE_SELF` over the whole process, so startup is included. The grid build's and the scoring pools' workers are in the children's figure.
   - The §9.2 estimate for J0 to J2 plus startup is about 9 minutes, against 9.6 measured. That is consistent.
   - No job timed out.

## What I did not check

- The gate rows (§10) and the pins in `run.log` against §2.5. I took them from RESULTS and `run.log`.
- The D stratum's records against a fresh generation. V1(b) covers their agreement with the forward model.
- F1(ii)'s separated-set computation, beyond confirming that the reported count and pass match `state.json.gz`.
- Whether either proposed fix keeps the route arm's discriminating power at σ > 0. That belongs to the v4 protocol and its review. I ran no blurred trial.
- The tracker issue's state.
