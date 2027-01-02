import Std

namespace NativeReset

-- n scales probabilities. loss is the missing weight in the top
-- hidden eigenstate. leak is its weighted visible error, tail bounds
-- the other eigenstates' contribution to the observed reset.
theorem transfer (n h loss leak tail : Int)
    (balance : h = n-loss-leak+tail)
    (small : 16*tail ≤ 15*loss) :
    loss + 16*leak ≤ 16*(n-h) := by omega

-- Lower spectral endpoint a and first moment t scaled by n.
-- Second moment s scaled by n². Chord inequality implies the
-- squared two-vector trace norm estimate.
theorem chord (n a t s : Int) (ha : 0 ≤ a) (hb : a ≤ n)
    (ht : a ≤ t) (hw : s-a*a ≤ 2*n*(t-a)) :
    n*n*(t*t-a*a) ≥ a*a*(s-a*a) := by
  have hn : 0 ≤ n := by omega
  have h1 := Int.mul_le_mul_of_nonneg_left hw (Int.mul_nonneg ha ha)
  have gap := Int.mul_nonneg (show 0 ≤ t-a by omega) (show 0 ≤ n-a by omega)
  have h2 := Int.mul_nonneg (Int.mul_nonneg hn ha) gap
  have h3 := Int.mul_nonneg (Int.mul_nonneg hn hn)
    (Int.mul_nonneg (show 0 ≤ t-a by omega) (show 0 ≤ t-a by omega))
  have eq : n*n*(t*t-a*a) =
      a*a*(2*n*(t-a)) + 2*(n*a*((t-a)*(n-a))) + n*n*((t-a)*(t-a)) := by grind
  omega

theorem traceBound (n s t a : Int) (h : n*n*(t*t-a*a) ≥ a*a*(s-a*a)) :
    (n*n+s)*(n*n+s)-4*(n*n)*(t*t) ≤ (n*n+s-2*a*a)*(n*n+s-2*a*a) := by
  have eq : (n*n+s-2*a*a)*(n*n+s-2*a*a) - ((n*n+s)*(n*n+s)-4*(n*n)*(t*t)) =
      4*(n*n*(t*t-a*a)-a*a*(s-a*a)) := by grind
  omega

theorem streamPrice (n m : Nat) (p : 16^n ≤ m) : 2^(4*n) ≤ m := by
  rw [Nat.pow_mul]
  exact p

theorem threshold : 20*15^47 < 16^47 ∧ 16^46 < 20*15^46 := by decide
#print axioms transfer
#print axioms chord
#print axioms traceBound
#print axioms streamPrice
#print axioms threshold
end NativeReset
