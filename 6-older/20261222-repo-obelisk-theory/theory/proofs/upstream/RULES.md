# Obelisk — rules (draft 1; encoding APPROVED by Will in five items, 2026-10-11, not ratified: see REVIEW.md)

Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers in this session (GAPS.md, 2026-10-11). **ADDED** means no ruling supplies it. The encoding itself stays PROPOSED until Will approves it.

**In plain words:**
- **Axioms** are what the theory assumes.
- **Definitions** name things built from other things, and add no assumptions.
- **The State Law** is a definition: it computes a verdict for each window. It is not a claim about the world (brief; S42).
- **Target theorems** are what must then follow by logic alone.

Inference rules are those of Lean 4's logic, with classical reasoning. Nothing is added to them.

## A. Axioms

| ID | Axiom | Plain | Source | Basis |
|---|---|---|---|---|
| A1 | `space a = space b → a = b` | Different A, different space. | S10, S11, S23 | R |
| A2 | `axiomOf (space a) = a` | Each space has the A that defines it. | S41 | R |
| A3 | `start W ∈ invSpan (inv W) ∧ stop W ∈ invSpan (inv W)`, and the span is an interval | A window lies inside one invocation. | S42; G06 | R |
| A4 | `∀ W, CutOK W` | Windows are cut at every change of L1. | S42 | R |
| A5 | `cone ⊆ stateSpace σ` | The state space surrounds the cone. | G08 (Will: "difference in volume between the state space and the axiomatic domain space") | R |
| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. | G08 | R |
| A7 | `stateSpace σ ⊆ {p : 0 ≤ height p ≤ 1}` | Nothing lies below the material end or above A. | S40; G08 | R |
| A8 | `vol (stateSpace σ) < ∞` | The gap is finite. | G08 | R (asked as part of Q14) |
| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | A state holds the expressions present at its moment. | G07, G21 | R |
| A10 | `expresses e = c → height (place e) = (ray c).1 ∧ direction (place e) = (ray c).2` | Content fixes the ray, the same ray at every moment; expressions differ only in departure. | G24 (Q20b); across moments: G33 | R |
| A11 | `n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1`, for every admissible `n` | What any normalization must do. | S20; G11 | R |
| A12 | `compat` strictly decreases in departure, and `departure e = 0 → compat e = 1` | Closer to the surface means more compatible. | G24 (Q20c) | R |
| A13 | `place e` is on or beyond the reference surface and is not the apex (by type) | Expressions lie outside the cone; the apex is reserved for A. | S13; S39; G07; review item 3 (Will 2026-10-11) | R |

**Deliberately not axioms:**
- the input pole's relation to height (S40);
- whether the gap reaches zero (G25);
- H1, stigmergy and internal motion (each is used only as a stated hypothesis);
- any normalization formula, compatibility formula or drawing rule for the state space (§12);
- any driving law (S27);
- any law linking L2 with L3, departure or work (§4, S29, S30).

## B. Definitions

