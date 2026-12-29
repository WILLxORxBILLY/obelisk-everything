import Mathlib.LinearAlgebra.Dual.Lemmas

/-! Reduction of the firing relation of a binary word. The linear core is
valid over any field under the stated skew identity. In the application
minus equals plus. Function notation reverses the usual display order
for a bilinear form: L v u means uᵀ L v, and B y x means xᵀ B y. -/
set_option autoImplicit false
noncomputable section
open Module LinearMap

namespace WordReduction
variable {k U V : Type} [Field k] [AddCommGroup U] [Module k U]
  [AddCommGroup V] [Module k V]

variable (A : U →ₗ[k] V) (L : U ≃ₗ[k] Dual k U) (B : V ≃ₗ[k] Dual k V)

def fire : V →ₗ[k] U :=
  L.symm.toLinearMap.comp (A.dualMap.comp B.toLinearMap)

def move : V →ₗ[k] V := A.comp (fire A L B)

def hidden : Submodule k U := (fire A L B).range ⊓ A.ker

def relations : A.ker →ₗ[k] Dual k A.ker :=
  A.ker.subtype.dualMap.comp (L.toLinearMap.domRestrict A.ker)

/-- The triangular solve gives the unique linear firing map. -/
theorem firing_iff (x : V) (u : U) :
    fire A L B x = u ↔ ∀ v, L u v = B x (A v) := by
  have eq : L (fire A L B x) = A.dualMap (B x) := L.apply_symm_apply _
  constructor
  · rintro rfl v
    rw [eq,dualMap_apply]
  · intro h
    apply L.injective
    rw [eq]
    exact (LinearMap.ext h).symm

theorem firing_kernel (x : V) :
    fire A L B x = 0 ↔ ∀ v, B x (A v) = 0 := by
  rw [firing_iff]
  simp [eq_comm]

theorem firing_image (u : U) :
    u ∈ (fire A L B).range ↔ ∀ v ∈ A.ker, L u v = 0 := by
  rw [← Submodule.mem_dualAnnihilator, ← A.range_dualMap_eq_dualAnnihilator_ker]
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨B x,(L.apply_symm_apply _).symm⟩
  · rintro ⟨φ,h⟩
    refine ⟨B.symm φ, L.injective ?_⟩
    change L (L.symm (A.dualMap (B (B.symm φ)))) = _
    rw [B.apply_symm_apply,L.apply_symm_apply,h]

theorem firing_rank :
    finrank k (fire A L B).range = finrank k A.range := by
  unfold fire
  rw [range_comp,range_comp_of_range_eq_top _ B.range]
  exact (Submodule.equivMapOfInjective L.symm.toLinearMap L.symm.injective
    A.dualMap.range).symm.finrank_eq.trans A.finrank_range_dualMap_eq_finrank_range

/-- The relation radical and the invisible attainable answers coincide. -/
theorem relation_radical :
    (relations A L).ker.map A.ker.subtype = hidden A L B := by
  ext u
  rw [hidden,Submodule.mem_inf,firing_image]
  constructor
  · rintro ⟨v,h,rfl⟩
    refine ⟨fun x hx => ?_,v.property⟩
    have e := congrArg (fun f : Dual k A.ker => f ⟨x,hx⟩) (mem_ker.mp h)
    exact e
  · rintro ⟨h,hk⟩
    refine ⟨⟨u,hk⟩,mem_ker.mpr ?_,rfl⟩
    exact LinearMap.ext fun v => h v v.property

/-- Restricting the actor map to its attainable inputs. -/
theorem effective_range :
    (A.domRestrict (fire A L B).range).range = (move A L B).range := by
  rw [range_domRestrict,move,range_comp]

theorem effective_kernel :
    (A.domRestrict (fire A L B).range).ker.map (fire A L B).range.subtype =
      hidden A L B := by
  rw [ker_domRestrict,Submodule.map_comap_eq,Submodule.range_subtype]
  rfl

/-- The actual quotient equivalence, not just an equality of dimensions. -/
def quotient :
    ((fire A L B).range ⧸ (A.domRestrict (fire A L B).range).ker) ≃ₗ[k]
      (move A L B).range :=
  (A.domRestrict (fire A L B).range).quotKerEquivRange.trans
    (LinearEquiv.ofEq _ _ (effective_range A L B))

section Finite
variable [Module.Finite k U]

theorem memory_balance :
    finrank k (move A L B).range + finrank k (hidden A L B) = finrank k A.range := by
  let C := (fire A L B).range
  have e := (Submodule.equivMapOfInjective C.subtype C.subtype_injective
    (A.domRestrict C).ker).finrank_eq
  rw [← firing_rank A L B,← effective_range,← effective_kernel,← e]
  exact (A.domRestrict C).finrank_range_add_finrank_ker

theorem relation_balance :
    finrank k (relations A L).range + finrank k (hidden A L B) = finrank k A.ker := by
  have e := (Submodule.equivMapOfInjective A.ker.subtype A.ker.subtype_injective
    (relations A L).ker).finrank_eq
  rw [← relation_radical,← e]
  exact (relations A L).finrank_range_add_finrank_ker

