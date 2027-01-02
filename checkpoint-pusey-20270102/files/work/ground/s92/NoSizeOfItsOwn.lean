import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Tactic
/-! # Which weight has no size of its own? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 162)
Let T m be how many things there are of m start items. Let them grow, in the long run, g times for each further start item: the m-th root of T m goes to g. Give each start item the weight w, and a
thing the product (steps 130 and 136). So the things of m start items weigh T m · w^m together.
1. `each_item`: the m-th root of that goes to g w.
2. `dies_out`: if g w < 1, the weight falls at least like a power c^m with c < 1. `swells`: if g w > 1, it grows at least like c^m with c > 1. Then there is a number of start items, 1 / |log c|,
   over which it changes by a fixed part: a size of its own.
3. `only_one`: g w = 1 for one weight only, w = 1/g: the edge. -/
open Filter Topology
namespace NoSizeOfItsOwn
variable {T : ℕ → ℝ} {g w : ℝ}
theorem each_item (T0 : ∀ m, 0 ≤ T m) (w0 : 0 < w) (h : Tendsto (fun m : ℕ => T m ^ (1 / (m : ℝ))) atTop (𝓝 g)) : Tendsto (fun m : ℕ => (T m * w ^ m) ^ (1 / (m : ℝ))) atTop (𝓝 (g * w)) := by
  refine (h.mul_const w).congr' ?_
  filter_upwards [eventually_gt_atTop 0] with m hm
  have m0 : (m : ℝ) ≠ 0 := Nat.cast_ne_zero.2 hm.ne'
  rw [Real.mul_rpow (T0 m) (pow_nonneg w0.le m), ← Real.rpow_natCast w m, ← Real.rpow_mul w0.le, mul_one_div_cancel m0, Real.rpow_one]
theorem back {a c : ℝ} {m : ℕ} (hm : 0 < m) (a0 : 0 ≤ a) : (a ^ (1 / (m : ℝ))) ^ m = a := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul a0, one_div_mul_cancel (Nat.cast_ne_zero.2 hm.ne'), Real.rpow_one]
/-- below the edge the large ones die out -/
theorem dies_out (T0 : ∀ m, 0 ≤ T m) (w0 : 0 < w) (h : Tendsto (fun m : ℕ => T m ^ (1 / (m : ℝ))) atTop (𝓝 g)) (lt : g * w < 1) : ∃ c < 1, ∀ᶠ m : ℕ in atTop, T m * w ^ m ≤ c ^ m := by
  refine ⟨(g * w + 1) / 2, by linarith, ?_⟩
  filter_upwards [(each_item T0 w0 h).eventually (gt_mem_nhds (show g * w < (g * w + 1) / 2 by linarith)), eventually_gt_atTop 0] with m hm m0
  have a0 : 0 ≤ T m * w ^ m := mul_nonneg (T0 m) (pow_nonneg w0.le m)
  rw [← back (c := 0) m0 a0]; exact pow_le_pow_left₀ (Real.rpow_nonneg a0 _) hm.le m
/-- beyond it they swell -/
theorem swells (T0 : ∀ m, 0 ≤ T m) (w0 : 0 < w) (h : Tendsto (fun m : ℕ => T m ^ (1 / (m : ℝ))) atTop (𝓝 g)) (gt : 1 < g * w) : ∃ c > 1, ∀ᶠ m : ℕ in atTop, c ^ m ≤ T m * w ^ m := by
  refine ⟨(g * w + 1) / 2, by linarith, ?_⟩
  filter_upwards [(each_item T0 w0 h).eventually (lt_mem_nhds (show (g * w + 1) / 2 < g * w by linarith)), eventually_gt_atTop 0] with m hm m0
  have a0 : 0 ≤ T m * w ^ m := mul_nonneg (T0 m) (pow_nonneg w0.le m)
  rw [← back (c := 0) m0 a0]; exact pow_le_pow_left₀ (by linarith) hm.le m
theorem only_one (g0 : 0 < g) : g * w = 1 ↔ w = 1 / g := by rw [eq_div_iff g0.ne', mul_comm]
end NoSizeOfItsOwn
#print axioms NoSizeOfItsOwn.each_item
#print axioms NoSizeOfItsOwn.dies_out
#print axioms NoSizeOfItsOwn.swells