| ID | Definition | Source |
|---|---|---|
| D1 | `cone := {p : 0 ≤ height p ≤ 1 ∧ axisDist p ≤ 1 − height p}`; `apexPt := (0,0,1)`; `baseDisk := cone ∩ {height = 0}`; `refSurface := {axisDist = 1 − height, 0 ≤ height ≤ 1}`; `exterior := univ \ interior cone` | §2; S39; S40; G10 |
| D2 | `height`: a true scale [0,1], 0 = material end, 1 = A. `direction`: an angle, global 0°, output 90°, local 180°, input 270°. `departure p := axisDist p − (1 − height p)` | S15, S39, S40; G09, G18, G29 |
| D3 | `residual σ := stateSpace σ \ cone`; `residualVolume σ := vol (stateSpace σ) − vol cone` | S26; G08 |
| D4 | `OpThroughout W := ∃ a, A(W) = some a ∧ ∀ s ∈ (t′, t], L1 a s`. `OffSomewhere W := ∃ a, A(W) = some a ∧ ∃ s ∈ (t′, t], ¬ L1 a s`. `L2Pos W := ∃ x, L2 W = some x ∧ 0 < x`. `L3Readable W := rawChange W ≠ none` | S42; G05, G16 |
| D5 | `ReadingDefined n W := A(W) ≠ none ∧ OpThroughout W ∧ L2Pos W ∧ L3Readable W` | S42 |
| D6 | `Incompatible W := (OpThroughout W ∧ L2 W = some 0) ∨ (OffSomewhere W ∧ L2Pos W)`; `WellFormed W := ¬ Incompatible W` | S28 item 3; G01; G02 |
| D7 | `rawChange W := gap in the record at t′ − gap in the record at t` (when both are shown); `L3 n W := n <$> rawChange W` | S26, S27; G12, G13, G16 |
| D8 | `V x y := x * y` | §4 |
| D9 | `HasState c s := ∃ e ∈ config (stateAt S s), expresses e = c` | S24; G07 |
| D10 | `Applicable c := ∃ p ∈ exterior, height p = (ray c).1 ∧ direction p = (ray c).2`: the content can be placed on a trajectory in A's space | G24 (Q20c line 5) |

## C. The State Law (type rule)

The State Law is a **total function on well-formed windows**. It is not an axiom about the world.

```
outcome n ⟨W, wf⟩ :=
  match A(W) with
  | none   => absent                                        -- no A fixed
  | some a =>
    if OpThroughout W then
      match L2 W, L3 n W with
      | some x, some y => reading x y (V x y)                -- x > 0 is guaranteed by wf
      | _, _           => unsigned                           -- L2 or L3 evidence missing or unreadable
    else inoperative                                         -- by A4, L1 = 0 throughout W; by wf, L2 is not known positive
```

| Clause | Source |
|---|---|
| The domain is well-formed windows only; an incompatible window gets no verdict and is flagged as contradictory data | G02 |
| absent ⇔ no A fixed | S42 |
| inoperative ⇔ A fixed ∧ L1 = 0 at some moment of W ∧ L2 not known positive | S42; G01 makes the last conjunct automatic under wf |
| unsigned ⇔ A fixed ∧ L1 = 1 throughout W ∧ (L2 or L3 missing or unreadable) | S42 |
| reading ⇔ all four conditions; it carries L2, L3 and V | S42 |
| Only `reading` carries a number | S42; S28 item 2 |

## D. Target theorems (for Lean)

| ID | Statement | Plain | Source | Needs |
|---|---|---|---|---|
| T1 | For well-formed W, exactly one of reading / absent / inoperative / unsigned holds, and it matches S42's wording clause by clause | Every window with consistent data gets exactly one verdict. | S42; G01, G02 | A4 |
| T2 | `(outcome n W).number ≠ none ↔ ReadingDefined n W` | Only a reading has a number. | S42 | — |
| T3 | `ReadingDefined → −1 ≤ V ≤ 1` | V's bound. | S42 | G03 (L2 ≤ 1) |
| T4 | `ReadingDefined → (V = 0 ↔ L3 = 0) ∧ (0 < V ↔ 0 < L3) ∧ (V < 0 ↔ L3 < 0)` | V has L3's sign; zero iff zero. | S42 | L2 > 0 |
| T5 | `L3 n W = some 0 ↔ rawChange W = some 0` | L3 is 0 exactly at zero net change. | §4; G11 | A11 |
| T6 | `L3 n W = some y → (0 < y ↔ gap shrank)` | Positive means the gap shrank. | G12 | A11 |
| T7 | If A is fixed and L2 is known: `WellFormed W ↔ (L1 = 1 on W ↔ L2 > 0)` | L1 and L2 must agree. | S28; G01 | A4 |
| T8 | A is constant on every window | A cannot change within a window. | S42; G06 | A3 |
| T9 | `residualVolume σ ≥ 0` and `residualVolume σ = vol (residual σ)` | The gap is a genuine volume. | G08, G25 | A5, A8 |
| T10 | `vol cone = π/3`; the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder | Will's cylinder candidate works. | G10, G11 | Mathlib volume |
| T11 | If the records are accurate, `L3 n W = n (true gap at t′ − true gap at t)` | Faithful records give the true L3. | G13 | — |
| T12 | `departure e₁ < departure e₂ → compat e₁ > compat e₂` | More departure means less compatibility. | G24 | A12 |
| T13 | There is a model where input-direction expressions occur at every height | No necessary input lean (consistency). | S40 | a model |
| T14 | The axioms have a model, with nonempty windows, a reading, and each of the three reports | The theory is not vacuous. | — | a model |
| T15 | The apex angle is 90° and the slant is √2 | Facts behind Will's open remark. | G10 remark | — |
| T16 | If L1 switches finitely often in each bounded stretch, the cut windows cover every moment | The conditional coverage theorem. | G28 | added condition, stated |
| T17 | Every result that uses H1, stigmergy or internal motion states it as a hypothesis | Hypotheses stay labelled (§6). | S31; G25 | by construction |

