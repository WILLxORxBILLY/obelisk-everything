import OnePort
import Fiber

/-! Two pairs act on each other. Each register is a target once, an
anchor twice. There are no constants in the transition. -/
namespace Obelisk.Reversibility.Balanced
open Obelisk.One Function
noncomputable section
variable {P R : Type} {H : Op P} {i o e : P}

abbrev State (P : Type) := P × P × P × P

def round (H : Op P) : State P → State P
  | (a,b,c,d) => (s H c d a,s H c d b,s H a b c,s H a b d)

def switch : State P → State P
  | (a,b,c,d) => (c,d,a,b)

def start (H : Op P) (i o e : P) : State P :=
  (i,s H o e i,o,s H i e o)

def repeatedPair (e d : P) : State P := (e,d,e,d)

theorem swapped (H : Op P) (v : State P) : round H (switch v) = switch (round H v) := rfl

variable (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include h io ie oe

theorem hit :
    let d := s H i o e
    let z := start H i o e
    let out := repeatedPair e d
    round H z = out ∧ round H (switch z) = out ∧ switch z ≠ z ∧
      Four.Active z out ∧ round H out = out := by
  let k := (axiom_iff H).mp h
  have room := of_triple io ie oe
  obtain ⟨ro,re,ri,_,left,right,_⟩ := h.fourth o e i oe io.symm ie.symm
  obtain ⟨qi,qe,qo,_,lo,back,_⟩ := h.fourth i e o ie io oe.symm
  obtain ⟨_,_,de,_⟩ := h.fourth i o e io ie oe
  obtain ⟨rq,rd,qd⟩ := Triple.distinct h io ie oe
  have snd : s H o (s H i e o) (s H o e i) = s H i o e := by
    rw [k.carry,k.anchor room _ _ qo.symm,back,lo,k.sym o i]
  have last : s H i (s H o e i) (s H i e o) = s H i o e := by
    rw [k.carry,k.anchor room _ _ ri.symm,right,left]
  have first : round H (start H i o e) = repeatedPair e (s H i o e) :=
    Prod.ext lo (Prod.ext snd (Prod.ext left last))
  refine ⟨first,by rw [swapped,first];rfl,fun eq => io (congrArg Prod.fst eq).symm,
    ⟨ri.symm,io,qi.symm,ro,rq,qo.symm,ie,rd,oe,qd⟩,?_⟩
  have a := k.anchor room e (s H i o e) de.symm
  have b := (k.fixed room e (s H i o e) de.symm _).mpr (.inr rfl)
  exact Prod.ext a (Prod.ext b (Prod.ext a b))

theorem not_injective : ¬Injective (round H) := by
  obtain ⟨one,two,ne,_⟩ := hit h io ie oe
  exact fun inj => ne (inj (two.trans one.symm))

/-- Fix the output labels i,o. The first coordinate of each preimage
can be any port other than i,o. -/
theorem infinite_fiber :
    {z : State P | round H z = repeatedPair i o ∧ Four.Active z (repeatedPair i o)}.Infinite := by
  have inf := h.infinite io ie oe
  let f := fun x => start H x (s H i o x) i
  have inj : Injective f := fun _ _ eq => congrArg Prod.fst eq
  have big := Set.infinite_univ.sdiff ((Set.finite_singleton o).insert i)
  apply (big.image (Set.injOn_of_injective inj)).mono
  rintro _ ⟨x,hx,rfl⟩
  have ix : i ≠ x := fun eq => hx.2 (.inl eq.symm)
  have ox : o ≠ x := fun eq => hx.2 (.inr eq.symm)
  obtain ⟨yi,_,yx,_,trade,_⟩ := h.fourth i o x io ix ox
  obtain ⟨out,_,_,active,_⟩ := hit h yx.symm ix.symm yi
  rw [trade] at out active
  exact ⟨out,active⟩

theorem no_finite_record (m : State P → R)
    (keep : Injective (fun z => (round H z,m z))) : (Set.range m).Infinite := by
  have big := infinite_fiber h io ie oe
  have inj : Set.InjOn m {z : State P |
      round H z = repeatedPair i o ∧ Four.Active z (repeatedPair i o)} :=
    fun _ hx _ hy eq => keep (Prod.ext (hx.1.trans hy.1.symm) eq)
  apply (big.image inj).mono
  rintro _ ⟨x,_,rfl⟩
  exact ⟨x,rfl⟩

end
end Obelisk.Reversibility.Balanced
#print axioms Obelisk.Reversibility.Balanced.hit
#print axioms Obelisk.Reversibility.Balanced.not_injective
#print axioms Obelisk.Reversibility.Balanced.infinite_fiber
#print axioms Obelisk.Reversibility.Balanced.no_finite_record
