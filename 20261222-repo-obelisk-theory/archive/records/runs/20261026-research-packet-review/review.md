# Review: research packets #30 (attraction map), #31 (lean proofs), #32 (activation speed), branch claude/research-packet-905ad9 at 7d160bc (base main 20830bb)

Reviewer: starscream. Date: 2026-10-26. Brief: the lead, session "Obelisk main takeover". I read worktree `cranky-ritchie-6f2cda` in place. It was clean at 7d160bc. The diff against main touches only `records/runs/20261026-*` (18 files). There are no changes to `package/` or `theory/proofs/lean/`, so there was no Lean build to rerun and no package test to rerun for these packets. I did not edit any packet and did not commit. My scripts and outputs are in the session scratchpad, not in the repo.

Labels: **required** means the erratum must be applied before merge. **Advisory** means no change is required.

Framing, across the three packets. None of them states as adopted, selected, ratified or Lean-verified anything that is not. Each carries "Nothing adopted" and ties the motion to W-030's declared synthetic law for test worlds. #32 keeps activation as an "if" throughout and names `speed_factor` as "an assumption not accepted by Will". No per-seed or "original" claims are made. The problems I found are of four kinds: two arithmetic or formula errors inside proofs marked [proved], one proof that does not cover cells on the floor, computed statements worded beyond what the runs show (mainly in the cluster result), and record notes for merged packets that say more or less than the packets prove. One standing check applies. The cluster result in #30 follows from the update equation and the shape of the volume curve, and the packet does not write that expectation down (#30 F2).

---

## #30 Attraction map (`records/runs/20261026-attraction-map/`): pass with changes

What stands. I read T1 (two cells never push apart) step by step, and it is correct except for the overlap formula in fact 3 (F1). The conclusion survives that error. I also tried adversarial pairs with `regions.drawing_gap` at 3° steps from 0° to 180° under all three drawings:

- both cells on the floor, (1.5, 0)–(1.5, 0) and (1.05, 0)–(1.05, 0);
- a floor cell with a high one, (1.5, 0)–(2, 0.6) and (0.5, 0.8)–(3, 0), where at most heights one slice is a bare disc;
- pairs where one cell covers the other at 0°, (2, 0.6)–(1.7, 0.5) and (3, 0)–(1.01, 0);
- a near-apex pair, (0.3, 0.9)–(0.3, 0.75).

That is 8 pairs × 3 drawings × 60 steps, with **0 falls beyond 1e-7**.

The floor cases hold for a structural reason. The tent's floor slice for a floor cell is the hull of the unit disc and the cell's point. The sweep's floor slice is a union of discs centred on the cell's ray. For a cell above the floor, the tent's floor slice is the bare unit disc. All of these have radial functions that are symmetric and non-increasing away from the cell's azimuth. A bare disc's superlevel sets are empty or the whole circle, so its overlap with any arc does not depend on the angle.

`check_unimodal.py` reproduces exactly: 5,400 checks, 0 violations. The closing of close pairs is real motion and not a coverage artefact (cluster section below).

**F1 (required). Fact 3's overlap formula is wrong when one arc contains the other.** §2 T1, fact 3: "Arcs of half-widths a and b with centres α apart, α ∈ [0, π], overlap in length max(0, a + b − α) + max(0, a + b + α − 2π)." Two examples by direct measure:

- a = 0.1, b = 1, α = 0: the true overlap is 0.2; the formula gives 1.1.
- a = 0.1, b = 1, α = 0.5: the true overlap is 0.2; the formula gives 0.6.

This case is common in the proof, because two cells at different heights or distances give arcs of different widths at the same level s. The monotonicity still holds: the capped expression below is non-increasing in α, because it is the minimum of constants and a non-increasing function.

Erratum: replace the sentence and the next one with "Arcs of half-widths a, b ∈ [0, π] with centres α ∈ [0, π] apart overlap in length min(2a, 2b, max(0, a + b − α) + max(0, a + b + α − 2π)). The cap applies when one arc contains the other (|a − b| ≥ α). If a + b + α ≤ 2π the second term is 0 and the first is non-increasing in α; if a + b + α > 2π the sum is 2(a + b) − 2π, constant. A minimum of constants and a non-increasing function is non-increasing."

