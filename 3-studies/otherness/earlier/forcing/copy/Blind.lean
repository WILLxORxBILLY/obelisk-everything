import Batches
import Cohen

/-! The finite collision is enough for non-recovery. If separate trials
can be filled independently, it also yields a Cohen projection with one
and the same doubled exchange class at every site. -/
namespace Forcing.Reconstruction.Copies.Copy
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable

open Order
noncomputable section

def doubledResult (v : Bag) : Read ((2:ℤ) • bothMark) :=
  proj ((2:ℤ) • bothMark) (atom ((2:ℤ) • v))

theorem fixed : doubledResult (bothMark + isMark) = doubledResult isMark := by
  have m := named_counterexample.2
  rw [map_sub,lift_atom,lift_atom,← gone,map_sub,sub_eq_zero] at m
  exact m

theorem no_decoder : ¬ Recovers doubledResult (NamedCharge.w bothMark) :=
  (split_iff _ _).mp (split_of_witness
    ⟨_,_,fixed,Ne.symm NamedCharge.separate.2.2.2⟩)

/-- Restrict the forcing alphabet to a single doubled exchange class. -/
abbrev Hidden := {v : Bag // doubledResult v = doubledResult isMark}

def otherBit (v : Hidden) : Bool :=
  chiB (NamedCharge.w bothMark isMark) (NamedCharge.w bothMark v.val)

theorem both_answers : Function.Surjective otherBit := by
  intro b
  cases b
  · exact ⟨⟨isMark,rfl⟩,by decide⟩
  · exact ⟨⟨bothMark+isMark,fixed⟩,NamedCharge.separate.2.2.1⟩

theorem one_record (p : Cond Hidden) (D : ℕ → Cofinal (Cond Hidden))
    (E : ℕ → Cofinal (Cond Bool)) (old : ℕ → ℕ → Bool) :
    ∃ g : ℕ → Hidden, p.Fits g ∧ (∀ i, doubledResult (g i).val = doubledResult isMark) ∧
      (∀ n, Cond.Meets g (D n)) ∧ (∀ n, Cond.Meets (otherBit ∘ g) (E n)) ∧
      (∀ n, otherBit ∘ g ≠ old n) := by
  let _ : Nonempty Hidden := ⟨⟨isMark,rfl⟩⟩
  obtain ⟨g,f,a,b,c⟩ := Cond.generic_projection otherBit both_answers p D E old
  exact ⟨g,f,fun i => (g i).property,a,b,c⟩

end
end Forcing.Reconstruction.Copies.Copy

#print axioms Forcing.Reconstruction.Copies.Copy.no_decoder
#print axioms Forcing.Reconstruction.Copies.Copy.one_record
