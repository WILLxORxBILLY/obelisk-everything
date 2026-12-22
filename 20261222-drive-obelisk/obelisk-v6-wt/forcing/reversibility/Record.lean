import Balanced

/-! A single old coordinate suffices to recover the complete state of
the symmetric four-register example, even on repeated inputs. -/
namespace Obelisk.Reversibility.Balanced
open Obelisk.One Function
noncomputable section
variable {P : Type} {H : Op P}
variable (h : Axiom H) (room : Room P)
include h room

theorem hold (a b : P) : s H a b a = a := by
  by_cases eq : a = b
  · simp [eq]
  exact ((axiom_iff H).mp h).anchor room _ _ eq

theorem at_first (a b c d : P) :
    s H (s H a b c) (s H a b d) a = s H a b (s H c d a) := by
  rw [((axiom_iff H).mp h).carry,hold h room]

theorem same_anchor (a b c d y z w : P)
    (hu : s H c d a = s H z w a) (hv : s H c d b = s H z w y)
    (hr : s H a b c = s H a y z) (hs : s H a b d = s H a y w) : b = y := by
  have k := (axiom_iff H).mp h
  have inv (r t : P) : Injective (s H r t) :=
    (show Involutive (s H r t) from k.twice r t).injective
  by_cases ab : a = b
  · subst b
    exact inv z w (hu.symm.trans hv)
  by_cases ay : a = y
  · subst y
    exact inv c d (hv.trans hu.symm)
  by_cases cd : c = d
  · subst d
    have zw := inv a y (hr.symm.trans hs)
    simpa [zw] using hv
  by_cases moved : a = s H c d a
  · have same (x t : P) (eq : s H a b x = s H a y t) : x = a ↔ t = a := by
      constructor
      · intro xa; subst x
        exact inv a y (eq.symm.trans ((hold h room a b).trans (hold h room a y).symm))
      · intro ta; subst t
        exact inv a b (eq.trans ((hold h room a y).trans (hold h room a b).symm))
    rcases (k.fixed room c d cd a).mp moved.symm with ac|ad
    · have za := (same c z hr).mp ac.symm
      subst c
      subst z
      rw [k.sym a d,k.sym a w] at hv
      rw [k.sym a b,k.sym a y] at hs
      have eq : (b,d) = (y,w) := (Four.block_bijective h room a).injective (Prod.ext hv hs)
      exact congrArg Prod.fst eq
    · have wa := (same d w hs).mp ad.symm
      subst d
      subst w
      rw [k.sym a b,k.sym a y] at hr
      have eq : (b,c) = (y,z) := (Four.block_bijective h room a).injective (Prod.ext hv hr)
      exact congrArg Prod.fst eq
  apply Obelisk.Composition.anchor_unique h moved ab ay
  rw [← at_first h room,hr,hs,at_first h room,hu]

theorem save_first : Injective (fun v : State P => (round H v,v.1)) := by
  rintro ⟨a,b,c,d⟩ ⟨x,y,z,w⟩ eq
  simp only [round,Prod.mk.injEq] at eq
  obtain ⟨⟨hu,hv,hr,hs⟩,rfl⟩ := eq
  have by' := same_anchor h room a b c d y z w hu hv hr hs
  subst y
  have inv : Involutive (s H a b) := ((axiom_iff H).mp h).twice a b
  rw [inv.injective hr,inv.injective hs]

end
end Obelisk.Reversibility.Balanced
#print axioms Obelisk.Reversibility.Balanced.at_first
#print axioms Obelisk.Reversibility.Balanced.save_first
