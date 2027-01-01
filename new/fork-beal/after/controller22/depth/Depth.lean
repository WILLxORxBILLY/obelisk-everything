import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.Tactic.Ring

/- Report 22. V is the bank modulo which translated products are affine in
   the shift coefficients. D spans the simultaneous demands. -/
set_option autoImplicit false

namespace Controller22.Depth

open Module Submodule

variable {F E I J : Type} [Field F] [AddCommGroup E] [Module F E]
variable {V D : Submodule F E} {T : I → E}

/-- A dual separator is both necessary and sufficient for inconsistency
    of the reduced linear system. E can itself be a stack of vectors. -/
theorem separator_iff (b : E) (P : J → E) :
    b ∉ span F (Set.range P) ↔
      ∃ z : E →ₗ[F] F, z b ≠ 0 ∧ ∀ j, z (P j) = 0 := by
  constructor
  · intro h
    obtain ⟨z, nz, hz⟩ := exists_dual_map_eq_bot_of_notMem h inferInstance
    refine ⟨z, nz, fun j => ?_⟩
    apply (mem_bot F).mp
    rw [← hz]
    exact mem_map_of_mem (subset_span (Set.mem_range_self j))
  · rintro ⟨z, nz, hz⟩ hb
    have inc : span F (Set.range P) ≤ LinearMap.ker z :=
      span_le.mpr (Set.range_subset_iff.mpr fun j => LinearMap.mem_ker.mpr (hz j))
    exact nz (LinearMap.mem_ker.mp (inc hb))

section Finite
variable [FiniteDimensional F E] [Fintype I]

theorem rank_cap (V : Submodule F E) (T : I → E) :
    finrank F (V ⊔ span F (Set.range T) : Submodule F E) ≤
      finrank F V + Fintype.card I := by
  have h : finrank F (span F (Set.range T)) ≤ Fintype.card I := finrank_range_le_card T
  exact (finrank_add_le_finrank_add_finrank _ _).trans (Nat.add_le_add_left h _)

/-- When all slots are needed, any covering family spans exactly the target
    modulo the bank. This even covers a rank *lower* bound on the demand. -/
theorem squeeze
    (h : Fintype.card I ≤ finrank F (V ⊔ D : Submodule F E) - finrank F V)
    (w : D ≤ V ⊔ span F (Set.range T)) :
    V ⊔ D = V ⊔ span F (Set.range T) := by
  apply Submodule.eq_of_le_of_finrank_le (sup_le le_sup_left w)
  have u := finrank_mono (le_sup_left : V ≤ V ⊔ D)
  have b := rank_cap V T
  omega

theorem individual
    (h : Fintype.card I ≤ finrank F (V ⊔ D : Submodule F E) - finrank F V)
    (w : D ≤ V ⊔ span F (Set.range T)) (i : I) : T i ∈ V ⊔ D := by
  rw [squeeze h w]
  exact (le_sup_right : span F (Set.range T) ≤ V ⊔ span F (Set.range T))
    (subset_span (Set.mem_range_self i))

variable [Fintype J]

/-- The four residual equations in the controller application.
    The same unknown vector is used in every equation. -/
theorem affine_required
    (h : Fintype.card I ≤ finrank F (V ⊔ D : Submodule F E) - finrank F V)
    (w : D ≤ V ⊔ span F (Set.range T))
    (b : I → E) (L : I → J → E) (q : J → F)
    (lin : ∀ i, T i - (b i + ∑ j, q j • L i j) ∈ V) (i : I) :
    b i + ∑ j, q j • L i j ∈ V ⊔ D := by
  have p := (V ⊔ D : Submodule F E).sub_mem (individual h w i)
    ((le_sup_left : V ≤ V ⊔ D) (lin i))
  rwa [sub_sub_cancel] at p

/-- Any linear residual projection that vanishes on the joint span suffices.
    Its kernel may strictly contain the joint span. -/
theorem reduced_obstruction {A : Type} [AddCommGroup A] [Module F A]
    (h : Fintype.card I ≤ finrank F (V ⊔ D : Submodule F E) - finrank F V)
    (b : I → E) (L : I → J → E)
    (proj : E →ₗ[F] A) (kill : V ⊔ D ≤ LinearMap.ker proj)
    (fail : (fun i => proj (b i)) ∉ span F (Set.range fun j i => proj (L i j)))
    (q : J → F)
    (lin : ∀ i, T i - (b i + ∑ j, q j • L i j) ∈ V) :
    ¬ D ≤ V ⊔ span F (Set.range T) := by
  intro w
  apply fail
  apply (mem_span_range_iff_exists_fun F).mpr
  refine ⟨fun j => -q j, ?_⟩
  funext i
  have e := LinearMap.mem_ker.mp (kill (affine_required h w b L q lin i))
  simp only [map_add, map_sum, map_smul] at e
  simp only [Finset.sum_apply, Pi.neg_apply, Pi.smul_apply, neg_smul, Finset.sum_neg_distrib]
  exact neg_eq_iff_add_eq_zero.mpr ((add_comm _ _).trans e)

