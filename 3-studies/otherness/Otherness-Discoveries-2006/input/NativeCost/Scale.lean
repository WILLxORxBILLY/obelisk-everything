import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity

/-! A test for missing dimensions. These are alternative calibrations in
the same external units. No physical evolution is postulated. Even the
displayed physical relations, if supplied, do not fix a dimensional scale. -/
namespace Calibration
noncomputable section

theorem rescale (s t E L G c h P : ℝ) (hs : 0 < s)
    (flight : L = c*t) (planck : P^2*c^3 = h*G) :
    (E/s)*(s*t) = E*t ∧ s*L = c*(s*t) ∧
    (s*P)^2*c^3 = h*(s^2*G) ∧
    (h*c)/(E/s) = s*((h*c)/E) ∧
    (2*(s^2*G)*(E/s))/c^4 = s*((2*G*E)/c^4) := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · field_simp
  · rw [flight]; ring
  · calc
      _ = s^2 * (P^2*c^3) := by ring
      _ = _ := by rw [planck]; ring
  · rw [div_div_eq_mul_div]; ring
  · have he : s^2*(E/s) = s*E := by field_simp
    calc
      _ = (2*G*(s^2*(E/s)))/c^4 := by ring
      _ = _ := by rw [he]; ring

/-- Same positive action, both lengths smaller than any proposed
lower bound, while preserving even the optional clock and area relations. -/
theorem no_floor (a c h η : ℝ) (ha : 0 < a) (hc : 0 < c) (hh : 0 < h) (he : 0 < η) :
    ∃ t E L G P : ℝ, 0 < t ∧ 0 < E ∧ 0 < L ∧ 0 < G ∧ 0 < P ∧
        E*t = a ∧ L = c*t ∧ P^2*c^3 = h*G ∧ L < η ∧ P < η := by
  let p := η/2
  have hp : 0 < p := by unfold p; linarith
  have lt : p < η := by unfold p; linarith
  refine ⟨p/c,a/(p/c),p,p^2*c^3/h,p,by positivity,by positivity,hp,
          by positivity,hp,?_,?_,?_,lt,lt⟩
  · field_simp
  · field_simp
  · field_simp

/-- Even if a fixed dimensionless bridge k ties the physical interaction
length to the Planck length, the common scale is free. -/
theorem bridge (s k L P : ℝ) (b : L = k*P) : s*L = k*(s*P) := by
  rw [b]; ring

#print axioms rescale
#print axioms no_floor
#print axioms bridge
end
end Calibration
