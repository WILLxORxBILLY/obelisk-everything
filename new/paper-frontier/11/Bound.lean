import Std
namespace Paid
theorem square (z : Rat) : 0 ≤ z^2 := by
  rw [Rat.pow_succ,Rat.pow_one]
  by_cases h : 0 ≤ z
  · exact Rat.mul_nonneg h h
  · have g : 0 ≤ -z := by grind
    have := Rat.mul_nonneg g g
    grind

-- The tangent to the harmonic mean has exactly this nonnegative slack.
theorem tangent (a b x y : Rat) :
  0 ≤ (a+b)*(a*y^2 + b*x^2) - a*b*(x+y)^2 := by
  have h : (a+b)*(a*y^2+b*x^2)-a*b*(x+y)^2=(a*y-b*x)^2 := by grind
  rw [h]
  exact square _
theorem average (a b c d v : Rat)
    (g : a*c ≥ v) (h : b*d ≥ v) (s : 0 ≤ v)
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c) (hd : 0 ≤ d) :
    4*v ≤ (a+b)*(c+d) := by
  have i := Rat.mul_le_mul_of_nonneg_left g s
  have j := Rat.mul_le_mul_of_nonneg_right h (Rat.mul_nonneg ha hc)
  have p : v*v ≤ (a*c)*(b*d) := by grind
  have q : (a*d+b*c)^2 - 4*((a*c)*(b*d))=(a*d-b*c)^2 := by grind
  have sq := square (a*d-b*c)
  have lhs := Rat.mul_nonneg ha hd
  have rhs := Rat.mul_nonneg hb hc
  have r : 2*v ≤ a*d+b*c := by
    by_cases t : a*d+b*c < 2*v
    · have lt : 0 < 2*v := by grind
      have i₁ := Rat.mul_lt_mul_of_pos_left t lt
      have i₂ := Rat.mul_le_mul_of_nonneg_right (Rat.le_of_lt t)
        (show 0 ≤ a*d+b*c by grind)
      grind
    · grind
  grind
#print axioms tangent
#print axioms average
end Paid
