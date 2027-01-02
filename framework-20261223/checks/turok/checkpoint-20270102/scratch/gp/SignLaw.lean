import Matter
/-! # Where the minus of eight fermions comes from: the turn's quarter phase -/
open Matrix
namespace GhostParity

/-- **The quarter turn is forced.** A phase `i^p` on one loop bit that obeys the word rule
`p(a+b) = p(a) + p(b) + 2ab (mod 4)` gives the odd loop `i` or `-i`. -/
theorem quarter_forced : ∀ p : ZMod 4, (0 : ZMod 4) = p + p + 2 → p = 1 ∨ p = 3 := by decide

/-- Two odd loops give a minus, whichever of the two it is. Four give a plus. -/
theorem eight_minus_sixteen_plus : ∀ p : ZMod 4, (0 : ZMod 4) = p + p + 2 → p + p = 2 ∧ p + p + p + p = 0 := by decide

/-- the two turns, the second without its `1/√2` -/
def phaseTurn : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, Complex.I]
def otherTurn : Matrix (Fin 2) (Fin 2) ℂ := !![1, 1; 1, -1]

/-- Three rounds of both turns are a number: `2(1+i) = (√2)³` times an eighth root of unity. -/
theorem three_rounds : (otherTurn * phaseTurn) * (otherTurn * phaseTurn) * (otherTurn * phaseTurn)
    = (2 * (1 + Complex.I)) • (1 : Matrix (Fin 2) (Fin 2) ℂ) := by
  rw [otherTurn, phaseTurn, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.mul_fin_two, Matrix.one_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring_nf <;> simp [Complex.I_sq] <;> ring

/-- Eight of them give a plain positive number: `(√8)⁸ = 4096`. -/
theorem eighth_power : (2 * (1 + Complex.I)) ^ 8 = 4096 := by
  have h : (1 + Complex.I) ^ 2 = 2 * Complex.I := by ring_nf; rw [Complex.I_sq]; ring
  calc (2 * (1 + Complex.I)) ^ 8 = 256 * ((1 + Complex.I) ^ 2) ^ 4 := by ring
    _ = 4096 * (Complex.I ^ 2) ^ 2 := by rw [h]; ring
    _ = 4096 := by rw [Complex.I_sq]; ring

/-- the count of `E₈`, read off even (`x`) and odd (`y`) loops -/
def eCount (x y : ℂ) : ℂ := x ^ 8 + 14 * x ^ 4 * y ^ 4 + y ^ 8

/-- **It is unchanged by both turns.** (`16 = (√2)⁸`.) -/
theorem eCount_phase (x y : ℂ) : eCount x (Complex.I * y) = eCount x y := by
  have h : Complex.I ^ 4 = 1 := Complex.I_pow_four
  unfold eCount
  calc x ^ 8 + 14 * x ^ 4 * (Complex.I * y) ^ 4 + (Complex.I * y) ^ 8
      = x ^ 8 + 14 * x ^ 4 * (Complex.I ^ 4 * y ^ 4) + (Complex.I ^ 4) ^ 2 * y ^ 8 := by ring
    _ = _ := by rw [h]; ring
theorem eCount_other (x y : ℂ) : eCount (x + y) (x - y) = 16 * eCount x y := by unfold eCount; ring

end GhostParity
#print axioms GhostParity.quarter_forced
#print axioms GhostParity.three_rounds
#print axioms GhostParity.eCount_other
