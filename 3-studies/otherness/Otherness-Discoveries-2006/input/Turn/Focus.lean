import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
/-! One-dimensional analytic part of the smooth test.
The conformal change and the identification with the Ricci tensor are
proved separately in the written argument. No field equation is used. -/
open Real Set
namespace Focus
noncomputable section
def wr (u v : ℝ → ℝ) (k t : ℝ) := v t * sin (k*t) - u t * (k * cos (k*t))

theorem wr_deriv {u v : ℝ → ℝ} {b t : ℝ} (k : ℝ)
    (hu : HasDerivAt u (v t) t) (hv : HasDerivAt v b t) :
    HasDerivAt (wr u v k) ((b+k^2*u t)*sin (k*t)) t := by
  have idk := (hasDerivAt_id' t).const_mul k
  have h := (hv.mul idk.sin).sub (hu.mul (idk.cos.const_mul k))
  convert h using 1
  · rfl
  · ring

/-- With affine parameter normalized to [0,1], a positive Jacobi
amplitude returning to zero forces the reference Ricci value somewhere. -/
theorem sharp_affine (J V R : ℝ → ℝ) (start : J 0 = 0) (finish : J 1 = 0)
    (pos : ∀ t ∈ Ioo (0:ℝ) 1, 0 < J t)
    (hJ : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt J (V t) t)
    (hV : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt V (-(R t)/2*J t) t) :
    ∃ t ∈ Ioo (0:ℝ) 1, R t = 2*π^2 := by
  have hd := fun t ht => wr_deriv π (hJ t ht) (hV t ht)
  have hc : ContinuousOn (wr J V π) (Icc 0 1) :=
    fun t ht => (hd t ht).continuousAt.continuousWithinAt
  have he : wr J V π 0 = wr J V π 1 := by simp [wr,start,finish]
  obtain ⟨t, ht, eq⟩ := exists_hasDerivAt_eq_zero
    (f' := fun t => (-(R t)/2*J t + π^2*J t)*sin (π*t))
    zero_lt_one hc he (fun t h => hd t (Ioo_subset_Icc_self h))
  have hs : 0 < sin (π*t) :=
    sin_pos_of_pos_of_lt_pi (mul_pos pi_pos ht.1) (mul_lt_of_lt_one_right pi_pos ht.2)
  have hz := (mul_eq_zero.mp eq).resolve_right hs.ne'
  have hj : (R t - 2*π^2)*J t = 0 := by linarith
  exact ⟨t,ht,sub_eq_zero.mp ((mul_eq_zero.mp hj).resolve_right (pos t ht).ne')⟩

/-- Phase parameter version. w=exp(-f); R is evaluated against d/ds.
This even applies to a segment on a cover, with no periodicity. -/
theorem positive_phase (w v R : ℝ → ℝ)
    (pos : ∀ t ∈ Icc (0:ℝ) (2*π), 0 < w t)
    (hw : ∀ t ∈ Icc (0:ℝ) (2*π), HasDerivAt w (v t) t)
    (hv : ∀ t ∈ Icc (0:ℝ) (2*π), HasDerivAt v ((R t/2 - 1/4)*w t) t) :
    ∃ t ∈ Ioo (0:ℝ) (2*π), 0 < R t := by
  have span : 0 < 2 * π := by linarith [pi_pos]
  have hd := fun t ht => wr_deriv (1/2) (hw t ht) (hv t ht)
  have hc : ContinuousOn (wr w v (1/2)) (Icc 0 (2*π)) :=
    fun t ht => (hd t ht).continuousAt.continuousWithinAt
  obtain ⟨t, ht, eq⟩ := exists_hasDerivAt_eq_slope (wr w v (1/2))
    (fun t => ((R t/2 - 1/4)*w t + (1/2)^2*w t)*sin (1/2*t)) span hc
    (fun t h => hd t (Ioo_subset_Icc_self h))
  have start := pos 0 (left_mem_Icc.mpr span.le)
  have finish := pos _ (right_mem_Icc.mpr span.le)
  have hdiff : 0 < wr w v (1/2) (2*π) - wr w v (1/2) 0 := by
    simp only [wr,show (1:ℝ)/2*(2*π) = π by ring,mul_zero,sin_zero,cos_zero,sin_pi,cos_pi]
    linarith
  have hs := sin_pos_of_pos_of_lt_pi (show (0:ℝ) < 1/2*t by linarith [ht.1])
    (by linarith [ht.2])
  have e : 0 < R t * (w t * sin (1/2*t)) := by
    have h := div_pos hdiff (sub_pos.mpr span)
    rw [← eq] at h
    linarith
  exact ⟨t, ht, pos_of_mul_pos_left e (mul_pos (pos t (Ioo_subset_Icc_self ht)) hs).le⟩

#print axioms wr_deriv
#print axioms sharp_affine
#print axioms positive_phase
end
end Focus

namespace Focus
noncomputable section
/-- Write s for phase along normalized affine parameter t. Let w be
exp(-f) composed with s, and v,b the first and second phase derivatives
of exp(-f), evaluated along s. The first three derivative assumptions
are exactly the affine reparametrization and chain rule, before deriving
the focusing equation. -/
def amp (s w : ℝ → ℝ) (t : ℝ) := sin (s t/2) / w t
def vel (s w v : ℝ → ℝ) (a t : ℝ) :=
  a * (w t/2 * cos (s t/2) - v t * sin (s t/2))
def contraction (w b : ℝ → ℝ) (a t : ℝ) :=
  (a*w t^2)^2 * (1/2 + 2*b t/w t)

theorem amplitude_derivative {s w : ℝ → ℝ} (v : ℝ → ℝ) {a t : ℝ}
    (hs : HasDerivAt s (a*w t^2) t)
    (hw : HasDerivAt w (v t*(a*w t^2)) t) (hp : 0 < w t) :
    HasDerivAt (amp s w) (vel s w v a t) t := by
  have h := ((hs.div_const 2).sin).div hw hp.ne'
  convert h using 1
  · rfl
  · unfold vel
    field_simp

theorem amplitude_second {s w v : ℝ → ℝ} (b : ℝ → ℝ) {a t : ℝ}
    (hs : HasDerivAt s (a*w t^2) t)
    (hw : HasDerivAt w (v t*(a*w t^2)) t)
    (hv : HasDerivAt v (b t*(a*w t^2)) t) (hp : 0 < w t) :
    HasDerivAt (vel s w v a) (-contraction w b a t/2 * amp s w t) t := by
  have h := ((((hw.div_const 2).mul (hs.div_const 2).cos).sub
    (hv.mul (hs.div_const 2).sin))).const_mul a
  convert h using 1
  · rfl
  · unfold contraction amp
    field_simp
    ring

theorem full_turn (s w v b : ℝ → ℝ) (a : ℝ)
    (h0 : s 0 = 0) (h1 : s 1 = 2*π)
    (inside : ∀ t ∈ Ioo (0:ℝ) 1, s t ∈ Ioo 0 (2*π))
    (positive : ∀ t ∈ Icc (0:ℝ) 1, 0 < w t)
    (hs : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt s (a*w t^2) t)
    (hw : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt w (v t*(a*w t^2)) t)
    (hv : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt v (b t*(a*w t^2)) t) :
    ∃ t ∈ Ioo (0:ℝ) 1, (a*w t^2)^2 * (1/2 + 2*b t/w t) = 2*π^2 := by
  apply sharp_affine (amp s w) (vel s w v a) (contraction w b a)
  · simp [amp,h0]
  · simp [amp,h1,show 2*π/2=π by ring]
  · intro t ht
    have h := inside t ht
    apply div_pos _ (positive t (Ioo_subset_Icc_self ht))
    exact sin_pos_of_pos_of_lt_pi (by linarith [h.1]) (by linarith [h.2])
  · intro t ht
    exact amplitude_derivative v (hs t ht) (hw t ht) (positive t ht)
  · intro t ht
    exact amplitude_second b (hs t ht) (hw t ht) (hv t ht) (positive t ht)

#print axioms amplitude_derivative
#print axioms amplitude_second
#print axioms full_turn
end
end Focus
