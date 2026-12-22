import Coverage
import Persistence
namespace LastDifference
open Obelisk.One
noncomputable section
variable {I P : Type} {H : Op P} {L R : I → I} {p a b : P}

def meets (L R : I → I) (S : I → Prop) :=
  ∀ e : ℤ → I, Function.Injective e → Track (via L R) e → ∃ i, S (e i)

def didDiffer (w : Fibre H L R p) := Other w.val

theorem onePerComponent (h : Axiom H) (symm : Mutual L R) (pa : p ≠ a) (pb : p ≠ b)
    (ab : a ≠ b) (S : I → Prop) :
    Encounter.Rec (see (H := H) (L := L) (R := R) (p := p) S) didDiffer ↔ meets L R S := by
  rw [Encounter.Rec,Obelisk.recovery_iff_constant_on_fibres]
  have m := of_triple pa pb ab
  have detect (w : Fibre H L R p) : didDiffer w ↔ ∃ i, p ≠ w.val i := by
    constructor
    · rintro ⟨i,j,ne⟩
      by_cases eq : p = w.val i
      · exact ⟨j,fun g => ne (eq.symm.trans g)⟩
      exact ⟨i,eq⟩
    · rintro ⟨i,ne⟩
      by_contra no
      have k := w.property i
      rw [unchanged (show ¬ Other w.val from no)] at k
      exact ne k.symm
  constructor
  · intro dec e inj t
    by_contra missed
    obtain ⟨w,z,_,_⟩ := seed h pa pb ab 0
    let live : Fibre H L R p := ⟨_,realizes h symm inj t w⟩
    let flat : Fibre H L R p := ⟨fun _ => p,by intro i; simp [run]⟩
    have same : see S live = see S flat := by
      refine Prod.ext rfl ?_
      funext j
      have absent : ¬ ∃ i, e i = j.val := by
        rintro ⟨i,k⟩
        exact missed ⟨i,k.symm ▸ j.property⟩
      change install e w j.val = p
      simp [install,absent]
    have yes : didDiffer live := by
      apply (detect live).mpr
      refine ⟨e 0,?_⟩
      change p ≠ install e w (e 0)
      rwa [inserted e inj,z]
    obtain ⟨_,k⟩ := (detect flat).mp ((dec live flat same).mp yes)
    exact k rfl
  · intro good x y eq
    have lift (w v : Fibre H L R p) (same : see S w = see S v) (d : didDiffer w) :
        didDiffer v := by
      obtain ⟨i,k⟩ := (detect w).mp d
      obtain ⟨e,e0,t,inj,u⟩ := necessity h m symm w.property k
      obtain ⟨j,hj⟩ := good e (fun _ _ z => inj (congrArg w.val z)) t
      have neq := away h m u (z := 0) (by simpa [e0] using k) j
      have hit : w.val (e j) = v.val (e j) := congrFun (congrArg Prod.snd same) ⟨e j,hj⟩
      exact (detect v).mpr ⟨e j,fun z => neq (z.trans hit.symm)⟩
    exact propext ⟨lift x y eq,lift y x eq.symm⟩

#print axioms onePerComponent
#print axioms everyComponent
end
end LastDifference
