-- The guard in the regulator corresponds to one subtraction after adding u.
def update (u v a : Nat) : Nat × Nat :=
  if a+u < v then (0,a+u) else (1,a+u-v)

theorem rotorStep (u v a n k : Nat) (p : u ≤ v) (f : a < v)
    (inv : k*v + a = n*u) :
    let (z,b) := update u v a
    z ≤ 1 ∧ b < v ∧ (k+z)*v + b = (n+1)*u := by
  by_cases h : a+u < v
  · simp only [update, if_pos h, Nat.add_zero, Nat.add_mul, Nat.one_mul]
    omega
  · simp only [update, if_neg h, Nat.add_mul, Nat.one_mul]
    omega

#print axioms rotorStep
