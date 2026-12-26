import Size24
/-! # Size 16: which of the twins is more mixed after noise? -/
open Finset
namespace GhostParity

/-- **The three-word rule.** `t = 2ʲ`: the difference seen by `j` words is zero for one, two and three words. -/
theorem three_word_rule (t : ℝ) : 14 * t ^ 2 + 64 - t ^ 3 - 56 * t = -((t - 2) * (t - 4) * (t - 8)) := by ring

theorem rule_nonpos (j : ℕ) (hj : 1 ≤ j) : 14 * (4 : ℝ) ^ j + 64 - 8 ^ j - 56 * 2 ^ j ≤ 0 := by
  have e4 : (4 : ℝ) ^ j = (2 ^ j) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have e8 : (8 : ℝ) ^ j = (2 ^ j) ^ 3 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  rw [e4, e8]
  rcases Nat.lt_or_ge j 3 with h | h
  · interval_cases j <;> norm_num
  · have h8 : (8 : ℝ) ≤ 2 ^ j := by
      calc (8 : ℝ) = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ j := pow_le_pow_right₀ (by norm_num) h
    have := three_word_rule (2 ^ j : ℝ)
    have hp : 0 ≤ ((2 : ℝ) ^ j - 2) * (2 ^ j - 4) * (2 ^ j - 8) :=
      mul_nonneg (mul_nonneg (by linarith) (by linarith)) (by linarith)
    linarith

/-- the coset chances of the twins are `v + wX` with `w = 8,4,2,1,0`; this is the difference of their `n`-th power sums,
`e₈e₈` (1·…, 14 more at `w=4`, 64 at `w=1`) minus `d₁₆` (1 at `w=8`, 56 at `w=2`, 21 more at `w=0`) -/
def twinDiff (v X : ℝ) (n : ℕ) : ℝ :=
  14 * (v + 4 * X) ^ n + 64 * (v + X) ^ n - (v + 8 * X) ^ n - 56 * (v + 2 * X) ^ n - 21 * v ^ n

theorem twin_ties (v X : ℝ) : twinDiff v X 1 = 0 ∧ twinDiff v X 2 = 0 ∧ twinDiff v X 3 = 0 := by
  refine ⟨?_, ?_, ?_⟩ <;> unfold twinDiff <;> ring
theorem twin_order_four (v X : ℝ) : twinDiff v X 4 = -1344 * X ^ 4 := by unfold twinDiff; ring

theorem twinDiff_sum (v X : ℝ) (n : ℕ) : twinDiff v X n =
    ∑ j ∈ range (n + 1), X ^ j * v ^ (n - j) * (n.choose j) *
      (14 * 4 ^ j + 64 - 8 ^ j - 56 * 2 ^ j - 21 * (0 : ℝ) ^ j) := by
  have key : ∀ w : ℝ, (v + w * X) ^ n = ∑ j ∈ range (n + 1), X ^ j * v ^ (n - j) * (n.choose j) * w ^ j := by
    intro w; rw [add_comm, add_pow]; exact sum_congr rfl fun j _ => by rw [mul_pow]; ring
  have h1 := key 1; have h0 := key 0
  simp only [one_mul, zero_mul, add_zero, one_pow, mul_one] at h1 h0
  unfold twinDiff
  rw [key 4, h1, key 8, key 2, h0]
  simp only [mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
  exact sum_congr rfl fun j _ => by ring

/-- **At every whole order, `e₈e₈` is at least as mixed.** Its power sum is never larger. -/
theorem twin_nonpos {v X : ℝ} (hv : 0 ≤ v) (hX : 0 ≤ X) (n : ℕ) : twinDiff v X n ≤ 0 := by
  rw [twinDiff_sum]
  refine sum_nonpos fun j _ => mul_nonpos_of_nonneg_of_nonpos (by positivity) ?_
  rcases Nat.eq_zero_or_pos j with rfl | hj
  · norm_num
  · have := rule_nonpos j hj
    rw [zero_pow (by omega)]; linarith

/-- **Strictly, from order four on.** -/
theorem twin_strict {v X : ℝ} (hv : 0 ≤ v) (hX : 0 < X) {n : ℕ} (hn : 4 ≤ n) : twinDiff v X n < 0 := by
  rw [twinDiff_sum]
  refine sum_neg' (fun j _ => mul_nonpos_of_nonneg_of_nonpos (by positivity) ?_) ⟨n, by simp, ?_⟩
  · rcases Nat.eq_zero_or_pos j with rfl | hj
    · norm_num
    · have := rule_nonpos j hj
      rw [zero_pow (by omega)]; linarith
  · have h16 : (16 : ℝ) ≤ 2 ^ n := by
      calc (16 : ℝ) = 2 ^ 4 := by norm_num
        _ ≤ 2 ^ n := pow_le_pow_right₀ (by norm_num) hn
    have e4 : (4 : ℝ) ^ n = (2 ^ n) ^ 2 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have e8 : (8 : ℝ) ^ n = (2 ^ n) ^ 3 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    have hp : 0 < ((2 : ℝ) ^ n - 2) * (2 ^ n - 4) * (2 ^ n - 8) :=
      mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
    have := three_word_rule (2 ^ n : ℝ)
    rw [zero_pow (by omega), e4, e8, Nat.sub_self, pow_zero, Nat.choose_self]
    have hXn : 0 < X ^ n := pow_pos hX n
    have : 14 * ((2 : ℝ) ^ n) ^ 2 + 64 - (2 ^ n) ^ 3 - 56 * 2 ^ n - 21 * 0 < 0 := by linarith
    simpa using mul_neg_of_pos_of_neg hXn (by simpa using this)

/-- The step `X` as a function of the noise (`a = 1-p`, `b = p`): the coefficients are those of the coset table. It is positive. -/
theorem step_form (a b : ℝ) : a ^ 2 * b ^ 2 * (a ^ 2 - b ^ 2) ^ 4 * (a ^ 2 + b ^ 2) ^ 2 =
    a ^ 14 * b ^ 2 - 2 * a ^ 12 * b ^ 4 - a ^ 10 * b ^ 6 + 4 * a ^ 8 * b ^ 8 - a ^ 6 * b ^ 10 - 2 * a ^ 4 * b ^ 12
      + a ^ 2 * b ^ 14 := by ring
theorem step_pos {a b : ℝ} (hb : 0 < b) (h : b < a) : 0 < a ^ 2 * b ^ 2 * (a ^ 2 - b ^ 2) ^ 4 * (a ^ 2 + b ^ 2) ^ 2 := by
  have ha : 0 < a := hb.trans h
  have : 0 < a ^ 2 - b ^ 2 := by nlinarith
  positivity
end GhostParity
#print axioms GhostParity.twin_ties
#print axioms GhostParity.twin_strict
#print axioms GhostParity.step_pos
