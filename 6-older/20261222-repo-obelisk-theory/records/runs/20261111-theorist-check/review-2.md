# Review 2 of the theorist's check: groups T3, T4, T5 (tracker #163)

Agent-written 2026-11-11 by `starscream` (independent reviewer), as a subagent of the worker session on branch `claude/activation-l2-answer-0de6a4`. This review adopts nothing and approves nothing; approval is Will's alone. A second reviewer covers T1 and T2.

**Version reviewed.** The run folder is uncommitted by design, so the review is pinned by hash. I ran `shasum -a 256` at the start and again at the end; all nine match the brief:

```
092028d43c76d57cadf6668e2e5f607a6f7bc956c2b62cbc7d9e851773dae383  RESULTS.md
b545c40ab91841cb0a867dc120181187c85828bf4b799fbe4805dd416050b337  brief.md
a669718413e98b944214d068de739c1aff819ba5191a6da0fc4214b4d8f3aea3  leancheck.sh
990893d136c7a4a5fabd05ba5361144db38c657483fd097ddddbc0a23f7c5988  T3-store-memory-medium.md
a5030c58d529b6e7ab73ac418a170976120a497559d14b3c152601808f8cc9fa  T4-balanced-laws-and-loops.md
eacc129f2ddf7ca82a5934c01279df907247960f63ad9bccce16e4bae294cb80  T5-waves-inside-cone.md
360206607a9b95380d317ef37b78123e35ee23ce1a5be4e53be8de2a34c160c9  lean/T3_StoreMemoryMedium.lean
34bf24c778c0c353690a39d08cda09412115f367d0ce083b7e46e1502d8828d2  lean/T4_BalancedLoops.lean
684250f4e0762bf6574f8278123446b542a044235eb72950e43da6ae4bcfc148  lean/T5_WavesInsideCone.lean
```

Scripts run: `t3_checks.py` `1c838cfa…d36688`, `t4_checks.py` `23936e63…cfa72a`, `t5_checks.py` `4296f10e…5072`.

**Records read.** Branch `claude/session-e13cf057-20261111`. It moved while I worked: `f0717439` when I started and `d5b01b11` when I read the records. The main checkout is on that branch at `d5b01b11`. The twelve modules involved are byte-identical at `c2a9ea2e`, at `d5b01b11` and in the main checkout: `DriftDiffusion`, `DriftDiffusionConvergence`, `BalancedOrDriven`, `RecordSharpenings`, `InteriorStore`, `CoupledMemory`, `MediumWalk`, `WaveOnLattice`, `FieldReadings`, `SurfaceBook`, `CastGeometry` and `PlaceLattice`. The records read were C-043, C-046, C-049, C-050 and C-051 (the relevant lines). Worktree HEAD is `200810e2`.

## Verdict: pass with changes (10 findings)

The builds are clean and the Lean statements say what the reports say, with the exceptions below. I found no compiling proof of a wrong statement. I found no hypotheses that cannot hold together or that hold only trivially, except where a report already says so. The findings concern how RESULTS.md words its claims. In some places it claims more than the Lean or the paper proof gives (findings 1 to 5). In others it drops a caveat that the reports carry (findings 6 to 10).

## Findings, most serious first

**1. "The cone's own grid of places" is the records' worked example: one half-plane, cut at separation 1 by choice. C-043's open line is not closed.**
- *Claim.* The RESULTS T5 row reads "The same on the cone's own grid of places — NEW, TRUE: on the triangular grid the records use". Section 3 says "C-043's 'not proved on the cone's own region' has a candidate proof here on the records' triangular grid". Section 2 item 8 says the same.
- *Evidence.* `InSlice N i j := i ≤ N ∧ j < N ∧ N ≤ i + j` (T5 line 64) is exactly the index set of `LinkedPlaces.SliceIx N` (`PlaceLattice.lean` line 212), and `sliceIx_split` carries the result to that type. So the grid is the records' own, as T5 says. But `PlaceLattice.lean` lines 45–49 state: "The grid's extent is a choice. `sliceGrid` stops at separation 1 from the axis … It is the extent of this worked example, not an edge of the space". Line 43 adds: "A cone-aligned grid in all directions around the axis is not built here." The cells' own region (T5 §6, from `IsCell`) has unbounded axis distance and every direction. C-043's open line is "the wave law on the cone's own region with its boundaries". That covers the region with its boundaries, and it may also cover the walk's recurrence (item 4), not only the static rule ⇔ split of item 1.
- *Correction.* Replace "the cone's own grid of places" and "the triangular grid the records use" with "the records' worked slice grid (`sliceGrid N`, one upright half-plane, cut at separation 1 by choice)". In section 3, write "C-043's open line is narrowed, not closed: rule ⇔ split is proved on the worked slice grid. It is not proved on the unbounded region, round the axis, or for the walk's law with boundaries." (On paper the same up-set argument seems to extend to the region unbounded in separation, but nobody has proved it.)

