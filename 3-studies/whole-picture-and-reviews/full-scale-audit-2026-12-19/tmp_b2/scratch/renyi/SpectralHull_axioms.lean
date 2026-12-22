import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Data.Matrix.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

set_option autoImplicit false

open scoped BigOperators

namespace SpectralHull

section Interpolation

variable {K I V : Type*} [Field K] [Fintype I] [DecidableEq I]
  [AddCommMonoid V] [Module K V]

/-- The first `card I` power moments of `b` recover every component of `b`.
The recovery weights are the coefficients of the corresponding Lagrange basis polynomial. -/
theorem recover_component (lam : I → K) (hlam : Function.Injective lam)
    (b : I → V) (i : I) :
    b i = ∑ j ∈ Finset.range (Fintype.card I),
      (Lagrange.basis Finset.univ lam i).coeff j • (∑ t, lam t ^ j • b t) := by
  let p := Lagrange.basis Finset.univ lam i
  have hi : i ∈ (Finset.univ : Finset I) := Finset.mem_univ i
  have hp : p.natDegree < Fintype.card I := by
    dsimp [p]
    rw [Lagrange.natDegree_basis hlam.injOn hi, Finset.card_univ]
    exact Nat.sub_lt (Fintype.card_pos_iff.mpr ⟨i⟩) Nat.one_pos
  change b i = ∑ j ∈ Finset.range (Fintype.card I),
    p.coeff j • (∑ t, lam t ^ j • b t)
  calc
    b i = ∑ t, p.eval (lam t) • b t := by
      symm
      calc
        (∑ t, p.eval (lam t) • b t) = p.eval (lam i) • b i := by
          refine Finset.sum_eq_single i (fun t ht hti => ?_) (fun h => (h hi).elim)
          dsimp [p]
          rw [Lagrange.eval_basis_of_ne hti.symm ht, zero_smul]
        _ = b i := by
          dsimp [p]
          rw [Lagrange.eval_basis_self hlam.injOn hi, one_smul]
    _ = ∑ j ∈ Finset.range (Fintype.card I),
          p.coeff j • (∑ t, lam t ^ j • b t) := by
      simp only [Polynomial.eval_eq_sum_range' hp, Finset.sum_smul, Finset.smul_sum, mul_smul]
      exact Finset.sum_comm

/-- If the first `card I` power moments vanish, all components vanish. In particular,
`V` may be any rectangular matrix space over `K`. -/
theorem components_eq_zero_of_moments (lam : I → K) (hlam : Function.Injective lam)
    (b : I → V) (h : ∀ j < Fintype.card I, (∑ t, lam t ^ j • b t) = 0) :
    ∀ i, b i = 0 := by
  intro i
  rw [recover_component lam hlam b i]
  exact Finset.sum_eq_zero fun j hj => by rw [h j (Finset.mem_range.mp hj), smul_zero]

end Interpolation

section Matrices

variable {K I n m l : Type*} [Field K] [Fintype I] [DecidableEq I]
  [Fintype n] [DecidableEq n]

/-- If `R * P i = lam i • P i`, then the same relation holds for every power. -/
theorem pow_mul_component (R P : Matrix n n K) (a : K) (h : R * P = a • P)
    (j : ℕ) : R ^ j * P = a ^ j • P := by
  induction j with
  | zero => simp
  | succ j ih => rw [pow_succ', Matrix.mul_assoc, ih, Matrix.mul_smul, h, ← mul_smul, pow_succ]

omit [DecidableEq I] in
/-- A known spectral resolution (`∑ i, P i = 1`, `R * P i = lam i • P i`)
expands the filtered matrix powers into moments of the filtered components. -/
theorem matrix_power_moment (R : Matrix n n K) (P : I → Matrix n n K) (lam : I → K)
    (hsum : (∑ i, P i) = 1) (heig : ∀ i, R * P i = lam i • P i)
    (Q : Matrix l n K) (X : Matrix n m K) (j : ℕ) :
    Q * (R ^ j * X) = ∑ i, lam i ^ j • (Q * (P i * X)) := by
  calc
    Q * (R ^ j * X) = Q * (R ^ j * ((∑ i, P i) * X)) := by
      rw [hsum, Matrix.one_mul]
    _ = ∑ i, lam i ^ j • (Q * (P i * X)) := by
      simp only [Matrix.sum_mul, Matrix.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      rw [← Matrix.mul_assoc (R ^ j), pow_mul_component R (P i) (lam i) (heig i),
        Matrix.smul_mul, Matrix.mul_smul]

/-- The filtered component `Q * (P i * X)` is an explicit linear combination of the
first `card I` filtered powers, one for each distinct eigenvalue. Projections need
not be rank one: a single `P i` can represent an entire eigenspace. -/
theorem recover_matrix_component (R : Matrix n n K) (P : I → Matrix n n K) (lam : I → K)
    (hlam : Function.Injective lam) (hsum : (∑ i, P i) = 1)
    (heig : ∀ i, R * P i = lam i • P i) (Q : Matrix l n K) (X : Matrix n m K) (i : I) :
    Q * (P i * X) = ∑ j ∈ Finset.range (Fintype.card I),
      (Lagrange.basis Finset.univ lam i).coeff j • (Q * (R ^ j * X)) := by
  simp only [matrix_power_moment R P lam hsum heig Q X]
  exact recover_component lam hlam (fun t => Q * (P t * X)) i

/-- The first `card I` filtered powers vanish exactly when every filtered spectral
component vanishes. Neither positivity nor any restriction on `Q` is required. -/
theorem matrix_powers_eq_zero_iff (R : Matrix n n K) (P : I → Matrix n n K) (lam : I → K)
    (hlam : Function.Injective lam) (hsum : (∑ i, P i) = 1)
    (heig : ∀ i, R * P i = lam i • P i) (Q : Matrix l n K) (X : Matrix n m K) :
    (∀ j < Fintype.card I, Q * (R ^ j * X) = 0) ↔ (∀ i, Q * (P i * X) = 0) := by
  constructor
  · intro h
    apply components_eq_zero_of_moments lam hlam
    intro j hj
    rw [← matrix_power_moment R P lam hsum heig Q X, h j hj]
  · intro h j _
    rw [matrix_power_moment R P lam hsum heig Q X]
    exact Finset.sum_eq_zero fun i _ => by rw [h i, smul_zero]

omit [Fintype n] [DecidableEq n] in
private theorem column_sum_smul {T : Type*} (s : Finset T) (a : T → K)
    (A : T → Matrix n m K) (c : m) :
    (∑ t ∈ s, a t • A t).col c = ∑ t ∈ s, a t • (A t).col c := by
  funext r
  simp [Matrix.col]

/-- The span of all columns of the spectral components of `X` is the span of
the columns of its first `card I` power iterates. -/
theorem span_component_columns_eq_span_power_columns
    (R : Matrix n n K) (P : I → Matrix n n K) (lam : I → K)
    (hlam : Function.Injective lam) (hsum : (∑ i, P i) = 1)
    (heig : ∀ i, R * P i = lam i • P i) (X : Matrix n m K) :
    Submodule.span K (Set.range fun ic : I × m => (P ic.1 * X).col ic.2) =
      Submodule.span K (Set.range fun jc : Fin (Fintype.card I) × m =>
        (R ^ (jc.1 : ℕ) * X).col jc.2) := by
  apply le_antisymm <;> rw [Submodule.span_le]
  · rintro _ ⟨⟨i, c⟩, rfl⟩
    have h := recover_matrix_component R P lam hlam hsum heig (1 : Matrix n n K) X i
    simp only [Matrix.one_mul] at h
    change (P i * X).col c ∈ _
    rw [show (P i * X).col c = _ from congrArg (fun A : Matrix n m K => A.col c) h,
      column_sum_smul]
    exact Submodule.sum_mem _ fun j hj => Submodule.smul_mem _ _
      (Submodule.subset_span ⟨(⟨j, Finset.mem_range.mp hj⟩, c), rfl⟩)
  · rintro _ ⟨⟨j, c⟩, rfl⟩
    have h := matrix_power_moment R P lam hsum heig (1 : Matrix n n K) X (j : ℕ)
    simp only [Matrix.one_mul] at h
    change (R ^ (j : ℕ) * X).col c ∈ _
    rw [show (R ^ (j : ℕ) * X).col c = _ from congrArg (fun A : Matrix n m K => A.col c) h,
      column_sum_smul]
    exact Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _
      (Submodule.subset_span ⟨(i, c), rfl⟩)

end Matrices

/-- Real `3 × 3` example: `diag(0,2,2)` has two distinct eigenvalues. Two moments
suffice even though the `2`-eigenspace is two-dimensional. -/
theorem real_three_by_three_two_moments
    (Q : Matrix (Fin 1) (Fin 3) ℝ) (X : Matrix (Fin 3) (Fin 1) ℝ) :
    let R : Matrix (Fin 3) (Fin 3) ℝ := Matrix.diagonal (fun a => if a = 0 then 0 else 2)
    let P₀ : Matrix (Fin 3) (Fin 3) ℝ := Matrix.diagonal (fun a => if a = 0 then 1 else 0)
    let P₂ : Matrix (Fin 3) (Fin 3) ℝ := Matrix.diagonal (fun a => if a = 0 then 0 else 1)
    (Q * X = 0 ∧ Q * (R * X) = 0) ↔ (Q * (P₀ * X) = 0 ∧ Q * (P₂ * X) = 0) := by
  dsimp only
  let d : Fin 3 → ℝ := fun a => if a = 0 then 0 else 2
  let p : Fin 2 → Fin 3 → ℝ := fun i a => if (i = 0) = (a = 0) then 1 else 0
  let R := Matrix.diagonal d
  let P := fun i => Matrix.diagonal (p i)
  let lam : Fin 2 → ℝ := fun i => if i = 0 then 0 else 2
  have hlam : Function.Injective lam := by
    intro i j h
    fin_cases i <;> fin_cases j <;> first | rfl | norm_num [lam] at h
  have hsum : (∑ i, P i) = 1 := by
    rw [Fin.sum_univ_two]
    ext a b
    by_cases hab : a = b
    · subst b
      by_cases ha : a = 0 <;> norm_num [P, p, ha]
    · simp [P, Matrix.diagonal_apply_ne _ hab, Matrix.one_apply_ne hab]
  have heig : ∀ i, R * P i = lam i • P i := by
    intro i
    change Matrix.diagonal d * Matrix.diagonal (p i) = lam i • Matrix.diagonal (p i)
    rw [Matrix.diagonal_mul_diagonal]
    ext a b
    by_cases hab : a = b
    · subst b
      fin_cases i <;> by_cases ha : a = 0 <;> norm_num [d, p, lam, ha]
    · simp [Matrix.diagonal_apply_ne _ hab]
  have hm := matrix_powers_eq_zero_iff R P lam hlam hsum heig Q X
  rw [Fintype.card_fin] at hm
  have hleft : (∀ j < 2, Q * (R ^ j * X) = 0) ↔
      (Q * X = 0 ∧ Q * (R * X) = 0) := by
    constructor
    · intro h
      exact ⟨by simpa using h 0 (by decide), by simpa using h 1 (by decide)⟩
    · rintro ⟨h₀, h₁⟩ j hj
      have hj' : j = 0 ∨ j = 1 := by omega
      rcases hj' with rfl | rfl
      · simpa using h₀
      · simpa using h₁
  rw [hleft, Fin.forall_fin_two] at hm
  simpa [R, P, d, p] using hm

end SpectralHull

#print axioms SpectralHull.recover_component
#print axioms SpectralHull.components_eq_zero_of_moments
#print axioms SpectralHull.pow_mul_component
#print axioms SpectralHull.matrix_power_moment
#print axioms SpectralHull.recover_matrix_component
#print axioms SpectralHull.matrix_powers_eq_zero_iff
#print axioms SpectralHull.column_sum_smul
#print axioms SpectralHull.span_component_columns_eq_span_power_columns
#print axioms SpectralHull.real_three_by_three_two_moments


#print axioms SpectralHull.recover_component
#print axioms SpectralHull.components_eq_zero_of_moments
#print axioms SpectralHull.pow_mul_component
#print axioms SpectralHull.matrix_power_moment
#print axioms SpectralHull.recover_matrix_component
#print axioms SpectralHull.matrix_powers_eq_zero_iff
#print axioms SpectralHull.span_component_columns_eq_span_power_columns
#print axioms SpectralHull.real_three_by_three_two_moments
