import Lift

/-! A nonempty closed walk survives exactly if it never uses a saved
vertex as a controller. On finite networks absence of a surviving
closed walk is equivalent to well-foundedness. -/
namespace Obelisk.Reversibility
open Obelisk.One Function Relation
variable {I P : Type} [Finite I] {G : I → I → Prop} {B : Set I}
variable {H : Op P} {i o e : P}

def BreaksCycles (G : I → I → Prop) (B : Set I) :=
  ∀ j, ¬TransGen (cut G B) j j

theorem finite_acyclic (R : I → I → Prop) :
    WellFounded R ↔ ∀ j, ¬TransGen R j j := by
  constructor
  · intro wf
    exact wf.transGen.irrefl.irrefl
  · intro ok
    have irr : Std.Irrefl (TransGen R) := ⟨ok⟩
    have tr : IsTrans I (TransGen R) := ⟨fun _ _ _ => TransGen.trans⟩
    exact (Finite.wellFounded_of_trans_of_irrefl (TransGen R)).mono
      (fun _ _ edge => .single edge)

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem saved_iff : Protects G B P ↔ BreaksCycles G B :=
  (criterion h io ie oe).trans (finite_acyclic _)

theorem full_iff :
    (∀ L : Rule I P, Local G L →
      ∃ T : Joint I P B → Joint I P B, Bijective T ∧
        ∀ v, T (v,fun _ => o) = record L B v) ↔ BreaksCycles G B :=
  (extension_iff h io ie oe).trans (finite_acyclic _)

theorem no_memory_iff :
    (∀ L : Rule I P, Local G L → Bijective (parallel L)) ↔ ∀ j, ¬TransGen G j j :=
  (all_bijective h io ie oe).trans (finite_acyclic _)

end Obelisk.Reversibility
#print axioms Obelisk.Reversibility.finite_acyclic
#print axioms Obelisk.Reversibility.saved_iff
#print axioms Obelisk.Reversibility.full_iff
#print axioms Obelisk.Reversibility.no_memory_iff
