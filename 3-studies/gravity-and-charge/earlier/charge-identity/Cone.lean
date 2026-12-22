import Motion
namespace Separation
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V]
variable (B : LinearMap.BilinForm F V) (menu : V → Prop) (start : V)

/-- Positive-length walks of at most n+1 edges with every interior vertex enabled. -/
def walk : ℕ → V → Prop
  | 0, y => B start y = 1
  | n+1, y => walk n y ∨ ∃ q, menu q ∧ walk n q ∧ B q y = 1

/-- Endpoints of words of at most n allowed turns. -/
def after : ℕ → V → Prop
  | 0, y => y = start
  | n+1, y => after n y ∨ ∃ q x, menu q ∧ after n x ∧ y = turn B q x

theorem cone (n : ℕ) (y : V) :
    walk B menu start n y ↔ ∃ x, after B menu start n x ∧ B x y = 1 := by
  induction n generalizing y with
  | zero => simp [after,walk]
  | succ n ih =>
    rw [walk]
    constructor
    · rintro (old|⟨q,allow,path,edge⟩)
      · obtain ⟨x,w,e⟩ := (ih y).mp old
        exact ⟨x,by rw [after]; exact .inl w,e⟩
      · obtain ⟨x,w,e⟩ := (ih q).mp path
        rcases binary (B x y) with zero|one
        · refine ⟨turn B q x,?_,?_⟩
          · rw [after]
            exact .inr ⟨q,x,allow,w,rfl⟩
          · rw [hit e,map_add,LinearMap.add_apply,zero,zero_add,edge]
        · exact ⟨x,by rw [after]; exact .inl w,one⟩
    · rintro ⟨x,w,e⟩
      rw [after] at w
      rcases w with w|⟨q,z,allow,w,rfl⟩
      · exact .inl ((ih y).mpr ⟨x,w,e⟩)
      · rcases binary (B z y) with zero|one
        · rcases binary (B z q) with zq|zq
          · rw [miss zq,zero] at e
            exact (zero_ne_one e).elim
          · rw [hit zq,map_add,LinearMap.add_apply,zero,zero_add] at e
            exact .inr ⟨q,allow,(ih q).mpr ⟨z,w,zq⟩,e⟩
        · exact .inl ((ih y).mpr ⟨z,w,one⟩)

theorem noRoute (n : ℕ) (y : V) (h : ¬walk B menu start n y)
    (x : V) (w : after B menu start n x) : B x y = 0 := by
  exact (binary (B x y)).resolve_right (fun e => h ((cone B menu start n y).mpr ⟨x,w,e⟩))

#print axioms cone
#print axioms noRoute
end
end Separation

namespace Separation
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

/-- If we enable every nonzero turn, no two active labels need wait
more than one turn to be in positive comparison. -/
theorem common (alt : B.IsAlt) (nd : B.Nondegenerate) {x y : V}
    (hx : x ≠ 0) (hy : y ≠ 0) : ∃ q, B x q = 1 ∧ B q y = 1 := by
  have other (z : V) (nz : z ≠ 0) : ∃ q, B z q = 1 := by
    by_contra! h
    exact nz (nd.1 z (fun q => (binary _).resolve_right (h q)))
  obtain ⟨u,xu⟩ := other x hx
  obtain ⟨v,yv⟩ := other y hy
  have vy := (Otherness.Return.symm alt v y).trans yv
  rcases binary (B u y) with uy|uy
  · rcases binary (B x v) with xv|xv
    · exact ⟨u+v,by rw [map_add,xu,xv,add_zero],
        by rw [map_add,LinearMap.add_apply,uy,vy,zero_add]⟩
    · exact ⟨v,xv,vy⟩
  · exact ⟨u,xu,uy⟩

theorem collapse (alt : B.IsAlt) (nd : B.Nondegenerate) {x y : V}
    (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ z, after B (fun q => q ≠ 0) x 1 z ∧ B z y = 1 := by
  obtain ⟨q,h,k⟩ := common alt nd hx hy
  apply (cone _ _ _ 1 y).mp
  rw [walk]
  exact .inr ⟨q,(edge_nonzero alt h).2.1,h,k⟩

theorem swapEdge (alt : B.IsAlt) {x y : V} (h : B x y = 1) :
    turn B (x+y) x = y := by
  rw [hit (show B x (x+y) = 1 by rw [map_add,alt.self_eq_zero,h,zero_add]),
      ← add_assoc,double,zero_add]

theorem transitive (alt : B.IsAlt) (nd : B.Nondegenerate) {x y : V}
    (hx : x ≠ 0) (hy : y ≠ 0) :
    ∃ u v, turn B v (turn B u x) = y := by
  obtain ⟨q,h,k⟩ := common alt nd hx hy
  exact ⟨x+q,q+y,by rw [swapEdge alt h,swapEdge alt k]⟩

#print axioms collapse
#print axioms transitive
end
end Separation
