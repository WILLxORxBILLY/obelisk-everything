import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.Lie.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Int.ModEq
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic
/-! # Rounds reach every change. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 458)
1. `never_back`     an act with two alike, 1 + 2 w, done n times is a + b w with b not 0, for every n from 1 on. So it never comes back, and its turns are without end.
2. `alike_stays`    if w and w' compare alike with everything, so do what u makes of w and what u makes of w'. So one start thing that is there twice makes each made thing that comes from it be there twice.
3. `closed`         signed words of made things: what two of them have between them, a b - b a, is 0 if they are silent and two times a made thing if they are other. So their sums are closed: a Lie algebra, with one dimension for each made thing.
4. `three_kinds`    how many words square to -1 in n cells, N = 2^n: with the one rest N (N - 1) / 2, with the other N (N + 1) / 2, and with an i N^2 - 1. -/
namespace EveryChange
/-- (1 + 2 w)^n as a + b w, for w w = -1 -/
def pow : ℕ → ℤ × ℤ | 0 => (1, 0) | n + 1 => ((pow n).1 - 2 * (pow n).2, (pow n).2 + 2 * (pow n).1)
theorem is_pow {R : Type*} [Ring R] (w : R) (ww : w * w = -1) (n : ℕ) : (1 + 2 * w) ^ n = (pow n).1 + (pow n).2 * w := by
  induction n with
  | zero => simp [pow]
  | succ n ih =>
    have c (k : ℤ) : w * (k : R) = k * w := (Int.cast_commute k w).symm.eq
    have t : w * (2 : R) = 2 * w := by rw [two_mul, mul_two]
    rw [pow_succ, ih]; simp only [pow]; push_cast
    rw [add_mul, mul_add, mul_add, mul_one, mul_one, show ((pow n).2 : R) * w * (2 * w) = (pow n).2 * (w * 2) * w by noncomm_ring, t, show ((pow n).2 : R) * (2 * w) * w = (pow n).2 * 2 * (w * w) by noncomm_ring, ww]
    have t2 : ((pow n).2 : R) * 2 = 2 * (pow n).2 := by rw [two_mul, mul_two]
    have t1 : ((pow n).1 : R) * 2 = 2 * (pow n).1 := by rw [two_mul, mul_two]
    rw [t2, ← mul_assoc, t1]; noncomm_ring
theorem mod_five (n : ℕ) : (((pow (n + 1)).1 : ℤ) : ZMod 5) = 2 ^ n ∧ (((pow (n + 1)).2 : ℤ) : ZMod 5) = 2 ^ (n + 1) := by
  induction n with
  | zero => decide
  | succ n ih =>
    obtain ⟨a, b⟩ := ih
    have h : pow (n + 1 + 1) = ((pow (n + 1)).1 - 2 * (pow (n + 1)).2, (pow (n + 1)).2 + 2 * (pow (n + 1)).1) := rfl
    have five : (5 : ZMod 5) = 0 := rfl
    rw [h]; push_cast; rw [a, b]
    constructor
    · linear_combination (-(2 : ZMod 5) ^ n) * five
    · ring
theorem never_back (n : ℕ) : (pow (n + 1)).2 ≠ 0 := fun h => by
  have := (mod_five n).2; rw [h] at this
  have one : (2 : ZMod 5) ^ (n + 1) * 3 ^ (n + 1) = 1 := by rw [← mul_pow, show (2 : ZMod 5) * 3 = 1 from rfl, one_pow]
  rw [← this, Int.cast_zero, zero_mul] at one; exact absurd one (by decide)
theorem alike_stays {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (w w' u : V) (alike : ∀ z, B z w = B z w') (z : V) : B z (u + w) = B z (u + w') ∧ B u w = B u w' := by
  rw [map_add, map_add, alike]; exact ⟨rfl, alike u⟩
theorem closed {R : Type*} [Ring R] (made : Set R) (each : ∀ a ∈ made, ∀ b ∈ made, a * b = b * a ∨ (a * b = -(b * a) ∧ a * b ∈ made)) : ∀ a ∈ Submodule.span ℤ made, ∀ b ∈ Submodule.span ℤ made, a * b - b * a ∈ Submodule.span ℤ made := by
  intro a ha b hb
  induction ha using Submodule.span_induction with
  | mem a ha =>
    induction hb using Submodule.span_induction with
    | mem b hb =>
      rcases each a ha b hb with h | ⟨h, m⟩
      · rw [h, sub_self]; exact Submodule.zero_mem _
      · rw [show a * b - b * a = (2 : ℤ) • (a * b) by rw [two_smul, sub_eq_add_neg, ← h]]; exact Submodule.smul_mem _ _ (Submodule.subset_span m)
    | zero => simp
    | add x y _ _ hx hy => rw [mul_add, add_mul, add_sub_add_comm]; exact Submodule.add_mem _ hx hy
    | smul c x _ hx => rw [mul_smul_comm, smul_mul_assoc, ← smul_sub]; exact Submodule.smul_mem _ _ hx
  | zero => simp
  | add x y _ _ hx hy => rw [add_mul, mul_add, add_sub_add_comm]; exact Submodule.add_mem _ hx hy
  | smul c x _ hx => rw [smul_mul_assoc, mul_smul_comm, ← smul_sub]; exact Submodule.smul_mem _ _ hx
/-- how many words of n cells square to -1. Each cell has one word more with rest 1 than with rest 0, or the other way round: p plus, m minus; one cell more that has three plus and one minus (X, Z, 1 and X Z). -/
def count : ℕ → ℕ × ℕ | 0 => (1, 0) | n + 1 => (3 * (count n).1 + (count n).2, 3 * (count n).2 + (count n).1)
theorem three_kinds (n : ℕ) : 2 * (count n).2 + 2 ^ n = 2 ^ n * 2 ^ n ∧ 2 * (count n).1 = 2 ^ n * 2 ^ n + 2 ^ n ∧ (count n).1 + (count n).2 = 2 ^ n * 2 ^ n := by
  induction n with
  | zero => decide
  | succ n ih =>
    obtain ⟨a, b, c⟩ := ih; simp only [count, pow_succ]; refine ⟨?_, ?_, ?_⟩ <;> nlinarith
end EveryChange
#print axioms EveryChange.is_pow
#print axioms EveryChange.never_back
#print axioms EveryChange.alike_stays
#print axioms EveryChange.closed
#print axioms EveryChange.three_kinds
