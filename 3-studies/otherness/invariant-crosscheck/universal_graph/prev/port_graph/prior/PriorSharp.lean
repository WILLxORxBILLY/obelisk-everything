import BasePort

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

section
variable (h : Axiom H) (room : Room P)
include h room

/-- Fresh test port, derived from the port axiom, even for an unknown third action. -/
theorem away (f g w : Act H) (p : P) :
    ∃ q, p ≠ q ∧ mark f q = false ∧ mark g q = false ∧ mark w q = false := by
  obtain ⟨i,j,ij,u⟩ := f.property
  obtain ⟨k,l,kl,v⟩ := g.property
  obtain ⟨m,n,mn,r⟩ := w.property
  obtain ⟨t,it,jt⟩ := room i j ij
  have := h.infinite ij it jt
  obtain ⟨q,hq⟩ := Infinite.exists_notMem_finset ({p,i,j,k,l,m,n} : Finset P)
  simp only [Finset.mem_insert,Finset.mem_singleton,not_or] at hq
  have law := (axiom_iff H).mp h
  simp only [mark,decide_eq_false_iff_not,u,v,r,law.fixed room i j ij,law.fixed room k l kl,
    law.fixed room m n mn]
  exact ⟨q,Ne.symm hq.1,by grind⟩

theorem faithful (f g : Act H) (e : B f = B g) : f = g := by
  have eq (p : P) : mark f p = mark g p := by
    obtain ⟨q,pq,fq,gq,_⟩ := away h room f g g p
    have k := congrFun e (pair H pq)
    simpa only [incidence h room _ pq,fq,gq,Bool.xor_false] using k
  obtain ⟨i,j,ij,u⟩ := g.property
  have ge : g = pair H ij := Subtype.ext u
  rw [ge] at eq ⊢
  apply (fixes_both h room f ij).mp
  have base := (fixes_both h room (pair H ij) ij).mpr rfl
  constructor
  · exact of_decide_eq_true ((eq i).trans (decide_eq_true base.1))
  · exact of_decide_eq_true ((eq j).trans (decide_eq_true base.2))

theorem pointwise (f g w : Act H) (e : Bears f g w) (p : P) :
    mark w p = (mark f p ^^ mark g p) := by
  obtain ⟨q,pq,fq,gq,wq⟩ := away h room f g w p
  simpa only [incidence h room _ pq,fq,gq,wq,Bool.xor_false] using e (pair H pq)

/-- A represented disagreement forces exactly one agreement. -/
theorem necessary (f g w : Act H) (e : Bears f g w) : B f g = true := by
  have k := pointwise h room f g w e
  have has (u : Act H) : ∃ p, mark u p = true := by
    obtain ⟨i,j,ij,uij⟩ := u.property
    exact ⟨i,decide_eq_true (by rw [uij]; exact ((axiom_iff H).mp h).anchor room i j ij)⟩
  obtain ⟨p,wp⟩ := has w
  rw [shared h room]
  constructor
  · by_contra missing
    have retain (x) (fx : f.val x = x) : w.val x = x := by
      have gx : g.val x ≠ x := fun gx => missing ⟨x,fx,gx⟩
      have z := k x
      simp [mark,fx,gx] at z
      exact z
    obtain ⟨i,j,ij,u⟩ := f.property
    have fi : f = pair H ij := Subtype.ext u
    have base := (fixes_both h room f ij).mpr fi
    have wf := ((fixes_both h room w ij).mp ⟨retain i base.1,retain j base.2⟩).trans fi.symm
    obtain ⟨t,gt⟩ := has g
    have z := k t
    rw [wf,gt] at z
    cases a : mark f t <;> rw [a] at z <;> contradiction
  · rintro rfl
    have z := k p
    rw [wp] at z
    cases a : mark f p <;> rw [a] at z <;> contradiction

theorem exact_bearer (f g : Act H) :
    B f g = true ↔ ∃! w, Bears f g w := by
  constructor
  · intro k
    obtain ⟨w,e⟩ := closed h room f g k
    exact ⟨w,e,fun z ez => faithful h room z w (funext fun t => (ez t).trans (e t).symm)⟩
  · rintro ⟨w,e,_⟩
    exact necessary h room f g w e

/-- Every matching coalition, with arbitrary cardinality allowed, is exactly the singleton. -/
theorem singleton (f g w : Act H) (k : B f g = true) (e : Bears f g w)
    (S : Act H → Prop) (m : Collective.agrees B f g S) (ne : ∃ z, S z) :
    S = fun z => z = w := by
  have member (z) (hz : S z) : z = w := by
    have cover : Collective.above B f g z := fun t t0 t1 => (m.2 t t0).mpr t1 z hz
    have seen : B f z = true := (sym f z).trans (cover f (diag f) ((sym g f).trans k))
    apply faithful h room
    funext t
    rw [e t]
    cases ft : B f t with
    | false =>
      rw [Bool.false_xor]
      exact (Collective.equalSilent B sym diag (closed h room) k seen cover t ft).symm
    | true =>
      have bad := Collective.opposite B sym diag (closed h room) k cover (m.1 z hz) t ft
      revert bad
      cases B z t <;> cases B g t <;> decide
  obtain ⟨z,hz⟩ := ne
  funext t
  exact propext ⟨member t,fun eq => ((member z hz).trans eq.symm) ▸ hz⟩

/- The entire claim, with just the port sentence and an actual triple. -/
omit room in
theorem three_ports (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) :
    B (pair H ab) (pair H ac) = true ∧
    Collective.Test (B (H := H)) ∧
    (∀ f g : Act H, B f g = true ↔ ∃! w, Bears f g w) ∧
    (∀ S, Collective.agrees B (pair H ab) (pair H ac) S → (∃ z, S z) →
       S = fun z => z = pair H bc) := by
  have m := of_triple ab ac bc
  have k := corner h m ab ac bc
  exact ⟨k,restoration h m,exact_bearer h m,singleton h m _ _ _ k (triangle h m ab ac bc)⟩

end
end
end PortPairs
-- AUDIT
#print axioms PortPairs.away
#print axioms PortPairs.faithful
#print axioms PortPairs.pointwise
#print axioms PortPairs.necessary
#print axioms PortPairs.exact_bearer
#print axioms PortPairs.singleton
#print axioms PortPairs.three_ports
