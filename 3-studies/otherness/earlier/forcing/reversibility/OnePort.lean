import Four
import Lift

/-! The four outputs are two independently reversible two-register
updates, each using a controller overwritten by the other update.
One extra port gives a permutation which implements both together. -/
namespace Obelisk.Reversibility.Four
open Obelisk.One Function
noncomputable section
variable {P R : Type} {H : Op P} {i o e : P}

def block (H : Op P) (c : P) (z : P × P) :=
  (s H z.2 c z.1,s H z.1 c z.2)

def inverseBlock (H : Op P) (c : P) (z : P × P) :=
  let t := Triple.together H (z.1,z.2,s H z.1 z.2 c)
  (t.1,t.2.1)

theorem block_bijective (h : Axiom H) (room : Room P) (c : P) : Bijective (block H c) := by
  apply bijective_iff_has_inverse.mpr
  refine ⟨inverseBlock H c,?_,?_⟩
  · rintro ⟨a,b⟩
    have eq := recover_three h room a b c
    exact congrArg (fun p => (p.1,p.2.1)) eq
  · rintro ⟨x,y⟩
    let w := s H x y c
    have eq := Triple.undo h room (x,y,w)
    have last : s H x y w = c := ((axiom_iff H).mp h).twice x y c
    change Triple.together H (s H y w x,s H x w y,s H x y w) = (x,y,w) at eq
    rw [last] at eq
    exact congrArg (fun p => (p.1,p.2.1)) eq

def remember (H : Op P) (i o e : P) (z : State P × P) : State P × P :=
  (z.1, write H i o e z.1.2.2.1 z.2)

def backBlock (H : Op P) : State P × P → State P × P
  | ((a,b,c,d),r) => ((a,b,s H a d c,s H a c d),r)

def frontBlock (H : Op P) : State P × P → State P × P
  | ((a,b,c,d),r) => ((s H b r a,s H a r b,c,d),r)

def machine (H : Op P) (i o e : P) :=
  frontBlock H ∘ backBlock H ∘ remember H i o e

variable (h : Axiom H)
include h

theorem blocks (room : Room P) : Bijective (frontBlock H) ∧ Bijective (backBlock H) := by
  have perm := block_bijective h room
  constructor
  · constructor
    · rintro ⟨⟨a,b,c,d⟩,r⟩ ⟨⟨x,y,z,w⟩,s'⟩ eq
      simp only [frontBlock,Prod.mk.injEq] at eq
      obtain ⟨⟨one,two,rfl,rfl⟩,rfl⟩ := eq
      have both : (a,b) = (x,y) := (perm _).injective (Prod.ext one two)
      cases both
      rfl
    · rintro ⟨⟨x,y,c,d⟩,r⟩
      obtain ⟨⟨a,b⟩,eq⟩ := (perm r).surjective (x,y)
      refine ⟨((a,b,c,d),r),?_⟩
      exact congrArg (fun p : P × P => ((p.1,p.2,c,d),r)) eq
  · constructor
    · rintro ⟨⟨a,b,c,d⟩,r⟩ ⟨⟨x,y,z,w⟩,s'⟩ eq
      simp only [backBlock,Prod.mk.injEq] at eq
      obtain ⟨⟨rfl,rfl,one,two⟩,rfl⟩ := eq
      have k := (axiom_iff H).mp h
      rw [k.sym a d,k.sym a w] at one
      rw [k.sym a c,k.sym a z] at two
      have both : (c,d) = (z,w) := (perm a).injective (Prod.ext one two)
      cases both
      rfl
    · rintro ⟨⟨a,b,x,y⟩,r⟩
      obtain ⟨⟨c,d⟩,eq⟩ := (perm a).surjective (x,y)
      refine ⟨((a,b,c,d),r),?_⟩
      have k := (axiom_iff H).mp h
      simp only [backBlock,k.sym a d,k.sym a c]
      exact Prod.ext (Prod.ext rfl (Prod.ext rfl eq)) rfl

variable (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e)
include io ie oe

theorem globally_reversible :
    Bijective (machine H i o e) ∧ ∀ z, machine H i o e (z,o) = (round H z,z.2.2.1) := by
  obtain ⟨f,b⟩ := blocks h (of_triple io ie oe)
  have inv : Involutive (remember H i o e) :=
    fun _ => Prod.ext rfl (write_twice h io ie oe _ _)
  refine ⟨f.comp (b.comp inv.bijective),?_⟩
  rintro ⟨a,b',c,d⟩
  simp [machine,remember,backBlock,frontBlock,round,blank h io ie oe]

/-- No residual state with only finitely many possible values works. -/
theorem no_finite_record (m : State P → R)
    (keep : Injective (fun z => (round H z,m z))) : (Set.range m).Infinite := by
  have big := infinite_fiber h io ie oe
  have inj : Set.InjOn m {z : State P | round H z = (i,o,o,i) ∧ Active z (i,o,o,i)} :=
    fun _ hx _ hy eq => keep (Prod.ext (hx.1.trans hy.1.symm) eq)
  apply (big.image inj).mono
  rintro _ ⟨x,_,rfl⟩
  exact ⟨x,rfl⟩

end
end Obelisk.Reversibility.Four
#print axioms Obelisk.Reversibility.Four.block_bijective
#print axioms Obelisk.Reversibility.Four.globally_reversible
#print axioms Obelisk.Reversibility.Four.no_finite_record
