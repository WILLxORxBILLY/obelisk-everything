# Obelisk — syntax (draft 1, PROPOSED)

This page fixes the formal language: which expressions are well-formed. Meanings and laws are in RULES.md. The language is many-sorted and typed, and it embeds directly into Lean 4: each sort is a Lean type, each function symbol a Lean function, and each formula a Lean `Prop`.

**In plain words:** grammar for the theory. It says which combinations of symbols make sense ("L3 of a window") and which are nonsense ("L1 with no A", "L3 of a single record"). Some State Law rules are enforced here, by the grammar itself.

## 1. Sorts (types)

Base sorts, from SIGNATURE §1:
- `Moment` (linearly ordered)
- `Axiom`, `LocalSpace`
- `Point` (= ℝ³), `Region`
- `Axis`, `Pole`
- `Content`, `Agent`, `Expression`, `State`, `Record`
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
| T-Pl | `Γ ⊢ e : Expression` ⟹ `Γ ⊢ place e : {p : Point // p ∈ exterior}` | An expression's point is outside the cone **by type** (S13; G07). |
| T-Ray | `Γ ⊢ e : Expression`, `expresses e = c` ⟹ `height (place e) = (ray c).1 ∧ direction (place e) = (ray c).2` | Content fixes the ray (G24 Q20b). This is an equation carried by the type of `Expression`. |
| T-Sec5 | `Capacity`, `Work`, `Energy` and the gap are different types | "Required work = residual change" is ill-typed; no equation between them can be written (S30). |
| T-Ax | No function symbol has codomain `Axiom` except `axiomOf : LocalSpace → Axiom` and `invAxiom : Invocation → Option Axiom` | **Nothing computes A** from states, expressions, records or quantities (S41; Will 10-10). |

**Interior terms (G32, G33):**

| Rule | Form | Effect |
|---|---|---|
| T-Pair | `Γ ⊢ p q : Place` ⟹ `Γ ⊢ ⟨⟨q,p⟩⟩ : ℝ` (`pair (fromA q) (fromA p)`) | The dot product measured from A. |
| T-Opp | `Opp p q :⇔ ⟨⟨q,p⟩⟩ < 0` | "Opposes" is more than a right angle at A. |
| T-Int | `Γ ⊢ X : Set Place` ⟹ `Γ ⊢ exprInterior X : Set Point`, `irv X : ℝ≥0∞`, `iota X : [0,1]` | The dual interior, the interior residual, and its share. |
| T-Iota | No typing rule takes ι into `L2`, `L3`, `V` or `outcome` | **ι is never a reading** (G33 limits). Writing ι into a verdict is ill-typed. |

## 3. Formulas

```
φ ::= t₁ = t₂                             equality at one sort
    | t₁ < t₂ | t₁ ≤ t₂                   at Moment, ℝ, [0,1], [−1,1]
    | t ∈ R                               membership in a Region / Set
    | P t₁ … tₙ                           predicate (SIGNATURE §4): Operative, AFixed, OpThroughout, OffSomewhere, CutOK, L2Pos, L3Readable, ReadingDefined, Incompatible, WellFormed, HasState, Applicable, GoalDirected
    | ¬φ | φ ∧ ψ | φ ∨ ψ | φ → ψ | φ ↔ ψ
    | ∀ (x : τ), φ | ∃ (x : τ), φ
```

`GoalDirected g` reads: the expressions of agent g's content together form a pattern with a reference state as an attractor, which the pattern tends toward and returns to when disturbed (G27). It is primitive; no test is given.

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
