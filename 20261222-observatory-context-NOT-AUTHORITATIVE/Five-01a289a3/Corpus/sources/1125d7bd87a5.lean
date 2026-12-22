import Distributed
namespace Occurrence
open Actual Distributed

def occurs (flag : Bool) (x y : V) : Prop :=
  flag = true ∧ y = turn x

theorem static_turn : ∃ x : V, turn x ≠ x := ⟨0, by decide⟩

theorem frozen : ¬ ∃ x y, occurs false x y := by
  simp [occurs]

theorem active : ∃ x y, occurs true x y ∧ x ≠ y := by
  exact ⟨0, 1, ⟨rfl, by decide⟩, by decide⟩

theorem occurrence_iff_flag (b : Bool) :
    (∃ x y, occurs b x y) ↔ b = true := by
  constructor
  · rintro ⟨x,y,h,_⟩
    exact h
  · intro h
    exact ⟨0, turn 0, h, rfl⟩

theorem no_recovery :
    ¬ Actual.Recover (fun _ : Bool => Actual.edge) id := by
  unfold Actual.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro h
  exact Bool.false_ne_true (h false true rfl)

theorem minimum_repair {Y : Type} (probe : Bool → Y) :
    Actual.Recover (fun b => (Actual.edge, probe b)) id ↔ probe false ≠ probe true := by
  unfold Actual.Recover
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    exact Bool.false_ne_true (h false true (Prod.ext rfl e))
  · intro h x y e
    have k := congrArg Prod.snd e
    cases x <;> cases y <;> simp_all

#print axioms static_turn
#print axioms frozen
#print axioms active
#print axioms occurrence_iff_flag
#print axioms no_recovery
#print axioms minimum_repair
end Occurrence
