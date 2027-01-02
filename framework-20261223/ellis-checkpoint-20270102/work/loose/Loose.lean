import Mathlib
/-! # What holds the loose length? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Loose
open Filter Topology
/-- **1. Why there was a jump.** A loose length is held by s σ + s² τ, if s is the size of the lean, and it is tied to the others by s c. When it has settled, the others feel (s c)² / (s σ + s² τ). If the leans add up to nothing (σ = 0) that is c² / τ, however small the lean. -/
theorem jump (s c τ : ℝ) (hs : s ≠ 0) : (s * c) ^ 2 / (s * 0 + s ^ 2 * τ) = c ^ 2 / τ := by
  rw [mul_zero, zero_add, mul_pow, mul_div_mul_left _ _ (pow_ne_zero 2 hs)]
/-- If they do not, it goes to nothing with the lean. -/
theorem no_jump (c σ τ : ℝ) (hσ : σ ≠ 0) : Tendsto (fun s : ℝ => (s * c) ^ 2 / (s * σ + s ^ 2 * τ)) (𝓝[≠] 0) (𝓝 0) := by
  have h : Tendsto (fun s : ℝ => s * c ^ 2 / (σ + s * τ)) (𝓝[≠] 0) (𝓝 0) := by
    have : ContinuousAt (fun s : ℝ => s * c ^ 2 / (σ + s * τ)) 0 := by
      apply ContinuousAt.div (by fun_prop) (by fun_prop); simpa using hσ
    have t := this.tendsto; simp only [zero_mul, zero_div] at t; exact t.mono_left nhdsWithin_le_nhds
  refine h.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with s hs
  have hs : s ≠ 0 := hs
  rw [show (s * c) ^ 2 = s * (s * c ^ 2) by ring, show s * σ + s ^ 2 * τ = s * (σ + s * τ) by ring, mul_div_mul_left _ _ hs]
/-- **2. A cube cut without an inner link has five cells, and each inner link costs one cell more.** T cells, Fi inner walls, e inner links. The skin of a cube has 8 corners, 12 half faces and 18 links (12 edges, 6 diagonals). First line: each cell has four walls, inner walls count twice. Second line: Euler's count for a solid ball. -/
theorem five_cells (T Fi e : ℤ) (walls : 4 * T = 2 * Fi + 12) (euler : 8 - (18 + e) + (12 + Fi) - T = 1) : T = 5 + e := by omega
/-- even places: those from which an even number of steps leads to the start -/
def even (v : Fin 3 → ℤ) : Prop := Even (v 0 + v 1 + v 2)
/-- **3. To turn a direction round leaves even places even.** So the cut into five cells stays as it is, since it joins just the even places over each face. -/
theorem turned_round (v : Fin 3 → ℤ) (k : Fin 3) : even (Function.update v k (-v k)) ↔ even v := by
  fin_cases k <;> simp [even, Function.update, Int.even_add, Fin.ext_iff]
/-- **4. Over each face just one of the two diagonals joins even places.** So two cubes that share a face cut it alike. Here for a face in the first two directions. -/
theorem one_diagonal (v : Fin 3 → ℤ) : (even v ∧ even (v + ![1, 1, 0]) ∧ ¬ even (v + ![1, 0, 0]) ∧ ¬ even (v + ![0, 1, 0])) ∨ (¬ even v ∧ ¬ even (v + ![1, 1, 0]) ∧ even (v + ![1, 0, 0]) ∧ even (v + ![0, 1, 0])) := by
  have o : ¬ Even (1 : ℤ) := by decide
  by_cases h0 : Even (v 0) <;> by_cases h1 : Even (v 1) <;> by_cases h2 : Even (v 2) <;> simp [even, Int.even_add, h0, h1, h2, o]
end Loose
#print axioms Loose.jump
#print axioms Loose.no_jump
#print axioms Loose.five_cells
#print axioms Loose.turned_round
#print axioms Loose.one_diagonal
