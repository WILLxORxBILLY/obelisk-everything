import Carrier
open Matrix
open scoped Matrix ComplexOrder MatrixOrder
noncomputable section
set_option autoImplicit false
namespace SharedLoop
variable {n : Type*} [Fintype n] [DecidableEq n]
variable {a b c : ℝ} {k : Nat} {U V W H : Sq n}

/-- Directed overlaps on three orthonormal column families in the original frames. -/
def Realizes (a b c : ℝ) (U V W : Sq n) (k : Nat) : Prop :=
  ∃ A B C : Matrix (Fin k) n ℂ,
    Aᴴ * A = 1 ∧ Bᴴ * B = 1 ∧ Cᴴ * C = 1 ∧
    Aᴴ * B = a • U ∧ Bᴴ * C = b • V ∧ Cᴴ * A = c • W

def Rot (U : Sq n) := U * Uᴴ = 1 ∧ Uᴴ * U = 1

theorem rotate_product (hu : Rot U) (hv : Rot V) : Rot (U * V) := by
  constructor
  · rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc V, hv.1,
        Matrix.one_mul, hu.1]
  · rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Uᴴ, hu.2,
        Matrix.one_mul, hv.2]

theorem reframe (h : Realizes a b c U V W k) (P Q : Sq n)
    (hp : Pᴴ * P = 1) (hq : Qᴴ * Q = 1) :
    Realizes a b c (U * P) (Pᴴ * V * Q) (Qᴴ * W) k := by
  obtain ⟨A,B,C,ha,hb,hc,hab,hbc,hca⟩ := h
  refine ⟨A,B*P,C*Q,ha,?_,?_,?_,?_,?_⟩
  · rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Bᴴ, hb,
        Matrix.one_mul,hp]
  · rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Cᴴ, hc,
        Matrix.one_mul,hq]
  · rw [← Matrix.mul_assoc,hab, Matrix.smul_mul]
  · rw [conjTranspose_mul, Matrix.mul_assoc, ← Matrix.mul_assoc Bᴴ, hbc,
        Matrix.smul_mul,Matrix.mul_smul,Matrix.mul_assoc]
  · rw [conjTranspose_mul, Matrix.mul_assoc,hca,Matrix.mul_smul]

theorem normalize (hu : Rot U) (hv : Rot V) :
    Realizes a b c U V W k ↔ Realizes a b c 1 1 (U * V * W) k := by
  have huv := rotate_product hu hv
  constructor
  · intro h
    have z := reframe h Uᴴ (U*V)ᴴ (by rw [conjTranspose_conjTranspose,hu.1])
      (by rw [conjTranspose_conjTranspose,huv.1])
    rwa [conjTranspose_conjTranspose,conjTranspose_conjTranspose,hu.1,huv.1] at z
  · intro h
    have z := reframe h U (U*V) hu.2 huv.2
    rwa [Matrix.one_mul, Matrix.mul_one, ← Matrix.mul_assoc Uᴴ, hu.2,
      Matrix.one_mul, ← Matrix.mul_assoc (U*V)ᴴ, huv.2, Matrix.one_mul] at z

omit [Fintype n] [DecidableEq n] in
theorem flipped {A B : Matrix (Fin k) n ℂ} (h : Aᴴ * B = a • H) :
    Bᴴ * A = a • Hᴴ := by
  simpa only [conjTranspose_mul,conjTranspose_conjTranspose,conjTranspose_smul,star_trivial]
    using congrArg Matrix.conjTranspose h

omit [Fintype n] in
theorem normalized_iff :
    Realizes a b c 1 1 H k ↔ Carries (gram a b c H) k := by
  constructor
  · rintro ⟨A,B,C,ha,hb,hc,hab,hbc,hca⟩
    have hba := flipped hab
    have hcb := flipped hbc
    rw [conjTranspose_one] at hba hcb
    refine ⟨fromCols A (fromCols B C),?_⟩
    rw [conjTranspose_fromCols_eq_fromRows_conjTranspose,fromRows_mul_fromCols,
        conjTranspose_fromCols_eq_fromRows_conjTranspose,fromRows_mul_fromCols,
        mul_fromCols,fromRows_mul,ha,hb,hc,hab,hba,hbc,hcb,hca,flipped hca]
    simp only [gram, lower, link, conjTranspose_fromCols_eq_fromRows_conjTranspose,
      conjTranspose_smul, star_trivial, conjTranspose_one, conjTranspose_conjTranspose]
  · intro h
    obtain ⟨A,B,C,ha,hb,hc,hab,hbc,hac⟩ := split_factor h
    exact ⟨A,B,C,ha,hb,hc,hab,hbc,by simpa using flipped hac⟩

theorem frames_iff (hu : Rot U) (hv : Rot V) (hw : Rot W)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c) :
    (∃ k, Realizes a b c U V W k) ↔
    threshold a b c • (1 : Sq n) ≤ herm (U * V * W) := by
  simp_rw [normalize hu hv, normalized_iff]
  exact shared_carrier _ (rotate_product (rotate_product hu hv) hw).1 ha ha' hb hc

theorem frames_min (hu : Rot U) (hv : Rot V) (hw : Rot W)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c)
    (h : threshold a b c • (1 : Sq n) ≤ herm (U * V * W)) :
    IsLeast {k | Realizes a b c U V W k}
      (2 * Fintype.card n + (residual a b c (U * V * W)).rank) := by
  simp_rw [normalize hu hv,normalized_iff]
  exact minimum_carrier _ (rotate_product (rotate_product hu hv) hw).1 ha ha' hb hc h

#print axioms rotate_product
#print axioms reframe
#print axioms normalize
#print axioms flipped
#print axioms normalized_iff
#print axioms frames_iff
#print axioms frames_min
end SharedLoop
