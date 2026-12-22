import Mathlib
import ObeliskV6.Analysis.Information.SystemOMultiplicity
import ObeliskV6.Analysis.Information.PauliAreaLawN
import ObeliskV6.Analysis.Information.VonNeumannOneBit

/-!
# General System O orthogonal normal form, `O2` reciprocity law, and Pauli spectral entropy

Mathlib (`ObeliskV6.Analysis.Information`). Completes the two finite-dimensional operator and
spectral-entropy theorems extending `SystemOMultiplicity`, `VonNeumannOneBit`, and `PauliAreaLawN`:

1. **General System O orthogonal normal form and full commutant (`systemO_even_card`,
   `systemO_orthogonal_normal_form`, `systemO_commutant_iff`):**
   For **every** finite index type `ι` and every pair of real symmetric involutions
   `U, V : Matrix ι ι ℝ` (`Uᵀ = U`, `Vᵀ = V`, `U * U = 1`, `V * V = 1`) satisfying
   `U * V + V * U = 0`, `Fintype.card ι` is even (`= 2 * m`) and there exists an orthogonal
   equivalence `Q : Matrix ι (Fin 2 × Fin m) ℝ` (`Qᵀ * Q = 1` and `Q * Qᵀ = 1`) conjugating
   `(U, V)` simultaneously to `(blockZ m, blockX m) = (Z ⊗ I_m, X ⊗ I_m)`. Consequently, an
   operator `M : Matrix ι ι ℝ` commutes with both `U` and `V` if and only if
   `M = Q * multOp D * Qᵀ` for a unique `D : Matrix (Fin m) (Fin m) ℝ`.
2. **Operational `O2` reciprocity equivalence (`systemO_sector_compression_iff_anticomm_kappa`,
   `systemO_O2_prob_iff_anticomm_kappa`):**
   For `U * U = 1` with outcome projectors `P₊ = (1/2) • (1 + U)` and `P₋ = (1/2) • (1 − U)`,
   the sector compressions satisfy `P₊ * V * P₊ = κ • P₊ ∧ P₋ * V * P₋ = (-κ) • P₋` if and only if
   `U * V + V * U = (2 * κ) • 1`. For symmetric `U, V` (`V = 2 Q₊ − 1`), this holds if and only if
   every vector `x` in the `+` outcome subspace (`P₊ *ᵥ x = x`) has transition weight
   `x ⬝ᵥ (Q₊ *ᵥ x) = ((1 + κ) / 2) * (x ⬝ᵥ x)` and every vector `y` in the `−` outcome subspace
   (`P₋ *ᵥ y = y`) has `y ⬝ᵥ ((1 - Q₊) *ᵥ y) = ((1 + κ) / 2) * (y ⬝ᵥ y)`.
3. **All-`n` complex Pauli stabiliser spectral von Neumann entropy
   (`vnEntropyC_eq_neg_log_of_scaled_idem`, `pauliAreaLaw_vonNeumann_entropy_eq`):**
   For **every** `n : ℕ`, every Lagrangian subspace `L ≤ V n` (`dim L = n`), every
   `S : SignedStabiliser n L`, and every subset `A : Finset (Fin n)`, the reduced state
   `ρ_A = partialTrace n A (proj S.rep)` is automatically Hermitian and has exact complex spectral
   von Neumann entropy
   `vnEntropyC = ((A.card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n A) : ℝ)) * Real.log 2`,
   matching `((Aᶜ).card - Module.finrank (ZMod 2) ↥(L ⊓ U n (Aᶜ))) * Real.log 2`.

**Reading:** finite-dimensional real symmetric operator algebra `Matrix ι ι ℝ` and `n`-mode
complex Pauli tensor space `Matrix (Fin n → Bool) (Fin n → Bool) ℂ` with spectral von Neumann
entropy `∑ k, -λ_k log λ_k`.
-/

set_option linter.unusedSimpArgs false

namespace ObeliskV6.Analysis.Information.SystemONormalForm

open Matrix BigOperators
open ObeliskV6.Analysis.Information.SystemOMultiplicity
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open ObeliskV6.Analysis.Information.VonNeumannOneBit

noncomputable section

/-! ## 1. Operational `O2` reciprocity equivalence `U V + V U = 2 κ I` -/

/-- **Algebraic `O2` reciprocity equivalence:** for any involution `U` (`U * U = 1`) and matrix `V`
over `ℝ`, the two sector compressions satisfy `P₊ V P₊ = κ P₊` and `P₋ V P₋ = -κ P₋`
(`P_± = (1/2) • (1 ± U)`) **if and only if** `U * V + V * U = (2 * κ) • 1`. -/
theorem systemO_sector_compression_iff_anticomm_kappa
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U V : Matrix ι ι ℝ) (hU : U * U = 1) (κ : ℝ) :
    let Pp : Matrix ι ι ℝ := ((1 : ℝ) / 2) • (1 + U)
    let Pm : Matrix ι ι ℝ := ((1 : ℝ) / 2) • (1 - U)
    (Pp * V * Pp = κ • Pp ∧ Pm * V * Pm = (-κ) • Pm) ↔
      U * V + V * U = (2 * κ) • (1 : Matrix ι ι ℝ) := by
  intro Pp Pm
  constructor
  · rintro ⟨hp, hm⟩
    have hdiff : (4 : ℝ) • (Pp * V * Pp - Pm * V * Pm) = (2 : ℝ) • (U * V + V * U) := by
      dsimp only [Pp, Pm]
      have h1 : (((1 : ℝ) / 2) • (1 + U)) * V * (((1 : ℝ) / 2) • (1 + U)) =
          ((1 : ℝ) / 4) • ((1 + U) * V * (1 + U)) := by
        rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul]; norm_num
      have h2 : (((1 : ℝ) / 2) • (1 - U)) * V * (((1 : ℝ) / 2) • (1 - U)) =
          ((1 : ℝ) / 4) • ((1 - U) * V * (1 - U)) := by
        rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul]; norm_num
      rw [h1, h2, ← smul_sub, smul_smul]
      have h4 : (4 : ℝ) * ((1 : ℝ) / 4) = 1 := by norm_num
      rw [h4, one_smul]
      have hexp : (1 + U) * V * (1 + U) - (1 - U) * V * (1 - U) =
          (U * V + V * U) + (U * V + V * U) := by noncomm_ring
      rw [hexp, ← two_smul ℝ]
    have hrhs : (4 : ℝ) • (Pp * V * Pp - Pm * V * Pm) = (4 * κ) • (1 : Matrix ι ι ℝ) := by
      rw [hp, hm, neg_smul, sub_neg_eq_add]
      dsimp only [Pp, Pm]
      have hsum : κ • (((1 : ℝ) / 2) • (1 + U)) + κ • (((1 : ℝ) / 2) • (1 - U)) =
          κ • (1 : Matrix ι ι ℝ) := by
        rw [← smul_add, ← smul_add, smul_smul]
        have h1U : (1 + U : Matrix ι ι ℝ) + (1 - U) = (2 : ℝ) • 1 := by
          rw [two_smul]; abel
        rw [h1U, smul_smul]
        congr 1; ring
      rw [hsum, smul_smul]
    have heq : (2 : ℝ) • (U * V + V * U) = (2 : ℝ) • ((2 * κ) • (1 : Matrix ι ι ℝ)) := by
      rw [← hdiff, hrhs, smul_smul]
      congr 1; ring
    exact smul_right_injective (Matrix ι ι ℝ) (by norm_num : (2 : ℝ) ≠ 0) heq
  · intro hanti
    have hUVU : V + U * V * U = (2 * κ) • U := by
      have hmul : U * (U * V + V * U) = U * ((2 * κ) • (1 : Matrix ι ι ℝ)) :=
        congrArg (U * ·) hanti
      have hl : U * (U * V + V * U) = V + U * V * U := by
        calc U * (U * V + V * U) = (U * U) * V + U * V * U := by noncomm_ring
          _ = V + U * V * U := by rw [hU, Matrix.one_mul]
      rw [hl, Matrix.mul_smul, Matrix.mul_one] at hmul
      exact hmul
    refine ⟨?_, ?_⟩
    · dsimp only [Pp]
      calc (((1 : ℝ) / 2) • (1 + U)) * V * (((1 : ℝ) / 2) • (1 + U))
          = ((1 : ℝ) / 4) • ((1 + U) * V * (1 + U)) := by
              rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul]; norm_num
        _ = ((1 : ℝ) / 4) • ((V + U * V * U) + (U * V + V * U)) := by
              congr 1; noncomm_ring
        _ = ((1 : ℝ) / 4) • ((2 * κ) • U + (2 * κ) • 1) := by rw [hUVU, hanti]
        _ = κ • (((1 : ℝ) / 2) • (1 + U)) := by
              rw [← smul_add, add_comm U 1, smul_smul, smul_smul]
              congr 1; ring
    · dsimp only [Pm]
      calc (((1 : ℝ) / 2) • (1 - U)) * V * (((1 : ℝ) / 2) • (1 - U))
          = ((1 : ℝ) / 4) • ((1 - U) * V * (1 - U)) := by
              rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul]; norm_num
        _ = ((1 : ℝ) / 4) • ((V + U * V * U) - (U * V + V * U)) := by
              congr 1; noncomm_ring
        _ = ((1 : ℝ) / 4) • ((2 * κ) • U - (2 * κ) • 1) := by rw [hUVU, hanti]
        _ = (-κ) • (((1 : ℝ) / 2) • (1 - U)) := by
              have hsub : (2 * κ) • U - (2 * κ) • (1 : Matrix ι ι ℝ) =
                  (-2 * κ) • (1 - U) := by
                rw [← smul_sub]
                have h1 : U - (1 : Matrix ι ι ℝ) = -(1 - U) := by abel
                rw [h1, smul_neg, ← neg_smul]
                congr 1; ring
              rw [hsub, smul_smul, smul_smul]
              congr 1; ring

