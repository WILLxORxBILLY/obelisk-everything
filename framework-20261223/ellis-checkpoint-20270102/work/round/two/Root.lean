import Mathlib
/-! On step 262: a body at speed v has 1 - v² taken from V for each thing and beat. When does a clock that counts acts run as √(1 - v²)? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
u = the part of a thing's way that goes across: u² = 1 - v². An act that turns this part round, at a width L, takes L u from V for each thing. -/
open Real
namespace Root
/-- **1. If each act takes a fixed amount c, the acts go as 1 - v².** -/
theorem fixed_take (rate c v : ℝ) (hc : c ≠ 0) (holds : rate * c = 1 - v ^ 2) : rate = (1 - v ^ 2) / c := by rw [eq_div_iff hc]; exact holds
/-- **2. If each act turns round the whole part across, at a fixed width L, the acts go as the root.** One root is in the number of acts, the other in what each act takes. -/
theorem root (rate L u v : ℝ) (hL : 0 < L) (hu : 0 < u) (across : u ^ 2 = 1 - v ^ 2) (holds : rate * (L * u) = 1 - v ^ 2) : rate = √(1 - v ^ 2) / L := by
  have hs : √(1 - v ^ 2) = u := by rw [← across]; exact sqrt_sq hu.le
  rw [hs, eq_div_iff hL.ne']; rw [← across] at holds
  exact mul_right_cancel₀ hu.ne' (by linear_combination holds)
/-- **3. And only then.** If the acts go as the root with one width L at each speed, then each act takes L √(1 - v²): less, the faster the body goes. -/
theorem only_then (rate take L v : ℝ) (hL : 0 < L) (hv : v ^ 2 < 1) (r : rate = √(1 - v ^ 2) / L) (holds : rate * take = 1 - v ^ 2) : take = L * √(1 - v ^ 2) := by
  have hp : 0 < √(1 - v ^ 2) := sqrt_pos.mpr (by linarith)
  have hq : √(1 - v ^ 2) * √(1 - v ^ 2) = 1 - v ^ 2 := mul_self_sqrt (by linarith)
  rw [r, div_mul_eq_mul_div, div_eq_iff hL.ne'] at holds
  exact mul_left_cancel₀ hp.ne' (by linear_combination holds - L * hq)
end Root
#print axioms Root.fixed_take
#print axioms Root.root
#print axioms Root.only_then
