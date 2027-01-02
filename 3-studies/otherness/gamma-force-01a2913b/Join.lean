import ForceDictionary
open ObeliskDictionary
namespace GammaForce
def accepts (x y : LineVal) : Prop := x.q = y.p ∧ x.p ≠ y.q
theorem asymmetric (x y : LineVal) (h : accepts x y) : ¬ accepts y x :=
  fun k => h.2 k.1.symm

-- Complete menu. On at least three ports there is a permitted next line at every end.
theorem identified (x y z : LineVal) (hz : accepts x z)
    (same : ∀ w : LineVal, accepts x w ↔ accepts y w) : x = y := by
  have last : y.q = x.q := ((same z).mp hz).1.trans hz.1.symm
  have first : x.p = y.p := by
    by_cases e : x.p = y.p
    · exact e
    · let a : LineVal := ⟨x.q,x.p,Ne.symm x.distinct⟩
      have ha : accepts y a := ⟨last,Ne.symm e⟩
      exact False.elim (((same a).mpr ha).2 rfl)
  cases x; cases y; simp only [LineVal.mk.injEq]
  exact ⟨first,last.symm⟩

#print axioms asymmetric
#print axioms identified
end GammaForce
