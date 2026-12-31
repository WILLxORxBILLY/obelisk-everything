import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic
/-! # A closed row of ways is a body that goes. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 270)
Beads in a ring, each linked to the next by a way. A bead at q between neighbours at p and r goes to p + r - q. Every second bead does so at a beat, then the others.
1. `act_swaps`: then the two links at the bead change over. That is the turn of step 170 on a row whose seats hold ways. 2. `only_the_wave`: X a b is the place of bead a + b at beat b - a. By the law of the wave (step 170, `wave`) X a b is a part that hangs on a only and one that hangs on b only. `carried`: so each way goes along the string and is never changed.
3. `goes_on`: let the string be closed after 2 m links. After 2 m beats it is the same again, moved on by P, and after n times that by n P. `sum_of_ways`: P is the sum of the ways, those of the one half of the links less those of the other. 4. `no_faster`: P is at most 2 m, if a link is at most 1 long.
5. `clock`: N links, sum of ways P, M² = N² - P², v = P / N. Then N = M / √(1 - v²). N is the time after which the string is the same again. 6. `all_acts`: N (1 - v²), what the acts of a whole body take in a beat (step 262), is M √(1 - v²). -/
open Finset
namespace Strings
section
variable {V : Type*} [AddCommGroup V]
theorem act_swaps (p q r : V) : (p + r - q) - p = r - q ∧ r - (p + r - q) = q - p := ⟨by abel, by abel⟩
variable (X : ℤ → ℤ → V) (wave : ∀ a b, X (a - 1) (b + 1) + X a b = X (a - 1) b + X a (b + 1))
include wave
theorem one_link (a b : ℤ) : X (a + 1) b - X a b = X (a + 1) 0 - X a 0 := by
  have step (b : ℤ) : X (a + 1) (b + 1) - X a (b + 1) = X (a + 1) b - X a b := by
    have h := wave (a + 1) b
    rw [add_sub_cancel_right] at h
    rw [sub_eq_sub_iff_add_eq_add, add_comm, ← h]; abel
  induction b using Int.induction_on with
  | hz => rfl
  | hp b h => rw [step, h]
  | hn b h => rw [← h, ← step (-(b : ℤ) - 1), sub_add_cancel]
