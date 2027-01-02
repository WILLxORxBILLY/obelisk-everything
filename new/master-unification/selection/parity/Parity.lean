import Std

namespace Parity

-- Variance bound. The input list consists of squared half-pass biases.
def mass (xs : List Rat) := xs.sum
def moment (xs : List Rat) := (xs.map (fun x => x * x)).sum

theorem momentCap (xs : List Rat) (bound : Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ bound) :
    moment xs ≤ bound * mass xs := by
  induction xs with
  | nil => simp [moment, mass]
  | cons x xs ih =>
    have hx := h x (by simp)
    have hp := Rat.mul_nonneg hx.1 (show 0 ≤ bound - x by grind)
    have := ih (fun y hy => h y (List.mem_cons_of_mem x hy))
    simp only [moment,mass,List.map_cons,List.sum_cons] at *
    grind

theorem variancePrice (xs : List Rat) (bound v : Rat)
    (h : ∀ x ∈ xs, 0 ≤ x ∧ x ≤ bound) (full : mass xs = 15/4)
    (split : 54*v = 16*moment xs - 5/3) :
    1/36 + 9/10*v ≤ bound := by
  have k := momentCap xs bound h
  rw [full] at k
  grind

-- Upper bound on joint success times bias after the normalized trace-norm estimate.
theorem joint (b a p : Rat) (ha : 0 ≤ a)
    (trace : 4*b*b ≤ a*a*(p-p*p)) :
    b ≤ a/4 := by
  have hv := Rat.mul_nonneg (Rat.mul_nonneg ha ha)
    (show 0 ≤ (p-1/2)*(p-1/2) by
      by_cases t : 0 ≤ p-1/2
      · exact Rat.mul_nonneg t t
      · have := Rat.mul_nonneg (show 0 ≤ 1/2-p by grind) (show 0 ≤ 1/2-p by grind)
        grind)
  apply Classical.byContradiction
  intro t
  have := Rat.mul_pos (show 0 < 4*b-a by grind) (show 0 < 4*b+a by grind)
  grind

-- Conditional probabilities on a subset have total at most one,
-- and its accepted mass is at most its prior mass.
theorem cellBound (p u prior : Rat) (hp : 0 < p) (unit : u ≤ 1)
    (effect : p*u ≤ prior) :
    p*(u-prior) ≤ min p prior - p*prior := by
  have := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ 1-u by grind)
  rw [Rat.min_def]
  split <;> grind

#print axioms momentCap
#print axioms variancePrice
#print axioms joint
#print axioms cellBound
end Parity
