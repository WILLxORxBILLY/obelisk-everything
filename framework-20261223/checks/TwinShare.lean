import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic
/-! # Most of a past has no twin there. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 326)
At one depth there are N things and v places for them; x = v / N. About N u of them are held, u = 1 - exp (-x), and about v deeper ones. A held one has its twin there with part u. So the share with a twin there is u u / (u + x).
1. `held_le`        u is at most x, and less than 1.
2. `below_half`     the share is always below one half.
3. `small_x`, `large_x`   it is at most x / 2, and at most 1 / x. So it goes to 0 on both sides. -/
namespace TwinShare
open Real
noncomputable def u (x : ℝ) : ℝ := 1 - exp (-x)
noncomputable def share (x : ℝ) : ℝ := u x * u x / (u x + x)
theorem held_le (x : ℝ) : u x ≤ x ∧ u x < 1 := ⟨by have := add_one_le_exp (-x); unfold u; linarith, by have := exp_pos (-x); unfold u; linarith⟩
theorem held_pos (x : ℝ) (hx : 0 < x) : 0 < u x := by have : exp (-x) < 1 := exp_lt_one_iff.2 (by linarith) |>.trans_le le_rfl; unfold u; linarith
theorem half_u (x : ℝ) (hx : 0 < x) : share x ≤ u x / 2 := by
  have p := held_pos x hx; have q := (held_le x).1
  unfold share; rw [div_le_div_iff₀ (by linarith) (by norm_num)]; nlinarith
theorem below_half (x : ℝ) (hx : 0 < x) : share x < 1 / 2 := by have := half_u x hx; have := (held_le x).2; linarith
theorem small_x (x : ℝ) (hx : 0 < x) : share x ≤ x / 2 := by have := half_u x hx; have := (held_le x).1; linarith
theorem large_x (x : ℝ) (hx : 0 < x) : share x ≤ 1 / x := by
  have p := held_pos x hx; have q := (held_le x).2
  unfold share; rw [div_le_div_iff₀ (by linarith) hx]; nlinarith [mul_pos p hx, mul_lt_mul_of_pos_left q (mul_pos p hx), mul_lt_mul_of_pos_right q hx]
end TwinShare
#print axioms TwinShare.below_half
#print axioms TwinShare.small_x
#print axioms TwinShare.large_x
