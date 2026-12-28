import TurnLift
/-! # Size 24: the count is free by one number, and collision entropy fixes it -/
namespace GhostParity

/-- the unchanged count of size 8 and the new one of size 24 -/
def c8 (x y : ℝ) : ℝ := x ^ 8 + 14 * x ^ 4 * y ^ 4 + y ^ 8
def c24 (x y : ℝ) : ℝ := x ^ 4 * y ^ 4 * (x ^ 4 - y ^ 4) ^ 4
/-- the count of a space of size 24 with `a` words of weight 4 -/
def count24 (a x y : ℝ) : ℝ := c8 x y ^ 3 + (a - 42) * c24 x y

/-- Read as a polynomial: `a` words of weight 4, then `759 - 4a`, then `2576 + 6a`. -/
theorem count24_words (a y : ℝ) : count24 a 1 y =
    1 + a * y ^ 4 + (759 - 4 * a) * y ^ 8 + (2576 + 6 * a) * y ^ 12 + (759 - 4 * a) * y ^ 16 + a * y ^ 20 + y ^ 24 := by
  unfold count24 c8 c24; ring

/-- The other turn leaves every one of them unchanged: `4096 = (√2)²⁴`. -/
theorem count24_other (a x y : ℝ) : count24 a (x + y) (x - y) = 4096 * count24 a x y := by
  unfold count24 c8 c24; ring

/-- **More short words, larger count, at every noise.** -/
theorem count24_strict {a b x y : ℝ} (hab : a < b) (hy : 0 < y) (hxy : y < x) : count24 a x y < count24 b x y := by
  have hx : 0 < x := hy.trans hxy
  have h4 : y ^ 4 < x ^ 4 := pow_lt_pow_left₀ hxy hy.le (by norm_num)
  have hq : 0 < c24 x y := by unfold c24; have := sub_pos.2 h4; positivity
  unfold count24; nlinarith [mul_pos (sub_pos.2 hab) hq]

/-- Two outputs of a channel that flips each bit with chance `p` differ in a bit with chance `r = 2p(1-p)`.
For `0 < p < 1/2`, `0 < r < 1 - r`. -/
theorem noise_range {p : ℝ} (h0 : 0 < p) (h1 : p < 1 / 2) : 0 < 2 * p * (1 - p) ∧ 2 * p * (1 - p) < 1 - 2 * p * (1 - p) := by
  constructor
  · have : 0 < 1 - p := by linarith
    positivity
  · nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 h1)]

/-- **Collision entropy fixes the free number.** The chance that two noisy outputs agree is the count at `(1-r, r)`, over
`4096`. At every noise it is smallest for the space with no short word, strictly. -/
theorem collision_picks_no_short_word {a p : ℝ} (ha : 0 < a) (h0 : 0 < p) (h1 : p < 1 / 2) :
    count24 0 (1 - 2 * p * (1 - p)) (2 * p * (1 - p)) / 4096 < count24 a (1 - 2 * p * (1 - p)) (2 * p * (1 - p)) / 4096 := by
  obtain ⟨h2, h3⟩ := noise_range h0 h1
  exact div_lt_div_of_pos_right (count24_strict ha h2 h3) (by norm_num)

/-- **The turn keeps the rule exactly for words of weight 2 mod 4.** `x` has weight 0 mod 4 and meets `a` in `k` places,
`k` odd. The turned word has weight `wt x + wt a - 2k`. -/
theorem turn_keeps_rule : ∀ w k : ZMod 4, (k = 1 ∨ k = 3) → (0 + w - 2 * k = 0 ↔ w = 2) := by decide
end GhostParity
#print axioms GhostParity.count24_words
#print axioms GhostParity.count24_other
#print axioms GhostParity.collision_picks_no_short_word
#print axioms GhostParity.turn_keeps_rule