private lemma sym_eq_zero_of_quad_eq_zero
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℝ} (hAsym : Aᵀ = A) (hq : ∀ x : ι → ℝ, dotProduct x (A *ᵥ x) = 0) :
    A = 0 := by
  have hbilin : ∀ x y : ι → ℝ, dotProduct x (A *ᵥ y) = 0 := by
    intro x y
    have hxy := hq (x + y)
    have hx := hq x
    have hy := hq y
    rw [Matrix.mulVec_add, dotProduct_add, add_dotProduct, add_dotProduct, hx, hy] at hxy
    have hsym_xy : dotProduct y (A *ᵥ x) = dotProduct x (A *ᵥ y) := by
      rw [dotProduct_mulVec, ← Matrix.mulVec_transpose, hAsym, dotProduct_comm]
    linarith
  ext i j
  have hij := hbilin (Pi.single i 1) (Pi.single j 1)
  simpa [Matrix.mulVec, dotProduct, Pi.single_apply] using hij

/-- **Operational `O2` state-probability equivalence:** for symmetric involutions `U, V` (`Uᵀ = U`,
`Vᵀ = V`, `U * U = 1`) with outcome projectors `P_± = (1/2)(1 ± U)` and `Q₊ = (1/2)(1 + V)`,
every state vector in the `+` sector of `U` (`P₊ *ᵥ x = x`) has next-`V` `+` transition weight
`((1 + κ) / 2) * (x ⬝ᵥ x)` and every state vector in the `−` sector (`P₋ *ᵥ y = y`) has next-`V`
`−` transition weight `((1 + κ) / 2) * (y ⬝ᵥ y)` **if and only if**
`U * V + V * U = (2 * κ) • 1`. -/
theorem systemO_O2_prob_iff_anticomm_kappa
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U V : Matrix ι ι ℝ) (hUsym : Uᵀ = U) (hVsym : Vᵀ = V) (hU : U * U = 1) (κ : ℝ) :
    let Pp : Matrix ι ι ℝ := ((1 : ℝ) / 2) • (1 + U)
    let Pm : Matrix ι ι ℝ := ((1 : ℝ) / 2) • (1 - U)
    let Qp : Matrix ι ι ℝ := ((1 : ℝ) / 2) • (1 + V)
    ((∀ x : ι → ℝ, Pp *ᵥ x = x →
        dotProduct x (Qp *ᵥ x) = ((1 + κ) / 2) * dotProduct x x) ∧
     (∀ y : ι → ℝ, Pm *ᵥ y = y →
        dotProduct y ((1 - Qp) *ᵥ y) = ((1 + κ) / 2) * dotProduct y y)) ↔
      U * V + V * U = (2 * κ) • (1 : Matrix ι ι ℝ) := by
  intro Pp Pm Qp
  have hcomp : (Pp * V * Pp = κ • Pp ∧ Pm * V * Pm = (-κ) • Pm) ↔
      U * V + V * U = (2 * κ) • (1 : Matrix ι ι ℝ) :=
    systemO_sector_compression_iff_anticomm_kappa U V hU κ
  rw [← hcomp]
  have hPpsym : Ppᵀ = Pp := by
    dsimp only [Pp]; rw [Matrix.transpose_smul, Matrix.transpose_add, Matrix.transpose_one, hUsym]
  have hPmsym : Pmᵀ = Pm := by
    dsimp only [Pm]; rw [Matrix.transpose_smul, Matrix.transpose_sub, Matrix.transpose_one, hUsym]
  have hPpidem : Pp * Pp = Pp := by
    dsimp only [Pp]
    rw [smul_mul_smul_comm]
    have h1 : (1 + U) * (1 + U) = (2 : ℝ) • (1 + U) := by
      calc (1 + U) * (1 + U) = 1 + U + U + U * U := by noncomm_ring
        _ = (2 : ℝ) • (1 + U) := by rw [hU, two_smul]; abel
    rw [h1, smul_smul]; norm_num
  have hPmidem : Pm * Pm = Pm := by
    dsimp only [Pm]
    rw [smul_mul_smul_comm]
    have h1 : (1 - U) * (1 - U) = (2 : ℝ) • (1 - U) := by
      calc (1 - U) * (1 - U) = 1 - U - U + U * U := by noncomm_ring
        _ = (2 : ℝ) • (1 - U) := by rw [hU, two_smul]; abel
    rw [h1, smul_smul]; norm_num
  constructor
  · rintro ⟨hpos, hneg⟩
    refine ⟨?_, ?_⟩
    · have hA0 : Pp * V * Pp - κ • Pp = 0 := by
        apply sym_eq_zero_of_quad_eq_zero
        · simp [Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_smul,
            hPpsym, hVsym, Matrix.mul_assoc]
        · intro z
          let x := Pp *ᵥ z
          have hx : Pp *ᵥ x = x := by
            dsimp only [x]; rw [Matrix.mulVec_mulVec, hPpidem]
          have hprob := hpos x hx
          have hQp : dotProduct x (Qp *ᵥ x) = ((1 : ℝ) / 2) * (dotProduct x x + dotProduct x (V *ᵥ x)) := by
            dsimp only [Qp]
            rw [Matrix.smul_mulVec, dotProduct_smul, Matrix.add_mulVec, Matrix.one_mulVec,
              dotProduct_add, smul_eq_mul]
          rw [hQp] at hprob
          have hVx : dotProduct x (V *ᵥ x) = κ * dotProduct x x := by linarith
          have hquad : dotProduct z ((Pp * V * Pp - κ • Pp) *ᵥ z) =
              dotProduct x (V *ᵥ x) - κ * dotProduct x x := by
            rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
            have h1 : dotProduct z ((Pp * V * Pp) *ᵥ z) = dotProduct x (V *ᵥ x) := by
              dsimp only [x]
              rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, dotProduct_mulVec,
                ← Matrix.mulVec_transpose, hPpsym]
            have h2 : dotProduct z (Pp *ᵥ z) = dotProduct x x := by
              dsimp only [x]
              conv_lhs => rw [← hPpidem, ← Matrix.mulVec_mulVec, dotProduct_mulVec,
                ← Matrix.mulVec_transpose, hPpsym]
            rw [h1, h2]
          rw [hquad, hVx, sub_self]
      exact sub_eq_zero.mp hA0
    · have hB0 : Pm * V * Pm - (-κ) • Pm = 0 := by
        apply sym_eq_zero_of_quad_eq_zero
        · simp [Matrix.transpose_sub, Matrix.transpose_mul, Matrix.transpose_smul,
            hPmsym, hVsym, Matrix.mul_assoc]
        · intro z
          let y := Pm *ᵥ z
          have hy : Pm *ᵥ y = y := by
            dsimp only [y]; rw [Matrix.mulVec_mulVec, hPmidem]
          have hprob := hneg y hy
          have hQm : dotProduct y ((1 - Qp) *ᵥ y) =
              ((1 : ℝ) / 2) * (dotProduct y y - dotProduct y (V *ᵥ y)) := by
            dsimp only [Qp]
            rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Matrix.add_mulVec,
              Matrix.one_mulVec, dotProduct_sub, dotProduct_smul, dotProduct_add, smul_eq_mul]
            ring
          rw [hQm] at hprob
          have hVy : dotProduct y (V *ᵥ y) = (-κ) * dotProduct y y := by linarith
          have hquad : dotProduct z ((Pm * V * Pm - (-κ) • Pm) *ᵥ z) =
              dotProduct y (V *ᵥ y) - (-κ) * dotProduct y y := by
            rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.smul_mulVec, dotProduct_smul, smul_eq_mul]
            have h1 : dotProduct z ((Pm * V * Pm) *ᵥ z) = dotProduct y (V *ᵥ y) := by
              dsimp only [y]
              rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, dotProduct_mulVec,
                ← Matrix.mulVec_transpose, hPmsym]
            have h2 : dotProduct z (Pm *ᵥ z) = dotProduct y y := by
              dsimp only [y]
              conv_lhs => rw [← hPmidem, ← Matrix.mulVec_mulVec, dotProduct_mulVec,
                ← Matrix.mulVec_transpose, hPmsym]
            rw [h1, h2]
          rw [hquad, hVy, sub_self]
      exact sub_eq_zero.mp hB0
  · rintro ⟨hp, hm⟩
    refine ⟨?_, ?_⟩
    · intro x hx
      have hVx : dotProduct x (V *ᵥ x) = κ * dotProduct x x := by
        have h1 : dotProduct x ((Pp * V * Pp) *ᵥ x) = dotProduct x (V *ᵥ x) := by
          rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hx, dotProduct_mulVec,
            ← Matrix.mulVec_transpose, hPpsym, hx]
        rw [← h1, hp, Matrix.smul_mulVec, dotProduct_smul, hx, smul_eq_mul]
      dsimp only [Qp]
      rw [Matrix.smul_mulVec, Matrix.add_mulVec, Matrix.one_mulVec, dotProduct_smul,
        dotProduct_add, hVx, smul_eq_mul]
      ring
    · intro y hy
      have hVy : dotProduct y (V *ᵥ y) = (-κ) * dotProduct y y := by
        have h1 : dotProduct y ((Pm * V * Pm) *ᵥ y) = dotProduct y (V *ᵥ y) := by
          rw [← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hy, dotProduct_mulVec,
            ← Matrix.mulVec_transpose, hPmsym, hy]
        rw [← h1, hm, Matrix.smul_mulVec, dotProduct_smul, hy, smul_eq_mul]
      dsimp only [Qp]
      rw [Matrix.sub_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec, Matrix.add_mulVec,
        Matrix.one_mulVec, dotProduct_sub, dotProduct_smul, dotProduct_add, hVy, smul_eq_mul]
      ring

