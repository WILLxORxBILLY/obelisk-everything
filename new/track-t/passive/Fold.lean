import Std

namespace TrackT.Fold

-- Each next binary test contains its pivot and a function of previous pivots.
theorem recover (n : Nat) (x y : Nat → Bool) (tail : Nat → (Nat → Bool) → Bool)
    (triangular : ∀ i < n, (∀ j < i, x j = y j) → tail i x = tail i y)
    (same : ∀ i < n, (x i ^^ tail i x) = (y i ^^ tail i y)) :
    ∀ i < n, x i = y i := by
  intro i
  induction i using Nat.strongRecOn with
  | ind i ih =>
    intro hi
    have h := same i hi
    rw [triangular i hi (fun j hj => ih j hj (by omega))] at h
    cases hx : x i <;> cases hy : y i <;> cases ht : tail i y <;> simp_all

-- Odd corrected pivots of the divided residual all cost a+1 bits.
theorem minorCost (a m : Nat) :
    (2 * (2:Nat)^a)^(m-1) = 2^((a+1)*(m-1)) := by
  rw [Nat.pow_mul,Nat.pow_succ,Nat.mul_comm 2]

theorem leading (m j : Nat) (hj : 0 < j) (hm : j < m) :
    (2*m-2-2*j) + 2*j = 2*m-2 ∧ (2*m-2-2*j) < 2*m-2 := by omega

#print axioms recover
#print axioms minorCost
#print axioms leading
end TrackT.Fold
