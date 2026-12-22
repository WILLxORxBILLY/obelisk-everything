import Classify
import Sharp
import IncidenceH
import Control

namespace Forcing.Reconstruction.Raw
noncomputable section

theorem norm_pos {v : R} (h : v ≠ 0) : 0 < n (liftR v) := by
  apply lt_of_le_of_ne _ (Ne.symm (mt (zero_iff v).mp h))
  simp only [n,dot,← sq]
  positivity

open Pooling

def unit (v : R) := scale (Real.sqrt (n (liftR v)))⁻¹ (liftR v)

theorem norm_unit {v : R} (h : v ≠ 0) : n (unit v) = 1 := by
  have m (t : ℝ) (u : V) : n (scale t u) = t^2 * n u := by simp only [n,dot,scale]; ring
  unfold unit
  rw [m,inv_pow,Real.sq_sqrt (norm_pos h).le,inv_mul_cancel₀ (norm_pos h).ne']

theorem scale_score (p q x y t : ℝ) (v : V) :
    score (obs p q x y) (scale t v) = t^2 * score (obs p q x y) v := by
  simp only [score,dot,scale,obs]; ring

/-- A nonzero detector with one dark reversal pair. No total, scale,
upper bound, complex numbers, state metric or pooling in the hypotheses. -/
theorem sharp {w : R → ℝ} (h : Law w) (pos : ∀ v, 0 ≤ w v)
    (nz : ∃ v, w v ≠ 0) {z : R} (hz : z ≠ 0) (dark : w z = 0) (opp : w (-z) = 0) :
    ∃ c : ℝ, 0 < c ∧
      (∀ v, w v + w (flipPair v) = c * n (liftR v)) ∧
      (∀ v, w v = c * transition (antipode (unit z)) (liftR v)) := by
  obtain ⟨p,q,x,y,eq,bd⟩ := form h pos dark opp
  have null : score (obs p q x y) (unit z) = 0 := by
    rw [unit,scale_score,← eq,dark,mul_zero]
  obtain ⟨v,hv⟩ := nz
  refine ⟨p+q,positive_trace bd ⟨liftR v,by rwa [← eq]⟩,?_,?_⟩
  · intro r
    rw [eq,eq,flip_lift]
    exact trace_pair _ _ _ _ _
  · intro r
    rw [eq,sharp_ray bd (norm_unit hz) null]

theorem prediction {w : R → ℝ} (h : Law w) (pos : ∀ v, 0 ≤ w v)
    (nz : ∃ v, w v ≠ 0) {z : R} (hz : z ≠ 0) (dark : w z = 0) (opp : w (-z) = 0)
    {v : R} (hv : v ≠ 0) :
    w v / (w v + w (flipPair v)) =
      ‖ComplexForm.braket (ComplexForm.encode (antipode (unit z)))
                           (ComplexForm.encode (unit v))‖^2 := by
  obtain ⟨c,hc,total,e⟩ := sharp h pos nz hz dark opp
  rw [total,e,mul_div_mul_left _ _ hc.ne',← ComplexForm.overlap]
  change _ = transition (antipode (unit z)) (unit v)
  have m (u t r) : transition u (scale t r) = t^2 * transition u r := by
    simp only [transition,scale,dot]; ring
  unfold unit
  rw [m,inv_pow,Real.sq_sqrt (norm_pos hv).le,div_eq_mul_inv,mul_comm]

/-- An old detector which obeys every original exchange test
and fails the new equality on integral records. -/
theorem distinct : ¬ Law (fun r => Control.w e₁ (liftR r)) := by
  intro h
  have bd (v : R) : 0 ≤ Control.w e₁ (liftR v) :=
    ((Control.bounded (u:=e₁) (by simp [n,dot,e₁])) _).1
  let d : R := ![0,1,0,0]
  have dz : Control.w e₁ (liftR d) = 0 := by
    norm_num [d,liftR,align,raw,Control.w,Control.h,transition,dot,K,e₁]
  have dn : Control.w e₁ (liftR (-d)) = 0 := by
    norm_num [d,liftR,align,raw,Control.w,Control.h,transition,dot,K,e₁]
  have hv := (pool h bd dz dn).2.2 ![1,0,0,0] ![0,2,0,0]
  norm_num [liftR,align,raw,Control.w,Control.h,transition,n,dot,K,e₁] at hv

end
end Forcing.Reconstruction.Raw
#print axioms Forcing.Reconstruction.Raw.sharp
#print axioms Forcing.Reconstruction.Raw.prediction
#print axioms Forcing.Reconstruction.Raw.distinct
