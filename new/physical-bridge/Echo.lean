import Std

namespace Echo
-- The depth of a frame is the largest exponent of 41 in any reduced denominator.
structure Window (j a b : Nat) : Prop where
  left : a ≤ 4*j
  right : b ≤ 4*(j+1)
  exposed : a = 4*j ∨ b = 4*(j+1)

theorem clock {j a b : Nat} (w : Window j a b) : max a (b-4) / 4 = j := by
  rcases w with ⟨l,r,h⟩
  omega

theorem orientation {j a b c d : Nat} (x : Window j a b)
    (y : Window (j+2) c d) : max a b < max c d := by
  rcases x with ⟨l,r,h⟩
  rcases y with ⟨s,t,u⟩
  omega

theorem propagation {S A : Type} (f g : A → A) (enc : S → A)
    (step : ∀ x, g (f x) = x) (sep : ∀ x y, enc x = enc y → x = y)
    (run : Nat → S → A) (start : ∀ x, run 0 x = enc x)
    (next : ∀ k x, run (k+1) x = f (run k x))
    (n : Nat) (x y : S) (h : run n x = run n y) : x = y := by
  induction n with
  | zero => rw [start, start] at h; exact sep x y h
  | succ k ih =>
    rw [next, next] at h
    have e := congrArg g h
    rw [step, step] at e
    exact ih e

theorem floor_margin {x y r : Int} (far : x + 12342 ≤ y)
    (left : r ≤ x + 6170) (right : y ≤ r + 6170) : False := by omega

-- One lossless pair of equal and opposite transconductances.
theorem gyrator (a b k : Int) : a * (k*b) + b * (-(k*a)) = 0 := by
  rw [Int.mul_neg, ← Int.mul_assoc, Int.mul_comm a k, Int.mul_assoc,
      Int.mul_comm b (k*a), Int.mul_assoc, Int.add_right_neg]

#print axioms clock
#print axioms orientation
#print axioms propagation
#print axioms floor_margin
#print axioms gyrator
end Echo
