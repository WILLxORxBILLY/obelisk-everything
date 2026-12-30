import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace GuardBand
open Finset
set_option autoImplicit false
variable {K X Y : Type} [Field K] [Fintype Y] {n : ℕ}

theorem pairShift (a b twist : Bool) :
    (if twist then (-1:ℤ) else 1) *
      (((a ^^ (b ^^ twist)).toNat : ℤ) - ((b ^^ (b ^^ twist)).toNat : ℤ))
      = ((a ^^ b).toNat : ℤ) := by
  cases a <;> cases b <;> cases twist <;> decide

theorem distanceShift {I : Type} [Fintype I] (x y : I → Bool) (twist : Bool) :
    (if twist then (-1:ℤ) else 1) *
      ((∑ i, ((x i ^^ (y i ^^ twist)).toNat : ℤ)) -
       ∑ i, ((y i ^^ (y i ^^ twist)).toNat : ℤ)) =
    ∑ i, ((x i ^^ y i).toNat : ℤ) := by
  rw [← sum_sub_distrib, mul_sum]
  exact sum_congr rfl (fun i _ => pairShift _ _ _)

theorem triangle (A : Matrix X Y K) (r : Fin n → X) (c : Fin n → Y)
    (score dist : Fin n → Fin n → ℤ) (pot : Fin n → ℤ) (B w : ℤ)
    (pass : ∀ i, A (r i) (c i) = 1)
    (valid : ∀ i j, A (r i) (c j) ≠ 0 → score i j ≤ B)
    (band : ∀ i, B - w ≤ score i i)
    (step : ∀ i j, score i j = score j j + (pot i - pot j) + dist i j)
    (sorted : Monotone pot)
    (apart : ∀ i j, j < i → w < dist i j) :
    n ≤ A.rank := by
  have tr : (A.submatrix r c).IsUpperTriangular := by
    intro i j h
    change j < i at h
    change A (r i) (c j) = 0
    by_contra bad
    have := valid i j bad
    have h₁ := band j
    have h₂ := step i j
    have h₃ := sorted h.le
    have h₄ := apart i j h
    omega
  have unit : IsUnit (A.submatrix r c) := by
    rw [Matrix.isUnit_iff_isUnit_det, Matrix.det_of_isUpperTriangular tr]
    simp [Matrix.submatrix_apply, pass]
  have eq := Matrix.rank_of_isUnit (A.submatrix r c) unit
  simpa [eq] using Matrix.rank_submatrix_le A r c

theorem packed {I T : Type} [DecidableEq T] (s : Finset I) (ball : I → Finset T)
    (hits : Finset T) (vol R : ℕ) (h : hits ⊆ s.biUnion ball)
    (small : ∀ i ∈ s, (ball i).card ≤ vol) (cap : s.card ≤ R) :
    hits.card ≤ R * vol := by
  calc
    _ ≤ (s.biUnion ball).card := card_le_card h
    _ ≤ ∑ i ∈ s, (ball i).card := card_biUnion_le
    _ ≤ ∑ _i ∈ s, vol := sum_le_sum small
    _ = s.card * vol := by simp
    _ ≤ _ := Nat.mul_le_mul_right _ cap

#print axioms pairShift
#print axioms distanceShift
#print axioms triangle
#print axioms packed
end GuardBand
