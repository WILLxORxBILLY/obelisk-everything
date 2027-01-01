/-
  Theorem 5 of RESULTS.md, last sentence: with three meanings the shares need not converge. Agent-written. Lean 4.15.0 with Mathlib v4.15.0.
-/
import Obelisk.Main

set_option linter.unusedSectionVars false
open Finset Filter Topology

namespace Obelisk

/-- the plane over the field with two elements, with its one nondegenerate comparison -/
def plane : Comparison (ZMod 2 × ZMod 2) where
  form a b := a.1 * b.2 + a.2 * b.1
  add_left := by decide
  symm := by decide
  self := by decide
  two := by decide

/-- six things of one meaning, and one of each of the other two -/
def six : ZMod 2 × ZMod 2 → ℕ := fun v => if v = (1, 0) then 6 else 1

abbrev three : Finset (ZMod 2 × ZMod 2) := univ.erase 0

theorem three_step (t : ℕ) :
    count plane three six (t + 1) (1, 0) = 6 + 2 * (count plane three six t (0, 1) * count plane three six t (1, 1)) ∧
    count plane three six (t + 1) (0, 1) = 1 + 2 * (count plane three six t (1, 0) * count plane three six t (1, 1)) ∧
    count plane three six (t + 1) (1, 1) = 1 + 2 * (count plane three six t (1, 0) * count plane three six t (0, 1)) := by
  have f1 : three.filter (fun u => plane.other u (1, 0)) = {(0, 1), (1, 1)} := by decide
  have f2 : three.filter (fun u => plane.other u (0, 1)) = {(1, 0), (1, 1)} := by decide
  have f3 : three.filter (fun u => plane.other u (1, 1)) = {(1, 0), (0, 1)} := by decide
  have n1 : ((0, 1) : ZMod 2 × ZMod 2) ≠ (1, 1) := by decide
  have n2 : ((1, 0) : ZMod 2 × ZMod 2) ≠ (1, 1) := by decide
  have n3 : ((1, 0) : ZMod 2 × ZMod 2) ≠ (0, 1) := by decide
  have a1 : ((0, 1) : ZMod 2 × ZMod 2) + (1, 0) = (1, 1) := by decide
  have a2 : ((1, 1) : ZMod 2 × ZMod 2) + (1, 0) = (0, 1) := by decide
  have a3 : ((1, 0) : ZMod 2 × ZMod 2) + (0, 1) = (1, 1) := by decide
  have a4 : ((1, 1) : ZMod 2 × ZMod 2) + (0, 1) = (1, 0) := by decide
  have a5 : ((1, 0) : ZMod 2 × ZMod 2) + (1, 1) = (0, 1) := by decide
  have a6 : ((0, 1) : ZMod 2 × ZMod 2) + (1, 1) = (1, 0) := by decide
  have s1 : six (1, 0) = 6 := by decide
  have s2 : six (0, 1) = 1 := by decide
  have s3 : six (1, 1) = 1 := by decide
  refine ⟨?_, ?_, ?_⟩
  · show six _ + _ = _
    rw [f1, sum_pair n1, a1, a2, s1]; ring
  · show six _ + _ = _
    rw [f2, sum_pair n2, a3, a4, s2]; ring
  · show six _ + _ = _
    rw [f3, sum_pair n3, a5, a6, s3]; ring

/-- at even rounds the first meaning is ahead by half, at the round after that it is behind -/
theorem ahead (k : ℕ) : count plane three six (2 * k + 2) (0, 1) = count plane three six (2 * k + 2) (1, 1) ∧ 4 ≤ count plane three six (2 * k + 2) (0, 1) ∧
    3 * count plane three six (2 * k + 2) (0, 1) + 2 ≤ 2 * count plane three six (2 * k + 2) (1, 0) := by
  have two : ∀ t, count plane three six t (0, 1) = count plane three six t (1, 1) → ∃ y z, count plane three six t (0, 1) = y ∧ count plane three six t (1, 1) = y ∧
      count plane three six t (1, 0) = z ∧ count plane three six (t + 2) (0, 1) = 1 + 2 * ((6 + 2 * (y * y)) * (1 + 2 * (z * y))) ∧
      count plane three six (t + 2) (1, 1) = 1 + 2 * ((6 + 2 * (y * y)) * (1 + 2 * (z * y))) ∧
      count plane three six (t + 2) (1, 0) = 6 + 2 * ((1 + 2 * (z * y)) * (1 + 2 * (z * y))) := by
    intro t e
    obtain ⟨p1, p2, p3⟩ := three_step t
    obtain ⟨q1, q2, q3⟩ := three_step (t + 1)
    refine ⟨_, _, rfl, e.symm, rfl, ?_, ?_, ?_⟩
    · rw [q2, p1, p3, ← e]
    · rw [q3, p1, p2, ← e]
    · rw [q1, p2, p3, ← e]
  induction k with
  | zero =>
    obtain ⟨y, z, e1, _, e3, e4, e5, e6⟩ := two 0 (by decide)
    have hy : y = 1 := by rw [← e1]; decide
    have hz : z = 6 := by rw [← e3]; decide
    subst hy; subst hz
    norm_num at e4 e5 e6 ⊢
    rw [e4, e5, e6]; norm_num
  | succ k ih =>
    obtain ⟨i1, i2, i3⟩ := ih
    obtain ⟨y, z, e1, _, e3, e4, e5, e6⟩ := two (2 * k + 2) i1
    rw [show 2 * (k + 1) + 2 = 2 * k + 2 + 2 by ring, e4, e5, e6]
    rw [e1] at i2 i3
    rw [e3] at i3
    have key : 3 * (6 + 2 * (y * y)) ≤ 2 * (1 + 2 * (z * y)) := by nlinarith
    refine ⟨rfl, by nlinarith [Nat.zero_le (y * y), Nat.zero_le (z * y), Nat.zero_le ((y * y) * (z * y))], ?_⟩
    nlinarith [Nat.mul_le_mul_right (1 + 2 * (z * y)) key]

