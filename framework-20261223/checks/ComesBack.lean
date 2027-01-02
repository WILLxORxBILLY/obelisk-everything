import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic
/-! # The best nets are small, and all comes back. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 626)
A is the table of links of a net, A i j = - A j i, and det (1 + A) the number of ways (step 478). Each point has links that count k in all: the sum of the squares of its row.
1. `most_ways`   the square of the number of ways is at most (1 + k) for each point. It does not matter how the links run.
2. `reached`     it is reached if two steps in a row lead nowhere but back: A A = -k.
3. `four`, `cube` with three links at each point the four kinds, each tied with each, do it, and so does the small cube, for the right signs.
4. `three_rounds` then the round (1 + A) / (1 - A) is the turn back after three times: all is as it was. -/
open Matrix Finset
namespace ComesBack
variable {n : Type*} [Fintype n] [DecidableEq n]
theorem trace_eigen {S : Matrix n n ℝ} (h : S.IsHermitian) : ∑ i, h.eigenvalues i = S.trace := by
  have u : star (h.eigenvectorUnitary : Matrix n n ℝ) * (h.eigenvectorUnitary : Matrix n n ℝ) = 1 := (mem_unitaryGroup_iff'.1 h.eigenvectorUnitary.2)
  conv_rhs => rw [h.spectral_theorem, Matrix.trace_mul_comm, ← Matrix.mul_assoc, u, Matrix.one_mul, Matrix.trace_diagonal]
  simp
theorem most_ways (A : Matrix n n ℝ) (anti : Aᵀ = -A) {k : ℝ} (hk : 0 ≤ k) (row : ∀ i, ∑ j, A i j ^ 2 = k) : (1 + A).det ^ 2 ≤ (1 + k) ^ Fintype.card n := by
  have pk : 0 < 1 + k := by linarith
  have dd : (1 + A).det ^ 2 = (1 + A * Aᵀ).det := by
    have t : (1 + A)ᵀ = 1 - A := by rw [transpose_add, transpose_one, anti, sub_eq_add_neg]
    rw [sq]; nth_rewrite 2 [← det_transpose]
    rw [t, ← det_mul]; congr 1; rw [anti]; noncomm_ring
  have pos : (1 + A * Aᵀ).PosSemidef := by
    have := (Matrix.PosDef.one (n := n) (R := ℝ)).posSemidef.add (Matrix.posSemidef_self_mul_conjTranspose A)
    rwa [Matrix.conjTranspose_eq_transpose_of_trivial] at this
  have tr : (1 + A * Aᵀ).trace = Fintype.card n * (1 + k) := by
    rw [Matrix.trace_add, Matrix.trace_one]
    have : (A * Aᵀ).trace = ∑ i : n, k := by
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply, ← sq]
      exact sum_congr rfl fun i _ => row i
    rw [this]; simp; ring
  have ev := pos.1.det_eq_prod_eigenvalues
  have s := trace_eigen pos.1
  rw [dd, ev]
  have q : ∏ i, (pos.1.eigenvalues i / (1 + k)) ≤ 1 := by
    calc ∏ i, (pos.1.eigenvalues i / (1 + k)) ≤ ∏ i, Real.exp (pos.1.eigenvalues i / (1 + k) - 1) :=
          prod_le_prod (fun i _ => div_nonneg (pos.eigenvalues_nonneg i) pk.le) fun i _ => by linarith [Real.add_one_le_exp (pos.1.eigenvalues i / (1 + k) - 1)]
      _ = 1 := by
          rw [← Real.exp_sum, sum_sub_distrib, ← sum_div, s, tr]
          simp [mul_div_assoc, pk.ne']
  rw [prod_div_distrib, prod_const, card_univ, div_le_one (by positivity)] at q
  simpa using q
theorem reached (A : Matrix n n ℝ) (anti : Aᵀ = -A) {k : ℝ} (back : A * A = -(k • (1 : Matrix n n ℝ))) : (1 + A).det ^ 2 = (1 + k) ^ Fintype.card n := by
  have t : (1 + A)ᵀ = 1 - A := by rw [transpose_add, transpose_one, anti, sub_eq_add_neg]
  rw [sq]; nth_rewrite 2 [← det_transpose]
  rw [t, ← det_mul]
  have : (1 + A) * (1 - A) = (1 + k) • (1 : Matrix n n ℝ) := by
    have : (1 + A) * (1 - A) = 1 - A * A := by noncomm_ring
    rw [this, back, sub_neg_eq_add, add_smul, one_smul]
  rw [this, det_smul, det_one, mul_one]
def kinds : Matrix (Fin 4) (Fin 4) ℤ := !![0, 1, 1, 1; -1, 0, -1, 1; -1, 1, 0, -1; -1, -1, 1, 0]
theorem four : kinds * kinds = -(3 • (1 : Matrix (Fin 4) (Fin 4) ℤ)) ∧ kindsᵀ = -kinds := by decide
/-- corners as numbers 0 to 7 in twos; forth counts 1 and back -1, with the signs of a winning ring -/
def small (i j : Fin 8) : ℤ :=
  let s : ℕ → ℤ := fun b => if (b = 1 ∧ i.val % 2 = 1) ∨ (b = 2 ∧ (i.val % 2 + i.val / 2 % 2) % 2 = 1) then -1 else 1
  if i.val + 1 = j.val ∧ i.val % 2 = 0 then s 0 else if j.val + 1 = i.val ∧ j.val % 2 = 0 then -s 0
  else if i.val + 2 = j.val ∧ i.val / 2 % 2 = 0 then s 1 else if j.val + 2 = i.val ∧ j.val / 2 % 2 = 0 then -s 1
  else if i.val + 4 = j.val then s 2 else if j.val + 4 = i.val then -s 2 else 0
theorem cube : Matrix.of small * Matrix.of small = -(3 • (1 : Matrix (Fin 8) (Fin 8) ℤ)) ∧ (Matrix.of small)ᵀ = -Matrix.of small := by decide
theorem three_rounds (A R : Matrix n n ℝ) (back : A * A = -((3 : ℝ) • (1 : Matrix n n ℝ))) (round : R * (1 - A) = 1 + A) : R ^ 3 = 1 := by
  have e : (1 - A) * (1 + A) = (4 : ℝ) • (1 : Matrix n n ℝ) := by
    have : (1 - A) * (1 + A) = 1 - A * A := by noncomm_ring
    rw [this, back, sub_neg_eq_add, ← one_smul ℝ (1 : Matrix n n ℝ), smul_smul, ← add_smul]; norm_num
  have r : (4 : ℝ) • R = (2 : ℝ) • (A - 1) := by
    have h := congrArg (· * (1 + A)) round
    simp only [Matrix.mul_assoc, e] at h
    rw [Matrix.mul_smul, Matrix.mul_one] at h
    have g : (1 + A) * (1 + A) = 1 + (2 : ℝ) • A + A * A := by rw [two_smul]; noncomm_ring
    rw [h, g, back]; ext i j; by_cases q : i = j <;> simp [Matrix.one_apply, q]; ring
  have r' : R = (1 / 2 : ℝ) • (A - 1) := by
    have := congrArg ((1 / 4 : ℝ) • ·) r
    simp only [smul_smul] at this; norm_num at this; simpa using this
  have c : (A - 1) * ((A - 1) * (A - 1)) = (8 : ℝ) • (1 : Matrix n n ℝ) := by
    have : (A - 1) * ((A - 1) * (A - 1)) = A * A * A - A * A - A * A - A * A + A + A + A - 1 := by noncomm_ring
    rw [this, back]; ext i j; by_cases q : i = j <;> simp [Matrix.one_apply, Matrix.neg_mul, q] <;> ring
  rw [pow_succ, sq, r', Matrix.mul_assoc]
  simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, c]; norm_num
end ComesBack
#print axioms ComesBack.most_ways
#print axioms ComesBack.reached
#print axioms ComesBack.four
#print axioms ComesBack.cube
#print axioms ComesBack.three_rounds
