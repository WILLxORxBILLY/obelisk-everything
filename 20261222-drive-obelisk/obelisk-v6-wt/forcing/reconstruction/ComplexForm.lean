import Axes
import Mathlib.Analysis.Complex.Norm
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.LinearAlgebra.Matrix.Hermitian
import Mathlib.Tactic.FinCases

/-!
The complex interpretation of the real frame. The choice of K fixes which
quarter turn is called i. The inner product is conjugate-linear in its first
argument. All identities hold for arbitrary vectors, without normalization.
-/
namespace Forcing.Reconstruction.ComplexForm
noncomputable section
open Matrix

abbrev Column := Fin 2 → ℂ

def encode (v : V) : Column := ![⟨v.a,v.c⟩, ⟨v.b,v.d⟩]

def coordinates : V ≃ Column where
  toFun := encode
  invFun w := ⟨(w 0).re,(w 1).re,(w 0).im,(w 1).im⟩
  left_inv _ := rfl
  right_inv w := by funext i; fin_cases i <;> rfl

theorem imaginary (v : V) : encode (K v) = Complex.I • encode v := by
  funext j
  fin_cases j <;> apply Complex.ext <;> simp [encode,K]

def mat (p q x y : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  !![(p : ℂ), ⟨x,-y⟩; ⟨x,y⟩, (q : ℂ)]

theorem hermitian (p q x y : ℝ) : (mat p q x y).IsHermitian := by
  unfold Matrix.IsHermitian
  ext i j; fin_cases i <;> fin_cases j <;> simp [mat,Complex.star_def]
  all_goals apply Complex.ext <;> simp

theorem all_hermitian (M : Matrix (Fin 2) (Fin 2) ℂ) :
    M.IsHermitian ↔ ∃ p q x y, M = mat p q x y := by
  constructor
  · intro h
    have diag (i : Fin 2) : (M i i).im = 0 := by
      have e := congrArg (fun N : Matrix (Fin 2) (Fin 2) ℂ => (N i i).im) h.eq
      simp [Complex.star_def] at e
      linarith
    have e : star (M 1 0) = M 0 1 :=
      congrArg (fun N : Matrix (Fin 2) (Fin 2) ℂ => N 0 1) h.eq
    refine ⟨(M 0 0).re,(M 1 1).re,(M 1 0).re,(M 1 0).im,?_⟩
    ext i j; fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
      simp [mat,diag,← e,Complex.star_def]
  · rintro ⟨p,q,x,y,rfl⟩
    exact hermitian p q x y

theorem action (p q x y : ℝ) (v : V) :
    encode (obs p q x y v) = (mat p q x y) *ᵥ encode v := by
  funext j
  fin_cases j <;> apply Complex.ext <;>
    simp [encode, mat, obs, Matrix.mulVec, dotProduct, Fin.sum_univ_two] <;> ring

def braket (u v : Column) : ℂ := star (u 0) * v 0 + star (u 1) * v 1

theorem components (u v : V) :
    braket (encode u) (encode v) = ⟨dot u v, dot (K u) v⟩ := by
  apply Complex.ext <;> simp [braket,encode,Complex.star_def,dot,K] <;> ring

theorem overlap (u v : V) :
    (dot u v)^2 + (dot (K u) v)^2 = ‖braket (encode u) (encode v)‖^2 := by
  rw [components, Complex.sq_norm, Complex.normSq_apply]
  simp [sq]

/-- The full expectation is already real. -/
theorem expectation (p q x y : ℝ) (v : V) :
    braket (encode v) (mat p q x y *ᵥ encode v) = (dot (obs p q x y v) v : ℂ) := by
  rw [← action, components]
  apply Complex.ext <;> simp [dot,K,obs] <;> ring

theorem real_score (p q x y : ℝ) (v : V) :
    dot (obs p q x y v) v = (braket (encode v) (mat p q x y *ᵥ encode v)).re := by
  rw [expectation,Complex.ofReal_re]

#print axioms coordinates
#print axioms imaginary
#print axioms hermitian
#print axioms all_hermitian
#print axioms action
#print axioms components
#print axioms overlap
#print axioms expectation
#print axioms real_score

end
end Forcing.Reconstruction.ComplexForm
