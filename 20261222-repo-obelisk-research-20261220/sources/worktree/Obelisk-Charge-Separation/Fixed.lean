import Motion
namespace Separation
open Otherness.Return
noncomputable section
variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

theorem forced (alt : B.IsAlt) (nd : B.Nondegenerate)
    (f : V → V) (q : V) (pres : ∀ x y, B (f x) (f y) = B x y)
    (moves : ∃ x, f x ≠ x) (one : ∀ y, f y = y ∨ f y = y+q) :
    f = turn B q := by
  obtain ⟨x,hx⟩ := moves
  have fx := (one x).resolve_left hx
  have qn : q ≠ 0 := by intro h; rw [h,add_zero] at fx; exact hx fx
  have existsHit : ∃ y, B q y ≠ 0 := by
    by_contra! h
    exact qn (nd.1 q h)
  have still (y : V) (e : f y = y) : B q y = 0 := by
    have p := pres x y
    rw [fx,e,map_add,LinearMap.add_apply] at p
    exact add_eq_left.mp p
  have moved (y : V) (e : f y = y+q) : B x q + B q y = 0 := by
    have p := pres x y
    rw [fx,e,map_add B x q,LinearMap.add_apply,map_add,map_add,alt.self_eq_zero,add_zero,
      add_assoc] at p
    exact add_eq_left.mp p
  obtain ⟨w,hw⟩ := existsHit
  have hw1 := (binary (B q w)).resolve_left hw
  have e := moved w ((one w).resolve_left (fun h => hw (still w h)))
  have key : B x q = 1 := (sum_zero.mp e).trans hw1
  funext y
  rcases one y with h|h
  · exact h.trans (miss ((Otherness.Return.symm alt y q).trans (still y h))).symm
  · have z := (sum_zero.mp (moved y h)).symm.trans key
    exact h.trans (hit ((Otherness.Return.symm alt y q).trans z)).symm

def outside (B : LinearMap.BilinForm F V) (a b c : V) :=
  c + B c b • a + B c a • b

theorem silent (alt : B.IsAlt) {a b : V} (ab : B a b = 1) (c : V) :
    B (outside B a b c) a = 0 ∧ B (outside B a b c) b = 0 := by
  have ba := (Otherness.Return.symm alt b a).trans ab
  simp [outside,LinearMap.add_apply,LinearMap.smul_apply,alt.self_eq_zero,ba,ab,double]

theorem four (alt : B.IsAlt) {a b : V} (ab : B a b = 1) (c d : V) :
    B (outside B a b c) (outside B a b d) =
      B c d + B c b * B d a + B c a * B d b := by
  have h := silent alt ab c
  calc
    _ = B (outside B a b c) d := by
      conv => lhs; rhs; unfold outside
      rw [map_add,map_add,map_smul,map_smul,h.1,h.2,smul_zero,smul_zero,add_zero,add_zero]
    _ = _ := by
      simp only [outside,map_add,LinearMap.add_apply,map_smul,LinearMap.smul_apply,
        smul_eq_mul,Otherness.Return.symm alt a d,Otherness.Return.symm alt b d]

#print axioms forced
#print axioms silent
#print axioms four
end
end Separation
