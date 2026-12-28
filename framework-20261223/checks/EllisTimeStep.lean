import Mathlib
/-! # The step of a whole cell. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, T a = the turn by a (F18). Any number of charge planes. Nothing here lists cases of profiles. -/
namespace Step
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- A cell: four places p, an edge e i j for each pair. The last two lines are proved for every cell in `Meet.loop`. -/
structure Cell where
  p : Fin 4 → V
  e : Fin 4 → Fin 4 → V
  two : ∀ i j, e i j = e j i
  ends : ∀ i j, i ≠ j → ∀ k, B (e i j) (p k) = if k = i ∨ k = j then 1 else 0
  meet : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → B (e i j) (e i k) = 0
  cross : ∀ i j k l, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l → B (e i j) (e k l) = 1
  loop : ∀ i j k l, i ≠ j → i ≠ k → i ≠ l → j ≠ k → j ≠ l → k ≠ l → e i j + e i k + e j k = p l
def T (a x : V) : V := x + B a x • a
variable {B}
theorem dbl (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
theorem T_add (a x y : V) : T B a (x + y) = T B a x + T B a y := by unfold T; rw [map_add, add_smul]; abel
theorem T_other {a x : V} (h : B a x = 1) : T B a x = x + a := by unfold T; rw [h, one_smul]
theorem T_silent {a x : V} (h : B a x = 0) : T B a x = x := by unfold T; rw [h, zero_smul, add_zero]
section cell
variable (sym : ∀ u v, B u v = B v u) (self : ∀ u, B u u = 0) (c : Cell B) (i j k l : Fin 4) (ij : i ≠ j) (ik : i ≠ k) (il : i ≠ l) (jk : j ≠ k) (jl : j ≠ l) (kl : k ≠ l)
include ij ik il jk jl kl
/-- **1. What two opposite edges make is other to all four places.** -/
theorem sees_all_places (m : Fin 4) : B (c.e i j + c.e k l) (c.p m) = 1 := by
  rw [map_add, LinearMap.add_apply, c.ends _ _ ij, c.ends _ _ kl]; revert i j k l m; decide
include sym self in
/-- **2. The step keeps all six edges.** It exchanges the two that fired, and leaves the other four. -/
theorem same_six_edges : T B (c.e i j + c.e k l) (c.e i j) = c.e k l ∧ T B (c.e i j + c.e k l) (c.e k l) = c.e i j ∧
    T B (c.e i j + c.e k l) (c.e i k) = c.e i k ∧ T B (c.e i j + c.e k l) (c.e i l) = c.e i l ∧ T B (c.e i j + c.e k l) (c.e j k) = c.e j k ∧ T B (c.e i j + c.e k l) (c.e j l) = c.e j l := by
  have x := c.cross i j k l ij ik il jk jl kl
  have m1 := c.meet i j k ij ik jk
  have m2 := c.meet i j l ij il jl
  have m3 : B (c.e i j) (c.e j k) = 0 := by rw [c.two i j]; exact c.meet j i k ij.symm jk ik
  have m4 : B (c.e i j) (c.e j l) = 0 := by rw [c.two i j]; exact c.meet j i l ij.symm jl il
  have m5 : B (c.e k l) (c.e i k) = 0 := by rw [c.two i k]; exact c.meet k l i kl ik.symm il.symm
  have m6 : B (c.e k l) (c.e i l) = 0 := by rw [c.two k l, c.two i l]; exact c.meet l k i kl.symm il.symm ik.symm
  have m7 : B (c.e k l) (c.e j k) = 0 := by rw [c.two j k]; exact c.meet k l j kl jk.symm jl.symm
  have m8 : B (c.e k l) (c.e j l) = 0 := by rw [c.two k l, c.two j l]; exact c.meet l k j kl.symm jl.symm jk.symm
  refine ⟨?_, ?_, T_silent (by rw [map_add, LinearMap.add_apply, m1, m5, add_zero]), T_silent (by rw [map_add, LinearMap.add_apply, m2, m6, add_zero]),
    T_silent (by rw [map_add, LinearMap.add_apply, m3, m7, add_zero]), T_silent (by rw [map_add, LinearMap.add_apply, m4, m8, add_zero])⟩
  · rw [T_other (by rw [map_add, LinearMap.add_apply, self, sym, x, zero_add]), ← add_assoc, dbl, zero_add]
  · rw [T_other (by rw [map_add, LinearMap.add_apply, self, x, add_zero]), add_comm (c.e i j), ← add_assoc, dbl, zero_add]
/-- **3. The next places are the corners.** A place is the three edges round a face. The step takes it to the three edges that meet at a corner. -/
theorem next_place_is_a_corner : T B (c.e i j + c.e k l) (c.p l) = c.e k i + c.e k j + c.e k l := by
  rw [T_other (sees_all_places c i j k l ij ik il jk jl kl l), ← c.loop i j k l ij ik il jk jl kl, c.two k i, c.two k j]
  calc c.e i j + c.e i k + c.e j k + (c.e i j + c.e k l) = (c.e i j + c.e i j) + (c.e i k + c.e j k + c.e k l) := by abel
    _ = _ := by rw [dbl, zero_add]
/-- **4. Whichever pair of opposite edges fires, the same corner comes out,** each time from another place -/
theorem whichever_pair : T B (c.e i j + c.e k l) (c.p l) = T B (c.e i l + c.e k j) (c.p j) ∧ T B (c.e i j + c.e k l) (c.p l) = T B (c.e l j + c.e k i) (c.p i) := by
  rw [next_place_is_a_corner c i j k l ij ik il jk jl kl, next_place_is_a_corner c i l k j il ik ij kl.symm jl.symm jk.symm, next_place_is_a_corner c l j k i jl.symm kl.symm il.symm jk ij.symm ik.symm]
  constructor <;> abel
/-- **5. The law is kept.** After any turn, the three turned edges round a triangle add up to the turned place. -/
theorem law_is_kept (a : V) : T B a (c.e i j) + T B a (c.e i k) + T B a (c.e j k) = T B a (c.p l) := by
  rw [← T_add, ← T_add, c.loop i j k l ij ik il jk jl kl]
end cell
/-- **6. The same step leads back,** at once -/
theorem back_at_once (self : ∀ u, B u u = 0) (a x : V) : T B a (T B a x) = x := by
  unfold T; rw [map_add, map_smul, self, smul_zero, add_zero, add_assoc, dbl, add_zero]
/-- **7. No comparison is changed.** So nothing inside a cell tells it from the next one. -/
theorem no_comparison_changes (sym : ∀ u v, B u v = B v u) (self : ∀ u, B u u = 0) (a u v : V) : B (T B a u) (T B a v) = B u v := by
  unfold T; simp only [map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, self, mul_zero, add_zero, sym u a]
  have : ∀ x y z : ZMod 2, z + x * y + y * x = z := by decide
  exact this _ _ _
/-- the crossing (F19): to turn first and then act with the turned actor, is to act first and then turn -/
theorem crossing (sym : ∀ u v, B u v = B v u) (self : ∀ u, B u u = 0) (a b x : V) : T B (T B a b) (T B a x) = T B a (T B b x) := by
  have h := no_comparison_changes sym self a b x
  have s : ∀ (t : ZMod 2) (y : V), T B a (t • y) = t • T B a y := by intro t y; unfold T; rw [map_smul, smul_add, smul_eq_mul, mul_smul]
  calc T B (T B a b) (T B a x) = T B a x + B (T B a b) (T B a x) • T B a b := rfl
    _ = T B a x + T B a (B b x • b) := by rw [h, s]
    _ = T B a (x + B b x • b) := (T_add a x _).symm
/-- **8. Three rounds of two other turns lead back,** in every frame -/
theorem three_rounds (sym : ∀ u v, B u v = B v u) (self : ∀ u, B u u = 0) (a b : V) (h : B a b = 1) (x : V) : T B a (T B b (T B a (T B b (T B a (T B b x))))) = x := by
  have h' : B b a = 1 := by rw [sym]; exact h
  have ab : T B a b = b + a := T_other h
  have ba : T B b a = b + a := by rw [T_other h', add_comm]
  have braid : ∀ y, T B a (T B b (T B a y)) = T B b (T B a (T B b y)) := by
    intro y
    rw [← crossing sym self a b (T B a y), back_at_once self, ab, ← crossing sym self b a (T B b y), back_at_once self, ba]
  rw [braid, back_at_once self, back_at_once self, back_at_once self]
end Step
#print axioms Step.same_six_edges
#print axioms Step.next_place_is_a_corner
#print axioms Step.whichever_pair
#print axioms Step.law_is_kept
#print axioms Step.no_comparison_changes
#print axioms Step.three_rounds
