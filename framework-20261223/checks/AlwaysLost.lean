import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Tactic
/-! # A wave in a crowd of whole things always gets lower. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 250)
W: the ways to go, any finite set. What is at a place is a set s of ways, at most one thing on each. An act F changes what is at a place. It keeps how many things there are and the sum of their ways, and it sends no two states to one. The crowd is even: how likely a state is hangs only on how many things are in it, by w.
q v: the push of a way (for a wave that goes along the direction u: the square of v along u, less 1/n). The push of a state is the sum. A wave is not lowered only if the act turns the push over at every place (step 226, damping: 1/rate - 1/2, and 2 is the rate at which it is turned over).
1. `lone_stays`: a thing that is alone at a place can only go on as it is. 2. `not_turned_over`: so its push is not turned over, and in the mean the push after the act is less than turned over, by 2 w(1) q(c)² at least, for each way c.
3. `rate_below_two`. 4. `has_push`: along a link itself a lone thing has a push, 1 - 1/n, in two directions or more. So along each link a wave gets lower, whatever the act is and whatever the ways are.
5. `in_general`, `lone_keeps_its_way`: the same for blocks of places and for things that remember. -/
open Finset
namespace AlwaysLost
variable {V : Type*} [AddCommGroup V]
theorem lone_stays (F : Finset V → Finset V) (number : ∀ s, (F s).card = s.card) (whole : ∀ s, ∑ v ∈ F s, v = ∑ v ∈ s, v) (c : V) : F {c} = {c} := by
  obtain ⟨d, h⟩ := card_eq_one.1 ((number {c}).trans (card_singleton c))
  have := whole {c}
  rw [h, sum_singleton, sum_singleton] at this
  rw [h, this]
def push (q : V → ℝ) (s : Finset V) : ℝ := ∑ v ∈ s, q v
theorem not_turned_over (W : Finset V) (F : Finset V → Finset V) (into : ∀ s ∈ W.powerset, F s ∈ W.powerset) (one : Set.InjOn F W.powerset) (onto : Set.SurjOn F W.powerset W.powerset)
    (number : ∀ s, (F s).card = s.card) (whole : ∀ s, ∑ v ∈ F s, v = ∑ v ∈ s, v) (w : ℕ → ℝ) (w0 : ∀ k, 0 ≤ w k) (q : V → ℝ) {c : V} (hc : c ∈ W) :
    -(∑ s ∈ W.powerset, w s.card * push q s ^ 2) + 2 * w 1 * q c ^ 2 ≤ ∑ s ∈ W.powerset, w s.card * (push q s * push q (F s)) := by
  have same : ∑ s ∈ W.powerset, w s.card * push q (F s) ^ 2 = ∑ s ∈ W.powerset, w s.card * push q s ^ 2 :=
    sum_nbij F into one onto fun s _ => by rw [number]
  have lone : w 1 * (2 * q c) ^ 2 ≤ ∑ s ∈ W.powerset, w s.card * (push q s + push q (F s)) ^ 2 := by
    have := single_le_sum (f := fun s => w s.card * (push q s + push q (F s)) ^ 2) (fun s _ => mul_nonneg (w0 _) (sq_nonneg _)) (mem_powerset.2 (singleton_subset_iff.2 hc))
    simp only [lone_stays F number whole, card_singleton, push, sum_singleton] at this
    rwa [two_mul]
  have e : ∑ s ∈ W.powerset, w s.card * (push q s + push q (F s)) ^ 2 = ∑ s ∈ W.powerset, w s.card * push q s ^ 2 + ∑ s ∈ W.powerset, w s.card * push q (F s) ^ 2 + 2 * ∑ s ∈ W.powerset, w s.card * (push q s * push q (F s)) := by
    rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib]; exact sum_congr rfl fun s _ => by ring
  rw [e, same] at lone
  linarith
