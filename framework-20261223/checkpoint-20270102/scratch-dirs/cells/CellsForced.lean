import Mathlib
/-! # Step 65: the division into cells is not a new datum (framework session, Dec 26)
Lean 4.15.0, Mathlib v4.15.0. Every finite dimension, every field.
A *cell* is a plane P on which B is nondegenerate (P ⊓ P^⊥ = ⊥); cells are mutually silent.
* `cells_cover`: P and what is silent to it fill the space.
* `other_cell_forced`: any Q that is silent to P and fills the space with P *is* P^⊥.
So once one cell is named, the rest of the space is forced as its complement. Naming a cell
cell by cell, each new pair fixes its plane and the remainder is again forced. -/
open Module LinearMap LinearMap.BilinForm
namespace CellsForced
variable {K V : Type*} [Field K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]
variable {B : LinearMap.BilinForm K V}

theorem cells_cover (hr : B.IsRefl) {P : Submodule K V} (hP : P ⊓ B.orthogonal P = ⊥) :
    P ⊔ B.orthogonal P = ⊤ :=
  ((isCompl_orthogonal_iff_disjoint (B := B) hr (W := P)).2 (disjoint_iff.2 hP)).sup_eq_top

theorem other_cell_forced (hB : B.Nondegenerate) (hr : B.IsRefl) {P Q : Submodule K V}
    (hP : P ⊓ B.orthogonal P = ⊥) (hQ : Q ≤ B.orthogonal P) (hsup : P ⊔ Q = ⊤) :
    Q = B.orthogonal P := by
  apply Submodule.eq_of_le_of_finrank_eq hQ
  have h1 := Submodule.finrank_sup_add_finrank_inf_eq P Q
  have hinf : P ⊓ Q = ⊥ := eq_bot_iff.2 (fun x hx => by
    have : x ∈ P ⊓ B.orthogonal P := ⟨hx.1, hQ hx.2⟩
    rw [hP] at this; exact this)
  rw [hsup, hinf, finrank_top, finrank_bot] at h1
  have h2 := finrank_orthogonal hB hr P
  have h3 := Submodule.finrank_le P
  omega
end CellsForced
#print axioms CellsForced.cells_cover
#print axioms CellsForced.other_cell_forced
