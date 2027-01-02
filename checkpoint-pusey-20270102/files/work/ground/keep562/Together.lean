import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
/-! # Light turns two charges together. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 562)
G says which places a link joins. What is on the links ends where the charges are: Gᵀ l = q (`Joined.ends_stay`). w is the rest state, Gᵀ G w = q (`PushPull.links`).
1. `light_splits`  what is on the links is the rest state for these charges and a part with no ends, and squares add. So what light has is the cost of the charges, and what its free part has.
2. `free_part`     two ways to have the charges, with the same free part: what light has differs just by the cost. So the free part does not see the charges.
3. `cost_of_two`   with charges at x and y the cost holds a part that hangs on both, a K x y.
4. `not_apart`     if each way (x, y) is turned by its own T x y, and that were a turn of the one thing and a turn of the other, then T x y T x' y' = T x y' T x' y. `tied`: so if K x y + K x' y' is not K x y' + K x' y, for a rate small enough not to go round, the two are turned together and not each by itself. -/
open Matrix
namespace Together
variable {P L : Type*} [Fintype P] [Fintype L]
theorem light_splits (G : Matrix L P ℝ) {q w : P → ℝ} (rest : Gᵀ *ᵥ G *ᵥ w = q) (l : L → ℝ) (ends : Gᵀ *ᵥ l = q) : Gᵀ *ᵥ (l - G *ᵥ w) = 0 ∧ l ⬝ᵥ l = (G *ᵥ w) ⬝ᵥ (G *ᵥ w) + (l - G *ᵥ w) ⬝ᵥ (l - G *ᵥ w) := by
  have z : Gᵀ *ᵥ (l - G *ᵥ w) = 0 := by rw [mulVec_sub, ends, rest, sub_self]
  refine ⟨z, ?_⟩
  have c : (l - G *ᵥ w) ⬝ᵥ (G *ᵥ w) = 0 := by rw [dotProduct_mulVec, ← mulVec_transpose, z, zero_dotProduct]
  have e : l ⬝ᵥ l = (G *ᵥ w + (l - G *ᵥ w)) ⬝ᵥ (G *ᵥ w + (l - G *ᵥ w)) := by rw [add_sub_cancel]
  rw [e, add_dotProduct, dotProduct_add, dotProduct_add, c, dotProduct_comm (G *ᵥ w) (l - G *ᵥ w), c]; ring
theorem free_part (G : Matrix L P ℝ) {q w : P → ℝ} (rest : Gᵀ *ᵥ G *ᵥ w = q) (f : L → ℝ) (free : Gᵀ *ᵥ f = 0) : (G *ᵥ w + f) ⬝ᵥ (G *ᵥ w + f) / 2 - f ⬝ᵥ f / 2 = q ⬝ᵥ w / 2 := by
  have h := (light_splits G rest (G *ᵥ w + f) (by rw [mulVec_add, rest, free, add_zero])).2
  have g : (G *ᵥ w) ⬝ᵥ (G *ᵥ w) = q ⬝ᵥ w := by rw [dotProduct_mulVec, ← mulVec_transpose, rest]
  rw [add_sub_cancel_left, g] at h
  rw [h]; ring
/-- K x y: what ends at x by the rest state of a charge at y. Charges a at x and b at y -/
theorem cost_of_two [DecidableEq P] (K : P → P → ℝ) (sym : ∀ x y, K x y = K y x) (a b : ℝ) (x y : P) :
    (∑ u, (Pi.single x a + Pi.single y b : P → ℝ) u * ∑ v, K u v * (Pi.single x a + Pi.single y b : P → ℝ) v) / 2 = a ^ 2 * K x x / 2 + b ^ 2 * K y y / 2 + a * b * K x y := by
  have inner : ∀ u, ∑ v, K u v * (Pi.single x a + Pi.single y b : P → ℝ) v = K u x * a + K u y * b := fun u => by
    simp [mul_add, Finset.sum_add_distrib, Pi.single_apply]
  simp only [inner, Pi.add_apply, add_mul, Finset.sum_add_distrib]
  simp only [Pi.single_apply, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  rw [sym y x]; ring
theorem not_apart {X Y : Type*} (T : X → Y → ℂ) (A : X → ℂ) (B : Y → ℂ) (h : ∀ x y, T x y = A x * B y) (x x' : X) (y y' : Y) : T x y * T x' y' = T x y' * T x' y := by
  rw [h, h, h, h]; ring
theorem tied {X Y : Type*} (c : X → Y → ℝ) (x x' : X) (y y' : Y) (differ : c x y + c x' y' - c x y' - c x' y ≠ 0) : ¬ ∃ (A : X → ℝ) (B : Y → ℝ), ∀ x y, c x y = A x + B y := by
  rintro ⟨A, B, h⟩; apply differ; rw [h, h, h, h]; ring
end Together
#print axioms Together.light_splits
#print axioms Together.free_part
#print axioms Together.cost_of_two
#print axioms Together.not_apart
#print axioms Together.tied
