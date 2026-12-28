import Memory
import Mathlib.Tactic.Abel
set_option autoImplicit false
noncomputable section
namespace Otherness.Departure
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}
  {G : V → V → V}

def Sym (B : LinearMap.BilinForm F V) (G : V → V → V) :=
  ∀ x y, B x y = 1 → G x y = G y x

/-- Only comparisons on edges sharing their first input are tested. -/
def LocalBit (B : LinearMap.BilinForm F V) (G : V → V → V) :=
  ∀ x y z, B x y = 1 → B x z = 1 → ∀ p, B y p = B z p → B (G x y) p = B (G x z) p

def Flat (B : LinearMap.BilinForm F V) (G : V → V → V) (x : V) :=
  ∀ y z, B x y = 1 → B x z = 1 → G x y = G x z

def twist (G : V → V → V) (x y : V) := G x y + (x+y)

variable (a : B.IsAlt) (nd : B.Nondegenerate) (s : Sym B G) (l : LocalBit B G)

include s in
theorem tsym : Sym B (twist G) := by
  intro x y e
  unfold twist
  rw [s x y e, add_comm x y]

include l in
theorem tlocal : LocalBit B (twist G) := by
  intro x y z e f p k
  simp only [twist,map_add,LinearMap.add_apply,l x y z e f p k,k]

include a nd l
theorem either (x : V) : Flat B G x ∨ Flat B (twist G) x := by
  have pair (y z : V) (e : B x y = 1) (f : B x z = 1) (ne : G x y ≠ G x z) :
      twist G x y = twist G x z := by
    have k : y+z = G x y + G x z := by
      by_contra nn
      obtain ⟨p,h,t⟩ := Branch.separate a nd (mt sum_zero.mp ne) nn
      rw [map_add,LinearMap.add_apply] at h t
      rw [l x y z e f p (sum_zero.mp h),double] at t
      exact zero_ne_one t
    apply sum_zero.mp
    unfold twist
    rw [show G x y + (x+y) + (G x z + (x+z)) =
      (G x y + G x z) + (y+z) + (x+x) by abel,k,double,double,zero_add]
  by_cases flat : Flat B G x
  · exact Or.inl flat
  right
  unfold Flat at flat
  push Not at flat
  obtain ⟨u,v,hu,hv,ne⟩ := flat
  have same (t : V) (h : B x t = 1) : twist G x t = twist G x u := by
    by_cases eq : G x t = G x u
    · exact (pair t v h hv (eq ▸ ne : G x t ≠ G x v)).trans (pair u v hu hv ne).symm
    exact pair t u h hu eq
  exact fun y z e f => (same y e).trans (same z f).symm

include s
theorem spread {x y : V} (e : B x y = 1) (flat : Flat B G x) : Flat B G y := by
  have r := (Otherness.Return.symm a y x).trans e
  have h : B x (x+y) = 1 := by rw [map_add,a.self_eq_zero,e,zero_add]
  have j : B y (x+y) = 1 := by rw [map_add,r,a.self_eq_zero,add_zero]
  have k := (Otherness.Return.symm a (x+y) x).trans h
  have t := (Otherness.Return.symm a (x+y) y).trans j
  have eq : G y x = G (x+y) x := by rw [s _ _ r,s (x+y) x k,flat y _ e h]
  rcases either a nd l y with ok|hy
  · exact ok
  have d := hy x _ r j
  rcases either a nd l (x+y) with hz|hz
  · unfold twist at d
    rw [show G y (x+y) = G y x by rw [s _ _ j,hz y x t k,eq]] at d
    have b := add_left_cancel (add_left_cancel d)
    exact ((edge_nonzero a e).2.1 (add_left_cancel (b.symm.trans (add_zero x).symm))).elim
  have w := hz x y k t
  unfold twist at w d
  rw [← eq,s (x+y) y t,add_comm (x+y) y,← d] at w
  have b := add_right_cancel (add_left_cancel w)
  exact ((edge_nonzero a e).1 (add_right_cancel (b.trans (zero_add y).symm))).elim

theorem global {x : V} (nx : x ≠ 0) (flat : Flat B G x) :
    ∃ c, ∀ u v, B u v = 1 → G u v = c := by
  obtain ⟨p,h,_⟩ := Separation.common a nd nx nx
  refine ⟨G x p,fun u v e => ?_⟩
  obtain ⟨q,b,k⟩ := Separation.common a nd nx (edge_nonzero a e).1
  have fq := spread a nd s l b flat
  have fu := spread a nd s l k fq
  have r := (Otherness.Return.symm a u q).trans k
  have t := (Otherness.Return.symm a q x).trans b
  rw [fu v q e r,s _ _ r,fq u x k t,s _ _ t,flat q p b h]


theorem classify {x y : V} (e : B x y = 1) :
    (∃ c, ∀ u v, B u v = 1 → G u v = c) ∨
    (∃ c, ∀ u v, B u v = 1 → G u v = c + (u+v)) := by
  have nx := (edge_nonzero a e).1
  rcases either a nd l x with h|h
  · exact Or.inl (global a nd s l nx h)
  obtain ⟨c,hc⟩ := global a nd (tsym s) (tlocal l) nx h
  right
  refine ⟨c,fun u v k => ?_⟩
  rw [← hc u v k,twist,add_assoc,double,add_zero]

theorem forced (active : ∀ u v, B u v = 1 → G u v ≠ 0)
    {x y z w : V} (e : B x y = 1) (h : B z w = 1) (varies : G x y ≠ G z w) :
    ∀ u v, B u v = 1 → G u v = u+v := by
  rcases classify a nd s l e with ⟨c,k⟩|⟨c,k⟩
  · exact (varies ((k _ _ e).trans (k _ _ h).symm)).elim
  have zero : c = 0 := by
    by_contra ne
    obtain ⟨p,_,b⟩ := Separation.common a nd ne ne
    have t : B p (p+c) = 1 := by rw [map_add,a.self_eq_zero,zero_add,b]
    apply active _ _ t
    rw [k _ _ t,← add_assoc p p c,double,zero_add,double]
  intro u v r
  rw [k _ _ r,zero,zero_add]

theorem activeCycle (active : ∀ u v, B u v = 1 → G u v ≠ 0)
    {x y z w : V} (e : B x y = 1) (h : B z w = 1) (varies : G x y ≠ G z w)
    {u v : V} (p : B u v = 1) :
    G u v = u+v ∧ G v (u+v) = u ∧ G (u+v) u = v := by
  have law := forced a nd s l active e h varies
  have r := (Otherness.Return.symm a v u).trans p
  rw [law _ _ p,law v _ (by rw [map_add,r,a.self_eq_zero,add_zero]),
    law (u+v) u (by rw [map_add,LinearMap.add_apply,a.self_eq_zero,r,zero_add])]
  rw [add_comm v (u+v),add_assoc,double,add_zero,add_comm u v,add_assoc,double,add_zero]
  exact ⟨rfl,rfl,rfl⟩

end Otherness.Departure
