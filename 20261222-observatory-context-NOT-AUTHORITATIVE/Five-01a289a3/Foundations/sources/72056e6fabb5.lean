import Obelisk
import Fibre
open QB QB.Space
open scoped Classical
noncomputable section
namespace Orbit
variable {N I J : Type} [Fintype N] [Fintype I] [Fintype J]

theorem completeGraph (A : Table I) (B : Table J) (m k n l : ℕ)
    (a : Minimum A m k) (b : Minimum B n l) (L : N → N → N → Prop)
    (t : Gives A.space A.H L) :
    (∃ R, Gives B.space B.H R ∧ graphOf L = graphOf R) ↔ Same A.space A.H B.space B.H := by
  constructor
  · rintro ⟨R,r,h⟩
    exact (orbitFromPairs A B m k n l a b L R t r h).2
  exact fun s => ⟨L,s.transport t,rfl⟩

theorem thirdRepair (x : Input N) (p r : N) (b : ℕ) :
    Repair.Fits (fun y : fibre x => y.val.val p r) (Fin b → Bool) ↔
    Repair.count (fun f : Repair.Aut (reading x) => Repair.pull (reading x) x.val f p r) ≤ 2^b := by
  rw [Repair.exactBits]
  have h (z : N → Prop) : (∃ y : fibre x, y.val.val p r = z) ↔
      ∃ f : Repair.Aut (reading x), Repair.pull (reading x) x.val f p r = z := by
    constructor
    · rintro ⟨y,rfl⟩
      obtain ⟨f,e⟩ := (fullFibre x y.val.val).mp ⟨y.val,y.property,rfl⟩
      exact ⟨f,by rw [e]⟩
    · rintro ⟨f,rfl⟩
      obtain ⟨y,h,e⟩ := (fullFibre x _).mpr ⟨f,rfl⟩
      exact ⟨⟨y,h⟩,by change y.val p r = _; rw [e]⟩
  rw [Repair.sameCount _ _ h]

end Orbit
end
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Orbit.completeGraph
#print axioms Orbit.thirdRepair
