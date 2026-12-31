import Bridge
set_option autoImplicit false
namespace ActionTriangle.Crossing
open Finset
noncomputable section

/-- u and v are the active first and second moments of the conditional bias. -/
def radiusSq (u v : ℝ) := (6/7 + (4/147)*u)^2 + (4/147)*(1-v)
def residual (u v : ℝ) := 3*(radiusSq u v)^2 - 64*(4/147)*(1-v)
def gap (u v : ℝ) := 3*(radiusSq u v - 16/21)^2 +
    6*(16/21)*(4/147)^2*u^2 + (4/147)*(64-6*(16/21))*v

theorem split (u v : ℝ) :
    residual u v = gap u v + (12*(16/21)*(6/7)*(4/147))*u := by
  unfold residual gap radiusSq
  ring

theorem lower (u v : ℝ) :
    6*(16/21)*(4/147)^2*u^2 + (4/147)*(64-6*(16/21))*v ≤ gap u v := by
  unfold gap
  linarith only [sq_nonneg (radiusSq u v - 16/21)]

variable {I : Type*} [Fintype I]
theorem total (u v : I → ℝ) (bal : ∑ i, u i = 0) :
    ∑ i, residual (u i) (v i) = ∑ i, gap (u i) (v i) := by
  simp_rw [split]
  rw [sum_add_distrib, ← mul_sum, bal, mul_zero, add_zero]

theorem exact_test (u v : I → ℝ) (bal : ∑ i, u i = 0) (hv : ∀ i, 0 ≤ v i) :
    ∑ i, residual (u i) (v i) = 0 ↔ ∀ i, u i = 0 ∧ v i = 0 := by
  rw [total u v bal]
  have pos (i : I) : 0 ≤ gap (u i) (v i) := by
    linarith only [lower (u i) (v i), sq_nonneg (u i), hv i]
  constructor
  · intro he i
    have hz := (sum_eq_zero_iff_of_nonneg (s := univ) (fun j _ => pos j)).mp he i (mem_univ i)
    have hs : u i ^ 2 = 0 := by
      linarith only [lower (u i) (v i), sq_nonneg (u i), hv i, hz]
    exact ⟨sq_eq_zero_iff.mp hs, by linarith only [lower (u i) (v i),hs,hv i,hz]⟩
  · intro he
    refine sum_eq_zero fun i _ => ?_
    rw [(he i).1,(he i).2]
    norm_num [gap,radiusSq]
#print axioms split
#print axioms lower
#print axioms total
#print axioms exact_test
end
end ActionTriangle.Crossing
