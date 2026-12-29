import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Finite histories may mix physical turns and autonomous operations.
    Projected addresses and all observed linear readings remain identical. -/
set_option autoImplicit false
namespace Hidden
open Finset
variable {A X G R : Type} [AddCommGroup G] [AddCommGroup R]
variable (next : A → X → X) (d e : A → X → G) (h : G →+ R)
def program (f : A → X → G) (s : X × G) (a : A) : X × G :=
  (next a s.1, s.2 + f a s.1)
def read (s : X × G) := (s.1,h s.2)

theorem mixed (eq : ∀ a i, h (d a i) = h (e a i))
    (s t : X × G) (same : read h s = read h t) (w : List A) :
    read h (w.foldl (program next d) s) = read h (w.foldl (program next e) t) := by
  induction w generalizing s t with
  | nil => exact same
  | cons a w ih =>
    apply ih
    obtain ⟨i,u⟩ := s
    obtain ⟨j,v⟩ := t
    simp only [read,Prod.mk.injEq] at same
    simp only [read,program,map_add,same.1,same.2,eq]

theorem sharp {I : Type} [Fintype I] (m : I → ℕ) (live : ∀ i, 1 ≤ m i) (r : I) :
    m r + Fintype.card I ≤ (∑ i, m i) + 1 := by
  classical
  have small : m r - 1 ≤ ∑ i, (m i - 1) :=
    single_le_sum (f:=fun i => m i - 1) (fun _ _ => Nat.zero_le _) (mem_univ r)
  have hz : (∑ i, m i) = ∑ i, ((m i - 1) + 1) :=
    sum_congr rfl (fun i _ => (Nat.sub_add_cancel (live i)).symm)
  rw [sum_add_distrib] at hz
  simp only [sum_const,card_univ,nsmul_eq_mul,mul_one,Nat.cast_id] at hz
  omega

#print axioms mixed
#print axioms sharp
end Hidden
