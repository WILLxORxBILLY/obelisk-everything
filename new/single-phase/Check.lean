import Std
namespace Single
-- Unnormalized weights on one identity transcript in a common integer unit.
theorem one (w a b : Nat) (paired : 2*(a+b) ≥ 2*w) : w ≤ a+b := by omega
theorem two (w a b c d : Nat) (paired : 2*(a+b+c+d) ≥ 4*w)
    (last : d ≤ w) : w ≤ a+b+c := by omega
theorem pureCase (w a b : Nat) (x : w ≤ 2*a) (y : w ≤ 2*b) :
    w ≤ a+b := by omega
theorem aggregate (n z s q err : Nat) (h : q ≤ z+s)
    (hz : z ≤ err) (hs : s ≤ n^2*err) : q ≤ (n^2+1)*err := by
  rw [Nat.add_mul, Nat.one_mul]
  omega

-- Discrete second difference zero forces linearity from the first step.
theorem line (f : Nat → Int) (z : f 0 = 0)
    (h : ∀ k, f (k+2) + f k = 2*f (k+1)) (n : Nat) :
    f n = n * f 1 := by
  have diff : ∀ j, f (j+1) = f j + f 1 := by
    intro j
    induction j with
    | zero => simp [z]
    | succ k ih =>
      have a := h k
      change f (k+2) = f (k+1) + f 1
      omega
  induction n with
  | zero => simp [z]
  | succ n ih =>
    rw [diff, ih, Int.natCast_succ, Int.add_mul, Int.one_mul]
#print axioms one
#print axioms two
#print axioms pureCase
#print axioms aggregate
#print axioms line
end Single
