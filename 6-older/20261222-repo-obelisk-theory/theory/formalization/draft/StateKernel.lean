import Mathlib
import Obelisk.StateLaw

/-!
# Draft: state projection, configuration-only measurement, and where the trace acts

Status: **draft**, outside the preserved Lean project and imported by nothing.
`theory/proofs/lean/` is preserved evidence with its own inventory, so this file lives
under `theory/formalization/draft/` and is elaborated from the project with
`lake env lean ../../formalization/draft/StateKernel.lean`.

## What this file does

It states the TC-016/TC-018 distinctions over an **abstract** state type, and proves only
what follows structurally from them:

* `StateView` gives `config` and `trace` as projections from a state type `St`. The state
  itself is abstract and unenumerated: those two projections are named, not exhaustive,
  and any other determinant is left unrepresented rather than forced into `trace`.
* `config` does not determine the state when the trace differs.
* `gap` is a functional of the configuration; the reading reuses the project's
  `Normalization` interface and the project's start-minus-end convention
  (`WindowData.rawChange`), so a shrinking gap reads positive.
* two states with equal endpoint configurations have equal readings, whatever their
  traces are.
* a `TransitionLaw` interface, and a witness in which equal-configuration,
  different-trace states reach **different successor configurations**, with non-vacuity and
  both successor sets non-empty as part of the statement;
* that equal endpoint gaps give equal L3 but can give **different State Law verdicts**, so
  endpoint invariance is not equality of the whole reading.

## What this file does not do

`TransitionLaw` is a relational scaffold: `St → Set St`, with no probability structure and
no encoding of predictive sufficiency. It selects no kernel form, no trace mechanism, no
drawing rule, and no normalization beyond the project's existing interface. Nothing here
shows that a trace's contents are identifiable from data, that every trace difference
changes the next configuration, or that the preserved `Configurations` encoding is
contradicted: the open work is a bridge from that encoding to a richer state, not a
refutation of it.
-/

namespace Obelisk.Draft

open Obelisk

variable {St Trace Expression : Type*}

/-- A view of a full predictive state (St-S10, St-F6): the state type is abstract, and the
configuration and trace are projections from it. The pair is named, not exhaustive;
anything else the state carries is unrepresented rather than forced into `trace`. -/
structure StateView (St Trace Expression : Type*) where
  /-- The configuration projection (St-F7). -/
  config : St → Set Expression
  /-- A named, uninterpreted projection: what earlier moments leave behind. No mechanism,
  unit or contents are selected. -/
  trace : St → Trace

/-- A configuration projection alone does not determine the state: two states can share a
configuration and still differ (TC-016; TC-017). -/
theorem config_not_determining (v : StateView St Trace Expression) {s t : St}
    (ht : v.trace s ≠ v.trace t) : s ≠ t := by
  intro h
  exact ht (congrArg v.trace h)

/-- A drawing rule and its measurement, written as a functional of the configuration only.
The existing library's `gap` is the instance this stands for. -/
def gap (v : StateView St Trace Expression) (g : Set Expression → ℝ) (s : St) : ℝ :=
  g (v.config s)

/-- Equal configurations give equal measurements, whatever the traces are. -/
theorem gap_eq_of_config_eq (v : StateView St Trace Expression) (g : Set Expression → ℝ)
    {s t : St} (h : v.config s = v.config t) : gap v g s = gap v g t := by
  simp [gap, h]

/-- The window's raw signed change, with the project's convention: earlier gap minus later
gap, so a shrinking gap is positive (see `Obelisk.WindowData.rawChange`). -/
def rawChange (v : StateView St Trace Expression) (g : Set Expression → ℝ) (s t : St) : ℝ :=
  gap v g s - gap v g t

/-- L3 over the window, through the project's own `Normalization` interface (S20, S26,
S27). -/
def reading (v : StateView St Trace Expression) (n : Normalization) (g : Set Expression → ℝ)
    (s t : St) : ℝ :=
  n.toFun (rawChange v g s t)

/-- A reading lies in `[−1, 1]`, as L3 must (T3, T4): the normalization is the project's
bounded interface, not an arbitrary scalar. -/
theorem reading_mem_Icc (v : StateView St Trace Expression) (n : Normalization)
    (g : Set Expression → ℝ) (s t : St) :
    -1 ≤ reading v n g s t ∧ reading v n g s t ≤ 1 := by
  exact n.bounded _

/-- A shrinking gap reads positive, as the State Law requires (T6). -/
theorem reading_pos_of_gap_shrank (v : StateView St Trace Expression) (n : Normalization)
    (g : Set Expression → ℝ) {s t : St} (h : gap v g t < gap v g s) :
    0 < reading v n g s t := by
  unfold reading rawChange
  rw [n.pos_iff]
  linarith

