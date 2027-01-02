import Estimate
import Primary
/- Bundle the infinitely many multi-index coefficients into continuous
multilinear maps of each homogeneous degree. -/
noncomputable section
set_option autoImplicit false
set_option maxHeartbeats 900000
namespace Radial
open Fibers Finset
open scoped NNReal ENNReal
variable {d n : ℕ}

def slots (m : Multi d) (a : wt m = n) : Fin n ≃ Σ i, Fin (m i) :=
  Fintype.equivOfCardEq (by simp [Fintype.card_sigma,← a,wt])

abbrev Block (d n : ℕ) := ContinuousMultilinearMap ℂ (fun _ : Fin n => Base d) ℂ

def mono (m : Multi d) (a : wt m = n) : Block d n :=
  (ContinuousMultilinearMap.mkPiAlgebra ℂ (Fin n) ℂ).compContinuousLinearMap
    (fun i => ContinuousLinearMap.proj (R := ℂ) (φ := fun _ : Fin d => ℂ) (slots m a i).1)

theorem monoEval (m : Multi d) (a : wt m = n) (x : Base d) :
    mono m a (fun _ => x) = ∏ i, x i ^ m i := by
  change (∏ j : Fin n, x (slots m a j).1) = _
  rw [Fintype.prod_equiv (slots m a) _ (fun j => x j.1) (fun _ => rfl),
    Fintype.prod_sigma]
  simp

theorem monoBound (m : Multi d) (a : wt m = n) : ‖mono m a‖ ≤ 1 := by
  apply ContinuousMultilinearMap.opNorm_le_bound zero_le_one
  intro x
  rw [one_mul]
  change ‖∏ i, x i (slots m a i).1‖ ≤ _
  rw [norm_prod]
  exact prod_le_prod₀ (fun i _ => norm_nonneg _) fun i _ => norm_le_pi_norm _ _

def box (d n : ℕ) : Finset (Multi d) :=
  Fintype.piFinset (fun _ : Fin d => range (n+1))

theorem memBox (m : Multi d) (a : wt m = n) : m ∈ box d n := by
  apply Fintype.mem_piFinset.mpr
  intro i
  rw [mem_range,← a]
  exact Nat.lt_succ_of_le (single_le_sum (fun j _ => Nat.zero_le (m j)) (mem_univ i))

def atom (f : Series d) (n : ℕ) (m : Multi d) : Block d n :=
  if h : wt m = n then (f m : ℂ) • mono m h else 0

def series (f : Series d) : FormalMultilinearSeries ℂ (Base d) ℂ :=
  fun n => ∑ m ∈ box d n, atom f n m

theorem evalSeries (f : Series d) (x : Base d) (n : ℕ) :
    series f n (fun _ => x) =
      ∑ m ∈ (box d n).filter (fun m => wt m = n), (f m:ℂ) * ∏ i, x i ^ m i := by
  unfold series
  rw [_root_.sum_apply,sum_filter]
  apply sum_congr rfl
  intro m _
  by_cases a : wt m = n
  · simp [atom,a,monoEval]
  · simp [atom,a]

def Capped (f : Series d) := ∀ m, |f m| ≤ rate d ^ wt m

theorem atomNorm {f : Series d} (hf : Capped f) (n : ℕ) (m : Multi d)
    (r : ℝ) (hr : 0 ≤ r) :
    ‖atom f n m‖ * r^n ≤ ∏ i, ((rate d:ℝ)*r)^m i := by
  have K : (0:ℝ) < rate d := by exact_mod_cast ratePos d
  rw [prod_pow_eq_pow_sum,mul_pow]
  unfold atom
  split
  next a =>
    change _ ≤ (rate d:ℝ)^wt m*r^wt m
    rw [a,norm_smul,Complex.norm_ratCast]
    apply mul_le_mul_of_nonneg_right _ (by positivity)
    apply le_trans (mul_le_of_le_one_right (abs_nonneg _) (monoBound m a))
    rw [← a]
    exact_mod_cast hf m
  · simp only [norm_zero,zero_mul]; positivity

theorem inside {f : Series d} (hf : Capped f) (x : Base d) (hx : (rate d:ℝ)*‖x‖ < 1) :
    x ∈ Metric.eball (0 : Base d) (series f).radius := by
  have K : (0:ℝ) < rate d := by exact_mod_cast ratePos d
  obtain ⟨r,a,b⟩ := exists_between ((lt_div_iff₀' K).mpr hx)
  have u : 0 ≤ r := (norm_nonneg _).trans a.le
  have s := summable_geometric_of_lt_one (by positivity : 0 ≤ (rate d:ℝ)*r)
    ((lt_div_iff₀' K).mp b)
  let R : ℝ≥0 := ⟨r,u⟩
  have g : (R : ℝ≥0∞) ≤ (series f).radius := by
    apply FormalMultilinearSeries.le_radius_of_bound _
      (∏ _ : Fin d, ∑' j : ℕ, ((rate d:ℝ)*r)^j)
    intro n
    change ‖∑ m ∈ box d n, atom f n m‖ * r^n ≤ _
    apply le_trans (mul_le_mul_of_nonneg_right (norm_sum_le _ _) (by positivity : 0 ≤ r^n))
    rw [sum_mul]
    apply le_trans (sum_le_sum (fun m _ => atomNorm hf n m r u))
    unfold box
    rw [← prod_univ_sum (fun _ : Fin d => range (n+1)) (fun _ j => ((rate d:ℝ)*r)^j)]
    exact prod_le_prod₀ (fun _ _ => sum_nonneg fun _ _ => by positivity)
      fun _ _ => s.sum_le_tsum _ (fun _ _ => by positivity)
  apply Metric.mem_eball.mpr
  apply lt_of_lt_of_le _ g
  rw [edist_dist,dist_zero_right,ENNReal.ofReal_lt_coe_iff]
  · exact a
  · exact norm_nonneg _

theorem evaluate {f : Series d} (hf : Capped f) (x : Base d) (hx : (rate d:ℝ)*‖x‖ < 1) :
    AnalyticAt ℂ (series f).sum x ∧
    HasSum (fun n => ∑ m ∈ (box d n).filter (fun m => wt m = n),
      (f m:ℂ) * ∏ i, x i ^ m i) ((series f).sum x) := by
  have h := inside hf x hx
  have s := (series f).hasFPowerSeriesOnBall (lt_of_le_of_lt bot_le (Metric.mem_eball.mp h))
  exact ⟨s.analyticAt_of_mem h, by simpa only [evalSeries,zero_add] using s.hasSum h⟩

theorem atZero {f : Series d} (hf : Capped f) : (series f).sum 0 = (f 0 : ℂ) := by
  have h := inside hf 0 (by simp)
  have s := (series f).hasFPowerSeriesOnBall (lt_of_le_of_lt bot_le (Metric.mem_eball.mp h))
  rw [← s.coeff_zero (fun _ => 0),evalSeries,sum_eq_single 0]
  · simp
  · intro m hm ne
    exact (ne (zero (mem_filter.mp hm).2)).elim
  · exact fun bad => (bad (mem_filter.mpr ⟨memBox 0 (by simp [wt]), by simp [wt]⟩)).elim

#print axioms monoEval
#print axioms evalSeries
#print axioms inside
#print axioms evaluate
#print axioms atZero
end Radial
