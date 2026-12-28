import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

set_option autoImplicit false

/-! A finite multiplicity-matrix obstruction. The hypotheses are imposed on
boundary labels, not on Hilbert-space amplitudes. No assertion is made that
arbitrary geometric defects have such labels. -/
namespace KWBoundary
open scoped BigOperators

/-- If the row and column Gram matrices of a defect action are both `1 + p`
and the action absorbs the permutation on its input, it has no loops on simple
labels. Only the diagonal of the column Gram identity is needed. -/
theorem no_simple_loop {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : ι → ι → ℕ) (p : Equiv.Perm ι)
    (rowGram : ∀ a b, (∑ k, x a k * x b k) =
      (if a = b then 1 else 0) + (if p a = b then 1 else 0))
    (colNorm : ∀ a, (∑ k, x k a * x k a) = 1 + (if p a = a then 1 else 0))
    (absorb : ∀ a b, x a (p b) = x a b) (i : ι) : x i i = 0 := by
  by_contra h
  have pos : 0 < x i i := Nat.pos_of_ne_zero h
  by_cases fixed : p i = i
  · have off : ∀ j, j ≠ i → x j i = 0 := by
      intro j hj
      have gram := rowGram i j
      simp only [fixed, ite_eq_right (Ne.symm hj), Nat.zero_add] at gram
      have le : x i i * x j i ≤ ∑ k, x i k * x j k :=
        Finset.single_le_sum (f := fun k => x i k * x j k)
          (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)
      have prod0 : x i i * x j i = 0 := by omega
      exact (Nat.mul_eq_zero.mp prod0).resolve_left h
    have col := colNorm i
    rw [Finset.sum_eq_single i] at col
    · simp [fixed] at col
      by_cases one : x i i = 1
      · simp [one] at col
      · have two : 2 ≤ x i i := by omega
        have bound := Nat.mul_le_mul two two
        omega
    · intro j _ hj
      simp [off j hj]
    · simp
  · have gram := rowGram i i
    simp [fixed] at gram
    let f : ι → ℕ := fun k => x i k * x i k
    have hsum : (∑ k, f k) = 1 := gram
    have term := Finset.sum_erase_add (s := (Finset.univ : Finset ι)) f (Finset.mem_univ i)
    have mem : p i ∈ (Finset.univ : Finset ι).erase i := by simp [fixed]
    have le : f (p i) ≤ ∑ k ∈ (Finset.univ : Finset ι).erase i, f k :=
      Finset.single_le_sum (f := f) (fun _ _ => Nat.zero_le _) mem
    have eqv : f (p i) = f i := by simp [f, absorb]
    have ppos : 0 < f i := Nat.mul_pos pos pos
    omega

#print axioms no_simple_loop
end KWBoundary


#print axioms KWBoundary.no_simple_loop
