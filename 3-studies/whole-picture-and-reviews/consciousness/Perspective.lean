import BlockDeletion
import Obelisk.Recovery

/-!
Given a space of available tests Q and independently a space of allowable
internal inputs I, what does an actual record rule out? No perceptual or
physical interpretation is an axiom. The field can be arbitrary here.
-/
set_option autoImplicit false
namespace Perspective
open Module Submodule LinearMap
variable {K V : Type} [Field K] [AddCommGroup V] [Module K V]
variable {B : LinearMap.BilinForm K V}

def report (B : LinearMap.BilinForm K V) (Q : Submodule K V) (x : V) : Q → K :=
  fun q => B q x

theorem same (B : LinearMap.BilinForm K V) (Q : Submodule K V) (x y : V) :
    report B Q x = report B Q y ↔ x - y ∈ B.orthogonal Q := by
  simp only [report, funext_iff, BilinForm.mem_orthogonal_iff, map_sub, sub_eq_zero]
  exact ⟨fun e q hq => e ⟨q,hq⟩, fun h q => h q q.property⟩

theorem orth_sum (B : LinearMap.BilinForm K V) (U W : Submodule K V) :
    B.orthogonal (U ⊔ W) = B.orthogonal U ⊓ B.orthogonal W := by
  ext x
  constructor
  · intro h
    exact ⟨BilinForm.orthogonal_le le_sup_left h, BilinForm.orthogonal_le le_sup_right h⟩
  · intro h v hv
    obtain ⟨u,hu,w,hw,rfl⟩ := Submodule.mem_sup.mp hv
    rw [map_add,LinearMap.add_apply,h.1 u hu,h.2 w hw,add_zero]

variable [FiniteDimensional K V]

/-- Exact quotient of readings by internally reproducible shifts. -/
theorem outside_space (a : B.IsAlt) (nd : B.Nondegenerate) (I Q : Submodule K V) :
    B.orthogonal (Q ⊓ B.orthogonal I) = I ⊔ B.orthogonal Q := by
  have e := orth_sum B I (B.orthogonal Q)
  rw [BilinForm.orthogonal_orthogonal nd a.isRefl,inf_comm] at e
  rw [← e, BilinForm.orthogonal_orthogonal nd a.isRefl]

/-- The record can be reproduced internally iff every accessible
question silent on all internal inputs is silent on the actual input. -/
theorem internal_iff (a : B.IsAlt) (nd : B.Nondegenerate) (I Q : Submodule K V) (x : V) :
    (∃ i ∈ I, report B Q x = report B Q i) ↔
      ∀ q ∈ (Q ⊓ B.orthogonal I : Submodule K V), B q x = 0 := by
  rw [← BilinForm.mem_orthogonal_iff, outside_space a nd, Submodule.mem_sup]
  constructor
  · rintro ⟨i,hi,h⟩
    exact ⟨i,hi,x-i,(same B Q x i).mp h,add_sub_cancel ..⟩
  · rintro ⟨i,hi,b,hb,rfl⟩
    exact ⟨i,hi,(same B Q _ _).mpr (by simpa only [add_sub_cancel_left] using hb)⟩

/-- Every function of the readings invariant under internal additions
factors through the indicated smaller record, even for nonlinear targets. -/
theorem maximal (a : B.IsAlt) (nd : B.Nondegenerate) (I Q : Submodule K V)
    {Z : Type} (f : V → Z) :
    let r := report B (Q ⊓ B.orthogonal I)
    (∃ g : {y // ∃ x, r x = y} → Z, ∀ x, g ⟨r x, x, rfl⟩ = f x) ↔
    (∀ x y, report B Q x = report B Q y → f x = f y) ∧
    (∀ x i, i ∈ I → f (x+i) = f x) := by
  dsimp only
  rw [Obelisk.recovery_iff_constant_on_fibres]
  simp only [same, outside_space a nd]
  constructor
  · intro h
    refine ⟨fun x y e => h x y ((le_sup_right : B.orthogonal Q ≤ I ⊔ B.orthogonal Q) e),fun x i hi => h _ _ ?_⟩
    rw [add_sub_cancel_left]
    exact (le_sup_left : I ≤ I ⊔ B.orthogonal Q) hi
  · rintro ⟨he,hi⟩ x y h
    obtain ⟨i,ii,b,hb,eq⟩ := Submodule.mem_sup.mp h
    apply Eq.trans _ (hi y i ii)
    apply he
    rw [← sub_sub, ← eq, add_sub_cancel_left]
    exact hb

/-- Hidden internal dimensions and the number of independent constraints
on the input differ exactly by the size difference of the two spaces. -/
theorem balance (a : B.IsAlt) (nd : B.Nondegenerate) (I Q : Submodule K V) :
    finrank K I + finrank K (Q ⊓ B.orthogonal I : Submodule K V) =
    finrank K Q + finrank K (I ⊓ B.orthogonal Q : Submodule K V) := by
  have t := Submodule.finrank_sup_add_finrank_inf_eq I (B.orthogonal Q)
  rw [← outside_space a nd, BilinForm.finrank_orthogonal nd,
    BilinForm.finrank_orthogonal nd] at t
  have h := Submodule.finrank_le Q
  have k := Submodule.finrank_le (Q ⊓ B.orthogonal I : Submodule K V)
  omega

/-- The full class of charges matching one record fixes the probe span
and the content in that span. It need not fix an input representative. -/
def fibre (B : LinearMap.BilinForm K V) (Q : Submodule K V) (x : V) : Set V :=
  {y | report B Q y = report B Q x}

theorem perspective_iff (a : B.IsAlt) (nd : B.Nondegenerate)
    (Q R : Submodule K V) (x y : V) :
    fibre B Q x = fibre B R y ↔ Q = R ∧ report B Q x = report B Q y := by
  constructor
  · intro e
    have yx : report B Q y = report B Q x := by
      change y ∈ fibre B Q x
      rw [e]
      rfl
    have ker : B.orthogonal Q = B.orthogonal R := by
      ext d
      have h : report B Q (y+d) = report B Q x ↔ report B R (y+d) = report B R y :=
        Set.ext_iff.mp e (y+d)
      rw [← yx, same, same, add_sub_cancel_left] at h
      exact h
    refine ⟨?_,yx.symm⟩
    simpa only [BilinForm.orthogonal_orthogonal nd a.isRefl] using congrArg B.orthogonal ker
  · rintro ⟨rfl,h⟩
    unfold fibre
    rw [h]

/-- Positive internal rank and positive external constraints require
at least three local and four ambient dimensions for a common span. -/
theorem minimum (a : B.IsAlt) (nd : B.Nondegenerate) (H : Submodule K V)
    (inside : 0 < finrank K (H ⧸ Otherness.Block.silent B H))
    (outside : 0 < finrank K (H ⊓ B.orthogonal H : Submodule K V)) :
    3 ≤ finrank K H ∧ 4 ≤ finrank K V := by
  obtain ⟨m,q,t,k,hm,hq,ht,_,hh,hk,_⟩ := Otherness.Block.deletion a nd H
  omega

#print axioms same
#print axioms orth_sum
#print axioms outside_space
#print axioms internal_iff
#print axioms maximal
#print axioms balance
#print axioms perspective_iff
#print axioms minimum
end Perspective
