import Mathlib
/-! # Why does a pull change lengths and clocks by the same amount? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
Each edge e has a length l e. The cells round an edge leave a gap (0 where space is flat). F = by how much a clock goes slow. -/
open Finset
namespace Ratio
/-! ## The store of an edge: its length times its gap -/
/-- **1. A cut changes nothing.** Let an edge of length x with a certain gap hold the store w x. To put a new place on it cuts it into two edges with the same gap, and nothing real has changed: w (x + y) = w x + w y. Then the store goes with the length, for all ratios of whole numbers. -/
theorem cut_many (w : ℝ → ℝ) (cut : ∀ x y, 0 < x → 0 < y → w (x + y) = w x + w y) (x : ℝ) (hx : 0 < x) (n : ℕ) : w ((n + 1 : ℕ) * x) = (n + 1 : ℕ) * w x := by
  induction n with
  | zero => simp
  | succ n ih => rw [show ((n + 1 + 1 : ℕ) : ℝ) * x = (n + 1 : ℕ) * x + x by push_cast; ring, cut _ _ (by positivity) hx, ih]; push_cast; ring
theorem cut_ratio (w : ℝ → ℝ) (cut : ∀ x y, 0 < x → 0 < y → w (x + y) = w x + w y) (x : ℝ) (hx : 0 < x) (m n : ℕ) :
    w (((m + 1 : ℕ) : ℝ) / (n + 1 : ℕ) * x) = ((m + 1 : ℕ) : ℝ) / (n + 1 : ℕ) * w x := by
  have p : (0 : ℝ) < (n + 1 : ℕ) := by positivity
  have a := cut_many w cut (x / (n + 1 : ℕ)) (by positivity) n
  have b := cut_many w cut (x / (n + 1 : ℕ)) (by positivity) m
  rw [mul_div_cancel₀ x p.ne'] at a
  rw [show ((m + 1 : ℕ) : ℝ) / (n + 1 : ℕ) * x = (m + 1 : ℕ) * (x / (n + 1 : ℕ)) by field_simp, b, a]; field_simp; ring
/-! ## The ratio, on any net of cells -/
variable {E : Type*} [Fintype E]
/-- A = how the gaps answer to small changes of the lengths. pair u v = the sum of u e (A v) e. -/
def pair (A : E → E → ℝ) (u v : E → ℝ) : ℝ := ∑ e, ∑ f, u e * A e f * v f
theorem pair_symm (A : E → E → ℝ) (s : ∀ e f, A e f = A f e) (u v : E → ℝ) : pair A u v = pair A v u := by
  unfold pair; rw [sum_comm]; apply sum_congr rfl; intro f _; apply sum_congr rfl; intro e _; rw [s e f]; ring
theorem pair_add (A : E → E → ℝ) (u v w : E → ℝ) : pair A u (v + w) = pair A u v + pair A u w := by
  unfold pair; simp only [Pi.add_apply, mul_add, sum_add_distrib]
theorem pair_sub (A : E → E → ℝ) (u v w : E → ℝ) : pair A u (v - w) = pair A u v - pair A u w := by
  unfold pair; simp only [Pi.sub_apply, mul_sub, sum_sub_distrib]
theorem add_pair (A : E → E → ℝ) (u v w : E → ℝ) : pair A (u + v) w = pair A u w + pair A v w := by
  unfold pair; simp only [Pi.add_apply, add_mul, sum_add_distrib]
theorem sub_pair (A : E → E → ℝ) (u v w : E → ℝ) : pair A (u - v) w = pair A u w - pair A v w := by
  unfold pair; simp only [Pi.sub_apply, sub_mul, sum_sub_distrib]
/-- The store of the lengths, up to second order, with the clocks in it. d = the changes of the lengths. s = by how much each edge would grow if it were stretched by the fraction by which the pace of its own store goes slow: s e = g (F e) (l e). -/
noncomputable def store (k : ℝ) (A : E → E → ℝ) (s d : E → ℝ) : ℝ := -k * (pair A d d / 2 - pair A s d)
/-- **2. The lengths follow the clocks.** At rest (a small change one way costs the same as the opposite change) d and s have the same gaps. So d is s, but for what nobody can see. -/
theorem lengths_follow (k : ℝ) (hk : k ≠ 0) (A : E → E → ℝ) (sym : ∀ e f, A e f = A f e) (s d : E → ℝ) :
    (∀ x, store k A s (d + x) = store k A s (d - x)) ↔ ∀ x, pair A x (d - s) = 0 := by
  have key : ∀ x, store k A s (d + x) - store k A s (d - x) = -2 * k * pair A x (d - s) := by
    intro x; unfold store
    simp only [pair_add, pair_sub, add_pair, sub_pair]
    rw [pair_symm A sym d x, pair_symm A sym s x]; ring
  constructor
  · intro h x; have := key x; rw [h x, sub_self] at this
    have : k * pair A x (d - s) = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left hk
  · intro h x; have := key x; rw [h x] at this; linarith
/-- **3. What is left for F.** With d = s the store is (k / 2) times the pair of s with itself: only F is left in it, and only one strength. -/
theorem what_is_left (k : ℝ) (A : E → E → ℝ) (s : E → ℝ) : store k A s s = k / 2 * pair A s s := by unfold store; ring
/-! ## The same in the letters of `Stretch.lean`: a wave of lengths across the third direction -/
/-- `total` of `Stretch.lean` (there: `total_is`), with x = h 0 0, y = h 1 1, q = h 0 1 -/
def total (a c M w F x y q : ℝ) : ℝ := a * w ^ 2 * (q ^ 2 - x * y) - c * F * w ^ 2 * (x + y) + M * (1 - F)
/-- To count the store of the lengths at the pace of the clocks is to take c = -2 a: then F and the lengths stand in one square, as h - 2 F. (2 F, since h is the change of the squared length.) -/
theorem one_square (a M w F x y q : ℝ) : total a (-2 * a) M w F x y q = a * w ^ 2 * (q ^ 2 - (x - 2 * F) * (y - 2 * F)) + 4 * a * w ^ 2 * F ^ 2 + M * (1 - F) := by unfold total; ring
/-- **4. The ratio is the pace of the store.** Let the store of the lengths go slow by g F where clocks go slow by F: c = -2 a g. F may even have a store of its own, o w² F². Then lengths stretch by g F. So g = 1, one pace for all, gives the ratio 1, and no other g does. -/
theorem ratio (a M w g o F x y q : ℝ) (ha : a ≠ 0) (hw : w ≠ 0)
    (rest : ∀ F' x' y' q', total a (-2 * a * g) M w (F + F') (x + x') (y + y') (q + q') + o * w ^ 2 * (F + F') ^ 2 = total a (-2 * a * g) M w (F - F') (x - x') (y - y') (q - q') + o * w ^ 2 * (F - F') ^ 2) :
    x / 2 = g * F ∧ y / 2 = g * F ∧ q = 0 ∧ (8 * a * g ^ 2 + 2 * o) * (w ^ 2 * F) = M := by
  have r1 := rest 1 0 0 0; have r2 := rest 0 1 0 0; have r3 := rest 0 0 1 0; have r4 := rest 0 0 0 1
  unfold total at r1 r2 r3 r4
  have n : a * w ^ 2 ≠ 0 := mul_ne_zero ha (pow_ne_zero 2 hw)
  have e2 : y = 2 * g * F := by apply mul_left_cancel₀ n; linarith
  have e1 : x = 2 * g * F := by apply mul_left_cancel₀ n; linarith
  have e3 : q = 0 := by apply mul_left_cancel₀ n; linarith
  refine ⟨by rw [e1]; ring, by rw [e2]; ring, e3, ?_⟩
  rw [e1, e2] at r1; linarith
end Ratio
#print axioms Ratio.cut_ratio
#print axioms Ratio.lengths_follow
#print axioms Ratio.what_is_left
#print axioms Ratio.one_square
#print axioms Ratio.ratio
