import Mathlib
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# Gross productive-work accounting

`q` is a positive residual-volume gap, `D` is a gross gap-opening
volume rate, and `P` is productive work per unit time (power).  The
selected required-work density is `rho = 1 / q`, so gross productive
volume removal has rate `P / rho = P * q`.  Thus the net law is
`q' = D - P*q`.  In particular, `q'` is not a gross removal rate.
-/

open Filter MeasureTheory Set
open scoped Interval

namespace GrossWork

/-- Pointwise logarithmic derivative implied by the net gap law. -/
theorem local_log_derivative
    {q D P : ℝ → ℝ} {t : ℝ}
    (hq : 0 < q t)
    (hdyn : HasDerivAt q (D t - P t * q t) t) :
    HasDerivAt (fun s => Real.log (q s)) (D t / q t - P t) t := by
  convert hdyn.log hq.ne' using 1
  field_simp

/-- Correct cumulative gross-work accounting on a finite oriented interval.

The two explicit integrability assumptions are sufficient for FTC and
linearity. Positivity is required throughout the unordered closed interval,
so the statement is valid for either endpoint order. -/
theorem gross_work_accounting
    {q D P : ℝ → ℝ} {a b : ℝ}
    (hq : ∀ t ∈ uIcc a b, 0 < q t)
    (hdyn : ∀ t ∈ uIcc a b,
      HasDerivAt q (D t - P t * q t) t)
    (hD : IntervalIntegrable (fun t => D t / q t) volume a b)
    (hP : IntervalIntegrable P volume a b) :
    (∫ t in a..b, P t) =
      Real.log (q a / q b) + ∫ t in a..b, D t / q t := by
  have hlog : ∀ t ∈ uIcc a b,
      HasDerivAt (fun s => Real.log (q s)) (D t / q t - P t) t :=
    fun t ht => local_log_derivative (hq t ht) (hdyn t ht)
  have hint : IntervalIntegrable (fun t => D t / q t - P t) volume a b :=
    hD.sub hP
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hlog hint
  rw [intervalIntegral.integral_sub hD hP] at hftc
  rw [Real.log_div (hq a left_mem_uIcc).ne' (hq b right_mem_uIcc).ne']
  linarith

