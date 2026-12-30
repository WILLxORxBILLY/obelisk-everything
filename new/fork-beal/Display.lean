import Indexed
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Order.Bounds.Defs

/- New bridge to the notation displayed in G00308, without assuming
   access to the original implementation of Shared.Solves. -/
namespace ForkBeal
namespace Shared
set_option autoImplicit false
variable {J : Type} [DecidableEq J] [Fintype J] {w : ℕ}

def used (rows : Fin w → Finset J) : Finset J :=
  Finset.univ.filter fun j => ∃ i, j ∈ rows i

def matrix (rows : Fin w → Finset J) : Fin w → Indexed.Row J :=
  fun i j => decide (j ∈ rows i)

def Solves (m : J → ℕ) (rows : Fin w → Finset J) (n : ℕ) : Prop :=
  Indexed.Computes m Finset.univ.toList (matrix rows) n

omit [DecidableEq J] [Fintype J] in
private theorem fold (L : List J) (f : J → ℕ) :
    L.foldr (fun j s => f j + s) 0 = (L.map f).sum := by
  induction L with
  | nil => rfl
  | cons j L ih => rw [List.foldr_cons, List.map_cons, List.sum_cons, ih]

theorem bridge (m : J → ℕ) (rows : Fin w → Finset J) :
    Indexed.cost m Finset.univ.toList (matrix rows) =
      ∑ j ∈ used rows, (m j - 1) := by
  let f (j : J) := if Indexed.used (List.ofFn (matrix rows)) j then m j - 1 else 0
  change Finset.univ.toList.foldr (fun j s => f j + s) 0 = _
  rw [fold, Finset.sum_map_toList, used, Finset.sum_filter]
  apply Finset.sum_congr rfl
  intro j _
  simp only [f, Indexed.cost_iff, matrix, decide_eq_true_eq]

end Shared

theorem Shared.optimal :
    ∀ {J : Type} [DecidableEq J] [Fintype J]
      (m : J → ℕ) {w : ℕ}
      (rows : Fin w → Finset J),
      IsLeast
        {n | Shared.Solves m rows n}
        (∑ j ∈ Shared.used rows, (m j - 1)) := by
  intro J _ _ m w rows
  rw [← Shared.bridge]
  obtain ⟨attain, lower⟩ :=
    Indexed.displayed m Finset.univ.toList (Finset.nodup_toList _) (Shared.matrix rows)
  exact ⟨attain, fun _ h => lower _ h⟩

#print axioms Shared.bridge
#print axioms Shared.optimal
end ForkBeal
