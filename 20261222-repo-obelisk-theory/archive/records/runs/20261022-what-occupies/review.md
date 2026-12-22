# Review: what occupies the space (FINDINGS.md §0–§10)

```text
reviewer: starscream (independent; not the owner)
date: 2026-10-22
reviewed: records/runs/20261022-what-occupies/FINDINGS.md as found in worktree fervent-allen-e4b067 (untracked)
against: theory/formalization/RULES.md (A5–A13, D11–D16, T5–T6, T10, T18–T32);
  theory/proofs/lean/Obelisk/{Core,Residual,Interior}.lean; theory/changes/TC-018, TC-019
edits: this file only. No theory, Lean or carrier edits; no commits.
```

## Context the review applies

Will's decisions of 2026-10-22, as the lead relayed them (not yet in the carriers):

- cells replace content and expression as the single unit;
- height is not fixed along a cell's path;
- nothing is ever inside the cone;
- L2 measures activation;
- **motion along a cell's ray from A counts as measured change.** L3 must register it, so the fan rule of §10 is rejected. The exterior gap stays on a surface-distance drawing rule (the hull/shadow family, with no rule selected), and T27/T28 are expected to be dropped.
- Will's view of the h = 1 edge case: an off-axis cell level with A "would constitute another A altogether". Such a cell is not an occupant of A's space.

Because of these decisions, most of the weight here is on §0–§9. §10 is checked for correctness only.

## Verdict: **pass with changes**

The core mathematics of §0–§9 is sound:

- the polar reading at A;
- TiltDom and its nesting;
- the survival of T18–T21, T25, T26 and T29–T32 as positional facts;
- the §5 counterexample to T28.

Every hand number I rechecked is right (§1, §5 steps 1–3; the §5 tetrahedron bound).

The changes below are needed before any of it goes to Will as the basis for carrier or Lean work. The most important ones:

- The §5 counterexample to T27 rests on tilt bookkeeping only. On the path Will chose, the case that matters is departure bookkeeping, and §5 does not refute it (F1).
- The interior two-routes law (T24) survives only if azimuth is fixed, which none of Will's decisions supply (F2).
- The cell definition still admits h = 1 (F3).

## Findings, ranked

### F1 (high): the T27 refutation is incomplete for the path Will chose (§0 item 4, §4 row T27, §5 step 4)

§5 shows a single cell P = (3,0,0) → P′ = (0.5,0,0.9) whose tilt rises while the hull gap falls. That refutes T27 only when "moved out" means *tilt rose*. Under the existing bookkeeping (`Inward`/`Outward` compare **departure**), the same move has departure falling, 2.0 → 0.4. That is an inward move, and the hull gap falling is exactly what T27 predicts. §5 is therefore consistent with T27 as encoded. Departure is the natural bookkeeping for a surface-distance rule, which is now the only rule in play.

