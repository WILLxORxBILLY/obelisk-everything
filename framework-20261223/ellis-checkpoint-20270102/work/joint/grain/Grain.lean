import Past
import Mathlib.Analysis.InnerProductSpace.Basic
/-! # How finely can a bend have a place? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 1, 2027. Ellis session, run 86.
`Past` is closure/twins/Past.lean (run 83). The grain = the length of the shortest things that stand in a past without their twins. -/
open Finset Past
set_option linter.unusedSectionVars false
namespace Grain
/-- **1. Where both twins are there, no bend is left.** S = things, each once, that has with each thing its twin. s = their signs; twins have opposite signs. Whatever is asked of their meanings (g), the signs add up to nothing. -/
theorem both_cancel {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (S : Finset (Th I)) (both : ∀ x ∈ S, twin x ∈ S) (s : Th I → ℝ) (odd : ∀ x ∈ S, s (twin x) = - s x) (g : V → ℝ) : ∑ x ∈ S, g (mean μ x) * s x = 0 := by
  have e : ∑ x ∈ S, g (mean μ x) * s x = ∑ x ∈ S, - (g (mean μ x) * s x) :=
    sum_nbij' twin twin both both (fun x _ => twin_twin x) (fun x _ => twin_twin x) fun x hx => by rw [mean_twin, odd x hx]; ring
  rw [sum_neg_distrib] at e; linarith
/-- **2. What is left of a bend is the part without twins.** -/
theorem left_over {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (S : Finset (Th I)) (s : Th I → ℝ) (odd : ∀ x ∈ S, twin x ∈ S → s (twin x) = - s x) (g : V → ℝ) : ∑ x ∈ S, g (mean μ x) * s x = ∑ x ∈ S.filter (fun x => twin x ∉ S), g (mean μ x) * s x := by
  rw [← sum_filter_add_sum_filter_not S (fun x => twin x ∈ S)]
  have h := both_cancel μ (S.filter fun x => twin x ∈ S) (fun x hx => mem_filter.2 ⟨(mem_filter.1 hx).2, by rw [twin_twin]; exact (mem_filter.1 hx).1⟩) s (fun x hx => odd x (mem_filter.1 hx).1 (mem_filter.1 hx).2) g
  rw [h, zero_add]
/-- **3. The number of things grows as a power of a power.** If it is at least d times the square at each depth, then d times it is at least (d times the first) ^ (2 ^ k). -/
theorem power_of_power (d : ℕ) (m : ℕ → ℕ) (h : ∀ k, d * (m k * m k) ≤ m (k + 1)) (k : ℕ) : (d * m 0) ^ (2 ^ k) ≤ d * m k := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc (d * m 0) ^ (2 ^ (k + 1)) = ((d * m 0) ^ (2 ^ k)) * ((d * m 0) ^ (2 ^ k)) := by rw [pow_succ, pow_mul, sq]
      _ ≤ (d * m k) * (d * m k) := Nat.mul_le_mul ih ih
      _ = d * (d * (m k * m k)) := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ (h k)
/-- and not faster: if it is at most c times the square, c times it is at most (c times the first) ^ (2 ^ k) -/
theorem not_faster (c : ℕ) (m : ℕ → ℕ) (h : ∀ k, m (k + 1) ≤ c * (m k * m k)) (k : ℕ) : c * m k ≤ (c * m 0) ^ (2 ^ k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    calc c * m (k + 1) ≤ c * (c * (m k * m k)) := Nat.mul_le_mul_left _ (h k)
      _ = (c * m k) * (c * m k) := by ring
      _ ≤ ((c * m 0) ^ (2 ^ k)) * ((c * m 0) ^ (2 ^ k)) := Nat.mul_le_mul ih ih
      _ = _ := by rw [pow_succ, pow_mul, sq]
section length
variable {G E : Type*} [Fintype G] [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- two ways, one after the other: over all pairs the square of the length is the sum of the two squares, if each way is there in both directions -/
theorem squares_add (f : G → E) (even : ∑ x, f x = 0) : ∑ x, ∑ y, ‖f x + f y‖ ^ 2 = 2 * Fintype.card G * ∑ x, ‖f x‖ ^ 2 := by
  have e : ∀ x y, ‖f x + f y‖ ^ 2 = ‖f x‖ ^ 2 + 2 * inner (f x) (f y) + ‖f y‖ ^ 2 := fun x y => norm_add_sq_real _ _
  have c : ∑ x, ∑ y, (2 * inner (f x) (f y) : ℝ) = 0 := by
    rw [sum_congr rfl fun x _ => by rw [← mul_sum, ← inner_sum, even, inner_zero_right, mul_zero]]; simp
  simp only [e, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul]
  rw [c, ← mul_sum]; ring
/-- **4. So the usual square of the length doubles at each depth, at least.** Ways that come back to their beginning are never made. They have length 0, so to leave them out only makes the rest longer. (P = the pairs that are left.) -/
theorem length_doubles [DecidableEq G] (f : G → E) (even : ∑ x, f x = 0) (P : Finset (G × G)) (out : ∀ p, p ∉ P → f p.1 + f p.2 = 0) : 2 * (∑ x, ‖f x‖ ^ 2) * P.card ≤ (∑ p ∈ P, ‖f p.1 + f p.2‖ ^ 2) * Fintype.card G := by
  have a : ∑ p ∈ P, ‖f p.1 + f p.2‖ ^ 2 = ∑ x, ∑ y, ‖f x + f y‖ ^ 2 := by
    rw [← sum_product']; exact sum_subset (fun p _ => mem_product.2 ⟨mem_univ _, mem_univ _⟩) fun p _ hp => by rw [out p hp]; simp
  have b : (P.card : ℝ) ≤ Fintype.card G * Fintype.card G := by
    have := card_le_univ P; rw [Fintype.card_prod] at this; exact_mod_cast this
  have n : 0 ≤ ∑ x, ‖f x‖ ^ 2 := sum_nonneg fun _ _ => by positivity
  rw [a, squares_add f even]
  calc 2 * (∑ x, ‖f x‖ ^ 2) * P.card ≤ 2 * (∑ x, ‖f x‖ ^ 2) * (Fintype.card G * Fintype.card G) := mul_le_mul_of_nonneg_left b (by positivity)
    _ = _ := by ring
end length
/-- **5. Above the grain twins are missing.** Let m be the least number of things of one meaning at depth k or more, and let it be at least r times 4 ^ (j + 1). Then of all things of depth k + j at most, those with both twins of anything in the top j steps of their past are one in r at most. (Run 83's bound, for the grain.) -/
theorem above_the_grain {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (B : V → V → Bool) (k m j r : ℕ) (hm : ∀ i, k ≤ i → ∀ w, (T μ B i w).Nonempty → m ≤ (T μ B i w).card) (big : r * 4 ^ (j + 1) ≤ m) (v : V) :
    ((T μ B (k + j) v).filter fun x => ∃ a ∈ places j, ∃ b ∈ places j, a ≠ b ∧ ∃ t, sub b x = some t ∧ sub a x = some (twin t)).card * r ≤ (T μ B (k + j) v).card := by
  have h := past_is_a_pick μ B twin size_twin k m j hm v
  have p : 0 < 4 ^ (j + 1) := by positivity
  refine Nat.le_of_mul_le_mul_left ?_ p
  calc 4 ^ (j + 1) * (_ * r) = _ * (r * 4 ^ (j + 1)) := by ring
    _ ≤ _ * m := Nat.mul_le_mul_left _ big
    _ ≤ _ := h
/-- **6. No length has more things than the shortest.** In a grid that closes (the shifts X are a finite group), let g c = the number of ways with shift c, as many in both directions. Two of them, one after the other, make the shift l in this many ways: the sum over c of g c * g (l - c). That is never more than for the shift 0. So the nearer the two ends, the more things. -/
theorem shortest_has_most {X : Type*} [Fintype X] [AddCommGroup X] (g : X → ℝ) (even : ∀ c, g (-c) = g c) (l : X) : ∑ c, g c * g (l - c) ≤ ∑ c, g c * g (0 - c) := by
  have a : ∑ c, g (l - c) ^ 2 = ∑ c, g c ^ 2 := Equiv.sum_comp (Equiv.subLeft l) fun c => g c ^ 2
  calc ∑ c, g c * g (l - c) ≤ ∑ c, (g c ^ 2 + g (l - c) ^ 2) / 2 := sum_le_sum fun c _ => by nlinarith [sq_nonneg (g c - g (l - c))]
    _ = (∑ c, g c ^ 2 + ∑ c, g (l - c) ^ 2) / 2 := by rw [← sum_add_distrib, sum_div]
    _ = ∑ c, g c ^ 2 := by rw [a]; ring
    _ = _ := sum_congr rfl fun c _ => by rw [zero_sub, even, sq]
/-- **7. A thing can be as deep as one likes and as small as a start thing.** Let j be other to what x means. Then [[x, j], j] means the same as x, and is two deeper. -/
theorem small_again {I V : Type*} [Fintype I] [DecidableEq I] [AddCommGroup V] [Fintype V] [DecidableEq V] (μ : I → V) (b : V →+ V →+ ZMod 2) (two : ∀ v : V, v + v = 0) (self : ∀ v, b v v = 0) (n : ℕ) (v : V) (x : Th I) (h : x ∈ T μ (fun v w => decide (b v w = 1)) n v) (j : I) (o : b v (μ j) = 1) :
    Th.act (.act x (.leaf j)) (.leaf j) ∈ T μ (fun v w => decide (b v w = 1)) (n + 2) v := by
  have mx := mean_of_mem μ _ h
  have e : mean μ x + μ j + μ j = v := by rw [add_assoc, two, add_zero, mx]
  refine (act_mem μ _).2 ⟨by simpa [mean] using e, by simp [mean, mx, o, self], (act_mem μ _).2 ⟨rfl, by simp [mean, mx, o], by rw [mx]; exact h, (leaf_mem μ _).2 rfl⟩, (leaf_mem μ _).2 rfl⟩
end Grain
#print axioms Grain.both_cancel
#print axioms Grain.left_over
#print axioms Grain.power_of_power
#print axioms Grain.not_faster
#print axioms Grain.squares_add
#print axioms Grain.length_doubles
#print axioms Grain.above_the_grain
#print axioms Grain.shortest_has_most
#print axioms Grain.small_again
