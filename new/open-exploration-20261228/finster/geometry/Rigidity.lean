import Mathlib

/-! Scalar lemmas for the geometry audit. No spectral theorem, measure integral,
or all-domain comparison is assumed proved here. -/
namespace FinsterAudit

/-- Exact identity equivalent to monotonicity for the inverse region test. -/
theorem region_factor {h z d : ℝ} (hn : h^2 + z^2 + d^2 = 1) :
    (h*z)^2 - d^2 * (1-2*d^2) = (z^2-d^2)*(h^2-d^2) := by
  linear_combination d^2 * hn

/-- The sign cut of the inverse region test. -/
theorem region_converse {h z d : ℝ} (hn : h^2 + z^2 + d^2 = 1)
    (hd : 3*d^2 ≤ 1) (hξ : d^2 * (1-2*d^2) ≤ (h*z)^2)
    (hz : 0 ≤ z) : |d| ≤ z := by
  by_contra! hcontra
  have e : z^2 < d^2 := by nlinarith [sq_abs d]
  have a : d^2 < h^2 := by linarith
  have b := mul_neg_of_neg_of_pos (sub_neg.mpr e) (sub_pos.mpr a)
  rw [← region_factor hn] at b
  linarith

/-- For w nonnegative, these scalar cuts construct the ordered spectral
parameters h = twice the center, z = sum of the half spreads.
The zero w case is the limiting normalization. -/
theorem inverse_spectrum {w d m ξ : ℝ}
    (hξ : ξ = (1-w^2)/2-d^2+w*d-2*m) (hm : 0 ≤ m)
    (hd : 3*d^2 ≤ 1) (hcut : |d| * Real.sqrt (1-2*d^2) ≤ ξ) :
    ∃ h z : ℝ, h^2 + z^2 + d^2 = 1 ∧ h*z = ξ ∧ |d| ≤ z ∧
        |w-d| ≤ h-z ∧ 4*m = (h-z)^2-(w-d)^2 := by
  let a := Real.sqrt (1-d^2+2*ξ)
  let b := Real.sqrt (1-d^2-2*ξ)
  have ep : 0 ≤ ξ := le_trans (by positivity) hcut
  have rb : 1-d^2-2*ξ = 4*m+(w-d)^2 := by rw [hξ]; ring
  have a2 : a^2 = 1-d^2+2*ξ := Real.sq_sqrt (by linarith)
  have b2 : b^2 = 1-d^2-2*ξ := Real.sq_sqrt (by rw [rb]; positivity)
  have ba : b ≤ a := Real.sqrt_le_sqrt (by linarith)
  have bn : 0 ≤ b := Real.sqrt_nonneg _
  have u : |w-d| ≤ b := by nlinarith [sq_abs (w-d), abs_nonneg (w-d)]
  have nn : ((a+b)/2)^2 + ((a-b)/2)^2 + d^2 = 1 := by nlinarith
  have ab : ((a+b)/2)*((a-b)/2) = ξ := by nlinarith
  have zc : d^2 * (1-2*d^2) ≤ ξ^2 := by
    have pe := pow_le_pow_left₀ (by positivity) hcut 2
    rwa [mul_pow, sq_abs, Real.sq_sqrt (by linarith)] at pe
  refine ⟨(a+b)/2,(a-b)/2,nn,ab,region_converse nn (by linarith) ?_ ?_,?_,?_⟩
  · rwa [ab]
  · linarith
  · linarith
  · nlinarith

/-- Hilbert-Schmidt spectral deviation estimate before applying the scale N. -/
theorem spectral_distance {h z d : ℝ} (hn : h^2 + z^2 + d^2 = 1)
    (hz : |d| ≤ z) (hh : z ≤ h) :
    2*(1-h) ≤ 6*(h*z)^2 + 2*d^2 := by
  have a : d^2 ≤ z^2 := by nlinarith [sq_abs d, abs_nonneg d]
  have b : z^2 ≤ h^2 := by nlinarith [abs_nonneg d]
  have c : 1 ≤ 3*h^2 := by linarith
  have d0 : 0 ≤ h := by linarith [abs_nonneg d]
  have d1 : h ≤ 1 := by nlinarith [sq_nonneg z, sq_nonneg d]
  nlinarith [mul_le_mul_of_nonneg_right c (sq_nonneg z)]

noncomputable def gap (p q b e : ℝ) : ℝ :=
  6*(p-q)^2 + 4*((2-(b+e))*(b+e)+b*(1-b)+e*(1-e)+2*(p+q)*(b+e))

/-- The fixed-spectrum Lagrangian equals the moment floor plus a gap.
The two cosines are p-b and q-e with disjoint positive/negative parts. -/
theorem gap_identity {p q b e : ℝ} (hp : p*b = 0) (hq : q*e = 0) :
    4*((1+2*p)^2+(1+2*q)^2)-4-(2+2*(p+q))^2/2 =
    2+12*(p-b+(q-e))+4*((p-b+(q-e))^2+(p-b)^2+(q-e)^2)+gap p q b e := by
  unfold gap
  linear_combination 8 * hp + 8 * hq

theorem gap_rigid {p q b e : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hb : 0 ≤ b) (he : 0 ≤ e) (hb1 : b ≤ 1) (he1 : e ≤ 1) :
    0 ≤ gap p q b e ∧
    (gap p q b e = 0 → (p = q ∧ b = 0 ∧ e = 0) ∨
                          (p = 0 ∧ q = 0 ∧ b = 1 ∧ e = 1)) := by
  unfold gap
  have a := mul_nonneg (show 0 ≤ 2-(b+e) by linarith) (add_nonneg hb he)
  have c := mul_nonneg hb (sub_nonneg.mpr hb1)
  have d := mul_nonneg he (sub_nonneg.mpr he1)
  have f := mul_nonneg (add_nonneg hp hq) (add_nonneg hb he)
  have g := sq_nonneg (p-q)
  constructor
  · linarith
  intro h
  have x : (2-(b+e))*(b+e) = 0 := by linarith
  have y : (p+q)*(b+e) = 0 := by linarith
  have z : (p-q)^2 = 0 := by linarith
  rcases mul_eq_zero.mp x with k | k
  · right
    have r := (mul_eq_zero.mp y).resolve_right (by linarith)
    exact ⟨by linarith, by linarith, by linarith, by linarith⟩
  · left
    exact ⟨sub_eq_zero.mp (sq_eq_zero_iff.mp z), by linarith, by linarith⟩

end FinsterAudit
#print axioms FinsterAudit.inverse_spectrum
#print axioms FinsterAudit.spectral_distance
#print axioms FinsterAudit.gap_identity
#print axioms FinsterAudit.gap_rigid
