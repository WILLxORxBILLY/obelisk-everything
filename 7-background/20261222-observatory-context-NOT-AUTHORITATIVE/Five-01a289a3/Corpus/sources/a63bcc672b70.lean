import Mathlib.Basic.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose

/-! A rectangular comparison map relates two clocks. The finite tick relation
is an explicit hypothesis. No choice of continuous evolution is assumed. -/

set_option autoImplicit false
namespace Partner
open scoped Matrix

variable {X Y : Type} [Fintype X] [Fintype Y]

/-- The source generator is Cᴴ C and the comparison generator is C Cᴴ. -/
theorem generators (C : Matrix Y X ℂ) :
    (C * Cᴴ) * C = C * (Cᴴ * C) :=
  Matrix.mul_assoc _ _ _

/-- The intertwining identity fixes the comparison generator exactly on
the image of C. Its action outside that image is unconstrained here. -/
theorem active_range (C : Matrix Y X ℂ) (L : Matrix Y Y ℂ) :
    L * C = C * (Cᴴ * C) ↔
    ∀ x : X → ℂ, L *ᵥ (C *ᵥ x) = (C * Cᴴ) *ᵥ (C *ᵥ x) := by
  rw [← generators, Matrix.ext_iff_mulVec]
  simp only [Matrix.mulVec_mulVec]

variable [DecidableEq X] [DecidableEq Y]
variable {C : Matrix Y X ℂ} {U : Matrix X X ℂ} {V : Matrix Y Y ℂ}

theorem matched_powers (h : V * C = C * U) (n : ℕ) :
    V ^ n * C = C * U ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', pow_succ', Matrix.mul_assoc, ih, ← Matrix.mul_assoc, h, Matrix.mul_assoc]

/-- Advance the existing comparison register, then add the new comparison
of the already advanced source. -/
def amplitude (C : Matrix Y X ℂ) (U : Matrix X X ℂ) (V : Matrix Y Y ℂ) :
    ℕ → Matrix Y X ℂ
  | 0 => 0
  | n + 1 => V * amplitude C U V n + C * U ^ (n + 1)

theorem accumulation (h : V * C = C * U) (n : ℕ) :
    amplitude C U V n = n • (V ^ n * C) := by
  induction n with
  | zero => simp [amplitude]
  | succ n ih =>
    rw [amplitude, ih, Matrix.mul_smul, ← Matrix.mul_assoc, ← pow_succ',
      ← matched_powers h (n + 1), add_smul, one_smul]

theorem source_form (h : V * C = C * U) (n : ℕ) :
    amplitude C U V n = n • (C * U ^ n) := by
  rw [accumulation h, matched_powers h]

/-- Only the comparison tick must preserve the inner product. -/
theorem gain (h : V * C = C * U) (hv : Vᴴ * V = 1) (n : ℕ) :
    (amplitude C U V n)ᴴ * amplitude C U V n = (n ^ 2) • (Cᴴ * C) := by
  have hp : (V ^ n)ᴴ * V ^ n = 1 := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', Matrix.conjTranspose_mul, Matrix.mul_assoc,
        ← Matrix.mul_assoc Vᴴ, hv, Matrix.one_mul, ih]
  rw [accumulation h, Matrix.conjTranspose_nsmul, Matrix.smul_mul, Matrix.mul_smul,
    smul_smul, Matrix.conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc (V ^ n)ᴴ,
    hp, Matrix.one_mul, sq]

/-- Two equal blocks cancel when the first block's stored amplitude is
negated at the midpoint and the source continues advancing. -/
theorem echo (h : V * C = C * U) (n : ℕ) :
    V ^ n * (-amplitude C U V n) + amplitude C U V n * U ^ n = 0 := by
  rw [accumulation h, Matrix.mul_neg, Matrix.mul_smul, Matrix.smul_mul,
    matched_powers h, ← Matrix.mul_assoc (V ^ n), matched_powers h, neg_add_cancel]

#print axioms generators
#print axioms active_range
#print axioms matched_powers
#print axioms accumulation
#print axioms source_form
#print axioms gain
#print axioms echo

end Partner
