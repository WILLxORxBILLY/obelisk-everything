import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Module.Basic
import Mathlib.Algebra.Module.BigOperators
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # All of it, at one place and one beat. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 234)
Meanings by odd and even: V, with the comparison B, the same both ways. Things at a place: x i, for i in I. At one beat each is turned by all that are other to it there: `fired v` = v + the sum over i of B v (x i) times x i. (The idea, and the case of one pair, are the Ellis session's, `Beat.lean`, in its review of step 230.)
1. `twice_is_nothing`: a meaning that is there an even number of times turns nothing. So only the odd ones count: O, the meanings that are there an odd number of times, and `phi O`.
2. If the odd ones are silent to each other: `odd_stay`; `own_way_back`; `compare_stays`; `whole_stays`: what all there make together is the same after as before; `order_free`: any two of the turns can be done in either order.
3. `order_matters`: if two of them are other to each other the turns by the two do not go in either order (step 24). -/
open Finset
namespace AllOfIt
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →+ V →+ ZMod 2)
/-- v turned by w -/
def turn (w v : V) : V := v + B v w • w
def fired {I : Type*} [Fintype I] (x : I → V) (v : V) : V := v + ∑ i, B v (x i) • x i
def phi (O : Finset V) (v : V) : V := v + ∑ w ∈ O, B v w • w
theorem twice (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem smul_card (n : ℕ) (v : V) : n • v = if n % 2 = 1 then v else 0 := by
  rcases Nat.even_or_odd' n with ⟨k, rfl | rfl⟩
  · rw [mul_comm, mul_smul, two_smul, twice, smul_zero]; simp
  · rw [add_smul, mul_comm, mul_smul, two_smul, twice, smul_zero, zero_add, one_smul]; simp [Nat.add_mod]
theorem twice_is_nothing {I : Type*} [Fintype I] [DecidableEq V] (x : I → V) (v : V) : fired B x v = phi B ((univ.image x).filter fun w => (univ.filter fun i => x i = w).card % 2 = 1) v := by
  unfold fired phi
  rw [sum_filter, ← sum_fiberwise_of_maps_to (g := x) (t := univ.image x) (fun i _ => mem_image_of_mem x (mem_univ i))]
  congr 1
  refine sum_congr rfl fun w _ => ?_
  rw [sum_congr rfl fun i hi => by rw [(mem_filter.1 hi).2], sum_const, smul_card]
variable {B} (sym : ∀ v w, B v w = B w v) (self : ∀ v, B v v = 0) {O : Finset V} (calm : ∀ v ∈ O, ∀ w ∈ O, B v w = 0)
include calm in
theorem odd_stay {v : V} (h : v ∈ O) : phi B O v = v := by
  unfold phi; rw [sum_eq_zero fun w hw => by rw [calm v h w hw, zero_smul], add_zero]
theorem B_smul (a : ZMod 2) (v w : V) : B (a • v) w = a * B v w := by
  fin_cases a
  · show B ((0 : ZMod 2) • v) w = 0 * _; simp
  · show B ((1 : ZMod 2) • v) w = 1 * _; simp
include calm in
theorem seen_the_same (v : V) {w : V} (h : w ∈ O) : B (phi B O v) w = B v w := by
  unfold phi
  rw [map_add, AddMonoidHom.add_apply, map_sum, AddMonoidHom.finset_sum_apply, sum_eq_zero fun u hu => by rw [B_smul, calm u hu w h, mul_zero], add_zero]
include calm in
theorem own_way_back (v : V) : phi B O (phi B O v) = v := by
  have e : ∑ w ∈ O, B (phi B O v) w • w = ∑ w ∈ O, B v w • w := sum_congr rfl fun w h => by rw [seen_the_same calm v h]
  show phi B O v + ∑ w ∈ O, B (phi B O v) w • w = v
  rw [e]; show v + _ + _ = v; rw [add_assoc, twice, add_zero]
include sym calm in
theorem compare_stays (v u : V) : B (phi B O v) (phi B O u) = B v u := by
  have a : B (phi B O v) (phi B O u) = B (phi B O v) u + ∑ w ∈ O, B u w * B v w := by
    conv_lhs => rw [show phi B O u = u + ∑ w ∈ O, B u w • w from rfl]
    rw [map_add, map_sum]; congr 1
    exact sum_congr rfl fun w h => by rw [sym, B_smul, sym w, seen_the_same calm v h]
  have b : B (phi B O v) u = B v u + ∑ w ∈ O, B v w * B u w := by
    unfold phi; rw [map_add, AddMonoidHom.add_apply, map_sum, AddMonoidHom.finset_sum_apply]; congr 1
    exact sum_congr rfl fun w _ => by rw [B_smul, sym w u]
  rw [a, b, add_assoc, ← sum_add_distrib, sum_eq_zero fun w _ => by rw [mul_comm]; exact CharTwo.add_self_eq_zero _, add_zero]
theorem phi_sum {I : Type*} (s : Finset I) (x : I → V) : phi B O (∑ i ∈ s, x i) = ∑ i ∈ s, phi B O (x i) := by
  unfold phi; rw [sum_add_distrib, sum_comm]; congr 1
  exact sum_congr rfl fun w _ => by rw [map_sum, AddMonoidHom.finset_sum_apply, sum_smul]
/-- **What the whole becomes if all fire,** whatever the odd ones are to each other (the Ellis session's reading, all added up at one beat): it changes by the sum of the odd ones that are other to the whole. -/
theorem whole_changes {I : Type*} (s : Finset I) (x : I → V) : ∑ i ∈ s, phi B O (x i) = ∑ i ∈ s, x i + ∑ w ∈ O, B (∑ i ∈ s, x i) w • w := (phi_sum s x).symm
/-- So the whole stays also where each odd one is other to an even number of the odd ones. A ring of five is such. -/
theorem whole_stays_if_even {I : Type*} (s : Finset I) (x : I → V) (h : ∑ i ∈ s, x i = ∑ w ∈ O, w) (even : ∀ w ∈ O, ∑ u ∈ O, B u w = 0) : ∑ i ∈ s, phi B O (x i) = ∑ i ∈ s, x i := by
  have z : ∑ w ∈ O, B (∑ i ∈ s, x i) w • w = 0 := sum_eq_zero fun w hw => by
    rw [h, map_sum, AddMonoidHom.finset_sum_apply, even w hw, zero_smul]
  rw [whole_changes, z, add_zero]
include calm in
/-- the things there make together what the odd ones do (`h`; the rest is there an even number of times) -/
theorem whole_stays {I : Type*} (s : Finset I) (x : I → V) (h : ∑ i ∈ s, x i = ∑ w ∈ O, w) : ∑ i ∈ s, phi B O (x i) = ∑ i ∈ s, x i := by
  rw [← phi_sum, h, phi_sum]; exact sum_congr rfl fun w hw => odd_stay calm hw
include sym in
theorem order_free {a b : V} (h : B a b = 0) (v : V) : turn B a (turn B b v) = turn B b (turn B a v) := by
  unfold turn
  simp only [map_add, AddMonoidHom.add_apply, B_smul, h, sym b a, mul_zero, add_zero]
  abel
include sym in
theorem order_matters {a b : V} (h : B a b = 1) (ne : a ≠ b) : ∃ v, turn B a (turn B b v) ≠ turn B b (turn B a v) := by
  refine ⟨a, fun e => ne ?_⟩
  have h' : B b a = 1 := by rw [sym, h]
  by_cases s : B a a = 0
  · simp only [turn, map_add, AddMonoidHom.add_apply, B_smul, h, h', s, mul_one, zero_add, add_zero, one_smul, zero_smul, mul_zero] at e
    have : b + a = b := by have := congrArg (fun z => a + z) e; simpa [← add_assoc, twice] using this
    have a0 : a = 0 := by simpa using this
    rw [a0] at h; simp at h
  · have s1 : B a a = 1 := by
      have : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide
      exact this _ s
    simp only [turn, map_add, AddMonoidHom.add_apply, B_smul, h, h', s1, mul_one, one_smul] at e
    simp [twice, ← add_assoc, show (1 : ZMod 2) + 1 = 0 from rfl] at e
    have k : a + b + b = b := by rw [e, zero_add]
    rwa [add_assoc, twice, add_zero] at k
end AllOfIt
#print axioms AllOfIt.twice_is_nothing
#print axioms AllOfIt.odd_stay
#print axioms AllOfIt.own_way_back
#print axioms AllOfIt.compare_stays
#print axioms AllOfIt.whole_stays
#print axioms AllOfIt.order_free
#print axioms AllOfIt.order_matters
#print axioms AllOfIt.whole_changes
#print axioms AllOfIt.whole_stays_if_even
