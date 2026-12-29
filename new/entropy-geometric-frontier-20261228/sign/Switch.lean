import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
The unique interior sign change of the branch gap.
The argument uses natural logarithms. Multiplication by any positive
factor, in particular conversion to bits, preserves each strict sign.
-/
set_option autoImplicit false
noncomputable section
open Real Set

namespace SignSwitch

def D (u : ℝ) : ℝ :=
  negMulLog (1 + u) + negMulLog (1 - 2 * u) + negMulLog u

theorem continuous_D : Continuous D := by
  unfold D
  fun_prop

theorem D_zero : D 0 = 0 := by simp [D]

theorem strict_D : StrictConcaveOn ℝ (Icc 0 (1/2)) D := by
  refine ⟨convex_Icc _ _, ?_⟩
  intro x hx y hy hxy a b ha hb h
  obtain ⟨hx0,hx1⟩ := hx
  obtain ⟨hy0,hy1⟩ := hy
  have h₁ := strictConcaveOn_negMulLog.2
    (show 1+x ∈ Ici (0:ℝ) from show 0 ≤ 1+x by linarith)
    (show 1+y ∈ Ici (0:ℝ) from show 0 ≤ 1+y by linarith)
    (by intro e; apply hxy; linarith) ha hb h
  have h₂ := strictConcaveOn_negMulLog.2
    (show 1-2*x ∈ Ici (0:ℝ) from show 0 ≤ 1-2*x by linarith)
    (show 1-2*y ∈ Ici (0:ℝ) from show 0 ≤ 1-2*y by linarith)
    (by intro e; apply hxy; linarith) ha hb h
  have h₃ := strictConcaveOn_negMulLog.2 hx0 hy0 hxy ha hb h
  simp only [smul_eq_mul, D] at h₁ h₂ h₃ ⊢
  rw [show a*(1+x)+b*(1+y) = 1+(a*x+b*y) by linarith] at h₁
  rw [show a*(1-2*x)+b*(1-2*y) = 1-2*(a*x+b*y) by linarith] at h₂
  linarith only [h₁,h₂,h₃]

theorem log_gap : 4 * log 2 < 3 * log 3 := by
  have h := log_lt_log (show (0:ℝ) < 2^4 by norm_num) (show (2:ℝ)^4 < 3^3 by norm_num)
  rw [log_pow, log_pow] at h
  norm_num at h
  exact h

theorem D_third : 0 < D (1/3) := by
  unfold D
  rw [show (1:ℝ)+1/3 = 2^2/3 by norm_num, show (1:ℝ)-2*(1/3) = 1/3 by norm_num]
  simp only [negMulLog_def, log_div (by norm_num : (2:ℝ)^2 ≠ 0) (by norm_num : (3:ℝ) ≠ 0),
    log_pow, log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (3:ℝ) ≠ 0), log_one]
  norm_num
  linarith only [log_gap]

theorem D_half : D (1/2) < 0 := by
  unfold D
  rw [show (1:ℝ)+1/2 = 3/2 by norm_num, show (1:ℝ)-2*(1/2) = 0 by norm_num,
    negMulLog_zero]
  simp only [negMulLog_def, log_div (by norm_num : (3:ℝ) ≠ 0) (by norm_num : (2:ℝ) ≠ 0),
    log_div (by norm_num : (1:ℝ) ≠ 0) (by norm_num : (2:ℝ) ≠ 0), log_one]
  linarith only [log_gap]

theorem nonneg_right_pos_left {x y : ℝ} (hx : 0 < x) (hxy : x < y)
    (hy : y ≤ 1/2) (hd : 0 ≤ D y) : 0 < D x := by
  have yp := hx.trans hxy
  have b := div_pos hx yp
  have a : 0 < 1-x/y := sub_pos.mpr ((div_lt_one yp).mpr hxy)
  have h := strict_D.2 (left_mem_Icc.mpr (by norm_num)) (show y ∈ Icc 0 (1/2) from ⟨yp.le,hy⟩)
    yp.ne a b (by ring)
  simp only [smul_eq_mul,D_zero,mul_zero,zero_add,div_mul_cancel₀ _ yp.ne'] at h
  exact (mul_nonneg b.le hd).trans_lt h

theorem pattern {u : ℝ} (hu : u ∈ Ioo (0:ℝ) (1/2)) (hz : D u = 0) :
    (∀ x ∈ Ioo 0 u, 0 < D x) ∧ (∀ x ∈ Ioc u (1/2), D x < 0) := by
  refine ⟨fun x hx => nonneg_right_pos_left hx.1 hx.2 hu.2.le hz.ge, ?_⟩
  intro x hx
  by_contra! h
  exact (nonneg_right_pos_left hu.1 hx.1 hx.2 h).ne hz.symm

theorem switch_exists :
    ∃ u ∈ Ioo (1/3:ℝ) (1/2), D u = 0 ∧
      (∀ x ∈ Ioo 0 u, 0 < D x) ∧ (∀ x ∈ Ioc u (1/2), D x < 0) := by
  obtain ⟨u,hu,hz⟩ := intermediate_value_Icc' (show (1/3:ℝ) ≤ 1/2 by norm_num)
    continuous_D.continuousOn (show (0:ℝ) ∈ Icc (D (1/2)) (D (1/3)) from
      ⟨D_half.le,D_third.le⟩)
  have l : 1/3 < u := hu.1.lt_of_ne (by intro e; rw [← e] at hz; exact D_third.ne hz.symm)
  have r : u < 1/2 := hu.2.lt_of_ne (by intro e; rw [e] at hz; exact D_half.ne hz)
  exact ⟨u,⟨l,r⟩,hz,pattern ⟨by linarith,r⟩ hz⟩

theorem unique_interior : ∃! u : ℝ, u ∈ Ioo (0:ℝ) (1/2) ∧ D u = 0 := by
  obtain ⟨u,hu,hz,hp,hn⟩ := switch_exists
  refine ⟨u,⟨⟨lt_trans (by norm_num) hu.1,hu.2⟩,hz⟩,?_⟩
  rintro x ⟨hx,hx0⟩
  rcases lt_trichotomy x u with h|h|h
  · exact ((hp x ⟨hx.1,h⟩).ne hx0.symm).elim
  · exact h
  · exact ((hn x ⟨h,hx.2.le⟩).ne hx0).elim

#print axioms continuous_D
#print axioms D_zero
#print axioms strict_D
#print axioms log_gap
#print axioms D_third
#print axioms D_half
#print axioms nonneg_right_pos_left
#print axioms pattern
#print axioms switch_exists
#print axioms unique_interior
end SignSwitch
end
