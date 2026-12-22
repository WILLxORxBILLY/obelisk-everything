import Dimer
open Filter Topology
noncomputable section
namespace Cube

theorem finiteComparison (n : ℕ) :
    productValue n / (root n + 20*productValue n) ≤ optimum n ∧
    optimum n ≤ uniform n ∧ root n * uniform n ≤ Real.sqrt 3 ∧
    root n ^ 2 * (uniform n - optimum n) ≤ 60 := by
  have p : 0 < root n := by unfold root; positivity
  have e : 0 < optimum n := lt_of_lt_of_le (by positivity) (optimized (D := Dim n)).1
  have a : uniform n / (1+20*uniform n) ≤ optimum n ∧ optimum n ≤ uniform n :=
    sandwich (Dim n)
  have b := e.trans_le a.2
  have h := (div_le_iff₀ (by positivity)).mp a.1
  have t : 0 ≤ productValue n := by unfold productValue; positivity
  refine ⟨?_,a.2,improved n,?_⟩
  · refine le_trans ?_ a.1
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    linarith only [lowerEdge n]
  · have u : uniform n - optimum n ≤ 20*uniform n^2 := by
      nlinarith only [h,mul_le_mul_of_nonneg_right a.2 b.le]
    refine (mul_le_mul_of_nonneg_left u (sq_nonneg (root n))).trans ?_
    have k := pow_le_pow_left₀ (by positivity) (improved n) 2
    rw [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)] at k
    linarith only [k]

theorem gap88 (n : ℕ) (h : 87 ≤ n) : optimum n < 1 / Real.sqrt 29 := by
  have e := (finiteComparison n).2.1
  refine lt_of_le_of_lt e ?_
  have p : 0 < root n := by unfold root; positivity
  have s : (root n)^2 = (n:ℝ)+1 := by
    rw [root,Real.sq_sqrt (by positivity)]; simp [Dim]
  have q : (Real.sqrt 3 * Real.sqrt 29)^2 = 87 := by
    rw [mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3),
      Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 29)]; norm_num
  have k : Real.sqrt 3 * Real.sqrt 29 < root n := by
    have a : (87:ℝ) ≤ n := by exact_mod_cast h
    nlinarith
  have b : uniform n ≤ Real.sqrt 3 / root n := (le_div_iff₀ p).mpr (by rw [mul_comm]; exact improved n)
  refine lt_of_le_of_lt b ?_
  rw [div_lt_div_iff₀ p (by positivity),one_mul]
  exact k

theorem signedTransfer (n : ℕ) : signedG (Dim n) = optimum n := by
  simp only [signedG,signedEquality]
  rfl

theorem signedRatio :
    Tendsto (fun n => uniform n / signedG (Dim n)) atTop (𝓝 1) := by
  simp only [signedTransfer]
  exact ratioLimit

theorem signedLeading (c : ℝ) :
    Tendsto (fun n => root n * signedG (Dim n)) atTop (𝓝 c) ↔
    Tendsto advantage atTop (𝓝 (c - benchmark)) := by
  simp only [signedTransfer]
  exact leadingReduction c

#print axioms finiteComparison
#print axioms gap88
#print axioms signedTransfer
#print axioms signedRatio
#print axioms signedLeading
end Cube
