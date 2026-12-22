import Product.Tensor
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dual.Lemmas

/-! The X quotient as an actual linear equivalence. The Z logical condition compares
    with the row space of the displayed syndrome, including when its rows are dependent. -/
namespace Phantom.Product
open Matrix Finset
noncomputable section
variable {Q M S R T : Type} [Fintype Q] [Fintype S] [Fintype R]
variable (C : Base S R T) (B : Matrix M Q F)

theorem mix_smul {I : Type} (a : F) (x : Q → Vec I) :
    mix B (a • x) = a • mix B x := by
  funext j
  simp only [mix, Pi.smul_apply, Finset.smul_sum]
  exact Finset.sum_congr rfl fun q _ => smul_comm _ _ _

def d₂Lin : Word Q M S R →ₗ[F] Word Q M T S where
  toFun := d₂ C B
  map_add' := d₂_add C B
  map_smul' a p := by
    apply Prod.ext
    · funext q
      exact mulVec_smul C.E a (p.1 q)
    · funext j
      simp [d₂, mix_smul, mulVec_smul, smul_add]

def d₃Lin : (Q → Vec R) →ₗ[F] Word Q M S R where
  toFun := d₃ C B
  map_add' x y := by
    refine Prod.ext ?_ (mix_add B x y)
    funext q
    exact mulVec_add _ _ _
  map_smul' a x := by
    refine Prod.ext ?_ (mix_smul B a x)
    funext q
    exact mulVec_smul C.A a (x q)

def boundaryMap : (Q → Vec R) →ₗ[F] LinearMap.ker (d₂Lin C B) :=
  (d₃Lin C B).codRestrict _ (fun t => chain C B t)

def cycleMap : LinearMap.ker (d₂Lin C B) →ₗ[F] LinearMap.ker B.mulVecLin where
  toFun p := ⟨project C p.val, project_cycle C B p.property⟩
  map_add' p p' := Subtype.ext (project_add C p.val p'.val)
  map_smul' a p := by
    apply Subtype.ext
    funext q
    exact dotProduct_smul a C.v (p.val.1 q)

theorem cycleMap_onto : Function.Surjective (cycleMap C B) := by
  intro c
  refine ⟨⟨lift C c.val, lift_cycle C B c.property⟩, ?_⟩
  exact Subtype.ext (project_lift C c.val)

theorem exact_at_cycles :
    LinearMap.range (boundaryMap C B) = LinearMap.ker (cycleMap C B) := by
  ext p
  rw [LinearMap.mem_ker, LinearMap.mem_range]
  constructor
  · rintro ⟨t, rfl⟩
    exact Subtype.ext (project_d₃ C B t)
  · intro h
    obtain ⟨t, ht⟩ := zero_class C B (p := p.val) p.property (congrArg Subtype.val h)
    exact ⟨t, Subtype.ext ht.symm⟩

def quotientEquiv :
    (LinearMap.ker (d₂Lin C B) ⧸ LinearMap.range (boundaryMap C B)) ≃ₗ[F]
      LinearMap.ker B.mulVecLin :=
  (Submodule.quotEquivOfEq _ _ (exact_at_cycles C B)).trans
    ((cycleMap C B).quotKerEquivOfSurjective (cycleMap_onto C B))

theorem quotientEquiv_mk (p : LinearMap.ker (d₂Lin C B)) :
    (quotientEquiv C B (Submodule.Quotient.mk p)).val = project C p.val := by
  rw [quotientEquiv, LinearEquiv.trans_apply, Submodule.quotEquivOfEq_mk,
    LinearMap.quotKerEquivOfSurjective_apply_mk]
  rfl

/-- Every functional on vectors is a dot product, including on empty coordinates. -/
theorem dual_vec (f : Module.Dual F (Vec S)) :
    ∃ z : Vec S, ∀ p, f p = z ⬝ᵥ p := by
  classical
  refine ⟨fun i => f (Pi.single i 1), ?_⟩
  intro p
  have he : p = ∑ i, p i • (Pi.single i 1 : Vec S) := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  calc
    f p = f (∑ i, p i • (Pi.single i 1 : Vec S)) := congrArg f he
    _ = _ := by simp [map_sum, dotProduct, mul_comm]

theorem dual_blocks (f : Module.Dual F (Q → Vec S)) :
    ∃ z : Q → Vec S, ∀ p, f p = ∑ q, z q ⬝ᵥ p q := by
  classical
  choose z hz using (fun q : Q => dual_vec (f.comp (LinearMap.single F (fun _ => Vec S) q)))
  refine ⟨z, ?_⟩
  intro p
  have he : p = ∑ i, (Pi.single i (p i) : Q → Vec S) := by
    funext j
    simp [Finset.sum_apply, Pi.single_apply]
  calc
    f p = f (∑ i, (Pi.single i (p i) : Q → Vec S)) := congrArg f he
    _ = _ := by
      rw [map_sum]
      exact Finset.sum_congr rfl fun q _ => hz q _

variable [Fintype M]

theorem dual_word (f : Module.Dual F (Word Q M S R)) :
    ∃ z : Word Q M S R, ∀ p, f p = pair z p := by
  obtain ⟨x, hx⟩ := dual_blocks (f.comp (LinearMap.inl F (Q → Vec S) (M → Vec R)))
  obtain ⟨y, hy⟩ := dual_blocks (f.comp (LinearMap.inr F (Q → Vec S) (M → Vec R)))
  refine ⟨(x,y), ?_⟩
  rintro ⟨a,b⟩
  change f (a,b) = (∑ q, x q ⬝ᵥ a q) + (∑ j, y j ⬝ᵥ b j)
  rw [← hx, ← hy]
  simp [← map_add]

def pairLin (z : Word Q M S R) : Module.Dual F (Word Q M S R) where
  toFun := pair z
  map_add' := pair_add z
  map_smul' a p := by simp [pair, dotProduct_smul, Finset.mul_sum, mul_add]

theorem rows_iff [Fintype T] (z : Word Q M S R) :
    (∃ w : Word Q M T S, ∀ p, pair z p = pair w (d₂ C B p)) ↔
      ∀ p, d₂ C B p = 0 → pair z p = 0 := by
  constructor
  · rintro ⟨w, hw⟩ p hp
    rw [hw, hp]
    exact (pairLin w).map_zero
  · intro hz
    have ha : pairLin z ∈ LinearMap.range (d₂Lin C B).dualMap := by
      rw [LinearMap.range_dualMap_eq_dualAnnihilator_ker (K := F) (d₂Lin C B), Submodule.mem_dualAnnihilator]
      exact hz
    obtain ⟨g, hg⟩ := ha
    obtain ⟨w, hw⟩ := dual_word g
    refine ⟨w, ?_⟩
    intro p
    change pairLin z p = _
    rw [← hg, LinearMap.dualMap_apply, hw]
    rfl

theorem zlogical_iff_rows [Fintype T] (z : Word Q M S R) :
    ZLogical C B z ↔ (∀ t, pair z (d₃ C B t) = 0) ∧
      ¬ ∃ w : Word Q M T S, ∀ p, pair z p = pair w (d₂ C B p) := by
  rw [rows_iff, ZLogical]
  push Not
  rfl

end
end Phantom.Product