/-- **In general.** S: any finite set of states, of a place, of a block of many places, with whatever the things remember. p: how likely each is. F sends no two states to one and keeps how likely a state is. If some state that occurs has a push and keeps it, the push is not turned over in the mean. -/
theorem in_general {S : Type*} [Fintype S] (F : S ≃ S) (p : S → ℝ) (p0 : ∀ s, 0 ≤ p s) (even : ∀ s, p (F s) = p s) (Q : S → ℝ) (a : S) (keeps : Q (F a) = Q a) :
    -(∑ s, p s * Q s ^ 2) + 2 * p a * Q a ^ 2 ≤ ∑ s, p s * (Q s * Q (F s)) := by
  have same : ∑ s, p s * Q (F s) ^ 2 = ∑ s, p s * Q s ^ 2 := by
    rw [← Equiv.sum_comp F fun s => p s * Q s ^ 2]; exact sum_congr rfl fun s _ => by rw [even]
  have lone : p a * (2 * Q a) ^ 2 ≤ ∑ s, p s * (Q s + Q (F s)) ^ 2 := by
    have := single_le_sum (f := fun s => p s * (Q s + Q (F s)) ^ 2) (fun s _ => mul_nonneg (p0 s) (sq_nonneg _)) (mem_univ a)
    simp only [keeps] at this
    rwa [two_mul]
  have e : ∑ s, p s * (Q s + Q (F s)) ^ 2 = ∑ s, p s * Q s ^ 2 + ∑ s, p s * Q (F s) ^ 2 + 2 * ∑ s, p s * (Q s * Q (F s)) := by
    rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib]; exact sum_congr rfl fun s _ => by ring
  rw [e, same] at lone
  linarith
/-- a thing that is alone in a block, at place `a.2` with way `a.1` and memory: the number and the sum of the ways stay, so its way stays, wherever in the block it is and whatever it remembers then -/
theorem lone_keeps_its_way {P : Type*} (F : Finset (V × P) → Finset (V × P)) (number : ∀ s, (F s).card = s.card) (whole : ∀ s, ∑ v ∈ F s, v.1 = ∑ v ∈ s, v.1) (a : V × P) : ∃ b : P, F {a} = {(a.1, b)} := by
  obtain ⟨d, h⟩ := card_eq_one.1 ((number {a}).trans (card_singleton a))
  have := whole {a}
  rw [h, sum_singleton, sum_singleton] at this
  exact ⟨d.2, by rw [h, ← this]⟩
/-- the rate at which an act wears the push down: 1 less (the push after the act beside the push before, in the mean) -/
noncomputable def rate (W : Finset V) (F : Finset V → Finset V) (w : ℕ → ℝ) (q : V → ℝ) : ℝ := 1 - (∑ s ∈ W.powerset, w s.card * (push q s * push q (F s))) / ∑ s ∈ W.powerset, w s.card * push q s ^ 2
theorem rate_below_two (W : Finset V) (F : Finset V → Finset V) (into : ∀ s ∈ W.powerset, F s ∈ W.powerset) (one : Set.InjOn F W.powerset) (onto : Set.SurjOn F W.powerset W.powerset)
    (number : ∀ s, (F s).card = s.card) (whole : ∀ s, ∑ v ∈ F s, v = ∑ v ∈ s, v) (w : ℕ → ℝ) (w0 : ∀ k, 0 ≤ w k) (w1 : 0 < w 1) (q : V → ℝ) {c : V} (hc : c ∈ W) (some : q c ≠ 0) : rate W F w q < 2 := by
  have all : 0 < ∑ s ∈ W.powerset, w s.card * push q s ^ 2 := by
    refine lt_of_lt_of_le ?_ (single_le_sum (f := fun s => w s.card * push q s ^ 2) (fun s _ => mul_nonneg (w0 _) (sq_nonneg _)) (mem_powerset.2 (singleton_subset_iff.2 hc)))
    simp only [card_singleton, push, sum_singleton]; positivity
  have h := not_turned_over W F into one onto number whole w w0 q hc
  have p : 0 < 2 * w 1 * q c ^ 2 := by positivity
  unfold rate
  have : -1 < (∑ s ∈ W.powerset, w s.card * (push q s * push q (F s))) / ∑ s ∈ W.powerset, w s.card * push q s ^ 2 := by
    rw [lt_div_iff₀ all]; linarith
  linarith
theorem has_push (n : ℝ) (n2 : 2 ≤ n) : (1 : ℝ) ^ 2 - 1 / n ≠ 0 := by
  have : 1 / n ≤ 1 / 2 := one_div_le_one_div_of_le (by norm_num) n2
  intro h; linarith
end AlwaysLost
#print axioms AlwaysLost.lone_stays
#print axioms AlwaysLost.not_turned_over
#print axioms AlwaysLost.rate_below_two
#print axioms AlwaysLost.has_push
#print axioms AlwaysLost.in_general
#print axioms AlwaysLost.lone_keeps_its_way
