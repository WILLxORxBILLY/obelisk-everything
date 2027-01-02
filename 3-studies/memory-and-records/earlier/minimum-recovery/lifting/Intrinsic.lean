import Confinement

set_option autoImplicit false
noncomputable section
namespace CommonProbe
open Otherness.Return

variable {V : Type} [AddCommGroup V] [Module F V] {B : LinearMap.BilinForm F V}

def Fourth (B : LinearMap.BilinForm F V) (x y z : V) : Prop :=
  z ≠ 0 ∧ z ≠ x ∧ z ≠ y ∧
    ∀ q, B x q = 0 → B y q = 0 → B z q = 0

theorem fourth_iff (nd : B.Nondegenerate) {x y z : V}
    (hx : x ≠ 0) (hy : y ≠ 0) (hxy : x ≠ y) :
    Fourth B x y z ↔ z = x + y := by
  classical
  constructor
  · rintro ⟨n0,nx,ny,silent⟩
    have inPlane := Otherness.Memory.finiteSpan nd ({x,y} : Finset V) z (by
      intro q h
      exact silent q (h x (by simp)) (h y (by simp)))
    rw [Finset.coe_pair, Submodule.mem_span_pair] at inPlane
    obtain ⟨a,b,h⟩ := inPlane
    rcases binary a with ha | ha <;> rcases binary b with hb | hb <;>
      simp only [ha,hb,zero_smul,one_smul,zero_add,add_zero] at h
    · exact (n0 h.symm).elim
    · exact (ny h.symm).elim
    · exact (nx h.symm).elim
    · exact h.symm
  · rintro rfl
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro e
      apply hxy
      apply add_right_cancel (b := y)
      rw [e,double]
    · intro e
      exact hy (add_left_cancel (show x + y = x + 0 by simpa using e))
    · intro e
      exact hx (add_right_cancel (show x + y = 0 + y by simpa using e))
    · intro q a b
      simp [map_add,a,b]

/-- Covariance and ordinary group identities suffice to select the
    intrinsic fourth point, on silent pairs as well as positive pairs. -/
theorem intrinsic_operation (nd : B.Nondegenerate) (op : V → V → V)
    (cov : ∀ q x y, op (turn B q x) (turn B q y) = turn B q (op x y))
    (unit : ∀ x, op 0 x = x)
    (comm : ∀ x y, op x y = op y x)
    (assoc : ∀ x y z, op (op x y) z = op x (op y z))
    (self : ∀ x, op x x = 0) (x y : V) :
    op x y = x + y := by
  by_cases hx : x = 0
  · subst x; rw [unit,zero_add]
  by_cases hy : y = 0
  · subst y; rw [comm,unit,add_zero]
  by_cases eq : x = y
  · subst y; rw [self,double]
  have cancel (a b c : V) (e : op a b = op a c) : b = c := by
    have h := congrArg (op a) e
    rw [← assoc, ← assoc, self, unit, unit] at h
    exact h
  apply (fourth_iff nd hx hy eq).mp
  refine ⟨?_,?_,?_,?_⟩
  · intro h
    exact eq (cancel x x y ((self x).trans h.symm))
  · intro h
    have e : op x y = op x 0 := by rw [comm x 0,unit,h]
    exact hy (cancel x y 0 e)
  · intro h
    have e : op y x = op y 0 := by rw [comm y x,h,comm y 0,unit]
    exact hx (cancel y x 0 e)
  · intro q hq kq
    apply (fixed _ _).mp
    have e := cov q x y
    rw [miss hq,miss kq] at e
    exact e.symm

theorem intrinsic_lifts (nd : B.Nondegenerate) (op : V → V → V)
    (cov : ∀ q x y, op (turn B q x) (turn B q y) = turn B q (op x y))
    (unit : ∀ x, op 0 x = x)
    (comm : ∀ x y, op x y = op y x)
    (assoc : ∀ x y z, op (op x y) z = op x (op y z))
    (self : ∀ x, op x x = 0) (x y p : V) :
    B (op x y) p = B x p + B y p := by
  rw [intrinsic_operation nd op cov unit comm assoc self x y, map_add,
    LinearMap.add_apply]

#print axioms fourth_iff
#print axioms intrinsic_operation
#print axioms intrinsic_lifts
end CommonProbe
