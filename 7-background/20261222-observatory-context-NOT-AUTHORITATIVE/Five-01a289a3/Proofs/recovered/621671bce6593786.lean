import Profiles
/-!
# A new probe and the old equalities

A Boolean column d is represented by the linear functional it induces on
binary formal sums. This module checks the criterion directly for every
finite comparison table, including singular ones and empty tables.
-/
set_option autoImplicit false
noncomputable section
namespace Otherness.Profiles
open Module Submodule
variable {n : ℕ}
variable (D : Table n)

def reading (d : Fin n → F) : Dual F (Fin n → F) :=
  (Pi.basisFun F (Fin n)).constr F d

def Preserves (d : Fin n → F) : Prop :=
  ∀ x y, form D x = form D y → reading d x = reading d y

theorem reading_coordinate (d : Fin n → F) (i : Fin n) :
    reading d (Pi.single i 1) = d i := by
  rw [reading, ← Pi.basisFun_apply, Basis.constr_basis]

theorem column_entry (v : Fin n → F) (i : Fin n) :
    form D v (Pi.single i 1) = ∑ j, Charge.bit (D.test i j) * v j := by
  conv_lhs => rw [← (Pi.basisFun F (Fin n)).sum_repr v]
  rw [map_sum, LinearMap.sum_apply]
  refine Finset.sum_congr rfl ?_
  intro j _
  rw [Pi.basisFun_repr, Pi.basisFun_apply, map_smul, LinearMap.smul_apply, entries, D.symm j i,
    smul_eq_mul, mul_comm]

theorem preserves_iff_ker (d : Fin n → F) :
    Preserves D d ↔ (form D).ker ≤ (reading d).ker := by
  constructor
  · intro h x hx
    have he := h x 0 (by rw [map_zero]; exact hx)
    rw [map_zero] at he
    exact he
  · intro h x y he
    have hs : x-y ∈ (form D).ker := by rw [LinearMap.mem_ker, map_sub, he, sub_self]
    exact sub_eq_zero.mp (by rw [← map_sub]; exact h hs)

/-- The new linear question factors through the old profile space
exactly if it has a representative among the old profiles. -/
theorem represented (d : Fin n → F) :
    Preserves D d ↔ reading d ∈ LinearMap.range (form D) := by
  rw [preserves_iff_ker]
  constructor
  · intro h
    let g := (form D).ker.liftQ (reading d) h
    let u := ((comparison D).toDual (separated D)).symm g
    obtain ⟨v,hv⟩ := (form D).ker.mkQ_surjective u
    refine ⟨v, LinearMap.ext fun w => ?_⟩
    change comparison D ((form D).ker.mkQ v) ((form D).ker.mkQ w) = reading d w
    rw [hv]
    exact LinearMap.BilinForm.apply_toDual_symm_apply (hB := separated D) g _
  · rintro ⟨v,hv⟩ x hx
    rw [LinearMap.mem_ker, ← hv]
    exact (alt D).isRefl x v (LinearMap.congr_fun (LinearMap.mem_ker.mp hx) v)

/-- Matrix image criterion with the actual original entries of D. -/
theorem in_image (d : Fin n → F) :
    Preserves D d ↔ ∃ v : Fin n → F, ∀ i, (∑ j, Charge.bit (D.test i j) * v j) = d i := by
  rw [represented]
  constructor
  · rintro ⟨v,hv⟩
    refine ⟨v, fun i => ?_⟩
    rw [← column_entry, hv, reading_coordinate]
  · rintro ⟨v,hv⟩
    refine ⟨v,(Pi.basisFun F (Fin n)).ext fun i => ?_⟩
    rw [Pi.basisFun_apply, column_entry, hv, reading_coordinate]

def columns (D : Table n) : Set (Dual F (Fin n → F)) :=
  Set.range ((form D) ∘ Pi.basisFun F (Fin n))

theorem column_space : span F (columns D) = LinearMap.range (form D) := by
  rw [columns, Set.range_comp, ← Submodule.map_span, Module.Basis.span_eq, Submodule.map_top]

theorem augmented_rank (d : Fin n → F) :
    Preserves D d ↔
    finrank F (span F (insert (reading d) (columns D))) = finrank F (span F (columns D)) := by
  rw [represented, ← column_space, span_insert]
  constructor
  · intro h
    rw [sup_eq_right.mpr ((span_singleton_le_iff_mem _ _).mpr h)]
  · intro h
    have he := Submodule.eq_of_le_of_finrank_le le_sup_right h.le
    exact (span_singleton_le_iff_mem _ _).mp (sup_eq_right.mp he.symm)

/-- A visible coefficient vector witnessing the failure of preservation. -/
theorem collision (d : Fin n → F) :
    ¬ Preserves D d ↔ ∃ c : Fin n → F, form D c = 0 ∧ reading d c ≠ 0 := by
  rw [preserves_iff_ker, IsConcreteLE.not_le_iff_exists]
  simp only [LinearMap.mem_ker]
/-- Preserving all old identifications is exactly the condition for one
and only one completed profile to answer the new column on every name. -/
theorem unique_profile (d : Fin n → F) :
    Preserves D d ↔ ∃! z : Space D, ∀ i, comparison D z (name D i) = d i := by
  rw [represented]
  constructor
  · rintro ⟨v,hv⟩
    have h (i : Fin n) : comparison D ((form D).ker.mkQ v) (name D i) = d i := by
      simp only [name, Function.comp_apply, Pi.basisFun_apply]
      change form D v (Pi.single i 1) = d i
      rw [hv, reading_coordinate]
    exact ⟨_,h,fun y hy => (agreement D _ _).mpr (fun i => (hy i).trans (h i).symm)⟩
  · rintro ⟨z,hz,_⟩
    obtain ⟨v,hv⟩ := (form D).ker.mkQ_surjective z
    refine ⟨v,(Pi.basisFun F (Fin n)).ext fun i => ?_⟩
    change comparison D ((form D).ker.mkQ v) (name D i) = reading d ((Pi.basisFun F (Fin n)) i)
    rw [hv,hz,Pi.basisFun_apply,reading_coordinate]
end Otherness.Profiles

#check Otherness.Profiles.in_image
#check Otherness.Profiles.augmented_rank
#check Otherness.Profiles.unique_profile
#print axioms Otherness.Profiles.reading_coordinate
#print axioms Otherness.Profiles.column_entry
#print axioms Otherness.Profiles.preserves_iff_ker
#print axioms Otherness.Profiles.represented
#print axioms Otherness.Profiles.in_image
#print axioms Otherness.Profiles.column_space
#print axioms Otherness.Profiles.augmented_rank
#print axioms Otherness.Profiles.collision
#print axioms Otherness.Profiles.unique_profile

