import Mathlib
/-! # Bare places and the law are factors of one total (F19). Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison. `layer a` = the turns by every item of the silent list a (F18; no order needed, `Switch.any_order`).
Nothing here removes an item or says that a step happens. These are equations between transformations. -/
open Finset
namespace Crossing
variable {I K V : Type*} [Fintype I] [Fintype K] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem two (v : V) : v + v = 0 := by rw [← two_smul (ZMod 2) v, show (2 : ZMod 2) = 0 from rfl, zero_smul]
def layer (a : I → V) (w : V) : V := w + ∑ i, B (a i) w • a i
/-- a layer keeps every comparison -/
theorem keeps (sym : ∀ u v, B u v = B v u) (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (x y : V) :
    B (layer B a x) (layer B a y) = B x y := by
  have h : ∀ i, B (a i) (layer B a y) = B (a i) y := fun i => by simp [layer, silent]
  have e : B (layer B a x) (layer B a y) = B x (layer B a y) + ∑ i, B (a i) x * B (a i) y := by
    conv_lhs => rw [layer]
    simp only [map_add, map_sum, map_smul, LinearMap.add_apply, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul, h]
  have f : B x (layer B a y) = B x y + ∑ i, B (a i) x * B (a i) y := by
    simp only [layer, map_add, map_sum, map_smul, smul_eq_mul]
    congr 1; exact sum_congr rfl fun i _ => by rw [sym x, mul_comm]
  rw [e, f, add_assoc, two, add_zero]
/-- a layer keeps fusion -/
theorem layer_sum (a : I → V) (w : V) (c : K → ZMod 2) (f : K → V) :
    layer B a (w + ∑ k, c k • f k) = layer B a w + ∑ k, c k • layer B a (f k) := by
  have e : ∀ i, B (a i) (w + ∑ k, c k • f k) • a i = B (a i) w • a i + ∑ k, c k • (B (a i) (f k) • a i) := fun i => by
    rw [map_add, map_sum, add_smul, sum_smul]
    congr 1; exact sum_congr rfl fun k _ => by rw [map_smul, smul_eq_mul, mul_smul]
  have r : ∑ i, ∑ k, c k • (B (a i) (f k) • a i) = ∑ k, c k • ∑ i, B (a i) (f k) • a i := by
    rw [sum_comm]; exact sum_congr rfl fun k _ => (smul_sum).symm
  simp only [layer, e, smul_add, sum_add_distrib, r]; abel
/-- **1. F19 for whole lists:** T_a T_b = T_(T_a b) T_a. Passing the list a through the list b changes the factors and keeps the total. -/
theorem crossing (sym : ∀ u v, B u v = B v u) (a : I → V) (silent : ∀ i j, B (a i) (a j) = 0) (b : K → V) (w : V) :
    layer B a (layer B b w) = layer B (fun k => layer B a (b k)) (layer B a w) := by
  have h : ∀ k, B (layer B a (b k)) (layer B a w) = B (b k) w := fun k => keeps B sym a silent _ _
  calc layer B a (layer B b w) = layer B a w + ∑ k, B (b k) w • layer B a (b k) := layer_sum B a w _ _
    _ = layer B a w + ∑ k, B (layer B a (b k)) (layer B a w) • layer B a (b k) := by simp only [h]
/-- the factors after one, two and three crossings; with a = the lines and b = the places, these are Q1, J2 and Q3 of `Switch.lean` -/
def b1 (a : I → V) (b : K → V) : K → V := fun k => layer B a (b k)
def a2 (a : I → V) (b : K → V) : I → V := fun i => layer B (b1 B a b) (a i)
def b3 (a : I → V) (b : K → V) : K → V := fun k => layer B (a2 B a b) (b1 B a b k)
/-- **2. The bare places and the places with their gain are factors of one and the same total** -/
theorem same_total (sym : ∀ u v, B u v = B v u) (a : I → V) (b : K → V) (ha : ∀ i j, B (a i) (a j) = 0) (hb : ∀ k l, B (b k) (b l) = 0) (w : V) :
    layer B a (layer B b w) = layer B (b3 B a b) (layer B (a2 B a b) w) := by
  have h1 : ∀ k l, B (b1 B a b k) (b1 B a b l) = 0 := fun k l => (keeps B sym a ha _ _).trans (hb k l)
  have h2 : ∀ i j, B (a2 B a b i) (a2 B a b j) = 0 := fun i j => (keeps B sym (b1 B a b) h1 _ _).trans (ha i j)
  rw [crossing B sym a ha b w]
  show layer B (b1 B a b) (layer B a w) = _
  rw [crossing B sym (b1 B a b) h1 a w]
  show layer B (a2 B a b) (layer B (b1 B a b) w) = _
  exact crossing B sym (a2 B a b) h2 (b1 B a b) w
end Crossing
#print axioms Crossing.keeps
#print axioms Crossing.layer_sum
#print axioms Crossing.crossing
#print axioms Crossing.same_total
