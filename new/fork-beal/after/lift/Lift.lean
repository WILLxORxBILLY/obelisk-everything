import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Rat.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

open Finset
set_option autoImplicit false
namespace LiftPrice

theorem energy {U Y : Type} [DecidableEq Y] (I : Finset U) (J : Finset Y)
    (C : U → Y → ℚ) (v : Y → ℚ)
    (ortho : ∀ y ∈ J, ∀ z ∈ J,
      ∑ i ∈ I, C i y * C i z = if y=z then (I.card : ℚ) else 0) :
    ∑ i ∈ I, (∑ y ∈ J, C i y * v y)^2 =
    (I.card : ℚ) * ∑ y ∈ J, (v y)^2 := by
  have step : ∀ i, (∑ y ∈ J, C i y * v y)^2 =
      ∑ y ∈ J, ∑ z ∈ J, (C i y * C i z) * (v y * v z) := by
    intro i
    rw [sq, Finset.sum_mul]
    refine sum_congr rfl fun y _ => ?_
    rw [Finset.mul_sum]
    exact sum_congr rfl fun z _ => by ring
  simp_rw [step]
  rw [sum_comm, mul_sum]
  refine sum_congr rfl fun y hy => ?_
  rw [sum_comm, sum_eq_single_of_mem y hy, ← sum_mul, ortho y hy y hy]
  · simp [sq]
  · intro z hz hne
    rw [← sum_mul, ortho y hy z hz]
    simp [Ne.symm hne]

theorem cut {X S : Type} (A : Finset X) (B : Finset S)
    (route : X → S) (a : X → ℚ) (c : S → X → ℚ) (E : ℚ)
    (valid : ∀ x ∈ A, route x ∈ B) (unit : ∀ x ∈ A, a x ^ 2 = 1)
    (localBound : ∀ s ∈ B, ∑ x ∈ A, (c s x)^2 ≤ E) :
    (∑ x ∈ A, a x * c (route x) x)^2 ≤
      (A.card : ℚ) * ((B.card : ℚ) * E) := by
  refine (sum_mul_sq_le_sq_mul_sq A a (fun x => c (route x) x)).trans ?_
  have h : ∑ x ∈ A, a x ^ 2 = (A.card : ℚ) := by
    rw [sum_congr rfl unit]
    simp
  rw [h]
  apply mul_le_mul_of_nonneg_left _ (Nat.cast_nonneg _)
  calc
    _ ≤ ∑ x ∈ A, ∑ s ∈ B, (c s x)^2 :=
        sum_le_sum fun x hx => single_le_sum (f := fun s => (c s x)^2)
          (fun _ _ => sq_nonneg _) (valid x hx)
    _ ≤ ∑ _s ∈ B, E := by rw [sum_comm]; exact sum_le_sum localBound
    _ = _ := by simp

theorem transition {a b δ m n : ℚ} (h : a+b ≤ δ*(m+n)) :
    a+b ≤ δ*m+δ*n := by rwa [mul_add] at h

theorem gain {a b c d : ℕ} (hi : a+b ≤ c) (cap : a+b ≤ d) :
    a+b ≤ min c d := by omega

theorem projection (opaqueBit u v : Bool)
    (a : (opaqueBit ^^ u) = false) (b : (opaqueBit ^^ v) = false) : u = v := by
  cases opaqueBit <;> cases u <;> cases v <;> simp_all

#print axioms energy
#print axioms cut
#print axioms transition
#print axioms gain
#print axioms projection
end LiftPrice
