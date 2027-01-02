import Product.Marked
import Sparse

/-! The sparse lists are the coordinate matrices of d₃ and the marked d₂. -/
namespace Phantom.Product
open Matrix Finset Classical
noncomputable section
variable {Q M S R T : Type}

def pack (p : Word Q M S R) : Vec (Sites Q M S R)
  | .inl (q,s) => p.1 q s
  | .inr (j,r) => p.2 j r

theorem pack_inj : Function.Injective (pack (Q:=Q) (M:=M) (S:=S) (R:=R)) := by
  intro x y h
  apply Prod.ext
  · funext q s
    exact congrFun h (.inl (q,s))
  · funext j r
    exact congrFun h (.inr (j,r))

theorem pack_zero : pack (0 : Word Q M S R) = 0 := by
  funext i
  cases i <;> rfl

variable [Fintype Q] [Fintype M] [Fintype S] [Fintype R]
variable (C : Base S R T) (B : Matrix M Q F) (P : Set Q)

theorem pack_weight (p : Word Q M S R) : wt (pack p) = weight p := by
  simp only [wt, weight, Fintype.sum_sum_type, Fintype.sum_prod_type, pack]
  rfl

theorem pack_pair (z p : Word Q M S R) : pack z ⬝ᵥ pack p = pair z p := by
  simp [pair, dotProduct, Fintype.sum_sum_type, Fintype.sum_prod_type, pack]

omit [Fintype M] in
theorem xrow_boundary (t : Q → Vec R) (i : Sites Q M S R) :
    (∑ qr : Q × R, xrow C B qr i * t qr.1 qr.2) = pack (d₃ C B t) i := by
  rcases i with ⟨q,s⟩ | ⟨j,r⟩
  · rw [Fintype.sum_prod_type, Finset.sum_comm]
    simp [xrow, pack, d₃, mulVec, dotProduct, ite_mul]
  · simp [Fintype.sum_prod_type, xrow, pack, d₃, mix, Finset.sum_apply, ite_mul]

theorem zrow_syndrome (p : Word Q M S R) (i : Zrows Q M S T) :
    zrow C B P i ⬝ᵥ pack p = pack (masked P (d₂ C B p)) i := by
  rcases i with ⟨q,t⟩ | ⟨j,s⟩
  · by_cases hq : q ∈ P
    · simp only [dotProduct, Fintype.sum_sum_type, Fintype.sum_prod_type]
      rw [Finset.sum_comm]
      simp [zrow, hq, masked, pack, d₂, mulVec, dotProduct, ite_mul]
    · simp [dotProduct, Fintype.sum_sum_type, zrow, hq, masked, pack]
  · simp only [dotProduct, Fintype.sum_sum_type, Fintype.sum_prod_type]
    rw [Finset.sum_comm (s := (univ : Finset M))]
    simp [zrow, masked, pack, d₂, mix, Finset.sum_apply, mulVec, dotProduct, ite_mul]

theorem zrow_cycles (hd : ∀ c, B *ᵥ c = 0 → (∀ q ∈ P, c q = 0) → c = 0)
    (p : Word Q M S R) :
    (∀ i, zrow C B P i ⬝ᵥ pack p = 0) ↔ d₂ C B p = 0 := by
  simp_rw [zrow_syndrome]
  rw [← masked_zero_iff C B P hd p]
  exact ⟨fun h => pack_inj ((funext h).trans pack_zero.symm),
    fun h i => congrFun ((congrArg pack h).trans pack_zero) i⟩

theorem wt_le_card (z : Vec S) : wt z ≤ Fintype.card S := by
  rw [← nn_eq]
  exact Finset.card_le_univ _

theorem product_bound {c : Vec Q} (hc : B *ᵥ c = 0) (hne : c ≠ 0)
    {d : ℕ} (hd : ∀ z, ZLogical C B z → d ≤ weight z) :
    Fintype.card Q * d ≤ Fintype.card (Sites Q M S R) := by
  obtain ⟨z,hz,hw⟩ := z_upper C B hc hne
  have h := hd z hz
  rw [hw] at h
  rw [Fintype.card_sum, Fintype.card_prod]
  exact le_trans (Nat.mul_le_mul_left _ (le_trans h (wt_le_card _))) (Nat.le_add_right _ _)

end
end Phantom.Product
