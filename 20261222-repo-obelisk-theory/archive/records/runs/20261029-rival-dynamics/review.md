# Review: frozen protocol v1 for the rival-dynamics loop (tracker #98)

```text
tracker:   #98 (protocol owner quintus-prime; reviewer starscream)
reviewed:  PROTOCOL.md v1 and predictions98.md as committed at 8457d7a on claude/obelisk-head-2-a53011.
           Branch HEAD at review time is b62f96a; the three commits after 8457d7a touch only #97 and #100
           folders (git diff 8457d7a HEAD -- records/runs/20261029-rival-dynamics package/src is empty).
package:   blobs of PROTOCOL §3.5 confirmed at HEAD (regions 6fff659ebe70, flow e95d53385ea6, ...,
           _load.py c7c55fb3b956). Interpreter for every check below: /usr/bin/python3 3.9.6 via _load.py.
verdict:   HOLD
```

## Verdict

**Hold.** The protocol's design is careful and most of it is right: the motion and reading families are kept apart, nothing pools across rules or drawing pairs, the drift is never a baseline, no start or window is selected by its starting gap, the bounded-confidence mapping is declared as ours and keeps every cell outside the cone and below A, and nothing is stated as adopted or selected. But four things I reproduced mean v1 should not be put in force:

1. Check F3 will stop the run, by construction (finding 1).
2. Check V1 does not test the step-size shortcut in the situations where it fails (finding 2).
3. Most of the ε = 0.3 bounded-confidence worlds never move, and §5.2 gives two contradictory rules for scoring them (finding 3).
4. The pre-run statement that "agree" cannot be reached above zero blur is false (finding 4).

All four can be fixed in a v2 without redesigning anything. The fixes are listed below. In the head's words to Will, the hold amounts to this: as written, the run would have stopped on a numerical artefact before it reached any answer, and the "convention" outcome turned out to be more reachable than the protocol says it is.

## Findings, ranked

### Major (each blocks putting v1 in force)