/-- If the candidate slots also have full relative rank and the residual
    projection is faithful, passing the projected equations suffices for
    span coverage. This deals with the bank V, which may be a relaxation
    of the signals available to an actual executable program. -/
theorem cover_iff {A : Type} [AddCommGroup A] [Module F A]
    (demand : finrank F (V ⊔ D : Submodule F E) - finrank F V = Fintype.card I)
    (full : Fintype.card I ≤
      finrank F (V ⊔ span F (Set.range T) : Submodule F E) - finrank F V)
    (b : I → E) (L : I → J → E)
    (proj : E →ₗ[F] A) (faithful : V ⊔ D = LinearMap.ker proj)
    (q : J → F)
    (lin : ∀ i, T i - (b i + ∑ j, q j • L i j) ∈ V) :
    D ≤ V ⊔ span F (Set.range T) ↔
      ∀ i, proj (b i) + ∑ j, q j • proj (L i j) = 0 := by
  constructor
  · intro w i
    have e := LinearMap.mem_ker.mp
      (faithful.le (affine_required demand.ge w b L q lin i))
    simpa only [map_add, map_sum, map_smul] using e
  · intro passed
    have inc : span F (Set.range T) ≤ V ⊔ D := by
      apply span_le.mpr
      apply Set.range_subset_iff.mpr
      intro i
      have y : b i + ∑ j, q j • L i j ∈ V ⊔ D := by
        rw [faithful]
        apply LinearMap.mem_ker.mpr
        simpa only [map_add, map_sum, map_smul] using passed i
      have e := (V ⊔ D : Submodule F E).add_mem
        ((le_sup_left : V ≤ V ⊔ D) (lin i)) y
      rwa [sub_add_cancel] at e
    have eq : V ⊔ span F (Set.range T) = V ⊔ D := by
      apply Submodule.eq_of_le_of_finrank_le (sup_le le_sup_left inc)
      have u := finrank_mono (le_sup_left : V ≤ V ⊔ span F (Set.range T))
      omega
    rw [eq]
    exact le_sup_right

/-- A single dual contradiction rules out every assignment of shared
    coefficients q. The residual may depend arbitrarily on q inside V. -/
theorem dual_obstruction
    (h : Fintype.card I ≤ finrank F (V ⊔ D : Submodule F E) - finrank F V)
    (b : I → E) (L : I → J → E) (z : I → E →ₗ[F] F)
    (kill : ∀ i x, x ∈ V ⊔ D → z i x = 0)
    (shifts : ∀ j, ∑ i, z i (L i j) = 0)
    (constant : ∑ i, z i (b i) ≠ 0)
    (q : J → F)
    (lin : ∀ i, T i - (b i + ∑ j, q j • L i j) ∈ V) :
    ¬ D ≤ V ⊔ span F (Set.range T) := by
  intro w
  have zero : ∑ i, z i (b i + ∑ j, q j • L i j) = 0 := by
    apply Finset.sum_eq_zero
    intro i _
    exact kill i _ (affine_required h w b L q lin i)
  simp only [map_add, map_sum, map_smul, smul_eq_mul, Finset.sum_add_distrib] at zero
  have low : (∑ i, ∑ j, q j * z i (L i j)) = 0 := by
    rw [Finset.sum_comm]
    apply Finset.sum_eq_zero
    intro j _
    rw [← Finset.mul_sum, shifts j, mul_zero]
  rw [low, add_zero] at zero
  exact constant zero

end Finite

/-- In a commutative column algebra, dropping all terms with at least two
    shifts is sound given their membership in the bank. -/
theorem cubic_translation {A : Type} [CommRing A] [Algebra F A]
    (U : Submodule F A) (x y z a b c : A)
    (p : a * b * z ∈ U) (q : a * c * y ∈ U) (r : b * c * x ∈ U)
    (s : a * b * c ∈ U) :
    (x + a) * (y + b) * (z + c) -
      (x * y * z + (a * (y * z) + b * (x * z) + c * (x * y))) ∈ U := by
  have e : (x + a) * (y + b) * (z + c) -
      (x * y * z + (a * (y * z) + b * (x * z) + c * (x * y))) =
        a * b * z + a * c * y + b * c * x + a * b * c := by ring
  rw [e]
  exact U.add_mem (U.add_mem (U.add_mem p q) r) s

#print axioms separator_iff
#print axioms affine_required
#print axioms reduced_obstruction
#print axioms cover_iff
#print axioms rank_cap
#print axioms squeeze
#print axioms individual
#print axioms dual_obstruction
#print axioms cubic_translation

end Controller22.Depth
