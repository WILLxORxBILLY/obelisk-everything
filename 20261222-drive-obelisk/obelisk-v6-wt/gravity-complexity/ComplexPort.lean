import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Complex shear amplitudes

This extends the rational port calculation to arbitrary complex amplitude
and arbitrary Hermitian input. The arithmetic mean is an explicit operation
on unnormalised matrices. The sign average and the spatial weighting are
separate assumptions. No phase dynamics or physical metric is inferred.
-/

set_option autoImplicit false
noncomputable section
namespace ComplexPort

open scoped ComplexConjugate Matrix

abbrev M := Matrix (Fin 2) (Fin 2) ℂ

def H (a b : ℝ) (p : ℂ) : M := !![(a : ℂ), p; conj p, (b : ℂ)]
def S (t : ℂ) : M := !![1, t; 0, 1]
def act (t : ℂ) (A : M) : M := S t * A * (S t)ᴴ
def mean (t : ℂ) (A : M) : M := (1/2 : ℂ) • (act t A + act (-t) A)

/-- One averaged response and n−1 unchanged entries, with uniform weights. -/
def weighted (n : ℕ) (t : ℂ) (A : M) : M :=
  (n : ℂ)⁻¹ • (mean t A + ((n-1 : ℕ) : ℂ) • A)

theorem hermitian (a b : ℝ) (p : ℂ) : (H a b p)ᴴ = H a b p := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H, Complex.star_def]

theorem det_H (a b : ℝ) (p : ℂ) :
    (H a b p).det = ((a*b - Complex.normSq p : ℝ) : ℂ) := by
  simp [H, Matrix.det_fin_two, Complex.mul_conj]

theorem unimodular (t : ℂ) : (S t).det = 1 := by
  simp [S, Matrix.det_fin_two]

theorem det_act (t : ℂ) (A : M) : (act t A).det = A.det := by
  rw [act, Matrix.det_mul, Matrix.det_mul, Matrix.det_conjTranspose, unimodular]
  simp

theorem entries (a b : ℝ) (p t : ℂ) :
    act t (H a b p) =
      H (a + 2*(t*conj p).re + Complex.normSq t*b) b (p + t*b) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [act, H, S, Matrix.mul_apply, Fin.sum_univ_two, Complex.star_def,
      -Complex.mul_re, Complex.re_eq_add_conj, Complex.normSq_eq_conj_mul_self] <;> ring

theorem sign_average (a b : ℝ) (p t : ℂ) :
    mean t (H a b p) = H (a + Complex.normSq t*b) b p := by
  rw [mean, entries, entries]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H] <;> ring

theorem mean_det (a b : ℝ) (p t : ℂ) :
    (mean t (H a b p)).det =
      (H a b p).det + ((Complex.normSq t*b^2 : ℝ) : ℂ) := by
  rw [sign_average, det_H, det_H]
  push_cast
  ring

theorem one_among {n : ℕ} (hn : 0 < n) (a b : ℝ) (p t : ℂ) :
    weighted n t (H a b p) =
      H (a + Complex.normSq t*b/n) b p := by
  have nz : (n : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hn.ne'
  rw [weighted, sign_average, Nat.cast_sub (show 1 ≤ n from hn)]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [H] <;> field_simp <;> ring

theorem weighted_det {n : ℕ} (hn : 0 < n) (a b : ℝ) (p t : ℂ) :
    (weighted n t (H a b p)).det =
      (H a b p).det + ((Complex.normSq t*b^2/n : ℝ) : ℂ) := by
  rw [one_among hn, det_H, det_H]
  push_cast
  ring

/-- The two-sign readout erases any common phase. -/
theorem phase_blind {z : ℂ} (hz : z * conj z = 1) (a b : ℝ) (p t : ℂ) :
    mean (z*t) (H a b p) = mean t (H a b p) := by
  have unit : Complex.normSq z = 1 := by
    apply Complex.ofReal_injective
    rw [← Complex.mul_conj, hz, Complex.ofReal_one]
  rw [sign_average, sign_average, map_mul, unit, one_mul]

#print axioms hermitian
#print axioms det_H
#print axioms unimodular
#print axioms det_act
#print axioms entries
#print axioms sign_average
#print axioms mean_det
#print axioms one_among
#print axioms weighted_det

#print axioms phase_blind

end ComplexPort
