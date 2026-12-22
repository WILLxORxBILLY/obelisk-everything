import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# A local two-port detector

The Hermitian effect has rows (a, p-iq) and (p+iq, b). We impose bounds
on its measured intensity for every complex input. The symmetric input
has zero intensity. No kernel equation or projectivity is assumed.
Both calibration vectors have squared norm two.
-/

set_option autoImplicit false
noncomputable section
namespace GravityDark
open scoped ComplexConjugate

def intensity (a b p q : ℝ) (x y : ℂ) : ℝ :=
  (conj x * (⟨a,0⟩ * x + ⟨p,-q⟩ * y) +
   conj y * (⟨p,q⟩ * x + ⟨b,0⟩ * y)).re

/-- The quadratic form version of 0 ≤ E ≤ I. -/
def Effect (a b p q : ℝ) : Prop :=
  ∀ x y : ℂ, 0 ≤ intensity a b p q x y ∧
    intensity a b p q x y ≤ Complex.normSq x + Complex.normSq y

variable {a b p q : ℝ}

theorem coordinates (x y : ℂ) :
    intensity a b p q x y =
      a*(x.re^2+x.im^2) + b*(y.re^2+y.im^2) +
      2*p*(x.re*y.re+x.im*y.im) + 2*q*(x.re*y.im-x.im*y.re) := by
  simp [intensity]
  ring

/-- A dark symmetric input forces both components of E(1,1) to vanish.
Test the intensity at two perturbations of the first amplitude. -/
theorem kernel (he : Effect a b p q) (hd : intensity a b p q 1 1 = 0) :
    a+p = 0 ∧ b+p = 0 ∧ q = 0 := by
  have ha := (he 1 0).2
  norm_num [coordinates] at ha hd
  have kill (r : ℝ) (h : 0 ≤ (a-2)*r^2) : r = 0 := by
    by_contra hn
    exact (not_lt_of_ge h) (mul_neg_of_neg_of_pos (by linarith) (sq_pos_of_ne_zero hn))
  have hp : a+p = 0 := by
    apply kill
    have h := (he ⟨1-(a+p),0⟩ 1).1
    norm_num [coordinates] at h
    nlinarith only [h,hd]
  have hq : q = 0 := by
    apply kill
    have h := (he ⟨1,q⟩ 1).1
    norm_num [coordinates] at h
    nlinarith only [h,hd]
  exact ⟨hp, by linarith, hq⟩

theorem scaled_intensity (s : ℝ) (x y : ℂ) :
    intensity (s/2) (s/2) (-s/2) 0 x y = s/2 * Complex.normSq (x-y) := by
  simp [coordinates, Complex.normSq_apply]
  ring

theorem scaled_effect {s : ℝ} (hs : 0 ≤ s) (hs' : s ≤ 1) :
    Effect (s/2) (s/2) (-s/2) 0 := by
  intro x y
  rw [scaled_intensity]
  have hd := Complex.normSq_nonneg (x-y)
  constructor
  · exact mul_nonneg (by linarith) hd
  · have hp := Complex.normSq_nonneg (x+y)
    have hi : Complex.normSq (x-y) + Complex.normSq (x+y) =
        2*(Complex.normSq x + Complex.normSq y) := by
      simp [Complex.normSq_apply]
      ring
    nlinarith only [hi, hp, mul_nonneg (sub_nonneg.mpr hs') hd]

/-- Precisely the attenuated antisymmetric projectors have the dark input. -/
theorem classify :
    (Effect a b p q ∧ intensity a b p q 1 1 = 0) ↔
    ∃ s : ℝ, 0 ≤ s ∧ s ≤ 1 ∧ a = s/2 ∧ b = s/2 ∧ p = -s/2 ∧ q = 0 := by
  constructor
  · rintro ⟨he,hd⟩
    obtain ⟨hp,hb,hq⟩ := kernel he hd
    obtain ⟨hl,hu⟩ := he 1 (-1)
    norm_num [coordinates] at hl hu
    refine ⟨2*a, ?_, ?_, ?_, ?_, ?_, hq⟩ <;> linarith
  · rintro ⟨s,hl,hu,rfl,rfl,rfl,rfl⟩
    exact ⟨scaled_effect hl hu, by simp [scaled_intensity]⟩

theorem calibrated :
    (Effect a b p q ∧ intensity a b p q 1 1 = 0 ∧ intensity a b p q 1 (-1) = 2) ↔
    a = 1/2 ∧ b = 1/2 ∧ p = -1/2 ∧ q = 0 := by
  constructor
  · rintro ⟨he,hd,hf⟩
    obtain ⟨hp,hb,hq⟩ := kernel he hd
    norm_num [coordinates] at hf
    exact ⟨by linarith, by linarith, by linarith, hq⟩
  · rintro ⟨rfl,rfl,rfl,rfl⟩
    exact ⟨scaled_effect (by norm_num) le_rfl, by norm_num [coordinates],
      by norm_num [coordinates]⟩

theorem measured (he : Effect a b p q) (hd : intensity a b p q 1 1 = 0)
    (hf : intensity a b p q 1 (-1) = 2) (x y : ℂ) :
    intensity a b p q x y = 1/2 * Complex.normSq (x-y) := by
  obtain ⟨rfl,rfl,rfl,rfl⟩ := calibrated.mp ⟨he,hd,hf⟩
  exact scaled_intensity 1 x y

#print axioms coordinates
#print axioms kernel
#print axioms scaled_intensity
#print axioms scaled_effect
#print axioms classify
#print axioms calibrated
#print axioms measured

end GravityDark
