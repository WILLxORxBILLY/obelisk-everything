import Mathlib
namespace RelativePrice

theorem absorb (v r b t B l J : ℝ) (hv : 0 ≤ v) (ht : 0 < t)
    (h : 2*B*t ≤ l) (hl : l*t*v ≤ J)
    (hu : J ≤ (b^2 + 4*t*b)*r^2 + B*t^2*v) :
    l*t*v ≤ 2*(b^2 + 4*t*b)*r^2 := by
  nlinarith [mul_le_mul_of_nonneg_right h (show 0 ≤ t*v by positivity)]

theorem escape (r x b e p : ℝ) (hr : 0 < r)
    (hp : b+e < p) (hl : p*r ≤ x) (hu : x ≤ b*r+e*r) : False := by
  nlinarith [mul_lt_mul_of_pos_right hp hr]

theorem transfer (m : ℝ) :
    172/25*(1-m^2) ≤ 172/25*(2-2*m) := by
  nlinarith [sq_nonneg (1-m)]

theorem wedge (d f e u : ℝ) (hf : 0 ≤ f)
    (hx : d^2 ≤ f*e)
    (h : 0 < d) (hj : e ≤ u*f) : 0 < f ∧ d^2 ≤ u*f^2 := by
  constructor
  · by_contra! hn
    have : f = 0 := by linarith
    rw [this, zero_mul] at hx
    exact (not_lt_of_ge hx) (sq_pos_of_pos h)
  · nlinarith [mul_le_mul_of_nonneg_left hj hf]

#print axioms absorb
#print axioms escape
#print axioms transfer
#print axioms wedge
end RelativePrice
