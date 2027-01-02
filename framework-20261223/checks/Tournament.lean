import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.Real.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # Shared worlds and shares. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 410)
At one place, in one beat, in one world that is shared, each thing u is acted on by one thing, s u. If s u = u it goes on alone. What u gets is d u (s u), and of two things the one gets what the other gives: d u v = - d v u.
1. `mutual_iff`     the sum of all that is got is nothing, whatever is exchanged, if and only if each meeting is mutual: s (s u) = u.
2. `any_mix`        take any number of worlds with mutual meetings, with any weights. Then the part of u that v acts on is alike both ways. That is the rule of step 390.
3. `tournament`, `each_pair_once`  n things, and the n worlds s_k u = k - u, as in a tournament where each plays each. All meetings are mutual, and each u meets each v in just one of the n worlds.
4. `even_shares`    so with each of these n worlds once, each acts on each with the part 1 / n. Those are the shares of step 390 for things of one weight. -/
open Finset BigOperators
namespace Tournament
variable {V K : Type*} [Fintype V] [DecidableEq V] [Fintype K]
theorem mutual_iff (s : V → V) : (∀ d : V → V → ℝ, (∀ u v, d u v = -d v u) → ∑ u, d u (s u) = 0) ↔ ∀ u, s (s u) = u := by
  constructor
  · intro h a; by_contra ne
    have k := h (fun u v => (if u = a ∧ v = s a then 1 else 0) - (if u = s a ∧ v = a then 1 else 0)) (fun u v => by
      have e1 : (u = a ∧ v = s a) ↔ (v = s a ∧ u = a) := and_comm
      have e2 : (u = s a ∧ v = a) ↔ (v = a ∧ u = s a) := and_comm
      simp only [e1, e2]; ring)
    rw [sum_sub_distrib] at k
    have e : ∑ u, (if u = a ∧ s u = s a then (1:ℝ) else 0) = 1 := by rw [sum_eq_single a] <;> simp +contextual
    have f : ∑ u, (if u = s a ∧ s u = a then (1:ℝ) else 0) = 0 := sum_eq_zero fun u _ => by
      rw [if_neg]; rintro ⟨rfl, h2⟩; exact ne h2
    rw [e, f] at k; norm_num at k
  · intro inv d give
    have h : ∑ u, d u (s u) = ∑ u, d (s u) u := by
      refine sum_bij' (fun u _ => s u) (fun u _ => s u) (fun _ _ => mem_univ _) (fun _ _ => mem_univ _) (fun u _ => inv u) (fun u _ => inv u) (fun u _ => by rw [inv])
    have k : ∑ u, d (s u) u = -∑ u, d u (s u) := by rw [← sum_neg_distrib]; exact sum_congr rfl fun u _ => give _ _
    linarith
omit [Fintype V] in
theorem any_mix (s : K → V → V) (w : K → ℝ) (inv : ∀ k u, s k (s k u) = u) (u v : V) : ∑ k, w k * (if s k u = v then 1 else 0) = ∑ k, w k * (if s k v = u then 1 else 0) := by
  refine sum_congr rfl fun k _ => ?_
  have : s k u = v ↔ s k v = u := ⟨fun h => by rw [← h, inv], fun h => by rw [← h, inv]⟩
  simp only [this]
theorem tournament (n : ℕ) (k u : ZMod n) : k - (k - u) = u := sub_sub_cancel k u
theorem each_pair_once (n : ℕ) (k u v : ZMod n) : k - u = v ↔ k = u + v := by rw [sub_eq_iff_eq_add, add_comm]
theorem even_shares (n : ℕ) [NeZero n] (u v : ZMod n) : ∑ k : ZMod n, (1 / (n : ℝ)) * (if k - u = v then 1 else 0) = 1 / n := by
  simp only [each_pair_once, mul_ite, mul_one, mul_zero, sum_ite_eq', mem_univ, if_true]
end Tournament
#print axioms Tournament.mutual_iff
#print axioms Tournament.any_mix
#print axioms Tournament.tournament
#print axioms Tournament.each_pair_once
#print axioms Tournament.even_shares
