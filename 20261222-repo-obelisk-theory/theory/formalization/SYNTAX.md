# Obelisk — syntax (draft 1)

**Status: every item on this page is PROPOSED.** Only Will's words change a status. S52 approved the encoding as RULES.md and LEAN.md §3 state it (REVIEW.md); where a rule here restates a RULES.md item, that item's status is RULES.md's. This page adds no theory. The current model is stated in plain words in [theory/current.md](../current.md) and, as approved, in [theory/CURRENT-POSITION.md](../CURRENT-POSITION.md). Passages of earlier pictures once on this page are kept word for word in [the history file](../history/FORMAL-PAGES-history-20261114.md), section "SYNTAX.md" ([TC-047](../changes/TC-047-formal-pages-state-the-current-model.md), tracker #233).

This page fixes the formal language: which expressions are well-formed. Meanings and laws are in RULES.md. The language is many-sorted and typed, and it embeds directly into Lean 4: each sort is a Lean type, each function symbol a Lean function, and each formula a Lean `Prop`.

**In plain words:** grammar for the theory. It says which combinations of symbols make sense ("L3 of a window") and which are nonsense ("L1 with no A", "L3 of a single record"). Some State Law rules are enforced here, by the grammar itself.

## 1. Sorts (types)

Base sorts, from SIGNATURE §1 (TC-016/S54: full predictive State is not identical to its configuration projection; trace, target and observation are distinct roles, not an exhaustive decomposition):
- `Moment` (linearly ordered)
- `Axiom`, `LocalSpace`
- `Point` (= ℝ³), `Region`
- `Axis`, `Pole`
- `Agent`, `Expression`, `State`, `Record`, `Cell`, `Label`: the cell is the unit of space, one fixed spot (W-093); expression and content are no longer units (W-018), and an expression is what sits at a cell (W-093); an agent is not a cell and drives what is expressed across cells toward a target pattern (W-054, W-105).
- `Invocation`, `Window`
- `Outcome`, `Normalization`, `Dynamics`
- `Capacity`, `Work`, `Energy`

Built-in sorts: `Prop`, `Bool`, `ℝ`, `ℝ≥0`, `[0,1]`, `[−1,1]`, `Angle`.

Type constructors:
- `Option τ`: a known τ, or none ("missing").
- `Set τ`.
- `σ × τ`.
- `σ → τ`.
- Subtypes `{x : τ // φ x}`.

## 2. Terms

```
t ::= x                                   variable of any sort
    | c                                   constant (cone, apexPt, baseDisk, refSurface, exterior, posPole, negPole)
    | f t₁ … tₙ                           function symbol applied (SIGNATURE §3), arity- and sort-checked
    | some t | none                       known / missing
    | (t₁, t₂) | t.1 | t.2                pairs
    | fun (x : τ) => t                    abstraction
    | if φ then t₁ else t₂                definitional case split (φ decidable or classical)
```

Typing judgements have the form `Γ ⊢ t : τ`. The key typing rules follow; the rest are standard simple typing.

