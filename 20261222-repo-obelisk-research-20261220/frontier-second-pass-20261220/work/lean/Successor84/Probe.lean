import Mathlib.Data.Matrix.Basic
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith

set_option autoImplicit false
open scoped Matrix
namespace OrbitQuotient

/-- Two real marker components suffice. Clearing the common denominator,
the two output blocks are 2E+F and F. Their combined Gram is 8P+4R.
The model supplies E=W, F=WC, P=WᵀW, R=PC. -/
theorem marked_gram {ι κ : Type*} [Fintype κ]
    (E F : Matrix κ ι ℝ) (P R : Matrix ι ι ℝ)
    (ee : E.transpose * E = P) (ff : F.transpose * F = P + P)
    (ef : E.transpose * F = R) (fe : F.transpose * E = R) :
    (E + E + F).transpose * (E + E + F) + F.transpose * F =
      (8 : ℕ) • P + (4 : ℕ) • R := by
  simp only [Matrix.transpose_add, Matrix.add_mul, Matrix.mul_add, ee, ff, ef, fe]
  abel

/-- In normalized path coordinates x,y are the branch marker intensities,
 t their squared inner-product magnitude; r is their normalized squared
visibility. Matching the two KW eigenbranch intensities forces r≥1/2.
The inequalities are independent of the target Hilbert-space dimension. -/
theorem half_visibility (x y t r : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (energy : x+y=2) (cross : 1 ≤ 2*t) (bound : t ≤ r*(x*y)) :
    1 ≤ 2*r := by
  have hxy : x*y ≤ 1 := by nlinarith [sq_nonneg (x-y), congrArg (fun v : ℝ => v*v) energy]
  have hr : 0 ≤ r := by
    by_contra! h
    have hh := mul_nonpos_of_nonpos_of_nonneg h.le (mul_nonneg hx hy)
    linarith
  have hu := mul_le_mul_of_nonneg_left hxy hr
  nlinarith

/-- Saturation is possible with equal intensities, not just an infimum. -/
theorem visibility_witness : let x : ℝ := 1; let y : ℝ := 1; let t : ℝ := 1/2;
    let r : ℝ := 1/2; x+y=2 ∧ 2*t=1 ∧ t=r*(x*y) ∧ 2*r=1 := by norm_num

/-- A perfect label readout needs orthogonal outputs for different labels.
If one column overlaps every column then no such readout can vary. -/
theorem no_perfect_tag {ι Label : Type*} (i₀ : ι) (tag : ι → Label)
    (gram : ι → ι → ℝ) (star : ∀ i, gram i₀ i ≠ 0)
    (exclusive : ∀ i j, tag i ≠ tag j → gram i j = 0) :
    ∀ i, tag i = tag i₀ := by
  intro i
  by_contra h
  exact star i (exclusive i₀ i (Ne.symm h))

#print axioms marked_gram
#print axioms half_visibility
#print axioms visibility_witness
#print axioms no_perfect_tag
end OrbitQuotient