theorem quarter {y z : ℝ} (hy : 4 ≤ y) (h : 3 * y + 2 ≤ 2 * z) :
    (6 + 2 * (y * y)) / (6 + 2 * (y * y) + (1 + 2 * (z * y)) + (1 + 2 * (z * y))) ≤ 1 / 4 := by
  have h0 : 0 ≤ z := by linarith
  have k : 2 * y * (3 * y + 2) ≤ 2 * y * (2 * z) := mul_le_mul_of_nonneg_left h (by linarith)
  rw [div_le_div_iff₀ (by positivity) (by norm_num)]
  nlinarith

/-- **Theorem 5, the limit of its scope.** With three meanings, from six things of one meaning and one of each other, the share of the first meaning has no limit. -/
theorem three_meanings_swing : ¬ ∃ l : ℝ, Tendsto (fun t => (count plane three six t (1, 0) : ℝ) / ∑ w ∈ three, (count plane three six t w : ℝ)) atTop (𝓝 l) := by
  rintro ⟨l, hl⟩
  have sum : ∀ t, ∑ w ∈ three, (count plane three six t w : ℝ) = count plane three six t (1, 0) + count plane three six t (0, 1) + count plane three six t (1, 1) := by
    intro t
    have e : three = {(1, 0), (0, 1), (1, 1)} := by decide
    rw [e, sum_insert (by decide), sum_pair (by decide)]; ring
  have even : Tendsto (fun k : ℕ => 2 * k + 2) atTop atTop := tendsto_atTop_mono (fun k => show k ≤ 2 * k + 2 by omega) tendsto_id
  have odd : Tendsto (fun k : ℕ => 2 * k + 3) atTop atTop := tendsto_atTop_mono (fun k => show k ≤ 2 * k + 3 by omega) tendsto_id
  have lo : 3 / 7 ≤ l := by
    refine ge_of_tendsto' (hl.comp even) (fun k => ?_)
    obtain ⟨h1, h2, h3⟩ := ahead k
    have h3' : 3 * (count plane three six (2 * k + 2) (0, 1) : ℝ) + 2 ≤ 2 * count plane three six (2 * k + 2) (1, 0) := by exact_mod_cast h3
    have h2' : (4 : ℝ) ≤ count plane three six (2 * k + 2) (0, 1) := by exact_mod_cast h2
    have h1' : (count plane three six (2 * k + 2) (0, 1) : ℝ) = count plane three six (2 * k + 2) (1, 1) := by exact_mod_cast h1
    show 3 / 7 ≤ _
    simp only [Function.comp, sum]
    rw [le_div_iff₀ (by linarith)]
    linarith
  have hi : l ≤ 1 / 4 := by
    refine le_of_tendsto' (hl.comp odd) (fun k => ?_)
    obtain ⟨h1, h2, h3⟩ := ahead k
    obtain ⟨p1, p2, p3⟩ := three_step (2 * k + 2)
    have h3' : 3 * (count plane three six (2 * k + 2) (0, 1) : ℝ) + 2 ≤ 2 * count plane three six (2 * k + 2) (1, 0) := by exact_mod_cast h3
    have h2' : (4 : ℝ) ≤ count plane three six (2 * k + 2) (0, 1) := by exact_mod_cast h2
    have e := quarter h2' h3'
    show (count plane three six (2 * k + 2 + 1) (1, 0) : ℝ) / ∑ w ∈ three, (count plane three six (2 * k + 2 + 1) w : ℝ) ≤ 1 / 4
    rw [sum, p1, p2, p3, ← h1]
    push_cast
    exact e
  norm_num at lo hi
  linarith

end Obelisk

#print axioms Obelisk.three_meanings_swing
