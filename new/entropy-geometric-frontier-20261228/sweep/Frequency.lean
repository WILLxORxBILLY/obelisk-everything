import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Prod

/-! Counts of an observable under a common list of bijections.
    No distribution is assigned to the starts. -/
set_option autoImplicit false
namespace PacketFrequency
variable {I J A : Type} [Fintype I] [Fintype J] [Fintype A]
open Finset

def count (U : J → Equiv.Perm I) (q : I → ℕ) (x : I) := ∑ t, q (U t x)

theorem total (U : J → Equiv.Perm I) (q : I → ℕ) :
    ∑ x, count U q x = Fintype.card J * ∑ x, q x := by
  unfold count
  rw [sum_comm]
  calc
    _ = ∑ _t : J, ∑ x, q x := by
      refine sum_congr rfl fun t _ => ?_
      exact Fintype.sum_equiv (U t) _ _ (fun _ => rfl)
    _ = _ := by simp

theorem independent (U : J → Equiv.Perm I) (q : I → ℕ)
    (same : ∀ x y, count U q x = count U q y) (x : I) :
    Fintype.card I * count U q x = Fintype.card J * ∑ z, q z := by
  rw [← total U]
  symm
  calc
    _ = ∑ _i : I, count U q x := sum_congr rfl (fun i _ => same i x)
    _ = _ := by simp

variable [DecidableEq I] [DecidableEq A]

def record (i : I) (x : I × A) := if x.1 = i then 1 else 0
def atom (i : I) (a : A) (x : I × A) := if x = (i,a) then 1 else 0

/-- One flat-record read and one signed-word read, both insensitive to
    the initial state, force a ratio of exactly the rank cardinality. -/
theorem ratio (U : J → Equiv.Perm (I × A)) (f c : I) (a : A)
    (flat : ∀ x y, count U (record f) x = count U (record f) y)
    (sign : ∀ x y, count U (atom c a) x = count U (atom c a) y) (x : I × A) :
    count U (record f) x = Fintype.card A * count U (atom c a) x := by
  have hf := independent U _ flat x
  have hc := independent U _ sign x
  have sf : ∑ z, record f (A:=A) z = Fintype.card A := by
    rw [Fintype.sum_prod_type_right]
    simp [record]
  have sc : ∑ z, atom c a z = 1 := by simp [atom]
  rw [sf] at hf
  rw [sc,mul_one] at hc
  have pos := Fintype.card_pos_iff.mpr (show Nonempty (I × A) from ⟨x⟩)
  apply Nat.eq_of_mul_eq_mul_left pos
  rw [hf, ← mul_assoc, mul_right_comm, hc]

#print axioms total
#print axioms independent
#print axioms ratio
end PacketFrequency