/-- A continuity-specialized interface. Continuity of `D` and `P`, together
with the displayed differentiable dynamics and positive `q`, supplies the
two interval-integrability hypotheses of `gross_work_accounting`. -/
theorem gross_work_accounting_of_continuous
    {q D P : ℝ → ℝ} {a b : ℝ}
    (hq : ∀ t ∈ uIcc a b, 0 < q t)
    (hdyn : ∀ t ∈ uIcc a b,
      HasDerivAt q (D t - P t * q t) t)
    (hD : ContinuousOn D (uIcc a b))
    (hP : ContinuousOn P (uIcc a b)) :
    (∫ t in a..b, P t) =
      Real.log (q a / q b) + ∫ t in a..b, D t / q t := by
  have hqcont : ContinuousOn q (uIcc a b) :=
    HasDerivAt.continuousOn hdyn
  have hDq : ContinuousOn (fun t => D t / q t) (uIcc a b) :=
    hD.div hqcont (fun t ht => (hq t ht).ne')
  exact gross_work_accounting hq hdyn hDq.intervalIntegrable hP.intervalIntegrable

/-- With no reopening (`D = 0`), gross work reduces to the one-pass
logarithmic displacement formula. This is deliberately separate from the
reopening theorem. -/
theorem no_reopening_reduction
    {q P : ℝ → ℝ} {a b : ℝ}
    (hq : ∀ t ∈ uIcc a b, 0 < q t)
    (hdyn : ∀ t ∈ uIcc a b,
      HasDerivAt q (-P t * q t) t)
    (hP : IntervalIntegrable P volume a b) :
    (∫ t in a..b, P t) = Real.log (q a / q b) := by
  have hzero : IntervalIntegrable (fun _ : ℝ => (0 : ℝ)) volume a b :=
    (continuous_const : Continuous (fun _ : ℝ => (0 : ℝ))).intervalIntegrable a b
  have h := gross_work_accounting (q := q) (D := fun _ => 0) (P := P)
    hq (by simpa only [zero_sub, neg_mul] using hdyn)
      (by simpa only [zero_div] using hzero) hP
  simpa using h

/-- The density-times-gross-removal identity. It is pointwise algebra and
must not be applied to the net rate `-q'` when `D` is nonzero. -/
theorem density_mul_gross_removal
    {q P : ℝ} (hq : q ≠ 0) :
    (1 / q) * (P * q) = P := by
  field_simp

/-- A genuine outward-motion witness with positive productive power.
Here `q(t)=exp(t)`, `D(t)=2 exp(t)`, and `P(t)=1`, hence
`q'=exp(t)=D-Pq>0` although gross productive work rate is positive. -/
theorem outward_motion_positive_work_witness (t : ℝ) :
    0 < Real.exp t ∧
    HasDerivAt (fun s : ℝ => Real.exp s)
      (2 * Real.exp t - 1 * Real.exp t) t ∧
    0 < (1 : ℝ) ∧
    0 < 2 * Real.exp t - 1 * Real.exp t := by
  have he : 0 < Real.exp t := Real.exp_pos t
  refine ⟨he, ?_, by norm_num, ?_⟩
  · convert Real.hasDerivAt_exp t using 1
    ring
  · linarith

/-- On `[0,1]`, the outward witness spends total productive work `1`.
The net-displacement term is `-1`, while reopening contributes `2`; the
certified accounting is `1 = -1 + 2`, not `1 = -1`. -/
theorem outward_witness_accounting :
    (∫ _t : ℝ in (0 : ℝ)..1, (1 : ℝ)) =
      Real.log (Real.exp 0 / Real.exp 1) +
        ∫ t : ℝ in (0 : ℝ)..1, (2 * Real.exp t) / Real.exp t := by
  norm_num [Real.exp_ne_zero]

/-- Static one-pass removal under inverse-gap density.  This is an integral
over removed residual volume `x`, not an integral of density over time. -/
theorem inverse_gap_one_pass_work {ε : ℝ} (hε : 0 < ε) :
    (∫ x : ℝ in ε..1, x⁻¹) = Real.log (1 / ε) := by
  have hzero : (0 : ℝ) ∉ uIcc ε 1 :=
    notMem_uIcc_of_lt hε (by norm_num)
  have hderiv : ∀ x ∈ uIcc ε 1, HasDerivAt Real.log x⁻¹ x := by
    intro x hx
    exact Real.hasDerivAt_log (ne_of_mem_of_not_mem hx hzero)
  have hint : IntervalIntegrable (fun x : ℝ => x⁻¹) volume ε 1 :=
    (continuousOn_inv₀.mono (subset_compl_singleton_iff.mpr hzero)).intervalIntegrable
  have hftc := intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hint
  rw [Real.log_div one_ne_zero hε.ne']
  norm_num at hftc ⊢
  exact hftc

/-- The inverse-gap one-pass work diverges in the last-mile limit. -/
theorem inverse_gap_last_mile_diverges :
    Tendsto (fun ε : ℝ => (∫ x : ℝ in ε..1, x⁻¹))
      (nhdsWithin (0 : ℝ) (Ioi 0)) atTop := by
  have hlog : Tendsto (fun ε : ℝ => -Real.log ε)
      (nhdsWithin (0 : ℝ) (Ioi 0)) atTop := by
    exact tendsto_neg_atBot_atTop.comp Real.tendsto_log_nhdsGT_zero
  apply hlog.congr'
  filter_upwards [self_mem_nhdsWithin] with ε hε
  have hεpos : 0 < ε := hε
  rw [inverse_gap_one_pass_work hεpos]
  rw [one_div, Real.log_inv]

#check local_log_derivative
#check gross_work_accounting
#check gross_work_accounting_of_continuous
#check no_reopening_reduction
#check density_mul_gross_removal
#check outward_motion_positive_work_witness
#check outward_witness_accounting
#check inverse_gap_one_pass_work
#check inverse_gap_last_mile_diverges

#print axioms local_log_derivative
#print axioms gross_work_accounting
#print axioms gross_work_accounting_of_continuous
#print axioms no_reopening_reduction
#print axioms density_mul_gross_removal
#print axioms outward_motion_positive_work_witness
#print axioms outward_witness_accounting
#print axioms inverse_gap_one_pass_work
#print axioms inverse_gap_last_mile_diverges

end GrossWork
