import Incidence
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.FieldTheory.Finiteness

/-! Genuine dual coordinate systems for the recursively defined cubical spaces. -/
noncomputable section
namespace B03a.Gauge
open Module Finset
open scoped Classical
variable {D E : Type} [AddCommGroup D] [Module Bit D] [AddCommGroup E] [Module Bit E]
variable {X : Set D} {Z : Set (Dual Bit D)} {w : D → ℕ}
variable {Y : Set E} {V : Set (Dual Bit E)} {v : E → ℕ}

def dualWt (vec : Set D) (p : Dual Bit D) : ℕ := Nat.card {x // x ∈ vec ∧ p x ≠ 0}

theorem dualWt_proj [FiniteDimensional Bit D] [FiniteDimensional Bit E]
    (data : Set D) (X : Set E) (z : Dual Bit (D × E)) :
    dualWt data (dataZ z) ≤ dualWt (join_sites data X Bit) z := by
  let _ : Finite D := Module.finite_of_finite Bit
  let _ : Finite E := Module.finite_of_finite Bit
  apply Nat.card_le_card_of_injective
    (fun x => ⟨(x.val,0),Or.inl ⟨x.val,x.property.1,rfl⟩,x.property.2⟩)
  intro x y h
  exact Subtype.ext (congrArg Prod.fst (congrArg Subtype.val h))

/-- The two coordinate sets are the paired bases of a single finite binary register. -/
def Based (X : Set D) (Z : Set (Dual Bit D)) (w : D → ℕ) : Prop :=
  ∃ (I : Type) (_ : Fintype I) (b : Basis I Bit D),
    Set.range b = X ∧ Set.range b.coord = Z ∧ ∀ x, wt (b.equivFun x) = w x

theorem Based.join (h : Based X Z w) (g : Based Y V v) :
    Based (join_sites X Y Bit) (both Z V) (fun x => w x.1 + v x.2) := by
  obtain ⟨I,fI,b,rfl,rfl,hb⟩ := h
  obtain ⟨J,fJ,c,rfl,rfl,hc⟩ := g
  refine ⟨I ⊕ J,inferInstance,b.prod c, ?_, ?_, ?_⟩
  · apply Set.Subset.antisymm
    · rintro _ ⟨i|j,rfl⟩
      · exact Or.inl ⟨_,⟨i,rfl⟩,by simp⟩
      · exact Or.inr ⟨_,⟨j,rfl⟩,by simp⟩
    · rintro _ (⟨_,⟨i,rfl⟩,rfl⟩|⟨_,⟨j,rfl⟩,rfl⟩)
      · exact ⟨.inl i,by simp⟩
      · exact ⟨.inr j,by simp⟩
  · apply Set.Subset.antisymm
    · rintro _ ⟨i|j,rfl⟩
      · exact Or.inl ⟨_,⟨i,rfl⟩,rfl⟩
      · exact Or.inr ⟨_,⟨j,rfl⟩,rfl⟩
    · rintro _ (⟨_,⟨i,rfl⟩,rfl⟩|⟨_,⟨j,rfl⟩,rfl⟩)
      · exact ⟨.inl i,rfl⟩
      · exact ⟨.inr j,rfl⟩
  · intro x
    change _ = w x.1 + v x.2
    rw [← hb,← hc]
    simp only [wt,Fintype.sum_sum_type,Basis.equivFun_apply,Basis.prod_repr_inl,
      Basis.prod_repr_inr]
    rfl

theorem based_empty : Based (∅ : Set EmptySpace) ∅ (fun _ => 0) := by
  refine ⟨Empty,inferInstance,Basis.empty EmptySpace,Set.range_eq_empty _,Set.range_eq_empty _,?_⟩
  simp [wt]

theorem based_bit : Based ({1} : Set Bit) {LinearMap.id} ZMod.val := by
  refine ⟨Unit,inferInstance,Basis.singleton Unit Bit,?_,?_,?_⟩
  · simp
  · have he : (Basis.singleton Unit Bit).coord = fun _ => LinearMap.id := by
      funext i
      apply LinearMap.ext
      intro x
      simp
    rw [he]
    simp
  · intro x
    rcases bit_cases x with rfl|rfl <;> simp [wt,Basis.equivFun_apply,ZMod.val_one]

theorem double_chart_units {C : Cube Bit} (G : Chart C) :
    G.double.units = join_sites (join_sites G.units G.units Bit) (Set.range G.point) Bit := by
  apply Set.Subset.antisymm
  · rintro _ ((⟨e,h,rfl⟩|⟨e,h,rfl⟩)|⟨i,rfl⟩)
    · exact Or.inl ⟨_,Or.inl ⟨e,h,rfl⟩,rfl⟩
    · exact Or.inl ⟨_,Or.inr ⟨e,h,rfl⟩,rfl⟩
    · exact Or.inr ⟨_,⟨i,rfl⟩,rfl⟩
  · rintro _ (⟨_,(⟨e,h,rfl⟩|⟨e,h,rfl⟩),rfl⟩|⟨_,⟨i,rfl⟩,rfl⟩)
    · exact Or.inl (Or.inl ⟨e,h,rfl⟩)
    · exact Or.inl (Or.inr ⟨e,h,rfl⟩)
    · exact Or.inr ⟨i,rfl⟩

theorem based_all (r : ℕ) :
    Based (sites r) (cube r).vertex (cube r).w ∧
    Based (chart r).units (cube r).edge (cube r).v := by
  induction r with
  | zero => exact ⟨based_bit,based_empty⟩
  | succ r ih =>
    refine ⟨ih.1.join ih.1, ?_⟩
    rw [chart,double_chart_units,chart_sites]
    exact (ih.2.join ih.2).join ih.1

theorem based_cube (r : ℕ) : Based (chart r).units (cube r).edge (cube r).v :=
  (based_all r).2

theorem based_data {I : Type} [Fintype I] [DecidableEq I] :
    Based (Set.range (fun i : I => Pi.single i (1:Bit) : I → I → Bit))
      (Set.range (fun i : I => LinearMap.proj i)) (wt (I:=I)) := by
  refine ⟨I,inferInstance,Pi.basisFun Bit I, ?_, ?_, ?_⟩
  · congr 1
    funext i
    exact Pi.basisFun_apply _ _ _
  · rfl
  · simp

theorem Physical.based (h : Physical X Z w) : Based X Z w := by
  induction h with
  | empty => exact based_empty
  | cubeAx r => exact based_cube r
  | pair _ _ a b => exact a.join b

theorem support_index {I A : Type} [Fintype I] (f : I → A) (hf : Function.Injective f)
    (g : A → Bit) :
    wt (fun i => g (f i)) = Nat.card {x // x ∈ Set.range f ∧ g x ≠ 0} := by
  let e : {i // g (f i) ≠ 0} ≃ {x // x ∈ Set.range f ∧ g x ≠ 0} :=
    (Equiv.subtypeEquiv (Equiv.ofInjective f hf) (q := fun x => g x.val ≠ 0)
      (fun _ => Iff.rfl)).trans
        (Equiv.subtypeSubtypeEquivSubtypeInter (fun x => x ∈ Set.range f) (fun x => g x ≠ 0))
  rw [← Nat.card_congr e,Nat.card_eq_fintype_card,Fintype.card_subtype]
  simp [wt,Finset.card_filter,ite_not]

theorem dualWt_basis {I : Type} [Fintype I] (b : Basis I Bit D) (z : Dual Bit D) :
    wt (b.dualBasis.equivFun z) = dualWt (Set.range b) z := by
  have he : b.dualBasis.equivFun z = fun i => z (b i) := by
    funext i
    exact b.dualBasis_repr z i
  rw [he]
  exact support_index b b.injective z

theorem pair_basis {I : Type} [Fintype I] (b : Basis I Bit D) (z : Dual Bit D) (x : D) :
    b.dualBasis.equivFun z ⬝ᵥ b.equivFun x = z x := by
  calc
    _ = z (∑ i, b.repr x i • b i) := by
      rw [map_sum]
      simp [dotProduct, Basis.equivFun_apply, Basis.dualBasis_repr, mul_comm]
    _ = _ := by rw [b.sum_repr]

theorem Based.coordinates (h : Based X Z w) :
    ∃ (I : Type) (_ : Fintype I) (b : Basis I Bit D),
      Fintype.card I = finrank Bit D ∧ Set.range b = X ∧ Set.range b.dualBasis = Z ∧
      (∀ x, wt (b.equivFun x) = w x) ∧ (∀ z, wt (b.dualBasis.equivFun z) = dualWt X z) ∧
      ∀ (z : Dual Bit D) (x : D), b.dualBasis.equivFun z ⬝ᵥ b.equivFun x = z x := by
  obtain ⟨I,fI,b,rfl,rfl,hb⟩ := h
  have he : ⇑b.dualBasis = b.coord := by
    funext i
    apply LinearMap.ext
    intro x
    rw [Basis.dualBasis_apply,Basis.coord_apply]
  exact ⟨I,fI,b,(Module.finrank_eq_card_basis b).symm,rfl,congrArg Set.range he,hb,
    dualWt_basis b,pair_basis b⟩

theorem Few.nat_card {A : Type} {n : ℕ} {p : A → Prop} (h : Few n p) :
    Nat.card (Subtype p) ≤ n := by
  obtain ⟨s,hs,he⟩ := h
  let f : Subtype p → s := fun x => ⟨x.val,he _ x.property⟩
  have hf : Function.Injective f := fun _ _ h => Subtype.ext (congrArg (fun y : s => y.val) h)
  exact le_trans (Nat.card_le_card_of_injective f hf) (by simpa using hs)

/-- Express the row and column bounds for the two ordinary binary check matrices.
    An indexed check is a member of the corresponding generator set. -/
theorem Based.sparse_rows (h : Based X Z w) {A : Set D} {B : Set (Dual Bit D)}
    {wx wz dx dz : ℕ}
    (hx : Rect A Z (fun x p => p x ≠ 0) wx dx)
    (hz : Rect B X (fun p x => p x ≠ 0) wz dz) :
    ∃ (I : Type) (_ : Fintype I) (b : Basis I Bit D),
      Fintype.card I = finrank Bit D ∧ Set.range b = X ∧ Set.range b.dualBasis = Z ∧
      (∀ x, wt (b.equivFun x) = w x) ∧ (∀ z, wt (b.dualBasis.equivFun z) = dualWt X z) ∧
      (∀ (z : Dual Bit D) (x : D), b.dualBasis.equivFun z ⬝ᵥ b.equivFun x = z x) ∧
      (∀ x ∈ A, wt (b.equivFun x) ≤ wx) ∧
      (∀ z ∈ B, wt (b.dualBasis.equivFun z) ≤ wz) ∧
      (∀ i, Nat.card {x // x ∈ A ∧ b.equivFun x i ≠ 0} ≤ dx) ∧
      (∀ i, Nat.card {z // z ∈ B ∧ b.dualBasis.equivFun z i ≠ 0} ≤ dz) := by
  obtain ⟨I,fI,b,hcard,rfl,rfl,hw,hv,hp⟩ := h.coordinates
  refine ⟨I,fI,b,hcard,rfl,rfl,hw,hv,hp,?_,?_,?_,?_⟩
  · intro x hxa
    have he : b.equivFun x = fun i => b.dualBasis i x := by
      funext i
      exact (b.dualBasis_apply i x).symm
    rw [he,support_index b.dualBasis b.dualBasis.injective (fun p => p x)]
    exact (hx.row _ hxa).nat_card
  · intro z hzb
    rw [hv]
    exact (hz.row _ hzb).nat_card
  · intro i
    have hu := (hx.col _ (Set.mem_range_self i)).nat_card
    simpa only [Basis.equivFun_apply,Basis.dualBasis_apply] using hu
  · intro i
    have hu := (hz.col _ (Set.mem_range_self i)).nat_card
    simpa only [Basis.equivFun_apply,Basis.dualBasis_repr] using hu

end B03a.Gauge
