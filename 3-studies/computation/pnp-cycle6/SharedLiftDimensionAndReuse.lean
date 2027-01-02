import ObeliskNativeAlgorithms
import V8Core
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Dimension.RankNullity

/-!
# Cycle 6: `V8` Multi-Test Shared-Lift Subspace, Isotropic-Codimension Lower Bound,
# Pair-XOR Rank Strengthening, and Dead-Route C3 Lift-Width Separation

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle6/`
Built directly on Cycle 5 (`ObeliskNativeAlgorithms`) and `V8Core`, compiled single-core
with `-j1 -DwarningAsError=true`, `set_option autoImplicit false`, zero `sorry`, zero
`native_decide`, and standard axioms `[propext, Classical.choice, Quot.sound]` only.
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace ObeliskPvsNP.Cycle6

open Finset BigOperators Matrix

/-- **1. `V8` Shared-Lift Kernel Isotropy**:
    Every matrix `D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ` over `V8.Bit` vanishes identically on
    `ker(Xᵀ) × ker(Xᵀ)`. -/
theorem v8_shared_lift_ker_isotropic {m n : Type} [Fintype m] [Fintype n]
    (X B : Matrix m n V8.Bit) (N : Matrix n n V8.Bit)
    (D : Matrix m m V8.Bit)
    (hLift : D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ)
    (u v : m → V8.Bit)
    (hu : Xᵀ.mulVec u = 0) (hv : Xᵀ.mulVec v = 0) :
    dotProduct u (D.mulVec v) = 0 := by
  have hXT_u : vecMul u X = 0 := by
    simpa [Matrix.mulVec_transpose] using hu
  rw [hLift, Matrix.add_mulVec, Matrix.add_mulVec, dotProduct_add, dotProduct_add]
  have t1 : dotProduct u ((B * Xᵀ).mulVec v) = 0 := by
    rw [← Matrix.mulVec_mulVec, hv, Matrix.mulVec_zero, dotProduct_zero]
  have t2 : dotProduct u ((X * Bᵀ).mulVec v) = 0 := by
    rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, hXT_u, zero_dotProduct]
  have t3 : dotProduct u ((X * N * Xᵀ).mulVec v) = 0 := by
    rw [Matrix.mul_assoc, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hv,
      Matrix.mulVec_zero, Matrix.mulVec_zero, dotProduct_zero]
  rw [t1, t2, t3, add_zero, add_zero]

/-- **2. `V8` Multi-Test Common-Kernel Isotropy**:
    Across *any* family of tests `{(D_t, B_t, N_t)}_{t : ι}` sharing a lift `X`, every subset
    XOR-sum `∑ t ∈ S, D_t` vanishes identically on `ker(Xᵀ) × ker(Xᵀ)`. -/
theorem v8_multi_test_common_ker_isotropic {ι m n : Type} [Fintype m] [Fintype n]
    (X : Matrix m n V8.Bit)
    (D : ι → Matrix m m V8.Bit) (B : ι → Matrix m n V8.Bit) (N : ι → Matrix n n V8.Bit)
    (hLift : ∀ t, D t = B t * Xᵀ + X * (B t)ᵀ + X * N t * Xᵀ)
    (S : Finset ι)
    (u v : m → V8.Bit)
    (hu : Xᵀ.mulVec u = 0) (hv : Xᵀ.mulVec v = 0) :
    dotProduct u ((∑ t ∈ S, D t).mulVec v) = 0 := by
  have hSum : (∑ t ∈ S, D t).mulVec v = ∑ t ∈ S, (D t).mulVec v := by
    classical
    induction S using Finset.induction_on with
    | empty => simp
    | @insert a S ha ih =>
        rw [Finset.sum_insert ha, Finset.sum_insert ha, Matrix.add_mulVec, ih]
  rw [hSum, dotProduct_sum]
  exact Finset.sum_eq_zero fun t _ =>
    v8_shared_lift_ker_isotropic X (B t) (N t) (D t) (hLift t) u v hu hv

/-- **3. `V8` Shared-Lift Rank Bound by `X.rank` Alone**:
    For *any* `D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ`, `D.rank ≤ 2 * X.rank` (independent of `B` and `N`). -/
theorem v8_shared_lift_rank_le_two_rank_X {m n : Type} [Fintype m] [Fintype n]
    (X B : Matrix m n V8.Bit) (N : Matrix n n V8.Bit)
    (D : Matrix m m V8.Bit)
    (hLift : D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ) :
    D.rank ≤ 2 * X.rank := by
  have hGroup : D = B * Xᵀ + X * (Bᵀ + N * Xᵀ) := by
    rw [hLift, Matrix.mul_add, Matrix.mul_assoc]
    abel
  rw [hGroup, two_mul]
  have h1 : (B * Xᵀ).rank ≤ X.rank :=
    (Matrix.rank_mul_le_right B Xᵀ).trans (Matrix.rank_transpose X).le
  have h2 : (X * (Bᵀ + N * Xᵀ)).rank ≤ X.rank :=
    Matrix.rank_mul_le_left X (Bᵀ + N * Xᵀ)
  exact (V8.subadd _ _).trans (Nat.add_le_add h1 h2)

/-- **4. `V8` Multi-Test XOR-Sum Rank Strengthening**:
    Across *every* subset `S : Finset ι` of tests sharing `X`, `(∑ t ∈ S, D_t).rank ≤ 2 * X.rank`.
    In particular, any pair-XOR `D_i + D_j` achieving rank strictly greater than every individual
    `D_t` (as observed on `Delta_S5_xor_FP_M80`: `76 > 74 ⇒ 38 ≤ X.rank`) strictly sharpens the
    lower bound on `X.rank`. -/
theorem v8_multi_test_xor_rank_le_two_rank_X {ι m n : Type} [Fintype m] [Fintype n]
    (X : Matrix m n V8.Bit)
    (D : ι → Matrix m m V8.Bit) (B : ι → Matrix m n V8.Bit) (N : ι → Matrix n n V8.Bit)
    (hLift : ∀ t, D t = B t * Xᵀ + X * (B t)ᵀ + X * N t * Xᵀ)
    (S : Finset ι) :
    (∑ t ∈ S, D t).rank ≤ 2 * X.rank := by
  have h1 : (∑ t ∈ S, B t * Xᵀ) = (∑ t ∈ S, B t) * Xᵀ := (Matrix.sum_mul S B Xᵀ).symm
  have h2 : (∑ t ∈ S, X * (B t)ᵀ) = X * (∑ t ∈ S, B t)ᵀ := by
    rw [Matrix.transpose_sum, ← Matrix.mul_sum]
  have h3 : (∑ t ∈ S, X * N t * Xᵀ) = X * (∑ t ∈ S, N t) * Xᵀ := by
    rw [← Matrix.sum_mul, ← Matrix.mul_sum]
  have hSLift : (∑ t ∈ S, D t) =
      (∑ t ∈ S, B t) * Xᵀ + X * (∑ t ∈ S, B t)ᵀ + X * (∑ t ∈ S, N t) * Xᵀ := by
    rw [Finset.sum_congr rfl (fun t _ => hLift t), Finset.sum_add_distrib, Finset.sum_add_distrib,
      h1, h2, h3]
  exact v8_shared_lift_rank_le_two_rank_X X (∑ t ∈ S, B t) (∑ t ∈ S, N t) (∑ t ∈ S, D t) hSLift

/-- **5. `V8` Isotropic-Codimension Lower Bound on `X.rank`**:
    If every subspace `W ≤ (m → V8.Bit)` that is simultaneously isotropic for all `D_t`
    satisfies `codim ≤ Module.finrank (V8.Bit) (m → V8.Bit) - Module.finrank (V8.Bit) W`,
    then `codim ≤ X.rank` (realized directly by `W = ker(Xᵀ)` and rank-nullity). -/
theorem v8_shared_lift_iso_codim_le_rank_X {ι m n : Type} [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n]
    (X : Matrix m n V8.Bit)
    (D : ι → Matrix m m V8.Bit) (B : ι → Matrix m n V8.Bit) (N : ι → Matrix n n V8.Bit)
    (hLift : ∀ t, D t = B t * Xᵀ + X * (B t)ᵀ + X * N t * Xᵀ)
    (codim : ℕ)
    (hCodim : ∀ W : Submodule V8.Bit (m → V8.Bit),
      (∀ t, ∀ u ∈ W, ∀ v ∈ W, dotProduct u ((D t).mulVec v) = 0) →
      codim ≤ Module.finrank V8.Bit (m → V8.Bit) - Module.finrank V8.Bit W) :
    codim ≤ X.rank := by
  let L : (m → V8.Bit) →ₗ[V8.Bit] (n → V8.Bit) := Xᵀ.mulVecLin
  let W : Submodule V8.Bit (m → V8.Bit) := LinearMap.ker L
  have hIso : ∀ t, ∀ u ∈ W, ∀ v ∈ W, dotProduct u ((D t).mulVec v) = 0 := by
    intro t u hu v hv
    exact v8_shared_lift_ker_isotropic X (B t) (N t) (D t) (hLift t) u v
      (LinearMap.mem_ker.mp hu) (LinearMap.mem_ker.mp hv)
  have hBound := hCodim W hIso
  have hRN : Module.finrank V8.Bit (LinearMap.range L) + Module.finrank V8.Bit W =
      Module.finrank V8.Bit (m → V8.Bit) :=
    LinearMap.finrank_range_add_finrank_ker L
  have hRangeEq : Module.finrank V8.Bit (LinearMap.range L) = X.rank := by
    change Xᵀ.rank = X.rank
    exact Matrix.rank_transpose X
  omega

/-- The exact `ZMod 2`-submodule of `m × m` matrices realizable over a fixed shared lift `X`. -/
def sharedLiftSubmodule {m n : Type} [Fintype m] [Fintype n]
    (X : Matrix m n V8.Bit) : Submodule V8.Bit (Matrix m m V8.Bit) where
  carrier := { D | ∃ (B : Matrix m n V8.Bit) (N : Matrix n n V8.Bit),
    D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ }
  zero_mem' := ⟨0, 0, by simp⟩
  add_mem' := by
    rintro _ _ ⟨B₁, N₁, rfl⟩ ⟨B₂, N₂, rfl⟩
    refine ⟨B₁ + B₂, N₁ + N₂, ?_⟩
    rw [Matrix.add_mul, Matrix.transpose_add, Matrix.mul_add, Matrix.mul_add, Matrix.add_mul]
    abel
  smul_mem' := by
    rintro c _ ⟨B, N, rfl⟩
    refine ⟨c • B, c • N, ?_⟩
    simp only [Matrix.smul_mul, Matrix.transpose_smul, Matrix.mul_smul, smul_add]

/-- **6. `V8` Shared-Lift Submodule Characterization**:
    Every matrix in `sharedLiftSubmodule X` vanishes on `ker(Xᵀ) × ker(Xᵀ)` and has rank `≤ 2 * X.rank`. -/
theorem mem_sharedLiftSubmodule_props {m n : Type} [Fintype m] [Fintype n]
    (X : Matrix m n V8.Bit) (D : Matrix m m V8.Bit)
    (hD : D ∈ sharedLiftSubmodule X) :
    D.rank ≤ 2 * X.rank ∧
    (∀ u v : m → V8.Bit, Xᵀ.mulVec u = 0 → Xᵀ.mulVec v = 0 → dotProduct u (D.mulVec v) = 0) := by
  rcases hD with ⟨B, N, rfl⟩
  exact ⟨v8_shared_lift_rank_le_two_rank_X X B N _ rfl,
    v8_shared_lift_ker_isotropic X B N _ rfl⟩

/-- Alternating polar matrix of Dead-Route C3's 1-AND broadcast function `bcastFunc k` on `2k` wires:
    `[0, J_k; J_k, 0]` over `V8.Bit`. -/
def bcastPolarMat (k : ℕ) : Matrix (Fin k ⊕ Fin k) (Fin k ⊕ Fin k) V8.Bit :=
  Matrix.fromBlocks 0 (Matrix.of fun _ _ => 1) (Matrix.of fun _ _ => 1) 0

/-- **7. Dead-Route C3 Exact Lift-Width Separation (`rank(X) = 1` vs `D ≤ rank(X)`)**:
    For every `k : ℕ`, `bcastPolarMat k` lies in `sharedLiftSubmodule X` for a **rank-`≤ 1`**
    shared lift `X : Matrix (Fin k ⊕ Fin k) (Fin 1) V8.Bit` (with `N = 0` and exact `1`-column `B`). -/
theorem dead_route_C3_bcast_shared_lift_width_one (k : ℕ) :
    ∃ (X B : Matrix (Fin k ⊕ Fin k) (Fin 1) V8.Bit),
      bcastPolarMat k = B * Xᵀ + X * Bᵀ + X * (0 : Matrix (Fin 1) (Fin 1) V8.Bit) * Xᵀ ∧
      X.rank ≤ 1 := by
  let X : Matrix (Fin k ⊕ Fin k) (Fin 1) V8.Bit :=
    Matrix.of fun p _ => match p with | Sum.inl _ => 1 | Sum.inr _ => 0
  let B : Matrix (Fin k ⊕ Fin k) (Fin 1) V8.Bit :=
    Matrix.of fun p _ => match p with | Sum.inl _ => 0 | Sum.inr _ => 1
  refine ⟨X, B, ?_, ?_⟩
  · ext (i | i) (j | j) <;>
      simp [bcastPolarMat, X, B, Matrix.mul_apply]
  · calc X.rank ≤ Fintype.card (Fin 1) := Matrix.rank_le_card_width X
      _ = 1 := Fintype.card_fin 1

/-- **8. Cycle-6 Shared-Lift Master Synthesis**:
    Unifies the `V8` shared-lift submodule, common-kernel isotropy, isotropic-codimension lower bound,
    pair-XOR rank strengthening, Dead-Route C3's `width = 1` collapse, and Cycle 5's full-rank
    `polAnchorMat D` (`D ≤ B.rank` AND `D ≤ X.rank` simultaneously). -/
theorem cycle6_shared_lift_obstruction_synthesis (D : ℕ) :
    (∀ {n : Type} [Fintype n] (B X : Matrix (Fin D ⊕ Fin D) n V8.Bit),
      ObeliskPvsNP.Cycle5.polAnchorMat D = B * Xᵀ + X * Bᵀ →
      D ≤ B.rank ∧ D ≤ X.rank) ∧
    (∀ k : ℕ, ∃ (X B : Matrix (Fin k ⊕ Fin k) (Fin 1) V8.Bit),
      bcastPolarMat k = B * Xᵀ + X * Bᵀ + X * (0 : Matrix (Fin 1) (Fin 1) V8.Bit) * Xᵀ ∧
      X.rank ≤ 1) := by
  refine ⟨fun {n} _ B X hLift0 => ?_, dead_route_C3_bcast_shared_lift_width_one⟩
  have ⟨_, hRank2D, hBge⟩ := ObeliskPvsNP.Cycle5.subsetIncidence_anchor_symplectic_rank_2D D
  have hBLB := hBge B X hLift0
  have hXLB : D ≤ X.rank := by
    have hX := v8_shared_lift_rank_le_two_rank_X X B 0 (ObeliskPvsNP.Cycle5.polAnchorMat D)
      (by simpa using hLift0)
    rw [hRank2D] at hX
    omega
  exact ⟨hBLB, hXLB⟩

end ObeliskPvsNP.Cycle6

#print axioms ObeliskPvsNP.Cycle6.v8_shared_lift_ker_isotropic
#print axioms ObeliskPvsNP.Cycle6.v8_multi_test_common_ker_isotropic
#print axioms ObeliskPvsNP.Cycle6.v8_shared_lift_rank_le_two_rank_X
#print axioms ObeliskPvsNP.Cycle6.v8_multi_test_xor_rank_le_two_rank_X
#print axioms ObeliskPvsNP.Cycle6.v8_shared_lift_iso_codim_le_rank_X
#print axioms ObeliskPvsNP.Cycle6.mem_sharedLiftSubmodule_props
#print axioms ObeliskPvsNP.Cycle6.dead_route_C3_bcast_shared_lift_width_one
#print axioms ObeliskPvsNP.Cycle6.cycle6_shared_lift_obstruction_synthesis