/-- A reading depends only on the two endpoint configurations, not on the traces. Equal
endpoints give equal readings: the trace cannot change a reading computed from a fixed
pair of endpoint configurations (TC-018). -/
theorem reading_eq_of_endpoints (v : StateView St Trace Expression) (n : Normalization)
    (g : Set Expression → ℝ) {s s' t t' : St} (hs : v.config s = v.config s')
    (ht : v.config t = v.config t') : reading v n g s t = reading v n g s' t' := by
  unfold reading rawChange
  rw [gap_eq_of_config_eq v g hs, gap_eq_of_config_eq v g ht]

/-- A transition law on full states: a relation from a state to the states the next moment
may occupy. It has **no probability structure** and does not encode predictive
sufficiency. Its form is not selected. -/
def TransitionLaw (St : Type*) := St → Set St

/-- A two-factor toy state, used only for the witness below: a trace bit and one further
determinant that the projection does not name. -/
structure Toy where
  trace : Bool
  marker : Bool

/-- The toy's projections. The configuration depends on the second determinant and not on
the trace; the trace is the other bit. -/
def toyView : StateView Toy Bool Unit where
  config s := if s.marker then ∅ else {()}
  trace s := s.trace

/-- The toy's transition law: the second determinant is set from the trace. It is an
existence witness for the interface, not a proposed dynamics. -/
def toyNext : TransitionLaw Toy := fun s => {⟨s.trace, s.trace⟩}

/-- The toy's law is defined at every state, so no successor set is empty. -/
theorem toyNext_nonempty (s : Toy) : (toyNext s).Nonempty := ⟨_, rfl⟩

/-- The trace acts through the kernel: there are two **distinct** states with the *same*
configuration and *different* traces whose successor configurations differ, and both
successor sets are non-empty. Non-vacuity is part of the statement: an empty successor set
would make a pointwise inequality true for free. -/
theorem trace_changes_reachable_configuration :
    ∃ K : TransitionLaw Toy, ∃ s t : Toy,
      s ≠ t ∧ toyView.config s = toyView.config t ∧ toyView.trace s ≠ toyView.trace t ∧
      (K s).Nonempty ∧ (K t).Nonempty ∧
      ∃ u ∈ K s, ∃ w ∈ K t, toyView.config u ≠ toyView.config w := by
  have hne : (⟨true, true⟩ : Toy) ≠ ⟨false, true⟩ := by
    intro h
    exact absurd (congrArg Toy.trace h) (by simp)
  have htr : toyView.trace (⟨true, true⟩ : Toy) ≠ toyView.trace ⟨false, true⟩ := by
    simp [toyView]
  refine ⟨toyNext, ⟨true, true⟩, ⟨false, true⟩, hne, rfl, htr, ⟨_, rfl⟩, ⟨_, rfl⟩, ?_⟩
  exact ⟨_, rfl, _, rfl, by simp [toyView]⟩

/-- The same statement with the successors named, so the two reachable configurations are
visible rather than existentially hidden. -/
theorem trace_reaches_distinct_configurations :
    toyView.config (⟨true, true⟩ : Toy) = toyView.config ⟨false, true⟩ ∧
    toyView.config (⟨true, true⟩ : Toy) ≠ toyView.config (⟨false, false⟩ : Toy) ∧
    (⟨true, true⟩ : Toy) ∈ toyNext ⟨true, true⟩ ∧
    (⟨false, false⟩ : Toy) ∈ toyNext ⟨false, true⟩ := by
  refine ⟨rfl, by simp [toyView], ?_, ?_⟩ <;> simp [toyNext]

/-! ### Endpoint-invariant L3 is not the whole State Law reading

`reading` above is the L3 component only: it is a function of the two endpoint gaps. The State
Law's verdict for a window also depends on the named axiom, on L1 throughout the window, and on
whether L2 and L3 evidence is present. Two windows can therefore show the same endpoint gaps,
and the same L3, and still receive different verdicts. The formal statement is below; it is the
reason the draft's `reading` must not be read as "the reading". -/

/-- A window over `ℕ` used by both examples below. -/
def exampleWindow : Window ℕ := ⟨0, 1, by norm_num⟩

/-- A window with a complete record: a named axiom, L1 throughout, a known positive L2, and
both endpoint gaps shown. -/
noncomputable def completeWindow : WindowData ℕ Unit where
  W := exampleWindow
  axiomA := some ()
  L1 := fun _ _ => true
  L2 := some ⟨1 / 2, by constructor <;> norm_num⟩
  gapStart := some 1
  gapStop := some 0
  cut := by intro a ha s u hs hu; rfl

/-- The same two endpoint gaps, but no named axiom: the record is incomplete in a way that has
nothing to do with the gaps. -/
noncomputable def incompleteWindow : WindowData ℕ Unit where
  W := exampleWindow
  axiomA := none
  L1 := fun _ _ => true
  L2 := some ⟨1 / 2, by constructor <;> norm_num⟩
  gapStart := some 1
  gapStop := some 0
  cut := by intro a ha; cases ha

/-- Two windows with identical endpoint gaps and therefore identical L3, whose State Law
verdicts differ: the complete record reads, the incomplete one is absent. Endpoint invariance of
L3 does not extend to the verdict. -/
theorem same_gaps_different_verdict (n : Normalization) :
    completeWindow.L3 n = incompleteWindow.L3 n ∧
    (completeWindow.outcome n).number ≠ none ∧
    (incompleteWindow.outcome n).number = none := by
  refine ⟨by simp [WindowData.L3, WindowData.rawChange, completeWindow, incompleteWindow], ?_, ?_⟩
  · simp [completeWindow, WindowData.outcome, WindowData.OpThroughout, WindowData.L3,
      WindowData.rawChange, Outcome.number]
  · simp [incompleteWindow, WindowData.outcome, Outcome.number]

end Obelisk.Draft
