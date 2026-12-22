import Shared
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
def respects (B : LinearMap.BilinForm F V) (f : V → F) :=
  ∀ x y, B x y = 1 → f (x+y) = f x + f y
def defect (f : V → F) (x y : V) := f (x+y) - (f x + f y)
def quiet (B : LinearMap.BilinForm F V) (x y : V) :=
  x ≠ 0 ∧ y ≠ 0 ∧ x ≠ y ∧ B x y = 0

theorem silentProbe (nd : B.Nondegenerate) {x y : V} (ny : y ≠ 0) (ne : x ≠ y) :
    ∃ p, B x p = 0 ∧ B y p = 1 := by
  obtain ⟨p,k⟩ := (available nd x y).mp ne
  rcases binary (B x p) with a|a
  · exact ⟨p,a,(binary _).resolve_left (fun b => k (a.trans b.symm))⟩
  have b := (binary (B y p)).resolve_right (fun b => k (a.trans b.symm))
  obtain ⟨r,c⟩ := (incidence nd y).mpr ny
  rcases binary (B x r) with d|d
  · exact ⟨r,d,c⟩
  exact ⟨p+r,by rw [map_add,a,d,double],by rw [map_add,b,c,zero_add]⟩

variable {f : V → F}
theorem defectStep (a : B.IsAlt) (law : respects B f) {x y z : V}
    (xy : B x y = 0) (xz : B x z = 0) (yz : B y z = 1) :
    defect f x y = defect f x z := by
  have h := law (x+y) (y+z) (by
    rw [map_add B,LinearMap.add_apply,map_add,xy,xz,zero_add,zero_add,map_add]
    have yy : B y y = 0 := a.self_eq_zero y
    rw [yy,yz,zero_add])
  rw [add_assoc x y,← add_assoc y y,double,zero_add,law _ _ yz] at h
  unfold defect
  rw [h]
  have d := double (f y)
  calc
    _ = f (x+y) - (f x + f y) + (f y + f y) := by rw [d,add_zero]
    _ = _ := by abel

theorem commonDefect (a : B.IsAlt) (nd : B.Nondegenerate) (law : respects B f)
    {x y z : V} (h : quiet B x y) (k : quiet B x z) :
    defect f x y = defect f x z := by
  obtain ⟨p,b,c⟩ := silentProbe nd h.2.1 h.2.2.1
  obtain ⟨r,d,e⟩ := silentProbe nd k.2.1 k.2.2.1
  have join (w : V) (u : B x w = 0) (v : B y w = 1) (t : B z w = 1) :
      defect f x y = defect f x z :=
    (defectStep a law h.2.2.2 u v).trans (defectStep a law k.2.2.2 u t).symm
  rcases binary (B z p) with m|m
  · rcases binary (B y r) with n|n
    · exact join (p+r) (by rw [map_add,b,d,zero_add]) (by rw [map_add,c,n,add_zero])
        (by rw [map_add,m,e,zero_add])
    · exact join r d n e
  · exact join p b c m

theorem defectTurn (law : respects B f) (q x y : V) :
    defect f (turn B q x) (turn B q y) = defect f x y := by
  have step (u : V) : f (turn B q u) = f u + B u q * f q := by
    rcases binary (B u q) with h|h
    · rw [miss h,h,zero_mul,add_zero]
    · rw [hit h,law _ _ h,h,one_mul]
  unfold defect
  rw [← Memory.linearTurn,step,step,step,map_add,LinearMap.add_apply,add_mul]
  abel

theorem quietTurn (a : B.IsAlt) {x y : V} (h : quiet B x y) (q : V) :
    quiet B (turn B q x) (turn B q y) := by
  have inj := (involutive a q).injective
  exact ⟨fun e => h.1 (inj (e.trans (Otherness.Return.zero B q).symm)),
    fun e => h.2.1 (inj (e.trans (Otherness.Return.zero B q).symm)),
    fun e => h.2.2.1 (inj e),(isometry a q x y).trans h.2.2.2⟩

theorem singleDefect (a : B.IsAlt) (nd : B.Nondegenerate) (law : respects B f)
    {x y u v : V} (h : quiet B x y) (k : quiet B u v) :
    defect f x y = defect f u v := by
  obtain ⟨p,q,e⟩ := Separation.transitive a nd h.1 k.1
  have m := quietTurn a (quietTurn a h p) q
  have r := (defectTurn law q (turn B p x) (turn B p y)).trans (defectTurn law p x y)
  rw [e] at m r
  exact r.symm.trans (commonDefect a nd law m k)
end Otherness.Actuality
