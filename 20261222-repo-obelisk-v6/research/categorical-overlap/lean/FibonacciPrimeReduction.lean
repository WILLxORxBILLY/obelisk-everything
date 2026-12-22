import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.List.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.FinCases

/-!
Exact residue checks for the Fibonacci gauge after dividing each path amplitude
by (1/√φ) for every intermediate vacuum. The only nontrivial adjacent vacuum
projector has rows (a²,a) with a = 1/φ = 2 in the residue field. Thus all
entries needed here are in the prime subfield. These are matrix lemmas.
The ribbon identity and its comparison with the monodromy product are
mathematical inputs, not axioms in this file.
-/

namespace FibonacciPrimeReduction

section FirstOrder

variable {R B : Type*} [CommRing R] [Ring B] [Algebra R B]

/-- Product rule modulo the square of the uniformizer. -/
theorem product_rule {t : R} (sq : t * t = 0) (x y : B) :
    (1 + t • x) * (1 + t • y) = 1 + t • (x + y) := by
  have h : (t • x) * (t • y) = 0 := by
    rw [smul_mul_assoc, mul_smul_comm, smul_smul, sq, zero_smul]
  rw [add_mul, one_mul, mul_add, mul_one, h, add_zero, smul_add, add_assoc,
    add_comm (t • y)]

/-- Ordered products add the first-order coefficients, even for noncommuting factors. -/
theorem product_list {t : R} (sq : t * t = 0) (l : List B) :
    (l.map fun x => (1 + t • x)).prod = 1 + t • l.sum := by
  induction l with
  | nil => simp
  | cons x xs ih => rw [List.map_cons, List.prod_cons, ih, product_rule sq, List.sum_cons]

theorem conjugated {g h : B} (id : g * h = 1) (t : R) (x : B) :
    g * (1 + t • x) * h = 1 + t • (g * x * h) := by
  rw [mul_add, mul_one, mul_smul_comm, add_mul, id, smul_mul_assoc]

end FirstOrder

abbrev k := ZMod 5
abbrev M (n : ℕ) := Matrix (Fin n) (Fin n) k

/-- Total vacuum, paths (1,τ) and (τ,τ) for intermediate charges x₂,x₃. -/
def p23vac : M 2 := !![4,2; 4,2]
def signVac : M 2 := !![1,0; 0,4]
def p13vac := signVac * p23vac * signVac

/-- Total τ, paths (1,τ), (τ,1), (τ,τ). -/
def p23tau : M 3 := !![4,0,2; 0,0,0; 4,0,2]
def p34tau : M 3 := !![0,0,0; 0,4,2; 0,4,2]
def signTau : M 3 := !![1,0,0; 0,4,0; 0,0,4]

/-- The columns give the basis of column labels (1,τ), (τ,1), (τ,τ). -/
def basis : M 3 := !![1,0,0; 0,1,1; 0,1,3]
def invBasis : M 3 := !![1,0,0; 0,4,2; 0,2,3]
def p13tau := invBasis * signTau * p23tau * signTau * basis

theorem columns :
    invBasis * basis = 1 ∧ basis * invBasis = 1 ∧
    invBasis * p34tau * basis = !![0,0,0; 0,1,0; 0,0,0] ∧
    invBasis * signTau * basis = signTau := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;> decide

/-- Diagonal entries are the five ordinary trace overlaps. All cross entries
are nonzero as well, checked directly without a rank test. -/
theorem vacuum_blocks : p13vac = !![4,3; 1,2] := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide

theorem tau_blocks : p13tau = !![4,3,4; 2,4,2; 3,1,3] := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide

theorem nonzero_blocks :
    (∀ i j, p13vac i j ≠ 0) ∧ (∀ i j, p13tau i j ≠ 0) := by
  rw [vacuum_blocks, tau_blocks]
  constructor <;> intro i j <;> fin_cases i <;> fin_cases j <;> decide

/-- First-order full-twist coefficient comparison, with w the number of
active upper strands and N the number of unordered pairs, both reduced mod 5.
D is the sum of the pair projectors. -/
theorem twist {n : ℕ} {w N : k} {T D : M n}
    (h : (-2*w) • (1 : M n) + (2 : k) • T = (3*N) • (1 : M n) - (2 : k) • D) :
    T = (w + 4*N) • (1 : M n) - D := by
  have scalar : ∀ x y t d : k, -2*x + 2*t = 3*y - 2*d → t = (x + 4*y) - d := by
    decide
  ext i j
  have he := congrArg (fun A : M n => A i j) h
  simp only [Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, smul_eq_mul] at he ⊢
  rw [add_mul, mul_assoc (4 : k)]
  apply scalar
  simpa only [mul_assoc] using he

end FibonacciPrimeReduction