**F2 (required; standing check, expected result not written first). The merge of close pairs follows from the update equation and the shape of the volume curve.** The packet writes the cluster finding as a reversal found by running ("here the answer reverses what the one start of #20 suggested"). The law is velocity = −∇gap. S1's own curve shows that the union volume V(α) has a corner at α = 0: it rises linearly from the start, not quadratically. I measured it at (2, 0.6):

- (V(α) − V(0))/α = 1.192 (sector) and 0.800 (tent) at α = 0.01°;
- the same quotient is 1.181 and 0.789 at 1°.

So the sideways pull on each cell stays finite as the separation goes to zero. `flow.velocity` gives an azimuthal component of −0.596 (sector) and −0.400 (tent) at 0.01°. That is a closing rate of about 34°/time (sector) and 23°/time (tent), and close pairs must therefore meet in finite time. 12.5°/34 ≈ 0.37, against the observed time to 1° apart of 0.46 under the sector. The only computed question is the race between closing, which slows as the angle grows, and landing.

Erratum: add to §1, before "How much they pull": "Expected before running: the union volume rises linearly from zero separation (S1; at (2, 0.6), slope 1.19 sector, 0.80 tent per radian), so the law's sideways pull does not vanish as two cells come together (azimuthal speed 0.60 sector, 0.40 tent at 0.01°) and two cells close in finite time. What the runs measure is whether closing beats landing, which depends on the starting angle, height and distance." In S6, change "The starting angle below which two cells merge before landing" to "The starting angle below which closing beats landing".

**F3 (required). "Clusters form", "end coincident" and "merged into one point and descended together" go beyond what the law determines.** At contact the gap is not differentiable (the corner of F2), so the law gives no unique motion there. What happens after contact is the package's coverage convention plus the integrator's chatter:

