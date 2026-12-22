import SpReduction
set_option autoImplicit false
noncomputable section
namespace Px
open Otherness.Return Twisted Module
variable {V E : Type} [AddCommGroup V] [Module F V] [AddCommGroup E] [Module F E]
variable (D : Model V E)

/-- In projective Pauli coordinates u stores the correction after the gate. -/
def sq (x : V) (u : E) :=
  (1+D.Ω u (D.sec x)) • D.sec x + (1+D.Ω u D.r) • D.r

def cm (x y : V) (u v : E) :=
  D.Ω u (D.sec y) • D.sec y + D.Ω v (D.sec x) • D.sec x +
    (D.Ω u D.r + D.Ω v D.r) • D.r

theorem lin (x : V) (u : E) :
    D.L x u = u + D.Ω u (D.sec x) • D.sec x + D.Ω u D.r • D.r := by
  unfold Model.L Model.raw Model.Z
  rw [mul_apply_eq_comp,T_apply,T_apply,map_add,LinearMap.add_apply,map_smul,
    LinearMap.smul_apply,symm D.altE D.r (D.sec x),D.sec_r,smul_zero,add_zero,add_right_comm]

theorem squareDefect (x : V) (u : E) :
    u + D.L x u + (D.sec x + D.r) = sq D x u := by
  rw [lin,← add_assoc u,← add_assoc u,double,zero_add]
  unfold sq
  rw [add_smul,add_smul,one_smul,one_smul]
  ac_rfl

theorem commDefect (x y : V) (u v : E) :
    u + D.L x v + (v + D.L y u) = cm D x y u v := by
  rw [lin,lin]
  unfold cm
  rw [add_smul]
  have h : u + (v + D.Ω v (D.sec x) • D.sec x + D.Ω v D.r • D.r) +
      (v + (u + D.Ω u (D.sec y) • D.sec y + D.Ω u D.r • D.r)) =
      (u+u)+(v+v)+(D.Ω u (D.sec y) • D.sec y + D.Ω v (D.sec x) • D.sec x +
      (D.Ω u D.r • D.r + D.Ω v D.r • D.r)) := by ac_rfl
  rw [h,double,double,zero_add,zero_add]

def central (z : E) := z = 0 ∨ z = D.r

theorem zeroRead (z : E) (h : central D z) (w : V) : D.Ω z (D.sec w) = 0 := by
  rcases h with rfl|rfl
  · simp
  exact (symm D.altE _ _).trans (D.sec_r w)

theorem sqRead (x : V) (nx : x ≠ 0) (u : E)
    (k : central D (sq D x u)) : D.Ω u (D.sec x) = 1 := by
  obtain ⟨w,p⟩ := D.partner x nx
  have a := zeroRead D _ k w
  rw [sq,map_add,LinearMap.add_apply,map_smul,map_smul,LinearMap.smul_apply,
    LinearMap.smul_apply,D.sec_pair,p,symm D.altE D.r,D.sec_r,smul_zero,add_zero,
    smul_eq_mul,mul_one] at a
  exact (sum_zero.mp a).symm

theorem cmRead (x y : V) (ny : y ≠ 0) (n : x+y ≠ 0) (u v : E)
    (k : central D (cm D x y u v)) : D.Ω u (D.sec y) = 0 := by
  have a (w : V) := zeroRead D _ k w
  simp only [cm,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,D.sec_pair,
    symm D.altE D.r (D.sec _),D.sec_r,mul_zero,add_zero,smul_eq_mul] at a
  rcases binary (D.Ω u (D.sec y)) with p|p
  · exact p
  exfalso
  rcases binary (D.Ω v (D.sec x)) with q|q
  · apply ny
    exact D.nd y (fun w => by simpa only [p,q,one_mul,zero_mul,add_zero] using a w)
  apply n
  apply D.nd
  intro w
  rw [map_add,LinearMap.add_apply,add_comm]
  simpa only [p,q,one_mul] using a w