T27 does still fail under departure bookkeeping, through a different move that the document does not give. Take one cell from P′ = (0.5,0,0.9) (d = 0.40, hull gap ≈ 0.115 by the run's own Monte Carlo in §10.5) to (1.41,0,0) (d = 0.41). At the base plane the hull gap has the closed form (√(R²−1) − arccos(1/R))/3, which gives 0.0705. Departure rose, the hull gap fell, and no cell ceased or appeared, so T27 under departure bookkeeping fails. The table's own pattern shows why: at a fixed d = 0.4 the hull gap rises with height (0.068 at h = 0 by the closed form, then 0.088 and 0.115 from the run's Monte Carlo). The hull gap is monotone neither in tilt nor in departure once height is free.

**Change:** state that T27 fails under *both* bookkeepings, with one example for each. The second example currently rests on Monte Carlo on one side and needs a rigorous lower bound for the hull gap at (0.5,0,0.9) before it can carry a Lean proof.

T28 dies under either bookkeeping (§5's move: one cell, gap falls, IRV rises; `residuals_oppose_needs_mixed` would require both a growth and a shrink event). That claim is correct as stated.

### F2 (high): T24 survives only with fixed azimuth, and fails as worded for cells (§0 item 4, §4 row T24)

§0 says "every interior-only result survives once 'further out on the content ray' is replaced by 'larger tilt from A'". That is true only if each cell keeps its azimuth, which is the *optional* θ_i stipulation of §2. None of Will's decisions supplies it.

**Counterexample (by hand):**

1. Start with two cells at the same tilt (R = 3) and the same azimuth. The carved region is one cap, IRV = 0.3056.
2. Turn one cell to the opposite azimuth at unchanged tilt. The caps lie on opposite sides of the base disk and are disjoint, so IRV = 0.6111.

IRV rose with no appearance, no cessation and no change of tilt. T24 with tilt bookkeeping is false.

T24 is also false as currently worded, with departure bookkeeping. The §5 move P → P′ is a departure-inward move under which IRV rises (0.292 → 0.374), contradicting `interior_growth_routes` read on cells.

**Change:**

- In §0 and §4, say plainly that T24 holds only under (fixed azimuth ∧ tilt bookkeeping); otherwise only T25 (the certificate) survives.
- Put the azimuth question to Will as a separate decision.
- Record that the carrier's phrase "moved in / moved out" changes meaning for the interior: tilt from A, not departure.

### F3 (high, given Will's h = 1 view): the cell definition and the restated A13 still admit h = 1 (§2, §4 row A13, §10.2, §10.4)

§2 allows "departure ≥ 0, not the apex", and §4 restates A13 as "α ≥ 45°, s > 0". Both admit off-axis cells at height 1 (α = 90°). On Will's view such a cell is another A, not an occupant.

**Change:**

- Restate the domain as 45° ≤ α < 90° (equivalently h < 1 for every cell).
- Mark it as a carrier change requiring Will's approval.
- Drop §10's treatment of "h = 1 ⇒ gap unreadable ⇒ Unsigned". That treatment was an ADDED convention in any case: A8 is an axiom, `StateSpace.finite` is a structure field, and S42's Unsigned covers missing or unreadable evidence, not a drawing rule that violates A8.

The restriction also matters for the interior. T21's circle-segment formula is proved only for height < 1 (`iotaE_top_half` is the boundary case).

### F4 (medium): the cell quadruple is over-determined (§2)

`p_i(t)` already fixes the azimuth, and `θ_i` is listed separately as "the local/global–input/output trait, constant per cell". Either:

- θ_i is a constraint, `direction(p_i(t)) = θ_i` for all t (and that is the azimuth stipulation of F2); or
- it is a separate trait, in which case it must not be called the azimuth.

As written, it also merges the pole placement (G29/S49) with a per-cell invariant.

**Change:** choose one reading and say which.

A smaller point about the activation formula: `L2 = Σ w_i a_i / Σ w_i` weights the capacities a_i by the activation shares w_i. If the intent is an activation fraction weighted by capacity, the formula is `Σ a_i w_i / Σ a_i`. Check which one the unitization study supports. (CLAUDE.md: activation weighting is not adopted. The run correctly leaves it to the application.)

### F5 (medium): the T28 counterexample needs a rigorous version for Lean (§5 step 4)

The lower bound for the gap at P is rigorous: the tetrahedron lies in x ≥ 0, and |det|/6 = 1, giving ≥ 1 − π/6 = 0.476. The upper bound at P′ is not. The "by hand" argument (departure ≤ 0.4t, height ≥ 0.9t) gives only an annulus bound of about 0.60, which does not beat 0.476. The figure 0.116 is Monte Carlo.

**Lean-friendly replacement with the same structure:**

- Keep P = (3,0,0).
- Take P′ = (0.05, 0, 0.99). It has R = 5, so tilt rises 71.6° → 78.7° and IRV rises 0.2918 → 0.3735 by the proved circle-segment formula.
- Every hull point (1−t)c + tP′ lies within t·|P′ − A| ≤ δ = 0.0510 of the cone.
- A point within δ of the cone has departure ≤ √2·δ = a.
- So the hull gap at P′ is at most ∫₀¹ π(2a(1−h) + a²) dh = π(a + a²) = 0.243 < 0.476.

Every step is elementary.

### F6 (medium): §3 overstates what TC-016/TC-018 rule

TC-018 rules that the **trace** enters the transition law only. It explicitly leaves unruled the response law, elasticity, mechanism, and "the cell / faction / graded-agent / milieu vocabulary". S27 selects no driving law. So "coupling strength, direction of influence … belong, by rulings already in force, to the transition law" is not what the rulings say. The accurate statement is that placing them in the transition law is *consistent with* TC-016/TC-018 and is not ruled. History does belong there by TC-018.

The Gram-matrix claim is correct but nearly tautological: the landmark rows are coordinates. One point is imprecise. The cell–cell block alone fixes the configuration up to O(3) at A (any rotation *or reflection*, including ones that tilt the axis), not "up to a rotation about A". Only the landmarks restore the axis.

"Network = geometry" is fair at configuration level only, and §3 says so.

### F7 (low): the TiltDom proof is valid, and its stated preconditions are stronger than needed (§4, §7)

The derivative argument is correct. With sin γ ≥ 0 and cos α ≥ 0:

f′(α) = sin γ cos α cos Δ − cos γ sin α ≤ sin(γ − α) ≤ 0 for γ ≤ 45° ≤ α.

The nesting also holds without the tilt bounds. Write TiltDom as `∃ c > 0, q.1 = c • p.1 ∧ 1 − q.2 ≤ c(1 − p.2)`. Then for any r with r.2 ≤ 1 and p.2 ≤ 1:

pair(r, q) ≥ 0 ⇒ pair(r, p) ≥ 0.

The proof is a two-case linear argument almost identical to `pair_rayDom`. If ⟨r₁, p₁⟩ ≥ 0 the conclusion is immediate. Otherwise c⟨r₁, p₁⟩ ≥ −(1 − r₂)(1 − q₂) ≥ −c(1 − r₂)(1 − p₂); divide by c.

Consequences:

- The §7 falsifier "a cell with tilt below 45° would break nesting" is wrong for nesting. Cells inside the cone would affect T20/T21, not TiltDom.
- RayDom is the case c ≥ 1 with q.2 = p.2.

Edge cases checked:

| case | result |
|---|---|
| α = 90° | the inequality form degenerates correctly: two h = 1 points at one azimuth dominate each other and share a direction from A |
| different azimuths | no relation; this is where F2 bites |
| surface cells (α = 45°) | f′ = 0 at Δ = 0, γ = 45° is harmless |
| heights > 1 | the sign flips. Lean needs explicit `p.2 ≤ 1` and `r.2 ≤ 1`, as `pair_rayDom` already has |

### F8 (low): §8 lemma 1 already exists

`exprInterior_scaleA` is `exprInterior_ray` in Interior.lean (line ~767), with exactly that statement. Cite it instead of proposing it.

### F9 (low): "dies" needs one precise sentence on the Lean status (§0, §4, §9)

No Lean theorem is falsified. T23, T24, T27 and T28 are proved for `Placement`, whose `on_ray` field encodes A10. Dropping A10 makes them *inapplicable*. The *claims* fail for cells.

**Change:** say this once, so that "T28 dies" is not read as "a Lean theorem is false". This is CLAUDE.md principle 3: keep the decision, the consequence and the Lean status apart.

### §10 (fan rule): correctness only, since it is rejected

1. **The equivalence `S_fan = conv(C ∪ {q*(p_i)})` holds for several cells.** The depth argument extends: λ + Σμ_i = 1 − h_q ≤ 1. It requires every h_i < 1. Lean's `Cdir` is a bidual, so the proof would also need closedness of the conic hull. That follows because every generator has positive depth.
2. **"TiltDom-respecting via `hull_domResp` ∘ projection" is not valid as stated.**
   - `DomResp` is typed on RayDom and requires a `ClosureOperator`. `S_fan` as defined (`Cdir ∩ slab`) is not one, since it is not extensive off the slab.
   - The mathematical chain works (A6 + `hull_domResp` at height 0 + the equivalence), and the direct route via F7 + `Cdir` is simpler.
   - No Lean proof exists. "The Lean proof is the existing hull_domResp…" is an overclaim.
   - The restored T27/T28 and the T25 extension were argued, not proved. The T25 extension is a correct one-liner: Cdir is a closure, and the slab is fixed. T27/T28 also need fixed azimuth, as in F2.
3. **"For one cell they cannot move in opposite directions" is correct.** Both residuals are rotation-invariant functions of R and strictly increasing: dι/dR = 2√(R²−1)/(πR³) > 0 and dgap/dR = √(R²−1)/(3R) > 0.
4. **The T10 contrast is overstated.** The hull gap is also unbounded: a cell far out on the base plane gives a gap of about R/3. T10 is restricted to "gaps within the cylinder" under either rule. The real difference is that the fan exceeds the cylinder room even for cells inside the unit cylinder, near the apex. The h = 1 → Unsigned treatment is superseded by F3.

## Claims that need Lean proof before adoption (on Will's path)

Suggested statements in the existing vocabulary (`Point`, `pair`, `fromA`, `exprInterior`, `irv`).

1. **The TiltDom pairing lemma.**
   `def TiltDom (p q : Point) : Prop := ∃ c : ℝ, 0 < c ∧ q.1 = c • p.1 ∧ 1 - q.2 ≤ c * (1 - p.2)`
   `lemma pair_tiltDom {r p q} (hr : r.2 ≤ 1) (hp : p.2 ≤ 1) (h : TiltDom p q) (hq : 0 ≤ pair (fromA r) (fromA q)) : 0 ≤ pair (fromA r) (fromA p)`
   and `theorem exprInterior_tiltDom (hp : p.2 ≤ 1) (h : TiltDom p q) : exprInterior {q} ⊆ exprInterior {p}`, plus a set version, `exprInterior_tiltDominated`.
   Corollary: `rayDom → tiltDom`.
2. **A cell placement without A10.** A structure with a label, `pt : Cell → M → Point`, slab membership, `departure ≥ 0` and `p.2 < 1` (F3). Optionally a field `azimuth_const` (F2).
3. **`interior_two_routes_cell`.** IRV falls ⇒ some cell ceased, or a persisting cell's tilt fell (`TiltOuterLE` defined by the TiltDom order), **under `azimuth_const`**.
4. **`interior_two_routes_cell_fails_of_turn`.** The model with two cells at R = 3, same then opposite azimuth: IRV strictly rises with no appearance, cessation or tilt change.
5. **`interior_growth_routes_departure_fails`.** The §5 move (departure falls, IRV rises). It can use `CircleSegment.lean` for the two values, or a strict inclusion of carved sets with a positive-volume difference.
6. **`residuals_oppose_single_cell_hull`** (the T28 failure). One cell, P = (3,0,0) → (0.05,0,0.99): `gapOf convexHull` falls (≥ 1 − π/6 against ≤ π(a + a²)) while `irv` rises (F5). This is also the T27 failure under tilt bookkeeping.
7. **`hull_two_routes_departure_fails`** (the T27 failure under departure bookkeeping, F1). This needs a rigorous lower bound for the hull gap of an elevated cell. Choose the example to make that bound elementary.
8. **Positional ports (re-instantiation, no new mathematics):**
   - T20: `irvVol_zero_iff`
   - T21: `carved_single_le_half`, `exprInterior_ray`
   - T25: `irv_certificate`
   - T29–T31: `hull_P3`, `shadow_P3`, `dualIn_drawn_hull/shadow`, `totalGap_hull/shadow`, `H1_iff_interior_*`

   Each restated on cell placements.

No new definition among these should be adopted on the strength of a passing build: TiltDom, the cell structure, the tilt bookkeeping and the h < 1 restriction are all decisions for Will.

## What I did not check

- I did not rerun the 60³ grid nesting check (§4), the §5 and §10.5 Monte Carlo hull volumes, or the fan closed form; the lead confirmed those. I used the run's Monte Carlo value of about 0.115 for the hull gap at (0.5,0,0.9) in F1.
- I could not compute the two-cell azimuth sweep numerically (numpy is unavailable to `python3 -I`). The F2 counterexample uses the two endpoint configurations, which are exact by hand. Whether a turn can make the hull gap and IRV move in opposite directions is untested.
- I did not build Lean. The run changed no Lean, and the suggested lemmas are unwritten.
- I did not read the arkenOS evidence files cited in the header (kernel-excitation study, unitization, concept map), and I did not check the claim that the weighted fraction is the only subdivision-invariant form.
- I did not read THEORY.md §4/§8 or CURRENT-POSITION in full; I relied on RULES.md and the TC-018/TC-019 change records.
- I did not review §6 (the rivals) beyond consistency. The rival "cell = ray from A" gains relevance now that A-ray motion is measured, because under it L3 would read s alone.