- the covered cell is held;
- with mutual coverage, the motion depends on cell order (flow.py comment, tracker #28);
- cells overshoot each other at step size `max_step`.

The end separations of 0.00°–0.04° are not stable digits:

- *Interpreter.* sector 25° gives 0.035 (min 0.021) under `/usr/bin/python3` 3.9.6, which produced the committed output, and 0.003 under Python 3.14.8. The run is bit-identical between steps 0 and 25 (time to 1°: 1.97276 under both). Python 3.12's compensated `sum()` is the likely source of the later drift.
- *Orientation.* The same 12.5° pair placed at azimuths 0° and 12.5° instead of 114.6° and 127.1° ends at 0.0014° instead of 0.009°.
- *Step size.* max_step 0.01 ends at 0.0245°.

What is robust is that the pair reaches sub-degree separation before either cell is covered and well before landing.

Erratum: in §1 replace "close to the same line of sight, to within a few hundredths of a degree, well before either lands" with "close to under a degree well before either lands and then stay within about 0.1° of each other, at the integrator's resolution, until they land". Replace "So under this law clusters do form" with "So under this law close pairs meet". In S4 replace "merged into one point and descended together" with "met (under 0.1° apart) and then moved and landed together under the package's coverage convention". In §3, bullet 2, replace "Clusters do form under this law (computed): pairs ... merge onto one line of sight before landing" with "Under this law close pairs meet before landing (computed): pairs starting within about 30° (sector; 25° tested for tent and sweep) at height 0.6, distance 2.0 close to under a degree before either is covered or lands. After contact the law is not differentiable, and the joint motion is the package's convention."

**F4 (required). The threshold is bracketed for the tent and the sweep only between 25° and 40°.** §2 S6: "The threshold at this height and distance lies between 30° and 40° under all three drawings", and §1 "at height 0.6 and distance 2.0 it lies between 30° and 40°". The tent and the sweep were run at 5°, 15°, 25° and 40° only. Erratum: "The threshold at this height and distance lies between 30° and 40° under the sector and between 25° and 40° under the tent and the sweep (30° not run for those two); it has not been mapped at other heights or distances." Make the same change in §1.

**F5 (required). Two monotonicity sentences contradict the packet's own outputs.**

- §2 S6: "The separation at the end of the run is also the smallest reached, so the merge is not a transient." In `s6-output.txt`, sector 25° ends at 0.035 with a minimum of 0.021.
- §2 S4: "The separation series is not monotone at the hundredth-of-a-degree scale once the pair is nearly coincident." `s5-output.txt` (2-cell sector) shows the separation rising from 0.039° at step 24 to 0.710° at step 36. My rerun of the 0°/12.5° placement at max_step 0.04 had 26 rises, the largest 2.21°. At max_step 0.01 the largest rise is 0.57°. These are overshoots past the other cell, which the finite pull of F2 makes certain at a fixed step size.

Erratum: in S6 replace the sentence with "After first coming within a degree, no pair separated again by more than about 2° (max_step 0.04; about 0.6° at max_step 0.01), and every pair under 30° (sector; 25°, tent and sweep) ends under 0.04° apart." In S4 replace "at the hundredth-of-a-degree scale" with "at the scale of the step (rises of up to 0.7° in S5, up to 2.2° in a rerun at max_step 0.04)".

**F6 (required). The multi-cell runs are three-cell, not four-cell.** §2 T1, Remarks (b): "the four-cell runs below are computed evidence only." Erratum: "the three-cell runs below (S4) are computed evidence only."

**F7 (required). What is withdrawn from #20 must be stated exactly.** §3 bullet 2: "#20's 'cells land first' was a statement about one 60° start and is withdrawn as a general claim." #20 W3 did not make a general claim. Its heading and text are limited to "the one two-cell start tested", and they say "whether clusters can form under this law was not tested beyond that". The unqualified sentence is #20's plain-words picture (`20261023-where-cells-go/PACKET.md` line 77): "Two neighbours turn slightly toward each other on the way down and land apart." Erratum: "#20's picture sentence 'Two neighbours turn slightly toward each other on the way down and land apart' holds for its 60° start; for starts of 30° or less (sector; 25° or less for tent and sweep) at the same height and distance, the two meet before landing. #20 W3's limited statement stands as written." The brief to me described the result as one that "REVERSES a merged claim". It reverses that plain-words sentence only, not W3.

**F8 (advisory). Make clear that "no pair lands within the run" is forced by the run's settings.** With `surface_fraction` 0.1, a cell's departure can fall by at most a factor 0.9 per step. From departure 1.6 that needs about 200 steps to reach LAND_TOL, so the 150-step cap makes landing impossible. At the cap the departures are about 1e-4. Run to landing (max_steps 3000), sector 40° lands at 24.45° and 60° at 55.34°. So "land apart" holds there. Also say that S4–S6 use max_step 0.04, eight times the package default and four times the protocol's two-cell setting (0.01). My reruns at 0.01 confirm the meeting (cluster section).

**F9 (advisory, for the lead). T1 Remarks (c): "Protocol C11's 72/0 (and C12(a), separations never rising) are instances of this theorem".** This is right for C11, which is about the pull's direction. It holds for C12(a) only for the exact flow. Discrete runs do let the separation rise after near-contact (F5); C12(a) passed on its four starts, which never came close. The cluster result also limits C12(c), "lands apart". That criterion is a pass on the protocol's four starts, not a property of the law.

**F10 (advisory).** Add the interpreter to Reproduce: "`/usr/bin/python3` (3.9.6) produced the committed outputs; under Python ≥ 3.12 post-contact digits differ (F3)". `scan.py`'s S4 block is described as superseded; say in its docstring that it is not run. `s4.py`'s docstring says it "Appends to scan-output.txt", but it prints to stdout.

### The cluster result: what is established

Rerun and checked:

- **S5, 12.5° sector, 2-cell:** sub-degree before any coverage. It also holds at max_step 0.01 (1° at t = 0.46, departure 1.19; first coverage at t ≥ 0.50; lands at t = 9.25, 0.0245° apart).
- **fd_step 1e-5 and 1e-3:** sub-degree at t = 0.465 and 0.456. Both land about 0.015° apart.
- **30° sector at max_step 0.01:** sub-degree at t = 3.52, departure 0.26, while sliding on the floor. First coverage at t = 4.45. Lands at t = 8.01, 0.009° apart.
- **15° tent at max_step 0.01:** sub-degree at t = 0.84. Lands at t = 9.80, 0.0008° apart.
- **25° sweep at max_step 0.01:** sub-degree at t = 2.34, departure 0.50. Lands at t = 8.92, 0.032° apart.
- **40° and 60° sector run to landing:** they land 24.45° and 55.34° apart.

The closing before contact is driven by the finite pull at small separation (F2). It does not come from `essential` dropping a covered cell: in every run, coverage first appears only after the pair is under 1°.

What is established: under W-030's declared law, gradient speed, activation ignored, at height 0.6 and distance 2.0, two cells starting 30° or less apart under the sector, or 5°–25° apart under the tent and the sweep, come within 1° of each other before either is covered and before either lands, and then land within about 0.04° of each other. Starts of 40° or more land apart. This holds at max_step 0.04 and 0.01, and at fd_step 1e-3 to 1e-5 (sector). It is expected from the corner of the volume curve at zero separation. After contact, the motion is the package's convention and not the law. Not established: the threshold at other heights or distances, the threshold for tent and sweep between 25° and 40°, anything about three or more cells beyond two seeded starts, and anything about real systems.

---

## #31 Lean proofs (`records/runs/20261026-lean-proofs/`): pass with changes

What stands:

- **Ω and the lean inequality.** I recomputed Ω′ independently with a 5-point finite difference at nine values of R. It agrees with the closed form to 8 digits. The closed form gap = s³Ω/3 equals `regions.gap_one_cell(…, "sector")` at four cells with s < √2. Lemma 2's reduction checks out: vh = ∂gap/∂t < 0 ⟺ 3Ω < R(1 + R²)Ω′. So do Lemma 3 (d ln F/du = 1/u + √2/(u² − 2)) and Lemma 4's bound Ω ≤ ε^{3/2}/√2.
- **The far end.** F(3) = 2.76393 and 3Ω(∞) = 3π(√2 − 1)/2 = 1.95194.
- **The bracket.** Recomputed independently: 200,000 intervals on [1.128, 3], smallest bracket 0.339842, the same as the packet's 0.3398. The pointwise minimum of F − 3Ω is 0.33985 at the left end. The bracket method is sound because F and Ω both increase.
- **T2.** The sweep's lean is correct.
- **T4's constant.** The radial derivative at depth 1 equals √(R² − 1)/(3R) for both the tent and the sweep. I checked it against `gap_one_cell` at r = 1.01, 1.1 and 1.5 to 9 digits. Integrating r′ = −(r − 1)√(r² − 1)/(3r) myself gives d·t² = 17.86 at t = 1000, 17.986 at 1e4 and 17.9986 at 1e5. So 18 is right.
- **T3, where a target lies on the boundary of W(p).** There is no gap. W(p) is closed for all three drawings, so a boundary target satisfies the set form, and (⇒) is only invoked for q outside the closed set W(p) ∪ K, where the open margin ρ exists. A cell with r = 0 is inside K for every h < 1, so it is not admissible and the case does not arise.
- **Outputs.** `check.py` and `check2.py` outputs are byte-identical on rerun under `/usr/bin/python3`.

**F1 (required). T1's two parts leave a small range of R uncovered.** §2 T1 proof (i) covers ε < √2/(3√3) = 0.272166, that is R < 1.127903. Part (iii) starts at R = 1.128, where ε = 0.272384. The interval 1.127903 < R < 1.128 is in neither. The true margin there is about 0.34, so the theorem is not in doubt, but the proof as written has a gap. Erratum, either of:

- (a) start (iii) at 1.12. My bracket on [1.12, 3] with 50,000 intervals has smallest margin 0.3299. Change "[1.128, 3]" to "[1.12, 3]" in §1, §2 and P2.
- (b) in (i), use the bound already proved, F = √2·u·√ε/(u + √2) ≥ √ε/√2, which holds for ε < 1/3, that is R < 1.1547. Replace "≥ √ε/√3 (using u ≥ √2 and ε ≤ 1) … iff ε < √2/(3√3) = 0.272" with "≥ √ε/√2 (u/(u + √2) increases from ½) … the difference is at least √ε(1/√2 − 3ε/√2) > 0 iff ε < 1/3, i.e. R < 1.1547, which overlaps (iii)".

**F2 (required). The stated minimum of the ratio is wrong.** §1: "the ratio F/3Ω never falls below 9.29 on [1.128, 3]". This is false. F/(3Ω) has its minimum 3.044 at R ≈ 2.197. The value 9.29 is the ratio at R = 1.128 only, where the difference F − 3Ω (not the ratio) is smallest. #17 F6's 9.13 is the minimum of F/Ω, which is 3 × 3.044. Lemma 2's parenthetical is consistent with that. Erratum: "(the difference F − 3Ω is smallest, 0.34, at the left end; the ratio F/Ω never falls below 9.13, its minimum near R = 2.2, against the 3 required)".

**F3 (required). T3's (⇒) direction does not cover cells on the floor.** §2 T3, fact 1 uses o_λ = A + λ(p − A) with λ > 1. Its height is 1 − λt, which is below the floor for any cell with h = 0 (t = 1). §5 says o_λ is admissible "which holds for every cell below the apex's level". That is false for floor cells. The theorem's set form quantifies over every p, including floor cells. The straight-down move has no targets for a floor cell, so consequence (a) is unaffected; the straight pull and the general statement are affected. The gap closes easily. For p = (r, 0, 0) with r > 1 and o = (r′, 0, 0) with r′ > r, p lies on the segment from o to the rim point (1, 0, 0) ∈ K. So p is in the tent of o, and it lies in the sweep of o and in o's sector by the same segment and A-dominance argument. Continuity as r′ ↓ r is as in fact 2. Erratum: add to fact 1 "For a cell on the floor (h = 0), o_λ lies below the slab; use instead o = (λ p_x, λ p_y, 0), which covers p because p lies on the segment from o to the rim point of K on p's ray, and which tends to p as λ ↓ 1." In §5 replace "which holds for every cell below the apex's level" with "for cells on the floor a neighbour farther out along the floor serves (fact 1)". If this is not added, restrict the Theorem to cells with h > 0.

**F4 (required). The proposed #20 note says "four-cell" and leaves out the two-cell result.** §3, the #20 note: "whether clusters form with three or more cells remains computed only (four-cell runs there)". The runs are three-cell. The note also leaves out the one #30 result that changes #20's wording. Erratum: replace the sentence's last clause with "With two cells, #30 also finds (computed, height 0.6, distance 2.0) that pairs starting 30° or less apart under the sector, 25° or less under the tent and the sweep, meet before landing, so this packet's picture sentence 'Two neighbours … land apart' holds for its 60° start only; with three or more cells nothing is proved (three-cell runs there)." Apply #30 F3/F4 wording if those change.

**F5 (required). The #16 note credits V with properties that T3 never checks for it.** §3, the #16 note: "(the tent, the sector, the sweep, and V = conv(K ∪ Sec(p)) all have these)". T3's proof checks facts 1–3 only for the tent, the sector and the sweep. For V they do hold:

- heredity: #16 round 9, a prose proof the 2026-10-23 review accepted, not Lean;
- covering neighbour: p ∈ Sec(o_λ) ⊆ V(o_λ) by A-dominance;
- volume next to the cell: V(q) ⊇ conv(K ∪ {q});
- continuity: V is the hull of a compact set varying continuously in the cell.

None of this is in the packet. Erratum: add to T3 Consequences (d): "V = conv(K ∪ Sec(p)) of #16 has facts 1–3: fact 1 because p ∈ Sec(o_λ) ⊆ V(o_λ) and V is hereditary (#16 round 9, prose proof, not Lean); fact 2 because V is the hull of a compact set that varies continuously; fact 3 because V(q) contains the tent of q." In the #16 note write "V = conv(K ∪ Sec(p)) (heredity by #16's prose proof)".

**F6 (required). T4's wording should not read as a judgement on H1.** §2 T4 has two phrases that do:

- "(`gradient_x_departure`, the one #20 W2 named as the way to keep H1)";
- "'speed equals the pull' lands in finite time and is incompatible with H1".

W-030's scope records that the law "says nothing about H1 (the surface as an asymptotic limit stays as written; the law's finite-time landing is a property of the law)". Erratum: replace the first parenthesis with "(`gradient_x_departure`, the alternative #20 W2 names, under which the approach to the surface is asymptotic)". Replace "lands in finite time and is incompatible with H1 ('the surface is an asymptotic limit')" with "lands in finite time, so in test worlds run with it the surface is reached, not approached as a limit". The closing sentence ("H1 itself is unchanged … this packet only states what each would do") is right and should stay.

**F7 (advisory).** In T4, "never lands" holds for the law, not for the package. The package records a landing at departure LAND_TOL = 1e-9. Under the slowing law on the floor that happens near t ≈ √(18/1e-9) ≈ 1.3·10⁵. Say "never reaches the surface under the law; the package would record a landing at its tolerance".

**F8 (advisory).** §4 item 3 suggests "a verified numeric certificate". §5 rightly says it is floating-point and "not an interval-arithmetic certificate". Use "a numeric certificate (to be made interval-arithmetic if it is to count as verified)". T3's set form (M(p) ⊆ W(p) ∪ K) is equivalent, under heredity, to #16's P1/P2 form (W(q) ⊆ W(p)). Saying so once would make the #16 note self-contained.

---

## #32 Activation speed (`records/runs/20261026-activation-speed/`): pass with changes

What stands. T1's rescaling is correct for the exact law and for the package. The package's step-size rule (dt = reach/speed, with reach a function of position) and the floor and cone treatment are invariant under a common positive speed factor. The coverage convention depends only on position. `check.py` reproduces under Python 3.14:

- A1: 0.00e+00, landing 10.0924 against 5.0462/x;
- A2: 0.00e+00, gaps 0.76884/0.67524;
- A3: 5.52e-04 and 2.25e-03;
- A4: the ratios.

T2's first-order statement is right (dgap/dt = −x|∇gap|²). Nothing reads as a position on activation. Activation enters only under "if", and the standing fact is quoted.

**F1 (required). The #29 sentence cites numbers that do not exist.** §3, bullet 2: "The identifiability measurement (#29) used a common unit activation; T1 says a common activation of any size would only rescale its clock, so its blur-versus-windows numbers survive a common activation if the clock is known". #29 stopped at F1: "No trial with blur was scored" (`20261025-ident-test/RESULTS.md` line 13). There are no blur-versus-windows numbers. Also, knowing the clock is not enough: with a common unknown x, a record at clock time kΔt shows the unit motion at x·kΔt. Erratum: "The identifiability design (#27/#29) assumes a common unit activation. By T1 a common activation x would rescale its clock by x: clock-known observables would be confounded with x unless x is known, and clock-free ones (direction, route, landing place) would be unaffected. Unequal activations would also change routes (T3)."

**F2 (required). "To the last bit" holds only for the two values tested.** §1 says "The package reproduces this to the last bit", and T1 says "(check A1, A2: differences 0.00·10⁰)". That is exact only because x = ½ and ¼ are powers of two, so scaling by x is exact in binary floating point. At x = 0.3 and 0.7 the step-for-step position differences are 1.4e-11 and 2.8e-11. Erratum: "reproduces this exactly for x = ½ and ¼ (powers of two, where the rescaling is exact in floating point; at x = 0.3 and 0.7 the differences are about 1e-11)".

**F3 (required). §1 and §3 list different options.** §1: "it says that if it did, the product form would count activation twice, and one of three things would have to give". §3 lists a fourth option, "or the double counting is intended". The §1 sentence turns a choice for Will into a defect to be repaired. Erratum: "…the product form would count activation twice; unless that is intended, one of three things would have to give: …".

**F4 (advisory).** §1: "because a slower neighbour covers and pulls differently". In A3's 60° pair neither cell is covered. Write "because a slower neighbour pulls differently". A4 is computed from the unit-activation run read at x·T, so it illustrates T1 rather than testing it. The table header says this. Saying it in the T2 text as well would help. T2's "V rises with x faster than x itself" needs n strictly increasing. Say "for any strictly increasing normalization".

---

## Reproduction

All runs used `/opt/homebrew/bin/python3` (3.14.8) unless marked 3.9 (`/usr/bin/python3` 3.9.6, which produced the committed outputs). No installs.

| Command | Mine | Packet |
|---|---|---|
| `s5.py` (3.14) | rows identical to 3 decimals until contact; after contact differs, e.g. 3-cell step 96 sep 0.036 against 0.011 | `s5-output.txt` |
| `s6.py` (3.14) | starts of 40°–90° (no contact) identical: sector 24.452 / 55.343 / 89.188, tent 40° 20.284, sweep 40° 25.615; starts that reach contact agree only to about 0.04° (several differ in the third decimal): sector 3°–30° end 0.016 / 0.003 / 0.030 / 0.036 / 0.037 / 0.003 / 0.001 against 0.016 / 0.004 / 0.030 / 0.036 / 0.039 / 0.035 / 0.000; tent 5° / 15° / 25° 0.001 / 0.033 / 0.016 against 0.001 / 0.038 / 0.015; sweep 5° / 15° / 25° 0.003 / 0.021 / 0.002 against 0.003 / 0.019 / 0.001 | `s6-output.txt` |
| sector 25° pair, my script, 3.9 | 0.0346 (min 0.0212), t 8.423 | 0.035 / 0.021, t 8.42 |
| sector 25° pair, my script, 3.14 | 0.0028 (min 0.0027), t 8.308 | n/a |
| `s4.py` (3.14) | all four runs match to printed precision (12.55° → 0.00°, end r 1.256 / 1.284 / 1.273 / 1.301) | `scan-output.txt` S4 |
| `check_unimodal.py` | 5,400 checks, 0 violations | same |
| 12.5° sector pair, max_step 0.04 / 0.01 / 0.01 + fd 1e-5 / 0.01 + fd 1e-3 | 1° at t 0.50 / 0.46 / 0.47 / 0.46; lands 0.0014° (capped run) / 0.0245° / 0.0147° / 0.0147° | S5: 0.53° at t 0.48 |
| 30° sector, max_step 0.01 | 1° at t 3.52 (dep 0.26); lands t 8.01 at 0.009° | S6 (0.04): 0.000 |
| 15° tent, max_step 0.01 | 1° at t 0.84; lands t 9.80 at 0.0008° | S6 (0.04): 0.038 |
| 25° sweep, max_step 0.01 | 1° at t 2.34; lands t 8.92 at 0.032° | S6 (0.04): 0.001 |
| 40° / 60° sector to landing (0.04) | land at t 5.38 / 4.89, 24.45° / 55.34° apart | 24.452 / 55.343 at step 150 |
| 3-cell seed 1 sector to landing, 0.04 / 0.01 | far cell lands t 4.78; pair lands t 9.25 / 9.32 together | S4 (capped) |
| volume slope at 0, (2, 0.6) | (V − V0)/α 1.192 sector, 0.800 tent; azimuthal speed 0.596 / 0.400 | not in packet |
| adversarial no-push-apart, 8 pairs × 3 drawings × 60 angles | 0 falls | S1/S2: 0 in 3,315 |
| Ω′ by 5-point difference; bracket on [1.128, 3] / [1.12, 3] | agree to 8 digits; 0.339842 / 0.329865 | 0.339842 |
| min of F/(3Ω) on [1.128, 3] | 3.044 at R 2.197 | "9.29" |
| `check.py`, `check2.py` (#31; 3.9) | byte-identical | same |
| ODE r′ = −(r − 1)√(r² − 1)/(3r) | d·t² 17.86 (t 1e3), 17.986 (1e4), 17.9986 (1e5) | 18 |
| `check.py` (#32; 3.14) | A1–A4 identical to the committed output (A1, A2 0.00e+00; A3 5.52e-04, 2.25e-03; A4 ratios 0.502 / 0.251 … 0.548 / 0.285) | same |
| common x = 0.3 / 0.7 / 0.5, tent, 300 steps | max position difference 1.4e-11 / 2.8e-11 / 0 | "to the last bit" |

## Not checked

- No Lean: the packets add none, and the candidate statements were not attempted.
- `scan.py` S1–S3 were not rerun (25 s); I relied on my own adversarial scan and on S5/S6.
- The four-cell block in `scan.py`: abandoned by the packet, not run.
- Thresholds at heights or distances other than (0.6, 2.0); three-cell runs beyond seed 1 to landing.
- The sector's T4 constant (5.38) beyond rerunning `check2.py`.
- T1's fact 1 for the sector beyond the packet's 5,400-point check and my reading. In particular, I did not independently check that the floor-cut sector's slice is the fan slice cut by a centred disc at every height.
- `python -m pytest package/tests`: the package is unchanged on this branch, so I did not run it.
- Whether the proposed "later results" notes, once corrected, should be appended at all: that is the lead's call and, where wording reaches Will, Will's.
