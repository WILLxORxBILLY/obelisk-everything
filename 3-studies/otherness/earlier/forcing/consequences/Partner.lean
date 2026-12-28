import Axiom

/-!
A pair of reciprocal exchanges produces an operation pairing the entire
carrier. The resulting incidence test uses no representation of the ports.
-/
namespace Obelisk.One
open Universal Function
noncomputable section
variable {P : Type} {H : Op P}

def J (H : Op P) (a b t : P) : P → P :=
  s H a b ∘ s H t (s H a b t)

namespace Axiom
variable (h : Axiom H) {a b t : P} (ab : a ≠ b) (at' : a ≠ t) (bt : b ≠ t)
include h

theorem commute (a b t : P) : Function.Commute (s H a b) (s H t (s H a b t)) := by
  intro z
  let k := (axiom_iff H).mp h
  rw [k.carry,k.twice,k.sym (s H a b t) t]

theorem square (a b t : P) : Involutive (J H a b t) := by
  intro z
  let k := (axiom_iff H).mp h
  simp only [J,comp_apply]
  rw [h.commute a b t z,k.twice,k.twice]

theorem transport (a b t x y z : P) :
    J H a b t (s H x y z) = s H (J H a b t x) (J H a b t y) (J H a b t z) := by
  let k := (axiom_iff H).mp h
  change s H a b (s H t (s H a b t) (s H x y z)) = _
  rw [k.carry t (s H a b t) x y z,k.carry a b]
  rfl

include ab at' bt

theorem original :
    J H a b t a = b ∧ J H a b t b = a ∧
    J H a b t t = s H a b t ∧ J H a b t (s H a b t) = t := by
  obtain ⟨_,_,dt,_,one,two,_⟩ := h.fourth _ _ _ ab at' bt
  let L := ((axiom_iff H).mp h).exchange (of_triple ab at' bt)
  have ha : s H a b a = a := (L.fixed a b ab _).mpr (.inl rfl)
  have hb : s H a b b = b := (L.fixed a b ab _).mpr (.inr rfl)
  have ht : s H t (s H a b t) t = t := (L.fixed _ _ dt.symm _).mpr (.inl rfl)
  have jt : J H a b t t = s H a b t := by simp only [J,comp_apply,ht]
  exact ⟨by simp only [J,comp_apply,one,hb],by simp only [J,comp_apply,two,ha],
    jt,by rw [← jt, h.square a b t t]⟩

theorem no_fixed (x : P) : J H a b t x ≠ x := by
  intro hit
  obtain ⟨ha,hb,_⟩ := h.original ab at' bt
  have ax : a ≠ x := by rintro rfl; exact ab (hit.symm.trans ha)
  have bx : b ≠ x := by rintro rfl; exact ab (hb.symm.trans hit)
  let k := (axiom_iff H).mp h
  let m := of_triple ab at' bt
  let L := k.exchange m
  have rev : s H t (s H a b t) x = s H a b x := by
    change s H a b (s H t (s H a b t) x) = x at hit
    exact (k.twice a b _).symm.trans (congrArg (s H a b) hit)
  have image : L.imageOf a b x (s H a b x) := .inr ⟨t,at'.symm,bt.symm,rev⟩
  have fb : s H a b b = b := (L.fixed _ _ ab _).mpr (.inr rfl)
  have bf : b ≠ s H a b x := by
    intro e
    exact bx ((k.twice a b x).symm.trans (by rw [← e]; exact fb)).symm
  have center : a ≠ s H b (s H a b x) a :=
    fun e => ((L.fixed b _ bf _).mp e.symm).elim ab (fun u =>
      ax (by have r := k.twice a b x; rw [← u,k.anchor m _ _ ab] at r; exact r))
  exact k.gap m a b x ab ax bx _ _ (.inl rfl) image
    (L.reciprocal bf center rfl)

theorem incident {x y : P} (xy : x ≠ y) :
    Function.Commute (J H a b t) (s H x y) ↔ J H a b t x = y := by
  let L := ((axiom_iff H).mp h).exchange (of_triple ab at' bt)
  constructor
  · intro e
    have r := e x
    rw [show s H x y x = x from (L.fixed _ _ xy x).mpr (.inl rfl)] at r
    exact ((L.fixed x y xy _).mp r.symm).resolve_left (h.no_fixed ab at' bt _)
  · intro eq z
    have rev : J H a b t y = x := by rw [← eq,h.square a b t x]
    rw [h.transport,eq,rev,((axiom_iff H).mp h).sym y x]

theorem distinguish {v : P} (av : a ≠ v) (bv : b ≠ v) :
    J H a b t = J H a b v ↔ v = t ∨ v = s H a b t := by
  let k := (axiom_iff H).mp h
  let L := k.exchange (of_triple ab at' bt)
  constructor
  · intro eq
    have r := congrFun eq v
    have f := h.fourth _ _ _ ab at' bt
    rw [(h.original ab av bv).2.2.1] at r
    have hit : s H t (s H a b t) v = v := by
      exact (show Involutive (s H a b) from k.twice a b).injective r
    exact (L.fixed _ _ f.2.2.1.symm _).mp hit
  · rintro (rfl | rfl)
    · rfl
    · funext z
      simp only [J,comp_apply,k.twice]
      rw [k.sym (s H a b t) t]

end Axiom
end
end Obelisk.One
#print axioms Obelisk.One.Axiom.no_fixed
#print axioms Obelisk.One.Axiom.incident
#print axioms Obelisk.One.Axiom.distinguish
