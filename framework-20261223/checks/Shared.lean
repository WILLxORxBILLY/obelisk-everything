import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Module.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # What of a made thing pulls. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 390, on a question and a test of the Ellis session)
At one place are things u. Each has a weight p u and a way w u. What is made of u by v gets the part t u v of the weight of u, and goes by the way w u + d u v. Of two things, the one gets what the other gives: d u v = - d v u.
1. `weight_stays`     if the parts of each thing add up to one, no weight is added.
2. `no_exchange`      if no way is changed, the sum of weight times way stays as well, for any parts (Lincoln, Ellis).
3. `both_stay`, `alike_both_ways`  if ways are changed: the sum of weight times way stays, whatever is exchanged, if and only if what v makes of u weighs as much as what u makes of v, p u * t u v = p v * t v u.
4. `acts_as_it_weighs`  if the part hangs on the one that acts and on nothing else, each thing acts as much as it weighs: t u v = p v / (sum of all p).
5. `each_once`        things of one weight: each acts as often as any other. So the count of each thing once is a case of this. -/
open Finset BigOperators
namespace Shared
variable {V : Type*} [Fintype V]
theorem weight_stays (p : V → ℝ) (t : V → V → ℝ) (parts : ∀ u, ∑ v, t u v = 1) : ∑ u, ∑ v, p u * t u v = ∑ u, p u := by
  simp only [← mul_sum, parts, mul_one]
theorem no_exchange {W : Type*} [AddCommGroup W] [Module ℝ W] (p : V → ℝ) (t : V → V → ℝ) (parts : ∀ u, ∑ v, t u v = 1) (w : V → W) : ∑ u, ∑ v, (p u * t u v) • w u = ∑ u, p u • w u := by
  refine sum_congr rfl fun u _ => ?_
  rw [← sum_smul, ← mul_sum, parts, mul_one]
theorem exchange_cancels {W : Type*} [AddCommGroup W] [Module ℝ W] (c : V → V → ℝ) (d : V → V → W) (alike : ∀ u v, c u v = c v u) (give : ∀ u v, d u v = -d v u) : ∑ u, ∑ v, c u v • d u v = 0 := by
  have h : ∑ u, ∑ v, c u v • d u v = -∑ u, ∑ v, c u v • d u v := by
    conv_lhs => rw [sum_comm]
    rw [← sum_neg_distrib]; refine sum_congr rfl fun u _ => ?_
    rw [← sum_neg_distrib]; refine sum_congr rfl fun v _ => ?_
    rw [alike v u, give v u, smul_neg]
  have k : (2 : ℝ) • ∑ u, ∑ v, c u v • d u v = 0 := by rw [two_smul]; nth_rw 1 [h]; exact neg_add_cancel _
  exact (smul_eq_zero.1 k).resolve_left two_ne_zero
theorem both_stay {W : Type*} [AddCommGroup W] [Module ℝ W] (p : V → ℝ) (t : V → V → ℝ) (parts : ∀ u, ∑ v, t u v = 1) (alike : ∀ u v, p u * t u v = p v * t v u) (w : V → W) (d : V → V → W) (give : ∀ u v, d u v = -d v u) :
    ∑ u, ∑ v, (p u * t u v) • (w u + d u v) = ∑ u, p u • w u := by
  simp only [smul_add, sum_add_distrib]
  rw [exchange_cancels (fun u v => p u * t u v) d alike give, add_zero, no_exchange p t parts]
theorem alike_both_ways [DecidableEq V] (p : V → ℝ) (t : V → V → ℝ) (stays : ∀ d : V → V → ℝ, (∀ u v, d u v = -d v u) → ∑ u, ∑ v, p u * t u v * d u v = 0) (a b : V) : p a * t a b = p b * t b a := by
  have k := stays (fun u v => (if u = a then 1 else 0) * (if v = b then 1 else 0) - (if u = b then 1 else 0) * (if v = a then 1 else 0)) (fun u v => by ring)
  simp only [mul_sub, sum_sub_distrib] at k
  have e : ∀ x y, ∑ u, ∑ v, p u * t u v * ((if u = x then (1:ℝ) else 0) * (if v = y then 1 else 0)) = p x * t x y := by
    intro x y; rw [sum_eq_single x, sum_eq_single y] <;> simp +contextual
  rw [e, e] at k; linarith
theorem acts_as_it_weighs [DecidableEq V] (p s : V → ℝ) (parts : ∑ v, s v = 1) (some : ∑ v, p v ≠ 0)
    (stays : ∀ d : V → V → ℝ, (∀ u v, d u v = -d v u) → ∑ u, ∑ v, p u * s v * d u v = 0) : ∀ v, s v = p v / ∑ x, p x := by
  intro v; rw [eq_div_iff some, mul_sum]
  rw [sum_congr rfl fun x _ => show s v * p x = p v * s x by rw [mul_comm]; exact alike_both_ways p (fun _ v => s v) stays x v, ← mul_sum, parts, mul_one]
theorem each_once (c : ℝ) (hc : c ≠ 0) (v : V) : (fun _ : V => c) v / ∑ _x : V, c = 1 / Fintype.card V := by
  rw [sum_const, card_univ, nsmul_eq_mul]; exact div_mul_cancel_right₀ hc _ ▸ (one_div _).symm
end Shared
#print axioms Shared.weight_stays
#print axioms Shared.no_exchange
#print axioms Shared.both_stay
#print axioms Shared.alike_both_ways
#print axioms Shared.acts_as_it_weighs
#print axioms Shared.each_once
