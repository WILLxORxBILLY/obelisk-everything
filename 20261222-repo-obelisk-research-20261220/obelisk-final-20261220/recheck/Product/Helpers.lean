import Product.Normalize

namespace Phantom.Product
open Matrix Finset
variable {S R T : Type} [Fintype S] [Fintype R]
variable (C : Base S R T)

include C in
theorem base_size : Fintype.card R ≤ Fintype.card S := by
  simpa [Module.finrank_pi] using
    (Matrix.mulVec_injective_iff.mp C.inj).fintype_card_le_finrank

theorem base_long {d : ℕ} (hb : BaseDZ C d) : d ≤ Fintype.card S :=
  le_trans (hb C.v C.vA (by rw [C.vu]; exact one_ne_zero)) (wt_le_card _)

end Phantom.Product