/-! ## 2. General finite-dimensional System O orthogonal normal form and full commutant -/

private lemma isHermitian_of_transpose_real {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℝ} (hA : Aᵀ = A) : A.IsHermitian := by
  simpa [Matrix.IsHermitian] using hA

private lemma real_hermitian_trace_eq_sum_eigenvalues {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A : Matrix ι ι ℝ} (hA : A.IsHermitian) :
    A.trace = ∑ i : ι, hA.eigenvalues i := by
  let W : Matrix ι ι ℝ := hA.eigenvectorUnitary
  let D : Matrix ι ι ℝ := diagonal (fun i => hA.eigenvalues i)
  have hspec : W * D * star W = A := by
    have hs := hA.spectral_theorem
    simpa [W, D, Unitary.conjStarAlgAut_apply, Function.comp_def] using hs.symm
  have hSW : star W * W = 1 := Unitary.coe_star_mul_self hA.eigenvectorUnitary
  calc A.trace = (W * D * star W).trace := by rw [hspec]
    _ = (star W * (W * D)).trace := by rw [Matrix.trace_mul_comm]
    _ = ((star W * W) * D).trace := by rw [Matrix.mul_assoc]
    _ = D.trace := by rw [hSW, Matrix.one_mul]
    _ = ∑ i : ι, hA.eigenvalues i := by simp [D, Matrix.trace]

private lemma real_hermitian_eigenvalues_sq_eq_one {ι : Type*} [Fintype ι] [DecidableEq ι]
    {U : Matrix ι ι ℝ} (hUh : U.IsHermitian) (hUsq : U * U = 1) (k : ι) :
    hUh.eigenvalues k = 1 ∨ hUh.eigenvalues k = -1 := by
  let W : Matrix ι ι ℝ := hUh.eigenvectorUnitary
  let D : Matrix ι ι ℝ := diagonal (fun i => hUh.eigenvalues i)
  have hspec : W * D * star W = U := by
    have hs := hUh.spectral_theorem
    simpa [W, D, Unitary.conjStarAlgAut_apply, Function.comp_def] using hs.symm
  have hSW : star W * W = 1 := Unitary.coe_star_mul_self hUh.eigenvectorUnitary
  have hD2 : D * D = 1 := by
    calc D * D
        = (star W * W) * D * (star W * W) * D * (star W * W) := by
            simp [hSW]
      _ = star W * ((W * D * star W) * (W * D * star W)) * W := by
            simp only [Matrix.mul_assoc]
      _ = star W * (U * U) * W := by rw [hspec]
      _ = 1 := by rw [hUsq, Matrix.mul_one, hSW]
  have hkk := congrFun (congrFun hD2 k) k
  simp only [D, Matrix.diagonal_mul_diagonal, Matrix.diagonal_apply_eq, Matrix.one_apply_eq] at hkk
  exact sq_eq_one_iff.mp (by simpa [sq] using hkk)

