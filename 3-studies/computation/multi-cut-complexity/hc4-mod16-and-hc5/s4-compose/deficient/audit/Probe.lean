import Obelisk
open Obelisk
namespace PairAudit
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem correction (a b p l m : Bool) :
    ((a && ((p && b) ^^ m)) ^^ (b && ((p && a) ^^ l)) ^^
      (p && BinarySign.crossing a b)) =
      ((a && m) ^^ (b && l) ^^ (p && a && b)) := by
  rw [BinarySign.crossing_eq_and]
  revert a b p l m
  decide
#print axioms correction
theorem count : 1+9+36+84 > 2^7 := by decide
#print axioms count
theorem detector (_ : Unit) (a : Bool) : a = true ↔ (a && true) = true := by
  cases a <;> decide
#print axioms detector
def edge (_ : Unit) (x : Bool) : Prop := x = true
theorem profile (s t : Bool → Prop) :
    ObeliskSearch.SameFuture edge s t ↔ (s true ↔ t true) := by
  have irr : ObeliskSearch.Irredundant edge := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  rw [ObeliskSearch.memory_iff irr]
  simp [ObeliskSearch.Hit, edge]
#print axioms profile
end PairAudit
