import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Alignment of three comparison ties

Scalar part of the proof on the tie surface. For each of the two outer
points relative to the middle point, use the following real quantities.

* a,c are sinh of the absolute rapidity differences divided by two.
* u,v are the corresponding cosh values.
* b,d are lengths of the angular chords, divided by 2√2.
* s is the scaled angular chord between the two outer points.
* h is their common positive adjacent score excess in units of 4/3.
  Thus a² - b² = c² - d² = h.

The far score excess in the same units is (a v ± c u)² - s². The plus
uses rapidities on opposite sides of the middle value and the minus uses
the same side. The identification of these scalars with the bag scores
and the angular triangle inequalities are inputs to the algebra below.
No hypothesis identifies the three angular directions.
-/
namespace Alignment

variable {a b c d h u v s : ℝ}

private theorem le_of_squared {x y : ℝ} (hy : 0 ≤ y) (hsq : x^2 ≤ y^2) :
    x ≤ y := by
  by_contra! hx
  nlinarith [mul_pos (sub_pos.mpr hx) (show 0 < x + y by linarith)]

private theorem first_product (hh : 0 < h) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (h₁ : a^2 - b^2 = h) (h₂ : c^2 - d^2 = h) :
    h + b*d ≤ a*c := by
  apply le_of_squared (mul_nonneg ha hc)
  have prod : (a*c)^2 = (h + b^2)*(h + d^2) := by
    rw [mul_pow, show a^2 = h + b^2 by linarith, show c^2 = h + d^2 by linarith]
  rw [prod]
  nlinarith [mul_nonneg hh.le (sq_nonneg (b-d))]

private theorem cosh_product (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h₃ : u^2 = 1 + a^2) (h₄ : v^2 = 1 + c^2) :
    1 + a*c ≤ u*v := by
  apply le_of_squared (mul_nonneg hu hv)
  rw [mul_pow, h₃, h₄]
  nlinarith [sq_nonneg (a-c)]

/-- If the two rapidities lie on the same side, the far score is at most one. -/
theorem same_side (hh : 0 < h) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h₁ : a^2 - b^2 = h) (h₂ : c^2 - d^2 = h)
    (h₃ : u^2 = 1 + a^2) (h₄ : v^2 = 1 + c^2)
    (lower : (b-d)^2 ≤ s^2) :
    (a*v - c*u)^2 - s^2 ≤ 0 := by
  have cross := first_product hh ha hc h₁ h₂
  have p := cosh_product hu hv h₃ h₄
  have grow := mul_nonneg (mul_nonneg ha hc) (sub_nonneg.mpr p)
  have id : (a*v-c*u)^2 = (a-c)^2 - 2*(a*c)*(u*v-(1+a*c)) := by
    rw [sub_sq, mul_pow a v, mul_pow c u, h₃, h₄]
    ring
  rw [id]
  nlinarith

/-- Opposite rapidities force an excess unless both angular chords vanish. -/
theorem opposite_bound (hh : 0 < h) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h₁ : a^2 - b^2 = h) (h₂ : c^2 - d^2 = h)
    (h₃ : u^2 = 1 + a^2) (h₄ : v^2 = 1 + c^2)
    (upper : s^2 ≤ (b+d)^2) :
    4*h*(1+h) + 4*h*(b^2+d^2) + 4*(b*d)^2 ≤ (a*v + c*u)^2 - s^2 := by
  have cross := first_product hh ha hc h₁ h₂
  have p := cosh_product hu hv h₃ h₄
  have grow := mul_nonneg (mul_nonneg ha hc) (sub_nonneg.mpr p)
  have id : (a*v+c*u)^2 = (a+c)^2 + 4*(a*c)^2 + 2*(a*c)*(u*v-(1+a*c)) := by
    rw [add_sq, mul_pow a v, mul_pow c u, h₃, h₄]
    ring
  have prod : (a*c)^2 = (h + b^2)*(h + d^2) := by
    rw [mul_pow, show a^2 = h + b^2 by linarith, show c^2 = h + d^2 by linarith]
  rw [id, prod]
  nlinarith

/-- The calibrated far score rules out same-side rapidities and forces
zero angular chords in the only remaining branch. -/
theorem rigid (hh : 0 < h) (ha : 0 ≤ a) (hc : 0 ≤ c)
    (hu : 0 ≤ u) (hv : 0 ≤ v)
    (h₁ : a^2 - b^2 = h) (h₂ : c^2 - d^2 = h)
    (h₃ : u^2 = 1 + a^2) (h₄ : v^2 = 1 + c^2)
    (lower : (b-d)^2 ≤ s^2) (upper : s^2 ≤ (b+d)^2)
    (far : (a*v - c*u)^2 - s^2 = 4*h*(1+h) ∨
           (a*v + c*u)^2 - s^2 = 4*h*(1+h)) :
    (a*v - c*u)^2 - s^2 ≠ 4*h*(1+h) ∧ b = 0 ∧ d = 0 ∧ a = c ∧ s = 0 := by
  have same := same_side hh ha hc hu hv h₁ h₂ h₃ h₄ lower
  have no : (a*v - c*u)^2 - s^2 ≠ 4*h*(1+h) := by nlinarith
  have eqn := far.resolve_left no
  have bound := opposite_bound hh ha hc hu hv h₁ h₂ h₃ h₄ upper
  rw [eqn] at bound
  have zz : b^2 + d^2 ≤ 0 := by
    by_contra! hn
    nlinarith [mul_pos hh hn, sq_nonneg (b*d)]
  have eb : b = 0 := by nlinarith [sq_nonneg d]
  have ed : d = 0 := by nlinarith [sq_nonneg b]
  rw [eb] at h₁
  rw [ed] at h₂
  rw [eb,ed] at upper
  exact ⟨no,eb,ed,le_antisymm (le_of_squared hc (by linarith))
    (le_of_squared ha (by linarith)),by nlinarith⟩

/-- For raw adjacent excess δ, the calibrated far excess is 4δ + 3δ². -/
theorem units (δ : ℝ) : 3*(4*δ+3*δ^2)/4 = 4*(3*δ/4)*(1+3*δ/4) := by ring

end Alignment
#print axioms Alignment.same_side
#print axioms Alignment.opposite_bound
#print axioms Alignment.rigid
#print axioms Alignment.units