theorem flatSum (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) (yz : D.B y z = 0) :
    D.sec (x+y+z) = D.sec x + D.sec y + D.sec z := by
  rw [D.sec_add,D.sec_add,map_add,LinearMap.add_apply,xy,xz,yz,zero_add,add_zero,one_smul]
  rw [add_right_comm _ D.r,add_assoc _ D.r,double,add_zero]

/-- Even quotienting by the binary central line cannot remove this obstruction. -/
theorem star (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) (yz : D.B y z = 0)
    (nx : x ≠ 0) (ny : y ≠ 0) (nz : z ≠ 0)
    (nxy : x+y ≠ 0) (nxz : x+z ≠ 0) (nyz : y+z ≠ 0) (nxyz : x+y+z ≠ 0)
    (u v w t : E) :
    ¬ (central D (sq D x u) ∧ central D (cm D x y u v) ∧
      central D (cm D x z u w) ∧ central D (cm D x (x+y+z) u t)) := by
  rintro ⟨a,b,c,d⟩
  have p : x+(x+y+z) ≠ 0 := by rwa [← add_assoc,← add_assoc,double,zero_add]
  have bad := cmRead D x _ nxyz p u t d
  rw [flatSum D x y z xy xz yz,map_add,map_add,sqRead D _ nx _ a,
    cmRead D _ _ ny nxy _ _ b,cmRead D _ _ nz nxz _ _ c,add_zero,add_zero] at bad
  exact one_ne_zero bad

theorem allSilent (x y z : V) (xy : D.B x y = 0) (xz : D.B x z = 0) :
    D.B x (x+y+z) = 0 := by rw [map_add,map_add,D.alt.self_eq_zero,xy,xz,zero_add,zero_add]

def localOK (d : V → E) (K : Submodule F E) : Prop :=
  (∀ x : V, x ≠ 0 → sq D x (d x) ∈ K) ∧
  ∀ x y : V, x ≠ 0 → y ≠ 0 → x+y ≠ 0 → D.B x y = 0 → cm D x y (d x) (d y) ∈ K

theorem sqInside (x : V) (u : E) : D.Ω (sq D x u) D.r = 0 := by
  simp [sq,LinearMap.add_apply,LinearMap.smul_apply,D.sec_r,D.altE.self_eq_zero]

theorem cmInside (x y : V) (u v : E) : D.Ω (cm D x y u v) D.r = 0 := by
  simp [cm,LinearMap.add_apply,LinearMap.smul_apply,D.sec_r,D.altE.self_eq_zero]

variable [FiniteDimensional F V]
theorem escapeLine (dim : 6 ≤ finrank F V) (d : V → E) (K : Submodule F E)
    (h : localOK D d K) :
    ∃ w ∈ K, D.Ω w D.r = 0 ∧ w ≠ 0 ∧ w ≠ D.r := by
  obtain ⟨x,y,z,xy,xz,yz,nx,ny,nxy,nz,nxz,nyz,nt⟩ := SP.triple D.B D.alt dim
  by_contra bad
  have small (w : E) (k : w ∈ K) (s : D.Ω w D.r = 0) : central D w := by
    by_cases a : w = 0
    · exact .inl a
    exact .inr (Classical.byContradiction (fun b => bad ⟨w,k,s,a,b⟩))
  have ne : x+(x+y+z) ≠ 0 := by rwa [← add_assoc,← add_assoc,double,zero_add]
  exact star D x y z xy xz yz nx ny nz nxy nxz nyz nt _ _ _ _
    ⟨small _ (h.1 x nx) (sqInside D _ _),small _ (h.2 x y nx ny nxy xy) (cmInside D _ _ _ _),
    small _ (h.2 x z nx nz nxz xz) (cmInside D _ _ _ _),
    small _ (h.2 x _ nx nt ne (allSilent D x y z xy xz)) (cmInside D _ _ _ _)⟩
end Px
