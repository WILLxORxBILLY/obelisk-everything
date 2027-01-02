import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.NormNum

/-! Rational matrix certificate for the order-1/3 split comparison.
The pure-state affinity-cubing identity is established in the accompanying text.
Here the certified traces are evaluated on matrices constructed from the witness.
-/
set_option autoImplicit false
namespace SplitWitness

abbrev M := Matrix (Fin 2) (Fin 2) ℚ

def visible (s : ℚ) : M := !![3/5, 0; 0, s * (4/5)]
def reference : M := !![5/7, 3/7; 3/7, 2/7]
def invisible : M := !![1/2, 1/2; 1/2, 1/2]
def first (s : ℚ) : M := (1/2 : ℚ) • (visible s * visible s)
def total (s : ℚ) : M := first s + (1/2 : ℚ) • invisible
def weight (s : ℚ) : M := visible s * (reference * reference) * visible s
def score (s : ℚ) (B : M) : ℚ := (weight s * (B * B)).trace
def difference (s : ℚ) : ℚ := score s (total s) - score s (first s)

private theorem first_eval (s : ℚ) : first s = !![9/50, 0; 0, (s * (4/5)) * (s * (4/5)) / 2] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [first, visible, Matrix.smul_apply] <;> ring

/-- Changing the sign of the Schmidt coefficient does not change the B marginal. -/
theorem same_marginal : total 1 = total (-1) := by norm_num [total, first_eval]

private theorem score_eval (s : ℚ) (a b c d : ℚ) :
    score s !![a,b;c,d] =
    (306/1225) * (a*a+b*c) + (36/175)*s*(c*a+d*c+b*a+d*b) +
      (208/1225)*s^2*(c*b+d*d) := by
  simp [score, weight, visible, reference, Matrix.trace_fin_two_of]
  ring

private theorem total_eval (s : ℚ) : total s = !![43/100,1/4;1/4,(s*(4/5))*(s*(4/5))/2+1/4] := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [total, first_eval, invisible, Matrix.add_apply, Matrix.smul_apply]

/-- The exact two signs in the actual rational matrix trace difference. -/
theorem exact_split : difference 1 = 25107/122500 ∧ difference (-1) = -93/122500 := by
  norm_num [difference, total_eval, first_eval, score_eval]

/-- The split comparison is false on one phase and true on the other. -/
theorem opposite_decisions : difference (-1) < 0 ∧ 0 < difference 1 := by
  rw [exact_split.1, exact_split.2]
  norm_num

#print axioms same_marginal
#print axioms exact_split
#print axioms opposite_decisions
end SplitWitness


#print axioms SplitWitness.same_marginal
#print axioms SplitWitness.exact_split
#print axioms SplitWitness.opposite_decisions
