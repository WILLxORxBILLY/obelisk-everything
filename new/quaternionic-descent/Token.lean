import Std
namespace RetainedToken

-- Delayed question: the same code word must work for every possible comparison.
theorem injective {X A : Type} (record : X → A) (judge : A → X → Bool)
    (works : ∀ x y, judge (record x) y = true ↔ x = y)
    {x y : X} (same : record x = record y) : x = y := by
  apply (works x y).mp
  rw [same]
  exact (works y y).mpr rfl

-- No action on the same observable record alone can separate the two cases.
theorem coMoving {X A : Type} (record : X → A) (judge : A → Bool)
    (target : X → Bool) (x y : X) (same : record x = record y)
    (diff : target x ≠ target y) :
    ¬ (∀ z, judge (record z) = target z) := by
  intro h
  apply diff
  rw [← h x, ← h y, same]

-- Subnormalization is harmless. The only two physical inputs are
-- domination by the independent tracial and compressed candidates.
theorem cut (p f c k : Nat)
    (tracial : p ≤ 16*k*f) (compressed : p ≤ c*k*k*f) :
    p ≤ min 16 (c*k)*k*f := by
  rcases Nat.le_total 16 (c*k) with a|a
  · rw [Nat.min_eq_left a]
    exact tracial
  · rw [Nat.min_eq_right a]
    exact compressed

-- Scale all probabilities by a common denominator.
theorem oneEcho (p f : Int)
    (column : 256*p ≤ 120*(p+255*f)) : p ≤ 225*f := by omega

theorem tokenWidth (n d : Nat) (pos : 0 < n)
    (leverage : 256*(225*n) ≤ d*(225*n + 255*n)) : 120 ≤ d := by
  have a : (256*225)*n ≤ (d*480)*n := by
    rw [Nat.mul_assoc, Nat.mul_assoc]
    have t : 480*n=225*n+255*n := by omega
    rw [t]
    exact leverage
  have := Nat.le_of_mul_le_mul_right a pos
  omega

#print axioms injective
#print axioms coMoving
#print axioms cut
#print axioms oneEcho
#print axioms tokenWidth
end RetainedToken
