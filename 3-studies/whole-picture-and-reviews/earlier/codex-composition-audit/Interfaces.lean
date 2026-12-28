import Blind
import Bounds
import Composition
import Code
import Core
import Cuts
import Join
import PairViews
import Trace
import Confinement
import Link

set_option autoImplicit false
namespace CodexCompositionAudit
open Recursive

/-- Any enrichment computed from the same static comparison and answer tables
    still identifies these two plans. This includes derived Boolean joins. -/
theorem occurrence_cannot_follow_from_static_postprocessing
    {A R : Type} (D : A → A → Bool) (a b : A)
    (postprocess : (Term A → Term A → Bool) → ((A → A → Bool) → Bool) → R) :
    ¬ Forcing.Recovers (fun p => postprocess (pair D) (Occurrence.answers p))
      Occurrence.asked := by
  rw [Forcing.Recovers, Obelisk.recovery_iff_constant_on_fibres]
  intro recover
  have same := congrArg (postprocess (pair D)) (Occurrence.erase a b (.out false))
  exact Bool.noConfusion (recover (Occurrence.active a b (.out false)) (.out false) same)

/-- A newly represented profile leaves the join on the original edge intact. -/
theorem old_edge_join_survives_extension {A I : Type}
    (D : A → A → Bool) (q : I → Term A) {a b : A} (edge : D a b = true)
    (x y : Bool) :
    Occurrence.joinReading (Presence.extend D q) (.inl a) (.inl b) x y =
      Occurrence.joinReading D a b x y := by
  have oldEdge : Presence.extend D q (.inl a) (.inl b) = true := edge
  rw [Occurrence.join_reading_eq oldEdge, Occurrence.join_reading_eq edge]

/-- If a record supplies both occurrence bits, the join gives exact recovery.
    The evaluation plans and their trace fields are inputs to this theorem. -/
theorem joined_occurrence_from_tagged_plans {A : Type} (D : A → A → Bool)
    {a b : A} (edge : D a b = true) :
    Forcing.Recovers
      (fun p : Occurrence.Plan A × Occurrence.Plan A =>
        (Occurrence.record D p.1, Occurrence.record D p.2))
      (fun p => Occurrence.asked p.1 || Occurrence.asked p.2) := by
  refine ⟨fun r => Occurrence.joinReading D a b r.val.1.2 r.val.2.2, ?_⟩
  intro p
  exact Occurrence.join_reading_eq edge (Occurrence.asked p.1) (Occurrence.asked p.2)

#check Occurrence.no_recovery
#check Occurrence.noOperand
#check Otherness.Memory.noNewDirection
#check Otherness.Memory.cycle
#check Otherness.Link.fromOneMove
#print axioms occurrence_cannot_follow_from_static_postprocessing
#print axioms old_edge_join_survives_extension
#print axioms joined_occurrence_from_tagged_plans
end CodexCompositionAudit
