import Obelisk
import Weights
open Futures Weights
namespace Erased
set_option autoImplicit false
#print axioms Obelisk.recovery_iff_constant_on_fibres
#check ObeliskSearch.memory_iff
def reading (_ : Bool) := future [false,false]
noncomputable def target (b : Bool) : ℝ := if b then (1:ℝ)/2 else (3:ℝ)/4
theorem same : future [false,false] = future [true,true] := by
  apply (histories (by simp [lang,admissible,next]) (by simp [lang,admissible,next])).mpr
  rfl
theorem witnesses :
    Law (run ((1:ℝ)/2) false) ∧ Law (run ((3:ℝ)/4) false) ∧
    run ((1:ℝ)/2) false [false,false] = (1:ℝ)/4 ∧
    run ((1:ℝ)/2) false [true,true] = (1:ℝ)/2 ∧
    run ((3:ℝ)/4) false [false,false] = (1:ℝ)/16 ∧
    run ((3:ℝ)/4) false [true,true] = (3:ℝ)/4 := by
  refine ⟨lawful (by norm_num) (by norm_num),lawful (by norm_num) (by norm_num),?_⟩
  norm_num [run,price,next]
theorem minimum :
    (¬ Native.Rec reading target) ∧
    ∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (reading b,tag b)) target ↔ tag false ≠ tag true := by
  have ne : target false ≠ target true := by norm_num [target]
  constructor
  · intro h
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true rfl)
  intro Z tag
  constructor
  · intro h e
    exact ne ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true (Prod.ext rfl e))
  · intro e
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro x y h
    have q := (Prod.mk.inj h).2
    cases x <;> cases y
    · rfl
    · exact (e q).elim
    · exact (e q.symm).elim
    · rfl
#print axioms same
#print axioms witnesses
#print axioms minimum
end Erased
