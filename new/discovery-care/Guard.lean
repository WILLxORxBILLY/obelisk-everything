import Std
namespace Guard

/-- Postpone a guard past an arbitrary function on the observed domain. -/
theorem postpone {P R : Type} (zeroP : P) (zeroR : R)
    (f : P → R) (p : P) (w : Bool)
    (silent : w = false → f zeroP = zeroR) :
    f (if w then p else zeroP) = if w then f p else zeroR := by
  cases w with
  | false => exact silent rfl
  | true => rfl

/-- Each purchased scalar product adds at most one dimension.
    The client provides the dimension and its single-step bound. -/
theorem lower (dim : Nat → Nat) (n target : Nat)
    (step : ∀ i, dim (i+1) ≤ dim i + 1) (enough : target ≤ dim n) :
    target - dim 0 ≤ n := by
  have bound : ∀ k, dim k ≤ dim 0 + k := by
    intro k
    induction k with
    | zero => exact Nat.le_refl _
    | succ k ih => exact Nat.le_trans (step k) (Nat.add_le_add_right ih 1)
  have := bound n
  omega
end Guard
#print axioms Guard.postpone
#print axioms Guard.lower