**2. "Necessity of the ratio condition for all differences" is listed as on paper only. Without a regularity assumption it is false.**
- *Claim.* The RESULTS T4 row lists "necessity of the ratio condition for all differences" under "On paper only", and section 4 lists it with no condition.
- *Evidence.* T4 line 68 makes the argument conditional: "If `log R` is also measurable or bounded on an interval". Without that condition the statement fails. Take a non-linear additive f : ℝ → ℝ (a Hamel-basis solution of Cauchy's equation) and set G(d) = e^{f(d)/2} > 0. Then R(d) = e^{f(d)} is multiplicative, so the triangle condition of `triangle_diff_iff` holds for every a and b. Every finite set of places is balanced against π_i = e^{f(Φ_i)}, because f(Φ_j − Φ_i)/2 + f(Φ_i) = (f(Φ_i) + f(Φ_j))/2 is symmetric. Yet G(d) = G(−d)e^{βd} fails for every β.
- *Correction.* Write: "necessity of the ratio condition for all differences, given a regularity assumption on G (measurable, or bounded on an interval), on paper. Without that assumption it is false."

**3. The memory example's "needs non-negative gain" correction depends on admitting negative hardness and negative sending.**
- *Claim.* The RESULTS T3 row says "CORRECTED: needs non-negative gain (a counterexample without it)", and section 2 item 11 repeats it.
- *Evidence.* The witness `negative_gain_rest` is (ρ, e) = (−1, −2) with γ = −3, κ = 1, λ = 4. I checked it by hand: ρe = 2 and `answer` = −3·2/3 = −2 = e; `plainRate` = 1·(−2)·2 − 4·(−1) = 0. It is a rest, but at negative hardness and negative sending, and T3 itself calls it "off the meaningful region". On the region ρ ≥ 0, e ≥ 0, a negative gain gives only silence, because `answer` ≤ 0 forces e = 0 and then λρ = 0. I proved this in scratch Lean (`neg_gain_meaningful_only_silence`, below). T3 line 114 offers the alternative "or restriction to e ≥ 0"; RESULTS drops it.
- *Correction.* Write: "needs γ ≥ 0, or the states restricted to non-negative hardness and sending. The counterexample is a rest at negative hardness and sending; on the meaningful region no correction is needed."

**4. Stability "to small disturbances" does not rest on Lean. Lean proves the determinant and trace signs only.**
- *Claim.* The RESULTS T3 row says "the upper state is stable and the lower a saddle to small disturbances; silence is stable to small disturbances at every gain". Its "On paper only" column lists only "attraction from large disturbances". Section 3 offers C-049 "stability at every speed ratio".
- *Evidence.* `upper_stable_lower_saddle` and `silence_det_trace` are sign statements about det and trace of a 2×2 matrix built from the partial derivatives. `silence_partials` gives only the four partial derivatives. T3 lines 115 and 137 say that the step from these signs to stability (the linearisation theorem) and the full derivative at silence are not in Lean. `answer` has a corner at ρe = 0, so at silence the argument needs the paper bound |g| ≤ γ|ρ||e|. The paper argument is sound: f = Ax + O(|x|²) with A Hurwitz gives local asymptotic stability.
- *Correction.* Add to "On paper only": "that these signs give stability (or a saddle) to small disturbances, by the linearisation theorem (cited); at silence only the partial derivatives are in Lean". In section 3 write "linear-stability sign conditions at every speed ratio".

**5. The "On paper only" column lists items that are proved nowhere.**
- *Evidence.* Two T4 rows list "equality with the transport distance" and "existence of continuous-time solutions" under "On paper only". T4 says the first "is **not proved**" (line 165: it needs Kantorovich–Rubinstein duality and min-cost flow). It says the second is "assumed, not constructed" (line 113). The topology row's "the last step about the circle" understates what is off Lean. T5 line 119 also leaves out of Lean the continuity of the deformation and the polar homeomorphism R ≅ S¹ × Q.
- *Correction.* Move the first two to section 4 ("not proved") and leave the column empty for those rows. Topology row: "the polar homeomorphism, continuity, and the homotopy type of the circle".

**6. The change of units: RESULTS drops the caveat that the re-expressed law is not of the record's form.**
- *Evidence.* I re-derived it by hand. netFlow k u i = Σ_j (k j i u j − k i j u i). With u_j = c_j w_j, this gives Σ_j (c_j k j i w j − c_i k i j w i) = netFlow (k̂) w i, where k̂ i j = c_i k i j (`netFlow_unit`). So RESULTS' sentence is right: each rate is multiplied by its sending place's factor, and the ratio k̂_ij/k̂_ji changes by c_i/c_j. Two caveats are missing from RESULTS. First, the law for w is c_i·dw_i/dt = netFlow k̂ w i, which is not a law of the record's form unless all c_i are equal (T4 line 44). Second, the loop products themselves are multiplied by ∏c(p_t) (`loop_unit`); only their equality and their ratio are unchanged.
- *Correction.* Add: "the loop products are each multiplied by the same factor, so their equality and ratio are unchanged. The re-expressed law carries the unit in front of the change and is not of the record's form unless the units are equal."

**7. The "decreasing quantity" never rises, but it can stay constant away from the settled pattern.**
- *Claim.* The RESULTS row says "TRUE, and stronger than stated".
- *Evidence.* `relEnt_antitoneOn`, `relEnt_flowStep_le` and `relEnt_flowRun_antitone` prove non-increase only. They assume a positive settled pattern v, positive amounts, non-negative rates and (for the step) τΣk ≤ 1. In continuous time they also assume a positive solution, which RESULTS does say. At the boundary step, a permutation law keeps the quantity constant for ever, even for a balanced law. I proved in scratch Lean that the two-place swap at τ = 1 is a pure permutation (`swap_step_permutes`), so Σu log u is unchanged. The one-way ring behaves the same way. `relEnt` is unnormalised and can be negative when the totals differ; T4 says so.
- *Correction.* Write: "TRUE in a broader scope (no balance needed), as non-increase only. It can stay constant at the boundary step. Assumes a positive settled pattern and positive amounts."

**8. "Any period": the one-way ring is driven only for n ≥ 3, and "not before" is shown from one start.**
- *Evidence.* `onewayRing_not_balanced` is stated for `Fin (m + 3)`. For n = 2, `onewayRing 2` is the balanced swap. For n = 1, its only rate is a self-loop, and the step does nothing. `onewayRing_not_before` uses the start that is one unit at place 0. A driven law with a period-2 orbit exists (the ring of four from (1, 0, 1, 0)) but is not in Lean. T4 says n ≥ 3; RESULTS ("returns after exactly n steps") does not.
- *Correction.* Write "every period n ≥ 3, from a one-place start". In section 3, write "C-050's 'periods other than three' can be narrowed to periods ≥ 3 being proved".

**9. `lead_counterexample_triangle` is arithmetic only. The statement "balanced against nothing" is C-051's theorem.**
- *Evidence.* The theorem states `2*2*1 = 4 ∧ 1*1*3 = 3 ∧ (…) ≠ (…)` (T4 lines 376–380) and never mentions `Balanced`. The balance statement is `diffRate1_balanced_eq_zero` in `RecordSharpenings.lean` (line 827): every pattern the law balances against is zero. T4 cites it. I checked the numbers by hand: G(1)G(1)G(−2) = 2·2·1 = 4 against G(−1)G(−1)G(2) = 1·1·3 = 3.
- *Correction.* In the RESULTS row, name C-051's `diffRate1_balanced_eq_zero` as the Lean statement that the law is balanced against no positive pattern. Name `lead_counterexample_triangle` as its arithmetic only.

**10. Small differences between the reports and RESULTS, and one residual build-provenance point.**
- T5's first candidate has the report verdict "TRUE WITH CORRECTION (review-A 1, applied)", but RESULTS says TRUE. RESULTS also omits T5's caveat that the signature-feature vocabulary was not checked (source not opened).
- The "same in a stepped law" and "with loss" rows rest on stepped laws that are not on file. Say "if this stepped law is added", as T3 does.
- `RecordSharpenings.lean` in the main checkout was modified at 21:01:24, 54 seconds after its `.olean` (21:00:30). Its last commit is `7799c39f` (21:06). I could not rebuild without `lake`. Every declaration T4 uses from it exists in the source with the statement I read, and T4 compiles against the built library. The residual risk is small but not zero.

## The paper-only proofs (point 2 of the brief)

- *Necessity of the ratio condition.* Correct only with regularity (finding 2).
- *The continuous law with loss, where order matters.* Complete and correct. Light on [0, 1] then none gives ρ*(1 − e^{−θ})e^{−λ}; the reverse gives ρ*(1 − e^{−θ}). The floats 0.3141 and 0.5179 match κ = I = 1, λ = 1/2 (θ = 3/2, ρ* = 2/3).
- *The last topological step.* Complete for the cell domain as the Lean defines it. `Place.direction : Real.Angle`; h ∈ [0, 1] with h < 1 for cells, so height 0 is included. The surface is included (`1 − h ≤ r`), and axis distance is unbounded. Cells are off the axis (r ≥ 1 − h > 0), so polar coordinates give R ≅ S¹ × Q. The homotopy H_s(h, r) = ((1 − s)h, (1 − s)r + s) stays in Q, since r′ + h′ = (1 − s)(r + h) + s ≥ 1, and it fixes (0, 1). So R deformation-retracts onto a circle: one loop, no higher holes. The rest is standard.
- *Whether the split among patches is readable.* Correct as an example under its stated added assumptions (constant cast, store law linear in the store, share sent back equal to the store). The value-and-slope determinant is k₁k₂(μ₁ − μ₂), as stated. It is correctly labelled an example and not a result.

## Limits (brief.md)

None is breached. Nothing is read as activation or measured. The entropy-production quantity is introduced as "an added quantity from another field's accounting", and calling it upkeep, cost or work is attributed to that field. The density line and the held items are mentioned only in the not-claimed list. Each law used (the two-speed place law, the stepped laws, varying light) is labelled as added, except as noted in finding 10. Nothing is built on a pairing or an angle from A. There is no market claim. Lean is described as verifying the stated proofs only, and section 3 is worded as proposals.

## Adversarial test (scratch only)

The file is `/private/tmp/claude-501/-Users-will-Developer-obelisk--claude-worktrees-activation-l2-answer-0de6a4/d37b11a3-31a7-46dc-a3c4-cd0d14939ba2/scratchpad/lean/Adversarial.lean`, compiled with `leancheck.sh`: exit 0, axioms `[propext, Classical.choice, Quot.sound]`. It contains:
- `neg_gain_meaningful_only_silence`: for γ < 0, λ > 0, ρ ≥ 0 and e ≥ 0, a rest of the memory pair is silence (finding 3).
- `swap_step_permutes`: the two-place swap at τ = 1 is a permutation, so the relative entropy to the even pattern stays constant (finding 7).

## What I checked

- **Builds.** I re-ran all three files through `leancheck.sh`. All exited 0 with no `error` lines. T5 has one deprecation warning (`dif_pos`); T3 and T4 have none.
- **Axiom lines.** The `#print axioms` lines number 70 (T3), 68 (T4) and 37 (T5). Every one is exactly `[propext, Classical.choice, Quot.sound]`; none reads "does not depend". Every theorem in the three files has an axiom line, so every theorem named in RESULTS' three tables has one.
- **Gaps.** The sources contain no `sorry`, `admit`, `native_decide`, `axiom`, `unsafe` or `extern`.
- **Scripts.** `python3 -I` on the three check scripts gave T3 `ALL PASS` (47 PASS), T4 "all checks passed" (49 PASS) and T5 `ALL T5 CHECKS PASS`. All exited 0 and wrote no files.
- **Statements read against the records' definitions.** `netFlow`, `flowStep`, `Balanced`, `Settled`, `Connected` (`ReflTransGen` of `0 < k i j`, which is connected in the direction of flow), `stepWeight`, `stepTable`, `flowRun_tendsto_any`, `exists_small_step`, `settled_not_balanced_loop`, `balanced_loop_product`, `triangle_balanced_iff_loop`, `plainRate`, `plainRest`, `answer`, `placeRate`, `general_rest_iff`, `step`, `walk`, `downTot`, `SliceIx`, `Place`, `toPoint`, `IsCell`, `Book`, `Run` and `book_balance`.
- **`kolmogorov_iff`.** It assumes non-negative rates, `Connected` and `Nonempty`; it constructs the step itself, so no step condition is hidden. The loop condition ranges over all closed sequences. The pattern is positive. The proof goes both ways. `balanced_two_way` is right.
- **`stores_total`.** It agrees with `book_balance`.
- **Verified by hand.** The change-of-units derivation, the 4-against-3 counterexample, the negative-gain witness, the stepped exits (−1/2, −2/7), the topology, and the C-050 and C-046 record lines. C-050 line 52 says "periods other than three for driven laws"; C-046's assumption line says "symmetric links"; C-051 marks the shared-supply caution "not in Lean". The placement-methods judgment 3 wording matches RESULTS.

## What I did not check

- T1 and T2, and the T1/T2 rows and section 2 items 2 to 7 of RESULTS (the other reviewer has those).
- Whether the built `.olean` files match the sources byte for byte. That would need `lake`, which was not allowed (finding 10).
- The cited theorems: Maas 2011, Kantorovich–Rubinstein, Bochner and Fourier uniqueness, Newton's shell theorem, and the linearisation theorem.
- Every T3 helper theorem not named in RESULTS, beyond reading its statement.
- The FINDINGS sweeps and source papers (no web).
- Whether the `t*_checks.py` scripts test what their labels say, beyond running them and spot-reading the outputs.


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** `RESULTS.md`, T3, T4 and T5, frozen by sha256 (tracker #163). The folder was first committed in `b7a8733e`. `RESULTS.md` §5 says all 17 findings are applied, with no recheck mark.

| Finding | State | Evidence at b7a8733e (`RESULTS.md`) |
|---|---|---|
| 1. "The cone's own grid" | closed | Now "the records' worked slice grid", and C-043's open line is "narrowed, not closed". |
| 2. Necessity needs regularity | closed | "given a regularity assumption … Without that assumption it is false". |
| 3. Negative gain | closed | "needs γ ≥ 0, or the states restricted to non-negative hardness and sending". |
| 4. Stability not in Lean | closed | The step from the signs to stability is "by the linearisation theorem (cited)". Section 3 has "linear-stability sign conditions". |
| 5. Proved nowhere | closed | Line 139: "Proved nowhere, on paper or in Lean: the steepest-descent form; equality of traffic with the transport distance; existence of continuous-time solutions". The topology row lists the polar homeomorphism. |
| 6. Change of units | closed | "multiplied by the same factor … not of the record's form unless the units are equal". |
| 7. Decreasing quantity | closed | "non-increase only … can stay constant at the boundary step". |
| 8. Any period | closed | "every period n ≥ 3, from a one-place start". |
| 9. Triangle counterexample | closed | `diffRate1_balanced_eq_zero` is named as the Lean statement, and `lead_counterexample_triangle` as arithmetic only. |
| 10. Small differences | closed | Line 88: "its source was not opened". "if this stepped law is added". Line 17 states the 54-second `.olean` provenance point as left open. |

RECHECK: 0 open
