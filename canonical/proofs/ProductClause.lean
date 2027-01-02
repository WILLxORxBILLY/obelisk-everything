import Std

namespace ProductClause

/-- The three products on an anisotropic marker plane remove both coordinates. -/
theorem marker (p q : Bool) :
    ((p && q) = false ∧ (p && (p ^^ q)) = false ∧ (q && (p ^^ q)) = false)
      ↔ (p = false ∧ q = false) := by
  cases p <;> cases q <;> decide

/-- At anchor zero an ordinary bit is forced off. At anchor one it is free. -/
theorem anchor (u t : Bool) :
    (u && (u ^^ t)) = false ↔ (t = true ∨ u = false) := by
  cases u <;> cases t <;> decide

/-- On the nonzero branch, A, B, C mean the three literals are false.
The equivalence fixes z uniquely and rules out precisely the false clause. -/
theorem clause (a b c z : Bool) :
    ((z && (!a)) = false ∧ (z && (!b)) = false ∧
     ((a ^^ z) && (b ^^ z)) = false ∧ (z && c) = false) ↔
      (z = (a && b) ∧ (a && b && c) = false) := by
  cases a <;> cases b <;> cases c <;> cases z <;> decide

/-- Pair-product answers recover two bits, including the all-zero option. -/
theorem recover (a b : Bool) :
    let p := a && b
    let q := a && (a ^^ b)
    let r := b && (a ^^ b)
    (p ^^ q) = a ∧ (p ^^ r) = b := by
  cases a <;> cases b <;> decide

#print axioms marker
#print axioms anchor
#print axioms clause
#print axioms recover

end ProductClause
