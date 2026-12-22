import BlockDeletion

/-! Endpoint return and profile disagreement over the binary field.
No finiteness is assumed here. The variables x,p,q are vectors. -/
set_option autoImplicit false
noncomputable section
namespace Otherness.Return
abbrev F := ZMod 2
variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V}

theorem binary (u : F) : u = 0 ∨ u = 1 :=
  (by decide +kernel : ∀ v : F, v = 0 ∨ v = 1) u

theorem double (x : V) : x+x = 0 := by
  have h : ((1:F) + 1) • x = 0 := by rw [show (1:F)+1 = 0 by decide,zero_smul]
  simpa only [add_smul,one_smul] using h

theorem sum_zero {p q : V} : p+q = 0 ↔ p = q := by
  constructor
  · intro h
    exact add_right_cancel (h.trans (double q).symm)
  · rintro rfl
    exact double p

theorem symm (a : B.IsAlt) (p q : V) : B p q = B q p := by
  rw [← a.neg_eq q p]
  exact (by decide +kernel : ∀ u : F, -u = u) _

/-- The vector with the XOR response is always unique under separation. -/
theorem reading (nd : B.Nondegenerate) (p q z : V) :
    (∀ t, B z t = B p t + B q t) ↔ z = p+q := by
  constructor
  · intro h
    apply sub_eq_zero.mp
    apply nd.1
    intro t
    rw [map_sub, LinearMap.sub_apply, map_add, LinearMap.add_apply, h, sub_self]
  · rintro rfl t
    rw [map_add, LinearMap.add_apply]

def turn (B : LinearMap.BilinForm F V) (q x : V) := x + B x q • q

theorem zero (B : LinearMap.BilinForm F V) (q : V) : turn B q 0 = 0 := by
  simp [turn]

theorem self (a : B.IsAlt) (x : V) : turn B x x = x := by
  simp [turn,a.self_eq_zero]

theorem diagonal (a : B.IsAlt) {x : V} (hx : x ≠ 0) :
    turn B x x = x ∧ x+x = 0 ∧ turn B x x ≠ x+x :=
  ⟨self a _, double _, by rw [self a,double]; exact hx⟩

theorem hit {x q : V} (h : B x q = 1) : turn B q x = x + q := by
  simp [turn,h]

theorem miss {x q : V} (h : B x q = 0) : turn B q x = x := by
  simp [turn,h]

theorem agrees {q : V} (hq : q ≠ 0) (x : V) :
    turn B q x = x+q ↔ B x q = 1 := by
  constructor
  · intro h
    rcases binary (B x q) with h0|h1
    · rw [miss h0] at h
      exact (hq (add_eq_left.mp h.symm)).elim
    exact h1
  exact hit

theorem fixed (x q : V) : turn B q x = x ↔ B x q = 0 := by
  refine ⟨fun eq => ?_,miss⟩
  rcases binary (B x q) with u|u
  · exact u
  · rw [hit u] at eq
    rw [add_eq_left.mp eq,map_zero]

theorem involutive (a : B.IsAlt) (q : V) : Function.Involutive (turn B q) := by
  intro x
  rcases binary (B x q) with u|u
  · rw [miss u,miss u]
  · rw [hit u, hit (show B (x+q) q = 1 by
      rw [map_add,LinearMap.add_apply,u,a.self_eq_zero,add_zero]),add_assoc,double,add_zero]

theorem isometry (a : B.IsAlt) (q x y : V) :
    B (turn B q x) (turn B q y) = B x y := by
  have sw := symm a q y
  rcases binary (B x q) with ux|ux <;> rcases binary (B y q) with uy|uy <;>
    simp [turn, ux,uy,sw,map_add,LinearMap.add_apply,a.self_eq_zero,
      add_assoc, show (1:F)+1 = 0 by decide]

theorem edge_nonzero (a : B.IsAlt) {p q : V} (e : B p q = 1) :
    p ≠ 0 ∧ q ≠ 0 ∧ p ≠ q := by
  refine ⟨?_,?_,?_⟩
  · rintro rfl; simp at e
  · rintro rfl; simp at e
  · rintro rfl; rw [a.self_eq_zero] at e; exact zero_ne_one e

/-- Reversed inputs give the same output exactly at a positive edge. -/
theorem outputs (a : B.IsAlt) {p q : V} (ne : p ≠ q) :
    turn B p q = turn B q p ↔ B p q = 1 := by
  rcases binary (B p q) with e|e
  · rw [miss ((symm a q p).trans e),miss e,e]
    simp [ne.symm]
  · rw [hit ((symm a q p).trans e),hit e,e,add_comm q p]
    simp

/-- Operator commutation has the opposite behavior on distinct inputs. -/
theorem commute (a : B.IsAlt) (p q : V) :
    Function.Commute (turn B p) (turn B q) ↔ B p q = 0 := by
  constructor
  · intro h
    rcases binary (B p q) with e|e
    · exact e
    have eq := h p
    have u : B (p+q) p = 1 := by
      rw [map_add,LinearMap.add_apply,a.self_eq_zero,symm a q p,e,zero_add]
    rw [self a,hit e,hit u,add_comm p q,add_assoc,double,add_zero] at eq
    exact ((edge_nonzero a e).1 (add_eq_left.mp eq.symm)).elim
  · intro e x
    have f := (symm a q p).trans e
    simp only [turn, map_add, LinearMap.add_apply, map_smul, LinearMap.smul_apply,
      smul_eq_mul, e,f,mul_zero,add_zero]
    exact add_right_comm _ _ _

theorem opposite (a : B.IsAlt) {p q : V} (ne : p ≠ q) :
    turn B p q = turn B q p ↔ ¬ Function.Commute (turn B p) (turn B q) := by
  rw [outputs a ne,commute a]
  rcases binary (B p q) with h|h <;> simp [h]

end Otherness.Return
#print axioms Otherness.Return.reading
#print axioms Otherness.Return.diagonal
#print axioms Otherness.Return.involutive
#print axioms Otherness.Return.isometry
#print axioms Otherness.Return.commute
#print axioms Otherness.Return.opposite
