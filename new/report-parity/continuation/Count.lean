import Counterexample

namespace NeverStops.PathExample
open Item

theorem one_x_along_path (n : ℕ) : cnt (record n) (mean x0) = 1 := by
  induction n with
  | zero => decide
  | succ n ih =>
    have h : mean (u (n+1)) ≠ mean x0 := Ne.symm (u_ne_x (n+1))
    unfold cnt at *
    rw [record, Finset.filter_insert, ite_eq_right h]
    exact ih

theorem some_records_arbitrary_many_x :
    ∀ N, ∃ R, Reach anyPair R ∧ N ≤ cnt R (mean x0) :=
  no_meaning_left_behind trivial (ceiling_never_stops trivial chains_law_qualifies) _

#print axioms one_x_along_path
#print axioms some_records_arbitrary_many_x
end NeverStops.PathExample
