import Mathlib.LinearAlgebra.Matrix.Spectrum
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Data.Real.StarOrdered
import Mathlib.Tactic
/-! # Where the ways are most, nobody goes. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 630)
A is the table of links of a net, A i j = - A j i, and the links of each point count k. By step 626 the square of the number of ways is at most (1 + k) for each point.
1. `only_if`    if that is reached, then two steps in a row lead only back: A A = -k.
2. `never_far`  then each number of rounds is a part that stays and a part that goes one link: a 1 + b A.
3. `near`       so nothing is ever found farther from where it was than one link. -/
open Matrix Finset
namespace NobodyGoes
variable {n : Type*} [Fintype n] [DecidableEq n]
theorem trace_eigen {S : Matrix n n ℝ} (h : S.IsHermitian) : ∑ i, h.eigenvalues i = S.trace := by
  have u : star (h.eigenvectorUnitary : Matrix n n ℝ) * (h.eigenvectorUnitary : Matrix n n ℝ) = 1 := (mem_unitaryGroup_iff'.1 h.eigenvectorUnitary.2)
  conv_rhs => rw [h.spectral_theorem, Matrix.trace_mul_comm, ← Matrix.mul_assoc, u, Matrix.one_mul, Matrix.trace_diagonal]
  simp
theorem only_if (A : Matrix n n ℝ) (anti : Aᵀ = -A) {k : ℝ} (hk : 0 ≤ k) (row : ∀ i, ∑ j, A i j ^ 2 = k) (most : (1 + A).det ^ 2 = (1 + k) ^ Fintype.card n) : A * A = -(k • (1 : Matrix n n ℝ)) := by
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
  have s := trace_eigen pos.1
  have q : ∏ i, (pos.1.eigenvalues i / (1 + k)) = 1 := by
    have ev := pos.1.det_eq_prod_eigenvalues
    rw [← dd, most] at ev
    rw [prod_div_distrib, prod_const, card_univ, div_eq_one_iff_eq (by positivity)]
    simpa using ev.symm
  have e : ∏ i, Real.exp (pos.1.eigenvalues i / (1 + k) - 1) = 1 := by
    rw [← Real.exp_sum, sum_sub_distrib, ← sum_div, s, tr]
    simp [mul_div_assoc, pk.ne']
  have p : ∀ i, 0 < pos.1.eigenvalues i / (1 + k) := fun i => by
    refine lt_of_le_of_ne (div_nonneg (pos.eigenvalues_nonneg i) pk.le) fun z => ?_
    have h : ∏ i, (pos.1.eigenvalues i / (1 + k)) = 0 := prod_eq_zero (mem_univ i) z.symm
    rw [q] at h; exact one_ne_zero h
  have all : ∀ i, pos.1.eigenvalues i = 1 + k := fun i => by
    by_contra ne
    have lt : ∏ i, (pos.1.eigenvalues i / (1 + k)) < ∏ i, Real.exp (pos.1.eigenvalues i / (1 + k) - 1) :=
      prod_lt_prod (fun i _ => p i) (fun i _ => by linarith [Real.add_one_le_exp (pos.1.eigenvalues i / (1 + k) - 1)])
        ⟨i, mem_univ i, by
          have : pos.1.eigenvalues i / (1 + k) - 1 ≠ 0 := fun z => ne ((div_eq_one_iff_eq pk.ne').1 (by linarith))
          linarith [Real.add_one_lt_exp this]⟩
    rw [q, e] at lt; exact lt_irrefl _ lt
  have one : 1 + A * Aᵀ = (1 + k) • (1 : Matrix n n ℝ) := by
    have u : (pos.1.eigenvectorUnitary : Matrix n n ℝ) * star (pos.1.eigenvectorUnitary : Matrix n n ℝ) = 1 := mem_unitaryGroup_iff.1 pos.1.eigenvectorUnitary.2
    have d : diagonal (RCLike.ofReal ∘ pos.1.eigenvalues) = (1 + k) • (1 : Matrix n n ℝ) := by
      ext i j; by_cases h : i = j
      · subst h; simp [all i]
      · simp [h]
    conv_lhs => rw [pos.1.spectral_theorem, d, Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, u]
  rw [anti, add_smul, one_smul, Matrix.mul_neg] at one
  have := add_left_cancel one
  rw [← this, neg_neg]
theorem never_far (A R : Matrix n n ℝ) {k : ℝ} (hk : 0 ≤ k) (back : A * A = -(k • (1 : Matrix n n ℝ))) (round : R * (1 - A) = 1 + A) (t : ℕ) : ∃ a b : ℝ, R ^ t = a • (1 : Matrix n n ℝ) + b • A := by
  have pk : (1 + k) ≠ 0 := by linarith
  have e : (1 - A) * (1 + A) = (1 + k) • (1 : Matrix n n ℝ) := by
    have : (1 - A) * (1 + A) = 1 - A * A := by noncomm_ring
    rw [this, back, sub_neg_eq_add, add_smul, one_smul]
  have r : R = ((1 - k) / (1 + k)) • (1 : Matrix n n ℝ) + (2 / (1 + k)) • A := by
    have h := congrArg (· * (1 + A)) round
    simp only [Matrix.mul_assoc, e] at h
    rw [Matrix.mul_smul, Matrix.mul_one] at h
    have g : (1 + A) * (1 + A) = 1 + (2 : ℝ) • A + A * A := by rw [two_smul]; noncomm_ring
    rw [g, back] at h
    have : R = (1 + k)⁻¹ • ((1 + k) • R) := by rw [smul_smul, inv_mul_cancel₀ pk, one_smul]
    rw [this, h]; ext i j; simp only [Matrix.smul_apply, Matrix.add_apply, Matrix.neg_apply, smul_eq_mul]; field_simp; ring
  induction t with
  | zero => exact ⟨1, 0, by simp⟩
  | succ t ih =>
    obtain ⟨a, b, h⟩ := ih
    refine ⟨a * ((1 - k) / (1 + k)) - b * (2 / (1 + k)) * k, a * (2 / (1 + k)) + b * ((1 - k) / (1 + k)), ?_⟩
    rw [pow_succ, h, r]
    simp only [Matrix.add_mul, Matrix.mul_add, Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, back, smul_neg, smul_smul]
    ext i j; simp only [Matrix.smul_apply, Matrix.add_apply, Matrix.neg_apply, smul_eq_mul]; ring
theorem near (A R : Matrix n n ℝ) {k : ℝ} (hk : 0 ≤ k) (back : A * A = -(k • (1 : Matrix n n ℝ))) (round : R * (1 - A) = 1 + A) (t : ℕ) {i j : n} (ne : i ≠ j) (no_link : A i j = 0) : (R ^ t) i j = 0 := by
  obtain ⟨a, b, h⟩ := never_far A R hk back round t
  rw [h]; simp [ne, no_link]
end NobodyGoes
#print axioms NobodyGoes.only_if
#print axioms NobodyGoes.never_far
#print axioms NobodyGoes.near