theorem only_the_wave (a b : ℤ) : X a b = X a 0 + X 0 b - X 0 0 := by
  induction a using Int.induction_on with
  | hz => abel
  | hp a h => have := one_link X wave a b; rw [sub_eq_iff_eq_add] at this; rw [this, h]; abel
  | hn a h => have := one_link X wave (-(a : ℤ) - 1) b; rw [sub_add_cancel, sub_eq_iff_eq_add] at this; rw [← sub_eq_iff_eq_add'] at this; rw [← this, h]; abel
/-- a way goes along the string and stays what it is: the link from (a, b) to (a, b + 1) is the same for every a -/
theorem carried (a c b : ℤ) : X a (b + 1) - X a b = X c (b + 1) - X c b := by
  rw [only_the_wave X wave a (b + 1), only_the_wave X wave a b, only_the_wave X wave c (b + 1), only_the_wave X wave c b]; abel
/-- the ring is closed after 2 m links, m of each half -/
theorem goes_on (m : ℤ) (closed : ∀ a b, X (a + m) (b + m) = X a b) : ∃ K, (∀ b, X 0 (b + m) - X 0 b = K) ∧ (∀ a, X (a + m) 0 - X a 0 = -K) ∧ ∀ (n : ℕ) (a b : ℤ), X (a - n * m) (b + n * m) = X a b + n • (K + K) := by
  have h (a b : ℤ) : X (a + m) 0 - X a 0 = -(X 0 (b + m) - X 0 b) := by
    have c := closed a b
    rw [only_the_wave X wave (a + m) (b + m), only_the_wave X wave a b] at c
    rw [eq_neg_iff_add_eq_zero]
    have : X (a + m) 0 - X a 0 + (X 0 (b + m) - X 0 b) = (X (a + m) 0 + X 0 (b + m) - X 0 0) - (X a 0 + X 0 b - X 0 0) := by abel
    rw [this, c, sub_self]
  refine ⟨X 0 (0 + m) - X 0 0, fun b => ?_, fun a => h a 0, ?_⟩
  · rw [← neg_inj, ← h 0 b, ← h 0 0]
  have one (a b : ℤ) : X (a - m) (b + m) = X a b + (X 0 (0 + m) - X 0 0 + (X 0 (0 + m) - X 0 0)) := by
    have ha := h (a - m) 0
    have hb : X 0 (b + m) - X 0 b = X 0 (0 + m) - X 0 0 := by rw [← neg_inj, ← h 0 b, ← h 0 0]
    rw [sub_add_cancel] at ha
    rw [only_the_wave X wave (a - m) (b + m), only_the_wave X wave a b, sub_eq_iff_eq_add.1 hb]
    rw [sub_eq_iff_eq_add] at ha
    rw [ha]; abel
  intro n
  induction n with
  | zero => intro a b; simp
  | succ n k =>
    intro a b
    have := one (a - n * m) (b + n * m)
    rw [k] at this
    rw [show a - ((n + 1 : ℕ) : ℤ) * m = a - n * m - m by push_cast; ring, show b + ((n + 1 : ℕ) : ℤ) * m = b + n * m + m by push_cast; ring, this, succ_nsmul]; abel
omit wave in
/-- the sum of the ways: the links of the one half, less those of the other -/
theorem sum_of_ways (m : ℕ) (K : V) (h1 : ∀ b, X 0 (b + m) - X 0 b = K) (h2 : ∀ a, X (a + m) 0 - X a 0 = -K) :
    ∑ j ∈ range m, (X 0 ((j : ℤ) + 1) - X 0 j) - ∑ j ∈ range m, (X ((j : ℤ) + 1) 0 - X j 0) = K + K := by
  have e1 := sum_range_sub (fun j : ℕ => X 0 (j : ℤ)) m
  have e2 := sum_range_sub (fun j : ℕ => X (j : ℤ) 0) m
  push_cast at e1 e2
  have k1 := h1 0; have k2 := h2 0
  rw [zero_add] at k1 k2
  rw [e1, e2, k1, k2]; abel
end
theorem no_faster {V : Type*} [NormedAddCommGroup V] (X : ℤ → ℤ → V) (m : ℕ) (K : V) (short : ∀ b, ‖X 0 (b + 1) - X 0 b‖ ≤ 1) (h1 : ∀ b, X 0 (b + m) - X 0 b = K) : ‖K + K‖ ≤ 2 * m := by
  have e1 := sum_range_sub (fun j : ℕ => X 0 (j : ℤ)) m
  push_cast at e1
  have k1 := h1 0; rw [zero_add] at k1
  have : ‖K‖ ≤ m := by
    rw [← k1, ← e1]
    refine (norm_sum_le _ _).trans ?_
    calc _ ≤ ∑ _j ∈ range m, (1 : ℝ) := sum_le_sum fun j _ => short j
      _ = m := by simp
  linarith [norm_add_le K K]
theorem clock (N P : ℝ) (P0 : 0 ≤ P) (less : P < N) : N = √(N ^ 2 - P ^ 2) / √(1 - (P / N) ^ 2) := by
  have N0 : 0 < N := lt_of_le_of_lt P0 less
  have p : 0 < N ^ 2 - P ^ 2 := by nlinarith
  have e : 1 - (P / N) ^ 2 = (N ^ 2 - P ^ 2) / N ^ 2 := by field_simp
  rw [e, Real.sqrt_div p.le, Real.sqrt_sq N0.le, div_div_eq_mul_div, mul_comm, mul_div_assoc, div_self (Real.sqrt_pos.2 p).ne', mul_one]
theorem all_acts (N P : ℝ) (P0 : 0 ≤ P) (less : P < N) : N * (1 - (P / N) ^ 2) = √(N ^ 2 - P ^ 2) * √(1 - (P / N) ^ 2) := by
  have N0 : 0 < N := lt_of_le_of_lt P0 less
  have p : 0 < N ^ 2 - P ^ 2 := by nlinarith
  have e : 1 - (P / N) ^ 2 = (N ^ 2 - P ^ 2) / N ^ 2 := by field_simp
  have q := Real.mul_self_sqrt p.le
  rw [e, Real.sqrt_div p.le, Real.sqrt_sq N0.le, ← mul_div_assoc (√(N ^ 2 - P ^ 2)), q]; field_simp; ring
end Strings
#print axioms Strings.act_swaps
#print axioms Strings.only_the_wave
#print axioms Strings.carried
#print axioms Strings.goes_on
#print axioms Strings.sum_of_ways
#print axioms Strings.no_faster
#print axioms Strings.clock
#print axioms Strings.all_acts
