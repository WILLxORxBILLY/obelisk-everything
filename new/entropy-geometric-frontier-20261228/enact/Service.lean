import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! An independent dispatch succeeds on a record match if the answer
can be reproduced by the idle or the active operation. -/
set_option autoImplicit false
noncomputable section
namespace Service
open Finset
variable {I : Type*} [Fintype I] [Nonempty I] {X : I → Type*}
variable [∀ i, Nonempty (X i)]

def accepts (x y z : Bool) : Bool := (x == z) || (y == z)
def choice (x y z : Bool) : Bool := if xor x z then y else x
theorem decide_local : ∀ x y z, (choice x y z == z) = accepts x y z := by decide

def fraction (live x y : Bool) : ℝ :=
  if live then
    ((if accepts x y false then 1 else 0 : ℝ) +
     (if accepts x y true then 1 else 0 : ℝ))/2
  else 1

theorem formula (c x y : Bool) :
    fraction c x y = if c && (x == y) then (1:ℝ)/2 else 1 := by
  cases c <;> cases x <;> cases y <;> norm_num [fraction,accepts]

def score (p : I → ℝ) (c : I → Bool) (f g : ∀ i, X i → Bool)
    (i : I) (x : X i) := p i * fraction (c i) (f i x) (g i x)
def base (I : Type*) [Fintype I] : ℝ := 1 / (Fintype.card I : ℝ)
theorem positive : 0 < base I := by
  have h : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  exact one_div_pos.mpr h

theorem total : (∑ _i : I, base I) = 1 := by
  simp only [sum_const,card_univ,nsmul_eq_mul,base]
  have h : 0 < (Fintype.card I : ℝ) := by exact_mod_cast Fintype.card_pos
  field_simp

theorem unique (p : I → ℝ) (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1)
    (c : I → Bool) (f g : ∀ i, X i → Bool) :
    (∀ i x, base I ≤ score p c f g i x) ↔
    (∀ i, p i = base I) ∧ (∀ i, c i = true → ∀ x, f i x ≠ g i x) := by
  constructor
  · intro h
    have lo (i : I) : 0 ≤ p i - base I := by
      obtain ⟨x⟩ := (inferInstance : Nonempty (X i))
      have a := h i x
      rw [score,formula] at a
      split at a <;> linarith [hp i]
    have eq (i : I) : p i = base I := by
      have z : ∑ j, (p j - base I) = 0 := by rw [sum_sub_distrib,one,total,sub_self]
      exact sub_eq_zero.mp ((sum_eq_zero_iff_of_nonneg (fun j _ => lo j)).mp z i (mem_univ _))
    refine ⟨eq,?_⟩
    intro i live x e
    have a := h i x
    simp [score,formula,live,e,eq] at a
    linarith [positive (I:=I)]
  · rintro ⟨eq,ok⟩ i x
    rw [score,formula,eq]
    cases h : c i with
    | false => simp
    | true => simp [ok i h x]

omit [Nonempty I] in
theorem weighted (p : I → ℝ) (one : ∑ i, p i = 1) (bad : I → Bool)
    (t : ℝ) (bound : ∀ i, t ≤ p i * (if bad i then 1/2 else 1)) :
    ((Fintype.card I : ℝ) + (univ.filter (fun i => bad i = true)).card) * t ≤ 1 := by
  have a (i : I) : t + (if bad i = true then t else 0) ≤ p i := by
    have s := bound i
    cases k : bad i <;> simp [k] at s ⊢ <;> linarith
  have b := sum_le_sum (s:=univ) (fun i _ => a i)
  rw [sum_add_distrib,← sum_filter,sum_const,sum_const,one,card_univ,
      nsmul_eq_mul,nsmul_eq_mul,← add_mul] at b
  exact b

theorem packet :
    (1:ℝ)/294 / (1/294/512) = 512 ∧
    (8:ℝ)/294 = 4/147 ∧
    (((269:ℝ)-17)/294)^2+8/294 = 16/21 ∧
    64*(8/294:ℝ) = 3*(16/21)^2 ∧ (1:ℝ)/302 < 1/294 := by norm_num

#print axioms decide_local
#print axioms formula
#print axioms positive
#print axioms total
#print axioms unique
#print axioms weighted
#print axioms packet
end Service
