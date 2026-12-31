import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/- The mathematical packer at a fixed world. We keep the off-diagonal
   orthogonality and diagonal calibration obligations visible. -/
open Finset
set_option autoImplicit false
namespace Packed
variable {I V : Type} [DecidableEq I] [AddCommMonoid V]

structure Linear (V : Type) [AddCommMonoid V] where
  fn : V → V
  zero : fn 0 = 0
  add : ∀ x y, fn (x + y) = fn x + fn y

theorem distribute (f : Linear V) (s : Finset I) (x : I → V) :
    f.fn (∑ i ∈ s, x i) = ∑ i ∈ s, f.fn (x i) := by
  induction s using Finset.induction_on with
  | empty => simp [f.zero]
  | @insert a s ha ih => rw [sum_insert ha, sum_insert ha, f.add, ih]

structure Pair (V : Type) [AddCommMonoid V] where
  fn : V → V → V
  l : V → Linear V
  r : V → Linear V
  left : ∀ x y, (l y).fn x = fn x y
  right : ∀ x y, (r x).fn y = fn x y

theorem diagonal (s : Finset I) (B : Pair V) (x y : I → V)
    (off : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → B.fn (x i) (y j) = 0) :
    B.fn (∑ i ∈ s, x i) (∑ i ∈ s, y i) = ∑ i ∈ s, B.fn (x i) (y i) := by
  rw [← B.left, distribute]
  refine sum_congr rfl fun i hi => ?_
  rw [B.left, ← B.right, distribute]
  simp only [B.right]
  exact sum_eq_single_of_mem i hi (fun j hj h => off i hi j hj h.symm)

theorem decode (s : Finset I) (B : Pair V) (x y : I → V) (decoder : I → Linear V)
    (payload : I → V)
    (off : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → B.fn (x i) (y j) = 0)
    (sep : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → (decoder i).fn (B.fn (x j) (y j)) = 0)
    (cal : ∀ i ∈ s, (decoder i).fn (B.fn (x i) (y i)) = payload i)
    (base : V) :
    base + ∑ i ∈ s, (decoder i).fn (B.fn (∑ j ∈ s, x j) (∑ j ∈ s, y j))
      = base + ∑ i ∈ s, payload i := by
  rw [diagonal s B x y off]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  rw [distribute, sum_eq_single_of_mem i hi (fun j hj h => sep i hi j hj h.symm)]
  exact cal i hi

#print axioms distribute
#print axioms diagonal
#print axioms decode
end Packed
