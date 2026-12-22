import Loop
import Sector
namespace Pairings
set_option autoImplicit false
variable {X : Type}
def pair (e : X ≃ X) (p : X × Bool) :=
  if p.2 then (e.symm p.1,false) else (e p.1,true)
theorem perfect (e : X ≃ X) :
    Function.Involutive (pair e) ∧ ∀ p, pair e p ≠ p := by
  constructor
  · rintro ⟨x,b⟩
    cases b <;> simp [pair]
  · rintro ⟨x,b⟩
    cases b <;> simp [pair]
noncomputable def gate (f : ℕ → Bool) := Equiv.ofBijective _ (Loop.gatePerm f)
noncomputable def step (f : ℕ → Bool) :=
  pair (Equiv.refl Device.X) ∘ pair (gate f)
theorem realized (f : ℕ → Bool) (x : Device.X) (n : ℕ) :
    (step f)^[n] (x,false)=((Loop.gate f)^[n] x,false) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply',ih,Function.iterate_succ_apply'];rfl
theorem birth (f : ℕ → Bool) :
    (∃ k : ℕ, (step f)^[Loop.elapsed f k] (Device.atQ 4 0,false)≠(Device.atQ 4 0,false)) ↔
      f 0=true := by
  simp only [realized,ne_eq,Prod.mk.injEq,and_true]
  exact Loop.initiation f
end Pairings

namespace Sector
open scoped InnerProductSpace
set_option autoImplicit false
variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
variable (U D : V →ₗᵢ[ℂ] V) (sep : ∀ x y, inner ℂ (U x) (D y)=0)
include sep in
theorem coupled (P : V →ₗ[ℂ] V) (z : V) (h : U z=z) :
    U (z-P z)+D (P z)=z ↔ P z=0 := by
  constructor
  · intro e
    rw [map_sub,h] at e
    have a : D (P z)=U (P z) := by
      apply add_left_cancel (a:=z-U (P z))
      rw [e,sub_add_cancel]
    have k := sep (P z) (P z)
    rw [a,U.inner_map_map] at k
    exact inner_self_eq_zero.mp k
  · intro e
    simp [e,h]
include sep in
theorem balanced (a b : ℂ) (z : V) (nz : z≠0)
    (S : V ≃ₗᵢ[ℂ] V) (s : S z=z)
    (swap : S (U z)=D z) (rev : S (D z)=U z)
    (fixed : branch U D a b z=z) : a=b := by
  have e := congrArg S fixed
  unfold branch at e fixed
  rw [map_add,map_smul,map_smul,swap,rev,s] at e
  replace e := e.trans fixed.symm
  have t := congrArg (fun v => inner ℂ (U z) v) e
  simp only [inner_add_right,inner_smul_right,sep,U.inner_map_map,mul_zero,zero_add,add_zero] at t
  exact mul_right_cancel₀ (mt inner_self_eq_zero.mp nz) t.symm
end Sector
#print axioms Pairings.perfect
#print axioms Pairings.realized
#print axioms Pairings.birth
#print axioms Sector.coupled
#print axioms Sector.balanced
