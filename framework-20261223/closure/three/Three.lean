import Mathlib
/-! # One or three, never two and never four. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 105.
B u v = 1: other, 0: silent. Steps are acts. An act of u takes v to v + B u v u: if they are other, to u + v. A mass is something that is other to all steps (Pusey session, step 502). -/
open Finset
set_option linter.unusedSectionVars false
namespace Three
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
section steps
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
/-- what an act of u does to v -/
def act (u v : V) : V := v + B u v • u
/-- **1. Just three.** Steps in different directions are other to each other. After a step the same steps are there: a step turned by a step is a step. If there are two different ones, x and y, there are just three: x, y and x + y. Never two, never four. (The Finster session has it from "x + y is a direction again".) -/
theorem just_three (D : Set V) (sym : ∀ u v, B u v = B v u) (other : ∀ u ∈ D, ∀ v ∈ D, u ≠ v → B u v = 1) (same : ∀ u ∈ D, ∀ v ∈ D, act B u v ∈ D) (x y : V) (hx : x ∈ D) (hy : y ∈ D) (ne : x ≠ y) : D = {x, y, x + y} ∧ x + y ≠ x ∧ x + y ≠ y := by
  have o : B y x = 1 := other y hy x hx (Ne.symm ne)
  have o' : B x y = 1 := by rw [sym]; exact o
  have z : x + y ∈ D := by have := same y hy x hx; rwa [act, o, one_smul] at this
  have y0 : y ≠ 0 := fun e => by rw [e, map_zero] at o'; exact zero_ne_one o'
  have x0 : x ≠ 0 := fun e => by rw [e, map_zero] at o; exact zero_ne_one o
  refine ⟨Set.ext fun v => ⟨fun hv => ?_, ?_⟩, fun e => y0 (by simpa using e), fun e => x0 (by simpa using e)⟩
  · by_contra no
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or] at no
    have a := other v hv x hx no.1
    have b := other v hv y hy no.2.1
    have c := other v hv _ z no.2.2
    rw [map_add, a, b] at c; exact absurd c (by decide)
  · rintro (rfl | rfl | rfl) <;> assumption
