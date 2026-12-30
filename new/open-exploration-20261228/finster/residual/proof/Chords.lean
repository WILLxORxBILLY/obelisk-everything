import Mathlib

namespace ResidualAudit
/-- Above a chord with the parabolic excess bounded by c. -/
theorem peak (x y c t : ℝ) (hc : 0 < c) (ht : 0 ≤ t) (hu : t ≤ 1) :
    (1-t)*x+t*y+c*t*(1-t) ≤
      max x y + (max 0 (c + min x y - max x y))^2 / (4*c) := by
  have aux (a b u : ℝ) (hu : 0 ≤ u) :
      (1-u)*a+u*b+c*u*(1-u) ≤ a + (max 0 (c+b-a))^2/(4*c) := by
    rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity : 0 < 4*c)]
    have h := mul_le_mul_of_nonneg_right (le_max_right 0 (c+b-a))
      (show 0 ≤ 4*c*u by positivity)
    nlinarith only [h, sq_nonneg (max 0 (c+b-a)-2*c*u)]
  rcases le_total x y with h|h
  · rw [max_eq_right h, min_eq_left h]
    convert aux y x (1-t) (sub_nonneg.mpr hu) using 1
    ring
  · rw [max_eq_left h, min_eq_right h]
    exact aux x y t ht

/-- The determinant correction lies below its linear chord. -/
theorem inverseChord (h k a b t : ℝ)
    (ha : 0 < a) (hb : 0 < b) (ht : 0 ≤ t) (hu : t ≤ 1)
    (hh : 0 ≤ h) (ha' : 0 ≤ h+k*a) (hb' : 0 ≤ h+k*b) :
    let s := (1-t)*a+t*b
    (h+k*s)/s^2 ≤ (1-t)*((h+k*a)/a^2)+t*((h+k*b)/b^2) := by
  intro s
  have hs : 0 < s := by
    dsimp [s]
    rcases lt_or_eq_of_le hu with hl | he
    · have : 0 < 1-t := by linarith
      positivity
    · subst t
      simpa using hb
  rw [div_le_iff₀ (by positivity : 0 < s^2)]
  field_simp
  dsimp [s]
  have : 0 ≤ 1-t := by linarith
  -- exact factorization below
  nlinarith only [show 0 ≤ t*(1-t)*(a-b)^2*(
    (1-t)*a*a*(h+k*b)+t*b*b*(h+k*a)+2*h*a*b) by positivity]

#print axioms peak
#print axioms inverseChord
end ResidualAudit
