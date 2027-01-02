import Rank
import Mathlib.Analysis.Matrix.Order
import Mathlib.Analysis.InnerProductSpace.GramMatrix

open Matrix
open scoped Matrix ComplexOrder MatrixOrder
noncomputable section
/-! The minimum row dimension of a positive Gram factor equals its rank. The rectangular construction uses an orthonormal basis of the column span. -/
namespace SharedLoop
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- k is the number of rows of a simultaneous Gram factor. -/
def Carries (G : Sq n) (k : Nat) : Prop := ∃ W : Matrix (Fin k) n ℂ, Wᴴ * W = G

omit [DecidableEq n] in
theorem carry_bound {G : Sq n} {k : Nat} (h : Carries G k) :
    G.PosSemidef ∧ G.rank ≤ k := by
  obtain ⟨W,rfl⟩ := h
  refine ⟨posSemidef_conjTranspose_mul_self _,?_⟩
  rw [rank_conjTranspose_mul_self]
  simpa using W.rank_le_card_height

theorem least_factor {G : Sq n} (hg : G.PosSemidef) : Carries G G.rank := by
  obtain ⟨A,hA⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp hg.nonneg
  rw [Matrix.star_eq_conjTranspose] at hA
  let v : n → EuclideanSpace ℂ n := fun j => WithLp.toLp 2 (A.col j)
  let S := Submodule.span ℂ (Set.range v)
  let w : n → S := fun j => ⟨v j,Submodule.subset_span ⟨j,rfl⟩⟩
  have hd : G.rank = Module.finrank ℂ S := by
    rw [hA,rank_conjTranspose_mul_self,rank_eq_finrank_span_cols]
    let e := WithLp.linearEquiv 2 ℂ (n → ℂ)
    rw [← e.finrank_map_eq S]
    unfold S
    rw [Submodule.map_span, ← Set.range_comp]
    rfl
  have eq : Matrix.gram ℂ w = G := by
    rw [hA]
    ext i j
    rw [Matrix.gram_apply]
    change inner ℂ (v i) (v j) = _
    rw [EuclideanSpace.inner_eq_star_dotProduct,dotProduct_comm]
    rfl
  rw [hd]
  let U := stdOrthonormalBasis ℂ S
  refine ⟨Matrix.of fun i j => U.repr (w j) i,?_⟩
  exact (Matrix.gram_eq_conjTranspose_mul U w).symm.trans eq

theorem shared_carrier {a b c : ℝ} (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c) :
    (∃ k, Carries (gram a b c H) k) ↔ threshold a b c • (1 : Sq n) ≤ herm H := by
  rw [Matrix.le_iff, ← positive_iff H hu ha ha' hb hc]
  exact ⟨fun ⟨_,h⟩ => (carry_bound h).1,fun h => ⟨_,least_factor h⟩⟩

theorem minimum_carrier {a b c : ℝ} (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c)
    (h : threshold a b c • (1 : Sq n) ≤ herm H) :
    IsLeast {k | Carries (gram a b c H) k} (2 * Fintype.card n + (residual a b c H).rank) := by
  rw [← rank_formula H hu ha ha' hb hc]
  have hg := (positive_iff H hu ha ha' hb hc).mpr (Matrix.le_iff.mp h)
  exact ⟨least_factor hg,fun _ hk => (carry_bound hk).2⟩


omit [Fintype n] in
/-- Split any simultaneous factor into three matrices with orthonormal columns.
The last off-diagonal condition is stated in the upper-right block. -/
theorem split_factor {a b c : ℝ} {H : Sq n} {k : Nat} (h : Carries (gram a b c H) k) :
    ∃ U V W : Matrix (Fin k) n ℂ,
      Uᴴ * U = 1 ∧ Vᴴ * V = 1 ∧ Wᴴ * W = 1 ∧
      Uᴴ * V = a • (1 : Sq n) ∧ Vᴴ * W = b • (1 : Sq n) ∧ Uᴴ * W = c • Hᴴ := by
  obtain ⟨Q,hQ⟩ := h
  let i₁ : n → n ⊕ n ⊕ n := Sum.inl
  let i₂ : n → n ⊕ n ⊕ n := fun i => .inr (.inl i)
  let i₃ : n → n ⊕ n ⊕ n := fun i => .inr (.inr i)
  refine ⟨Q.submatrix id i₁,Q.submatrix id i₂,Q.submatrix id i₃,?_,?_,?_,?_,?_,?_⟩
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₁ i) (i₁ j)) hQ
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₂ i) (i₂ j)) hQ
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₃ i) (i₃ j)) hQ
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₁ i) (i₂ j)) hQ
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₂ i) (i₃ j)) hQ
  · ext i j; exact congrArg (fun A : Sq (n ⊕ n ⊕ n) => A (i₁ i) (i₃ j)) hQ


#print axioms carry_bound
#print axioms least_factor
#print axioms shared_carrier
#print axioms minimum_carrier
#print axioms split_factor
end SharedLoop
