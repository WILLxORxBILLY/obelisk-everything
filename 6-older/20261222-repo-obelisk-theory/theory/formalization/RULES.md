# Obelisk — rules (draft 1; encoding APPROVED by Will in five items, 2026-10-11, not ratified: see REVIEW.md)

Axioms, definitions, the State Law as a type rule, and the theorems Lean is to prove. Each item cites its source. **R** means the content is fixed by a ruling: S1–S43, the approved text, or Will's answers (GAPS.md, 2026-10-11). **ADDED** means no ruling supplies it. Will approved the encoding in five items (S52, 2026-10-11): "I approved the formal encoding (RULES.md) in five items: A, space and windows; the State Law as a calculation; the geometry; states and the gap; what is left out and the encoding choices." Approved, not ratified ([STATUS.md](STATUS.md)).

*Reading, 2026-11-14 (TC-046; agent-written):* the type and function names in the rows below (`Expression`, `place`, `config`, `expresses`) are the Lean's names from October (an expression as a unit is history, W-018, W-093), and the Lean does not link `Expression` to a cell (its `Placement` maps an expression to a content and to a place; see [LEAN.md](LEAN.md), the reading note at its top, gap (1)); the approved text ([CURRENT-POSITION.md](../CURRENT-POSITION.md)) says that the cell is the unit of space, one fixed spot, the same point at every moment at which it is present (W-093, W-018, W-090), with Will's caution: "i want to err on the side of caution calling cells "fixed". in the physics sense yes we are doing coordinate transformation which i want to make clear." (W-101); that expression is what sits at a cell (W-093); that there is no content (W-105) and no cylinder (W-092); and that the angle test from A is not part of the theory (W-091). The dated notes that stood here, the rows taken out of sections A, B and D, and section E are history: [RULES-notes-20261114.md](../history/RULES-notes-20261114.md) and [RULES-section-E-archived-20261114.md](../history/RULES-section-E-archived-20261114.md).

**In plain words:**
- **Axioms** are what the theory assumes.
- **Definitions** name things built from other things, and add no assumptions.
- **The State Law** is a definition: it computes a verdict for each window. It is not a claim about the world (brief; S42).
- **Target theorems** are what must then follow by logic alone.

Inference rules are those of Lean 4's logic, with classical reasoning. Nothing is added to them. Under TC-016 and S54, `config` is a projection of the non-exhaustive full predictive state, not its identity. The geometric `stateSpace`, residual and gap remain configuration-based. Reference/target patterns, retained response and observations have distinct roles; no prototype dynamics or trace-sensitive geometry is selected. Existing formal equations and the State Law are unchanged.

## A. Axioms

