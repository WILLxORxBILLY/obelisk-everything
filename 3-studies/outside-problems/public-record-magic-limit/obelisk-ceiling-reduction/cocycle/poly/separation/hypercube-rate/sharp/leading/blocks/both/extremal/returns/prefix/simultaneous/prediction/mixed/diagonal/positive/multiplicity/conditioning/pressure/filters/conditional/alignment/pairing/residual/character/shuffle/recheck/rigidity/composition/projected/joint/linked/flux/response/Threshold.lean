import Integrated
namespace Response
noncomputable section
set_option maxHeartbeats 1000000

theorem finiteRate (β ζ : ℝ)
    (h : β + 0.14203154*ζ ≤ 1.576322)
    (hz : Real.exp 1 - (51/50:ℝ)^50 ≤ ζ) : β < 1.572531 := by
  have t : (51/50:ℝ)^50 < 2.691589 := by norm_num
  linarith [Real.exp_one_gt_d9]

theorem threshold (r c g w : ℝ) (hw : 0 ≤ w) (hpos : 0 < c)
    (vector : 1 ≤ c*w^2)
    (cases :
      (r = 51 ∧ c ≤ 267/13 ∧ r*g^2 ≤ 1.572531^2) ∨
      (r = 52 ∧ c ≤ 3472/169 ∧ r*g^2 ≤ 1.576322^2) ∨
      (53 ≤ r ∧ c ≤ 21 ∧ r*g^2 ≤ 1.576322^2)) : g < w := by
  by_contra! fail
  have j : 1 ≤ c*g^2 := vector.trans (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ hw fail 2) hpos.le)
  rcases cases with ⟨r1,c1,h1⟩|⟨r1,c1,h1⟩|⟨r1,c1,h1⟩
  · rw [r1] at h1
    linarith [mul_le_mul_of_nonneg_right c1 (sq_nonneg g)]
  · rw [r1] at h1
    linarith [mul_le_mul_of_nonneg_right c1 (sq_nonneg g)]
  · linarith [mul_le_mul_of_nonneg_right c1 (sq_nonneg g),
      mul_le_mul_of_nonneg_right r1 (sq_nonneg g)]
end
end Response
#print axioms Response.finiteRate
#print axioms Response.threshold
