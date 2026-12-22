import Batches
import Mathlib.GroupTheory.FiniteAbelian.Basic

/-! At a fixed finitely generated additive group of readings, all finite
translation orbits fit in one finite subgroup after recentering. -/
namespace Forcing.Reconstruction.Copies.Context

theorem finite_torsion (A : Type) [AddCommGroup A] [Module.Finite ℤ A] :
    {d : A | ∃ k : ℕ, 0 < k ∧ k • d = 0}.Finite := by
  let T := Submodule.torsion ℤ A
  let _ : Finite T := Module.finite_of_fg_torsion T (Submodule.torsion_isTorsion ℤ A)
  apply (Set.toFinite (T : Set A)).subset
  rintro d ⟨k,hk,h⟩
  refine (Submodule.mem_torsion_iff _).mpr
    ⟨⟨(k:ℤ),mem_nonZeroDivisors_iff_ne_zero.mpr (by omega)⟩,?_⟩
  change (k:ℤ) • d = 0
  rwa [natCast_zsmul]

end Forcing.Reconstruction.Copies.Context
#print axioms Forcing.Reconstruction.Copies.Context.finite_torsion
