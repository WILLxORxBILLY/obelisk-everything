import PriorSharp
import Mathlib.Data.Set.Finite.Basic
import Mathlib.Logic.Equiv.Basic

namespace PortPairs
open Obelisk.One Classical
noncomputable section
variable {P : Type} {H : Op P} {a b c : P}

abbrev Model (P : Type) := {T : Op P // Axiom T}
abbrev Anchors (P : Type) := {p : P × P // p.1 ≠ p.2}
abbrev Rest (a b c : P) := {x : P // x ∉ ({a,b,c} : Set P)}

def matrix (M : Model P) (u v : Anchors P) :=
  B (pair M.val u.property) (pair M.val v.property)

theorem same_matrix (m : Room P) (M N : Model P) : matrix M = matrix N := by
  funext u v
  simp only [matrix,incidence M.property m _ v.property,incidence N.property m _ v.property,
    mark, fixed M.property m u.property, fixed N.property m u.property]

variable (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c)
def fourthValue (ab : a ≠ b) (ac : a ≠ c) (bc : b ≠ c) (M : Model P) : Rest a b c := by
  refine ⟨s M.val a b c,?_⟩
  have k := M.property.fourth a b c ab ac bc
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff,not_or]
  exact ⟨k.1,k.2.1,k.2.2.1⟩

include ab ac bc
theorem full_range (h : Axiom H) (r : Rest a b c) :
    ∃ M : Model P, matrix M = matrix ⟨H,h⟩ ∧ fourthValue ab ac bc M = r := by
  let d := s H a b c
  have k := h.fourth a b c ab ac bc
  have da : d ≠ a := k.1
  have db : d ≠ b := k.2.1
  have dc : d ≠ c := k.2.2.1
  have ar := r.property
  simp only [Set.mem_insert_iff,Set.mem_singleton_iff,not_or] at ar
  let e := Equiv.swap d r.val
  have ea : e a = a := Equiv.swap_apply_of_ne_of_ne da.symm (Ne.symm ar.1)
  have eb : e b = b := Equiv.swap_apply_of_ne_of_ne db.symm (Ne.symm ar.2.1)
  have ec : e c = c := Equiv.swap_apply_of_ne_of_ne dc.symm (Ne.symm ar.2.2)
  let M : Model P := ⟨transfer e H,(axiom_iff _).mpr (transfer_law e ((axiom_iff H).mp h))⟩
  refine ⟨M,same_matrix (of_triple ab ac bc) _ _,Subtype.ext ?_⟩
  apply e.injective
  change e (s (transfer e H) a b c) = e r.val
  rw [transfer_s,ea,eb,ec]
  exact (Equiv.swap_apply_right d r.val).symm

theorem many_answers (h : Axiom H) : Infinite (Rest a b c) := by
  have := h.infinite ab ac bc
  have fin : ({a,b,c} : Set P).Finite := by simp
  exact fin.infinite_compl.to_subtype

/-- The side alphabet must admit every possible fourth port. No restriction on encoders. -/
theorem minimum_tag (h : Axiom H) (R : Type) :
    (∃ tag : Model P → R,
       let read := fun M => (matrix M,tag M)
       ∃ dec : {y // ∃ M, read M = y} → Rest a b c,
         ∀ M, dec ⟨read M,M,rfl⟩ = fourthValue ab ac bc M) ↔
    Nonempty (Rest a b c ↪ R) := by
  constructor
  · rintro ⟨tag,ok⟩
    have faithful := (Obelisk.recovery_iff_constant_on_fibres
      (fun M => (matrix M,tag M)) (fourthValue ab ac bc)).mp ok
    choose sectionOf spec using full_range ab ac bc h
    refine ⟨⟨fun r => tag (sectionOf r),?_⟩⟩
    intro x y e
    have same := faithful (sectionOf x) (sectionOf y)
      (Prod.ext ((spec x).1.trans (spec y).1.symm) e)
    exact (spec x).2.symm.trans (same.trans (spec y).2)
  · rintro ⟨enc⟩
    refine ⟨fun M => enc (fourthValue ab ac bc M),?_⟩
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro M N eq
    exact enc.injective (congrArg Prod.snd eq)

theorem no_matrix_decoder (h : Axiom H) :
    ¬ ∃ decode : {r // ∃ M : Model P, matrix M = r} → Rest a b c,
      ∀ M, decode ⟨matrix M,M,rfl⟩ = fourthValue ab ac bc M := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro same
  have := many_answers ab ac bc h
  obtain ⟨x,y,ne⟩ := exists_pair_ne (Rest a b c)
  obtain ⟨M,m,mx⟩ := full_range ab ac bc h x
  obtain ⟨N,n,ny⟩ := full_range ab ac bc h y
  exact ne (mx.symm.trans ((same M N (m.trans n.symm)).trans ny))
end
end PortPairs
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms PortPairs.same_matrix
#print axioms PortPairs.full_range
#print axioms PortPairs.many_answers
#print axioms PortPairs.minimum_tag
#print axioms PortPairs.no_matrix_decoder