## E. The interior accounted from outside (G32, G33: RULED, not ratified)

**In plain words:**
- Make A the corner of every angle, and measure height and distance from the axis in one unit.
- An expression **opposes** a place in the cone when the two directions from A are more than a right angle apart.
- The **dual interior** of a state is the part of the cone that no expression of that state opposes: the inside the state accounts for.
- The rest of the cone is the **interior residual**. Its share ι of the cone's volume runs from 0 to 1.
- This adds no new primitive. The inside is fixed by the expressions, through the cone's self-duality.

### E1. Definitions (RULED)

| ID | Definition | Plain | Source |
|---|---|---|---|
| D11 | `fromA p := (horizontal position of p, 1 − height p)` | A place measured from A: across, and depth below A, in one unit. | G33 (common unit, formerly ADDED; G10's 45° sides) |
| D12 | `⟨⟨q,p⟩⟩ := ⟨x_q, x_p⟩ + (1 − h_q)(1 − h_p)` | The dot product of two places measured from A. Its sign says whether the angle at A is under, at or over a right angle. | G33 (W1) |
| D13 | `Opp p q :⇔ ⟨⟨q,p⟩⟩ < 0` | p and q oppose: more than a right angle apart, with A as the corner. | G33 (W2) |
| D14 | `I(σ) := {q ∈ cone : ∀ e ∈ config σ, ⟨⟨q, place e⟩⟩ ≥ 0}` | The dual interior: the part of the cone no expression of σ opposes. | G33 (W3) |
| D15 | `IRV(σ) := vol(cone \ I(σ))`; `ι(σ) := IRV(σ) / (π/3)` | The interior residual, and its share of the cone's volume. | G33 (W4) |
| D16 | `Cdir(σ)`: the directions at A spanned by the cone and the expression places | Only directions from A matter. | G33 (W5) |

**Still ADDED (encoding choices, not ruled):** the bookkeeping words appeared, ceased, persists, moved in, moved out, outermost; and "finitely many expressions per state" where a theorem says so.

### E2. Theorems: the core (RULED; all proved in `Obelisk/Interior.lean`)

| ID | Statement | Plain | Lean |
|---|---|---|---|
| T18 | `I(σ) = cone ∩ (Cdir σ)*`; `Cdir` is a closure that respects ray dominance | Only directions from A matter. | `exprInterior_Cdir`, `cdir_domResp`, `Cdir` (a `ClosureOperator`) |
| T19 | `0 ≤ ι(σ) ≤ 1` | ι is a share. | `iotaE_mem`, `iota_mem` |
| T20 | `IRV(σ) = 0 ⇔ every expression of σ has departure 0` | The interior residual is zero exactly when every expression sits on the surface. | `irv_eq_zero_iff`, `irv_pos_iff`, `interior_residual_zero_iff` |
| T21 | One expression: `ι ≤ ½`, and its carved region depends only on its departure relative to the cone's radius at its height | One expression carves at most half the cone. | `carved_single_le_half`, `exprInterior_towardA_iff` |
| T22 | Further out on the same ray opposes everything the nearer place opposes | Ray dominance. | `exprInterior_rayDom`, `exprInterior_dominated` |
| T23 | Finite σ, A10: `I(σ) = ⋂ over expressed contents c of I({outermost expression of c})` | Only each content's outermost expression counts. | `exprInterior_outermost`, `exprInterior_outermost_iInter` |
| T24 | IRV falls ⇒ some content ceased or moved in; IRV rises ⇒ some content appeared or moved out | The two-routes law, with **no drawing rule**. | `interior_two_routes`, `interior_growth_routes` |
| T25 | `places(σ) ⊆ Cdir(σ′) ⇒ IRV(σ) ≤ IRV(σ′)` | The certificate: no new direction at A means no new carving. | `interior_certificate`, `irv_certificate` |
| T26 | An expression on the surface opposes nothing in the cone behind it | Section-6 answer: yes, it accounts for everything behind it. | follows from T20 and T22 |

### E3. Theorems linking inside and outside: CONDITIONAL only

**Condition for every row:** the drawing rule is dominance-respecting, e.g. the hull or shadow rule, and the same rule is used at both records. The hull, shadow and reach rules are **candidates**. No drawing rule is selected (§12; G08/S50).

| ID | Statement (under the condition) | Lean |
|---|---|---|
| T27 | The gap's two routes: gap falls ⇒ ceased or moved in; gap rises ⇒ appeared or moved out. Hull and shadow qualify; reach does not. | `two_routes`, `growth_routes`, `two_routes_window`, `hull_domResp`, `shadow_domResp`, `reach_not_domResp` |
| T28 | The two residuals move strictly opposite only in mixed windows | `residuals_oppose_needs_mixed` |
| T29 | Hull or shadow: gap = 0 ⇔ IRV = 0 ⇔ every departure is 0 | `zero_sets_agree_hull`, `zero_sets_agree_shadow` (and `_vol` forms) |
| T30 | Hull or shadow: `vol(S Δ Ī) = gap + IRV` | `totalGap_hull`, `totalGap_shadow` (and `_finite` forms) |
| T31 | Hull or shadow: H1 ⇔ "IRV is never zero". H1 stays a hypothesis (T17). | `H1_iff_interior_hull`, `H1_iff_interior_shadow` |
| T32 | For other admissible drawings the equivalence fails: under the cylinder drawing the gap is 2π/3 while IRV = 0 | `H1_interior_of_H1`, `H1_not_imp_exprReading`, `cyl_iota_one` |

**Models** (the results are not vacuous): `model_strict_shrink`, `model_strict_growth`, `model_totalGap_hull`, `model_surface`, `model_H1_hull`.

### E4. Limits (part of the ruling)

- **ι is never a reading.** It never enters L3, V or the State Law; it is a companion quantity only.
- **ι is never called compatibility.** It can reverse the departure order across heights.
- **The circle-segment formula f** (W7) was derived by hand and is not Lean-checked. It stays out of the theory unless it is proved.
- **The meaning of the 45° angles stays OPEN.** `restingInterior_iff` and `mirror_iff` show the 45° cone is its own dual interior only under the ruled pairing, which moves the question rather than answering it.
- **Content identity across records** is each application's declaration.
- **Unchanged:** A5; the State Law; L1, L2, L3, V; T9; A13 (the apex is reserved for A); S41 (A is only the origin of the pairing; nothing computes A).

### E5. A consequence to show Will

With the ruled pairing and the pole placement of G29 (S49), at A's own level **input opposes output and local opposes global**: poles half a turn apart are more than a right angle apart at A. S49 said only "a placement, not a claim of independence". This follows from the ruling; it is not a separate choice. It is listed for Will with the §2 wording (SECTION2-DRAFT.md).

### E6. Pending text

The approved §2 sentence "No additional modeled interior is required merely because the reference cone has an interior." is to be replaced. The draft is in SECTION2-DRAFT.md. **Nothing is recorded until Will says yes to the exact wording.**

