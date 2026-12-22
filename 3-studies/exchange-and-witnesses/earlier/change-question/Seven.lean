import Cycle
import Reconstruction

/-! A second protocol using seven different settings, each with at
most three questions. All observations use adjacent differences. -/
namespace ChangeQuestion.Seven
open Reconstruction Reconstruction.Ask Relative
open ObeliskV6.Cocycles.Z2xZ2 ObeliskV6.Bridges.RefinementTable
set_option autoImplicit false
variable {P : Type} (a : Ask → P → Bool) (F : Ask → P → P)

theorem seven_settings (small : Echo.AtMostFour P)
    (again : ∀ q, repeatable a F q)
    (full : Function.Surjective (record a F X Z Y))
    (xzx : fixed a F X Z true) (zyz : fixed a F Z Y true) (yxy : fixed a F Y X true) :
    ∃ label : P → G, Bijective label ∧
      (∃ k : Bool, ∀ q p, a q p = xor (chiB (charge q) (label p)) k) ∧
      (∀ q p, label (F q p) = add (label p) (charge q)) ∧
      ∀ q p, F q (F q p) = p := by
  obtain ⟨zxz,yzy,xyx⟩ := Cycle.reverse_fixed small
    (again X) (again Z) (again Y) full xzx zyz yxy
  let s : Pulse.System P :=
    ⟨a X,a Z,a Y,F X,F Z,F Y,true,true,true,true,true,true⟩
  have tests : Tests s := by
    refine ⟨?_,full,zxz,yxy,xzx,yzy,xyx,zyz⟩
    intro q
    cases q <;> exact again _
  obtain ⟨bij,_,⟨k,bit⟩,move,back⟩ := reconstruction s small tests ⟨rfl,rfl,rfl⟩ ⟨rfl,rfl,rfl⟩
  refine ⟨label s,bij,⟨k,?_⟩,?_,?_⟩
  · intro q p
    have h := bit q p
    cases q <;> exact h
  · intro q p
    have h := move q p
    cases q <;> exact h
  · intro q p
    have h := back q p
    cases q <;> exact h

end ChangeQuestion.Seven
#print axioms ChangeQuestion.Seven.seven_settings
