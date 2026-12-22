/-
The conjugation fold of 2 × 2 tables: positive and trace-preserving, but not completely positive.

Agent-written, 2026-11-14, session 783014d6 (REPORT.md, section 4.3). Standalone: imports Mathlib
only, is not part of the repository's Lean build, and adopts nothing. The fold sends a table J to
the even average of J and its transpose; for a Hermitian J the transpose is the complex conjugate,
so in the arrow coordinates the fold keeps (S0, S1, S3) and sets S2 to zero.

What is proved:
* `fold_trace`: the fold keeps the total.
* `fold_posSemidef`: a table with no negative value folds to a table with no negative value.
* `fold_first_not_posSemidef`: applied to the first part of a valid two-part table (the
  unnormalised maximally correlated table), the fold gives a table that is not valid: its form
  takes the value -1 at the antisymmetric pair (0, 1, -1, 0). So the fold is not a channel.
-/
import Mathlib

open Matrix
open scoped ComplexOrder

namespace FoldStateAudit

/-- The conjugation fold: the even average of a table and its transpose. -/
noncomputable def fold (J : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  (1 / 2 : ℂ) • (J + Jᵀ)

theorem fold_trace (J : Matrix (Fin 2) (Fin 2) ℂ) : (fold J).trace = J.trace := by
  simp only [fold, trace_smul, trace_add, trace_transpose, smul_eq_mul]
  ring

theorem half_nonneg_complex : (0 : ℂ) ≤ 1 / 2 := by
  rw [Complex.le_def]
  norm_num

theorem fold_posSemidef {J : Matrix (Fin 2) (Fin 2) ℂ} (hJ : J.PosSemidef) :
    (fold J).PosSemidef :=
  (hJ.add hJ.transpose).smul half_nonneg_complex

/-- The fold applied to the first part of a two-part table `M` (indices `(i, k)` with `i` the
first part): the even average of `M` and its partial transpose on the first part. -/
noncomputable def foldFirst (M : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ) :
    Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ :=
  fun a b => (1 / 2 : ℂ) * (M a b + M (b.1, a.2) (a.1, b.2))

/-- The unnormalised maximally correlated pair: weight 1 on (0, 0) and on (1, 1). -/
def omega : Fin 2 × Fin 2 → ℂ := fun a => if a.1 = a.2 then 1 else 0

/-- The antisymmetric pair (0, 1, -1, 0). -/
def anti : Fin 2 × Fin 2 → ℂ := fun a =>
  if a = (0, 1) then 1 else if a = (1, 0) then -1 else 0

/-- The two-part table `omega omega*`, which has no negative value. -/
def corr : Matrix (Fin 2 × Fin 2) (Fin 2 × Fin 2) ℂ := vecMulVec omega (star omega)

theorem corr_posSemidef : corr.PosSemidef := posSemidef_vecMulVec_self_star omega

/-- The folded two-part table takes the value -1 at the antisymmetric pair. -/
theorem fold_first_form_anti :
    star anti ⬝ᵥ (foldFirst corr *ᵥ anti) = -1 := by
  simp only [foldFirst, corr, omega, anti, dotProduct, mulVec, vecMulVec_apply, Pi.star_apply,
    Fintype.sum_prod_type, Fin.sum_univ_two, Prod.mk.injEq]
  norm_num

theorem fold_first_not_posSemidef : ¬ (foldFirst corr).PosSemidef := by
  intro h
  have h0 := h.dotProduct_mulVec_nonneg anti
  rw [fold_first_form_anti] at h0
  norm_num [Complex.le_def] at h0

/-- Summary: the fold keeps the total and validity of single tables, and is not a channel. -/
theorem fold_positive_not_completely_positive :
    (∀ J : Matrix (Fin 2) (Fin 2) ℂ, (fold J).trace = J.trace) ∧
    (∀ J : Matrix (Fin 2) (Fin 2) ℂ, J.PosSemidef → (fold J).PosSemidef) ∧
    corr.PosSemidef ∧ ¬ (foldFirst corr).PosSemidef :=
  ⟨fold_trace, fun _ hJ => fold_posSemidef hJ, corr_posSemidef, fold_first_not_posSemidef⟩

end FoldStateAudit

#print axioms FoldStateAudit.fold_trace
#print axioms FoldStateAudit.fold_posSemidef
#print axioms FoldStateAudit.corr_posSemidef
#print axioms FoldStateAudit.fold_first_form_anti
#print axioms FoldStateAudit.fold_first_not_posSemidef
#print axioms FoldStateAudit.fold_positive_not_completely_positive
