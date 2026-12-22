import Network
import Concrete
import Mathlib.Data.Finset.Max
import Mathlib.Tactic.Linarith

namespace LastDifference
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P} {p : P}

-- The precise remaining issue when reciprocity is dropped.
def Enclosed (H : Op P) (p : P) (s0 : Set P) :=
  s0.Nonempty ∧ p ∉ s0 ∧ ∀ b ∈ s0, ∃ a ∈ s0, ∃ c ∈ s0, s H a c b = p

theorem finiteCriterion (h : Axiom H) (m : Room P) (p : P) :
    (∃ (I : Type) (_ : Finite I) (L R : I → I) (x : I → P),
      (∀ i, run H L R x i = p) ∧ ∃ j, p ≠ x j) ↔
    ∃ S : Set P, S.Finite ∧ Enclosed H p S := by
  constructor
  · rintro ⟨I,fin,L,R,x,out,j,n⟩
    let S := {y | y ∈ Set.range x ∧ p ≠ y}
    have sub : S ⊆ Set.range x := fun _ g => g.1
    refine ⟨S,(Set.finite_range x).subset sub,⟨x j,⟨j,rfl⟩,n⟩,fun g => g.2 rfl,?_⟩
    rintro _ ⟨⟨i,rfl⟩,ne⟩
    obtain ⟨l,r,_⟩ := localStep h m ne (out i)
    exact ⟨_,⟨⟨L i,rfl⟩,l⟩,_,⟨⟨R i,rfl⟩,r⟩,out i⟩
  · rintro ⟨S,fin,⟨b,bS⟩,outside,all⟩
    have pick (i : S) : ∃ a c : S, s H a.val c.val i.val = p := by
      obtain ⟨a,as',c,cs,k⟩ := all i.val i.property
      exact ⟨⟨_,as'⟩,⟨_,cs⟩,k⟩
    choose L R out using pick
    exact ⟨S,fin,L,R,Subtype.val,out,⟨b,bS⟩,fun e => outside (e.symm ▸ bS)⟩

open PortPairs.Line in
theorem rationalExtreme (p : Pt) (S : Set Pt) (fin : S.Finite) : ¬ Enclosed table p S := by
  classical
  rintro ⟨⟨u,us⟩,np,all⟩
  have pu : p ≠ u := fun e => np (e.symm ▸ us)
  obtain ⟨f,pres,fp,_⟩ := frame pu
  let value (v : Pt) := (f v).getD 0
  have coord (v : Pt) (vs : v ∈ S) : f v = some (value v) := by
    cases e : f v with
    | none => exact (np (f.injective (e.trans fp.symm) ▸ vs)).elim
    | some t => simp [value,e]
  have nonempty : fin.toFinset.Nonempty := ⟨u,fin.mem_toFinset.mpr us⟩
  obtain ⟨b,bs',max⟩ := Finset.exists_max_image fin.toFinset value nonempty
  have bs := fin.mem_toFinset.mp bs'
  obtain ⟨a,as',c,cs,out⟩ := all b bs
  have pb : p ≠ b := fun e => np (e.symm ▸ bs)
  have m := of_triple (show (none : Pt) ≠ some 0 by decide) (show (none : Pt) ≠ some 1 by decide)
    (show (some 0 : Pt) ≠ some 1 by decide)
  obtain ⟨_,_,ab,_,ac,_⟩ := localStep rational_model m pb out
  have harm := (pres _ _ _ _).mpr ((spec ac _ _).mp out)
  rw [coord a as',coord b bs,coord c cs,fp] at harm
  simp only [Harm,d] at harm
  have ale := max a (fin.mem_toFinset.mpr as')
  have cle := max c (fin.mem_toFinset.mpr cs)
  have e : value a = value b := by linarith
  exact ab (f.injective (by rw [coord a as',coord b bs,e]))

open PortPairs.Line in
theorem directedRational {I : Type} [Finite I] (L R : I → I) (x : I → Pt) (p : Pt)
    (out : ∀ i, run table L R x i = p) (i : I) : x i = p := by
  by_contra ne
  have m := of_triple (show (none : Pt) ≠ some 0 by decide) (show (none : Pt) ≠ some 1 by decide)
    (show (some 0 : Pt) ≠ some 1 by decide)
  obtain ⟨S,fin,k⟩ := (finiteCriterion rational_model m p).mp
    ⟨I,inferInstance,L,R,x,out,i,Ne.symm ne⟩
  exact rationalExtreme p S fin k

#print axioms finiteCriterion
#print axioms rationalExtreme
#print axioms directedRational
end
end LastDifference
