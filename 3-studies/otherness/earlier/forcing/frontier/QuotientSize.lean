import CountFromContrast
import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
import Mathlib.LinearAlgebra.Matrix.Determinant.Misc

/-! Exact size of the quotient by two closed histories. -/
namespace Obelisk.Frontier
open Obelisk.Grouping Obelisk.Grouping.CountFromContrast Obelisk.Grouping.Orbit
open LinearMap
noncomputable section

theorem size_range (f : Bag →ₗ[ℤ] Bag) :
    Nat.card (Bag ⧸ LinearMap.range f) = (LinearMap.det f).natAbs := by
  by_cases h : LinearMap.det f = 0
  · have bad : LinearMap.ker f ≠ ⊥ := det_eq_zero_iff_ker_ne_bot.mp h
    have inf : Infinite (Bag ⧸ LinearMap.range f) := by
      refine ⟨fun fin => bad ?_⟩
      have same := (Submodule.finiteQuotient_iff (LinearMap.range f)).mp fin
      have r := f.finrank_range_add_finrank_ker
      have k : Module.finrank ℤ (LinearMap.ker f) = 0 := by omega
      have ss := (Module.finrank_eq_zero_iff_of_free ℤ (LinearMap.ker f)).mp k
      exact eq_bot_iff.mpr fun x hx =>
        congrArg Subtype.val (ss.elim (⟨x,hx⟩ : LinearMap.ker f) 0)
    rw [Nat.card_eq_zero_of_infinite,h]
    rfl
  · have inj := LinearMap.ker_eq_bot.mp (of_not_not (mt det_eq_zero_iff_ker_ne_bot.mpr h))
    exact ((LinearMap.range f).natAbs_det_equiv (LinearEquiv.ofInjective f inj)).symm

def columns (z v : Bag) : Matrix (Fin 4) (Fin 4) ℤ :=
  Matrix.of fun i j => ![z i, H z i, v i, H v i] j

def closure (z v : Bag) := LinearMap.range (Matrix.toLin' (columns z v))

theorem mem (z v w : Bag) : w ∈ closure z v ↔
    ∃ r s t u : ℤ, r • z + s • H z + (t • v + u • H v) = w := by
  have val (x : Bag) : Matrix.toLin' (columns z v) x =
      x 0 • z + x 1 • H z + (x 2 • v + x 3 • H v) := by
    funext i
    simp [Matrix.toLin'_apply, Matrix.mulVec,dotProduct,Fin.sum_univ_four,columns]
    ring
  constructor
  · rintro ⟨x,rfl⟩
    exact ⟨_,_,_,_,(val x).symm⟩
  · rintro ⟨r,s,t,u,rfl⟩
    exact ⟨![r,s,t,u],val _⟩

set_option maxHeartbeats 2000000 in
theorem columns_det (z v : Bag) : (columns z v).det = count z v := by
  rw [Matrix.det_succ_row_zero, Fin.sum_univ_four]
  simp [Matrix.det_fin_three,Matrix.submatrix_apply,Fin.succAbove,columns,H,
    count,flipPair,dot_raw]
  ring

theorem quotient_size (z v : Bag) :
    (Nat.card (Bag ⧸ closure z v) : ℤ) = count z v := by
  unfold closure
  rw [size_range,← LinearMap.det_toMatrix',LinearMap.toMatrix'_toLin',columns_det]
  exact Int.natAbs_of_nonneg (nonnegative z v)

theorem infinite_iff (z v : Bag) :
    Infinite (Bag ⧸ closure z v) ↔ count z v = 0 := by
  rw [← quotient_size, Int.natCast_eq_zero]
  constructor
  · intro inf
    exact Nat.card_eq_zero_of_infinite
  · exact fun h => ⟨fun fin => Nat.card_ne_zero.mpr ⟨inferInstance,fin⟩ h⟩

end
end Obelisk.Frontier
#print axioms Obelisk.Frontier.quotient_size
#print axioms Obelisk.Frontier.infinite_iff
