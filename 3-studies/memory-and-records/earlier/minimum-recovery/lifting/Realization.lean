import Twist
import Mathlib.Basic.Complex.Basic
import Mathlib.Data.Fintype.BigOperators

set_option autoImplicit false
set_option maxRecDepth 4096
namespace CommonProbe

abbrev Registers := Profile × Profile

def compose (mode : Bool) (x y : Profile) : Profile :=
  if mode then alternative x y else x ^^^ y

def step (mode : Bool) (p : Registers) : Registers :=
  (p.1, compose mode p.1 p.2)

theorem step_twice (mode : Bool) (p : Registers) :
    step mode (step mode p) = p := by
  rcases p with ⟨x,y⟩
  cases mode with
  | false =>
    change (x, x ^^^ (x ^^^ y)) = (x,y)
    rw [← BitVec.xor_assoc, BitVec.xor_self, BitVec.zero_xor]
  | true =>
    change (x, alternative x (alternative x y)) = (x,y)
    rw [← alternative_assoc, alternative_self,
        alternative_comm 0 y, alternative_unit]

theorem same_calibration (i j : Four.Idx) :
    step false (row i,row j) = step true (row i,row j) := by
  change (row i, row i ^^^ row j) = (row i, alternative (row i) (row j))
  rw [same_two]

def gate (mode : Bool) : Registers ≃ Registers where
  toFun := step mode
  invFun := step mode
  left_inv := step_twice mode
  right_inv := step_twice mode

/-- A single reversible law leaves its input flag fixed. -/
def controlledStep (p : Bool × Registers) : Bool × Registers :=
  (p.1, step p.1 p.2)

theorem controlled_twice (p : Bool × Registers) :
    controlledStep (controlledStep p) = p := by
  rcases p with ⟨mode,p⟩
  change (mode,step mode (step mode p)) = (mode,p)
  rw [step_twice]

def controlledGate : (Bool × Registers) ≃ (Bool × Registers) where
  toFun := controlledStep
  invFun := controlledStep
  left_inv := controlled_twice
  right_inv := controlled_twice

open scoped BigOperators

def permute {L : Type} (e : L ≃ L) (ψ : L → ℂ) : L → ℂ :=
  fun l => ψ (e.symm l)

/-- Inner product preservation for the reversible basis permutation. -/
theorem preserves_inner_product {L : Type} [Fintype L] (e : L ≃ L) (ψ ϕ : L → ℂ) :
    (∑ l, star (permute e ψ l) * permute e ϕ l) = ∑ l, star (ψ l) * ϕ l :=
  Equiv.sum_comp e.symm (fun l => star (ψ l) * ϕ l)

/-- The two operations agree on any coherent state supported on original
    name pairs. The same argument applies separately at each ancillary index. -/
theorem coherent_calibration (ψ : Registers → ℂ)
    (outside : ∀ p, (¬ ∃ i j : Four.Idx, p = (row i,row j)) → ψ p = 0) :
    permute (gate false) ψ = permute (gate true) ψ := by
  funext p
  change ψ (step false p) = ψ (step true p)
  by_cases equal : step false p = step true p
  · rw [equal]
  have nofalse : ¬ ∃ i j : Four.Idx, step false p = (row i,row j) := by
    rintro ⟨i,j,h⟩
    have c := same_calibration i j
    rw [← h,step_twice] at c
    have u := congrArg (step true) c
    rw [step_twice] at u
    exact equal u.symm
  have notrue : ¬ ∃ i j : Four.Idx, step true p = (row i,row j) := by
    rintro ⟨i,j,h⟩
    have c := same_calibration i j
    rw [← h,step_twice] at c
    have u := congrArg (step false) c
    rw [step_twice] at u
    exact equal u.symm
  rw [outside _ nofalse,outside _ notrue]

theorem reference_calibration {R : Type} (ψ : R → Registers → ℂ)
    (outside : ∀ r p, (¬ ∃ i j : Four.Idx, p = (row i,row j)) → ψ r p = 0) :
    ∀ r, permute (gate false) (ψ r) = permute (gate true) (ψ r) := by
  intro r
  exact coherent_calibration (ψ r) (outside r)

theorem first_product_label :
    (step false (row 1,row 4)).2 = 448 ∧
    (step true (row 1,row 4)).2 = 448 ∧
    probe8 448 = false := by decide +kernel

def testInput : Registers := (row 1 ^^^ row 4,row 5)

theorem actual_outputs :
    (controlledStep (false,testInput)).2.2 = firstTriple ∧
    (controlledStep (true,testInput)).2.2 = secondTriple := by decide +kernel

def test (mode : Bool) : Bool := probe8 (controlledStep (mode,testInput)).2.2

theorem trial : test false = true ∧ test true = false := by decide +kernel

def calibration (mode : Bool) : Four.Idx → Four.Idx → Registers :=
  fun i j => (controlledStep (mode,(row i,row j))).2

/-- Every static input independent of the flag may be included. -/
theorem no_decoder {S : Type} (static : S) :
    ¬ ∃ f : S × (Four.Idx → Four.Idx → Registers) → Bool,
        ∀ mode, f (static,calibration mode) = test mode := by
  rintro ⟨f,h⟩
  have same : calibration false = calibration true := by
    funext i j
    exact same_calibration i j
  have first := (h false).trans trial.1
  have second := (h true).trans trial.2
  exact Bool.noConfusion (first.symm.trans
    ((congrArg (fun calibrationTable => f (static,calibrationTable)) same).trans second))

#print axioms step_twice
#print axioms controlled_twice
#print axioms preserves_inner_product
#print axioms coherent_calibration
#print axioms reference_calibration
#print axioms first_product_label
#print axioms trial
#print axioms no_decoder
end CommonProbe