/-- **2. In one cell it is all or nothing.** The ways of one cell are x, y and x + y. Let some of them be steps, and let the ways of the cell act. If after each act the same steps are there, and there is a step at all, then all three are steps. So neither one nor two can be picked. -/
theorem all_or_none (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (x y : V) (o : B x y = 1) (D : Set V) (ways : D ⊆ {x, y, x + y}) (same : ∀ u ∈ ({x, y, x + y} : Set V), ∀ v ∈ D, act B u v ∈ D) (some : D.Nonempty) : D = {x, y, x + y} := by
  have o' : B y x = 1 := by rw [sym]; exact o
  have xz : B x (x + y) = 1 := by rw [map_add, self, o, zero_add]
  have yz : B y (x + y) = 1 := by rw [map_add, self, o', add_zero]
  have X : x ∈ ({x, y, x + y} : Set V) := by simp
  have Y : y ∈ ({x, y, x + y} : Set V) := by simp
  have t1 : x + y + x = y := by rw [add_right_comm, twice, zero_add]
  have t2 : x + y + y = x := by rw [add_assoc, twice, add_zero]
  have hx : x ∈ D → x ∈ D ∧ y ∈ D ∧ x + y ∈ D := fun h => by
    have z : x + y ∈ D := by have := same y Y x h; rwa [act, o', one_smul] at this
    exact ⟨h, by have := same x X _ z; rwa [act, xz, one_smul, t1] at this, z⟩
  have all : x ∈ D ∧ y ∈ D ∧ x + y ∈ D := by
    obtain ⟨v, hv⟩ := some
    rcases ways hv with rfl | rfl | h
    · exact hx hv
    · exact hx (by have h1 := same x X _ hv; rw [act, o, one_smul, add_comm] at h1; have h2 := same v Y _ h1; rwa [act, yz, one_smul, t2] at h2)
    · rw [Set.mem_singleton_iff] at h; subst h; exact hx (by have h2 := same y Y _ hv; rwa [act, yz, one_smul, t2] at h2)
  exact Set.Subset.antisymm ways (by rintro v (rfl | rfl | rfl); exacts [all.1, all.2.1, all.2.2])
/-- **3. Never other to all three.** Whatever m is, in any world: it is other to none of x, y, x + y, or to just two. So what has these three steps can never get a mass. -/
theorem no_mass_ever (x y m : V) : ¬ (B m x = 1 ∧ B m y = 1 ∧ B m (x + y) = 1) := fun ⟨a, b, c⟩ => by
  rw [map_add, a, b] at c; exact absurd c (by decide)
/-- **4. When a mass is possible.** Any number of steps, each two other, in any world in which only nothing is silent to everything. Then something is other to all of them, so a mass is possible, or else their number is odd and all of them together are nothing. Never both. So light that can never get a mass needs an odd number of directions, 3, 5, 7 ..., and steps that close. -/
theorem when_a_mass_is_possible {ι : Type*} [Fintype ι] [DecidableEq ι] (self : ∀ v, B v v = 0) (full : ∀ v, (∀ u, B u v = 0) → v = 0) (x : ι → V) (other : ∀ i j, i ≠ j → B (x i) (x j) = 1) : (∃ m, ∀ i, B m (x i) = 1) ↔ ¬ (Odd (Fintype.card ι) ∧ ∑ i, x i = 0) := by
  constructor
  · rintro ⟨m, hm⟩ ⟨odd, z⟩
    have h : B m (∑ i, x i) = (Fintype.card ι : ZMod 2) := by rw [map_sum, sum_congr rfl fun i _ => hm i]; simp
    rw [z, map_zero, ZMod.eq_one_iff_odd.2 odd] at h
    exact zero_ne_one h
  · intro no
    by_contra none
    let φ : V →ₗ[ZMod 2] (ι → ZMod 2) := LinearMap.pi fun i => B.flip (x i)
    have out : (fun _ => 1 : ι → ZMod 2) ∉ LinearMap.range φ := fun ⟨m, hm⟩ => none ⟨m, fun i => congrFun hm i⟩
    obtain ⟨f, f1, hf⟩ := Submodule.exists_dual_map_eq_bot_of_nmem out inferInstance
    have f1' : f (fun _ => 1) = 1 := (bit _).resolve_left f1
    have ker : ∀ m, f (φ m) = 0 := fun m => by
      have : f (φ m) ∈ (LinearMap.range φ).map f := ⟨φ m, ⟨m, rfl⟩, rfl⟩
      rwa [hf, Submodule.mem_bot] at this
    let w : ι → ZMod 2 := fun i => f (Pi.single i 1)
    have ev : ∀ g : ι → ZMod 2, f g = ∑ i, g i * w i := fun g => by
      conv_lhs => rw [← Finset.univ_sum_single g]
      rw [map_sum]; refine sum_congr rfl fun i _ => ?_
      rw [show (Pi.single i (g i) : ι → ZMod 2) = g i • Pi.single i 1 by rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul, smul_eq_mul]
    have z : ∑ i, w i • x i = 0 := full _ fun u => by
      have := ker u; rw [ev] at this
      rw [map_sum, ← this]; exact sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]; rfl
    have s1 : ∑ i, w i = 1 := by rw [ev] at f1'; simpa using f1'
    have all : ∀ j, w j = 1 := fun j => by
      have h : B (x j) (∑ i, w i • x i) = 0 := by rw [z, map_zero]
      rw [map_sum, ← Finset.add_sum_erase _ _ (mem_univ j), map_smul, self, smul_zero, zero_add, sum_congr rfl (g := w) fun i hi => by rw [map_smul, other j i (Ne.symm (ne_of_mem_erase hi)), smul_eq_mul, mul_one]] at h
      rw [← Finset.add_sum_erase _ _ (mem_univ j), h, add_zero] at s1; exact s1
    refine no ⟨ZMod.eq_one_iff_odd.1 ?_, ?_⟩
    · rw [sum_congr rfl fun i _ => all i] at s1; simpa using s1
    · rw [← z]; exact sum_congr rfl fun i _ => by rw [all, one_smul]
/-- **5. A mass is other to what is kept.** Let the three steps together be something kept, k (run 98: the sure corner and the kept thing). What is other to all three is other to k. So what leaves alone what is kept gets no mass. -/
theorem a_mass_undoes_what_is_kept (x y z k m : V) (close : x + y + z = k) (a : B m x = 1) (b : B m y = 1) (c : B m z = 1) : B m k = 1 := by
  rw [← close, map_add, map_add, a, b, c]; decide
end steps
section lengths
variable {R : Type*} [Ring R] [Algebra ℝ R]
/-- **6. Why steps in different directions are other.** x and y are made, so they square to -1. A walk of p along x and q along y has the square -(p² + q²) for all p and q, as by Pythagoras, just when x and y change places with a minus, so when they are other. (One way round: Pusey session, squares_add.) -/
theorem pythagoras (x y : R) (x2 : x * x = -1) (y2 : y * y = -1) : (∀ p q : ℝ, (p • x + q • y) * (p • x + q • y) = (-(p ^ 2 + q ^ 2)) • (1 : R)) ↔ y * x = -(x * y) := by
  constructor
  · intro h
    have k := h 1 1
    simp only [one_smul, add_mul, mul_add, x2, y2] at k
    have e : x * y + y * x = 0 := by
      have : -1 + y * x + (x * y + -1) = (-(1 ^ 2 + 1 ^ 2) : ℝ) • (1 : R) := k
      have t : (-(1 ^ 2 + 1 ^ 2) : ℝ) • (1 : R) = -1 + -1 := by rw [show (-(1 ^ 2 + 1 ^ 2) : ℝ) = -1 + -1 by norm_num, add_smul, neg_one_smul]
      rw [t] at this
      have := congrArg (fun r => r + 1 + 1) this
      simpa [add_comm, add_left_comm, add_assoc] using this
    exact (neg_eq_of_add_eq_zero_right e).symm
  · intro o p q
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, x2, y2, o]; module
end lengths
end Three
#print axioms Three.just_three
#print axioms Three.all_or_none
#print axioms Three.no_mass_ever
#print axioms Three.when_a_mass_is_possible
#print axioms Three.a_mass_undoes_what_is_kept
#print axioms Three.pythagoras
