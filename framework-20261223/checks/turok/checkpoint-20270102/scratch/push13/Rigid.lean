import Tower
/-! # Zero slack: why a minimal memory cannot be changed a little

`K` is the table of a tower (ways to make a state × ways it decays). A direction `v` with `K v = 0` is one the tower
does not have. A change `M` must not be negative there. -/
open Matrix
open scoped ComplexOrder
namespace GhostParity
variable {m : Type*} [Fintype m] [DecidableEq m]

omit [DecidableEq m] in
/-- On a direction the tower does not have, the change is all that counts. -/
theorem change_shows_on_null {K M : Matrix m m ℝ} {v : m → ℝ} (hv : K *ᵥ v = 0) (e : ℝ) :
    v ⬝ᵥ ((K + e • M) *ᵥ v) = e * (v ⬝ᵥ (M *ᵥ v)) := by
  rw [add_mulVec, dotProduct_add, hv, dotProduct_zero, zero_add, smul_mulVec, dotProduct_smul, smul_eq_mul]

omit [DecidableEq m] in
/-- **No slack in either direction.** If the change is negative on one missing direction and positive on another,
then every nonzero amount of it, of either sign, gives a state of negative length. -/
theorem no_slack {K M : Matrix m m ℝ} {v w : m → ℝ} (hv : K *ᵥ v = 0) (hw : K *ᵥ w = 0)
    (h1 : v ⬝ᵥ (M *ᵥ v) < 0) (h2 : 0 < w ⬝ᵥ (M *ᵥ w)) {e : ℝ} (he : e ≠ 0) :
    ∃ x, x ⬝ᵥ ((K + e • M) *ᵥ x) < 0 := by
  rcases lt_or_gt_of_ne he with h | h
  · exact ⟨w, by rw [change_shows_on_null hw]; exact mul_neg_of_neg_of_pos h h2⟩
  · exact ⟨v, by rw [change_shows_on_null hv]; exact mul_neg_of_pos_of_neg h h1⟩

omit [DecidableEq m] in
/-- **The certificate.** Let `N` hold the missing directions and `ρ = LᵀL` a weight on them. If the change averages to zero
under `ρ`, and is not negative on any missing direction, then it does nothing on the directions that `ρ` weighs. -/
theorem certificate {R : Matrix m m ℝ} (hR : R.PosSemidef) {L : Matrix m m ℝ} (hav : trace (L * R * Lᵀ) = 0) :
    L * R * Lᵀ = 0 := by
  have h : (L * R * Lᴴ).PosSemidef := hR.mul_mul_conjTranspose_same L
  rw [conjTranspose_eq_transpose_of_trivial] at h
  exact h.trace_eq_zero_iff.1 hav

/-- With a weight that misses nothing (`L` invertible), the change does nothing at all. -/
theorem certificate_full {R : Matrix m m ℝ} (hR : R.PosSemidef) {L : Matrix m m ℝ} (hL : IsUnit L)
    (hav : trace (L * R * Lᵀ) = 0) : R = 0 := by
  have h := certificate hR hav
  have hd := (Matrix.isUnit_iff_isUnit_det _).1 hL
  have hdt : IsUnit (Lᵀ).det := by rwa [det_transpose]
  have h2 : L⁻¹ * (L * R * Lᵀ) * (Lᵀ)⁻¹ = R := by
    rw [Matrix.mul_assoc L, Matrix.nonsing_inv_mul_cancel_left _ _ hd, Matrix.mul_nonsing_inv_cancel_right _ _ hdt]
  rw [← h2, h]; simp
end GhostParity
#print axioms GhostParity.no_slack
#print axioms GhostParity.certificate_full
