import Mathlib
/-! # Step 67, in the register's terms: a table that is non-negative on every answer need not be a pool

Agent-written, Dec 27, 2026 (framework session). Lean 4.15.0, Mathlib v4.15.0.

A pool (steps 9, 78, 80) is a record built from replies w: as a matrix it is Σ w w†, that is W · Wᴴ. Its form is never
negative: u† (W Wᴴ) u ≥ 0 for every u. The two tables of step 67 (`MenuWords.lean`, where they are shown to be non-negative
on every joint answer of every full silent set of readable words) have a negative form value, so they are not pools.
`T2` is entry for entry `MenuWords.R8` (`MenuWords.R8_entries`, kernel-checked there); `T1` is `I + X + Y + Z` (`T1_words`). -/
open Matrix Complex ComplexOrder
namespace TablesNotPools

/-- the readable words of one cell -/
def X : Matrix (Fin 2) (Fin 2) ℂ := !![0, 1; 1, 0]
def Y : Matrix (Fin 2) (Fin 2) ℂ := !![0, -I; I, 0]
def Z : Matrix (Fin 2) (Fin 2) ℂ := !![1, 0; 0, -1]

/-- **1. A pool's form is never negative.** -/
theorem pool_form_nonneg {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] (W : Matrix m n ℂ) (u : m → ℂ) :
    0 ≤ star u ⬝ᵥ ((W * Wᴴ) *ᵥ u) := (posSemidef_self_mul_conjTranspose W).2 u

/-- the one-cell table of step 67: 2ρ = I + X + Y + Z -/
def T1 : Matrix (Fin 2) (Fin 2) ℂ := !![2, 1 - I; 1 + I, 0]
theorem T1_words : T1 = 1 + X + Y + Z := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [T1, X, Y, Z] <;> ring
def u1 : Fin 2 → ℂ := ![1, -1 - I]
theorem T1_form : star u1 ⬝ᵥ (T1 *ᵥ u1) = -2 := by
  simp only [u1, T1, mulVec, dotProduct, Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.of_apply, Pi.star_apply, RCLike.star_def]
  apply Complex.ext <;> simp <;> ring
/-- **2. The one-cell table is not a pool.** -/
theorem T1_not_pool (n : Type*) [Fintype n] : ¬ ∃ W : Matrix (Fin 2) n ℂ, T1 = W * Wᴴ := by
  rintro ⟨W, h⟩
  have := pool_form_nonneg W u1
  rw [← h, T1_form] at this
  exact absurd (Complex.nonneg_iff.1 this).1 (by norm_num)

/-- the two-cell table of step 67: 8ρ = 2·II + XI + YI + ZI + IX + IY + IZ + 2·XX + 2·YZ + 2·ZY -/
def T2 : Matrix (Fin 4) (Fin 4) ℂ :=
  !![4, 1 - 3 * I, 1 - 3 * I, 2; 1 + 3 * I, 2, 2, 1 + I; 1 + 3 * I, 2, 2, 1 + I; 2, 1 - I, 1 - I, 0]
def u2 : Fin 4 → ℂ := ![-2 - I, -1 + I, -1 + I, 3 - 2 * I]
theorem T2_form : star u2 ⬝ᵥ (T2 *ᵥ u2) = -28 := by
  simp only [u2, T2, mulVec, dotProduct, Fin.sum_univ_four, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val_two, Matrix.cons_val_three, Matrix.tail_cons, Matrix.of_apply, Pi.star_apply, RCLike.star_def]
  apply Complex.ext <;> simp <;> ring
/-- **3. The two-cell table is not a pool.** -/
theorem T2_not_pool (n : Type*) [Fintype n] : ¬ ∃ W : Matrix (Fin 4) n ℂ, T2 = W * Wᴴ := by
  rintro ⟨W, h⟩
  have := pool_form_nonneg W u2
  rw [← h, T2_form] at this
  exact absurd (Complex.nonneg_iff.1 this).1 (by norm_num)
end TablesNotPools
#print axioms TablesNotPools.pool_form_nonneg
#print axioms TablesNotPools.T1_words
#print axioms TablesNotPools.T1_not_pool
#print axioms TablesNotPools.T2_not_pool
