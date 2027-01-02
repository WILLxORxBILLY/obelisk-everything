import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Matrix.Mul
import Mathlib.Tactic
/-! # Light on a net. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 526)
Numbers on places, links, squares and cubes: p, l, s, c. Each passes on to what it borders and to what borders it, and what the one gets the other gives. G says which places a link joins, R which links go round a square, K which squares bound a cube. The ends of what goes round are nothing: R G = 0, K R = 0.
The round of all ways takes (p, l, s, c) to (p', l', s', c') as written in `Round`.
1. `light_stays`  if at first there is nothing on places and cubes, what is on the links has no ends (Gᵀ l = 0) and what is on the squares has none (K s = 0), then all that is so after the round. What is left is Maxwell's law without charges: the links change by what goes round on the squares, and the squares by what goes round on the links.
2. `nothing_lost` the sum of all squares of l and s stays.
3. `no_heat`      what is passed on once more, back and forth, is undone by the round with the signs turned: the round can be undone. -/
open Matrix
namespace Light
variable {P L S C : Type*} [Fintype P] [Fintype L] [Fintype S] [Fintype C]
structure Round (G : Matrix L P ℝ) (R : Matrix S L ℝ) (K : Matrix C S ℝ) (p p' : P → ℝ) (l l' : L → ℝ) (s s' : S → ℝ) (c c' : C → ℝ) : Prop where
  place : p' - p = -(Gᵀ *ᵥ (l' + l))
  link : l' - l = G *ᵥ (p' + p) - Rᵀ *ᵥ (s' + s)
  square : s' - s = R *ᵥ (l' + l) - Kᵀ *ᵥ (c' + c)
  cube : c' - c = K *ᵥ (s' + s)
theorem goes_out {A B : Type*} [Fintype A] [Fintype B] (M : Matrix B A ℝ) (x : A → ℝ) (h : x = -(Mᵀ *ᵥ M *ᵥ x)) : x = 0 := by
  have a : x ⬝ᵥ x = -((M *ᵥ x) ⬝ᵥ (M *ᵥ x)) := by
    have := congrArg (fun y => x ⬝ᵥ y) h
    simp only [dotProduct_neg] at this
    rw [this, dotProduct_mulVec, vecMul_transpose]
  have b : 0 ≤ (M *ᵥ x) ⬝ᵥ (M *ᵥ x) := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  have c : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  exact dotProduct_self_eq_zero.1 (by linarith)
theorem light_stays (G : Matrix L P ℝ) (R : Matrix S L ℝ) (K : Matrix C S ℝ) (rg : R * G = 0) (kr : K * R = 0) {p' : P → ℝ} {l l' : L → ℝ} {s s' : S → ℝ} {c' : C → ℝ}
    (r : Round G R K 0 p' l l' s s' 0 c') (hl : Gᵀ *ᵥ l = 0) (hs : K *ᵥ s = 0) :
    p' = 0 ∧ c' = 0 ∧ Gᵀ *ᵥ l' = 0 ∧ K *ᵥ s' = 0 ∧ l' - l = -(Rᵀ *ᵥ (s' + s)) ∧ s' - s = R *ᵥ (l' + l) := by
  have gr : Gᵀ * Rᵀ = 0 := by rw [← transpose_mul, rg, transpose_zero]
  have rk : Rᵀ * Kᵀ = 0 := by rw [← transpose_mul, kr, transpose_zero]
  have hp : p' = -(Gᵀ *ᵥ l') := by have := r.place; rwa [sub_zero, mulVec_add, hl, add_zero] at this
  have hc : c' = K *ᵥ s' := by have := r.cube; rwa [sub_zero, mulVec_add, hs, add_zero] at this
  have gl : Gᵀ *ᵥ l' = Gᵀ *ᵥ G *ᵥ p' := by
    have := congrArg (fun x => Gᵀ *ᵥ x) r.link
    simp only [mulVec_sub, mulVec_mulVec, gr, zero_mulVec, sub_zero, add_zero, hl] at this
    rw [this, mulVec_mulVec]
  have ks : K *ᵥ s' = -(K *ᵥ Kᵀ *ᵥ c') := by
    have := congrArg (fun x => K *ᵥ x) r.square
    simp only [mulVec_sub, mulVec_mulVec, kr, zero_mulVec, zero_sub, sub_zero, add_zero, hs] at this
    rw [this, mulVec_mulVec]
  have p0 : p' = 0 := goes_out G p' (by rw [← gl]; exact hp)
  have c0 : c' = 0 := goes_out Kᵀ c' (by rw [transpose_transpose, ← ks]; exact hc)
  refine ⟨p0, c0, ?_, ?_, ?_, ?_⟩
  · rw [gl, p0, mulVec_zero, mulVec_zero]
  · rw [← hc, c0]
  · have := r.link; rwa [p0, add_zero, mulVec_zero, zero_sub] at this
  · have := r.square; rwa [c0, add_zero, mulVec_zero, sub_zero] at this
theorem less {T : Type*} [Fintype T] (u v : T → ℝ) : (u - v) ⬝ᵥ (u + v) = u ⬝ᵥ u - v ⬝ᵥ v := by
  rw [sub_dotProduct, dotProduct_add, dotProduct_add, dotProduct_comm v u]; ring
theorem nothing_lost (R : Matrix S L ℝ) {l l' : L → ℝ} {s s' : S → ℝ} (a : l' - l = -(Rᵀ *ᵥ (s' + s))) (b : s' - s = R *ᵥ (l' + l)) : l' ⬝ᵥ l' + s' ⬝ᵥ s' = l ⬝ᵥ l + s ⬝ᵥ s := by
  have x : (l' - l) ⬝ᵥ (l' + l) = -((s' + s) ⬝ᵥ R *ᵥ (l' + l)) := by rw [a, neg_dotProduct, dotProduct_mulVec, ← mulVec_transpose]
  have y : (s' - s) ⬝ᵥ (s' + s) = (s' + s) ⬝ᵥ R *ᵥ (l' + l) := by rw [b, dotProduct_comm]
  rw [less] at x y; linarith
theorem no_heat (G : Matrix L P ℝ) (R : Matrix S L ℝ) (K : Matrix C S ℝ) {p p' : P → ℝ} {l l' : L → ℝ} {s s' : S → ℝ} {c c' : C → ℝ} (r : Round G R K p p' l l' s s' c c') : Round (-G) (-R) (-K) p' p l' l s' s c' c := by
  obtain ⟨a, b, d, e⟩ := r
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp only [transpose_neg, neg_mulVec, neg_neg, sub_neg_eq_add]
  · rw [← neg_sub, a, neg_neg, add_comm l]
  · rw [← neg_sub, b, add_comm p, add_comm s]; abel
  · rw [← neg_sub, d, add_comm l, add_comm c]; abel
  · rw [← neg_sub, e, add_comm s]
end Light
#print axioms Light.light_stays
#print axioms Light.nothing_lost
#print axioms Light.no_heat
