import Activation
set_option autoImplicit false
noncomputable section
namespace Operand
open Otherness.Return Activation
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {x y r : V}

def flat (B : LinearMap.BilinForm F V) (r x y : V) :=
  (turn B (x+y+r) x + x) + (r + (turn B r x + x))

theorem parallelLaw (a : B.IsAlt) (h : B x y = 1) (r : V) :
    flat B r x y = (1 + B x r) • (x+y) := by
  unfold flat
  rw [difference,map_add,map_add,a.self_eq_zero,h,zero_add,smul_add,add_assoc]
  have j : (1 + B x r) • r + (r + B x r • r) = 0 := by
    rw [add_smul,one_smul,double]
  rw [difference,j,add_zero]

theorem parity (w x y z : F) :
    (∃ c u v : F, w = c ∧ x = c+v ∧ y = c+u ∧ z = c+u+v) ↔
    w+x+y+z = 0 := by
  exact (by decide +kernel : ∀ a b c d : F,
    (∃ e i j : F, a = e ∧ b = e+j ∧ c = e+i ∧ d = e+i+j) ↔
    a+b+c+d = 0) w x y z

theorem sameExceptZero (a : B.IsAlt) (h : B x y = 1)
    (p : B x r ≠ 0 ∨ B y r ≠ 0) :
    flat B r x y = signal B r x y := by
  rw [parallelLaw a h,pulse a]
  rcases binary (B x r) with i|i <;> rcases binary (B y r) with j|j <;>
    simp [i,j,show (1:F)+1=0 by decide] at p ⊢

theorem separate (a : B.IsAlt) (h : B x y = 1)
    (i : B x r = 0) (j : B y r = 0) :
    y + flat B r x y = x ∧ y + signal B r x y = y ∧
    B x (y + flat B r x y) ≠ B x (y + signal B r x y) := by
  have e : y+(x+y)=x := by rw [add_comm x y,←add_assoc,double,zero_add]
  rw [parallelLaw a h,pulse a,i,j,add_zero,one_smul,e,zero_mul,zero_smul,add_zero]
  exact ⟨rfl,rfl,by rw [a.self_eq_zero,h]; exact zero_ne_one⟩

theorem profile (B : LinearMap.BilinForm F V) (x y r : V) :
    B (x+y) r = B x r + B y r := by rw [map_add,LinearMap.add_apply]

#print axioms parallelLaw
#print axioms parity
#print axioms sameExceptZero
#print axioms separate
#print axioms profile
end Operand
