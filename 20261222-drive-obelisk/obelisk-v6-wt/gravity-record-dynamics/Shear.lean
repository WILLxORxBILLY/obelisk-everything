import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Four alternating complex shears

A chart for determinant-one matrices with nonzero bottom right entry. For a target
within a coordinate bound of order `t²` of the identity, the chart gives four
parameters bounded by `2t`. Conversely, if all four parameters are linear in a
common step, the diagonal entries have zero derivative at zero.
-/

namespace Shear

open scoped MatrixGroups

noncomputable section

abbrev Mat := Matrix (Fin 2) (Fin 2) ℂ

/-- Upper triangular unipotent shear. -/
def U (x : ℂ) : SL(2, ℂ) :=
  ⟨!![1, x; 0, 1], by simp [Matrix.det_fin_two]⟩

/-- Lower triangular unipotent shear. -/
def L (y : ℂ) : SL(2, ℂ) :=
  ⟨!![1, 0; y, 1], by simp [Matrix.det_fin_two]⟩

def four (x y z w : ℂ) : SL(2, ℂ) := U x * L y * U z * L w

theorem entries (x y z w : ℂ) :
    (four x y z w : Mat) =
      !![1 + x*y + (x + (1 + x*y)*z)*w, x + (1 + x*y)*z;
         y + (1 + y*z)*w, 1 + y*z] := by
  change (!![1, x; 0, 1] : Mat) * !![1, 0; y, 1] * !![1, z; 0, 1] * !![1, 0; w, 1] = _
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two, add_comm]

/-- Exact factorization, with the second shear parameter free and nonzero. -/
theorem chart (a b c d y : ℂ) (hdet : a*d - b*c = 1) (hd : d ≠ 0) (hy : y ≠ 0) :
    let z := (d-1)/y
    let x := (b-z)/d
    let w := (c-y)/d
    (four x y z w : Mat) = !![a, b; c, d] := by
  intro z x w
  have h₁ : 1 + y*z = d := by unfold z; field_simp; ring
  have h₂ : x + (1 + x*y)*z = b := by
    calc
      _ = x * (1 + y*z) + z := by ring
      _ = b := by rw [h₁]; unfold x; field_simp; ring
  have h₃ : y + d*w = c := by unfold w; field_simp; ring
  have h₄ : 1 + x*y + b*w = a := by
    have hx : x*d = b-z := by unfold x; field_simp
    have hw : w*d = c-y := by unfold w; field_simp
    apply mul_right_cancel₀ hd
    calc
      _ = d + (x*d)*y + b*(w*d) := by ring
      _ = a*d := by rw [hx, hw]; linear_combination -h₁ - hdet
  rw [entries, h₂, h₁, h₃, h₄]

theorem upper_inverse (x : ℂ) : (U x)⁻¹ = U (-x) := by
  apply inv_eq_of_mul_eq_one_right
  apply Subtype.ext
  change (!![1, x; 0, 1] : Mat) * !![1, -x; 0, 1] = 1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

theorem lower_inverse (y : ℂ) : (L y)⁻¹ = L (-y) := by
  apply inv_eq_of_mul_eq_one_right
  apply Subtype.ext
  change (!![1, 0; y, 1] : Mat) * !![1, 0; -y, 1] = 1
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]

/-- Reverse the order and negate each parameter. -/
theorem reverse_four (x y z w : ℂ) :
    (four x y z w)⁻¹ = L (-w) * U (-z) * L (-y) * U (-x) := by
  simp only [four, mul_inv_rev, upper_inverse, lower_inverse, mul_assoc]

/-- Choosing `y = t` proves a uniform small-factor bound for the chart. -/
theorem small_chart (a b c d : ℂ) (hdet : a*d - b*c = 1)
    (t : ℝ) (ht : 0 < t) (ht' : t ≤ 1/2)
    (hb : ‖b‖ ≤ t^2) (hc : ‖c‖ ≤ t^2) (hd : ‖d - 1‖ ≤ t^2) :
    ∃ x z w : ℂ, (four x (t : ℂ) z w : Mat) = !![a, b; c, d] ∧
       ‖x‖ ≤ 2*t ∧ ‖z‖ ≤ t ∧ ‖w‖ ≤ 2*t := by
  have ht2 : t^2 ≤ t/2 := by nlinarith
  have hdn : 3/4 ≤ ‖d‖ := by
    have h := norm_sub_norm_le (1 : ℂ) d
    rw [norm_one, norm_sub_rev] at h
    linarith
  have hdp : 0 < ‖d‖ := by linarith
  have htn : ‖(t : ℂ)‖ = t := by rw [Complex.norm_real, Real.norm_of_nonneg ht.le]
  have hy : (t : ℂ) ≠ 0 := norm_pos_iff.mp (by rwa [htn])
  let z := (d-1)/(t : ℂ)
  have hz : ‖z‖ ≤ t := by
    rw [show z = (d-1)/(t : ℂ) from rfl, norm_div, htn, div_le_iff₀ ht, ← sq]
    exact hd
  have aux (u v : ℂ) (hu : ‖u‖ ≤ t^2) (hv : ‖v‖ ≤ t) : ‖(u-v)/d‖ ≤ 2*t := by
    rw [norm_div, div_le_iff₀ hdp]
    exact (norm_sub_le _ _).trans (by nlinarith)
  exact ⟨(b-z)/d, z, (c-t)/d, chart a b c d t hdet (norm_pos_iff.mp hdp) hy,
    aux b z hb hz, hz, aux c t hc htn.le⟩

/-- With linearly scaled parameters, the first diagonal correction has degree two. -/
theorem diagonal_expansion (x y z w h : ℂ) :
    (four (h*x) (h*y) (h*z) (h*w) : Mat) 0 0 =
      1 + h^2*(x*y + x*w + z*w) + h^4*(x*y*z*w) ∧
    (four (h*x) (h*y) (h*z) (h*w) : Mat) 1 1 = 1 + h^2*(y*z) := by
  rw [entries]
  simp
  constructor <;> ring

theorem diagonal_derivatives (x y z w : ℂ) :
    HasDerivAt (fun h : ℂ => (four (h*x) (h*y) (h*z) (h*w) : Mat) 0 0) 0 0 ∧
    HasDerivAt (fun h : ℂ => (four (h*x) (h*y) (h*z) (h*w) : Mat) 1 1) 0 0 := by
  have h₂ : HasDerivAt (fun h : ℂ => h^2) 0 0 := by
    simpa using! (hasDerivAt_id' (0 : ℂ)).pow 2
  have h₄ : HasDerivAt (fun h : ℂ => h^4) 0 0 := by
    simpa using! (hasDerivAt_id' (0 : ℂ)).pow 4
  constructor
  · simp_rw [fun h => (diagonal_expansion x y z w h).1]
    simpa using! ((h₂.mul_const (x*y + x*w + z*w)).const_add 1).add
      (h₄.mul_const (x*y*z*w))
  · simp_rw [fun h => (diagonal_expansion x y z w h).2]
    simpa using! (h₂.mul_const (y*z)).const_add 1

#print axioms entries
#print axioms chart
#print axioms upper_inverse
#print axioms lower_inverse
#print axioms reverse_four
#print axioms small_chart
#print axioms diagonal_expansion
#print axioms diagonal_derivatives

end

end Shear
