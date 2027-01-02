import Transvection
namespace Otherness.Coupling
open Otherness.Return
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- A fixed positive-positive class and any motion force the mixed turn.
    No linearity, bijectivity or formula for the operation is assumed. -/
theorem coincidence (alt : B.IsAlt) (nd : B.Nondegenerate)
    (p h z : V) (zp : B z p = 1) (zh : B z h = 1)
    (J : V → V) (iso : ∀ x y, B (J x) (J y) = B x y)
    (still : ∀ t, B t p = 1 → B t h = 1 → J t = t)
    (moves : ∃ x, J x ≠ x) : ∀ x, J x = turn B (p+h) x := by
  have base (x t : V) (tp : B t p = 1) (th : B t h = 1) :
      B (J x + x) t = 0 := by
    have m := iso x t
    rw [still t tp th] at m
    rw [map_add,LinearMap.add_apply,m,double]
  have quiet (x t : V) (e : B t (p+h) = 0) : B (J x + x) t = 0 := by
    rw [map_add] at e
    have eq := sum_zero.mp e
    rcases binary (B t p) with b|b
    · have k := base x (t+z) (by rw [map_add,LinearMap.add_apply,b,zp,zero_add])
        (by rw [map_add,LinearMap.add_apply,← eq,b,zh,zero_add])
      rwa [map_add,base x z zp zh,add_zero] at k
    · exact base x t b (eq.symm.trans b)
  have one (x : V) (m : J x ≠ x) : J x = x+(p+h) := by
    apply (reading nd _ _ _).mp
    intro t
    have e : B (J x + x) t = B t (p+h) := by
      rcases binary (B t (p+h)) with b|b
      · exact (quiet x t b).trans b.symm
      rcases binary (B (J x + x) t) with k|k
      · exfalso
        apply m
        apply sum_zero.mp
        apply nd.1
        intro y
        rcases binary (B y (p+h)) with d|d
        · exact quiet x y d
        · have l := quiet x (y+t) (by rw [map_add B y t,LinearMap.add_apply,d,b]; decide)
          rwa [map_add,k,add_zero] at l
      · exact k.trans b.symm
    rw [map_add,LinearMap.add_apply,Otherness.Return.symm alt t (p+h)] at e
    rw [← e]
    rw [add_comm (B x t),add_assoc,double,add_zero]
  obtain ⟨w,m⟩ := moves
  have moved (x : V) (b : B x (p+h) = 1) : J x ≠ x := by
    intro eq
    have k := iso x w
    rw [eq,one w m,map_add,b] at k
    exact one_ne_zero (add_left_cancel (k.trans (add_zero _).symm))
  intro x
  rcases binary (B x (p+h)) with b|b
  · rw [miss b]
    by_contra nx
    obtain ⟨t,ht⟩ : ∃ t, B t (p+h) ≠ 0 := by
      by_contra! h0
      have eq : p+h = 0 := nd.2 _ h0
      exact m ((one w m).trans (by rw [eq,add_zero]))
    have bt := (binary _).resolve_left ht
    have ht0 := quiet t x b
    rw [map_add,LinearMap.add_apply] at ht0
    have k2 := iso t x
    have g : B (J t) (p+h) = 1 := by
      rw [one t (moved t bt), map_add B t (p+h), LinearMap.add_apply,bt,alt.self_eq_zero,add_zero]
    rw [one x nx,map_add,sum_zero.mp ht0,g] at k2
    exact one_ne_zero (add_left_cancel (k2.trans (add_zero _).symm))
  · exact (one x (moved x b)).trans (hit b).symm
#print axioms coincidence
end Otherness.Coupling
