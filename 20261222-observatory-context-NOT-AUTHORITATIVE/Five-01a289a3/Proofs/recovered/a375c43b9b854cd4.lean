import Phase

open Matrix
open scoped Matrix ComplexOrder
noncomputable section
/-! A block LDU decomposition preserves rank. The range of a block diagonal matrix splits as a product of the ranges of the diagonal blocks. -/
namespace SharedLoop
variable {n m : Type*} [Fintype n] [Fintype m]

theorem diag_range (A : Sq m) (D : Sq n) (x : m ⊕ n → ℂ) :
    x ∈ LinearMap.range (fromBlocks A 0 0 D).mulVecLin ↔
      x ∘ Sum.inl ∈ LinearMap.range A.mulVecLin ∧
      x ∘ Sum.inr ∈ LinearMap.range D.mulVecLin := by
  constructor
  · rintro ⟨y,rfl⟩
    refine ⟨⟨y ∘ Sum.inl,?_⟩,⟨y ∘ Sum.inr,?_⟩⟩ <;>
      simp only [mulVecLin_apply,fromBlocks_mulVec,zero_mulVec,zero_add,add_zero] <;> rfl
  · rintro ⟨⟨y,hy⟩,⟨z,hz⟩⟩
    refine ⟨Sum.elim y z,?_⟩
    rw [mulVecLin_apply,fromBlocks_mulVec,zero_mulVec,zero_mulVec,add_zero,zero_add]
    change Sum.elim (A.mulVecLin y) (D.mulVecLin z) = x
    rw [hy,hz]
    funext i
    cases i <;> rfl

def diag_equiv (A : Sq m) (D : Sq n) :
    LinearMap.range (fromBlocks A 0 0 D).mulVecLin ≃ₗ[ℂ]
      (LinearMap.range A.mulVecLin × LinearMap.range D.mulVecLin) where
  toFun x := (⟨x.val ∘ Sum.inl,((diag_range _ _ _).mp x.property).1⟩,
              ⟨x.val ∘ Sum.inr,((diag_range _ _ _).mp x.property).2⟩)
  invFun t := ⟨Sum.elim t.1.val t.2.val,(diag_range A D _).mpr ⟨t.1.property,t.2.property⟩⟩
  left_inv x := by
    apply Subtype.ext
    funext i
    cases i <;> rfl
  right_inv t := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem rank_diag (A : Sq m) (D : Sq n) :
    (fromBlocks A 0 0 D).rank = A.rank + D.rank :=
  (diag_equiv A D).finrank_eq.trans Module.finrank_prod

variable [DecidableEq m] [DecidableEq n]

theorem rank_pivot (A : Sq m) (B : Matrix m n ℂ) (D : Sq n) (hp : A.PosDef) :
    (fromBlocks A B Bᴴ D).rank = Fintype.card m + (D - Bᴴ * A⁻¹ * B).rank := by
  let _ := hp.isUnit.invertible
  rw [fromBlocks_eq_of_invertible₁₁, Matrix.rank_mul_eq_left_of_det_ne_zero,
    Matrix.rank_mul_eq_right_of_det_ne_zero, rank_diag, rank_of_isUnit A hp.isUnit,
    Matrix.invOf_eq_nonsing_inv]
  all_goals simp

omit [DecidableEq n] in
theorem rank_real_smul (A : Sq n) {r : ℝ} (hr : 0 < r) :
    (r • A).rank = A.rank := by
  have hc : (r : ℂ) ≠ 0 := by exact_mod_cast hr.ne'
  have eq : r • A = (r : ℂ) • A := by
    ext i j
    exact Complex.real_smul
  rw [eq, rank_smul_of_mem_nonZeroDivisors _ (mem_nonZeroDivisors_of_ne_zero hc)]

theorem rank_formula {a b c : ℝ} (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c) :
    (gram a b c H).rank = 2 * Fintype.card n + (residual a b c H).rank := by
  have hd : 0 < 1-a^2 := by nlinarith
  have hp : 0 < 2*a*b*c := by positivity
  have pd := positive_identity (n := n) hd
  unfold gram
  rw [rank_pivot _ _ _ Matrix.PosDef.one, first_formula _ _ _ _ hu, first, rank_pivot _ _ _ pd]
  change Fintype.card n + (Fintype.card n + (last a b c H).rank) = _
  rw [← rank_real_smul _ hd, last_formula _ _ _ _ hu hd hp, rank_real_smul _ hp]
  omega


#print axioms diag_range
#print axioms rank_diag
#print axioms rank_pivot
#print axioms rank_real_smul
#print axioms rank_formula
end SharedLoop
