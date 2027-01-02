import Mathlib
/-! The edges of the space of points, used as side conditions in the cell checker.
A point, divided by its size, has eigenvalues `w/2 + (s₀+s), w/2 + (s₀-s), w/2 - (s₀-k), w/2 - (s₀+k)` with `4s₀² = 1 - 2s² - 2k²`, `s, k ≥ 0`.
"At most two positive and at most two negative" means `w/2 + s₀ - s ≥ 0` and `s₀ - k - w/2 ≥ 0`.  `δ = s - k`, `ξ = 2s₀(s+k)`. -/
namespace FinsterEdge

/-- the smallest `ξ` for a given `δ` -/
theorem lower_edge {s k s0 w : ℝ} (hs : 0 ≤ s) (hk : 0 ≤ k) (h0 : 4*s0^2 = 1 - 2*s^2 - 2*k^2) (h1 : 0 ≤ w/2 + s0 - s) (h2 : 0 ≤ s0 - k - w/2) :
    (s-k)^2*(1 - 2*(s-k)^2) ≤ (2*s0*(s+k))^2 := by
  have a : s + k ≤ 2*s0 := by linarith
  have b : (s+k)^2 ≤ 4*s0^2 := by nlinarith [add_nonneg hs hk]
  have q : 0 ≤ s*k := mul_nonneg hs hk
  have c : (2*s0*(s+k))^2 - (s-k)^2*(1 - 2*(s-k)^2) = 4*(s*k)*(1 - 3*(s^2+k^2) + 2*(s*k)) := by
    have : (2*s0*(s+k))^2 = (1 - 2*s^2 - 2*k^2)*(s+k)^2 := by rw [← h0]; ring
    rw [this]; ring
  have d : 0 ≤ 1 - 3*(s^2+k^2) + 2*(s*k) := by nlinarith
  linarith [mul_nonneg (mul_nonneg (by norm_num : (0:ℝ) ≤ 4) q) d]

/-- the tip at `δ = 0`: two straight conditions, if `c² ≤ 1 - 2δ²` -/
theorem cone {x d c : ℝ} (hx : 0 ≤ x) (hc : 0 ≤ c) (h : c^2 ≤ 1 - 2*d^2) (e : d^2*(1 - 2*d^2) ≤ x^2) : c*d ≤ x ∧ -(c*d) ≤ x := by
  have k : (c*d)^2 ≤ x^2 := by nlinarith [mul_le_mul_of_nonneg_left h (sq_nonneg d)]
  have := abs_le_of_sq_le_sq' k hx
  exact ⟨this.2, by linarith [this.1]⟩

/-- a side condition `g ≥ 0` with a multiplier -/
theorem side {f g m : ℝ} (hm : 0 ≤ m) (hg : 0 ≤ g) (h : 0 ≤ f - m*g) : 0 ≤ f := by linarith [mul_nonneg hm hg]

/-- the best equal pair is `r = min(root, ρ)`: the maximum over `r ≤ ρ` is at most the maximum over a larger range with the multiplier on `ρ² - r²` -/
theorem pair_limit {F : ℝ → ℝ} {m rho lo hi z : ℝ} (hm : 0 ≤ m) (h : ∀ r, lo ≤ r → r ≤ hi → 0 ≤ z - F r - m*(rho^2 - r^2)) {r : ℝ} (r0 : 0 ≤ r) (h1 : lo ≤ r) (h2 : r ≤ hi) (h3 : r ≤ rho) :
    F r ≤ z := by
  have := h r h1 h2
  have k : 0 ≤ rho^2 - r^2 := by nlinarith
  linarith [mul_nonneg hm k]
end FinsterEdge
#print axioms FinsterEdge.lower_edge
#print axioms FinsterEdge.cone
#print axioms FinsterEdge.side
#print axioms FinsterEdge.pair_limit