**1. F3 stops the run whenever two cells meet under ours (§9.1 line 250).** F3 requires that, under D1, the angle between two cells' azimuths "does not rise by more than 1e-6 rad between consecutive records". A failure stops the whole run (§10.3). Under the tent and the sweep, at max_step 0.02, close pairs approach in bearing and then overshoot one another once they meet. The pull stays finite at zero separation (SOURCES §1.7 item 2), so each discrete step can carry a cell past its partner. I used `generate_flow_world` with §3.2 D1's arguments on four fixed pairs per drawing (eight pair-drawing runs finished). Results:
   - tent, (r, h, az) = (1.0, 0.5, 0°) and (1.0, 0.5, 3°): angle 5.2e-2, 2.1e-2, 7.1e-4, **1.9e-2**, 1.2e-2, **2.1e-2** rad. Largest rise 1.8e-2.
   - sweep, (1.2, 0.3, 0°) and (1.1, 0.35, 5°): largest rise 6.1e-3.
   - sweep, the equal pair: largest rise 6.5e-3.
   - sector: no rise above 1.5e-11. Pairs stall once one cell covers the other.
   The 32 F1 starts of n = 2, with offsets up to ±75°, will contain pairs that meet (packet #30: close pairs meet before landing under all three drawings). So the run as frozen most likely ends STOPPED in J1. The rise is an integrator artefact at the step scale, not the attraction result failing. Lean `attraction` concerns the exact volume, and the continuous-time pull is toward the partner or zero.
   **Correction:** say in §2 that the discrete law chatters at the step scale once two cells meet. Then either set F3's bound from the step (for example, rise ≤ 2·max_step / min r) or make F3 a reported check below that scale and a stop check only above it. Fix this before the head puts the run in force, not after a STOPPED run.

**2. V1 does not validate max_step 0.02 where the protocol needs it (§9.2 line 261, §3.2 line 62).** V1 compares the end places of window 0 on two random n = 2 starts against a tolerance of 1e-3. On the two meeting pairs from finding 1, I compared records 0–5 at max_step 0.02 and 0.005:
   - tent: largest place difference 7.9e-3 at record 1 and 9.0e-3 at record 5;
   - sweep: 5.0e-3 to 5.2e-3 at records 2–4.
   That is up to 9 times V1's tolerance, and a third of M3's threshold at a hundredth (2√2 × 0.01 = 0.028). On a non-meeting pair, window 0, I reproduced the protocol's figures: tent 10.7 s against 40.6 s with ends equal to 6.7e-6, sector 4.2e-5; first cell's end height 0.430 under the tent and 0.465 under the sector, as §13 says. So V1 can pass while the run's motion observables at σ = 0.01 contain integration differences between drawings at the scale of the effect. The σ = 0 thresholds of M3–M5 (1e-6, §6.1) also sit far below the accuracy validated even in the good case (1e-3), so at σ = 0 integration error is counted as disagreement.
   **Correction:** run V1 over all five windows on a declared set that includes meeting pairs (both same-height and different-height), one n = 3 start and the reversed law. Use a tolerance tied to the smallest positive σ's thresholds. Set the σ = 0 thresholds of M3–M5 to the validated accuracy. If the meeting pairs fail at 0.02, keep the package default 0.005 for D1 n = 2 and price it through the ladder.

**3. Most ε = 0.3 bounded-confidence worlds never move, and §5.2 contradicts itself on how such windows are scored (§3.2 line 64, §5.2 line 141, §8.1 rule 1).** A world in which no pair is within ε at the start never moves under §3.3. I implemented the §4.1 start stream as written and counted the worlds with no pair within ε:

   | n | ε = 0.3 | ε = 0.7 |
   |---|---|---|
   | 2 | 46/60 | 4/60 |
   | 3 | 40/60 | 1/60 |
   | 5 | 8/24 | 0/24 |
   | 8 | 0/8 | 0/8 |

   This follows from the keys and the equations, so it belongs in §2; the protocol instead expects "several clusters". For still windows (Δgap = 0 exactly), line 141 gives two incompatible rules:
   - They are "unresolved" (|Δgap| < 1e-6 "under any drawing"), so they are excluded and count toward the >10% rule. That makes D3a n = 2 and n = 3 INCOMPLETE at σ = 0.
   - They are "counted as agreeing". That dilutes E about fourfold: a 20% disagreement rate on moving windows becomes 0.047 overall, which is below δ_D.
   At σ > 0 every still window is pure blur, so F ≈ 0.77 × 0.5 ≈ 0.39 in D3a n = 2, at the UNINFORMATIVE guard (0.8c = 0.4). The cell would then be labelled "nothing is seen" because nothing moved, not because of blur. The builder would have to pick one reading of line 141, and that choice changes verdicts.
   **Correction:**
   - State the still-world counts in §2.
   - Define "nothing moved" as noise-free records equal, and give one scoring rule for it at σ = 0 and σ > 0.
   - Exclude such windows from the 10% unresolved rule, or count them explicitly.
   - Make "moving windows only" the primary estimand for R1, R2 and R4. It is now a secondary report.
   - Or re-choose ε or the start spread for D3a, with a dated reason, before anything runs.

**4. "Agree" can be reached above zero blur; the §8.2 paragraph saying it cannot is wrong, and this opens a plain "convention" outcome the protocol has not prepared for (§8.2 line 226; predictions §1 "Power").** The blur key carries the dynamic and never the drawing (§5.1), so drawings X and Y see the same noise vector under each draw. On every unit where X and Y give the same outcome under each draw, B_u = F_u exactly and E_u = 0. The estimator therefore has low variance wherever the drawings agree draw by draw. This is a good design, but it contradicts the paragraph. I simulated the frozen estimator (B, F, E of §7, cluster bootstrap, verdict of §8.1) under nulls:
   - R1 as pure noise, 60 worlds × 5 windows, one draw pair: UNINFORMATIVE in 99 of 100 replicates.
   - R1 as pure noise, 8 worlds: UNINFORMATIVE 171/200, AGREE 19/200.
   - M3 with no height offset, 32 starts, 10 draw pairs, at σ = 0.01 and at σ = 0.1: AGREE 50/50.
   So "Convention at this precision" is a live headline at a tenth. For M3–M5, which have no chance level and so no UNINFORMATIVE guard, AGREE also appears where a systematic offset is hidden from a single look but visible over all looks. With a true mean end-height offset of 0.03 at σ = 0.1, M3 was AGREE in 34 of 40 replicates, although a paired mean over the same 64 cells sees the offset at about 1.7 standard errors. At an offset of 0.05 (about 2.8 standard errors), M3 was AGREE 4 times, SMALL 32 and INCONCLUSIVE 4 in 40.
   **Correction:**
   - Rewrite the §8.2 paragraph to say which observables can reach AGREE above zero blur and why.
   - For M3–M5, report the paired mean difference with its interval beside E. Label the cell UNINFORMATIVE, not AGREE, when the per-look threshold has under, say, 50% power for an offset of δ_D's size at that σ.
   - Add the §11 sentence for a plain "Convention" at a tenth, with "for one look at a time" in it.
   - Fix predictions98.md §1 "Power" and the "about 5%" convention odds to match.

### Medium

**5. The scorer controls cannot catch the scorer faults that matter, and T7 turns a fault into "agree" (§9.3 K2, §8.3 T7).**
   - K2 is degenerate. Identical worlds with identical noise give B ≡ F and E ≡ 0 with the interval [0, 0], so K2 checks the draw pairing only. It cannot test bias or interval calibration, despite §9.3's "the scorer is biased".
   - The reading family has no scorer null at all.
   - T7 requires AGREE for E = −0.04 [−0.07, −0.01], although §2.7 shows E ≥ 0 in expectation.
   **My adversarial table T10:** every R cell at σ = 0.1 has E = −0.20 [−0.25, −0.15] and F = 0.3. The frozen rule gives AGREE in every cell and the headline "Convention at this precision". That is exactly what an R scorer would produce if it built B from same-index draws (X^a against Y^a). K2, which covers M only, would not catch it, and K4 tests only fixed tables.
   **Correction:**
   - Add a non-degenerate null for both families: identical worlds, independent noise keys per label. Expect about 2.5% of cells with the interval's upper end below 0 and no DIFFER.
   - Stop the run if more than a declared share of a family's cells have their upper end below 0.
   - Add T10 with the required answer "STOPPED (scorer fault)".

**6. "Any cell DIFFER" over many cells, with small-cluster bootstraps (§8.2, §7).** Each σ has about 225 reading cells (5 observables × 15 strata × 3 pairs) and 54 motion cells. Some strata have 4 clusters (M ours n = 3; 2 after L2), 8 clusters (D2 n = 2; 4 after L4) or 8 clusters (R n = 8; 4 after L1). The percentile cluster bootstrap with 4–8 clusters undercovers (it uses normal-like quantiles where t on 3–7 degrees of freedom applies). The family-wise chance of a false "differ" headline is not stated.
   **Correction:** set a minimum cluster count (for example 10) for DIFFER or AGREE, with SMALL or INCONCLUSIVE at most below it. Or use a t-adjusted interval. Report the family-wise rate measured on the null of finding 5.

**7. §2.6 is partly false for the package's sector, and §11 repeats it to Will (§2.6 line 48, §11 line 320).** I computed central differences of `gap_one_cell` at fixed departure (sign of ∂gap/∂h):
   - In the start box (h 0.2–0.85, d 0.05–0.8, step 0.05): tent and sweep are positive at every grid point. The sector is negative at 208 of 224 points and **positive at 16** (h = 0.2 with d ≥ 0.5 and similar low, far cells).
   - Farther out, the sector rises with height at h = 0.5 for d ≥ 1.2, at h = 0.85 for d ≥ 2, and at h = 0 everywhere.
   So the claim holds near the surface. The "far limit" part is wrong: far from the surface all three drawings say the region grew.
   **Correction:** reword §2.6 to "near the surface (departure small against the height below A)". Reword §11's "clearest case" sentence the same way. Note that predictions PR1 and PR2 rest on the near-surface picture.

**8. Under the reversed law, the end heights are set by the package's height ceiling (§3.2 D2; M3 in the D2 stratum).** All three gaps rise with height at fixed axis distance; for the tent, d/dt[t E(r/t)] = −arccos(1/R) < 0, so the gap rises as t falls. Gradient ascent therefore drives cells up. In a crude lone-cell ascent with the package's closed forms, every tent and sweep start I tried reached h = 0.999 before t = 1.25, and the sector did in 2 of 3. M3 under D2 then mostly reports the numerical ceiling H_MAX = 0.999, a package choice, not the drawings. It is a simulation assumption setting an observable. Records at 0.999 are also read where V2 does not reach (finding 9).
   **Correction:** state this in §2. Replace M3 for D2 (for example with the record index at which each cell first reaches the ceiling), or drop it there with a reason.

**9. V2 does not cover the configurations the reduced quadrature is used on (§3.4, §9.2 line 262).** V2 uses F1 starts with n = 3 and 5. The run applies {z_sub 2, z_order 6} to n = 8 records and to blurred, clipped records up to h = 0.999. My results:
   - flow_world starts: 9.2e-7 (n = 3), 4.3e-7 (n = 5), 2.3e-6 (n = 8);
   - 12 configurations on the V2 stream: worst 6.3e-6;
   - a near-apex pair (h = 0.999 and 0.98): **6.3e-5** (tent) and 2.5e-5 (sweep), above V2's 1e-5.
   §3.4's "1.2e-7 on the timed configurations" is not representative. With 80 evaluations, V2 at 1e-5 could stop the run by chance, and PC3 (≤ 1e-6) is likely to miss.
   **Correction:** draw V2's configurations from what is read (n = 2–8, blurred and clipped samples at σ = 0.1, reversed records). Justify the tolerance against the smallest blur-induced |Δgap|.

**10. Timeouts can select evidence (§10.3 lines 304–305).** Per-job timeouts are in wall time on a machine shared with arkenOS (load 4.2 during this review). Survival therefore depends on load, and also on content: the slow starts are the interacting, meeting pairs, where the drawings most likely differ. Up to 10% of a stratum's starts can drop while the stratum still counts as complete. "Not silent" is true; "cannot select" is not.
   **Correction:** use CPU-time limits. Report each verdict with the dropped starts imputed both ways (all disagreeing, all agreeing), and state a verdict only if it does not change.

**11. The budget leaves out startup, and the ladder arithmetic is off (§10.2, §10.4).** The pilot runs "outside the cap" and its cost is not stated. This is the standing check from DG D1: count startup. By the protocol's own block estimates, the §10.4 formula gives 59.4 min, then 55.3 after L1 and 50.6 after L2, which is still above 50. So L3 applies too, not "L1 and L2 ... about 49 minutes" (PC7 is then a predicted miss).
   **Correction:** either count the pilot inside the head's two hours or state its expected cost and get the head's word. Correct the sentence about the expected ladder.

**12. The ours-records stratum pools over the driving drawing (§6.2, §4.2).** Units from worlds driven by the tent, the sector and the sweep fall into one cell per reading pair. A difference present under one driving drawing is diluted up to threefold.
   **Correction:** make the driving drawing part of the stratum (ours-records/tent and so on), or declare the pooling as a frozen choice and report the split beside it.

### Minor

13. Δgap's sign is never defined. `window._raw_change` is start − end; F1, F2, R1 and PC6 assume that. Define it in §5.2.
14. F6 expects the outcome "defined", but `window.assess` returns status and verdict "reading" (window.py lines 116–122). Name the exact string.
15. `ours_world` is described two ways: "repeats that function's loop" (§3.2) and "a thin wrapper" (§12). `generate_flow_world` takes a `Configuration`, while `rival_start` returns `FlowCell`s. Name the conversion (`Configuration([c.to_cell() ...])`, then `FlowCell.from_cell`), or V0's "bit for bit" check can fail on round-off.
16. Several stream details are unspecified, and each changes the worlds or intervals:
    - the normal generator (`random.gauss` and `random.normalvariate` give different streams);
    - the dynamic string in the shuffle key (§3.2 D5; the names are defined for the blur key only);
    - the string forms of obs, stratum and pair in the bootstrap key;
    - the percentile index rule;
    - whether shuffled records are reorderings of the blurred records or are blurred anew.
17. §10.2 lists J2 as 540 jobs, but §4.2 gives (60 + 60) × 3 = 360.
18. Under D3, F3 can only apply to n = 2: bounded-confidence pairs within larger worlds can separate (SOURCES §1.7 item 1). Say so. §3.3 item 1's second sentence never applies with ε < 1, because exactly opposed cells are at δ ≥ 1, so F5's opposed-cells selftest checks a case the run cannot produce.
19. §2.6 states Lean `attraction`'s hypotheses too narrowly. It holds for any two cells; only the turned cell keeps its own height and distance from the axis (#72 RESULTS §1).
20. N_req (§7) ignores clustering and counts units of this excess estimator. It is not "cases a real test would need" (§11 line 317). Say "a rough size guide for a run of this kind".
21. §11:
    - The "[M3]" placeholder in a sentence for Will must become the plain name ("the height where a cell settles").
    - Add sentences for STOPPED and INCOMPLETE.
    - After "the tent will do as a convention", add that whether a convention is acceptable is Will's call.
22. R3 compares raw changes across worlds. That is not L3's order under the per-world scale the package uses (S4), so label it a declared choice of ours.

### predictions98.md (item 6 of the brief)

All 34 entries (PM1–PM12, PR1–PR12, PC1–PC8 and the two headline paragraphs) can be scored in principle, with these exceptions:
- **PR6** ("at most a few AGREE") cannot be scored. It needs a number.
- **PR7** (the share of disagreements in window 0), **PM2** (the per-cell order of noise-free heights) and **PR2** (counts pooled over n) need outputs that §12's `report.json` does not specify. Add them to the handoff.
- **PR1** is ambiguous between per-n and pooled ranges.
- The two headline paragraphs have no "hit if" line.

Some entries follow from the construction and belong in §2:
- **PC4** is fixed by the shuffle keys. The share of shuffled windows carrying the planted sign is 79/160, 8/20 and 18/40 (0.477 pooled) before any simulation, assuming every window moves and is resolved.
- **PC5's K2 part** holds by construction (finding 5).

Two statements in the file are wrong or inconsistent:
- **§0** says the planted sign survives shuffling. It does not: what survives is agreement across drawings (PROTOCOL §2.3 has it right).
- **§1 "Power"** says AGREE is practically out of reach, while PM7 and PR4 predict UNINFORMATIVE, which needs the same upper end ≤ 0.02. Finding 4 shows both are reachable.

## What I checked and found sound

- **§2.1:** the rivals never see the drawing, so their trajectories are identical across drawings.
- **§2.2:** ascent and descent signs hold in continuous time, including the floor and ceiling projections and the zero gradient for covered cells. F1 and F2 are the right numerical checks.
- **§2.3:** for monotone gaps, a shuffled window's sign depends only on the permutation.
- **§2.4:** with L1 = 1 and L2 = 0.5, `assess` reaches its reading branch for any finite gaps, and V's sign is that of start − end.
- **§2.5:** both maps are strictly increasing with zero at zero (normalize.py).
- **§2.7:** I derived E = (p_X − p_Y)², and ½Σ(p_X,k − p_Y,k)² for k values, for B and F as defined. It needs independent draws a ≠ b, which §5.1 provides.
- **§3.3:** convex combinations in (h, d) keep 0 ≤ h ≤ h_max and d ≥ min start d ≥ 0.05. The place (1 − h + d) on the axis distance gives departure d ≥ 0 and height ≤ 0.999 in every case. The containment rule is declared as part of the mapping, labelled ours, with its consequences as properties of the mapping.
- The drift is a rival, never a baseline. F is two blurs of one world, and §15.2(b) bars selection on starting gap or departure.
- T1–T9 give their stated answers under §8.1–§8.2 (worked by hand). Nothing pools across observables, pairs, strata, families or σ.
- No sentence adopts a claim or selects a drawing.
- The W-030, W-031, W-040, W-049, W-029 and W-016 quotations match `theory/APPROVALS.jsonl`.
- The timing figures of §10.1 and §13 reproduce:
  - drawing_gap: n = 3 tent 0.25 s, n = 8 3.0 s, reduced quadrature 4× faster;
  - the interacting pair: 10.7 s and 40.6 s.

## What I did not check

- I did not build or run any pilot, driver, `rivals.py` or scorer (none exists).
- I did not run the reversed law with the package gradient on pairs, only lone cells with closed forms.
- I did not test F1 or F2 numerically beyond the pairs above.
- My start stream is my reading of §4.1, not ratchet's code.
- My decision-rule simulations are stylised: independent units, R draws correlated at 0.9 between drawings, a Gaussian height model for M3.
- I did not check the efficiency figure 4.85, PROGRAM-DESIGN §5.1/§5.12/§9, CURRENT-POSITION or TC-025 beyond the quotations.
- There is no Lean in this diff. I did not run pytest (no package file changed).
- No web access.
- The scripts are in the session scratchpad: `sign26.py`, `sign26b.py`, `rev.py`, `rule.py`, `rule2.py`, `hk.py`, `shuf.py`, `timing.py`, `f3.py`, `v1chk.py`. They are not committed.

REVIEW: hold: F3 stops the run on meeting pairs (azimuth rises 6e-3 to 1.8e-2 rad against a 1e-6 bound), V1 misses the 9e-3 step-size error there, 46/60 and 40/60 of the ε = 0.3 worlds never move under a self-contradictory §5.2 rule, and "agree" is reachable above zero blur, contrary to §8.2

---

## Recheck of v2 (2026-10-29)

```text
tracker:   #98
reviewed:  PROTOCOL.md v2 and predictions98.md v2 as committed at bad2c36 (bad2c364c3b3), the commit after aa224f8.
           The diff aa224f8..bad2c36 touches only those two files.
verdict:   PASS WITH CHANGES (4 must-fix edits, 3 minor)
in force:  not as is; after edits R1-R4 below. R2 is a decision for the head (step and budget), not only a wording fix.
```

### The step-size table, reproduced

I ran §9.2's meeting pairs through `generate_flow_world` with §3.2 D1's arguments: P1 = (1.0, 0.5, 0°) and (1.0, 0.5, 3°); P2 = (1.2, 0.3, 0°) and (1.1, 0.35, 5°). Each pair ran under all three drawings, for five windows, at max_step 0.0025 (the reference), 0.005, 0.01 and 0.02. Ten processes ran at once at load about 15, so CPU times are inflated.

**§2.10's P1/tent figures reproduce exactly:**

| step | per-cell place | per-cell height | centroid |
|---|---|---|---|
| 0.005 | 3.8e-3 | 1.2e-3 | 2.4e-4 |
| 0.01 | 4.1e-3 | 2.9e-3 | 4.8e-4 |
| 0.02 | 1.2e-2 | 2.0e-3 | 1.4e-3 |

**V1 at the step v2 freezes (0.01), against the 0.0025 reference.** I applied v2's own tolerances: τ_M3 = 5e-4, τ_M4 = 7.1e-4, τ_M5 = 5e-4/r̄, and equal values for M1 and M2 (tie at 7e-4).

| pair, drawing | M3 | M4 | M5 | M1, M2 |
|---|---|---|---|---|
| P1 tent | 3.8e-4 pass | 6.7e-4 pass | pass | equal |
| P1 sweep | **5.2e-4 fail** | **9.3e-4 fail** | pass | **M2 differs** |
| P1 sector | 3.4e-4 pass | **9.0e-4 fail** | pass | **M1, M2 differ** |
| P2 tent | 2.0e-4 pass | 4.8e-4 pass | pass | equal |
| P2 sweep | **8.0e-4 fail** | **1.4e-3 fail** | pass | equal |
| P2 sector | 2.0e-4 pass | 5.4e-4 pass | pass | equal |

**At 0.005:** M3 (largest 2.7e-4), M4 (4.7e-4) and M5 pass on all six pair-drawing combinations, and so does M2. M1 fails only on P1/sector (0 against "tie"; P1 is a symmetric pair, so its "who moves first" sits on the tie threshold at any step).

**F3's band:** no FAIL in 16 runs at any step. At 0.01 the largest rise is 7.8e-3 rad against a band of 0.021. At 0.02 it is 1.8e-2 against 0.045.

**F1:** every self-read window of the 0.01 and 0.02 runs has Δgap ≥ +6.3e-3, so F1's chatter exception is never used on these pairs.

### The four blocking findings of v1

- **Finding 1 (F3 stops the run): closed.** The band b = 2m/r_min stops nothing on the meeting pairs, and its justification is sound: within one record interval, chatter keeps the separation within one step's reach. A residual weakness is R3 below.
- **Finding 2 (V1 misses the step error): closed as a check.** V1 now covers meeting pairs over five windows against a finer reference. The tolerances are derived from δ_A (I checked the 0.4/s_O slope bound and the s_O values). The pair-level observables are the right repair. **But V1 will now do its job and remove most of the motion family at the frozen step: see R2.**
- **Finding 3 (still bounded-confidence worlds): closed.** The interacting-start rule is decided from the keys alone. My counts match §4.2: ε = 0.3 needs 298 keys for 60 (n = 2), 71/100 (n = 3), 16/17 (n = 5); ε = 0.7 needs 65, 30/31, 12/12. For n = 6 I get 7 (F1) and 5 (F2) keys at ε = 0.3, and 5 and 5 at 0.7. There is now one rule for still windows (excluded at every σ, counted, outside the unresolved rule), and moving windows are the primary estimand. Selecting on whether the rule acts at all is not selection on the starting gap, and the departure distributions of selected and unselected starts are reported.
- **Finding 4 ("agree" reachable): closed for the declaration (§2.12, §5.1), the corrected paragraph, the plain-words sentences for every outcome (§11), N1, N2, rule 0 and T10.** Two problems remain in what was added: R1 and R4.

### Medium and minor findings of v1

All are closed as §17 says, except where noted below:
- 5: N1, N2, rule 0, T7 and T10 are right, and N1 does catch the same-index fault (E = −F).
- 6: the 10-cluster minimum and T12 are right; it has a side effect (R4).
- 7, 8, 9: closed. The V2 tolerance of 1e-4 covers my near-apex 6.3e-5, and the 200-window sign check is a good addition.
- 10: CPU limits and the both-ways imputation are right.
- 11: the arithmetic now checks: Σ = 267, and the formula gives 60.6, then 57.2 after L1 and 54.3 after L2. The pilot is inside the cap.
- 12: the six strata are right.
- 13–22: closed. The percentile indices v₄₉ and v₁₉₅₀ are symmetric.

### Must fix before v2 is put in force

**R1. The many-look offset cancels the blur it is meant to keep (§7 line 193, §8.1 line 216, §8.2 headline 3, §11 line 333).**
- With shared draws, O_X^a = x_X + ν_a and O_Y^b = x_Y + ν_b. So ½[(O_X^a − O_Y^b) + (O_X^b − O_Y^a)] = x_X − x_Y **exactly** for M3, a mean height and therefore linear in the noise. It cancels to second order for M4 and M5.
- "Cross-draw, so the blur does not cancel" is therefore false. μ and its interval are the same at σ = 0.1 as at σ = 0, so "OFFSET" at a tenth says nothing about what many looks *at a tenth* would see.
- The §11 sentence "A test that pooled many cases could still tell them apart" then rests on no number at all.
- **Correction:** add the blur to the many-look test, for example by computing μ with independent noise per label (N2's "|{label}" keys) or by adding s_O²/(units × looks) to its variance. Give in the headline sentence the number of looks a pooled test would need at that σ, for example ⌈(3.24·s_O/μ)²⌉. PM4's "μ excludes 0" part becomes a real prediction only after this.

**R2. At max_step 0.01, V1 will mark M1, M2, M3 and M4 "not validated" (§3.2 line 66, §9.2; predictions PM14 and the motion headlines).**
- By the table above, under v2's own rule (pass on every pair and drawing), only M5 survives for D1 at 0.01. M7 and D2's observables are untested here.
- The motion headline at a hundredth, which predictions98 expects "through M3, M4" at 85%, would then rest on the pair's end bearing alone, the one observable PM9 predicts shows nothing.
- At 0.005, M3, M4 and M5 pass on all six combinations. M1 fails on the symmetric pair, at any step.
- **Decision for the head before in force:** either (a) run D1 at 0.005 and re-cut the budget, or (b) keep 0.01 and say in §2.10, §11 and predictions98 that the ours motion family will most likely rest on M5. For (a), J1 rises from about 75 to roughly 140 CPU-minutes (protocol's figures: tent 127–130 s and sweep 209 s per five windows at 0.005), so the ladder needs L3 and probably L4.
- Separately, M1 and M2 on a symmetric pair are ill-conditioned: "who moves first" is decided by chatter. Either take P1 out of V1 for M1 and M2, or count a tie in the reference within 2·τ_M1 as passing either value.

**R3. F3 fails on the size of a rise, but its justification is about where the pair ends up (§9.1 line 259, §9.1 line 267).**
- The justification says chatter keeps the *separation* within b. The rule tests the *rise* against b instead.
- A genuine push-apart of less than b per record interval, starting from a separation above b, passes F3: at m = 0.01 and r = 1, a bug moving pairs apart by 0.015 rad per record is only "counted".
- **Correction:** FAIL if α_{k+1} − α_k > 1e-6 and α_{k+1} > b (mirrored for D2: a fall that ends below the starting separation with α_k > b). Keep the counting for rises that stay within b. Note too that `flow.run` can exceed the step's reach when `STEP_BOUND_ITERATIONS` is exhausted, so report `bound_exhausted` in F3's table.

**R4. The reading headline cannot be "Convention" in any form while the capped strata are in the run (§7 line 199, §8.1 rule 1, §8.2 lines 225 and 232; predictions reading headline odds).**
- R3 in reversed-records/X and at n = 6 has 5 disjoint pairs, fewer than 10 clusters, so it is capped and can be at best SMALL or INCONCLUSIVE.
- Headline rule 2 then makes the reading headline "Not settled" whenever those strata exist. Only L1 together with L5 removes them, and the expected ladder is L1 and L2.
- So "at σ = 0.1 every headline, including a plain 'Convention', is a live outcome" (line 232) is false for the reading family. Predictions98's 10% + 10% for the convention forms is unreachable.
- **Correction:** either exclude cells capped by rule 1 from headline rule 2 (report them beside the headline), or state that the reading headline can only be "differ" or "not settled" and fix the odds. The first is closer to the intent.

### Minor

- **m1.** F1's chatter tolerance uses "0.6 per radian, the largest sideways pull at contact on record". It is not a bound. Inside the start box I measured the sweep's pull at contact at 0.63 (h 0.65, d 0.5), 0.66 (h 0.75, d 0.55) and 0.69 (h 0.85, d 0.8). Outside it, 1.43 (r 2.0, h 0.5). It was not exercised on my pairs (descent dominated), but compute the bound over the start box per drawing, or use 0.7 for the sweep with a reason.
- **m2.** PC2's "at least one counted rise under D1" is guaranteed by V1's P1 if the F checks of J0's worlds count. Score it on the run's own worlds only.
- **m3.** PM14 is now a likely miss at 0.01 by the table above. That is fine as a prediction, but the head should know it before choosing under R2.

### What I did not check in the recheck

- I did not run P3 or P4 (the keyed random pair and the reversed law), M7, or any part of the reversed law with the package gradient.
- I did not rerun the decision-rule simulations under v2's rules beyond the algebra of R1 and R4.
- I did not check the budget figures of §10.2 beyond the arithmetic.
- My runs were at high load, so their CPU times are not budget evidence.
- The scripts are in the session scratchpad (`v2/runpair.py`, `v2/analyze.py`, `v2/f1.py`, `keys2.py`, `pull*.py`) and are not committed.

REVIEW (recheck of v2): pass with changes (4 findings: R1 many-look offset cancels the blur; R2 V1 strips M1-M4 at step 0.01, head to choose 0.005 or say so; R3 F3 should test the end separation against the band; R4 capped strata make a reading "Convention" unreachable) - put v2 in force only after R1-R4

## Driver review (#99, §12) at e2440b0

```text
tracker:   #99 (build and run; owner ratchet, reviewer starscream). Protocol tracker #98, PROTOCOL.md v3.2.
reviewed:  commit e2440b0 on claude/obelisk-head-2-a53011. Working-tree blobs of the six files equal the
           commit's: rivals.py 75492ae640a5, rival_scoring.py 9983a28fa4e8, run_rivals.py 766a9b1525fd,
           rivals_report.py 2e0c134d8cc2, test_rivals.py bec942ec9b2a, test_rival_scoring.py 2240c0b65466
           (sha256 as in RESULTS). git diff 45aea6b..e2440b0 -- package adds only these four package files.
verdict:   PASS WITH CHANGES. One change is blocking (B1), so pins.txt is NOT written. The run cannot be
           put in force on these blobs.
```

### Verdict

The build follows the protocol closely, and almost everything I checked reproduces. The generators, the key streams, the estimator, the bootstrap, the F checks, V0 to V2, the nulls, K3 and K4, the order, the caps, the CPU limits, the gate and the ladder all match the text as amended by §18. One defect is serious enough to block (B1). When a stratum loses starts, the aggregator can drop it from the headline altogether, and the headline can then say "Convention at this precision" while that stratum is INCOMPLETE. §8.3's T4 forbids exactly that outcome, and the run is likely to meet the case. The fix is narrow. After it lands, a recheck of the diff and new NEW blobs are enough. The interacting lists in the candidate are already verified and can be copied as they are.

### Findings, ranked

**B1 (blocking). A stratum that loses starts leaves the headline as "capped".**

- **The mechanism.** `score_cell` sets `capped = n_clusters < 10`, where `n_clusters` counts only the clusters that still have units. This is the build reading "Rule 1's cluster count counts only clusters with at least one unit". `aggregate` then drops every capped cell from headline rules 2 to 5.
- **Who loses cells this way.** Three cases:
  - a stratum of 10 frozen starts that loses one start (the reversed/n2 motion stratum, the three reversed-records/X strata, and the n = 6 strata if L1 does not drop them);
  - a block cut whole by the wall cap, which leaves 0 clusters;
  - R2 or R4 cells in ours-records/X, where fewer than 10 worlds have two moving windows.
- **What the protocol says.** In each case the cells are INCOMPLETE or capped by data, not by design. §8.2 rule 2 sets aside only "cells capped by rule 1 for having fewer than 10 clusters (in this run: R3a, R3b in reversed-records/X and at n = 6, each 5 world pairs)". §8.3 T4 requires "Not settled, never Convention" when one stratum falls below coverage. §10.3 says dropped starts "cannot pick the verdict".
- **Reproduced through the real functions** (`score_cell`, then `aggregate`). I built a 60-world stratum with every cell AGREE, a reversed-records/tent/n2 stratum with 9 of 10 worlds complete, and an hk0.3/n6 stratum with 0 of 10 complete. The six cells of the last two came out INCOMPLETE ("depends on dropped starts", "coverage below 90%"), all capped. The reading headline at σ = 0.1 came out **"Convention at this precision"**, with the INCOMPLETE cells listed only "beside" it.
- **Why K4 misses it.** K4's T4 passes only because `_grid` hands `aggregate` the frozen cluster counts (60), so the table never goes through the counting that the report uses.
- **The case is likely in this run.** By finding M1 below, the J0 barrier can run longer than the ladder projects, so a cap cut of the last blocks is plausible.

*Change.* Decide "capped" for the headline from the stratum's clusters in the frozen plan after the ladder: worlds or starts in `plan`, and for R3 the planned worlds // 2. Never decide it from the survivors. A cell that is INCOMPLETE for coverage, imputation or unresolved windows always counts in rule 2. The verdict-level cap of rules 2 and 3 may stay on the survivors, which is the conservative side. Add a test, and a K4 or selftest case, built through `score_cell` and `aggregate`: one dropped start in a 10-start stratum, and one stratum with no completed world. Both must give "Not settled". This rejects the build reading in its headline use. Under §18.4 the rejection goes to the head; the code change is ratchet's. The script I used is `scratchpad/adv_cap.py`, in this session's scratchpad and not committed.

**M1 (medium; for the head as budget owner, no code change). The J0 barrier's critical path is not in the ladder.**

- **The figures.** The formula counts J0 as 120 CPU-min spread over 5.8 workers, about 22.8 min of wall. The queue cannot start until J0's slowest job ends. In the dry run P4's tent reference took 771.7 CPU-s and its sweep reference was killed at 1,200. Under §18.2 that one job may now run for 2,400 CPU-s, about 40 min by itself.
- **The effect.** Real wall time can exceed the projection by up to about 17 min, more under load. This is the standing startup-accounting point.
- **Why it is not a defect.** The formula is frozen, so this is not a deviation from the text. With the threshold at 105, the pilot and this gap still fit under the 150-minute start cap at measured load. A cut would fall on J4 and J5, which is acceptable once B1 is fixed and harmful while it is not.

**m1 (minor). Stale version labels and cap text.** These strings go into `state.json.gz` and the record, so fix them with B1:

- `VERSION` reads "v3.1" although the caps are v3.2's.
- The module docstring still says the caps are 100/110/120 min.
- The NOT STARTED outcome string says "over 70 minutes".
- RESULTS "How the driver implements §10" still says 100 and 110 min.

**m2 (minor). Short NEW pins pass the gate.** `check_new_pins` uses `startswith`, so a one-character pin passes for any blob that starts with that character (reproduced with a scratch pins file). Require 12 hex characters.

**m3 (minor). F7 cannot fail.** `job_r` hashes the same `places` object three times. F7 holds by construction, because the three readings are taken from one list, and RESULTS should say that rather than report it as a measured check.

**m4 (minor). `pilot` in real mode blocks `run`.** It writes `state.json.gz` into the run folder, and `run` then refuses to start (§16 guard). Do not run `pilot` alone in the real folder, or have it write elsewhere.

**m5 (minor). The draft §11 sentences in `report.json` are incomplete.** They omit parts of the frozen wording: "this does not say the drawings are the same, only that this precision cannot tell them apart under these rules"; the reading-differ "would not select a drawing"; and they show stratum labels. RESULTS writes the final sentences (§12), so this matters only if the drafts are quoted.

**m6 (minor, text). A second pooled count in §2.9.** At ε = 0.7, n = 3, "1 of 60" is also pooled over F1 and F2. F1 alone gives 0 of 60 (reproduced). The §18.5 erratum covers only the 40.

**Note (no change needed).** `HEADLINE_NONE` is a sixth headline outcome beyond §8.2's five strings. It is the right answer when nothing uncapped and verdict-bearing is left, and the head should know it exists. After B1 it should arise only for cells capped by design or not validated by V1.

### What I reproduced (every number quoted)

**The pins.**

- The four NEW blobs and sha256 in `build/pins-candidate.txt` equal the committed files.
- I recomputed all 14 interacting-start lists from the §4.1 stream and the §3.3 metric in my own code, without `rivals.py` and without the FlowCell round trip. Every list, count and number of keys passed over matches the candidate: ε 0.3: n2 298 keys for 60, n3 71 and 100, n5 16 and 17, n6 7 and 5; ε 0.7: 65, 30, 31, 12, 12, 5, 5.
- §2.9: 46 of 60 at ε 0.3, n 2. At ε 0.3, n 3, the count is 34 of 60 on F1 alone and 40 pooled, which confirms the erratum.

**`check`, `selftest` and the tests.**

- `check` PASS: the §3.5 pins, the loader, the interpreter and the module scope. The four NEW files are unpinned, as expected.
- `selftest` PASS (`/usr/bin/python3` 3.9.6).
- The two new test files pass: 54 under `~/.venvs/obelisk/bin/python` 3.14.8 and 54 under `/usr/bin/python3` 3.9.6 via `_load.py`.
- Full suite with the brief's command: 1 failed (the known `test_installed.py::...test_console_example_writes_a_synthetic_reading`), 235 passed, 2 skipped, 38 subtests passed.

**The ladder, by my own formula and not the driver's.**

- §10.2's figures: 88.3 min, no step.
- The dry pilot's means, floored: 94.7, no step.
- Ours at the dry J1 costs (tent 197.8, sweep 265.0, sector 12.0 floored to 116.7) with the dry pilot's other means: 112.1, then L1 108.7, L2 105.7, L3 103.5. The run starts.
- At the old threshold of 70, the v3.1 rows also reproduce: 88.3 down to 62.1, 94.7 down to 62.8, and 112.1 down to 74.4, which would not start.

**Code against text.**

- **D1.** `ours_world` repeats `generate_flow_world`'s loop line for line (the `to_cell` and `from_cell` conversion, one `flow.run` per interval, landed flags). `FlowSetting`'s default max_step is 0.005, and `flow.py` is unmodified.
- **D2.** It is `flow.velocity` with the sign flipped: the floor and ceiling drops, `flow.gradient`, `_step_size`, the `STEP_BOUND_ITERATIONS` midpoint loop, no landing, 20,000 steps per interval, max_step 0.02.
- **D3, D4 and D5.** These follow §3.3 and §3.2: κ, the 4 substeps, the circular mean, the order g1 → h, g2 → d, g3 → θ, the reflection, and the shuffle redraw.
- **Blur.** The shared key carries the dynamic and never the drawing. On the dry J1 outputs, record 0 of the shared draws is identical across the three drawings for all 20 draws. The `|mlook|X` draws differ across drawings and from the shared draws, so the R1 leak of my recheck is closed.
- **Readings.** The readings of ours-records use shared draws 0 and 1.
- **The estimator and the decision rule.** These are as §7 and §8 write them:
  - B is cross-draw only, F is within a drawing, and E = B − F;
  - the bootstrap takes 2,000 resamples and [v49, v1950] under the §7 key string;
  - N_guide and N_looks use (1.96 + 1.28)²;
  - the power is P(|Δ + N(0, s²)| > 2s);
  - rules 0 to 5, the headline order and the five §8.2 strings are verbatim.
- **F3.** The band b = 2m/r_min is taken over records k and k + 1. The check fails only on a rise that ends above b (D1) or a fall that starts above b (D2), and δ > 1e-12 for D3 at n = 2. F1's chatter exception is 1.5b, and `bound_exhausted` is reported.
- **V checks.** V0 compares bit for bit. V1 is per dynamic (§18.1): P1 is excluded for M1 and M2, the near-tie is at 2τ_M1, a step-limit or killed job counts as missing for its own dynamic, and both `V1-BEARING` lines are written. The P4 reference jobs get 2,400 CPU-s and every other J0 job 1,200 (§18.2).
- **The nulls.** N1 and N2 go through the same `reading_cells_for`, `score_cell` and `excess` path as the real cells (R3 included), so a same-index fault in the estimator reaches N1. A misalignment of draws between drawings is caught by F8 for M. For R it cannot arise, because the three readings come from one blurred list.
- **The queue and its controls.** These are as §10.3 writes them:
  - the order is P, ladder, J0 (barrier), then J1, J2, (J6 in the parent once J2 is done), J3, J4, J5, then J7;
  - 6 workers, with RLIMIT_CPU per job;
  - caps of 150, 165 and 180 min from the start of P;
  - imputation both ways, and 90% coverage;
  - a dropped M start leaves both families;
  - a stop kills the running jobs and marks the rest not started (the selftest exercises this).

**The gate (item 7).**

- `run` and `pilot` refuse before any `Run` object, log or output exists, unless `pins.txt` has a REVIEWED line, an IN-FORCE line and matching NEW pins. I tested this on scratch pins files: REVIEWED alone is refused, and commented lines are refused.
- The real mode also refuses if `state.json.gz` or `report.json` exists.
- `--dry` writes only `dry-run-scratch/` (removed and remade), uses the `dry98` prefix for every key (grep finds no hard-coded `rival98` key on the dry path), and both `pins.txt` appends are guarded by `not dry`.

### The build readings (§18.4 and RESULTS)

- **Accepted, the five numerical readings of §18.4.**
  - M5's r̄ as the mean of the two cells' axis distances. This is the literal reading of "the pair's mean axis distance". Pairs that meet differ little from the mean place's distance, and the choice moves B and F alike.
  - M1 and M2 as Euclidean displacement in (x, y, h), with an exact tie to c1.
  - V2's blur key, near-apex pairs, ceiling configurations and 200 sign windows. Two independent σ = 0.01 blurs give a change of exactly the size §9.2's tolerance is justified by.
  - R3's pairing order.
  - C1 per dynamic, at σ = 0, on moving and resolved windows.
- **Accepted, the software readings,** except one.
- **Rejected in its headline use: "Rule 1's cluster count counts only clusters with at least one unit"** (B1). It may stay for the verdict-level cap.

### Pins

`pins.txt` is not written, because B1 is blocking. `build/pins-candidate.txt` is correct for the committed blobs at e2440b0. After B1 and m1 are fixed, regenerate it. Only the NEW lines of the changed files should differ, and I will write `pins.txt` with the REVIEWED line on a recheck of that diff. The recheck should also confirm the new K4 or selftest case.

### What I did not check

- I did not rerun `run --dry` (about 30 min). The paths that changed since the dry run are covered: the selftest covers the V1 split, the floors and the ladder; the dry re-score covers the report; and the P4 limit uses the same `Job` path as every other limit, by inspection. A dry run after the B1 fix is advisable but not required.
- I did not run V1 on P1 to P4, the real pilot or any simulation beyond reading the dry outputs. No timing here is budget evidence.
- I did not check `predictions98.md`, did not reimplement the S1 to S9 reports, and did not check J7's cost at full scale or the bootstrap's actual coverage. N2 measures the coverage in the run.
- I did not check the false-stop rate of N2's 10% rule on about 54 motion cells, which are correlated across pairs and σ.
- My adversarial and arithmetic scripts (`interact.py`, `ladder.py`, `adv_cap.py`, `gate.py`) are in this session's scratchpad and are not committed.

REVIEW (driver review #99 at e2440b0): pass with changes (8 findings: B1 blocking, a cut or start-dropped stratum leaves the headline and can yield "Convention"; M1 the J0 barrier is outside the ladder; m1-m6 minor). pins.txt not written; recheck the B1 diff before pinning.

## Recheck at 0c4ebd3 (#99)

```text
tracker:   #99. Diff e2440b0..0c4ebd3 of rival_scoring.py, test_rival_scoring.py, run_rivals.py and
           rivals_report.py; RESULTS "Driver-review fixes"; build/pins-candidate.txt. PROTOCOL §18.7 is the head's.
verdict:   PASS. pins.txt written from the candidate, with a REVIEWED line and no IN-FORCE line.
```

- **B1 is fixed.**
  - `score_cell` now sets `capped` from `planned_clusters`. `rivals_report.py` passes the plan's count after the ladder: worlds for R1, R2 and R4, worlds // 2 for R3, and the frozen starts for M. These are the only two primary callers.
  - `_capped` never sets aside an INCOMPLETE cell.
  - My `adv_cap.py` from the review, unchanged, now gives "Not settled at this precision". A variant that passes `planned_clusters = 10` gives "Not settled" both for one start lost out of 10 and for none of 10 finished. A cell capped by design (R3, 5 planned pairs) still stays aside, and the headline is "Convention".
  - K4's T4 now goes through `score_cell`. With `_capped` swapped back to the old rule (survivors decide), T4 fails. Under the new rule T4 passes, and all of K4 passes.
- **Nothing else in the scoring path changed.**
  - In `rival_scoring.py` the diff touches only `score_cell`'s new argument and its `capped`, `_capped`, `_decide` (which skips the T4 cells already scored through `score_cell`), and T4.
  - `rivals.py` and `test_rivals.py` are unchanged (75492ae640a5, bec942ec9b2a).
  - The other changes in `run_rivals.py` and `rivals_report.py` are labels, messages and sentences, the m2 pin check, the m3 note and the m4 path.
- **m1 to m5 are fixed.**
  - m1: the labels say v3.2, the caps text says 150/165/180, and the NOT STARTED message uses the threshold constant.
  - m2: a NEW pin must be 12 hex characters. My scratch one-character pins are now refused.
  - m3: F7 is reported as holding by construction.
  - m4: `pilot` alone writes to `pilot-only/`, still behind the gate, and no longer blocks `run`.
  - m5: the draft sentences follow §11.
- **Blobs and pins.** The working tree equals 0c4ebd3. The candidate's NEW lines match the committed files: rivals.py 75492ae640a5, rival_scoring.py 12164f9b8888, run_rivals.py 846731a018b8 and rivals_report.py 0078946c22f5 (sha256 as in RESULTS). My independent recomputation of the 14 interacting lists still matches, and the INTERACTING lines are unchanged from e2440b0.
- **Checks and tests.**
  - `check` PASS and `selftest` PASS.
  - The new tests pass: 57 under the venv's Python 3.14.8 and 57 under `/usr/bin/python3` 3.9.6.
  - Full suite: 1 failed (the known `test_installed.py`), 238 passed, 2 skipped, 38 subtests passed.
- **The gate reads the new pins.txt.** NEW pins are clean, there are 14 interacting entries, REVIEWED is present, and the only remaining problem is the missing IN-FORCE line.
- **m7 (new, minor, not blocking).** These are drafts, and RESULTS writes the final sentences after the run:
  - The "Not settled" draft sentence now takes its bound and N_guide over every open cell, including cells capped by design and set aside from the headline. It should exclude those.
  - The reading "differ" draft gives B, which includes the blur floor, as the "rate of stretches".
- **Not checked.** I did not rerun the dry run, and I ran no simulation.

REVIEW (recheck at 0c4ebd3): pass. pins.txt written (REVIEWED, no IN-FORCE); one minor finding (m7, draft sentences only).

## Review of the run with recount (#99) at 6c2e960

```text
tracker:   #99 (PROTOCOL v3.2 §12, "reviewed by starscream with a recount"). Reviewed at commit 6c2e960 on
           claude/obelisk-head-2-a53011: run outputs as committed at 93d472e (out/ 521 files, state.json.gz, pilot/,
           run.log, run-stdout.txt, pins.txt, report.json, report.md), RESULTS.md "Run" as committed at 6c2e960.
verdict:   PASS WITH CHANGES. Every headline, cell and check I recounted reproduces. All four headlines are
           "The drawings differ observably at this precision". Two plain sentences in RESULTS need correcting
           before they go to Will (findings 1 and 2). The reading-at-a-tenth headline rests on worlds where the
           software's height limit holds cells in place.
method:    my own scorer (scratchpad recount/recount.py), written from PROTOCOL §5-§8 and the build readings
           pinned by §18.4. It does not import rival_scoring.py or rivals_report.py. All runs used
           /usr/bin/python3 3.9.6. The worktree's run folder is untouched except this section.
```

### What I reproduced

**Every primary cell.** I recounted 1,008 primary cells from out/ and state.json.gz: 60 under our rule, 48 under the reversed rule and 900 reading cells (15 strata × 5 observables × 4 blurs × 3 pairs). For each cell I computed B, F, E, the 2,000-resample cluster bootstrap interval on the frozen key `rival98-boot|{obs}|{stratum}|{pair}|{sigma!r}`, N_guide, the verdict, both k020 imputations, the coverage rule, the unresolved-windows rule and the final verdict. All 1,008 match report.json exactly: E, B, F, both interval ends to 1e-12, N_guide, and every verdict including INCOMPLETE.

**The headlines (§8.2).** Capped cells are set aside by planned clusters after the ladder (§18.7).

| headline | DIFFER cells (mine = report) | headline |
|---|---|---|
| motion, a hundredth | 16 (ours: M1 ×2, M3 ×3, M4 ×3, M5 ×2; reversed: M4 ×3, M5 ×3) | differ |
| motion, a tenth | 11 (ours: M3 tent–sector and sector–sweep, M4 sector–sweep; reversed: 8) | differ |
| reading, a hundredth | 31 (bounded confidence: R3 ×5; drift: 22; reversed-records: R2 ×4); 36 capped beside it | differ |
| reading, a tenth | 2 (R2 reversed-records/sweep/n2, tent–sector and sector–sweep); 36 capped beside it | differ |

"The drawings differ observably at this precision" is confirmed four times. No DIFFER cell changes verdict under either imputation of k020. Rule 0 is not triggered: motion 0 of 27 cells at each blur, reading 0, 0 and 1 of 225 cells. The report's motion count of 30 includes M7, which bears no verdict; this makes no difference.

**The numbers RESULTS quotes**, all reproduced:
- **Motion.**
  - M3 sector–sweep at a hundredth: E 0.872 [0.739, 0.965], N_guide 2. At a tenth: 0.117 [0.070, 0.174], N_guide 14.
  - M3 tent–sector at a tenth: 0.076 [0.046, 0.109].
  - Pairs settle about 0.09 lower under the sweep than under the sector. Without blur the mean difference is +0.0915. The many-look offset at a hundredth is +0.0908 [0.069, 0.112]. μ is −0.066 for tent–sector and +0.025 for tent–sweep. N_looks is 297 for M3 tent–sweep and 18 for sector–sweep at a tenth.
- **Reading.**
  - Drift, n = 2, R1 sector–sweep: B = 0.320 without blur, so 32 of 100 stretches. At a hundredth E is 0.187 [0.143, 0.230].
  - Reversed-records/sweep R2: 0.72 and 0.67 without blur. At a tenth E is 0.120 [0.070, 0.180] and 0.130 [0.070, 0.190], with F 0.445 and 0.425.
- **INCOMPLETE cells: 158.**
  - 143 depend on k020: 18 in ours/n2 and 125 in ours-records. By observable: R1 31, R2 30, R4 27, R3b 22, R3a 15, M2 7, M1 4, M5 4, M4 3.
  - 15 are hk0.3/n5 at σ = 0. There, 17 of 60 moving windows are unresolved. 16 of the 17 change by exactly 0: 8 under all three drawings, 4 under the tent and the sweep, 4 under the sweep alone. They lie in F1 k002, k006 and F2 k003, k004.
  - The imputation table (108, 20, 5, 3, 3, 2, 2) and "97 kept: 31 DIFFER, 6 SMALL, 60 INCONCLUSIVE" are exact.
- **Ladder and budget.**
  - The ladder formula with the floored means gives 109.03, 105.61 and 102.67 minutes, so L1 and L2 apply.
  - Job CPU is 358.4 min. By block: P 22.5, J0 98.1, J1 146.8, J2 23.2, J3 60.1, J4 7.6.
  - Wall time is 4,767 s (79.5 min). J0 ended at 1,950 s and J6 ran at 3,791 s.
  - Ours sector jobs averaged 7.17 CPU-s. Every CPU limit matches §10.3 and §18.2 (P4 references 2,400 s). No DONE job exceeded its limit, and the last job started at 75.8 min.
- **Secondary reports and predictions.**
  - S7: drift pooled 143 of 214 = 0.668.
  - S9: 43 of 46.
  - S5: the means and shares at σ = 0.
  - S2: rival R1 shuffled against unshuffled, largest 0.083.
  - PR1, PR3, PR4 (16 UNINFORMATIVE, 11 INCONCLUSIVE), PR9, PR10 and PR11: every value quoted.
- **V1**, recomputed from the J0 files. Under D1, M1–M5 pass on P1–P3 at 0.005 against 0.0025. The largest differences are M3 2.7e-4 and M4 4.7e-4. Under D2 only M7 fails on P4 (tent): [3, 4] at 0.02 against [never, 4] at the reference. The largest D2 M4 difference is 6.1e-4.
- **C1 under reversed: 66/150 = 0.44**, against a key share of 22/50. For ours see finding 3.
- **N2, reading:** 90 cells reproduced exactly, with the same intervals. 2 have their upper end below 0, 0 their lower end above 0, and none is DIFFER.

**Inputs regenerated from the frozen key streams** (my own code, not rivals.py), item 5 of the brief:
- **Starts.** Record 0 of all 497 J1–J4 worlds equals `rival98-start|…` (§4.1) to 2e-15.
- **The rivals.** All 264 bounded-confidence worlds (§3.3) and all 132 drift worlds (`rival98-null|…`) are reproduced to 4e-15.
- **Blur.** All 6,060 shared blur draws (`rival98-blur|…`) and all 6,060 independent many-look draws (`…|mlook|{X}`) are bit-identical.
- **Shuffles.** All 497 shuffle orders match.
- **Gaps.** I recomputed the gaps of 20 sampled worlds with the pinned `regions.drawing_gap`, including the §5.2 projection and the §3.4 settings: 360 noise-free and 1,440 blurred. All agree to 1e-24.
- **Our rule.** Two worlds rerun through `generate_flow_world` at max_step 0.005 match to 2e-13: k015 and k020 under the sector.
- **Steps and pins.** Every ours job ran at max_step 0.005 and every reversed job at 0.02. The package blobs, the loader and the four NEW blobs equal pins.txt, and no package or driver commit lies between 0c4ebd3 and 6c2e960.
- **The reports.** Between 93d472e and 6c2e960 only RESULTS.md changed in the run folder. Rerunning the frozen `rivals_report.py` on an export of 6c2e960 reproduces report.json and report.md. The only differences are `outcome_at_scoring` (null in the committed file, because J7 runs before the outcome is set) and the timing fields.

Nothing in the stored outputs was produced by a key, count, step, limit or cap outside v3.2.

### Findings, ranked

**1. (Medium) The reading-at-a-tenth headline rests entirely on worlds where the software's height limit holds cells in place. RESULTS.md lines 344 and 346 do not say so.**
- **Where the cells are.** The only two DIFFER cells are R2 in reversed-records/sweep. In all 10 of those worlds, at least one cell is within 0.004 of the package's ceiling h_max = 0.999 by record 2 of 0–5. In 6 of the 10 worlds both cells reach it by record 4. Once a cell sits there, the tent's and the sweep's change per stretch becomes nearly constant: in k001 the tent changes by −0.083 and the sweep by −0.25 in each of the last four stretches (in k000, in each of the last three). The sector's change keeps growing.
- **Why that matters for this question.** "Which of two stretches shrank more?" therefore compares stretches before and after cells pile up at a simulation boundary. Some pairs involve only stretches with cells at the ceiling. In those, the tent's ordering is a near-tie: 5 of 6 pairs differ by less than 2e-3.
- **Without the reversed rule.** If the reversed rule's strata are removed, reading at a tenth would read "Not settled at this precision", with no DIFFER cell. The other three headlines would still be "differ": 10, 3 and 27 cells.
- **What the protocol foresaw.** §2.11 (PROTOCOL line 56) named the ceiling a simulation choice and dropped end heights under the reversed rule. It did not foresee readings taken against the ceiling.
- **Status.** The verdict stands by the frozen rules. Calling it the "thinnest" headline (line 346) is right, but the reason is wrong: it is not only that it rests on two cells of a 10-world stratum.
- **Change.** In the plain sentence, say that the difference appears only in worlds where the reversed rule had pushed cells up against the height limit the software sets, and that this run does not show it without that limit. The head should not report the reading-at-a-tenth result to Will without that qualifier.

**2. (Medium) The plain sentence for reading at a hundredth (RESULTS.md line 340) leaves out part of what carries the headline, and states as settled agreement something the frozen rules mark INCOMPLETE.**
- **What it says.** "Under our rule and under bounded confidence, the three drawings gave the same answer in every stretch."
- **That is true only for "did the region shrink?" without blur.** Under bounded confidence the drawings DIFFER at a hundredth on "which of two separate worlds shrank more": R3a hk0.3/n2 sector–sweep, and R3a and R3b hk0.7/n2 tent–sector and sector–sweep, E 0.13–0.27. Under the reversed rule they DIFFER on "which of two stretches shrank more": four R2 cells, E 0.08–0.63. Nine of the 31 cells carrying the headline go unmentioned.
- **Our rule is INCOMPLETE there.** Every R1 cell in ours-records is INCOMPLETE because it depends on k020. This is the same reason PR7 is "not scoreable" (line 582).
- **Sensitivity, outside the protocol.** k020's finished tent and sector worlds show the three drawings agreeing in all 5 stretches. The sweep world does not exist.
- **Change.** Name the other questions on which the drawings differ under bounded confidence and the reversed rule. Say "in every stretch of the 23 of 24 worlds that finished; the run cannot settle it for our rule". The bullets also use the package names alone ("sector against sweep", line 339). The frozen §11 asks for plain names, so give Will's names, as line 333 does.

**3. (Low) C1's explanation is wrong (RESULTS.md line 463).**
- **What the driver counted.** C1 ours, 176/343, includes the two finished worlds of the dropped start k020 (tent and sector). Removing them gives 172/333 = 0.5165 against the key share 0.5167.
- **Excluded windows.** The excluded shuffled windows are 12 still ones (10 sweep, 2 tent), not "two".
- **Status.** The band [0.25, 0.75] passes either way. The protocol does not say whether checks use a dropped start's finished worlds.
- **Change.** Correct the sentence and state which count was used.

**4. (Low) PM6 should be "not scoreable" under RESULTS' own scoring rule (line 556 against line 566), so the tally at line 599 becomes 16 borne out, 16 failed, 4 not scoreable.** M1 tent–sweep without blur has E = 0.043. With k020 imputed as disagreeing it becomes 0.083, inside the row's [0.05, 0.30], so the dropped start could change the answer. The other E-based rows I checked (PM1, PM2, PM3, PM8, PM9, PR8, PR10) do not depend on k020.

**5. (Low) Small numeric slips.**
- PR8 (line 583): "≤ 0.042 under either imputation". report.json's all-disagreeing imputation gives 0.056 in ours-records/sweep. The row is still borne out, since the threshold is 0.10.
- PR7 (line 582): "about 0.043 in each". The three values are 0.043, 0.042 and 0.049.
- S2 and PR12 (lines 522, 587): 0.084 should be 0.083 (0.367 − 0.283).

**6. (Next version) The unresolved-windows rule (§5.2) caught exact zeros, not unresolved numbers.** In hk0.3/n5, 16 of the 17 "unresolved" windows change by exactly 0 under at least one drawing. That made 15 cells INCOMPLETE at σ = 0, all of that stratum's reading cells. RESULTS says the moving cell was covered by another cell's region; I did not verify that. R1 already has the value 0. A next version should score an exact zero as 0 and keep the 1e-6 rule for nonzero changes below resolution.

**7. (Next version) Run cost.**
- **A slow tail under the sweep.** The ours sweep jobs ran k003 at 1,122 CPU-s (94% of the limit), k006 at 881, and k020 killed. The imputation guarded the headlines this time. A next version should raise the ours-sweep limit or report each start's cost class in advance.
- **The floors cut too much.** The floors (ours sector 116.7 s against 7.2 measured) pushed the projection to 102.7 min against 79.5 actual. That cut the n = 6 strata and half of n = 5 on a budget that could have carried them. The floors were conservative, as §18.3 intended, but a next version should floor per kind against measured dry-run costs.
- **The barrier.** M1, about 11 min, is confirmed.

**8. (Next version) No check ties a stored gap to its drawing label.**
- **Adversarial case.** In an export, I swapped the sector and sweep gaps in one drift world (`J2-null-F1-n2-k000`) and reran the frozen report. Every check still passes, no stop occurs, the four headlines are unchanged, and 8 cells change silently.
- **What protects this run.** Only the independent regeneration above: keys, dynamics, blur, and gaps recomputed for 20 worlds. F7 "holds by construction" covers the records, not the gaps.
- **Change.** A next version's J7 should recompute a keyed sample of gaps from the stored records.

**9. (Context, no change) The motion difference is three different made-up laws, not a drawing seen.** Under our rule, each drawing defines its own gradient flow. That end places differ between drawings without blur (M3 E = 1.0) follows from the equations. The informative quantities are the size (about 0.07–0.09 of the cone's height) and how much blur it survives. predictions98.md wrote the direction down first ("lowest under the sweep, highest under the sector"; PM1–PM3) and S9 bears it out (43 of 46 cells). The standing check is met. The frozen sentence "If cells really moved by our made-up rule" carries the scope.

### Plain sentences, W-051 and "never meant" (item 6)

- **Motion sentences.** Both (lines 333 and 335) follow §11's frozen wording, with the numbers filled in and the "would not mean" clause kept.
- **Reading sentences.** At a hundredth (lines 337–342) the sentence keeps the frozen "clearest case" wording; see finding 2. At a tenth (line 344) RESULTS rightly drops the frozen "did the region shrink?" framing, because R1 does not carry that headline; see finding 1.
- **INCOMPLETE sentence.** It follows the frozen form. RESULTS' correction of the driver's draft (lines 356–363) is right: J2 360/360 and J4 36/36 completed.
- **"Never meant."** The paragraph (line 354) is §11's verbatim. It stays consistent with W-053 ("Still don't know": containment reopened), because it presents containment only as a property of the three built drawings.
- **W-051 and W-031.** Nothing in RESULTS favours or selects a drawing. "This run favours no drawing" is accurate under W-051 ("Favored only"): the run measures disagreement, not which drawing is right. The tent stays the working default under W-031. Nothing is presented as adopted, approved or verified beyond what the logs show.

### What I did not check

- **Secondary reports.** S1, S3, S4, S8 and §15.2(b)'s selection departures were not recounted.
- **Nulls.** I did not recount N2's motion cells (54, including M7) or N1's 192 cells. I recounted only N2's reading cells.
- **Checks read, not rerun.** K3 and K4 were read from report.json; I did not rerun the selftest. F1–F4, F6, F8 and F9 were read from the per-job entries and report.json, not recomputed. F5 was compared through the pins' interacting lists.
- **Simulations.** I reran two ours worlds, both under the sector. No ours tent or sweep world and no reversed world was rerun, because of cost.
- **Gaps.** Recomputed for 20 sampled worlds, not all.
- **The zero windows.** Not checked that the moving cells were covered.
- **Not rerun.** pilot/pilot.json beyond the log's means, the tests (no code changed since my recheck at 0c4ebd3) and the dry run.
- **My scripts** (`recount.py`, `compare.py`, `analyse.py`, `inputs.py`, `gaps.py`, `flowcheck.py`) and the export are in this session's scratchpad and are not committed.

REVIEW (run with recount #99 at 6c2e960): pass with changes (9 findings: 1 and 2 medium, plain sentences to correct before Will sees them; 3–5 low; 6–8 for a next version; 9 context). All 1,008 primary cells and all four "differ" headlines reproduced exactly.
