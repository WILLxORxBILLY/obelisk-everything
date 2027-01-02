import Hole
namespace Local
open Charge Gaps
def table (x y : Fin 3) := decide (x ≠ y)
theorem every_chart (i j : Fin 3) (e : i ≠ j) :
    (∀ a b : Bool, table (if a then i else j) (if b then i else j) = decide (a ≠ b)) ∧
    (∀ a b x : Bool, ∃ y : Bool, ∀ t : Bool,
      (t = x ↔ t = y) ↔ (t = a ↔ t = b)) := by
  constructor
  · intro a b
    cases a <;> cases b <;> simp [table,e,Ne.symm e]
  · decide

theorem exact (p h : Fin 3) (e : p ≠ h) :
    Witness.exactMap table p h (Inequality.trade p h) :=
  Inequality.all_pairs p h e

theorem outside_fails :
    table 2 0 = table 2 1 ∧ ¬ Paired table (delta table 0 1) 2 := by
  refine ⟨rfl,?_⟩
  rintro ⟨y,k⟩
  have eq (t : Fin 3) : table 2 t ≠ table y t ↔ table 0 t ≠ table 1 t := by
    rw [← mem,← mem,k]
  have a := eq 2
  have b := eq 0
  have c : y = 2 := by simpa [table] using a
  subst y
  simp [table] at b

theorem triangle : ¬ uniform table := by
  intro h
  obtain ⟨w,g⟩ := transport table h 0 1 2
  have k : ∀ i : Fin 3, xor (xor (table 0 i) (table 1 i)) (table 2 i) = false := by decide
  have a := g 0
  have b := g 1
  rw [k] at a b
  simp [table] at a b
  omega
end Local
#print axioms Local.every_chart
#print axioms Local.exact
#print axioms Local.outside_fails
#print axioms Local.triangle
