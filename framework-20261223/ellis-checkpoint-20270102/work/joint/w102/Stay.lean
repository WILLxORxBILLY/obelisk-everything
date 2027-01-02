import Mathlib
/-! # The one who read you stays with you. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 102.
B u v = 1: other, 0: silent. An act of u takes v to v + B u v u, so between silent things nothing happens. Two cells have ways x, y, x + y and x', y', x' + y'. They share all three ways if x + x', y + y' and so the third are sure. -/
open Finset
set_option linter.unusedSectionVars false
namespace Stay
section ties
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- what acts make from the start things m: if u and v are made and other to each other, u + v is made -/
inductive Made {S : Type*} (m : S → V) : V → Prop
  | start (s : S) : Made m (m s)
  | act {u v : V} : Made m u → Made m v → B u v = 1 → Made m (u + v)
/-- **1. No neighbour from nowhere.** The start things lie in two parts, A and C, that are silent to each other. Then everything that is ever made lies in A or in C. Nothing ever gets a part in both. So what is not joined is never joined, and can never meet. -/
theorem no_neighbour_from_nowhere {S : Type*} (m : S → V) (A C : Submodule (ZMod 2) V) (silent : ∀ a ∈ A, ∀ c ∈ C, B a c = 0) (sym : ∀ u v, B u v = B v u) (start : ∀ s, m s ∈ A ∨ m s ∈ C) (v : V) (h : Made B m v) : v ∈ A ∨ v ∈ C := by
  induction h with
  | start s => exact start s
  | act _ _ o iu iv =>
    rcases iu with a | c <;> rcases iv with a' | c'
    · exact .inl (A.add_mem a a')
    · rw [silent _ a _ c'] at o; exact absurd o zero_ne_one
    · rw [sym, silent _ a' _ c] at o; exact absurd o zero_ne_one
    · exact .inr (C.add_mem c c')
/-- **2. A reading leaves one tie.** Two cells share all three ways. Now x is read, or its partner x'. Both are silent to the tie x + x', so this tie stays sure: "they agree". The two other ties are other to what was read, so they are cut. -/
theorem one_tie_survives (self : ∀ v, B v v = 0) (x y x' y' : V) (o : B x y = 1) (o' : B x' y' = 1) (f₁ : B x x' = 0) (f₂ : B x y' = 0) (f₃ : B x' x = 0) (f₄ : B x' y = 0) : (B x (x + x') = 0 ∧ B x' (x + x') = 0) ∧ (B x (y + y') = 1 ∧ B x' (y + y') = 1) ∧ B x (x + y + (x' + y')) = 1 ∧ B x' (x + y + (x' + y')) = 1 := by
  simp [self, o, o', f₁, f₂, f₃, f₄]
/-- **3. Parted only by who tells them apart.** An act of u leaves the tie x + x' as it is just when u takes x and x' alike: other to both or silent to both. -/
theorem parted_by_who_tells_them_apart (u x x' : V) (nu : u ≠ 0) : (x + x') + B u (x + x') • u = x + x' ↔ B u x = B u x' := by
  rw [add_right_eq_self, smul_eq_zero, or_iff_left nu, map_add]
  generalize B u x = a; generalize B u x' = b
  revert a b; decide
/-- **4. And that is handed down.** If no start thing tells x from x', nothing that is ever made does. So two that nothing tells apart at the start stay together for ever, whatever happens. -/
theorem handed_down {S : Type*} (m : S → V) (x x' : V) (alike : ∀ s, B (m s) x = B (m s) x') (v : V) (h : Made B m v) : B v x = B v x' := by
  induction h with
  | start s => exact alike s
  | act _ _ _ iu iv => rw [map_add, LinearMap.add_apply, LinearMap.add_apply, iu, iv]
end ties
section far
variable {X : Type*} [PseudoMetricSpace X]
/-- **5. How fast reach grows.** f and g are the cells that two things touch. No two cells of f are more than s apart, no two of g more than t. If they act on each other they have a cell in common. What is made touches cells of both, and no two of these are more than s + t apart. So by acts alone the reach at most doubles in each round. -/
theorem reach_adds (f g : Set X) (s t : ℝ) (hs : 0 ≤ s) (ht : 0 ≤ t) (hf : ∀ i ∈ f, ∀ j ∈ f, dist i j ≤ s) (hg : ∀ i ∈ g, ∀ j ∈ g, dist i j ≤ t) (c : X) (cf : c ∈ f) (cg : c ∈ g) (i j : X) (hi : i ∈ f ∪ g) (hj : j ∈ f ∪ g) : dist i j ≤ s + t := by
  rcases hi with a | a <;> rcases hj with b | b
  · linarith [hf i a j b]
  · linarith [dist_triangle i c j, hf i a c cf, hg c cg j b]
  · linarith [dist_triangle i c j, hg i a c cg, hf c cf j b]
  · linarith [hg i a j b]
/-- **6. Small things keep the far far.** A chain of n things, each with the next one cell in common, and each with a reach of at most s. Its ends are at most n s apart. So to join cells at distance D takes at least D / s things. If facts keep things small (run 101), what is far stays far. -/
theorem small_things_keep_the_far_far (f : ℕ → Set X) (c : ℕ → X) (s : ℝ) (small : ∀ k, ∀ i ∈ f k, ∀ j ∈ f k, dist i j ≤ s) (into : ∀ k, c k ∈ f k) (out : ∀ k, c (k + 1) ∈ f k) (n : ℕ) : dist (c 0) (c n) ≤ n * s := by
  calc dist (c 0) (c n) ≤ ∑ k ∈ range n, dist (c k) (c (k + 1)) := dist_le_range_sum_dist c n
    _ ≤ ∑ _k ∈ range n, s := sum_le_sum fun k _ => small k _ (into k) _ (out k)
    _ = n * s := by rw [sum_const, card_range, nsmul_eq_mul]
end far
end Stay
#print axioms Stay.no_neighbour_from_nowhere
#print axioms Stay.one_tie_survives
#print axioms Stay.parted_by_who_tells_them_apart
#print axioms Stay.handed_down
#print axioms Stay.reach_adds
#print axioms Stay.small_things_keep_the_far_far
