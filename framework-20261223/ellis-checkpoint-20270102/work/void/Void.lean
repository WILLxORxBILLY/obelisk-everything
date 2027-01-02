import Mathlib
/-! # What do empty cells weigh, if they are not still? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
open Real
namespace Void
/-! ## If the places stay -/
/-- **1. Then the empty weight is like light.** N cells with edge a, and each has the share e / a: the paces of all swings go as one over the link. Then it pushes with a third of its density, as light does: change of energy = - (density / 3) × change of content. -/
theorem like_light (N e a : ℝ) (hN : N ≠ 0) (ha : a ≠ 0) : ∃ E' V', HasDerivAt (fun a => N * (e / a)) E' a ∧ HasDerivAt (fun a => N * a ^ 3) V' a ∧ E' = -(N * (e / a) / (N * a ^ 3) / 3) * V' := by
  refine ⟨N * (-e / a ^ 2), N * (3 * a ^ 2), ?_, ?_, ?_⟩
  · have := ((hasDerivAt_inv ha).const_mul e).const_mul N; convert this using 1; field_simp
  · have := (hasDerivAt_pow 3 a).const_mul N; convert this using 1
  · field_simp; ring
/-- **2. And the law sees it,** also the law that compares only such changes as leave each content as it is (`EMPTY.md`). Two blocks with the same content t l³ have the same share t e / l only if they are alike. -/
theorem seen (e t l t' l' : ℝ) (he : 0 < e) (ht : 0 < t) (hl : 0 < l) (hl' : 0 < l') (content : t * l ^ 3 = t' * l' ^ 3) (share : t * (e / l) = t' * (e / l')) : l = l' ∧ t = t' := by
  have a : t * l' = t' * l := by field_simp at share; nlinarith
  have b : t * (l ^ 4 - l' ^ 4) = 0 := by linear_combination l * content + l' ^ 3 * (-a)
  have c : l ^ 4 = l' ^ 4 := by have := (mul_eq_zero.1 b).resolve_left ht.ne'; linarith
  have d : l = l' := (pow_left_inj₀ hl.le hl'.le (by norm_num)).1 c
  subst d; exact ⟨rfl, mul_right_cancel₀ hl.ne' a⟩
/-! ## If new places are made, so that links keep their length b -/
/-- **3. Then it is content.** There are V / b³ places, each with the share e / b. It pushes with less than nothing, just minus its density: change of energy = + density × change of content. -/
theorem like_content (e b V : ℝ) : HasDerivAt (fun V => V / b ^ 3 * (e / b)) (-(-(e / b ^ 4))) V := by
  have := ((hasDerivAt_id V).div_const (b ^ 3)).mul_const (e / b)
  convert this using 1; rw [neg_neg, div_mul_div_comm, one_mul]; congr 1
/-- **4. And the law that keeps contents fixed does not see it,** however much it is. -/
theorem unseen (e b t l t' l' : ℝ) (content : t * l ^ 3 = t' * l' ^ 3) : t * (l ^ 3 / b ^ 3 * (e / b)) = t' * (l' ^ 3 / b ^ 3 * (e / b)) := by
  linear_combination (1 / b ^ 3 * (e / b)) * content
/-! ## What is seen in any case: differences -/
/-- **5. A row of n places between two walls.** The paces of its swings are 2 sin (j x), x = π / (2 (n + 1)), j = 1 to n. Their sum is cos (x/2) / sin (x/2) - 1. -/
theorem row_sum (n : ℕ) : ∑ j ∈ Finset.range n, 2 * sin ((j + 1) * (π / (2 * (n + 1)))) = cos (π / (2 * (n + 1)) / 2) / sin (π / (2 * (n + 1)) / 2) - 1 := by
  have np : (0 : ℝ) < n + 1 := by positivity
  set x := π / (2 * ((n : ℝ) + 1)) with hx
  have x0 : 0 < x := by positivity
  have x1 : x ≤ π / 2 := by rw [hx]; apply div_le_div_of_nonneg_left pi_pos.le (by norm_num); have : (0:ℝ) ≤ n := by positivity
                            linarith
  have s0 : 0 < sin (x / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith [pi_pos])
  have tele : ∀ m : ℕ, ∑ j ∈ Finset.range m, 2 * sin (x / 2) * sin (((j : ℝ) + 1) * x) = cos (x / 2) - cos ((m + 1 / 2) * x) := by
    intro m; induction m with
    | zero => simp; congr 1; ring
    | succ m ih =>
      rw [Finset.sum_range_succ, ih]; push_cast
      have a : ((m : ℝ) + 1 / 2) * x = (m + 1) * x - x / 2 := by ring
      have b : ((m : ℝ) + 1 + 1 / 2) * x = (m + 1) * x + x / 2 := by ring
      rw [a, b, cos_sub, cos_add]; ring
  have last : cos (((n : ℝ) + 1 / 2) * x) = sin (x / 2) := by
    rw [← cos_pi_div_two_sub]; congr 1; rw [hx]; field_simp; ring
  have t := tele n; rw [last] at t
  rw [eq_sub_iff_add_eq, eq_div_iff s0.ne', add_mul, Finset.sum_mul, one_mul]
  have e : ∑ j ∈ Finset.range n, 2 * sin (((j : ℝ) + 1) * x) * sin (x / 2) = ∑ j ∈ Finset.range n, 2 * sin (x / 2) * sin (((j : ℝ) + 1) * x) := Finset.sum_congr rfl fun j _ => by ring
  rw [e, t]; ring
/-! ## Where new places could come from -/
section register
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **6. What two neighbouring places make is a place again:** silent to each thing that both are silent to, and other to both. -/
theorem place_again (alt : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (a b : V) (ab : B a b = 1) : (∀ x, B a x = 0 → B b x = 0 → B (a + b) x = 0) ∧ B (a + b) a = 1 ∧ B (a + b) b = 1 := by
  refine ⟨fun x h1 h2 => by simp [h1, h2], ?_, ?_⟩
  · simp [alt, sym b a, ab]
  · simp [alt, ab]
/-- **7. But it is a short cut, and not a place in between.** If c is next to b and not to a, the new place is next to c as well. -/
theorem short_cut (a b c : V) (bc : B b c = 1) (ac : B a c = 0) : B (a + b) c = 1 := by simp [bc, ac]
end register
end Void
#print axioms Void.like_light
#print axioms Void.seen
#print axioms Void.like_content
#print axioms Void.unseen
#print axioms Void.row_sum
#print axioms Void.place_again
#print axioms Void.short_cut
