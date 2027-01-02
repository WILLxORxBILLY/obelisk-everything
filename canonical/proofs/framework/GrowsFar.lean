import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
/-! # A small mass with no small number. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 582)
1. `none_from_none`  if what light adds to a mass turns its sign with the mass, then no mass stays no mass.
2. `names_fit`, `do_not_agree`  n alike at one place: a turn T among them goes past each step S of the place. But two such turns need not go past each other, already for two alike.
3. `full_at`  a strength g with 1/g² = k - b log L at the length L: it has no end just at L = exp (k / b). `twice`: twice the count k makes that length its own square. `long`: so with k = 1 and b at most 1/16 it is more than 60000 links, with no small number put in. -/
open Matrix Kronecker
namespace GrowsFar
theorem none_from_none (add : ℝ → ℝ) (hand : ∀ m, add (-m) = -add m) : add 0 = 0 := by
  have := hand 0; rw [neg_zero] at this; linarith
variable {P A : Type*} [Fintype P] [Fintype A] [DecidableEq P] [DecidableEq A]
theorem names_fit (S : Matrix P P ℝ) (T : Matrix A A ℝ) : (S ⊗ₖ (1 : Matrix A A ℝ)) * ((1 : Matrix P P ℝ) ⊗ₖ T) = ((1 : Matrix P P ℝ) ⊗ₖ T) * (S ⊗ₖ (1 : Matrix A A ℝ)) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul, Matrix.one_mul, Matrix.mul_one]
theorem do_not_agree : (!![0, 1; 1, 0] : Matrix (Fin 2) (Fin 2) ℤ) * !![1, 0; 0, -1] ≠ !![1, 0; 0, -1] * !![0, 1; 1, 0] := by decide
theorem full_at {k b L : ℝ} (hb : 0 < b) (hL : 0 < L) : k - b * Real.log L = 0 ↔ L = Real.exp (k / b) := by
  constructor
  · intro h
    have : Real.log L = k / b := by field_simp; linarith
    rw [← this, Real.exp_log hL]
  · rintro rfl; rw [Real.log_exp]; field_simp; ring
theorem twice (k b : ℝ) : Real.exp (2 * k / b) = Real.exp (k / b) ^ 2 := by rw [← Real.exp_nat_mul]; congr 1; push_cast; ring
theorem long {b : ℝ} (hb : 0 < b) (small : b ≤ 1 / 16) : (60000 : ℝ) < Real.exp (1 / b) := by
  have h : (16 : ℝ) ≤ 1 / b := by rw [le_div_iff₀ hb]; linarith
  have e : Real.exp 16 = Real.exp 1 ^ 16 := by rw [← Real.exp_nat_mul]; norm_num
  calc (60000 : ℝ) < (2 : ℝ) ^ 16 := by norm_num
    _ ≤ Real.exp 1 ^ 16 := pow_le_pow_left₀ (by norm_num) (by linarith [Real.add_one_le_exp (1 : ℝ)]) 16
    _ = Real.exp 16 := e.symm
    _ ≤ _ := Real.exp_le_exp.2 h
end GrowsFar
#print axioms GrowsFar.none_from_none
#print axioms GrowsFar.names_fit
#print axioms GrowsFar.do_not_agree
#print axioms GrowsFar.full_at
#print axioms GrowsFar.twice
#print axioms GrowsFar.long