| Rule | Form | Effect |
|---|---|---|
| T-L1 | `Γ ⊢ a : Axiom`, `Γ ⊢ s : Moment` ⟹ `Γ ⊢ L1 a s : Bool` | There is **no term "L1 s" without an axiom**. "L1 when no A is fixed" cannot be written (§1; S42 Absent). |
| T-L2 | `Γ ⊢ W : Window` ⟹ `Γ ⊢ L2 W : Option [0,1]` | L2 is per window and may be missing. A missing value is never 0 (§3; G03, G14). |
| T-L3 | `Γ ⊢ n : Normalization`, `Γ ⊢ W : Window` ⟹ `Γ ⊢ L3 n W : Option [−1,1]` | L3 is per window. **There is no L3 of a record or of a moment** (S28 item 2; G16). |
| T-V | `Γ ⊢ x : [0,1]`, `Γ ⊢ y : [−1,1]` ⟹ `Γ ⊢ V x y : ℝ` | V applies only to known values. Missing values must be unpacked first, so "V of a missing L2" cannot be written. |
| T-Out | `Γ ⊢ n : Normalization`, `Γ ⊢ W : {W : Window // WellFormed W}` ⟹ `Γ ⊢ outcome n W : Outcome` | **Only well-formed windows get a verdict.** An incompatible window has no outcome term (G02). |
| T-Win | `Window` carries `start < stop` as part of its type | A window with fewer than two distinct moments is not a window (S28 item 2; G05). |
| T-Rec | `Γ ⊢ r : Record` ⟹ `Γ ⊢ recRV r : Option ℝ≥0` | A record shows a gap or doesn't (G13). |
| T-Pl | `Γ ⊢ e : Expression` ⟹ `Γ ⊢ place e : {p : Point // p ∈ exterior}` | An expression's point is outside the cone **by type** (S13; G07). For cells: `Γ ⊢ c : Cell` ⟹ `Γ ⊢ place c : {p : Point // p ∈ exterior ∧ height p < 1}`, the same point at every moment at which the cell is present (W-090); a point level with A is not an occupant (W-020); an expression's point is the point of the cell at which it sits (W-093). The Lean `Cells` structure gives a place per label and moment, an encoding older than W-090 (LEAN.md §8). |
| T-Sec5 | `Capacity`, `Work`, `Energy` and the gap are different types | "Required work = residual change" is ill-typed; no equation between them can be written (S30). |
| T-Ax | No function symbol has codomain `Axiom` except `axiomOf : LocalSpace → Axiom` and `invAxiom : Invocation → Option Axiom` | **Nothing computes A** from states, expressions, records or quantities (S41; Will 10-10). |

**Interior terms.** The rules T-Pair, T-Opp, T-Int and T-Iota typed the angle test from A, which W-091 ended (Will: "the angle test from A has no meaning. it does not belong in the theory."); they are kept word for word in the history file, and their Lean names stay as mathematics. No rule of them is restored. For one point W-103 sets W-091 aside: among the proved results, the cone, continued without end below A, is its own dual under the pairing measured from A exactly at 45°; "no meaning is given here to the pairing".

## 3. Formulas

```
φ ::= t₁ = t₂                             equality at one sort
    | t₁ < t₂ | t₁ ≤ t₂                   at Moment, ℝ, [0,1], [−1,1]
    | t ∈ R                               membership in a Region / Set
    | P t₁ … tₙ                           predicate (SIGNATURE §4): Operative, AFixed, OpThroughout, OffSomewhere, CutOK, L2Pos, L3Readable, ReadingDefined, Incompatible, WellFormed, HasState, Applicable, GoalDirected
    | ¬φ | φ ∧ ψ | φ ∨ ψ | φ → ψ | φ ↔ ψ
    | ∀ (x : τ), φ | ∃ (x : τ), φ
```

`GoalDirected g` reads: agent g drives what is expressed across cells toward its reference configuration, an attractor, and back to it when disturbed (W-054, W-105). It is primitive; no test is given.

**Named but never asserted** (they occur only as hypotheses of conditional results): `Stigmergy`, `InternalMotion`, `H1_SurfaceAsymptoticLimit`.

## 4. Abbreviations used in RULES

| Abbreviation | Expands to |
|---|---|
| `(t′, t]` | `{s : Moment // start W < s ∧ s ≤ stop W}` |
| `A(W)` | `invAxiom (inv W)` : `Option Axiom` |
| `gapAt r` | `recRV r` |
| `rawChange W` | `do g′ ← gapAt (rec at start W); g ← gapAt (rec at stop W); pure (g′ − g)`, i.e. earlier gap minus later gap (G12, G16) |
| `departure p` | `axisDist p − (1 − height p)` |
| `vol R` | Lebesgue volume of R (Mathlib `MeasureTheory.volume`) |

## 5. Not typed here (2026-11-14, TC-045)

The approved text's two fields and boundary (W-105), the surface conjecture (W-095), the cast (W-100), arrivals that add (W-097), the trunk choices (W-098), the top point (W-099, W-105), modal reachability (W-104) and the proved results (W-103) have no sort, term or rule on this page; see [SIGNATURE.md](SIGNATURE.md) §7. T-L3 types the approved $L3$, the change between the records at t′ and t; what $L3$ reads beside that definition is recorded as open in [GAPS.md](GAPS.md), not changed here.
