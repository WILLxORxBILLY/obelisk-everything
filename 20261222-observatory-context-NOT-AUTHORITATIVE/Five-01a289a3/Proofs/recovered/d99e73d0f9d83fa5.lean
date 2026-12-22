import Sheets
import Enlarge

/-! Common records on an arbitrary naming type.
Only endpoints of actual positive triples must have names. -/
open QB QB.Space
namespace Orbit.Chart
variable {V W I : Type} [Fintype V] [Fintype W] {q : ℤ}

theorem namedTriple (C : Chart V q) (f : I → V)
    (complete : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, f i = y)
    {x y z : V} (h : C.tri x y z) : ∃ i j k, f i = x ∧ f j = y ∧ f k = z := by
  obtain ⟨b,u,v,w,rfl⟩ := h
  have a : C.A.Full C.h x y = 1 := by simp [Full,line,allBit,b,u,v,w]
  have regC := (C.A.reg C.h).2
  obtain ⟨i,hi⟩ := complete y x ((regC.1 y x).trans a)
  obtain ⟨j,hj⟩ := complete x y a
  obtain ⟨k,hk⟩ := complete _ _ ((regC.2.1 x y).trans a)
  exact ⟨i,j,k,hi,hj,hk⟩

/-- A common complete record produces an ambient permutation preserving incidence.
The extension only fills in unnamed points. It need not itself preserve the form. -/
theorem record (C : Chart V q) (D : Chart W q) (L : I → I → I → Prop)
    (f : I → V) (inj : Function.Injective f)
    (complete : ∀ x y, C.A.Full C.h x y = 1 → ∃ i, f i = y)
    (lines : ∀ i j k, L i j k ↔ C.tri (f i) (f j) (f k))
    (g : I → W) (inj' : Function.Injective g)
    (complete' : ∀ x y, D.A.Full D.h x y = 1 → ∃ i, g i = y)
    (lines' : ∀ i j k, L i j k ↔ D.tri (g i) (g j) (g k)) :
    ∃ F : V ≃ W, ∀ x y z, C.tri x y z ↔ D.tri (F x) (F y) (F z) := by
  let R := fun x y => ∃ i, f i = x ∧ g i = y
  have left (x y : V) (z : W) (a : R x z) (b : R y z) : x = y := by
    obtain ⟨i,rfl,hi⟩ := a
    obtain ⟨j,rfl,hj⟩ := b
    exact congrArg f (inj' (hi.trans hj.symm))
  have right (x : V) (y z : W) (a : R x y) (b : R x z) : y = z := by
    obtain ⟨i,hi,rfl⟩ := a
    obtain ⟨j,hj,rfl⟩ := b
    exact congrArg g (inj (hi.trans hj.symm))
  have size : Fintype.card V = Fintype.card W := by
    have := C.size.trans D.size.symm
    omega
  obtain ⟨F,ext⟩ := Orbit.enlarge size R left right
  have matched (i : I) : F (f i) = g i := ext _ _ ⟨i,rfl,rfl⟩
  refine ⟨F,?_⟩
  intro x y z
  constructor
  · intro h
    obtain ⟨i,j,k,rfl,rfl,rfl⟩ := C.namedTriple f complete h
    rw [matched,matched,matched]
    exact (lines' i j k).mp ((lines i j k).mpr h)
  · intro h
    obtain ⟨i,j,k,hi,hj,hk⟩ := D.namedTriple g complete' h
    rw [← F.injective ((matched i).trans hi),← F.injective ((matched j).trans hj),
      ← F.injective ((matched k).trans hk)]
    exact (lines i j k).mp ((lines' i j k).mpr (by rwa [hi,hj,hk]))

end Orbit.Chart
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.Chart.namedTriple
#print axioms Orbit.Chart.record
