import PriorSharp

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

/-- The reciprocal fourth exchange and its source have no equality of outputs. -/
theorem nowhere (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (t : P) :
    s H a b t ≠ s H c (s H a b c) t := by
  let d := s H a b c
  have k := h.fourth a b c ab ac bc
  have da : d ≠ a := k.1
  have db : d ≠ b := k.2.1
  have cd : c ≠ d := Ne.symm k.2.2.1
  have l := (axiom_iff H).mp h
  have m := of_triple ab ac bc
  let L := l.exchange m
  intro e
  have move : t ≠ s H a b t := by
    intro u
    have v := (l.fixed m c d cd t).mp (e.symm.trans u.symm)
    have w := (l.fixed m a b ab t).mp u.symm
    grind
  have avoid : t ≠ a ∧ t ≠ b := by
    constructor
    · exact fun r => move ((l.fixed m a b ab t).mpr (.inl r)).symm
    · exact fun r => move ((l.fixed m a b ab t).mpr (.inr r)).symm
  have hit : L.imageOf a b c d :=
    .inr ⟨t,avoid.1,avoid.2,L.reciprocal cd move e.symm⟩
  have never := l.gap m a b c ab ac bc b d (.inl rfl) hit
  have ub : s H b d a ≠ a := fun u => ((l.fixed m b d db.symm a).mp u).elim ab da.symm
  exact never (L.reciprocal db.symm ub.symm rfl)

/-- A moved agreement also occurs for distinct exchanges in *every* model. -/
theorem double_contact (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∃ f g : Act H, f ≠ g ∧ f.val a = b ∧ g.val a = b ∧
      f.val b = a ∧ g.val b = a ∧ B f g = false := by
  let d := s H a b c
  have k := h.fourth a b c ab ac bc
  have cd : c ≠ d := Ne.symm k.2.2.1
  have := h.infinite ab ac bc
  obtain ⟨t,ht⟩ := Infinite.exists_notMem_finset ({a,b,c,d} : Finset P)
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at ht
  have j := h.fourth a b t ab (Ne.symm ht.1) (Ne.symm ht.2.1)
  have m := of_triple ab ac bc
  have tu : t ≠ s H a b t := Ne.symm j.2.2.1
  refine ⟨pair H cd,pair H tu,?_,k.2.2.2.2.1,j.2.2.2.2.1,k.2.2.2.2.2.1,j.2.2.2.2.2.1,?_⟩
  · intro e
    have u := (fixed h m tu t).mpr (.inl rfl)
    rw [← e] at u
    exact ((fixed h m cd t).mp u).elim ht.2.2.1 ht.2.2.2
  · apply decide_eq_false
    rintro ⟨p,_,uniq⟩
    exact ab ((uniq a (k.2.2.2.2.1.trans j.2.2.2.2.1.symm)).trans
      (uniq b (k.2.2.2.2.2.1.trans j.2.2.2.2.2.1.symm)).symm)

theorem weak_contact (h : Axiom H) (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    ∃ f g : Act H, f ≠ g ∧ (∃ p, f.val p = g.val p) ∧ ¬ ∃ w, Bears f g w := by
  obtain ⟨f,g,n,fa,ga,_,_,neg⟩ := double_contact h ab ac bc
  refine ⟨f,g,n,⟨a,fa.trans ga.symm⟩,?_⟩
  rintro ⟨w,e⟩
  exact Bool.false_ne_true (neg.symm.trans (necessary h (of_triple ab ac bc) f g w e))

end
end PortPairs
-- AUDIT
#print axioms PortPairs.nowhere
#print axioms PortPairs.double_contact
#print axioms PortPairs.weak_contact
