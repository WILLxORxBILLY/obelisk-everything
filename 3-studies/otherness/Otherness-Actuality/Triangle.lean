import Enact
set_option autoImplicit false
noncomputable section
namespace Otherness.Actuality
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- Residual after allowing a freely chosen scalar label on each endpoint. -/
def residual (B : LinearMap.BilinForm F V) (f : V → F) (x y : V) :=
  B x y + f x + f y

theorem loop (B : LinearMap.BilinForm F V) (f : V → F) (x y z : V) :
    residual B f x y + residual B f y z + residual B f z x =
    B x y + B y z + B z x := by
  unfold residual
  calc
    _ = B x y + B y z + B z x + (f x+f x) + (f y+f y) + (f z+f z) := by abel
    _ = _ := by rw [double,double,double,add_zero,add_zero,add_zero]

theorem triangle (a : B.IsAlt) {x y : V} (h : B x y = 1) (f : V → F) :
    residual B f x y + residual B f y (x+y) + residual B f (x+y) x = 1 := by
  have k := (Otherness.Return.symm a y x).trans h
  rw [loop,map_add,map_add,LinearMap.add_apply,h,k,a.self_eq_zero,a.self_eq_zero]
  decide

theorem noUnary (a : B.IsAlt) {x y : V} (h : B x y = 1) (f : V → F) :
    ¬ ∀ u v, B u v = 1 → B u v = f u + f v := by
  intro eq
  have cancel (u v : V) (e : B u v = 1) : residual B f u v = 0 := by
    rw [residual,add_assoc,eq u v e,double]
  have k := (Otherness.Return.symm a y x).trans h
  have t := triangle a h f
  rw [cancel x y h,cancel y _ (by rw [map_add,k,a.self_eq_zero,add_zero]),
    cancel (x+y) x (by rw [map_add,LinearMap.add_apply,k,a.self_eq_zero,zero_add]),
    zero_add,zero_add] at t
  contradiction

/-- Extra bridge. A positive comparison that was never realized must be
explainable by a single bit per endpoint, consistent across the whole table. -/
def passive (B : LinearMap.BilinForm F V) (E : V → V → Prop) :=
  ∃ f : V → F, ∀ x y, B x y = 1 → ¬ E x y → B x y = f x + f y

theorem clockFree (a : B.IsAlt) {x y : V} (h : B x y = 1)
    {E : V → V → Prop} (bridge : passive B E) :
    E x y ∨ E y (x+y) ∨ E (x+y) x := by
  obtain ⟨f,g⟩ := bridge
  by_contra! none
  have clear (u v : V) (e : B u v = 1) (n : ¬ E u v) :
      residual B f u v = 0 := by
    rw [residual,add_assoc,g u v e n,double]
  have k := (Otherness.Return.symm a y x).trans h
  have t := triangle a h f
  rw [clear x y h none.1,clear y _ (by rw [map_add,k,a.self_eq_zero,add_zero]) none.2.1,
    clear (x+y) x (by rw [map_add,LinearMap.add_apply,k,a.self_eq_zero,zero_add]) none.2.2,
    zero_add,zero_add] at t
  contradiction

theorem conditional (a : B.IsAlt) (nd : B.Nondegenerate) {x y : V} (h : B x y = 1)
    {E : V → V → Prop} (law : allowed B E) (bridge : passive B E) :
    ∀ u v, E u v ↔ B u v = 1 := by
  apply dichotomy a nd law
  rcases clockFree a h bridge with e|e|e <;> exact ⟨_,_,e⟩
end Otherness.Actuality
