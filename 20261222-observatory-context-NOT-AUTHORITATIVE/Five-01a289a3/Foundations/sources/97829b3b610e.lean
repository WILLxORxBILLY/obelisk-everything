import Obelisk
import Weights
open Futures Weights
namespace Physical
set_option autoImplicit false
#print axioms Obelisk.recovery_iff_constant_on_fibres
#check ObeliskSearch.memory_iff

def last (h : Bool × Bool) : Bool := h.1 ^^ h.2
noncomputable def weight (p : ℝ) (h : Bool × Bool) : ℝ :=
  if h = (false,false) then (1-p)^2
  else if h = (false,true) then (1-p)*p
  else if h = (true,true) then p
  else 0
noncomputable def observable (p x y : ℝ) : ℝ :=
  weight p (false,false)*x + weight p (false,true)*y +
  weight p (true,false)*y + weight p (true,true)*x

theorem law :
  Law (run ((1:ℝ)/4) false) ∧ Law (run ((3:ℝ)/4) false) := by
  exact ⟨lawful (by norm_num) (by norm_num),lawful (by norm_num) (by norm_num)⟩

theorem pushforward (x y : ℝ) :
    observable ((1:ℝ)/4) x y = observable ((3:ℝ)/4) x y := by
  norm_num [observable,weight]
  ring

theorem hidden :
    weight ((1:ℝ)/4) (false,false) = (9:ℝ)/16 ∧
    weight ((3:ℝ)/4) (false,false) = (1:ℝ)/16 ∧
    weight ((1:ℝ)/4) (true,true) = (1:ℝ)/4 ∧
    weight ((3:ℝ)/4) (true,true) = (3:ℝ)/4 := by
  norm_num [weight]

def read (_ : Bool) : ℚ × ℚ := (13/16,3/16)
def target (b : Bool) : ℚ := if b then 9/16 else 1/16
theorem repair :
    (¬ Native.Rec read target) ∧ ∀ (Z : Type) (tag : Bool → Z),
      Native.Rec (fun b => (read b,tag b)) target ↔ tag false ≠ tag true := by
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

theorem paths :
    future [false,false] = future [true,true] ∧
    run ((1:ℝ)/4) false [false,false] = (9:ℝ)/16 ∧
    run ((1:ℝ)/4) false [true,true] = (1:ℝ)/4 := by
  refine ⟨?_,?_⟩
  · apply (histories (by simp [lang,admissible,next]) (by simp [lang,admissible,next])).mpr
    rfl
  · norm_num [run,price,next]

#print axioms law
#print axioms pushforward
#print axioms hidden
#print axioms repair
#print axioms paths
end Physical
