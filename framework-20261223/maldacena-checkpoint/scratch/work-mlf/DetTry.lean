import Mathlib.Tactic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
def sqm (s1 s2 s3 s4 : ℤ) : Matrix (Fin 4) (Fin 4) ℤ := !![1, s1, 0, -s4; -s1, 1, s2, 0; 0, -s2, 1, s3; s4, 0, -s3, 1]
theorem t1 (s1 s2 s3 s4 : ℤ) : (sqm s1 s2 s3 s4).det = 1 + s1^2 + s2^2 + s3^2 + s4^2 + (s1*s3 - s2*s4)^2 := by
  simp (config := {decide := true}) [sqm, Matrix.det_succ_row_zero, Fin.sum_univ_succ]; ring
theorem t2 (s1 s2 s3 s4 : ℤ) : (sqm s1 s2 s3 s4).det = 1 + s1^2 + s2^2 + s3^2 + s4^2 + (s1*s3 - s2*s4)^2 := by
  rw [Matrix.det_succ_row_zero]; simp [sqm, Fin.sum_univ_succ, Matrix.det_fin_three, Fin.succAbove, Fin.lt_def]; ring
theorem t3 (s1 s2 s3 s4 : ℤ) : (sqm s1 s2 s3 s4).det = 1 + s1^2 + s2^2 + s3^2 + s4^2 + (s1*s3 - s2*s4)^2 := by
  rw [Matrix.det_succ_row_zero]; simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]; simp [sqm, Matrix.det_fin_three, Matrix.submatrix, Fin.succAbove]; ring
theorem c1 {R : Type*} [Ring R] (g h : R) (a b : ℤ) (gg : g * g = 1) (aa : a * a = 1) :
    a • g + b • h = a • (g * (1 + (a * b) • (g * h))) := by
  rw [mul_add, mul_one, mul_smul_comm, ← mul_assoc, gg, one_mul, smul_add, smul_smul, ← mul_assoc, aa, one_mul]
#print axioms t1
#print axioms t2
#print axioms t3
#print axioms c1
