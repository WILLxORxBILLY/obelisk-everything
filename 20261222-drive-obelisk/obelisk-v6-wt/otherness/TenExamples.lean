import Square

/-!
# Ten distinct three-label mismatch grids with one parity record

Index zero assigns disjoint constant labels to the two sides. For each
remaining index, the quotient and remainder of (index − 1) by three pick
one exceptional row and one exceptional column. They have different
nonzero labels. The other two rows and two columns share label zero,
so their four intersections are exactly the matching entries.
-/

namespace Otherness.Nine.Ten

abbrev Labels := Fin 3 × Fin 3 × Fin 3

def mismatchRow (x : Fin 3) (v : Labels) : Row :=
  ⟨decide (x ≠ v.1), decide (x ≠ v.2.1), decide (x ≠ v.2.2)⟩

def mismatch (u v : Labels) : Grid :=
  ⟨mismatchRow u.1 v, mismatchRow u.2.1 v, mismatchRow u.2.2 v⟩

def Representable (g : Grid) : Prop := ∃ u v : Labels, mismatch u v = g

private def shared : Fin 3 := ⟨0, by decide⟩
private def rowOnly : Fin 3 := ⟨1, by decide⟩
private def colOnly : Fin 3 := ⟨2, by decide⟩

def oneAt (k : Nat) (x : Fin 3) : Labels :=
  (if k = 0 then x else shared, if k = 1 then x else shared, if k = 2 then x else shared)

def rowLabels (i : Fin 10) : Labels :=
  if i.val = 0 then (rowOnly,rowOnly,rowOnly) else oneAt ((i.val - 1) / 3) rowOnly

def columnLabels (i : Fin 10) : Labels :=
  if i.val = 0 then (colOnly,colOnly,colOnly) else oneAt ((i.val - 1) % 3) colOnly

def witness (i : Fin 10) := mismatch (rowLabels i) (columnLabels i)

theorem representable (i : Fin 10) : Representable (witness i) :=
  ⟨rowLabels i, columnLabels i, rfl⟩

theorem all_odd (i : Fin 10) : record (witness i) = (const true, const true) := by
  decide +revert

theorem injective : Function.Injective witness := by
  intro i j
  decide +revert

#print axioms representable
#print axioms all_odd
#print axioms injective

end Otherness.Nine.Ten