theorem length_identity :
    finrank k U = finrank k (move A L B).range + 2 * finrank k (hidden A L B)
      + finrank k (relations A L).range := by
  have h := memory_balance A L B
  have r := relation_balance A L B
  have a := A.finrank_range_add_finrank_ker
  omega

end Finite

/-- In the binary case this is L + Lᵀ = Aᵀ B A. -/
def compatible : Prop := ∀ u v, L u v - L v u = B (A u) (A v)

theorem evaluation (x : V) (u : U) :
    L (fire A L B x) u = B x (A u) := (firing_iff A L B x _).mp rfl u

theorem left_silent (u : U) :
    (∀ v ∈ (fire A L B).range, L v u = 0) ↔ A u = 0 := by
  constructor
  · intro h
    apply (Module.forall_dual_apply_eq_zero_iff k _).mp
    intro φ
    obtain ⟨x,rfl⟩ := B.surjective φ
    rw [← evaluation A L B]
    exact h _ (mem_range_self _ _)
  · rintro e _ ⟨x,rfl⟩
    rw [evaluation,e,map_zero]

variable (H : compatible A L B)
include H

theorem left_right (u v : U) (h : A u = 0) :
    L u v = L v u := by
  apply sub_eq_zero.mp
  rw [H,h,map_zero,LinearMap.zero_apply]

theorem right_silent [Module.Finite k U] (u : U) :
    (∀ v ∈ (fire A L B).range, L u v = 0) ↔ A u = 0 := by
  have le : A.ker.map L.toLinearMap ≤ (fire A L B).range.dualAnnihilator := by
    rintro _ ⟨x,hx,rfl⟩
    apply (Submodule.mem_dualAnnihilator _).mpr
    intro y hy
    change L x y = 0
    rw [left_right A L B H x y hx]
    exact (left_silent A L B x).mpr hx y hy
  have dim := (Submodule.equivMapOfInjective L.toLinearMap L.injective A.ker).finrank_eq
  have dimC := Subspace.finrank_add_finrank_dualAnnihilator_eq (fire A L B).range
  rw [firing_rank] at dimC
  have eq := Submodule.eq_of_le_of_finrank_eq le (by
    have d := A.finrank_range_add_finrank_ker
    omega)
  rw [← Submodule.mem_dualAnnihilator, ← eq]
  constructor
  · rintro ⟨v,hv,e⟩
    exact L.injective e ▸ mem_ker.mp hv
  · intro h
    exact ⟨u,h,rfl⟩

/-- Evaluation on attainable answers is unchanged on displacement fibres. -/
theorem descend (x y x' y' : V)
    (ex : move A L B x = move A L B x') (ey : move A L B y = move A L B y') :
    L (fire A L B x) (fire A L B y) = L (fire A L B x') (fire A L B y') := by
  have h : A (fire A L B x - fire A L B x') = 0 := by
    rw [map_sub]
    exact sub_eq_zero.mpr ex
  have eq := left_right A L B H _ (fire A L B y) h
  rw [evaluation A L B y,h,map_zero,map_sub,LinearMap.sub_apply] at eq
  refine (sub_eq_zero.mp eq).trans ?_
  rw [evaluation,evaluation]
  exact congrArg (B x') ey

/-- The formula on the reduced space depends only on B and D, not on the word. -/
theorem reduced_exists :
    ∃! W : (move A L B).range →ₗ[k] Dual k (move A L B).range,
      ∀ x y, W ((move A L B).rangeRestrict x) ((move A L B).rangeRestrict y) =
        B x (move A L B y) := by
  let D := move A L B
  obtain ⟨s,h⟩ := D.rangeRestrict.exists_rightInverse_of_surjective D.range_rangeRestrict
  let W := D.range.subtype.dualMap.comp (B.toLinearMap.comp s)
  have pull (x y : V) : W (D.rangeRestrict x) (D.rangeRestrict y) = B x (D y) := by
    change B (s (D.rangeRestrict x)) (D y) = _
    have z : D (s (D.rangeRestrict x)) = D x :=
      congrArg (fun f : D.range →ₗ[k] D.range => (f (D.rangeRestrict x) : V)) h
    exact (evaluation A L B _ (fire A L B y)).symm.trans
      ((descend A L B H _ y x y z rfl).trans (evaluation A L B x _))
  refine ⟨W,pull,?_⟩
  intro W' pull'
  apply LinearMap.ext
  intro u
  apply LinearMap.ext
  intro v
  obtain ⟨x,rfl⟩ := D.surjective_rangeRestrict u
  obtain ⟨y,rfl⟩ := D.surjective_rangeRestrict v
  exact (pull' x y).trans (pull x y).symm

#print axioms firing_iff
#print axioms firing_kernel
#print axioms firing_image
#print axioms firing_rank
#print axioms relation_radical
#print axioms effective_kernel
#print axioms quotient
#print axioms memory_balance
#print axioms length_identity
#print axioms left_silent
#print axioms right_silent
#print axioms descend
#print axioms reduced_exists

end WordReduction
