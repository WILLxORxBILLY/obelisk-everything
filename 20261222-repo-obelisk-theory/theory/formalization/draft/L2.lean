import Mathlib
import Obelisk.StateLaw

/-!
# Draft: candidate finite-unit and regional state architecture

The historical filename and namespace are retained for provenance. This is not the
ruled, supplied system-level scalar L2 and does not compute that scalar. The finite-unit
product, coupling, references and tolerances are application-supplied candidate data,
not newly ruled primitives or an exhaustive definition of predictive state.

`unitDistance` and `regionDistance` are supplied reference discrepancies; no theorem
identifies them with radial departure from A's cone. Heights are unrestricted real
functions here. Reusing `d / (1 - h)` does not import the geometric result
`interior_share_relDep`, whose domain requires height below 1.

`unitReading` and `regionReading` are normalized diagnostics, not `WindowData.L3`
or State Law verdicts. Their range theorems do not establish that identification.
Cells, agents, loops, and competence are not primitive declarations here.
-/

namespace Obelisk.L2Draft

open Obelisk

universe u v w z

/-- The structural data of a finite coupled collection of local units.  `H` is a laminar
family of subsets of `V`; every indexed region has its own configuration type, reference,
and tolerance. -/
structure Primitives where
  /-- Finite vertex/unit type. -/
  V : Type u
  finiteV : Fintype V
  /-- Local state at each unit. -/
  X : V → Type v
  /-- The boundary predicate for the local state of each unit. -/
  boundary : ∀ v, X v → Prop
  /-- Directed coupling weights.  A nonzero weight is an edge. -/
  coupling : V → V → ℝ
  /-- Declared regions. -/
  H : Set (Set V)
  /-- Regions are nested or disjoint. -/
  laminar : ∀ R S, H R → H S → R ⊆ S ∨ S ⊆ R ∨ Disjoint R S
  /-- A region paired with evidence that it was declared. -/
  C : {R : Set V // H R} → Type w
  /-- Unit reference values. -/
  unitReference : ∀ v, X v
  /-- Aggregated regional reference values. -/
  regionReference : ∀ R : {R : Set V // H R}, C R
  /-- Unit absolute displacement from its reference. -/
  unitDistance : ∀ v, X v → ℝ
  /-- Unit height relative to the constitutive end. -/
  unitHeight : ∀ v, X v → ℝ
  /-- Regional absolute displacement from its aggregated reference. -/
  regionDistance : ∀ R : {R : Set V // H R}, C R → ℝ
  /-- Regional height relative to the constitutive end. -/
  regionHeight : ∀ R : {R : Set V // H R}, C R → ℝ
  /-- Unit viability tolerances. -/
  unitTolerance : V → ℝ
  /-- Regional viability tolerances. -/
  regionTolerance : ∀ _R : {R : Set V // H R}, ℝ

namespace Primitives

/-- The declared region index type. -/
abbrev Region (A : Primitives) := {R : Set A.V // A.H R}

/-- The finite directed graph determined by nonzero coupling. -/
def Edge (A : Primitives) (v w : A.V) : Prop := A.coupling v w ≠ 0

/-- Product state space: local states, one configuration coordinate per declared region,
and an unconstrained surrounding/world coordinate. -/
def State (A : Primitives) (W : Type z) :=
  (∀ v : A.V, A.X v) × (∀ R : A.Region, A.C R) × W

/-- A deterministic update law together with its declared admissible invariant. -/
structure Dynamics (A : Primitives) (W : Type z) where
  admissible : State A W → Prop
  update : State A W → State A W
  preserves : ∀ s, admissible s → admissible (update s)

/-- Candidate scaling of a supplied discrepancy. This is total real division, including
Lean's zero-denominator convention, not a proved bridge to geometric cone departure. -/
noncomputable def coneDeparture (d h : ℝ) : ℝ := d / (1 - h)

/-- Unit departure obtained from absolute displacement and height by the cone rule. -/
noncomputable def unitDeparture (A : Primitives) (v : A.V) (x : A.X v) : ℝ :=
  coneDeparture (A.unitDistance v x) (A.unitHeight v x)

/-- Regional departure obtained from aggregated displacement and height by the cone rule. -/
noncomputable def regionDeparture (A : Primitives) (R : A.Region) (c : A.C R) : ℝ :=
  coneDeparture (A.regionDistance R c) (A.regionHeight R c)

/-- Start-minus-end raw change for a unit departure.  Positive means the departure shrank. -/
noncomputable def unitRawChange (A : Primitives) (s t : State A W) (v : A.V) : ℝ :=
  unitDeparture A v (s.1 v) - unitDeparture A v (t.1 v)

/-- The existing bounded normalization applied to a unit's start-minus-end departure. -/
noncomputable def unitReading (A : Primitives) (n : Normalization) (s t : State A W) (v : A.V) : ℝ :=
  n.toFun (unitRawChange A s t v)

/-- Start-minus-end raw change for a regional departure. -/
noncomputable def regionRawChange (A : Primitives) (s t : State A W) (R : A.Region) : ℝ :=
  regionDeparture A R (s.2.1 R) - regionDeparture A R (t.2.1 R)

/-- The existing bounded normalization applied to a region's start-minus-end departure. -/
noncomputable def regionReading (A : Primitives) (n : Normalization) (s t : State A W) (R : A.Region) : ℝ :=
  n.toFun (regionRawChange A s t R)

/-- The local and regional product state space is nonempty when every supplied coordinate type
is nonempty. -/
theorem state_nonempty (A : Primitives) (W : Type z) [Nonempty W]
    [∀ v : A.V, Nonempty (A.X v)] [∀ R : A.Region, Nonempty (A.C R)] :
    Nonempty (State A W) := by
  exact ⟨(fun v => Classical.choice (inferInstance : Nonempty (A.X v)),
    fun R => Classical.choice (inferInstance : Nonempty (A.C R)),
    Classical.choice (inferInstance : Nonempty W))⟩

/-- An update law is total on declared admissible states and maps them back to that set. -/
theorem update_total_on_admissible (A : Primitives) (D : Dynamics A W) {s : State A W}
    (hs : D.admissible s) : ∃ t : State A W, t = D.update s ∧ D.admissible t :=
  ⟨D.update s, rfl, D.preserves s hs⟩

/-- All finite iterates of a declared admissible state exist and remain admissible. -/
theorem iterates_exist (A : Primitives) (D : Dynamics A W) {s : State A W}
    (hs : D.admissible s) : ∀ n : ℕ, ∃ t : State A W,
      t = D.update^[n] s ∧ D.admissible t := by
  intro n
  induction n with
  | zero => exact ⟨s, rfl, hs⟩
  | succ n ih =>
      rcases ih with ⟨t, ht, hat⟩
      refine ⟨D.update t, ?_, D.preserves t hat⟩
      rw [Function.iterate_succ_apply', ← ht]

/-- Every normalized unit diagnostic lies in `[−1, 1]`; this is not a State Law verdict. -/
theorem unitReading_mem_Icc (A : Primitives) (n : Normalization) (s t : State A W)
    (v : A.V) : -1 ≤ unitReading A n s t v ∧ unitReading A n s t v ≤ 1 :=
  n.bounded _

/-- Every normalized regional diagnostic lies in `[−1, 1]`; this is not a State Law verdict. -/
theorem regionReading_mem_Icc (A : Primitives) (n : Normalization) (s t : State A W)
    (R : A.Region) : -1 ≤ regionReading A n s t R ∧ regionReading A n s t R ≤ 1 :=
  n.bounded _

end Primitives
end Obelisk.L2Draft
