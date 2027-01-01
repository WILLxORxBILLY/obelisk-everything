import Mathlib
namespace Ellipse
theorem harmonic (b h t s : ℝ) (ht : 0 < t)
    (hf : (b+h)*t ≤ 1+s) (hc : s ≤ h*t) : b ≤ 1/t := by
  apply (le_div_iff₀ ht).mpr
  linarith

theorem telescope (n k : ℝ) (hk : 1 < k) (hn : k < n) :
    (n-k)/((k+1)*n) = (n-1-k)/((k+1)*(n-1)) +
      (1-(n-1-k)/((k+1)*(n-1)))/n^2 := by
  have a : 0 < n-1 := by linarith
  have b : 0 < n := by linarith
  have c : 0 < k+1 := by linarith
  field_simp
  ring

theorem step (v x w u l : ℝ) (hu : u ≤ 1)
    (hx : x ≤ l*v) (hw : w ≤ u*(v-x)) :
    x+w ≤ (u+(1-u)*l)*v := by
  linarith [mul_le_mul_of_nonneg_left hx (show 0 ≤ 1-u by linarith)]

theorem score (v x e : ℝ) (he : e < 1) (hx : x ≤ e*v) :
    x ≤ e/(1-e)*(v-x) := by
  rw [div_mul_eq_mul_div]
  apply (le_div_iff₀ (by linarith : 0 < 1-e)).mpr
  linarith
#print axioms harmonic
#print axioms telescope
#print axioms step
#print axioms score
end Ellipse