/-- **General finite-dimensional System O orthogonal normal form:** every real symmetric
anticommuting involution pair `(U, V)` (`Uᵀ = U`, `Vᵀ = V`, `U² = V² = 1`, `U V + V U = 0`) on
any finite index type `ι` has even dimension `Fintype.card ι = 2 * m` and is orthogonally
conjugate (`Qᵀ * Q = 1` and `Q * Qᵀ = 1`) to `(blockZ m, blockX m) = (Z ⊗ I_m, X ⊗ I_m)`. -/
theorem systemO_orthogonal_normal_form
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U V : Matrix ι ι ℝ) (hUsym : Uᵀ = U) (hVsym : Vᵀ = V)
    (hU : U * U = 1) (hV : V * V = 1) (hanti : U * V + V * U = 0) :
    ∃ (m : ℕ) (Q : Matrix ι (Fin 2 × Fin m) ℝ),
      Fintype.card ι = 2 * m ∧
      Qᵀ * Q = 1 ∧
      Q * Qᵀ = 1 ∧
      Qᵀ * U * Q = blockZ m ∧
      Qᵀ * V * Q = blockX m := by
  classical
  have hUh : U.IsHermitian := isHermitian_of_transpose_real hUsym
  let W : Matrix ι ι ℝ := hUh.eigenvectorUnitary
  let D : Matrix ι ι ℝ := diagonal (fun i => hUh.eigenvalues i)
  have hspec : W * D * Wᵀ = U := by
    have hs := hUh.spectral_theorem
    simpa [W, D, Matrix.star_eq_conjTranspose, Unitary.conjStarAlgAut_apply, Function.comp_def] using hs.symm
  have hWTW : Wᵀ * W = 1 := by
    simpa [W, Matrix.star_eq_conjTranspose] using Unitary.coe_star_mul_self hUh.eigenvectorUnitary
  have hWWT : W * Wᵀ = 1 := by
    simpa [W, Matrix.star_eq_conjTranspose] using Unitary.coe_mul_star_self hUh.eigenvectorUnitary
  have hUW : U * W = W * D := by
    calc U * W = (W * D * Wᵀ) * W := by rw [← hspec]
      _ = W * D * (Wᵀ * W) := by rw [Matrix.mul_assoc]
      _ = W * D := by rw [hWTW, Matrix.mul_one]
  let Spos : Finset ι := Finset.univ.filter (fun k => hUh.eigenvalues k = 1)
  let Sneg : Finset ι := Finset.univ.filter (fun k => hUh.eigenvalues k = -1)
  have hdisj : Disjoint Spos Sneg := by
    rw [Finset.disjoint_filter]
    intro k _ h1 h2
    linarith
  have hunion : Spos ∪ Sneg = Finset.univ := by
    ext k
    simp only [Spos, Sneg, Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact real_hermitian_eigenvalues_sq_eq_one hUh hU k
  have htr0 : U.trace = 0 := trace_eq_zero_of_anticomm U V hV hanti
  have hsum_eig : (∑ k : ι, hUh.eigenvalues k) = (Spos.card : ℝ) - (Sneg.card : ℝ) := by
    rw [← hunion, Finset.sum_union hdisj]
    have hp : (∑ k ∈ Spos, hUh.eigenvalues k) = (Spos.card : ℝ) := by
      calc (∑ k ∈ Spos, hUh.eigenvalues k) = ∑ _k ∈ Spos, (1 : ℝ) :=
            Finset.sum_congr rfl (fun k hk => (Finset.mem_filter.mp hk).2)
        _ = (Spos.card : ℝ) := by simp
    have hn : (∑ k ∈ Sneg, hUh.eigenvalues k) = -(Sneg.card : ℝ) := by
      calc (∑ k ∈ Sneg, hUh.eigenvalues k) = ∑ _k ∈ Sneg, (-1 : ℝ) :=
            Finset.sum_congr rfl (fun k hk => (Finset.mem_filter.mp hk).2)
        _ = -(Sneg.card : ℝ) := by simp
    rw [hp, hn]; ring
  have hcard_eq : Spos.card = Sneg.card := by
    have h1 := real_hermitian_trace_eq_sum_eigenvalues hUh
    rw [htr0, hsum_eig] at h1
    have h2 : (Spos.card : ℝ) = (Sneg.card : ℝ) := by linarith
    exact_mod_cast h2
  let m : ℕ := Spos.card
  have hcard_tot : Fintype.card ι = 2 * m := by
    have hu := Finset.card_union_of_disjoint hdisj
    rw [hunion, Finset.card_univ, ← hcard_eq] at hu
    dsimp only [m]
    omega
  let ePos : Fin m ≃ {k : ι // k ∈ Spos} := (Fintype.equivFinOfCardEq (Fintype.card_coe Spos)).symm
  let colPos : Fin m → (ι → ℝ) := fun r i => W i (ePos r).1
  let colNeg : Fin m → (ι → ℝ) := fun r => V *ᵥ colPos r
  have hU_pos : ∀ r : Fin m, U *ᵥ colPos r = colPos r := by
    intro r
    ext i
    have h1 := congrFun (congrFun hUW i) (ePos r).1
    have heig : hUh.eigenvalues (ePos r).1 = 1 := (Finset.mem_filter.mp (ePos r).2).2
    simp only [D, Matrix.mul_apply, Matrix.diagonal_apply, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, heig, mul_one] at h1
    simpa [colPos, Matrix.mulVec, dotProduct] using h1
  have hUV_neg : U * V = -(V * U) := eq_neg_of_add_eq_zero_left hanti
  have hU_neg : ∀ r : Fin m, U *ᵥ colNeg r = -colNeg r := by
    intro r
    dsimp only [colNeg]
    rw [Matrix.mulVec_mulVec, hUV_neg, Matrix.neg_mulVec, ← Matrix.mulVec_mulVec, hU_pos r]
  have hV_pos : ∀ r : Fin m, V *ᵥ colPos r = colNeg r := fun _ => rfl
  have hV_neg : ∀ r : Fin m, V *ᵥ colNeg r = colPos r := by
    intro r
    dsimp only [colNeg]
    rw [Matrix.mulVec_mulVec, hV, Matrix.one_mulVec]
  have horth_pos : ∀ r s : Fin m, dotProduct (colPos r) (colPos s) = if r = s then 1 else 0 := by
    intro r s
    have h1 := congrFun (congrFun hWTW (ePos r).1) (ePos s).1
    have hinj : ((ePos r).1 = (ePos s).1) ↔ r = s :=
      ⟨fun h => ePos.injective (Subtype.ext h), fun h => by rw [h]⟩
    simpa [colPos, Matrix.mul_apply, Matrix.one_apply, dotProduct, hinj] using h1
  have horth_neg : ∀ r s : Fin m, dotProduct (colNeg r) (colNeg s) = if r = s then 1 else 0 := by
    intro r s
    dsimp only [colNeg]
    rw [dotProduct_mulVec, ← Matrix.mulVec_transpose, hVsym, Matrix.mulVec_mulVec, hV,
      Matrix.one_mulVec, horth_pos]
  have horth_cross : ∀ r s : Fin m, dotProduct (colPos r) (colNeg s) = 0 := by
    intro r s
    have h1 : dotProduct (colPos r) (colNeg s) = -dotProduct (colPos r) (colNeg s) := by
      calc dotProduct (colPos r) (colNeg s)
          = dotProduct (U *ᵥ colPos r) (colNeg s) := by rw [hU_pos r]
        _ = dotProduct (colPos r) (Uᵀ *ᵥ colNeg s) := by
            rw [dotProduct_comm, dotProduct_mulVec, ← Matrix.mulVec_transpose, dotProduct_comm]
        _ = dotProduct (colPos r) (U *ᵥ colNeg s) := by rw [hUsym]
        _ = -dotProduct (colPos r) (colNeg s) := by rw [hU_neg s, dotProduct_neg]
    linarith
  let Q : Matrix ι (Fin 2 × Fin m) ℝ :=
    Matrix.of fun i p => if p.1 = 0 then colPos p.2 i else colNeg p.2 i
  have hQTQ : Qᵀ * Q = 1 := by
    ext ⟨a, r⟩ ⟨b, s⟩
    fin_cases a <;> fin_cases b
    · simpa [Q, Matrix.mul_apply, Matrix.one_apply, dotProduct] using horth_pos r s
    · have hc := horth_cross r s
      simpa [Q, Matrix.mul_apply, Matrix.one_apply, dotProduct] using hc
    · have hc := horth_cross s r
      rw [dotProduct_comm] at hc
      simpa [Q, Matrix.mul_apply, Matrix.one_apply, dotProduct] using hc
    · have h10 : (1 : Fin 2) ≠ 0 := by decide
      simpa [Q, h10, Matrix.mul_apply, Matrix.one_apply, dotProduct] using horth_neg r s
  have hQQT : Q * Qᵀ = 1 := by
    have hcard2 : Fintype.card ι = Fintype.card (Fin 2 × Fin m) := by
      simp [hcard_tot]
    let eCard : ι ≃ Fin 2 × Fin m := Fintype.equivOfCardEq hcard2
    let Qsq : Matrix ι ι ℝ := Matrix.of fun i j => Q i (eCard j)
    have hQsq_left : Qsqᵀ * Qsq = 1 := by
      ext i j
      have h1 := congrFun (congrFun hQTQ (eCard i)) (eCard j)
      simpa [Qsq, Matrix.mul_apply, Matrix.one_apply, eCard.injective.eq_iff] using h1
    have hQsq_right : Qsq * Qsqᵀ = 1 := mul_eq_one_comm.mp hQsq_left
    ext i j
    have h2 := congrFun (congrFun hQsq_right i) j
    simp only [Qsq, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply] at h2
    have hsum : (∑ k : ι, Q i (eCard k) * Q j (eCard k)) =
        ∑ p : Fin 2 × Fin m, Q i p * Q j p :=
      Fintype.sum_equiv eCard _ _ (fun _ => rfl)
    rw [hsum] at h2
    simpa [Matrix.mul_apply] using h2
  have hUQ : U * Q = Q * blockZ m := by
    ext i ⟨a, r⟩
    fin_cases a
    · have h1 := congrFun (hU_pos r) i
      simp only [Q, blockZ, pauliZ2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Fin.isValue, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons, mul_ite, mul_one, mul_zero, zero_add, Finset.sum_ite_eq,
        Finset.mem_univ]
      simpa [Matrix.mulVec, dotProduct] using h1
    · have h10 : (1 : Fin 2) ≠ 0 := by decide
      have h1 := congrFun (hU_neg r) i
      simp only [Q, blockZ, pauliZ2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Fin.isValue, h10, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons, Matrix.head_fin_const, mul_ite, mul_zero, mul_neg, mul_one, zero_add,
        add_zero, Finset.sum_ite_eq, Finset.mem_univ]
      simpa [Matrix.mulVec, dotProduct] using h1
  have hVQ : V * Q = Q * blockX m := by
    ext i ⟨a, r⟩
    fin_cases a
    · have h10 : (1 : Fin 2) ≠ 0 := by decide
      have h1 := congrFun (hV_pos r) i
      simp only [Q, blockX, pauliX2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Fin.isValue, h10, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons, Matrix.head_fin_const, mul_ite, mul_one, mul_zero, zero_add,
        Finset.sum_ite_eq, Finset.mem_univ]
      simpa [Matrix.mulVec, dotProduct] using h1
    · have h10 : (1 : Fin 2) ≠ 0 := by decide
      have h1 := congrFun (hV_neg r) i
      simp only [Q, blockX, pauliX2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
        Fin.isValue, h10, ↓reduceIte, Matrix.of_apply, Matrix.cons_val_zero, Matrix.cons_val_one,
        Matrix.head_cons, mul_ite, mul_one, mul_zero, add_zero, Finset.sum_ite_eq,
        Finset.mem_univ]
      simpa [Matrix.mulVec, dotProduct] using h1
  refine ⟨m, Q, hcard_tot, hQTQ, hQQT, ?_, ?_⟩
  · calc Qᵀ * U * Q = Qᵀ * (U * Q) := by rw [Matrix.mul_assoc]
      _ = Qᵀ * (Q * blockZ m) := by rw [hUQ]
      _ = (Qᵀ * Q) * blockZ m := by rw [← Matrix.mul_assoc]
      _ = blockZ m := by rw [hQTQ, Matrix.one_mul]
  · calc Qᵀ * V * Q = Qᵀ * (V * Q) := by rw [Matrix.mul_assoc]
      _ = Qᵀ * (Q * blockX m) := by rw [hVQ]
      _ = (Qᵀ * Q) * blockX m := by rw [← Matrix.mul_assoc]
      _ = blockX m := by rw [hQTQ, Matrix.one_mul]

/-- **Even carrier dimension of every finite-dimensional System O realization.** -/
theorem systemO_even_card
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (U V : Matrix ι ι ℝ) (hUsym : Uᵀ = U) (hVsym : Vᵀ = V)
    (hU : U * U = 1) (hV : V * V = 1) (hanti : U * V + V * U = 0) :
    Even (Fintype.card ι) := by
  obtain ⟨m, _, hm, _, _, _, _⟩ := systemO_orthogonal_normal_form U V hUsym hVsym hU hV hanti
  exact ⟨m, by omega⟩

/-- **Exact commutant of `(blockZ m, blockX m)`:** an operator on `Fin 2 × Fin m` commutes with
both `Z ⊗ I_m` and `X ⊗ I_m` if and only if it has the form `multOp D = I₂ ⊗ D`. -/
theorem block_pauli_commutant_iff {m : ℕ} (M : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) ℝ) :
    (M * blockZ m = blockZ m * M ∧ M * blockX m = blockX m * M) ↔
      ∃ D : Matrix (Fin m) (Fin m) ℝ, M = multOp D := by
  constructor
  · rintro ⟨hZ, hX⟩
    refine ⟨Matrix.of fun r s => M (0, r) (0, s), ?_⟩
    ext ⟨a, r⟩ ⟨b, s⟩
    fin_cases a <;> fin_cases b
    · simp [multOp]
    · have hz := congrFun (congrFun hZ (0, r)) (1, s)
      simp [blockZ, pauliZ2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two] at hz
      have h0 : M (0, r) (1, s) = 0 := by linarith
      have h01 : (0 : Fin 2) ≠ 1 := by decide
      simp [multOp, h01, h0]
    · have hz := congrFun (congrFun hZ (1, r)) (0, s)
      simp [blockZ, pauliZ2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two] at hz
      have h0 : M (1, r) (0, s) = 0 := by linarith
      have h10 : (1 : Fin 2) ≠ 0 := by decide
      simp [multOp, h10, h0]
    · have h01 := congrFun (congrFun hX (0, r)) (1, s)
      simp [blockX, pauliX2, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two] at h01
      simp [multOp, ← h01]
  · rintro ⟨D, rfl⟩
    refine ⟨?_, ?_⟩
    · ext ⟨a, r⟩ ⟨b, s⟩
      simp only [multOp, blockZ, Matrix.mul_apply, Fintype.sum_prod_type]
      fin_cases a <;> fin_cases b <;>
        simp [pauliZ2, mul_comm]
    · ext ⟨a, r⟩ ⟨b, s⟩
      simp only [multOp, blockX, Matrix.mul_apply, Fintype.sum_prod_type]
      fin_cases a <;> fin_cases b <;>
        simp [pauliX2, mul_comm]

/-- **Full commutant characterization for arbitrary finite-dimensional System O pairs:** given
an orthogonal normal form `Q` (`Qᵀ Q = 1`, `Q Qᵀ = 1`, `Qᵀ U Q = blockZ m`, `Qᵀ V Q = blockX m`),
`M` commutes with `U` and `V` if and only if `M = Q * multOp D * Qᵀ` for some `m × m` matrix `D`. -/
theorem systemO_commutant_iff
    {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ℕ}
    {U V : Matrix ι ι ℝ} {Q : Matrix ι (Fin 2 × Fin m) ℝ}
    (hQTQ : Qᵀ * Q = 1) (hQQT : Q * Qᵀ = 1)
    (hQU : Qᵀ * U * Q = blockZ m) (hQV : Qᵀ * V * Q = blockX m)
    (M : Matrix ι ι ℝ) :
    (M * U = U * M ∧ M * V = V * M) ↔
      ∃ D : Matrix (Fin m) (Fin m) ℝ, M = Q * multOp D * Qᵀ := by
  have hU_eq : U = Q * blockZ m * Qᵀ := by
    calc U = (Q * Qᵀ) * U * (Q * Qᵀ) := by simp [hQQT]
      _ = Q * (Qᵀ * U * Q) * Qᵀ := by simp only [Matrix.mul_assoc]
      _ = Q * blockZ m * Qᵀ := by rw [hQU]
  have hV_eq : V = Q * blockX m * Qᵀ := by
    calc V = (Q * Qᵀ) * V * (Q * Qᵀ) := by simp [hQQT]
      _ = Q * (Qᵀ * V * Q) * Qᵀ := by simp only [Matrix.mul_assoc]
      _ = Q * blockX m * Qᵀ := by rw [hQV]
  constructor
  · rintro ⟨hMU, hMV⟩
    let M' : Matrix (Fin 2 × Fin m) (Fin 2 × Fin m) ℝ := Qᵀ * M * Q
    have hM'Z : M' * blockZ m = blockZ m * M' := by
      dsimp only [M']
      rw [← hQU]
      calc Qᵀ * M * Q * (Qᵀ * U * Q)
          = Qᵀ * M * (Q * Qᵀ) * U * Q := by simp only [Matrix.mul_assoc]
        _ = Qᵀ * (M * U) * Q := by rw [hQQT, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = Qᵀ * (U * M) * Q := by rw [hMU]
        _ = Qᵀ * U * (Q * Qᵀ) * M * Q := by rw [hQQT, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = (Qᵀ * U * Q) * (Qᵀ * M * Q) := by simp only [Matrix.mul_assoc]
    have hM'X : M' * blockX m = blockX m * M' := by
      dsimp only [M']
      rw [← hQV]
      calc Qᵀ * M * Q * (Qᵀ * V * Q)
          = Qᵀ * M * (Q * Qᵀ) * V * Q := by simp only [Matrix.mul_assoc]
        _ = Qᵀ * (M * V) * Q := by rw [hQQT, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = Qᵀ * (V * M) * Q := by rw [hMV]
        _ = Qᵀ * V * (Q * Qᵀ) * M * Q := by rw [hQQT, Matrix.mul_one]; simp only [Matrix.mul_assoc]
        _ = (Qᵀ * V * Q) * (Qᵀ * M * Q) := by simp only [Matrix.mul_assoc]
    obtain ⟨D, hD⟩ := (block_pauli_commutant_iff M').mp ⟨hM'Z, hM'X⟩
    refine ⟨D, ?_⟩
    calc M = (Q * Qᵀ) * M * (Q * Qᵀ) := by simp [hQQT]
      _ = Q * M' * Qᵀ := by dsimp only [M']; simp only [Matrix.mul_assoc]
      _ = Q * multOp D * Qᵀ := by rw [hD]
  · rintro ⟨D, rfl⟩
    obtain ⟨hDZ, hDX⟩ := (block_pauli_commutant_iff (multOp D)).mpr ⟨D, rfl⟩
    refine ⟨?_, ?_⟩
    · rw [hU_eq]
      calc Q * multOp D * Qᵀ * (Q * blockZ m * Qᵀ)
          = Q * (multOp D * (Qᵀ * Q) * blockZ m) * Qᵀ := by simp only [Matrix.mul_assoc]
        _ = Q * (multOp D * blockZ m) * Qᵀ := by rw [hQTQ, Matrix.mul_one]
        _ = Q * (blockZ m * multOp D) * Qᵀ := by rw [hDZ]
        _ = Q * (blockZ m * (Qᵀ * Q) * multOp D) * Qᵀ := by rw [hQTQ, Matrix.mul_one]
        _ = (Q * blockZ m * Qᵀ) * (Q * multOp D * Qᵀ) := by simp only [Matrix.mul_assoc]
    · rw [hV_eq]
      calc Q * multOp D * Qᵀ * (Q * blockX m * Qᵀ)
          = Q * (multOp D * (Qᵀ * Q) * blockX m) * Qᵀ := by simp only [Matrix.mul_assoc]
        _ = Q * (multOp D * blockX m) * Qᵀ := by rw [hQTQ, Matrix.mul_one]
        _ = Q * (blockX m * multOp D) * Qᵀ := by rw [hDX]
        _ = Q * (blockX m * (Qᵀ * Q) * multOp D) * Qᵀ := by rw [hQTQ, Matrix.mul_one]
        _ = (Q * blockX m * Qᵀ) * (Q * multOp D * Qᵀ) := by simp only [Matrix.mul_assoc]

/-! ## 3. Complex spectral von Neumann entropy and all-`n` Pauli area-law entropy -/

/-- Spectral von Neumann entropy `S(H) = ∑ k, -λ_k log λ_k` of a complex Hermitian matrix `H`. -/
def vnEntropyC {κ : Type*} [Fintype κ] [DecidableEq κ]
    {H : Matrix κ κ ℂ} (hH : H.IsHermitian) : ℝ :=
  ∑ k : κ, eta (hH.eigenvalues k)

private lemma complex_hermitian_trace_re_eq_sum_eigenvalues
    {κ : Type*} [Fintype κ] [DecidableEq κ]
    {H : Matrix κ κ ℂ} (hH : H.IsHermitian) :
    H.trace.re = ∑ k : κ, hH.eigenvalues k := by
  let W : Matrix κ κ ℂ := hH.eigenvectorUnitary
  let D : Matrix κ κ ℂ := diagonal (fun k => (hH.eigenvalues k : ℂ))
  have hspec : W * D * star W = H := by
    have hs := hH.spectral_theorem
    simpa [W, D, Unitary.conjStarAlgAut_apply, Function.comp_def] using hs.symm
  have hSW : star W * W = 1 := Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have htr : H.trace = ∑ k : κ, (hH.eigenvalues k : ℂ) := by
    calc H.trace = (W * D * star W).trace := by rw [hspec]
      _ = (star W * (W * D)).trace := by rw [Matrix.trace_mul_comm]
      _ = ((star W * W) * D).trace := by rw [Matrix.mul_assoc]
      _ = D.trace := by rw [hSW, Matrix.one_mul]
      _ = ∑ k : κ, (hH.eigenvalues k : ℂ) := by simp [D, Matrix.trace]
  rw [htr]
  simp

/-- **Spectral entropy of a flat normalised projector:** if a complex Hermitian matrix `H` has
`H.trace.re = 1` and `H * H = (c : ℂ) • H` with `c > 0`, then `vnEntropyC hH = -Real.log c`. -/
theorem vnEntropyC_eq_neg_log_of_scaled_idem
    {κ : Type*} [Fintype κ] [DecidableEq κ]
    {H : Matrix κ κ ℂ} (hH : H.IsHermitian) {c : ℝ} (_hc : 0 < c)
    (htr : H.trace.re = 1) (hsq : H * H = (c : ℂ) • H) :
    vnEntropyC hH = -Real.log c := by
  let W : Matrix κ κ ℂ := hH.eigenvectorUnitary
  let D : Matrix κ κ ℂ := diagonal (fun k => (hH.eigenvalues k : ℂ))
  have hspec : W * D * star W = H := by
    have hs := hH.spectral_theorem
    simpa [W, D, Unitary.conjStarAlgAut_apply, Function.comp_def] using hs.symm
  have hSW : star W * W = 1 := Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have hD2 : D * D = (c : ℂ) • D := by
    calc D * D
        = (star W * W) * D * (star W * W) * D * (star W * W) := by simp [hSW]
      _ = star W * ((W * D * star W) * (W * D * star W)) * W := by simp only [Matrix.mul_assoc]
      _ = star W * (H * H) * W := by rw [hspec]
      _ = star W * ((c : ℂ) • (W * D * star W)) * W := by rw [hsq, ← hspec]
      _ = (c : ℂ) • ((star W * W) * D * (star W * W)) := by
          rw [Matrix.mul_smul, Matrix.smul_mul]
          simp only [Matrix.mul_assoc]
      _ = (c : ℂ) • D := by simp [hSW]
  have heig : ∀ k : κ, hH.eigenvalues k = 0 ∨ hH.eigenvalues k = c := by
    intro k
    have hkk := congrFun (congrFun hD2 k) k
    simp only [D, Matrix.diagonal_mul_diagonal, Matrix.smul_apply, Matrix.diagonal_apply_eq,
      smul_eq_mul] at hkk
    have hreal : hH.eigenvalues k * hH.eigenvalues k = c * hH.eigenvalues k := by
      exact_mod_cast hkk
    have hsub : hH.eigenvalues k * (hH.eigenvalues k - c) = 0 := by linarith
    rcases mul_eq_zero.mp hsub with h0 | hc0
    · exact Or.inl h0
    · exact Or.inr (sub_eq_zero.mp hc0)
  have heta : ∀ k : κ, eta (hH.eigenvalues k) = -Real.log c * hH.eigenvalues k := by
    intro k
    rcases heig k with h0 | hc0
    · rw [h0, eta_zero, mul_zero]
    · rw [hc0]; unfold eta; ring
  calc vnEntropyC hH = ∑ k : κ, eta (hH.eigenvalues k) := rfl
    _ = ∑ k : κ, (-Real.log c * hH.eigenvalues k) := Finset.sum_congr rfl (fun k _ => heta k)
    _ = -Real.log c * ∑ k : κ, hH.eigenvalues k := by rw [← Finset.mul_sum]
    _ = -Real.log c := by rw [← complex_hermitian_trace_re_eq_sum_eigenvalues hH, htr, mul_one]

private lemma pauli1_isHermitian (p : ZMod 2 × ZMod 2) : (pauli1 p).IsHermitian := by
  have hz : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
  have h10 : (1 : ZMod 2) ≠ (0 : ZMod 2) := by decide
  rcases p with ⟨a, b⟩
  rcases hz a with rfl | rfl <;> rcases hz b with rfl | rfl <;>
    (ext x y; cases x <;> cases y <;>
      simp [pauli1, Matrix.conjTranspose_apply, h10, Complex.conj_I])

private lemma pauliSubWord_isHermitian {n : ℕ} (A : Finset (Fin n)) (v : V n) :
    (pauliSubWord A v).IsHermitian := by
  ext xA yA
  change star (∏ i : A, pauli1 (v i.1) (yA i) (xA i)) =
    ∏ i : A, pauli1 (v i.1) (xA i) (yA i)
  rw [star_prod]
  refine Finset.prod_congr rfl fun i _ => ?_
  have hi := congrFun (congrFun (pauli1_isHermitian (v i.1)) (xA i)) (yA i)
  simpa [Matrix.conjTranspose_apply] using hi

/-- Every `SignedStabiliser` sign takes values in `{1, -1}` because `x + x = 0` in `L ≤ V n`. -/
theorem signedStabiliser_sign_sq_eq_one {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (x : L) : S.sign x = 1 ∨ S.sign x = -1 := by
  have hxx : x + x = 0 := by
    apply Subtype.ext
    ext i
    · exact CharTwo.add_self_eq_zero (x.1 i).1
    · exact CharTwo.add_self_eq_zero (x.1 i).2
  have hm := map_mul S.rep (Multiplicative.ofAdd x) (Multiplicative.ofAdd x)
  rw [← ofAdd_add, hxx, ofAdd_zero, map_one] at hm
  rw [S.rep_eq] at hm
  simp only [toAdd_ofAdd] at hm
  rw [smul_mul_smul_comm, pauliWord_sq, mul_smul] at hm
  have hentry := congrFun (congrFun hm (fun _ => false)) (fun _ => false)
  simp only [Matrix.one_apply_eq, Matrix.smul_apply, smul_eq_mul, mul_one] at hentry
  exact sq_eq_one_iff.mp (by simpa [sq] using hentry.symm)

theorem reduced_stabiliser_isHermitian {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] :
    (partialTrace n A (proj S.rep)).IsHermitian := by
  obtain ⟨hred, _, _⟩ := stabiliser_reduced_proj S A
  rw [hred]
  have hprojH : (proj (subRepOn S A)).IsHermitian := by
    unfold proj
    rw [Matrix.IsHermitian, Matrix.conjTranspose_smul, Matrix.conjTranspose_sum]
    have hcard_star : star ((Fintype.card (subGroupOn L A) : ℂ)⁻¹) =
        (Fintype.card (subGroupOn L A) : ℂ)⁻¹ := by simp
    rw [hcard_star]
    congr 1
    refine Finset.sum_congr rfl fun h _ => ?_
    change (S.sign (Multiplicative.toAdd h.1) • pauliSubWord A (Multiplicative.toAdd h.1).1)ᴴ =
      S.sign (Multiplicative.toAdd h.1) • pauliSubWord A (Multiplicative.toAdd h.1).1
    rw [Matrix.conjTranspose_smul, (pauliSubWord_isHermitian A _).eq]
    rcases signedStabiliser_sign_sq_eq_one S (Multiplicative.toAdd h.1) with hs | hs <;> simp [hs]
  rw [Matrix.IsHermitian, Matrix.conjTranspose_smul, hprojH.eq]
  simp

private lemma subGroupOn_card_eq_two_pow_finrank {n : ℕ} (L : Submodule (ZMod 2) (V n))
    (A : Finset (Fin n)) [Fintype (subGroupOn L A)] :
    Fintype.card (subGroupOn L A) = 2 ^ Module.finrank (ZMod 2) ↥(L ⊓ U n A) := by
  classical
  let e : subGroupOn L A ≃ ↥(L ⊓ U n A) :=
    { toFun := fun h => ⟨(Multiplicative.toAdd h.1).1, ⟨(Multiplicative.toAdd h.1).2, h.2⟩⟩
      invFun := fun x => ⟨Multiplicative.ofAdd ⟨x.1, x.2.1⟩, x.2.2⟩
      left_inv := fun _ => Subtype.ext rfl
      right_inv := fun _ => Subtype.ext rfl }
  rw [Fintype.card_congr e, Module.card_eq_pow_finrank (K := ZMod 2)]
  simp

/-- **End-to-end complex Pauli spectral von Neumann area-law theorem (all `n`):**
for every `n : ℕ`, every Lagrangian subspace `L ≤ V n` (`dim L = n`), every
`S : SignedStabiliser n L`, and every subset `A : Finset (Fin n)`, the reduced state
`ρ_A = partialTrace n A (proj S.rep)` has exact complex spectral von Neumann entropy
`((A.card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n A) : ℝ)) * Real.log 2`, and equals the
complementary `Aᶜ` entropy. -/
theorem pauliAreaLaw_vonNeumann_entropy_eq
    (n : ℕ) (L : Submodule (ZMod 2) (V n)) [Fintype L]
    (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : Module.finrank (ZMod 2) L = n)
    (S : SignedStabiliser n L) (A : Finset (Fin n)) [Fintype (subGroupOn L A)]
    [Fintype (subGroupOn L (Aᶜ))] :
    let hH := reduced_stabiliser_isHermitian S A
    let hHc := reduced_stabiliser_isHermitian S (Aᶜ)
    vnEntropyC hH =
      ((A.card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n A) : ℝ)) * Real.log 2 ∧
    vnEntropyC hH = vnEntropyC hHc := by
  intro hH hHc
  have hmain : ∀ (B : Finset (Fin n)) [Fintype (subGroupOn L B)]
      (hHB : (partialTrace n B (proj S.rep)).IsHermitian),
      vnEntropyC hHB =
        ((B.card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n B) : ℝ)) * Real.log 2 := by
    intro B _ hHB
    obtain ⟨hred, hidem, htrP⟩ := stabiliser_reduced_proj S B
    have hcardL : Fintype.card L = 2 ^ n := by
      have hc := Module.card_eq_pow_finrank (K := ZMod 2) (V := L)
      simpa [ZMod.card, hdim] using hc
    have hcardLB : Fintype.card (subGroupOn L B) = 2 ^ Module.finrank (ZMod 2) ↥(L ⊓ U n B) :=
      subGroupOn_card_eq_two_pow_finrank L B
    let c : ℝ :=
      ((2 : ℝ) ^ (Bᶜ).card) * (Fintype.card (subGroupOn L B) : ℝ) / (Fintype.card L : ℝ)
    have hc_pos : 0 < c := by
      dsimp only [c]
      have h1 : (0 : ℝ) < (Fintype.card (subGroupOn L B) : ℝ) := by
        rw [hcardLB]; positivity
      have h2 : (0 : ℝ) < (Fintype.card L : ℝ) := by
        rw [hcardL]; positivity
      positivity
    have hc_cast : (c : ℂ) =
        ((2 : ℂ) ^ (Bᶜ).card) * (Fintype.card (subGroupOn L B) : ℂ) / (Fintype.card L : ℂ) := by
      dsimp only [c]; push_cast; rfl
    have hH_eq : partialTrace n B (proj S.rep) = (c : ℂ) • proj (subRepOn S B) := by
      rw [hred, ← hc_cast]
    have hsq : partialTrace n B (proj S.rep) * partialTrace n B (proj S.rep) =
        (c : ℂ) • partialTrace n B (proj S.rep) := by
      rw [hH_eq, smul_mul_smul_comm, hidem, smul_smul]
    have hcard_sum : (Bᶜ).card + B.card = n := by
      calc (Bᶜ).card + B.card = Fintype.card (Fin n) := Finset.card_compl_add_card B
        _ = n := Fintype.card_fin n
    have htr_one : (partialTrace n B (proj S.rep)).trace.re = 1 := by
      have htrC : (partialTrace n B (proj S.rep)).trace = 1 := by
        rw [hH_eq, Matrix.trace_smul, htrP, hc_cast, smul_eq_mul, hcardL, hcardLB]
        push_cast
        have hLB0 : ((2 : ℂ) ^ Module.finrank (ZMod 2) ↥(L ⊓ U n B)) ≠ 0 := pow_ne_zero _ (by norm_num)
        have h2n0 : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero _ (by norm_num)
        field_simp [hLB0, h2n0]
        rw [← pow_add, hcard_sum]
      rw [htrC]; simp
    rw [vnEntropyC_eq_neg_log_of_scaled_idem hHB hc_pos htr_one hsq]
    have hlog : Real.log c =
        ((Module.finrank (ZMod 2) ↥(L ⊓ U n B) : ℝ) - (B.card : ℝ)) * Real.log 2 := by
      dsimp only [c]
      rw [hcardLB, hcardL]
      push_cast
      have hnum : (0 : ℝ) < (2 : ℝ) ^ (Bᶜ).card * (2 : ℝ) ^ Module.finrank (ZMod 2) ↥(L ⊓ U n B) := by
        positivity
      have hden : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
      rw [Real.log_div hnum.ne' hden.ne',
        Real.log_mul (by positivity) (by positivity),
        Real.log_pow, Real.log_pow, Real.log_pow]
      have hcompl_real : ((Bᶜ).card : ℝ) = (n : ℝ) - (B.card : ℝ) := by
        have hcs : ((Bᶜ).card : ℝ) + (B.card : ℝ) = (n : ℝ) := by exact_mod_cast hcard_sum
        linarith
      rw [hcompl_real]
      ring
    rw [hlog]; ring
  have hA := hmain A hH
  have hAc := hmain (Aᶜ) hHc
  refine ⟨hA, ?_⟩
  rw [hA, hAc]
  have hal := AreaLawN.area_law hiso hdim A
  have hal_real : ((A.card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n A) : ℝ)) =
      (((Aᶜ : Finset (Fin n)).card : ℝ) - (Module.finrank (ZMod 2) ↥(L ⊓ U n (Aᶜ)) : ℝ)) := by
    exact_mod_cast hal
  rw [hal_real]

end

end ObeliskV6.Analysis.Information.SystemONormalForm
