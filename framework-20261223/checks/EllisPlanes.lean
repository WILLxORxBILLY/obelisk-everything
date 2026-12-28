import Mathlib
/-! # How many charge planes a net has. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison. J e = the charge of the edge e, Q v = the place v; the start is these. Edge e joins the places a e and b e.
A sum of start items = c v (0 or 1) for each place and n e for each edge. Every finite net. -/
open Finset
namespace Planes
variable {P E V : Type*} [Fintype P] [DecidableEq P] [Fintype E] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
def at' (u w : P) : ZMod 2 := if u = w then 1 else 0
/-- the start of a net -/
structure Net (a b : E → P) (J : E → V) (Q : P → V) : Prop where
  sym : ∀ u v, B u v = B v u
  jj : ∀ e f, B (J e) (J f) = 0
  qq : ∀ u w, B (Q u) (Q w) = 0
  qj : ∀ u e, B (Q u) (J e) = at' u (a e) + at' u (b e)
variable {B} {a b : E → P} {J : E → V} {Q : P → V}
def total (J : E → V) (Q : P → V) (c : P → ZMod 2) (n : E → ZMod 2) : V := ∑ v, c v • Q v + ∑ e, n e • J e
/-- **1. An edge sees only whether its two places are taken alike.** -/
theorem edge_sees (h : Net B a b J Q) (c : P → ZMod 2) (n : E → ZMod 2) (e : E) : B (total J Q c n) (J e) = c (a e) + c (b e) := by
  simp only [total, map_add, LinearMap.add_apply, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, h.jj, h.qj, mul_zero, sum_const_zero, add_zero, mul_add, sum_add_distrib, at', mul_ite, mul_one, sum_ite_eq', mem_univ, if_true]
/-- **2. A place sees only how many of its edges are taken, by twos.** -/
theorem place_sees (h : Net B a b J Q) (c : P → ZMod 2) (n : E → ZMod 2) (v : P) : B (total J Q c n) (Q v) = ∑ e, n e * (at' v (a e) + at' v (b e)) := by
  simp only [total, map_add, LinearMap.add_apply, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul, h.qq, mul_zero, sum_const_zero, zero_add]
  exact sum_congr rfl fun e _ => by rw [h.sym, h.qj]
/-- **3. What no start item sees, on a connected net:** all places or none, and a closed set of edges. By F7 that is "neither". -/
theorem unseen_iff (h : Net B a b J Q) (conn : ∀ c : P → ZMod 2, (∀ e, c (a e) = c (b e)) → ∀ u w, c u = c w) (c : P → ZMod 2) (n : E → ZMod 2) :
    ((∀ e, B (total J Q c n) (J e) = 0) ∧ ∀ v, B (total J Q c n) (Q v) = 0) ↔ ((∀ u w, c u = c w) ∧ ∀ v, ∑ e, n e * (at' v (a e) + at' v (b e)) = 0) := by
  have t : ∀ x y : ZMod 2, x + y = 0 ↔ x = y := by decide
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨conn c fun e => (t _ _).1 (by rw [← edge_sees h c n e]; exact h1 e), fun v => by rw [← place_sees h c n v]; exact h2 v⟩
  · rintro ⟨h1, h2⟩
    exact ⟨fun e => by rw [edge_sees h]; exact (t _ _).2 (h1 _ _), fun v => by rw [place_sees h]; exact h2 v⟩
inductive Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (S : Set V) : V → Prop
  | start {w} : w ∈ S → Made B S w
  | fire {u v} : Made B S u → Made B S v → B u v = 1 → Made B S (u + v)
omit [Fintype P] [DecidableEq P] [Fintype E] in
/-- **4. Firing never makes what no start item sees.** So with the least start no loop is ever made alone, even or odd. -/
theorem never_made (self : ∀ x, B x x = 0) (S : Set V) (l : V) (h : ∀ s ∈ S, B l s = 0) (hl : l ∉ S) : ¬ Made B S l := by
  have all : ∀ w, Made B S w → B l w = 0 := by
    intro w m; induction m with
    | start hs => exact h _ hs
    | fire _ _ _ iu iv => rw [map_add, iu, iv, add_zero]
  intro m
  cases m with
  | start hs => exact hl hs
  | @fire u v mu mv b =>
    have := all v mv
    rw [map_add, LinearMap.add_apply, b, self] at this
    exact absurd this (by decide)
end Planes
#print axioms Planes.edge_sees
#print axioms Planes.place_sees
#print axioms Planes.unseen_iff
#print axioms Planes.never_made
