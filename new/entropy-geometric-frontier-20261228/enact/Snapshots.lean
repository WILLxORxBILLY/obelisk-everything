import Mathlib.GroupTheory.Perm.Basic

/-! Two queries of the relative actuator transformation reveal both
targets of any positive crossing, even under hidden branching. -/
set_option autoImplicit false
namespace Snapshots
open Equiv
variable {V : Type*} [AddCommGroup V]

def turn (B : V → V → Bool) (a x : V) := if B a x then x+a else x

theorem recover (B : V → V → Bool) (two : ∀ x : V, x+x=0)
    (bil : ∀ x y z, B x (y+z) = xor (B x y) (B x z))
    (alt : ∀ x, B x x=false) (x y g : V)
    (xg : B x g=true) (yg : B y g=true) (xy : B x y=true)
    (d : V → V) (e : ∀ z, d z=turn B x (turn B y z)) :
    d g - g=y ∧ d (d g) - g=x := by
  have u : d g=g+y := by rw [e]; simp [turn,yg,bil,xg,xy]
  have v : d (g+y)=g+x := by
    rw [e]
    have r : turn B y (g+y)=g := by simp [turn,bil,yg,alt,add_assoc,two]
    rw [r]
    simp [turn,xg]
  rw [u,v]
  simp

omit [AddCommGroup V] in
theorem relative (C D a b : Perm V) (inv : b*b=1) (prod : C*a=D*b) :
    C.symm*D=a*b := by
  have h : C*a*b=D := by rw [prod,mul_assoc,inv,mul_one]
  change C⁻¹ * D = _
  rw [← h,← mul_assoc,← mul_assoc]
  simp

omit [AddCommGroup V] in
theorem recovered_step (C D a b : Perm V) (g : V)
    (inv : b*b=1) (prod : C*a=D*b) :
    C.symm (D g)=a (b g) := by
  exact congrArg (fun p : Perm V => p g) (relative C D a b inv prod)

#print axioms recover
#print axioms relative
#print axioms recovered_step
end Snapshots
