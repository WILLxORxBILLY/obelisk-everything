import SignLaw
/-! # The quarter phase from the two loops alone -/
open Matrix
namespace GhostParity

/-- the reply that reads the loop bit, the reply that changes it, and their signed product -/
def readW : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]
def flipW : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
def bothW : Matrix (Fin 2) (Fin 2) ℂ := !![0, -Complex.I; Complex.I, 0]

/-- The two replies disagree by a sign, and the signed product squares to one. -/
theorem replies : readW * flipW = -(flipW * readW) ∧ bothW = Complex.I • (flipW * readW) ∧ bothW * bothW = 1 := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [readW, flipW, bothW]

/-- A turn that leaves the reading loop alone is diagonal. -/
theorem lift_diagonal {U : Matrix (Fin 2) (Fin 2) ℂ} (h : U * readW = readW * U) : U 0 1 = 0 ∧ U 1 0 = 0 := by
  have h1 := congrFun (congrFun h 0) 1; have h2 := congrFun (congrFun h 1) 0
  simp [readW, Matrix.mul_apply, Fin.sum_univ_two] at h1 h2
  constructor
  · linear_combination (-1/2 : ℂ) * h1
  · linear_combination (1/2 : ℂ) * h2

/-- **The turn's phase is forced.** If a turn carries the changing loop to the signed product (sign `s`, plus or minus), then the odd loop gets `i` or `-i` relative to the even loop. No phase rule is assumed. -/
theorem lift_quarter {U : Matrix (Fin 2) (Fin 2) ℂ} {s : ℂ}
    (h' : U * flipW = s • (bothW * U)) : U 1 1 = s * Complex.I * U 0 0 := by
  have h2 := congrFun (congrFun h' 1) 0
  simp [flipW, bothW, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two] at h2
  rw [h2]; ring

/-- Control: if the product is taken without its `i`, the turn gives a sign or nothing, never a quarter. -/
theorem lift_unsigned {U : Matrix (Fin 2) (Fin 2) ℂ} (h' : U * flipW = (flipW * readW) * U) : U 1 1 = U 0 0 := by
  have h2 := congrFun (congrFun h' 1) 0
  simpa [flipW, readW, Matrix.mul_apply, Fin.sum_univ_two] using h2

/-- The turn on the record's gate form: it does carry the loops this way, so the premise can be met. -/
theorem phaseTurn_lifts : phaseTurn * readW = readW * phaseTurn ∧ phaseTurn * flipW = (1 : ℂ) • (bothW * phaseTurn) := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [phaseTurn, readW, flipW, bothW, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_two]

/-- Two odd loops (the spinor rule for eight fermions) get a minus, four get a plus. -/
theorem lift_eight_sixteen {a b s : ℂ} (hs : s = 1 ∨ s = -1) (h : b = s * Complex.I * a) :
    b ^ 2 = -a ^ 2 ∧ b ^ 4 = a ^ 4 := by
  have hs2 : s ^ 2 = 1 := by rcases hs with rfl | rfl <;> norm_num
  have h2 : b ^ 2 = -a ^ 2 := by rw [h]; calc (s * Complex.I * a) ^ 2 = s ^ 2 * Complex.I ^ 2 * a ^ 2 := by ring
    _ = -a ^ 2 := by rw [hs2, Complex.I_sq]; ring
  exact ⟨h2, by calc b ^ 4 = (b ^ 2) ^ 2 := by ring
    _ = a ^ 4 := by rw [h2]; ring⟩
end GhostParity
#print axioms GhostParity.lift_quarter
#print axioms GhostParity.lift_eight_sixteen
