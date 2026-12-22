import Cone
namespace ChargeSign
open Otherness.Return
set_option autoImplicit false
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem second (a : B.IsAlt) {x y z : V} (hxy : B x y = 0)
    (hx : B x z = 1) (hy : B y z = 1) :
    turn B (x+y+z) (turn B z x) = y := by
  have hp : B (x+z) (x+y+z) = 1 := by
    simp only [map_add,LinearMap.add_apply,a.self_eq_zero,hxy,hx,
      Otherness.Return.symm a z x,Otherness.Return.symm a z y,hy]
    decide +kernel
  rw [hit hx,hit hp]
  calc
    x + z + (x + y + z) = (x+x) + (z+z) + y := by ac_rfl
    _ = y := by rw [double,double,zero_add,zero_add]

/-- Applies in every dimension, to any integer direction score with no
additional reference and equivariance under the comparison symmetries. -/
theorem noDirection (alt : B.IsAlt) (nd : B.Nondegenerate)
    (v : V → V → Int)
    (natural : ∀ q x y : V, v (turn B q x) (turn B q y) = v x y)
    (reverse : ∀ x y : V, v x y = - v y x)
    (x y : V) (hx : x ≠ 0) (hy : y ≠ 0) : v x y = 0 := by
  have same : v y x = v x y := by
    rcases binary (B x y) with h|h
    · obtain ⟨z,hx',zy⟩ := Separation.common alt nd hx hy
      have hy' := (Otherness.Return.symm alt y z).trans zy
      have e := natural (x+y+z) (turn B z x) (turn B z y)
      rw [second alt h hx' hy',add_comm x y,
        second alt ((Otherness.Return.symm alt y x).trans h) hy' hx',natural] at e
      exact e
    · have e := natural (x+y) x y
      rw [Separation.swapEdge alt h,add_comm x y,
        Separation.swapEdge alt ((Otherness.Return.symm alt y x).trans h)] at e
      exact e
  have rev := reverse x y
  omega
#print axioms noDirection
end ChargeSign

namespace ChargeSign
open Otherness.Return
set_option autoImplicit false
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem fixedZero (B : LinearMap.BilinForm F V) (q : V) :
    turn B q 0 = 0 := by simp [turn]

theorem sameOrigin (alt : B.IsAlt) (nd : B.Nondegenerate)
    (v : V → V → Int)
    (natural : ∀ q x y : V, v (turn B q x) (turn B q y) = v x y)
    {x y : V} (hx : x ≠ 0) (hy : y ≠ 0) : v 0 x = v 0 y := by
  obtain ⟨p,q,eq⟩ := Separation.transitive alt nd hx hy
  have h := (natural q (turn B p 0) (turn B p x)).trans (natural p 0 x)
  rw [fixedZero,fixedZero,eq] at h
  exact h.symm

variable [DecidableEq V]
def level (c : Int) (x : V) := if x = 0 then 0 else c

theorem classification (alt : B.IsAlt) (nd : B.Nondegenerate)
    (v : V → V → Int)
    (natural : ∀ q x y : V, v (turn B q x) (turn B q y) = v x y)
    (reverse : ∀ x y : V, v x y = - v y x)
    (r : V) (nr : r ≠ 0) (x y : V) :
    v x y = level (v 0 r) y - level (v 0 r) x := by
  by_cases hx : x = 0
  · subst x
    by_cases hy : y = 0
    · subst y
      have h := reverse 0 0
      omega
    · simp only [level,hy,ite_false,ite_true,sub_zero]
      exact sameOrigin alt nd v natural hy nr
  · by_cases hy : y = 0
    · subst y
      simp only [level,hx,ite_false,ite_true,zero_sub]
      rw [reverse x 0,sameOrigin alt nd v natural hx nr]
    · simp [level,hx,hy,noDirection alt nd v natural reverse x y hx hy]

theorem levelFixed (alt : B.IsAlt) (c : Int) (q x : V) :
    level c (turn B q x) = level c x := by
  have equiv : turn B q x = 0 ↔ x = 0 := by
    constructor
    · intro h
      have hh := congrArg (turn B q) h
      rw [involutive alt q x,fixedZero] at hh
      exact hh
    · rintro rfl
      exact fixedZero B q
  simp only [level,equiv]

theorem everySign (alt : B.IsAlt) (c : Int) (q x y : V) :
    level c (turn B q y) - level c (turn B q x) = level c y - level c x ∧
    level c y - level c x = -(level c x - level c y) := by
  rw [levelFixed alt,levelFixed alt]
  exact ⟨rfl,by omega⟩
#print axioms classification
#print axioms everySign
end ChargeSign
