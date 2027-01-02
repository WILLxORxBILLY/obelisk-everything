import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Push and pull. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 530)
G says which places a link joins: G u is the difference of u along each link, and Gᵀ l is where what is on the links ends. R says which links go round a square, and R G = 0: what goes round has no ends.
1. `ends`     let links change by what goes round on the squares (step 526), and by j, what things carry over them. Then the ends change by what j brings, and by nothing else. `all_kept`: in all they stay. So only what is kept can be a source.
2. `places`   sources q, and a number u on each place, with cost |G u|²/2 - q u. The least cost is - q w / 2, where w solves Gᵀ G w = q.
3. `links`    sources q as ends of what is on the links, with cost |l|²/2. The least cost is + q w / 2, with the same w.
4. `between`  for two sources that is, beside what each costs by itself, the same number q₁ w₂ both times: with a minus on places and a plus on links. -/
open Matrix
namespace PushPull
variable {P L S : Type*} [Fintype P] [Fintype L] [Fintype S]
omit [Fintype P] in
theorem ends (G : Matrix L P ℝ) (R : Matrix S L ℝ) (rg : R * G = 0) {l l' j : L → ℝ} {s s' : S → ℝ} (law : l' - l = -(Rᵀ *ᵥ (s' + s)) - j) : Gᵀ *ᵥ l' - Gᵀ *ᵥ l = -(Gᵀ *ᵥ j) := by
  have gr : Gᵀ * Rᵀ = 0 := by rw [← transpose_mul, rg, transpose_zero]
  rw [← mulVec_sub, law, mulVec_sub, mulVec_neg, mulVec_mulVec, gr, zero_mulVec, neg_zero, zero_sub]
theorem all_kept (G : Matrix L P ℝ) (two : G *ᵥ (fun _ => 1) = 0) (j : L → ℝ) : ∑ x, (Gᵀ *ᵥ j) x = 0 := by
  have : (fun _ => (1 : ℝ)) ⬝ᵥ (Gᵀ *ᵥ j) = 0 := by rw [dotProduct_mulVec, vecMul_transpose, two, zero_dotProduct]
  simpa [dotProduct] using this
theorem square (x : L → ℝ) : 0 ≤ x ⬝ᵥ x := Finset.sum_nonneg fun _ _ => mul_self_nonneg _
theorem over (G : Matrix L P ℝ) (x : L → ℝ) (u : P → ℝ) : x ⬝ᵥ (G *ᵥ u) = (Gᵀ *ᵥ x) ⬝ᵥ u := by rw [dotProduct_mulVec, mulVec_transpose]
theorem apart (x y : L → ℝ) : (x - y) ⬝ᵥ (x - y) = x ⬝ᵥ x - 2 * (x ⬝ᵥ y) + y ⬝ᵥ y := by rw [sub_dotProduct, dotProduct_sub, dotProduct_sub, dotProduct_comm y x]; ring
theorem places (G : Matrix L P ℝ) {q w : P → ℝ} (rest : Gᵀ *ᵥ G *ᵥ w = q) : (∀ u, -(q ⬝ᵥ w) / 2 ≤ (G *ᵥ u) ⬝ᵥ (G *ᵥ u) / 2 - q ⬝ᵥ u) ∧ (G *ᵥ w) ⬝ᵥ (G *ᵥ w) / 2 - q ⬝ᵥ w = -(q ⬝ᵥ w) / 2 := by
  have a : ∀ u, (G *ᵥ w) ⬝ᵥ (G *ᵥ u) = q ⬝ᵥ u := fun u => by rw [over, rest]
  refine ⟨fun u => ?_, by rw [a]; ring⟩
  have := square (G *ᵥ u - G *ᵥ w)
  rw [apart, dotProduct_comm (G *ᵥ u) (G *ᵥ w), a, a] at this; linarith
theorem links (G : Matrix L P ℝ) {q w : P → ℝ} (rest : Gᵀ *ᵥ G *ᵥ w = q) : (∀ l, Gᵀ *ᵥ l = q → q ⬝ᵥ w / 2 ≤ l ⬝ᵥ l / 2) ∧ Gᵀ *ᵥ (G *ᵥ w) = q ∧ (G *ᵥ w) ⬝ᵥ (G *ᵥ w) / 2 = q ⬝ᵥ w / 2 := by
  have a : (G *ᵥ w) ⬝ᵥ (G *ᵥ w) = q ⬝ᵥ w := by rw [over, rest]
  refine ⟨fun l hl => ?_, rest, by rw [a]⟩
  have := square (l - G *ᵥ w)
  rw [apart, over, hl, a] at this; linarith
theorem between (G : Matrix L P ℝ) {q₁ q₂ w₁ w₂ : P → ℝ} (r₁ : Gᵀ *ᵥ G *ᵥ w₁ = q₁) (r₂ : Gᵀ *ᵥ G *ᵥ w₂ = q₂) :
    Gᵀ *ᵥ G *ᵥ (w₁ + w₂) = q₁ + q₂ ∧ (q₁ + q₂) ⬝ᵥ (w₁ + w₂) / 2 = q₁ ⬝ᵥ w₁ / 2 + q₂ ⬝ᵥ w₂ / 2 + q₁ ⬝ᵥ w₂ := by
  have s : q₂ ⬝ᵥ w₁ = q₁ ⬝ᵥ w₂ := by rw [← r₁, ← r₂, ← over, ← over, dotProduct_comm]
  refine ⟨by rw [mulVec_add, mulVec_add, r₁, r₂], ?_⟩
  rw [add_dotProduct, dotProduct_add, dotProduct_add, s]; ring
end PushPull
#print axioms PushPull.ends
#print axioms PushPull.all_kept
#print axioms PushPull.places
#print axioms PushPull.links
#print axioms PushPull.between
