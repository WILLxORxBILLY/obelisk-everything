import Mathlib
/-! # A step is one act, and what moves is one cell. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 106.
B u v = 1: other, 0: silent. act u v = v + B u v u: what an act of u does to v. -/
open Finset
set_option linter.unusedSectionVars false
namespace Once
section meanings
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
def act (u v : V) : V := v + B u v • u
theorem back (self : ∀ v, B v v = 0) (u : V) : Function.Involutive (act B u) := fun v => by
  simp only [act, map_add, map_smul, self, smul_zero, add_zero]
  rw [add_assoc, twice, add_zero]
/-- **1. Two acts are none.** Let a step be the same act n times. If n is even, everything means what it meant before, so nobody can tell that a step was taken. If n is odd it is just one act. -/
theorem one_act_or_none (self : ∀ v, B v v = 0) (u : V) (n : ℕ) : (Even n → (act B u)^[n] = id) ∧ (Odd n → (act B u)^[n] = act B u) :=
  ⟨fun h => (back B self u).iterate_even h, fun h => (back B self u).iterate_odd h⟩
/-- **2. Three close by themselves.** Any three, each two other, in any world. What they are together, s, is silent to all three. So x + y is z and s, and no step can tell it from z. -/
theorem three_close_by_themselves (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (x y z : V) (xy : B x y = 1) (xz : B x z = 1) (yz : B y z = 1) : (B x (x + y + z) = 0 ∧ B y (x + y + z) = 0 ∧ B z (x + y + z) = 0) ∧ x + y = z + (x + y + z) := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
  · rw [map_add, map_add, self, xy, xz, zero_add, t]
  · rw [map_add, map_add, self, sym y x, xy, yz, add_zero, t]
  · rw [map_add, map_add, self, sym z x, sym z y, xz, yz, add_zero, t]
  · rw [show z + (x + y + z) = x + y + (z + z) by abel, twice, add_zero]
/-- **3. And only three do.** Let steps be each two other, and let x + y be told from the step z by no step at all. Then there is no fourth step. -/
theorem only_three_close (D : Set V) (other : ∀ u ∈ D, ∀ v ∈ D, u ≠ v → B u v = 1) (x y z : V) (hx : x ∈ D) (hy : y ∈ D) (hz : z ∈ D) (alike : ∀ v ∈ D, B v (x + y) = B v z) (v : V) (hv : v ∈ D) : v = x ∨ v = y ∨ v = z := by
  by_contra no
  push_neg at no
  have h := alike v hv
  rw [map_add, other v hv x hx no.1, other v hv y hy no.2.1, other v hv z hz no.2.2] at h
  exact absurd h (by decide)
/-- **4. If nothing picks the steps, what moves is one cell, and there are three.** V: all ways of what moves; only nothing is silent to all of them. D: its steps, at least one, each two other. After an act of any way the same steps are there. Then there are just two independent ways u and v: everything is 0, u, v or u + v, and the steps are u, v and u + v. No number is put in, neither of cells nor of directions. -/
theorem nothing_picks_the_steps (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (full : ∀ v, (∀ u, B u v = 0) → v = 0) (D : Set V) (some : D.Nonempty) (notnull : (0 : V) ∉ D) (other : ∀ u ∈ D, ∀ v ∈ D, u ≠ v → B u v = 1) (same : ∀ u, ∀ v ∈ D, act B u v ∈ D) : ∃ u v : V, B u v = 1 ∧ (∀ t : V, t = 0 ∨ t = u ∨ t = v ∨ t = u + v) ∧ D = {u, v, u + v} := by
  obtain ⟨v, hv⟩ := some
  have v0 : v ≠ 0 := fun e => notnull (e ▸ hv)
  obtain ⟨u, hu⟩ : ∃ u, B u v = 1 := by
    by_contra no; push_neg at no
    exact v0 (full v fun u => (bit _).resolve_right (no u))
  have step : ∀ t, B t v = 1 → v + t ∈ D := fun t ht => by have := same t v hv; rwa [act, ht, one_smul] at this
  have pair : ∀ t t', B t v = 1 → B t' v = 1 → t ≠ t' → B t t' = 1 := fun t t' h h' ne => by
    have k := other _ (step t h) _ (step t' h') fun e => ne (add_left_cancel e)
    simp only [map_add, LinearMap.add_apply, self, sym v t', h, h', zero_add] at k
    rcases bit (B t t') with z | z
    · rw [z] at k; exact absurd k (by decide)
    · exact z
  have small : ∀ w, B w v = 0 → w = 0 ∨ w = v := fun w hw => by
    by_contra no; push_neg at no
    have a := pair u (u + w) hu (by rw [map_add, LinearMap.add_apply, hu, hw, add_zero]) fun e => no.1 (by simpa using e.symm)
    have b := pair u (u + (v + w)) hu (by rw [map_add, LinearMap.add_apply, map_add, LinearMap.add_apply, hu, self, hw]; rfl) fun e => by
      have z : v + w = 0 := by simpa using e.symm
      exact no.2 (by rw [← add_zero w, ← twice v, ← add_assoc, add_comm w v, z, zero_add])
    rw [map_add, self, zero_add] at a
    rw [map_add, self, zero_add, map_add, hu, a] at b
    exact absurd b (by decide)
  have all : ∀ t : V, t = 0 ∨ t = u ∨ t = v ∨ t = u + v := fun t => by
    rcases bit (B t v) with h | h
    · rcases small t h with e | e
      · exact .inl e
      · exact .inr (.inr (.inl e))
    · have e : t = u + (u + t) := by rw [← add_assoc, twice, zero_add]
      rcases small (u + t) (by rw [map_add, LinearMap.add_apply, hu, h]; rfl) with k | k
      · exact .inr (.inl (by rw [e, k, add_zero]))
      · exact .inr (.inr (.inr (by rw [e, k])))
  have uv : u + v ∈ D := by rw [add_comm]; exact step u hu
  have hU : u ∈ D := by
    have h := same v _ uv
    rw [act, map_add, self, sym v u, hu, add_zero, one_smul, add_assoc, twice, add_zero] at h; exact h
  refine ⟨u, v, hu, all, Set.ext fun t => ⟨fun ht => ?_, ?_⟩⟩
  · rcases all t with e | e | e | e
    · exact absurd (e ▸ ht) notnull
    · exact .inl e
    · exact .inr (.inl e)
    · exact .inr (.inr e)
  · rintro (rfl | rfl | rfl) <;> assumption
end meanings
/-- **5. As many turns as steps.** Two different steps make one turn. With D directions there are D (D - 1) / 2. They are as many as the steps only for D = 3. -/
theorem as_many_turns_as_steps (D : ℕ) (h : 0 < D) : D.choose 2 = D ↔ D = 3 := by
  rw [Nat.choose_two_right]
  constructor
  · intro e
    have k : D * (D - 1) = 2 * D := by
      have := Nat.div_mul_cancel (Nat.even_mul_pred_self D).two_dvd
      omega
    have : D - 1 = 2 := Nat.eq_of_mul_eq_mul_left h (by rw [k, mul_comm])
    omega
  · rintro rfl; rfl
section words
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **6. A step that is taken for sure turns only signs.** x and y are made things, other to each other, so y x = -(x y). Go along y for sure: every x becomes y x y⁻¹, and y⁻¹ = -y. That is -x. So each way is what it was, but for its sign. -/
theorem a_sure_step_turns_signs (x y : R) (y2 : y * y = -1) (o : y * x = -(x * y)) : y * x * (-y) = -x := by
  rw [o, neg_mul_neg, mul_assoc, y2]; noncomm_ring
/-- **7. A step that is open.** One stays, and that counts 1, or one goes along y, and that counts c. What becomes of x: (1 + c y) x (1 - c y) is (1 - c²) x and 2 c times y x. -/
theorem an_open_step (x y : R) (c : ℝ) (y2 : y * y = -1) (o : x * y = -(y * x)) : (1 + c • y) * x * (1 - c • y) = (1 - c ^ 2) • x + (2 * c) • (y * x) := by
  have yxy : y * x * y = x := by rw [mul_assoc, o, mul_neg, ← mul_assoc, y2]; noncomm_ring
  have e : (1 + c • y) * x * (1 - c • y) = x - c • (x * y) + c • (y * x) - (c * c) • (y * x * y) := by
    simp only [add_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add]; module
  rw [e, yxy, o]; module
/-- **8. It is one act just if each way counts once.** What is left of x itself is nothing just when c is 1 or -1. Then x has become y x and nothing else: x + y in meaning, as by one act of the core. -/
theorem one_act_is_each_way_once [Nontrivial R] (x y : R) (c : ℝ) (x2 : x * x = -1) (y2 : y * y = -1) (o : x * y = -(y * x)) : (1 + c • y) * x * (1 - c • y) = (2 * c) • (y * x) ↔ c = 1 ∨ c = -1 := by
  have x0 : x ≠ 0 := fun e => by rw [e, mul_zero] at x2; exact one_ne_zero (neg_eq_zero.1 x2.symm)
  rw [an_open_step x y c y2 o, add_left_eq_self, smul_eq_zero, or_iff_left x0]
  constructor
  · intro h
    have : (c - 1) * (c + 1) = 0 := by linarith
    rcases mul_eq_zero.1 this with k | k
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num
/-- **9. A whole round, with any number D of ways.** S: all steps together. They are made and each two other, so S S = -D and S x + x S = -2 for each step x. Stay, and that counts 1, or go any way, and each counts c. What becomes of x: a part of x, a part of every step alike, and the turns of x by the others. -/
theorem a_round_of_any_number (S x : R) (D c : ℝ) (S2 : S * S = -(D • (1 : R))) (pair : S * x + x * S = -((2 : ℝ) • (1 : R))) : (1 + c • S) * x * (1 - c • S) = (1 - D * c ^ 2) • x + (2 * c ^ 2) • S + c • (S * x - x * S) := by
  have h : S * x * S = D • x - (2 : ℝ) • S := by
    rw [eq_sub_of_add_eq pair, sub_mul, mul_assoc, S2, neg_mul, smul_mul_assoc, one_mul, mul_neg, mul_smul_comm, mul_one]; abel
  have e : (1 + c • S) * x * (1 - c • S) = x + c • (S * x) - c • (x * S) - (c * c) • (S * x * S) := by
    simp only [add_mul, mul_sub, one_mul, mul_one, smul_mul_assoc, mul_smul_comm, smul_add]; module
  rw [e, h]; module
/-- **10. A whole round in one cell.** Three steps that close: x y = z, y z = x, z x = y. Here the turns of x are steps themselves, so they can make up for the rest. -/
theorem a_round_in_one_cell (x y z : R) (c : ℝ) (x2 : x * x = -1) (y2 : y * y = -1) (z2 : z * z = -1) (xy : x * y = z) (yz : y * z = x) (zx : z * x = y) (yx : y * x = -z) (zy : z * y = -x) (xz : x * z = -y) : (1 + c • (x + y + z)) * x * (1 - c • (x + y + z)) = (1 - c ^ 2) • x + (2 * c ^ 2 + 2 * c) • y + (2 * c ^ 2 - 2 * c) • z := by
  have S2 : (x + y + z) * (x + y + z) = -((3 : ℝ) • (1 : R)) := by
    simp only [add_mul, mul_add, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
  have pair : (x + y + z) * x + x * (x + y + z) = -((2 : ℝ) • (1 : R)) := by
    simp only [add_mul, mul_add, x2, xy, zx, yx, xz]; module
  rw [a_round_of_any_number _ x 3 c S2 pair]
  simp only [add_mul, mul_add, x2, xy, zx, yx, xz]; module
/-- **11. So each way counts once.** After the round x is one single step again, so at least two of the three shares are nothing, just if c is 0, 1 or -1. For c = 1 x has become y, and so y has become z and z has become x. -/
theorem each_way_counts_once (c : ℝ) : ((2 * c ^ 2 + 2 * c = 0 ∧ 2 * c ^ 2 - 2 * c = 0) ∨ (1 - c ^ 2 = 0 ∧ 2 * c ^ 2 - 2 * c = 0) ∨ (1 - c ^ 2 = 0 ∧ 2 * c ^ 2 + 2 * c = 0)) ↔ c = 0 ∨ c = 1 ∨ c = -1 := by
  constructor
  · rintro (⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩)
    · left; linarith
    · right; left; nlinarith
    · right; right; nlinarith
  · rintro (rfl | rfl | rfl) <;> norm_num
/-- **12. Once round is a minus.** Four such steps along y make -1 and not 1, up to size. And three whole rounds make -1 too. So who is turned round once comes back with a minus. -/
theorem once_round_is_a_minus (x y z : R) (x2 : x * x = -1) (y2 : y * y = -1) (z2 : z * z = -1) (xy : x * y = z) (yz : y * z = x) (zx : z * x = y) (yx : y * x = -z) (zy : z * y = -x) (xz : x * z = -y) : (1 + y) * (1 + y) * ((1 + y) * (1 + y)) = -((4 : ℝ) • (1 : R)) ∧ (1 + (x + y + z)) * (1 + (x + y + z)) * (1 + (x + y + z)) = -((8 : ℝ) • (1 : R)) := by
  have a : (1 + y) * (1 + y) = (2 : ℝ) • y := by simp only [add_mul, mul_add, one_mul, mul_one, y2]; module
  have b : (1 + (x + y + z)) * (1 + (x + y + z)) = -((2 : ℝ) • (1 : R)) + (2 : ℝ) • (x + y + z) := by
    simp only [add_mul, mul_add, one_mul, mul_one, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
  constructor
  · rw [a, smul_mul_smul_comm, y2]; module
  · rw [b]; simp only [add_mul, mul_add, one_mul, mul_one, neg_mul, smul_mul_assoc, smul_add, x2, y2, z2, xy, yz, zx, yx, zy, xz]; module
end words
end Once
#print axioms Once.one_act_or_none
#print axioms Once.three_close_by_themselves
#print axioms Once.only_three_close
#print axioms Once.nothing_picks_the_steps
#print axioms Once.as_many_turns_as_steps
#print axioms Once.a_sure_step_turns_signs
#print axioms Once.an_open_step
#print axioms Once.one_act_is_each_way_once
#print axioms Once.a_round_of_any_number
#print axioms Once.a_round_in_one_cell
#print axioms Once.each_way_counts_once
#print axioms Once.once_round_is_a_minus