| ID | Axiom | Plain | Source | Basis |
|---|---|---|---|---|
| A1 | `space a = space b → a = b` | Different A, different space. | S10, S11, S23 | R |
| A2 | `axiomOf (space a) = a` | Each space has the A that defines it. | S41 | R |
| A3 | `start W ∈ invSpan (inv W) ∧ stop W ∈ invSpan (inv W)`, and the span is an interval | A window lies inside one invocation. | S42; G06 | R |
| A4 | `∀ W, CutOK W` | Windows are cut at every change of L1. | S42 | R |
| A5 | `cone ⊆ stateSpace σ` | The state space surrounds the cone. | G08 (Will: "difference in volume between the state space and the axiomatic domain space") | R |
| A6 | `e ∈ config σ → place e ∈ stateSpace σ` | The state space contains every expression of the state. Containment of every cell is not settled: asked "must the envelope contain every cell?", Will: "Idk yet" (W-029). Lean's `StateSpace` never encoded it (`drawn` does). | G08; D2 open | R (not settled) |
| A7 | `stateSpace σ ⊆ {p : 0 ≤ height p ≤ 1}` | Nothing lies below the material end or above A. | S40; G08 | R |
| A8 | `vol (stateSpace σ) < ∞` | The gap is finite. | G08 | R (asked as part of Q14) |
| A9 | `e ∈ config (stateAt S s) → exprMoment e = s` | The configuration projection holds the expressions present at its moment, each at its position; each sits at a cell, the same point at every moment (W-090, W-093). | G07, G21; TC-020 | R |
| A11 | `n 0 = 0 ∧ StrictMono n ∧ ∀ x, −1 ≤ n x ≤ 1`, for every admissible `n` | What any normalization must do. | S20; G11 | R |
| A12 | `compat` strictly decreases in departure, and `departure e = 0 → compat e = 1` | Closer to the surface means more compatible. Stands for cells (Q20c P4; TC-020). | G24 (Q20c) | R |
| A13 | `place e` is on or beyond the reference surface and is not the apex (by type); **for cells (TC-020, W-018, W-020): and `height (place e) < 1`** | Cells lie on or outside the cone (S13; G07; W-018), and expression sits at cells (W-093); the apex is reserved for A; a point level with A is not an occupant of A's space ("sliding straight out would constitute another A altogether", clarified "I thought you meant level with A"). This is an exclusion from the occupant domain, never a relation from an occupant to an Axiom (I02). `Cells.height_lt_one` encodes it; `Place.Outside` (the old encoding) still admits height 1 off the axis. | S13; S39; G07; review item 3 (Will 2026-10-11); TC-020 R1, R5 | R |

**Deliberately not axioms:**
- the input pole's relation to height (S40);
- whether the gap reaches zero (G25);
- H1, stigmergy and internal motion (each is used only as a stated hypothesis);
- any normalization formula, compatibility formula or drawing rule for the state space (§12);
- any driving law (S27);
- any law linking L2 with L3, departure or work (§4, S29, S30).

Nor, in the approved text, is any of these an axiom: the drawing rule of the state space ("Its drawing rule stays open"); a cylinder ("No cylinder. No need for it", W-092); a law of either field or of the boundary ("No law of either field or of the boundary is chosen.", W-105); a formula for activation (L2 stays given from outside: "Keep it given from outside", W-055).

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
| T10 | `vol cone = π/3`; the cylinder room is `2π/3`; the candidate `n x = x / (2π/3)` satisfies A11 on gaps within the cylinder | History: the cylinder clauses are history (W-092: "No cylinder. No need for it"); no normalization built on the cylinder is a candidate and no formula is selected (S45). The cone's volume, `vol cone = π/3`, stands, and the Lean theorem stands as mathematics. | G10, G11 | Mathlib volume |
| T11 | If the records are accurate, `L3 n W = n (true gap at t′ − true gap at t)` | Faithful records give the true L3. | G13 | — |
| T12 | `departure e₁ < departure e₂ → compat e₁ > compat e₂` | More departure means less compatibility. | G24 | A12 |
| T13 | There is a model where input-direction expressions occur at every height | No necessary input lean (consistency). For cells the domain is [0,1) (TC-020, W-020); the Lean theorem's [0,1] statement stands as mathematics. | S40; TC-020 | a model |
| T14 | The axioms have a model, with nonempty windows, a reading, and each of the three reports | The theory is not vacuous. | — | a model |
| T15 | The apex angle is 90° and the slant is √2 | Facts behind Will's open remark. | G10 remark | — |
| T16 | If L1 switches finitely often in each bounded stretch, the cut windows cover every moment | The conditional coverage theorem. | G28 | added condition, stated |
| T17 | Every result that uses H1, stigmergy or internal motion states it as a hypothesis | Hypotheses stay labelled (§6). | S31; G25 | by construction |

## History (not current)

The notes of 2026-10-22 to 2026-11-14 and the rows A10, D9, D10 as they stood are in [RULES-notes-20261114.md](../history/RULES-notes-20261114.md); section E, the interior accounted from outside, ended by W-091 (TC-036), W-085 to W-087 (TC-032) and W-090, is in [RULES-section-E-archived-20261114.md](../history/RULES-section-E-archived-20261114.md).
