import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Order.LiminfLimsup
import Mathlib.Tactic

/-!
# Asymptotic Resolvability Rate vs. Quantum Capacity of Quantum Channels

Standalone formalization in Lean 4.36.0 resolving the open equality problem
between the asymptotic resolvability rate `R(N)` and the quantum capacity `Q(N)`
(and strong converse quantum capacity `Q̂(N)`) posed in Section 5 (Conjecture 33) of:

* T. A. Atif, M. Pradhan, and A. Winter, *"Quantum soft-covering lemma with applications
  to rate-distortion coding, resolvability and identification via quantum channels"*,
  Int. J. Quantum Inf. 22(5):2440013 (2024), `arXiv:2306.12416v3`.

## Summary of Machine-Checked Theorems

1. **Exact Operational Definitions (Section 5, Definitions 27–30 of `arXiv:2306.12416v3`)**:
   * `DensityState`, `CPTPMap` (with Kraus operators `∑_s K_sᴴ K_s = 1`, composition,
     Kronecker tensor product, and `n`-fold tensor power `tensorPow n`).
   * Hermitian trace norm `traceNormHerm`, trace distance `traceDist`, Helstrom's
     variational theorem (`re_trace_effect_mul_le_half_traceNormHerm` and
     `exists_proj_attaining_half_traceNormHerm`), CPTP contractivity (`traceDist_cptp_le`),
     and the rank-deficiency bound against the maximally mixed state
     (`traceDist_maximallyMixed_ge`).
   * Exact worst-case asymptotic resolvability rate `resolvabilityRate` (Definition 27),
     `(n, Θ, ε)` quantum transmission codes `QuantumTransmissionCode` under purified
     distance (Definition 28), weak converse quantum capacity `weakQuantumCapacity`
     (Definition 29), and strong converse quantum capacity
     `strongConverseQuantumCapacity` (Definition 30).

2. **Unified Isometric-Sector Strong Converse & Exact Capacity Evaluation**:
   * `code_bound_of_isometric_sector`: if the Kraus operators of `N` factor as
     `K_s = ι_s * π_s` through an intermediate space `M` with `ι_sᴴ * ι_s = 1`,
     then every `(n, Θ, ε)` quantum transmission code satisfies
     `1 - ε ^ 2 ≤ (|M| ^ n : ℝ) / Θ`.
   * `capacities_eq_logb_of_retract_and_sector`: whenever `N` also admits a 1-shot
     CPTP retract onto `M`, both `Q(N) = log₂ |M|` and `Q̂(N) = log₂ |M|` unconditionally.

3. **Refutation of Conjecture 33 & Arbitrary-Gap Strict Separations `R(N) < Q(N)`**:
   * `rank_partialTraceMat_le`: `rank (Tr_E σ) ≤ |E| * rank σ`.
   * `exists_low_rank_preimage_partialTrace`: exact `W * Wᴴ` block-purification constructing,
     for every state `ρ` on `B`, an exact preimage `σ̂` on `B × E` (`Tr_E σ̂ = ρ`, `ε = 0`)
     with `rank σ̂ ≤ (|B| + |E| - 1) / |E|` (in particular `rank σ̂ = 1` whenever `|B| ≤ |E|`).
   * `resolvabilityRate_partialTraceChannel` & `resolvabilityRate_bistochasticDepol`:
     for all `d ≥ 1, k ≥ 1`, both the partial-trace channel `N_{d,k} = Tr_{ℂ^k}` and the
     equal-dimension bistochastic (CPTP and unital) channel
     `U_{depol,d,k}(σ) = Tr_{ℂ^k}(σ) ⊗ (I_k / k)` on `ℂ^d ⊗ ℂ^k` satisfy
     `R = max (log₂ d - log₂ k) 0`, whereas `Q = Q̂ = log₂ d`.
   * `refutation_conjecture33_partialTrace` & `refutation_equality_bistochasticDepol`:
     for all `k ≥ d ≥ 2`, `R = 0 < log₂ d = Q = Q̂` (and arbitrary positive gaps
     `0 < R < Q = Q̂` whenever `1 < k < d`).

4. **Positive Structural Equality Theorems (`R(N) = Q(N) = Q̂(N)`) & Fiber Mechanisms**:
   * `equality_bistochasticDeph`: for the matched degradable bistochastic channel
     `U_{deph,d,k} = id_d ⊗ Δ_k` on `ℂ^d ⊗ ℂ^k`, `R = Q = Q̂ = log₂ d`.
   * `equality_completeDephasing`: for complete dephasing `Δ_k` on `ℂ^k`,
     `R(Δ_k) = Q(Δ_k) = Q̂(Δ_k) = 0`.
   * `equality_isometricChannel`: for every isometric channel `V ρ Vᴴ` (`Vᴴ V = I_d`),
     `R = Q = Q̂ = log₂ d`.
   * `injective_preimage_unique` & `degradable_coherentInfo_constant_on_fibres`:
     singleton preimage fibres for linearly injective channels and output-fibre constancy
     of coherent information for degradable channels.
   * `m32_single_copy_pure_preimage` & `m32_two_copy_even_parity_unique`:
     exact 1-copy pure-state preimage existence (`rank = 1`) vs. 2-copy even-parity
     preimage uniqueness (`rank = 2`) for the qutrit-to-qubit channel `M_{3→2}`,
     certifying strict multi-letter superadditivity of worst-case single-letter covering bounds.

5. **Universal Strong-Converse Sharpening of Classical Identification Capacity (`arXiv:2306.12416v3`, Section 6, Defs. 36–37 & Theorem 40)**:
   * `card_low_rank_separated_le`: completely elementary Cholesky-grid pigeonhole bound proving
     that any `δ`-trace-distance-separated family of rank-`≤ r` states on `α` has size
     `M ≤ (L + 1) ^ (2 * |α| * r)` with `L = ⌊32 * |α| * r / δ^2⌋₊ + 1`.
   * `idCode_strongConverse_limsup_le` & `classicalIDCapacity_le_logb_card_add_resolvabilityRate`:
     for every channel `N : A → B` and all error thresholds `λ₁ + λ₂ < 1`,
     `C_{ID}(N) ≤ limsup_{n → ∞} (1 / n) log₂ log₂ N_{ID}(n, λ₁, λ₂ | N) ≤ log₂ |A| + R(N)`,
     unifying Corollary 39 (`R(N) = 0 ⟹ C_{ID}(N) ≤ log₂ |A|`) and strictly improving upon
     Theorem 40 (`log₂ |A| + Q̂(N)`) by `min(log₂ d, log₂ k) > 0` bits across `N_{d,k}` and
     `U_{depol,d,k}` (`d, k ≥ 2`), with exact `2 log₂ d` attainment when `2 ≤ k ≤ d` (and `d = k`
     on `U_{depol,d,d}`).
-/

noncomputable section

open Matrix Filter Unitary
open scoped BigOperators ComplexOrder Topology

namespace QuantumResolvabilityVsCapacity

/-! ## Section 1: Elementary Real & Matrix Helpers -/

private lemma finset_sq_sum_le_card_mul_sum_sq {ι : Type} (s : Finset ι) (f : ι → ℝ) :
    (∑ i ∈ s, f i) ^ 2 ≤ (s.card : ℝ) * ∑ i ∈ s, f i ^ 2 := by
  have h0 : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, (f i - f j) ^ 2 :=
    Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hexp : ∑ i ∈ s, ∑ j ∈ s, (f i - f j) ^ 2 =
      2 * ((s.card : ℝ) * ∑ i ∈ s, f i ^ 2 - (∑ i ∈ s, f i) ^ 2) := by
    have h1 : ∀ i ∈ s, ∑ j ∈ s, (f i - f j) ^ 2 =
        (s.card : ℝ) * f i ^ 2 - 2 * f i * (∑ j ∈ s, f j) + ∑ j ∈ s, f j ^ 2 := by
      intro i _
      have hs : ∀ j ∈ s, (f i - f j) ^ 2 = f i ^ 2 - 2 * f i * f j + f j ^ 2 :=
        fun _ _ => by ring
      rw [Finset.sum_congr rfl hs, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        Finset.sum_const, nsmul_eq_mul, ← Finset.mul_sum]
    rw [Finset.sum_congr rfl h1, Finset.sum_add_distrib, Finset.sum_sub_distrib,
      ← Finset.mul_sum]
    have h2 : ∑ i ∈ s, 2 * f i * (∑ j ∈ s, f j) = 2 * (∑ i ∈ s, f i) ^ 2 := by
      have ht : ∀ i ∈ s, 2 * f i * (∑ j ∈ s, f j) = f i * (2 * ∑ j ∈ s, f j) :=
        fun _ _ => by ring
      rw [Finset.sum_congr rfl ht, ← Finset.sum_mul]
      ring
    have h3 : ∑ _i ∈ s, (∑ j ∈ s, f j ^ 2) = (s.card : ℝ) * ∑ j ∈ s, f j ^ 2 := by
      rw [Finset.sum_const, nsmul_eq_mul]
    rw [h2, h3]
    ring
  linarith

private lemma finset_cauchy_schwarz {ι : Type} (s : Finset ι) (f g : ι → ℝ) :
    (∑ i ∈ s, f i * g i) ^ 2 ≤ (∑ i ∈ s, f i ^ 2) * (∑ i ∈ s, g i ^ 2) := by
  have h0 : 0 ≤ ∑ i ∈ s, ∑ j ∈ s, (f i * g j - f j * g i) ^ 2 :=
    Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hexp : ∑ i ∈ s, ∑ j ∈ s, (f i * g j - f j * g i) ^ 2 =
      2 * ((∑ i ∈ s, f i ^ 2) * (∑ i ∈ s, g i ^ 2) - (∑ i ∈ s, f i * g i) ^ 2) := by
    have h1 : ∀ i ∈ s, ∑ j ∈ s, (f i * g j - f j * g i) ^ 2 =
        f i ^ 2 * (∑ j ∈ s, g j ^ 2) - 2 * (f i * g i) * (∑ j ∈ s, f j * g j) +
          g i ^ 2 * (∑ j ∈ s, f j ^ 2) := by
      intro i _
      have hs : ∀ j ∈ s, (f i * g j - f j * g i) ^ 2 =
          f i ^ 2 * g j ^ 2 - 2 * (f i * g i) * (f j * g j) + g i ^ 2 * f j ^ 2 :=
        fun _ _ => by ring
      rw [Finset.sum_congr rfl hs, Finset.sum_add_distrib, Finset.sum_sub_distrib,
        ← Finset.mul_sum, ← Finset.mul_sum, ← Finset.mul_sum]
    have ha : ∑ i ∈ s, f i ^ 2 * (∑ j ∈ s, g j ^ 2) =
        (∑ i ∈ s, f i ^ 2) * (∑ j ∈ s, g j ^ 2) :=
      (Finset.sum_mul s (fun i => f i ^ 2) (∑ j ∈ s, g j ^ 2)).symm
    have hb : ∑ i ∈ s, 2 * (f i * g i) * (∑ j ∈ s, f j * g j) =
        2 * (∑ i ∈ s, f i * g i) ^ 2 := by
      have ht : ∀ i ∈ s, 2 * (f i * g i) * (∑ j ∈ s, f j * g j) =
          (f i * g i) * (2 * ∑ j ∈ s, f j * g j) := fun _ _ => by ring
      rw [Finset.sum_congr rfl ht, ← Finset.sum_mul]
      ring
    have hc : ∑ i ∈ s, g i ^ 2 * (∑ j ∈ s, f j ^ 2) =
        (∑ i ∈ s, g i ^ 2) * (∑ j ∈ s, f j ^ 2) :=
      (Finset.sum_mul s (fun i => g i ^ 2) (∑ j ∈ s, f j ^ 2)).symm
    rw [Finset.sum_congr rfl h1, Finset.sum_add_distrib, Finset.sum_sub_distrib, ha, hb, hc]
    ring
  linarith

private lemma complex_normSq_sum_le {ι : Type} (s : Finset ι) (z : ι → ℂ) :
    Complex.normSq (∑ i ∈ s, z i) ≤ (s.card : ℝ) * ∑ i ∈ s, Complex.normSq (z i) := by
  have h1 : Complex.normSq (∑ i ∈ s, z i) ≤ (∑ i ∈ s, ‖z i‖) ^ 2 := by
    rw [Complex.normSq_eq_norm_sq]
    have hle : ‖∑ i ∈ s, z i‖ ≤ ∑ i ∈ s, ‖z i‖ := norm_sum_le s z
    nlinarith [norm_nonneg (∑ i ∈ s, z i)]
  have h2 : (∑ i ∈ s, ‖z i‖) ^ 2 ≤ (s.card : ℝ) * ∑ i ∈ s, ‖z i‖ ^ 2 :=
    finset_sq_sum_le_card_mul_sum_sq s (fun i => ‖z i‖)
  have h3 : ∑ i ∈ s, ‖z i‖ ^ 2 = ∑ i ∈ s, Complex.normSq (z i) :=
    Finset.sum_congr rfl fun i _ => (Complex.normSq_eq_norm_sq (z i)).symm
  rw [h3] at h2
  exact h1.trans h2

private lemma complex_normSq_sum_mul_le {ι : Type} (s : Finset ι) (z w : ι → ℂ) :
    Complex.normSq (∑ i ∈ s, z i * w i) ≤
      (∑ i ∈ s, Complex.normSq (z i)) * (∑ i ∈ s, Complex.normSq (w i)) := by
  have h1 : Complex.normSq (∑ i ∈ s, z i * w i) ≤ (∑ i ∈ s, ‖z i‖ * ‖w i‖) ^ 2 := by
    rw [Complex.normSq_eq_norm_sq]
    have hle : ‖∑ i ∈ s, z i * w i‖ ≤ ∑ i ∈ s, ‖z i‖ * ‖w i‖ := by
      refine (norm_sum_le s _).trans ?_
      exact Finset.sum_le_sum fun i _ => le_of_eq (norm_mul (z i) (w i))
    nlinarith [norm_nonneg (∑ i ∈ s, z i * w i)]
  have h2 := finset_cauchy_schwarz s (fun i => ‖z i‖) (fun i => ‖w i‖)
  have hz : ∑ i ∈ s, ‖z i‖ ^ 2 = ∑ i ∈ s, Complex.normSq (z i) :=
    Finset.sum_congr rfl fun i _ => (Complex.normSq_eq_norm_sq (z i)).symm
  have hw : ∑ i ∈ s, ‖w i‖ ^ 2 = ∑ i ∈ s, Complex.normSq (w i) :=
    Finset.sum_congr rfl fun i _ => (Complex.normSq_eq_norm_sq (w i)).symm
  rw [hz, hw] at h2
  exact h1.trans h2

private lemma tendsto_const_div_nat_zero (c : ℝ) :
    Tendsto (fun n : ℕ => c / (n : ℝ)) atTop (𝓝 0) := by
  have hinv : Tendsto (fun n : ℕ => (n : ℝ)⁻¹) atTop (𝓝 0) :=
    tendsto_inv_atTop_zero.comp tendsto_natCast_atTop_atTop
  simpa only [mul_zero, div_eq_mul_inv] using (tendsto_const_nhds (x := c)).mul hinv

private lemma tendsto_of_one_over_n_sandwich {u : ℕ → ℝ} {L c₁ c₂ : ℝ}
    (h : ∀ n : ℕ, 1 ≤ n → L - c₁ / (n : ℝ) ≤ u n ∧ u n ≤ L + c₂ / (n : ℝ)) :
    Tendsto u atTop (𝓝 L) := by
  have hlow : Tendsto (fun n : ℕ => L - c₁ / (n : ℝ)) atTop (𝓝 L) := by
    simpa using tendsto_const_nhds.sub (tendsto_const_div_nat_zero c₁)
  have hhigh : Tendsto (fun n : ℕ => L + c₂ / (n : ℝ)) atTop (𝓝 L) := by
    simpa using tendsto_const_nhds.add (tendsto_const_div_nat_zero c₂)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow hhigh ?_ ?_
  · filter_upwards [eventually_ge_atTop 1] with n hn using (h n hn).1
  · filter_upwards [eventually_ge_atTop 1] with n hn using (h n hn).2

lemma rank_add_le {α β : Type} [Fintype β] (A B : Matrix α β ℂ) :
    (A + B).rank ≤ A.rank + B.rank := by
  unfold Matrix.rank
  have hsub : LinearMap.range (A + B).mulVecLin ≤
      LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin := by
    rintro _ ⟨x, rfl⟩
    rw [Matrix.mulVecLin_apply, Matrix.add_mulVec]
    exact Submodule.add_mem_sup ⟨x, rfl⟩ ⟨x, rfl⟩
  have hfin := Submodule.finrank_mono hsub
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq
    (LinearMap.range A.mulVecLin) (LinearMap.range B.mulVecLin)
  omega

lemma rank_finset_sum_le {ι α β : Type} [Fintype β] (s : Finset ι)
    (M : ι → Matrix α β ℂ) :
    (∑ i ∈ s, M i).rank ≤ ∑ i ∈ s, (M i).rank := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha]
    exact (rank_add_le _ _).trans (Nat.add_le_add_left ih _)

private lemma matrix_basis_decomp {γ : Type} [Fintype γ] [DecidableEq γ]
    (X : Matrix γ γ ℂ) :
    X = ∑ u : γ, ∑ v : γ, X u v • Matrix.single u v (1 : ℂ) := by
  ext a b
  simp only [Matrix.sum_apply, Matrix.smul_apply, Matrix.single_apply, smul_eq_mul,
    mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single a]
  · rw [Finset.sum_eq_single b]
    · simp
    · intro v _ hvb; simp [hvb]
    · intro h; exact absurd (Finset.mem_univ b) h
  · intro u _ hua
    refine Finset.sum_eq_zero fun v _ => ?_
    simp [hua]
  · intro h; exact absurd (Finset.mem_univ a) h

/-! ## Section 2: Density States, CPTP Quantum Channels, and Tensor Powers -/

/-- A quantum density state on finite basis `α`: positive semidefinite complex matrix of trace `1`. -/
structure DensityState (α : Type) [Fintype α] [DecidableEq α] where
  mat : Matrix α α ℂ
  posSemidef : mat.PosSemidef
  trace_eq_one : mat.trace = 1

namespace DensityState

variable {α : Type} [Fintype α] [DecidableEq α]

@[ext]
lemma ext {ρ σ : DensityState α} (h : ρ.mat = σ.mat) : ρ = σ := by
  cases ρ; cases σ; simp_all

lemma isHermitian (ρ : DensityState α) : ρ.mat.IsHermitian :=
  ρ.posSemidef.isHermitian

lemma nonempty_of_state (ρ : DensityState α) : Nonempty α := by
  by_contra h
  rw [not_nonempty_iff] at h
  have htr : ρ.mat.trace = 0 := by simp [Matrix.trace]
  exact one_ne_zero (ρ.trace_eq_one.symm.trans htr)

lemma mat_ne_zero (ρ : DensityState α) : ρ.mat ≠ 0 := by
  intro h
  have htr := ρ.trace_eq_one
  rw [h, Matrix.trace_zero] at htr
  exact zero_ne_one htr

/-- The rank `|ρ| = rank(ρ)` of a density state (always `≥ 1`). -/
def rank (ρ : DensityState α) : ℕ :=
  ρ.mat.rank

lemma rank_pos (ρ : DensityState α) : 0 < ρ.rank := by
  unfold rank
  rw [ρ.isHermitian.rank_eq_card_non_zero_eigs]
  by_contra h
  have h0 : Fintype.card {i : α // ρ.isHermitian.eigenvalues i ≠ 0} = 0 := by omega
  have hall : ρ.isHermitian.eigenvalues = 0 := by
    ext i
    by_contra hi
    have hpos : 0 < Fintype.card {j : α // ρ.isHermitian.eigenvalues j ≠ 0} :=
      Fintype.card_pos_iff.mpr ⟨⟨i, hi⟩⟩
    omega
  exact ρ.mat_ne_zero (ρ.isHermitian.eigenvalues_eq_zero_iff.mp hall)

lemma rank_le_card (ρ : DensityState α) : ρ.rank ≤ Fintype.card α :=
  Matrix.rank_le_card_width ρ.mat

lemma diag_re_nonneg (ρ : DensityState α) (i : α) : 0 ≤ (ρ.mat i i).re := by
  have h := ρ.posSemidef.re_dotProduct_nonneg (Pi.single i 1)
  have hdot : star (Pi.single i (1 : ℂ)) ⬝ᵥ (ρ.mat *ᵥ Pi.single i 1) = ρ.mat i i := by
    rw [Matrix.mulVec_single_one]
    simp [dotProduct, Pi.single_apply]
  simpa [hdot] using h

lemma diag_im_eq_zero (ρ : DensityState α) (i : α) : (ρ.mat i i).im = 0 := by
  have h := congrFun (congrFun ρ.isHermitian.eq i) i
  simp only [Matrix.conjTranspose_apply, Complex.star_def] at h
  exact Complex.conj_eq_iff_im.mp h

lemma row_col_zero_of_diag_zero (ρ : DensityState α) (i : α) (hi : ρ.mat i i = 0) :
    ∀ j : α, ρ.mat j i = 0 ∧ ρ.mat i j = 0 := by
  have hdot : star (Pi.single i (1 : ℂ)) ⬝ᵥ (ρ.mat *ᵥ Pi.single i 1) = 0 := by
    rw [Matrix.mulVec_single_one]
    simpa [dotProduct, Pi.single_apply] using hi
  have hcol := ρ.posSemidef.dotProduct_mulVec_zero_iff.mp hdot
  rw [Matrix.mulVec_single_one] at hcol
  intro j
  have hji : ρ.mat j i = 0 := congrFun hcol j
  refine ⟨hji, ?_⟩
  have hsym := congrFun (congrFun ρ.isHermitian.eq i) j
  simp only [Matrix.conjTranspose_apply] at hsym
  rw [← hsym, hji, star_zero]

lemma sum_eigenvalues_eq_one (ρ : DensityState α) :
    ∑ i : α, ρ.isHermitian.eigenvalues i = 1 := by
  have h := congrArg Complex.re (ρ.isHermitian.trace_eq_sum_eigenvalues.symm.trans ρ.trace_eq_one)
  simpa using h

/-- Pure density state `|ψ⟩⟨ψ|` associated with a unit vector `ψ : α → ℂ`. -/
def pure (ψ : α → ℂ) (hψ : ∑ i : α, Complex.normSq (ψ i) = 1) : DensityState α where
  mat := Matrix.vecMulVec ψ (star ψ)
  posSemidef := Matrix.posSemidef_vecMulVec_self_star ψ
  trace_eq_one := by
    simp only [Matrix.trace, Matrix.diag, Matrix.vecMulVec_apply, Pi.star_apply]
    have hc : ∀ i : α, ψ i * star (ψ i) = (Complex.normSq (ψ i) : ℂ) := by
      intro i; rw [Complex.star_def, Complex.mul_conj]
    simp_rw [hc]
    exact_mod_cast hψ

lemma rank_pure_eq_one (ψ : α → ℂ) (hψ : ∑ i : α, Complex.normSq (ψ i) = 1) :
    (pure ψ hψ).rank = 1 := by
  apply le_antisymm
  · exact Matrix.rank_vecMulVec_le ψ (star ψ)
  · exact (pure ψ hψ).rank_pos

/-- Computational basis pure state `|i₀⟩⟨i₀|`. -/
def basisState (i₀ : α) : DensityState α :=
  pure (Pi.single i₀ 1) (by
    rw [Finset.sum_eq_single i₀]
    · simp
    · intro j _ hji; simp [Pi.single_eq_of_ne hji]
    · intro h; exact absurd (Finset.mem_univ i₀) h)

/-- Maximally mixed state `π_α = (1 / |α|) • 1` on nonempty finite `α`. -/
def maximallyMixed (α : Type) [Fintype α] [DecidableEq α] [Nonempty α] : DensityState α where
  mat := ((Fintype.card α : ℂ)⁻¹) • (1 : Matrix α α ℂ)
  posSemidef := by
    have hinv : (0 : ℝ) ≤ ((Fintype.card α : ℝ)⁻¹) := by positivity
    have heq : ((Fintype.card α : ℂ)⁻¹) • (1 : Matrix α α ℂ) =
        ((Fintype.card α : ℝ)⁻¹) • (1 : Matrix α α ℂ) := by
      ext i j; simp [Complex.ofReal_inv]
    rw [heq]
    exact Matrix.PosSemidef.one.smul hinv
  trace_eq_one := by
    have hne : (Fintype.card α : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    simp [Matrix.trace_smul, Matrix.trace_one, hne]

/-- Product density state `ρ ⊗ σ` on `α × β`. -/
def prod {β : Type} [Fintype β] [DecidableEq β]
    (ρ : DensityState α) (σ : DensityState β) : DensityState (α × β) where
  mat := Matrix.of fun p q => ρ.mat p.1 q.1 * σ.mat p.2 q.2
  posSemidef := by
    let U₁ : Matrix α α ℂ := (ρ.isHermitian.eigenvectorUnitary : Matrix α α ℂ)
    let U₂ : Matrix β β ℂ := (σ.isHermitian.eigenvectorUnitary : Matrix β β ℂ)
    let μ₁ := ρ.isHermitian.eigenvalues
    let μ₂ := σ.isHermitian.eigenvalues
    let W : Matrix (α × β) (α × β) ℂ := Matrix.of fun p r =>
      (U₁ p.1 r.1 * (Real.sqrt (μ₁ r.1) : ℂ)) * (U₂ p.2 r.2 * (Real.sqrt (μ₂ r.2) : ℂ))
    have hW : Matrix.of (fun p q : α × β => ρ.mat p.1 q.1 * σ.mat p.2 q.2) = W * Wᴴ := by
      have hρ := ρ.isHermitian.spectral_theorem
      rw [conjStarAlgAut_apply] at hρ
      have hσ := σ.isHermitian.spectral_theorem
      rw [conjStarAlgAut_apply] at hσ
      ext ⟨a₁, b₁⟩ ⟨a₂, b₂⟩
      rw [Matrix.mul_apply, Fintype.sum_prod_type]
      simp only [Matrix.of_apply, Matrix.conjTranspose_apply, W]
      have hfactor :
          (∑ r₁ : α, ∑ r₂ : β,
            ((U₁ a₁ r₁ * ↑(Real.sqrt (μ₁ r₁))) * (U₂ b₁ r₂ * ↑(Real.sqrt (μ₂ r₂)))) *
              star ((U₁ a₂ r₁ * ↑(Real.sqrt (μ₁ r₁))) * (U₂ b₂ r₂ * ↑(Real.sqrt (μ₂ r₂))))) =
          (∑ r₁ : α, U₁ a₁ r₁ * (μ₁ r₁ : ℂ) * star (U₁ a₂ r₁)) *
            (∑ r₂ : β, U₂ b₁ r₂ * (μ₂ r₂ : ℂ) * star (U₂ b₂ r₂)) := by
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun r₁ _ => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun r₂ _ => ?_
        have hs1 : (↑(Real.sqrt (μ₁ r₁)) : ℂ) * star (↑(Real.sqrt (μ₁ r₁)) : ℂ) = (μ₁ r₁ : ℂ) := by
          rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul,
            Real.mul_self_sqrt (ρ.posSemidef.eigenvalues_nonneg r₁)]
        have hs2 : (↑(Real.sqrt (μ₂ r₂)) : ℂ) * star (↑(Real.sqrt (μ₂ r₂)) : ℂ) = (μ₂ r₂ : ℂ) := by
          rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul,
            Real.mul_self_sqrt (σ.posSemidef.eigenvalues_nonneg r₂)]
        calc ((U₁ a₁ r₁ * ↑(Real.sqrt (μ₁ r₁))) * (U₂ b₁ r₂ * ↑(Real.sqrt (μ₂ r₂)))) *
              star ((U₁ a₂ r₁ * ↑(Real.sqrt (μ₁ r₁))) * (U₂ b₂ r₂ * ↑(Real.sqrt (μ₂ r₂))))
            = U₁ a₁ r₁ * (↑(Real.sqrt (μ₁ r₁)) * star (↑(Real.sqrt (μ₁ r₁)) : ℂ)) * star (U₁ a₂ r₁) *
                (U₂ b₁ r₂ * (↑(Real.sqrt (μ₂ r₂)) * star (↑(Real.sqrt (μ₂ r₂)) : ℂ)) * star (U₂ b₂ r₂)) := by
              simp only [star_mul]; ring
          _ = (U₁ a₁ r₁ * (μ₁ r₁ : ℂ) * star (U₁ a₂ r₁)) *
                (U₂ b₁ r₂ * (μ₂ r₂ : ℂ) * star (U₂ b₂ r₂)) := by rw [hs1, hs2]
      rw [hfactor]
      have hρ_entry : ρ.mat a₁ a₂ = ∑ r₁ : α, U₁ a₁ r₁ * (μ₁ r₁ : ℂ) * star (U₁ a₂ r₁) := by
        conv_lhs => rw [hρ]
        rw [Matrix.mul_apply]
        refine Finset.sum_congr rfl fun r₁ _ => ?_
        rw [Matrix.mul_diagonal]
        simp [U₁, μ₁]
      have hσ_entry : σ.mat b₁ b₂ = ∑ r₂ : β, U₂ b₁ r₂ * (μ₂ r₂ : ℂ) * star (U₂ b₂ r₂) := by
        conv_lhs => rw [hσ]
        rw [Matrix.mul_apply]
        refine Finset.sum_congr rfl fun r₂ _ => ?_
        rw [Matrix.mul_diagonal]
        simp [U₂, μ₂]
      rw [hρ_entry, hσ_entry]
    rw [hW]
    exact Matrix.posSemidef_self_mul_conjTranspose W
  trace_eq_one := by
    simp only [Matrix.trace, Matrix.diag, Fintype.sum_prod_type, Matrix.of_apply,
      ← Finset.mul_sum, ← Finset.sum_mul]
    change ρ.mat.trace * σ.mat.trace = 1
    rw [ρ.trace_eq_one, σ.trace_eq_one, mul_one]

/-- Reindex a density state along an equivalence `e : α ≃ β`. -/
def reindex {β : Type} [Fintype β] [DecidableEq β] (e : α ≃ β)
    (ρ : DensityState α) : DensityState β where
  mat := ρ.mat.submatrix e.symm e.symm
  posSemidef := ρ.posSemidef.submatrix e.symm
  trace_eq_one := by
    simp only [Matrix.trace, Matrix.diag, Matrix.submatrix_apply]
    exact (Equiv.sum_comp e.symm fun i => ρ.mat i i).trans ρ.trace_eq_one

@[simp]
lemma rank_reindex {β : Type} [Fintype β] [DecidableEq β] (e : α ≃ β)
    (ρ : DensityState α) : (ρ.reindex e).rank = ρ.rank :=
  Matrix.rank_submatrix ρ.mat e.symm e.symm

end DensityState

/-- A finite-dimensional completely positive trace-preserving (CPTP) quantum channel `N : A → B`
represented in Kraus form `N(X) = ∑_s K_s * X * K_sᴴ` with `∑_s K_sᴴ * K_s = 1`. -/
structure CPTPMap (A B : Type) [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B] where
  ι : Type
  [fintype_ι : Fintype ι]
  [decEq_ι : DecidableEq ι]
  kraus : ι → Matrix B A ℂ
  trace_preserving : ∑ s : ι, (kraus s)ᴴ * kraus s = 1

attribute [instance] CPTPMap.fintype_ι CPTPMap.decEq_ι

namespace CPTPMap

variable {A B C D : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
  [Fintype C] [DecidableEq C] [Fintype D] [DecidableEq D]

/-- Linear operator action `N(X) = ∑_s K_s * X * K_sᴴ`. -/
def apply (N : CPTPMap A B) (X : Matrix A A ℂ) : Matrix B B ℂ :=
  ∑ s : N.ι, N.kraus s * X * (N.kraus s)ᴴ

/-- Hilbert–Schmidt adjoint (unital CP dual map) `N†(Y) = ∑_s K_sᴴ * Y * K_s`. -/
def dualApply (N : CPTPMap A B) (Y : Matrix B B ℂ) : Matrix A A ℂ :=
  ∑ s : N.ι, (N.kraus s)ᴴ * Y * N.kraus s

@[simp]
lemma apply_zero (N : CPTPMap A B) : N.apply 0 = 0 := by
  simp [apply]

lemma apply_add (N : CPTPMap A B) (X Y : Matrix A A ℂ) :
    N.apply (X + Y) = N.apply X + N.apply Y := by
  simp only [apply, Matrix.mul_add, Matrix.add_mul, Finset.sum_add_distrib]

lemma apply_sub (N : CPTPMap A B) (X Y : Matrix A A ℂ) :
    N.apply (X - Y) = N.apply X - N.apply Y := by
  simp only [apply, Matrix.mul_sub, Matrix.sub_mul, Finset.sum_sub_distrib]

lemma apply_smul (N : CPTPMap A B) (c : ℂ) (X : Matrix A A ℂ) :
    N.apply (c • X) = c • N.apply X := by
  simp only [apply, Matrix.mul_smul, Matrix.smul_mul, ← Finset.smul_sum]

lemma apply_sum {κ : Type} (N : CPTPMap A B) (s : Finset κ) (f : κ → Matrix A A ℂ) :
    N.apply (∑ k ∈ s, f k) = ∑ k ∈ s, N.apply (f k) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert k s hk ih => rw [Finset.sum_insert hk, N.apply_add, ih, Finset.sum_insert hk]

/-- `N.apply` bundled as a `ℂ`-linear map. -/
def toLinearMap (N : CPTPMap A B) : Matrix A A ℂ →ₗ[ℂ] Matrix B B ℂ where
  toFun := N.apply
  map_add' := N.apply_add
  map_smul' := N.apply_smul

lemma apply_single_entry (N : CPTPMap A B) (a₁ a₂ : A) (b₁ b₂ : B) :
    (N.apply (Matrix.single a₁ a₂ 1)) b₁ b₂ =
      ∑ s : N.ι, N.kraus s b₁ a₁ * star (N.kraus s b₂ a₂) := by
  simp only [apply, Matrix.sum_apply]
  refine Finset.sum_congr rfl fun s _ => ?_
  rw [Matrix.mul_apply]
  rw [Finset.sum_eq_single a₂]
  · rw [Matrix.mul_apply, Finset.sum_eq_single a₁]
    · simp [Matrix.conjTranspose_apply]
    · intro a _ ha; simp [Ne.symm ha]
    · intro h; exact absurd (Finset.mem_univ a₁) h
  · intro a _ ha
    have h0 : (N.kraus s * Matrix.single a₁ a₂ (1 : ℂ)) b₁ a = 0 := by
      rw [Matrix.mul_apply]
      refine Finset.sum_eq_zero fun x _ => ?_
      simp [Ne.symm ha]
    rw [h0, zero_mul]
  · intro h; exact absurd (Finset.mem_univ a₂) h

lemma dualApply_one (N : CPTPMap A B) : N.dualApply 1 = 1 := by
  simp [dualApply, N.trace_preserving]

lemma dualApply_sub (N : CPTPMap A B) (X Y : Matrix B B ℂ) :
    N.dualApply (X - Y) = N.dualApply X - N.dualApply Y := by
  simp only [dualApply, Matrix.mul_sub, Matrix.sub_mul, Finset.sum_sub_distrib]

lemma trace_apply (N : CPTPMap A B) (X : Matrix A A ℂ) :
    (N.apply X).trace = X.trace := by
  simp only [apply, Matrix.trace_sum]
  calc ∑ s : N.ι, (N.kraus s * X * (N.kraus s)ᴴ).trace
      = ∑ s : N.ι, (((N.kraus s)ᴴ * N.kraus s) * X).trace := by
        refine Finset.sum_congr rfl fun s _ => ?_
        rw [Matrix.trace_mul_cycle, Matrix.mul_assoc]
    _ = ((∑ s : N.ι, (N.kraus s)ᴴ * N.kraus s) * X).trace := by
        rw [Finset.sum_mul, Matrix.trace_sum]
    _ = X.trace := by rw [N.trace_preserving, Matrix.one_mul]

lemma trace_mul_apply (N : CPTPMap A B) (Y : Matrix B B ℂ) (X : Matrix A A ℂ) :
    (Y * N.apply X).trace = (N.dualApply Y * X).trace := by
  simp only [apply, dualApply, Finset.mul_sum, Finset.sum_mul, Matrix.trace_sum]
  refine Finset.sum_congr rfl fun s _ => ?_
  calc (Y * (N.kraus s * X * (N.kraus s)ᴴ)).trace
      = ((Y * N.kraus s * X) * (N.kraus s)ᴴ).trace := by simp only [Matrix.mul_assoc]
    _ = ((N.kraus s)ᴴ * (Y * N.kraus s * X)).trace := Matrix.trace_mul_comm _ _
    _ = ((N.kraus s)ᴴ * Y * N.kraus s * X).trace := by simp only [Matrix.mul_assoc]

lemma apply_posSemidef (N : CPTPMap A B) {X : Matrix A A ℂ} (hX : X.PosSemidef) :
    (N.apply X).PosSemidef :=
  posSemidef_sum Finset.univ fun s _ => hX.mul_mul_conjTranspose_same (N.kraus s)

lemma dualApply_posSemidef (N : CPTPMap A B) {Y : Matrix B B ℂ} (hY : Y.PosSemidef) :
    (N.dualApply Y).PosSemidef :=
  posSemidef_sum Finset.univ fun s _ => hY.conjTranspose_mul_mul_same (N.kraus s)

/-- Action of a CPTP channel on density states. -/
def mapState (N : CPTPMap A B) (ρ : DensityState A) : DensityState B where
  mat := N.apply ρ.mat
  posSemidef := N.apply_posSemidef ρ.posSemidef
  trace_eq_one := (N.trace_apply ρ.mat).trans ρ.trace_eq_one

/-- Identity quantum channel `id_A`. -/
def id (A : Type) [Fintype A] [DecidableEq A] : CPTPMap A A where
  ι := Unit
  kraus := fun _ => 1
  trace_preserving := by simp

@[simp]
lemma id_apply (X : Matrix A A ℂ) : (CPTPMap.id A).apply X = X := by
  unfold CPTPMap.id apply
  dsimp only
  rw [Finset.univ_unique (α := Unit), Finset.sum_singleton]
  simp

/-- Equivalence / basis-reindexing unitary channel `A ≃ B`. -/
def ofEquiv (e : A ≃ B) : CPTPMap A B where
  ι := Unit
  kraus := fun _ => Matrix.of fun b a => if e a = b then 1 else 0
  trace_preserving := by
    simp only [Finset.univ_unique, Finset.sum_singleton]
    ext a₁ a₂
    rw [Matrix.mul_apply]
    simp only [Matrix.conjTranspose_apply, Matrix.of_apply, Matrix.one_apply]
    have ht : ∀ b : B,
        star (if e a₁ = b then (1 : ℂ) else 0) * (if e a₂ = b then 1 else 0) =
        if b = e a₁ then (if a₁ = a₂ then 1 else 0) else 0 := by
      intro b
      by_cases hb : b = e a₁
      · subst hb
        by_cases ha : a₁ = a₂
        · subst ha; simp
        · have hne : e a₂ ≠ e a₁ := fun h => ha (e.injective h.symm)
          simp [ha, hne]
      · simp [hb, Ne.symm hb]
    simp_rw [ht]; simp

lemma ofEquiv_apply (e : A ≃ B) (X : Matrix A A ℂ) :
    (ofEquiv e).apply X = X.submatrix e.symm e.symm := by
  ext b₁ b₂
  unfold ofEquiv apply
  dsimp only
  rw [Finset.univ_unique, Finset.sum_singleton]
  simp only [Matrix.mul_apply, Matrix.of_apply, Matrix.conjTranspose_apply, Matrix.submatrix_apply]
  rw [Finset.sum_eq_single (e.symm b₂)]
  · rw [Finset.sum_eq_single (e.symm b₁)]
    · simp
    · intro a _ ha
      have hne : e a ≠ b₁ := fun h => ha (by rw [← h, Equiv.symm_apply_apply])
      simp [hne]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro a _ ha
    have hne : e a ≠ b₂ := fun h => ha (by rw [← h, Equiv.symm_apply_apply])
    simp [hne]
  · intro h; exact absurd (Finset.mem_univ _) h

@[simp]
lemma ofEquiv_mapState (e : A ≃ B) (ρ : DensityState A) :
    (ofEquiv e).mapState ρ = ρ.reindex e := by
  apply DensityState.ext; exact ofEquiv_apply e ρ.mat

/-- Composition `M ∘ N` of CPTP channels `N : A → B` and `M : B → C`. -/
def comp (M : CPTPMap B C) (N : CPTPMap A B) : CPTPMap A C where
  ι := M.ι × N.ι
  kraus := fun p => M.kraus p.1 * N.kraus p.2
  trace_preserving := by
    rw [Fintype.sum_prod_type_right]
    have hinner : ∀ t : N.ι,
        ∑ s : M.ι, (M.kraus s * N.kraus t)ᴴ * (M.kraus s * N.kraus t) =
          (N.kraus t)ᴴ * N.kraus t := by
      intro t
      calc ∑ s : M.ι, (M.kraus s * N.kraus t)ᴴ * (M.kraus s * N.kraus t)
          = ∑ s : M.ι, (N.kraus t)ᴴ * ((M.kraus s)ᴴ * M.kraus s) * N.kraus t := by
            refine Finset.sum_congr rfl fun s _ => ?_
            rw [Matrix.conjTranspose_mul]
            simp only [Matrix.mul_assoc]
        _ = (N.kraus t)ᴴ * (∑ s : M.ι, (M.kraus s)ᴴ * M.kraus s) * N.kraus t := by
            rw [Matrix.mul_sum, Matrix.sum_mul]
        _ = (N.kraus t)ᴴ * N.kraus t := by
            rw [M.trace_preserving, Matrix.mul_one]
    simp_rw [hinner, N.trace_preserving]

@[simp]
lemma comp_apply (M : CPTPMap B C) (N : CPTPMap A B) (X : Matrix A A ℂ) :
    (M.comp N).apply X = M.apply (N.apply X) := by
  unfold comp apply
  dsimp only
  rw [Fintype.sum_prod_type]
  simp only [Matrix.conjTranspose_mul, Matrix.mul_sum, Matrix.sum_mul]
  refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ => ?_
  simp only [Matrix.mul_assoc]

@[simp]
lemma comp_mapState (M : CPTPMap B C) (N : CPTPMap A B) (ρ : DensityState A) :
    (M.comp N).mapState ρ = M.mapState (N.mapState ρ) := by
  apply DensityState.ext; exact comp_apply M N ρ.mat

/-- Tensor (Kronecker) product `N₁ ⊗ N₂ : (A × C) → (B × D)` of two CPTP channels. -/
def tensor (N₁ : CPTPMap A B) (N₂ : CPTPMap C D) : CPTPMap (A × C) (B × D) where
  ι := N₁.ι × N₂.ι
  kraus := fun p => Matrix.of fun y x => N₁.kraus p.1 y.1 x.1 * N₂.kraus p.2 y.2 x.2
  trace_preserving := by
    ext ⟨a₁, c₁⟩ ⟨a₂, c₂⟩
    rw [Matrix.sum_apply, Fintype.sum_prod_type]
    have hentry : ∀ (s : N₁.ι) (t : N₂.ι),
        ((Matrix.of fun (y : B × D) (x : A × C) => N₁.kraus s y.1 x.1 * N₂.kraus t y.2 x.2)ᴴ *
          Matrix.of fun (y : B × D) (x : A × C) => N₁.kraus s y.1 x.1 * N₂.kraus t y.2 x.2)
          (a₁, c₁) (a₂, c₂) =
        ((N₁.kraus s)ᴴ * N₁.kraus s) a₁ a₂ * ((N₂.kraus t)ᴴ * N₂.kraus t) c₁ c₂ := by
      intro s t
      rw [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.mul_apply, Matrix.mul_apply,
        Finset.sum_mul]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun d _ => ?_
      simp only [Matrix.conjTranspose_apply, Matrix.of_apply, star_mul]
      ring
    simp_rw [hentry, ← Finset.mul_sum, ← Finset.sum_mul, ← Matrix.sum_apply,
      N₁.trace_preserving, N₂.trace_preserving, Matrix.one_apply, Prod.mk.injEq]
    split_ifs <;> simp_all

lemma tensor_apply_congr (N₁ N₁' : CPTPMap A B) (N₂ N₂' : CPTPMap C D)
    (h1 : ∀ X, N₁.apply X = N₁'.apply X) (h2 : ∀ Y, N₂.apply Y = N₂'.apply Y)
    (Z : Matrix (A × C) (A × C) ℂ) :
    (N₁.tensor N₂).apply Z = (N₁'.tensor N₂').apply Z := by
  have hsingle : ∀ p q : A × C,
      (N₁.tensor N₂).apply (Matrix.single p q 1) =
        (N₁'.tensor N₂').apply (Matrix.single p q 1) := by
    rintro ⟨a₁, c₁⟩ ⟨a₂, c₂⟩
    ext ⟨b₁, d₁⟩ ⟨b₂, d₂⟩
    rw [apply_single_entry, apply_single_entry]
    have hfactor : ∀ (M₁ : CPTPMap A B) (M₂ : CPTPMap C D),
        (∑ st : M₁.ι × M₂.ι,
          (M₁.tensor M₂).kraus st (b₁, d₁) (a₁, c₁) *
            star ((M₁.tensor M₂).kraus st (b₂, d₂) (a₂, c₂))) =
        (M₁.apply (Matrix.single a₁ a₂ 1)) b₁ b₂ *
          (M₂.apply (Matrix.single c₁ c₂ 1)) d₁ d₂ := by
      intro M₁ M₂
      rw [apply_single_entry, apply_single_entry, Fintype.sum_prod_type, Finset.sum_mul]
      refine Finset.sum_congr rfl fun s _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun t _ => ?_
      simp only [tensor, Matrix.of_apply, star_mul]
      ring
    change (∑ st : N₁.ι × N₂.ι,
        (N₁.tensor N₂).kraus st (b₁, d₁) (a₁, c₁) * star ((N₁.tensor N₂).kraus st (b₂, d₂) (a₂, c₂))) =
      ∑ st : N₁'.ι × N₂'.ι,
        (N₁'.tensor N₂').kraus st (b₁, d₁) (a₁, c₁) * star ((N₁'.tensor N₂').kraus st (b₂, d₂) (a₂, c₂))
    rw [hfactor N₁ N₂, hfactor N₁' N₂', h1, h2]
  conv_lhs => rw [matrix_basis_decomp Z]
  conv_rhs => rw [matrix_basis_decomp Z]
  simp_rw [apply_sum, apply_smul, hsingle]

@[simp]
lemma tensor_id_id_apply (Z : Matrix (A × B) (A × B) ℂ) :
    ((CPTPMap.id A).tensor (CPTPMap.id B)).apply Z = Z := by
  have hk : ((CPTPMap.id A).tensor (CPTPMap.id B)).kraus ((), ()) = 1 := by
    ext ⟨a₁, b₁⟩ ⟨a₂, b₂⟩
    simp only [tensor, CPTPMap.id, Matrix.of_apply, Matrix.one_apply, Prod.mk.injEq]
    split_ifs <;> simp_all
  change ∑ s : Unit × Unit, ((CPTPMap.id A).tensor (CPTPMap.id B)).kraus s * Z *
      (((CPTPMap.id A).tensor (CPTPMap.id B)).kraus s)ᴴ = Z
  rw [Fintype.sum_prod_type, Finset.univ_unique (α := Unit), Finset.sum_singleton, Finset.sum_singleton]
  change ((CPTPMap.id A).tensor (CPTPMap.id B)).kraus ((), ()) * Z *
    (((CPTPMap.id A).tensor (CPTPMap.id B)).kraus ((), ()))ᴴ = Z
  rw [hk, Matrix.conjTranspose_one, Matrix.one_mul, Matrix.mul_one]

/-- `n`-fold i.i.d. tensor power `N^{⊗ n} : (Fin n → A) → (Fin n → B)` of a CPTP channel `N`. -/
def tensorPow (N : CPTPMap A B) (n : ℕ) : CPTPMap (Fin n → A) (Fin n → B) where
  ι := Fin n → N.ι
  kraus := fun s => Matrix.of fun y x => ∏ j : Fin n, N.kraus (s j) (y j) (x j)
  trace_preserving := by
    ext x₁ x₂
    rw [Matrix.sum_apply]
    have hentry : ∀ s : Fin n → N.ι,
        ((Matrix.of fun (y : Fin n → B) (x : Fin n → A) =>
            ∏ j : Fin n, N.kraus (s j) (y j) (x j))ᴴ *
          Matrix.of fun (y : Fin n → B) (x : Fin n → A) =>
            ∏ j : Fin n, N.kraus (s j) (y j) (x j)) x₁ x₂ =
        ∏ j : Fin n, ((N.kraus (s j))ᴴ * N.kraus (s j)) (x₁ j) (x₂ j) := by
      intro s
      rw [Matrix.mul_apply]
      simp only [Matrix.conjTranspose_apply, Matrix.of_apply, star_prod]
      have hprod : ∀ y : Fin n → B,
          (∏ j : Fin n, star (N.kraus (s j) (y j) (x₁ j))) *
            (∏ j : Fin n, N.kraus (s j) (y j) (x₂ j)) =
          ∏ j : Fin n, (star (N.kraus (s j) (y j) (x₁ j)) * N.kraus (s j) (y j) (x₂ j)) :=
        fun y => Finset.prod_mul_distrib.symm
      simp_rw [hprod]
      rw [(Fintype.prod_sum fun (j : Fin n) (b : B) =>
        star (N.kraus (s j) b (x₁ j)) * N.kraus (s j) b (x₂ j)).symm]
      rfl
    simp_rw [hentry]
    rw [(Fintype.prod_sum fun (j : Fin n) (t : N.ι) =>
      ((N.kraus t)ᴴ * N.kraus t) (x₁ j) (x₂ j)).symm]
    have h1 : ∀ j : Fin n,
        ∑ t : N.ι, ((N.kraus t)ᴴ * N.kraus t) (x₁ j) (x₂ j) =
          (1 : Matrix A A ℂ) (x₁ j) (x₂ j) := by
      intro j
      rw [← Matrix.sum_apply, N.trace_preserving]
    simp_rw [h1, Matrix.one_apply]
    by_cases hx : x₁ = x₂
    · subst hx; simp
    · obtain ⟨j₀, hj₀⟩ : ∃ j, x₁ j ≠ x₂ j := by
        by_contra hall; push Not at hall; exact hx (funext hall)
      rw [Finset.prod_eq_zero (Finset.mem_univ j₀)]
      · simp [hx]
      · simp [hj₀]

/-- `tensorPow.apply` depends only on the linear map `N.apply`, independent of Kraus choice. -/
lemma tensorPow_apply_congr (N₁ N₂ : CPTPMap A B)
    (h12 : ∀ X, N₁.apply X = N₂.apply X) (n : ℕ)
    (Z : Matrix (Fin n → A) (Fin n → A) ℂ) :
    (N₁.tensorPow n).apply Z = (N₂.tensorPow n).apply Z := by
  have hsingle : ∀ x₁ x₂ : Fin n → A,
      (N₁.tensorPow n).apply (Matrix.single x₁ x₂ 1) =
        (N₂.tensorPow n).apply (Matrix.single x₁ x₂ 1) := by
    intro x₁ x₂
    ext y₁ y₂
    rw [apply_single_entry, apply_single_entry]
    have hfactor : ∀ M : CPTPMap A B,
        (∑ s : Fin n → M.ι,
          (M.tensorPow n).kraus s y₁ x₁ * star ((M.tensorPow n).kraus s y₂ x₂)) =
        ∏ j : Fin n, (M.apply (Matrix.single (x₁ j) (x₂ j) 1)) (y₁ j) (y₂ j) := by
      intro M
      simp only [tensorPow, Matrix.of_apply, star_prod, ← Finset.prod_mul_distrib,
        apply_single_entry]
      exact (Fintype.prod_sum fun j t =>
        M.kraus t (y₁ j) (x₁ j) * star (M.kraus t (y₂ j) (x₂ j))).symm
    change (∑ s : Fin n → N₁.ι,
        (N₁.tensorPow n).kraus s y₁ x₁ * star ((N₁.tensorPow n).kraus s y₂ x₂)) =
      ∑ s : Fin n → N₂.ι,
        (N₂.tensorPow n).kraus s y₁ x₁ * star ((N₂.tensorPow n).kraus s y₂ x₂)
    rw [hfactor N₁, hfactor N₂]
    refine Finset.prod_congr rfl fun j _ => by rw [h12]
  conv_lhs => rw [matrix_basis_decomp Z]
  conv_rhs => rw [matrix_basis_decomp Z]
  simp_rw [apply_sum, apply_smul, hsingle]

/-- `tensorPow` distributes over channel composition `(M ∘ N)^{⊗ n}(X) = M^{⊗ n}(N^{⊗ n}(X))`. -/
lemma tensorPow_comp_apply (M : CPTPMap B C) (N : CPTPMap A B) (n : ℕ)
    (X : Matrix (Fin n → A) (Fin n → A) ℂ) :
    ((M.comp N).tensorPow n).apply X = (M.tensorPow n).apply ((N.tensorPow n).apply X) := by
  let e : (Fin n → M.ι × N.ι) ≃ (Fin n → M.ι) × (Fin n → N.ι) :=
    { toFun := fun f => (fun j => (f j).1, fun j => (f j).2)
      invFun := fun p j => (p.1 j, p.2 j)
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hkraus : ∀ (sm : Fin n → M.ι) (sn : Fin n → N.ι),
      ((M.comp N).tensorPow n).kraus (e.symm (sm, sn)) =
        (M.tensorPow n).kraus sm * (N.tensorPow n).kraus sn := by
    intro sm sn
    ext y x
    rw [Matrix.mul_apply]
    simp only [tensorPow, comp, e, Equiv.coe_fn_symm_mk, Matrix.of_apply, Matrix.mul_apply,
      ← Finset.prod_mul_distrib]
    exact Fintype.prod_sum fun j b => M.kraus (sm j) (y j) b * N.kraus (sn j) b (x j)
  unfold apply
  change (∑ f : Fin n → M.ι × N.ι,
      ((M.comp N).tensorPow n).kraus f * X * (((M.comp N).tensorPow n).kraus f)ᴴ) = _
  rw [← e.symm.sum_comp, Fintype.sum_prod_type]
  simp_rw [hkraus]
  refine Finset.sum_congr rfl fun sm _ => ?_
  have hterm : ∀ sn : Fin n → N.ι,
      ((M.tensorPow n).kraus sm * (N.tensorPow n).kraus sn) * X *
          ((M.tensorPow n).kraus sm * (N.tensorPow n).kraus sn)ᴴ =
        (M.tensorPow n).kraus sm *
          ((N.tensorPow n).kraus sn * X * ((N.tensorPow n).kraus sn)ᴴ) *
          ((M.tensorPow n).kraus sm)ᴴ := by
    intro sn
    rw [Matrix.conjTranspose_mul]
    simp only [Matrix.mul_assoc]
  rw [Finset.sum_congr rfl fun sn _ => hterm sn, ← Matrix.sum_mul, ← Matrix.mul_sum]
  rfl

lemma tensorPow_comp_mapState (M : CPTPMap B C) (N : CPTPMap A B) (n : ℕ)
    (ρ : DensityState (Fin n → A)) :
    ((M.comp N).tensorPow n).mapState ρ =
      (M.tensorPow n).mapState ((N.tensorPow n).mapState ρ) := by
  apply DensityState.ext; exact tensorPow_comp_apply M N n ρ.mat

@[simp]
lemma tensorPow_id_apply (n : ℕ) (X : Matrix (Fin n → A) (Fin n → A) ℂ) :
    ((CPTPMap.id A).tensorPow n).apply X = X := by
  have h1 : ((CPTPMap.id A).tensorPow n).kraus (fun _ => ()) = 1 := by
    ext x y
    simp only [tensorPow, CPTPMap.id, Matrix.of_apply, Matrix.one_apply]
    by_cases h : x = y
    · subst h; simp
    · obtain ⟨j₀, hj₀⟩ : ∃ j, x j ≠ y j := by
        by_contra hall; push Not at hall; exact h (funext hall)
      rw [Finset.prod_eq_zero (Finset.mem_univ j₀)]
      · simp [h]
      · simp [hj₀]
  let _ : Unique (Fin n → Unit) := Pi.unique
  change ∑ s : Fin n → Unit, ((CPTPMap.id A).tensorPow n).kraus s * X *
      (((CPTPMap.id A).tensorPow n).kraus s)ᴴ = X
  rw [Finset.univ_unique (α := Fin n → Unit), Finset.sum_singleton]
  change ((CPTPMap.id A).tensorPow n).kraus (fun _ => ()) * X * (((CPTPMap.id A).tensorPow n).kraus (fun _ => ()))ᴴ = X
  simp [h1]

lemma tensorPow_ofEquiv_apply (e : A ≃ B) (n : ℕ)
    (X : Matrix (Fin n → A) (Fin n → A) ℂ) :
    ((ofEquiv e).tensorPow n).apply X = (ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).apply X := by
  rw [ofEquiv_apply]
  have hk : ((ofEquiv e).tensorPow n).kraus (fun _ => ()) =
      (ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).kraus () := by
    ext y x
    simp only [tensorPow, ofEquiv, Matrix.of_apply]
    by_cases h : (Equiv.piCongrRight fun _ : Fin n => e) x = y
    · rw [ite_eq_left h]
      refine Finset.prod_eq_one fun j _ => ?_
      have hj : e (x j) = y j := congrFun h j
      simp [hj]
    · rw [ite_eq_right h]
      obtain ⟨j₀, hj₀⟩ : ∃ j, e (x j) ≠ y j := by
        by_contra hall; push Not at hall; exact h (funext hall)
      exact Finset.prod_eq_zero (Finset.mem_univ j₀) (by simp [hj₀])
  let _ : Unique (Fin n → Unit) := Pi.unique
  rw [← ofEquiv_apply]
  change (∑ s : Fin n → Unit, ((ofEquiv e).tensorPow n).kraus s * X * (((ofEquiv e).tensorPow n).kraus s)ᴴ) =
    ∑ u : Unit, (ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).kraus u * X *
      ((ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).kraus u)ᴴ
  rw [Finset.univ_unique (α := Fin n → Unit), Finset.sum_singleton,
    Finset.univ_unique (α := Unit), Finset.sum_singleton]
  change ((ofEquiv e).tensorPow n).kraus (fun _ => ()) * X * (((ofEquiv e).tensorPow n).kraus (fun _ => ()))ᴴ =
    (ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).kraus () * X *
      ((ofEquiv (Equiv.piCongrRight fun _ : Fin n => e)).kraus ())ᴴ
  rw [hk]

/-- Two-copy Fubini factorization of `(N.tensorPow 2).apply` as two iterated applications of `N.apply`. -/
lemma tensorPow_two_apply (N : CPTPMap A B)
    (heA : (Fin 2 → A) ≃ A × A)
    (heA0 : ∀ p : A × A, heA.symm p 0 = p.1)
    (heA1 : ∀ p : A × A, heA.symm p 1 = p.2)
    (X : Matrix (Fin 2 → A) (Fin 2 → A) ℂ) (y₁ y₂ : Fin 2 → B) :
    ((N.tensorPow 2).apply X) y₁ y₂ =
      N.apply (Matrix.of fun a₀ a₀' =>
        N.apply (Matrix.of fun a₁ a₁' => X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁')))
          (y₁ 1) (y₂ 1)) (y₁ 0) (y₂ 0) := by
  let heI : (Fin 2 → N.ι) ≃ N.ι × N.ι :=
    { toFun := fun f => (f 0, f 1)
      invFun := fun p j => if j = 0 then p.1 else p.2
      left_inv := fun f => by ext j; fin_cases j <;> rfl
      right_inv := fun ⟨_, _⟩ => rfl }
  have hkraus : ∀ (s : N.ι × N.ι) (y : Fin 2 → B) (p : A × A),
      (N.tensorPow 2).kraus (heI.symm s) y (heA.symm p) =
        N.kraus s.1 (y 0) p.1 * N.kraus s.2 (y 1) p.2 := by
    intro ⟨s₀, s₁⟩ y ⟨a₀, a₁⟩
    simp only [tensorPow, Matrix.of_apply, Fin.prod_univ_two, heA0, heA1, heI]
    rfl
  unfold apply
  rw [Matrix.sum_apply]
  change (∑ c : Fin 2 → N.ι,
      ((N.tensorPow 2).kraus c * X * ((N.tensorPow 2).kraus c)ᴴ) y₁ y₂) = _
  rw [← heI.symm.sum_comp]
  rw [Fintype.sum_prod_type]
  have hlhs : ∀ (s₀ s₁ : N.ι),
      ((N.tensorPow 2).kraus (heI.symm (s₀, s₁)) * X *
        ((N.tensorPow 2).kraus (heI.symm (s₀, s₁)))ᴴ) y₁ y₂ =
      ∑ a₀' : A, ∑ a₁' : A,
        (∑ a₀ : A, ∑ a₁ : A,
          (N.kraus s₀ (y₁ 0) a₀ * N.kraus s₁ (y₁ 1) a₁) *
            X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁'))) *
        (star (N.kraus s₀ (y₂ 0) a₀') * star (N.kraus s₁ (y₂ 1) a₁')) := by
    intro s₀ s₁
    rw [Matrix.mul_apply, ← heA.symm.sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun a₀' _ => Finset.sum_congr rfl fun a₁' _ => ?_
    rw [Matrix.mul_apply, ← heA.symm.sum_comp]
    rw [Fintype.sum_prod_type, Matrix.conjTranspose_apply, hkraus, star_mul]
    dsimp only
    rw [mul_comm (star (N.kraus s₁ (y₂ 1) a₁'))]
    congr 1
    refine Finset.sum_congr rfl fun a₀ _ => Finset.sum_congr rfl fun a₁ _ => ?_
    rw [hkraus]
  simp_rw [hlhs]
  conv_rhs =>
    rw [Matrix.sum_apply]
  refine Finset.sum_congr rfl fun s₀ _ => ?_
  conv_lhs => rw [Finset.sum_comm]
  conv_rhs => rw [Matrix.mul_apply]
  refine Finset.sum_congr rfl fun a₀' _ => ?_
  have hrhs1 :
      (N.kraus s₀ * Matrix.of fun a₀ a₀' =>
        (∑ s₁, N.kraus s₁ * (Matrix.of fun a₁ a₁' => X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁'))) *
          (N.kraus s₁)ᴴ) (y₁ 1) (y₂ 1)) (y₁ 0) a₀' * ((N.kraus s₀)ᴴ a₀' (y₂ 0)) =
      ∑ s₁ : N.ι, ∑ a₁' : A, ∑ a₀ : A, ∑ a₁ : A,
        (N.kraus s₀ (y₁ 0) a₀ *
          ((N.kraus s₁ (y₁ 1) a₁ * X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁'))) *
            star (N.kraus s₁ (y₂ 1) a₁'))) *
          star (N.kraus s₀ (y₂ 0) a₀') := by
    rw [Matrix.mul_apply, Matrix.conjTranspose_apply, Finset.sum_mul]
    simp_rw [Matrix.of_apply, Matrix.sum_apply, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun s₁ _ => ?_
    have hstep : ∀ a₀ : A,
        (N.kraus s₀ (y₁ 0) a₀ *
          ((N.kraus s₁ * (Matrix.of fun a₁ a₁' => X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁'))) *
            (N.kraus s₁)ᴴ) (y₁ 1) (y₂ 1))) * star (N.kraus s₀ (y₂ 0) a₀') =
        ∑ a₁' : A, ∑ a₁ : A,
          (N.kraus s₀ (y₁ 0) a₀ *
            ((N.kraus s₁ (y₁ 1) a₁ * X (heA.symm (a₀, a₁)) (heA.symm (a₀', a₁'))) *
              star (N.kraus s₁ (y₂ 1) a₁'))) *
            star (N.kraus s₀ (y₂ 0) a₀') := by
      intro a₀
      rw [Matrix.mul_apply]
      simp_rw [Matrix.mul_apply, Matrix.of_apply, Matrix.conjTranspose_apply, Finset.sum_mul]
      rw [Finset.mul_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun a₁' _ => ?_
      rw [Finset.mul_sum, Finset.sum_mul]
    simp_rw [hstep]
    exact Finset.sum_comm
  rw [hrhs1]
  refine Finset.sum_congr rfl fun s₁ _ => ?_
  refine Finset.sum_congr rfl fun a₁' _ => ?_
  simp_rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun a₀ _ => ?_
  refine Finset.sum_congr rfl fun a₁ _ => ?_
  ring

end CPTPMap

/-! ## Section 3: Trace Distance, Helstrom Variational Theorem, and CPTP Contractivity -/

section TraceDistance

variable {α β : Type} [Fintype α] [DecidableEq α] [Fintype β] [DecidableEq β]

/-- Schatten-1 trace norm `‖H‖₁ = ∑_i |λ_i(H)|` of a Hermitian matrix `H` (and `0` off Hermitian). -/
def traceNormHerm (H : Matrix α α ℂ) : ℝ :=
  if hH : H.IsHermitian then ∑ i : α, |hH.eigenvalues i| else 0

/-- Trace distance `½ ‖ρ - σ‖₁` between Hermitian matrices (and density states). -/
def traceDist (ρ σ : Matrix α α ℂ) : ℝ :=
  (1 / 2 : ℝ) * traceNormHerm (ρ - σ)

lemma traceDist_nonneg (ρ σ : Matrix α α ℂ) : 0 ≤ traceDist ρ σ := by
  unfold traceDist traceNormHerm
  split_ifs with h
  · exact mul_nonneg (by norm_num) (Finset.sum_nonneg fun _ _ => abs_nonneg _)
  · norm_num

@[simp]
lemma traceDist_self (ρ : Matrix α α ℂ) : traceDist ρ ρ = 0 := by
  unfold traceDist traceNormHerm
  simp only [sub_self]
  split_ifs with h
  · have h0 : h.eigenvalues = 0 := h.eigenvalues_eq_zero_iff.mpr rfl
    simp [h0]
  · norm_num

/-- **Helstrom Variational Upper Bound**:
For any Hermitian traceless matrix `H` (`H.trace = 0`, e.g. `H = ρ - σ` for density states)
and any quantum effect `0 ≼ P ≼ 1`, `Re Tr(P * H) ≤ ½ ‖H‖₁`. -/
theorem re_trace_effect_mul_le_half_traceNormHerm
    {H P : Matrix α α ℂ} (hH : H.IsHermitian) (htr0 : H.trace = 0)
    (hP0 : P.PosSemidef) (hP1 : (1 - P).PosSemidef) :
    (P * H).trace.re ≤ (1 / 2 : ℝ) * traceNormHerm H := by
  unfold traceNormHerm
  rw [dite_eq_left hH]
  let U : Matrix α α ℂ := (hH.eigenvectorUnitary : Matrix α α ℂ)
  let lam : α → ℝ := hH.eigenvalues
  have hU_star_mul : Uᴴ * U = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have hspec : H = U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ := by
    simpa [U, lam, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hH.spectral_theorem
  let Q : Matrix α α ℂ := Uᴴ * P * U
  have hQ0 : Q.PosSemidef := hP0.conjTranspose_mul_mul_same U
  have hQ1 : (1 - Q).PosSemidef := by
    have h1 : Uᴴ * (1 - P) * U = 1 - Q := by
      simp [Q, Matrix.mul_sub, Matrix.sub_mul, hU_star_mul]
    rw [← h1]
    exact hP1.conjTranspose_mul_mul_same U
  have hq_bounds : ∀ i : α, 0 ≤ (Q i i).re ∧ (Q i i).re ≤ 1 := by
    intro i
    have h0 := hQ0.re_dotProduct_nonneg (Pi.single i 1)
    have h1 := hQ1.re_dotProduct_nonneg (Pi.single i 1)
    have hd0 : star (Pi.single i (1 : ℂ)) ⬝ᵥ (Q *ᵥ Pi.single i 1) = Q i i := by
      rw [Matrix.mulVec_single_one]; simp [dotProduct, Pi.single_apply]
    have hd1 : star (Pi.single i (1 : ℂ)) ⬝ᵥ ((1 - Q) *ᵥ Pi.single i 1) = 1 - Q i i := by
      rw [Matrix.mulVec_single_one]; simp [dotProduct, Pi.single_apply]
    have h0' : 0 ≤ (Q i i).re := by simpa [hd0] using h0
    have h1' : 0 ≤ ((1 - Q i i : ℂ)).re := by simpa [hd1] using h1
    simp only [Complex.sub_re, Complex.one_re] at h1'
    exact ⟨h0', by linarith⟩
  have htr_eq : (P * H).trace.re = ∑ i : α, (Q i i).re * lam i := by
    have hc : (P * H).trace = (Q * Matrix.diagonal (Complex.ofReal ∘ lam)).trace := by
      rw [hspec]
      calc (P * (U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ)).trace
          = ((P * U * Matrix.diagonal (Complex.ofReal ∘ lam)) * Uᴴ).trace := by
            simp only [Matrix.mul_assoc]
        _ = (Uᴴ * (P * U * Matrix.diagonal (Complex.ofReal ∘ lam))).trace :=
            Matrix.trace_mul_comm _ _
        _ = (Q * Matrix.diagonal (Complex.ofReal ∘ lam)).trace := by
            simp only [Q, Matrix.mul_assoc]
    rw [hc]
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_diagonal, Function.comp_apply,
      Complex.re_sum, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, mul_zero, sub_zero]
  have hsum_lam : ∑ i : α, lam i = 0 := by
    have h := congrArg Complex.re (hH.trace_eq_sum_eigenvalues.symm.trans htr0)
    simpa [lam] using h
  rw [htr_eq]
  have hterm : ∀ i ∈ (Finset.univ : Finset α),
      (Q i i).re * lam i ≤ (|lam i| + lam i) / 2 := by
    intro i _
    obtain ⟨hq0, hq1⟩ := hq_bounds i
    by_cases hl : 0 ≤ lam i
    · rw [abs_of_nonneg hl]; nlinarith
    · rw [abs_of_neg (lt_of_not_ge hl)]; nlinarith
  calc ∑ i : α, (Q i i).re * lam i
      ≤ ∑ i : α, (|lam i| + lam i) / 2 := Finset.sum_le_sum hterm
    _ = (1 / 2 : ℝ) * (∑ i : α, |lam i|) + (1 / 2 : ℝ) * (∑ i : α, lam i) := by
        simp_rw [div_eq_inv_mul, ← Finset.mul_sum, Finset.sum_add_distrib]
        ring
    _ = (1 / 2 : ℝ) * ∑ i : α, |lam i| := by rw [hsum_lam, mul_zero, add_zero]

/-- **Helstrom Variational Attainment**:
For any Hermitian traceless matrix `H` (`H.trace = 0`), there exists an orthogonal projector
`P_+` (`0 ≼ P_+ ≼ 1`) such that `Re Tr(P_+ * H) = ½ ‖H‖₁`. -/
theorem exists_proj_attaining_half_traceNormHerm
    {H : Matrix α α ℂ} (hH : H.IsHermitian) (htr0 : H.trace = 0) :
    ∃ P : Matrix α α ℂ, P.PosSemidef ∧ (1 - P).PosSemidef ∧
      (P * H).trace.re = (1 / 2 : ℝ) * traceNormHerm H := by
  unfold traceNormHerm
  rw [dite_eq_left hH]
  let U : Matrix α α ℂ := (hH.eigenvectorUnitary : Matrix α α ℂ)
  let lam : α → ℝ := hH.eigenvalues
  have hU_mul_star : U * Uᴴ = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_mul_star_self hH.eigenvectorUnitary
  have hU_star_mul : Uᴴ * U = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have hspec : H = U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ := by
    simpa [U, lam, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hH.spectral_theorem
  let dPos : α → ℂ := fun i => if 0 < lam i then 1 else 0
  let dComp : α → ℂ := fun i => if 0 < lam i then 0 else 1
  let P : Matrix α α ℂ := U * Matrix.diagonal dPos * Uᴴ
  have hP0 : P.PosSemidef := by
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dPos]; split_ifs <;> simp
  have h1subP : 1 - P = U * Matrix.diagonal dComp * Uᴴ := by
    have hd : (1 : Matrix α α ℂ) - Matrix.diagonal dPos = Matrix.diagonal dComp := by
      ext i j
      by_cases hij : i = j
      · subst hij; simp only [Matrix.sub_apply, Matrix.one_apply_eq, Matrix.diagonal_apply_eq,
          dPos, dComp]; split_ifs <;> norm_num
      · simp [Matrix.one_apply_ne hij, Matrix.diagonal_apply_ne _ hij]
    calc 1 - P = U * 1 * Uᴴ - U * Matrix.diagonal dPos * Uᴴ := by
          rw [Matrix.mul_one, hU_mul_star]
      _ = U * (1 - Matrix.diagonal dPos) * Uᴴ := by
          simp [Matrix.mul_sub, Matrix.sub_mul]
      _ = U * Matrix.diagonal dComp * Uᴴ := by rw [hd]
  have hP1 : (1 - P).PosSemidef := by
    rw [h1subP]
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dComp]; split_ifs <;> simp
  refine ⟨P, hP0, hP1, ?_⟩
  have hPH : (P * H).trace = ∑ i : α, dPos i * (lam i : ℂ) := by
    dsimp only [P]
    rw [hspec]
    have hmid : (U * Matrix.diagonal dPos * Uᴴ) *
        (U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ) =
        U * (Matrix.diagonal dPos * Matrix.diagonal (Complex.ofReal ∘ lam)) * Uᴴ := by
      calc (U * Matrix.diagonal dPos * Uᴴ) * (U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ)
          = U * Matrix.diagonal dPos * (Uᴴ * U) * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ := by
            simp only [Matrix.mul_assoc]
        _ = U * (Matrix.diagonal dPos * Matrix.diagonal (Complex.ofReal ∘ lam)) * Uᴴ := by
            rw [hU_star_mul, Matrix.mul_one]
            simp only [Matrix.mul_assoc]
    rw [hmid, Matrix.trace_mul_cycle, hU_star_mul, Matrix.one_mul, Matrix.diagonal_mul_diagonal]
    simp [Matrix.trace, Matrix.diag]
  have hsum_lam : ∑ i : α, lam i = 0 := by
    have h := congrArg Complex.re (hH.trace_eq_sum_eigenvalues.symm.trans htr0)
    simpa [lam] using h
  rw [hPH]
  simp only [Complex.re_sum]
  have hre : ∀ i ∈ (Finset.univ : Finset α),
      (dPos i * (lam i : ℂ)).re = (|lam i| + lam i) / 2 := by
    intro i _
    dsimp only [dPos]
    by_cases hl : 0 < lam i
    · simp [hl, abs_of_pos hl]
    · have hle : lam i ≤ 0 := not_lt.mp hl
      simp [hl, abs_of_nonpos hle]
  rw [Finset.sum_congr rfl hre]
  calc ∑ i : α, (|lam i| + lam i) / 2
      = (1 / 2 : ℝ) * (∑ i : α, |lam i|) + (1 / 2 : ℝ) * (∑ i : α, lam i) := by
        simp_rw [div_eq_inv_mul, ← Finset.mul_sum, Finset.sum_add_distrib]; ring
    _ = (1 / 2 : ℝ) * ∑ i : α, |lam i| := by rw [hsum_lam, mul_zero, add_zero]

/-- **CPTP Contractivity of Trace Distance**:
Every CPTP quantum channel `N : A → B` satisfies `traceDist (N ρ) (N σ) ≤ traceDist ρ σ`. -/
theorem traceDist_cptp_le (N : CPTPMap α β) (ρ σ : DensityState α) :
    traceDist (N.mapState ρ).mat (N.mapState σ).mat ≤ traceDist ρ.mat σ.mat := by
  have hdiffB_herm : ((N.mapState ρ).mat - (N.mapState σ).mat).IsHermitian :=
    (N.mapState ρ).isHermitian.sub (N.mapState σ).isHermitian
  have hdiffB_tr : ((N.mapState ρ).mat - (N.mapState σ).mat).trace = 0 := by
    rw [Matrix.trace_sub, (N.mapState ρ).trace_eq_one, (N.mapState σ).trace_eq_one, sub_self]
  have hdiffA_herm : (ρ.mat - σ.mat).IsHermitian := ρ.isHermitian.sub σ.isHermitian
  have hdiffA_tr : (ρ.mat - σ.mat).trace = 0 := by
    rw [Matrix.trace_sub, ρ.trace_eq_one, σ.trace_eq_one, sub_self]
  obtain ⟨P, hP0, hP1, hPatt⟩ :=
    exists_proj_attaining_half_traceNormHerm hdiffB_herm hdiffB_tr
  let Q : Matrix α α ℂ := N.dualApply P
  have hQ0 : Q.PosSemidef := N.dualApply_posSemidef hP0
  have hQ1 : (1 - Q).PosSemidef := by
    have h1 : 1 - Q = N.dualApply (1 - P) := by
      rw [N.dualApply_sub, N.dualApply_one]
    rw [h1]
    exact N.dualApply_posSemidef hP1
  have htr : (P * ((N.mapState ρ).mat - (N.mapState σ).mat)).trace =
      (Q * (ρ.mat - σ.mat)).trace := by
    change (P * (N.apply ρ.mat - N.apply σ.mat)).trace = (N.dualApply P * (ρ.mat - σ.mat)).trace
    rw [← N.apply_sub, N.trace_mul_apply]
  unfold traceDist
  rw [← hPatt, htr]
  exact re_trace_effect_mul_le_half_traceNormHerm hdiffA_herm hdiffA_tr hQ0 hQ1

lemma traceDist_reindex (e : α ≃ β) (ρ σ : DensityState α) :
    traceDist (ρ.reindex e).mat (σ.reindex e).mat = traceDist ρ.mat σ.mat := by
  have h1 : ρ.reindex e = (CPTPMap.ofEquiv e).mapState ρ := (CPTPMap.ofEquiv_mapState e ρ).symm
  have h2 : σ.reindex e = (CPTPMap.ofEquiv e).mapState σ := (CPTPMap.ofEquiv_mapState e σ).symm
  have hrev1 : (CPTPMap.ofEquiv e.symm).mapState (ρ.reindex e) = ρ := by
    ext a₁ a₂
    simp [CPTPMap.ofEquiv_mapState, DensityState.reindex]
  have hrev2 : (CPTPMap.ofEquiv e.symm).mapState (σ.reindex e) = σ := by
    ext a₁ a₂
    simp [CPTPMap.ofEquiv_mapState, DensityState.reindex]
  apply le_antisymm
  · rw [h1, h2]; exact traceDist_cptp_le (CPTPMap.ofEquiv e) ρ σ
  · conv_lhs => rw [← hrev1, ← hrev2]
    exact traceDist_cptp_le (CPTPMap.ofEquiv e.symm) (ρ.reindex e) (σ.reindex e)

/-- **Rank-Deficiency Lower Bound Against the Maximally Mixed State**:
For any nonempty finite `α` (`D = Fintype.card α`) and any density state `τ` on `α`,
`1 - (τ.rank : ℝ) / D ≤ traceDist (maximallyMixed α).mat τ.mat`. -/
theorem traceDist_maximallyMixed_ge [Nonempty α] (τ : DensityState α) :
    1 - (τ.rank : ℝ) / (Fintype.card α : ℝ) ≤
      traceDist (DensityState.maximallyMixed α).mat τ.mat := by
  let hτ := τ.isHermitian
  let U : Matrix α α ℂ := (hτ.eigenvectorUnitary : Matrix α α ℂ)
  let mu : α → ℝ := hτ.eigenvalues
  have hU_mul_star : U * Uᴴ = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_mul_star_self hτ.eigenvectorUnitary
  have hU_star_mul : Uᴴ * U = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_star_mul_self hτ.eigenvectorUnitary
  have hspec : τ.mat = U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ := by
    simpa [U, mu, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hτ.spectral_theorem
  let dKer : α → ℂ := fun i => if mu i = 0 then 1 else 0
  let dSupp : α → ℂ := fun i => if mu i = 0 then 0 else 1
  let Pker : Matrix α α ℂ := U * Matrix.diagonal dKer * Uᴴ
  have hP0 : Pker.PosSemidef := by
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dKer]; split_ifs <;> simp
  have h1sub : 1 - Pker = U * Matrix.diagonal dSupp * Uᴴ := by
    have hd : (1 : Matrix α α ℂ) - Matrix.diagonal dKer = Matrix.diagonal dSupp := by
      ext i j
      by_cases hij : i = j
      · subst hij; simp only [Matrix.sub_apply, Matrix.one_apply_eq, Matrix.diagonal_apply_eq,
          dKer, dSupp]; split_ifs <;> norm_num
      · simp [Matrix.one_apply_ne hij, Matrix.diagonal_apply_ne _ hij]
    calc 1 - Pker = U * 1 * Uᴴ - U * Matrix.diagonal dKer * Uᴴ := by
          rw [Matrix.mul_one, hU_mul_star]
      _ = U * (1 - Matrix.diagonal dKer) * Uᴴ := by simp [Matrix.mul_sub, Matrix.sub_mul]
      _ = U * Matrix.diagonal dSupp * Uᴴ := by rw [hd]
  have hP1 : (1 - Pker).PosSemidef := by
    rw [h1sub]
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dSupp]; split_ifs <;> simp
  have hdiff_herm : ((DensityState.maximallyMixed α).mat - τ.mat).IsHermitian :=
    (DensityState.maximallyMixed α).isHermitian.sub τ.isHermitian
  have hdiff_tr : ((DensityState.maximallyMixed α).mat - τ.mat).trace = 0 := by
    rw [Matrix.trace_sub, (DensityState.maximallyMixed α).trace_eq_one, τ.trace_eq_one, sub_self]
  have hhel := re_trace_effect_mul_le_half_traceNormHerm hdiff_herm hdiff_tr hP0 hP1
  have hPτ : (Pker * τ.mat).trace = 0 := by
    dsimp only [Pker]
    rw [hspec]
    have hmid : (U * Matrix.diagonal dKer * Uᴴ) *
        (U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ) =
        U * (Matrix.diagonal dKer * Matrix.diagonal (Complex.ofReal ∘ mu)) * Uᴴ := by
      calc (U * Matrix.diagonal dKer * Uᴴ) * (U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ)
          = U * Matrix.diagonal dKer * (Uᴴ * U) * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ := by
            simp only [Matrix.mul_assoc]
        _ = U * (Matrix.diagonal dKer * Matrix.diagonal (Complex.ofReal ∘ mu)) * Uᴴ := by
            rw [hU_star_mul, Matrix.mul_one]; simp only [Matrix.mul_assoc]
    rw [hmid, Matrix.trace_mul_cycle, hU_star_mul, Matrix.one_mul, Matrix.diagonal_mul_diagonal]
    have hzero : Matrix.diagonal (fun i => dKer i * (Complex.ofReal ∘ mu) i) = 0 := by
      ext i j
      by_cases hij : i = j
      · subst hij; simp only [Matrix.diagonal_apply_eq, Matrix.zero_apply, dKer,
          Function.comp_apply]; split_ifs with hm <;> simp [hm]
      · simp [Matrix.diagonal_apply_ne _ hij]
    rw [hzero, Matrix.trace_zero]
  have hPker_tr : Pker.trace.re = (Fintype.card α : ℝ) - (τ.rank : ℝ) := by
    dsimp only [Pker]
    rw [Matrix.trace_mul_cycle, hU_star_mul, Matrix.one_mul]
    simp only [Matrix.trace, Matrix.diag, Matrix.diagonal_apply_eq, Complex.re_sum, dKer]
    have hcard : Fintype.card {i : α // mu i = 0} + Fintype.card {i : α // mu i ≠ 0} =
        Fintype.card α := by
      have hc := Fintype.card_subtype_compl (fun i : α => mu i = 0)
      have hle := Fintype.card_subtype_le (fun i : α => mu i = 0)
      dsimp [Ne] at *
      omega
    have hrank : τ.rank = Fintype.card {i : α // mu i ≠ 0} := hτ.rank_eq_card_non_zero_eigs
    have hsum : (∑ x : α, (if mu x = 0 then (1 : ℂ) else 0).re) =
        (Fintype.card {i : α // mu i = 0} : ℝ) := by
      have ht : ∀ x : α, (if mu x = 0 then (1 : ℂ) else 0).re =
          if mu x = 0 then (1 : ℝ) else 0 := fun x => by split_ifs <;> simp
      simp_rw [ht, Finset.sum_boole]
      simp [Fintype.card_subtype]
    rw [hsum]
    have hcast : (Fintype.card {i : α // mu i = 0} : ℝ) + (τ.rank : ℝ) = (Fintype.card α : ℝ) := by
      rw [hrank]; exact_mod_cast hcard
    linarith
  have heval : (Pker * ((DensityState.maximallyMixed α).mat - τ.mat)).trace.re =
      1 - (τ.rank : ℝ) / (Fintype.card α : ℝ) := by
    rw [Matrix.mul_sub, Matrix.trace_sub, hPτ, sub_zero]
    dsimp only [DensityState.maximallyMixed]
    rw [Matrix.mul_smul, Matrix.mul_one, Matrix.trace_smul, smul_eq_mul]
    have hre : ((Fintype.card α : ℂ)⁻¹ * Pker.trace).re =
        (Fintype.card α : ℝ)⁻¹ * Pker.trace.re := by
      have hc : ((Fintype.card α : ℂ)⁻¹) = (((Fintype.card α : ℝ)⁻¹ : ℝ) : ℂ) := by
        simp [Complex.ofReal_inv]
      rw [hc, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
    have hne : (Fintype.card α : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    rw [hre, hPker_tr]
    field_simp [hne]
  unfold traceDist
  linarith

/-- **Orthogonal-Projector Helstrom Attainment**:
Refines `exists_proj_attaining_half_traceNormHerm` by recording that the attaining Helstrom
effect `P` is a Hermitian idempotent (`Pᴴ = P` and `P * P = P`). -/
theorem exists_orthProj_attaining_half_traceNormHerm
    {H : Matrix α α ℂ} (hH : H.IsHermitian) (htr0 : H.trace = 0) :
    ∃ P : Matrix α α ℂ, P.PosSemidef ∧ (1 - P).PosSemidef ∧ Pᴴ = P ∧ P * P = P ∧
      (P * H).trace.re = (1 / 2 : ℝ) * traceNormHerm H := by
  unfold traceNormHerm
  rw [dite_eq_left hH]
  let U : Matrix α α ℂ := (hH.eigenvectorUnitary : Matrix α α ℂ)
  let lam : α → ℝ := hH.eigenvalues
  have hU_mul_star : U * Uᴴ = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_mul_star_self hH.eigenvectorUnitary
  have hU_star_mul : Uᴴ * U = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_star_mul_self hH.eigenvectorUnitary
  have hspec : H = U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ := by
    simpa [U, lam, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hH.spectral_theorem
  let dPos : α → ℂ := fun i => if 0 < lam i then 1 else 0
  let dComp : α → ℂ := fun i => if 0 < lam i then 0 else 1
  let P : Matrix α α ℂ := U * Matrix.diagonal dPos * Uᴴ
  have hP0 : P.PosSemidef := by
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dPos]; split_ifs <;> simp
  have h1subP : 1 - P = U * Matrix.diagonal dComp * Uᴴ := by
    have hd : (1 : Matrix α α ℂ) - Matrix.diagonal dPos = Matrix.diagonal dComp := by
      ext i j
      by_cases hij : i = j
      · subst hij; simp only [Matrix.sub_apply, Matrix.one_apply_eq, Matrix.diagonal_apply_eq,
          dPos, dComp]; split_ifs <;> norm_num
      · simp [Matrix.one_apply_ne hij, Matrix.diagonal_apply_ne _ hij]
    calc 1 - P = U * 1 * Uᴴ - U * Matrix.diagonal dPos * Uᴴ := by
          rw [Matrix.mul_one, hU_mul_star]
      _ = U * (1 - Matrix.diagonal dPos) * Uᴴ := by
          simp [Matrix.mul_sub, Matrix.sub_mul]
      _ = U * Matrix.diagonal dComp * Uᴴ := by rw [hd]
  have hP1 : (1 - P).PosSemidef := by
    rw [h1subP]
    refine (Matrix.PosSemidef.diagonal fun i => ?_).mul_mul_conjTranspose_same U
    dsimp only [dComp]; split_ifs <;> simp
  have hPh : Pᴴ = P := by
    have hd_conj : (Matrix.diagonal dPos)ᴴ = Matrix.diagonal dPos := by
      ext i j
      by_cases hij : i = j
      · subst hij; simp only [Matrix.conjTranspose_apply, Matrix.diagonal_apply_eq, dPos]
        split_ifs <;> simp
      · simp [Matrix.conjTranspose_apply, hij, Ne.symm hij]
    dsimp only [P]
    simp only [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose, hd_conj,
      Matrix.mul_assoc]
  have hP2 : P * P = P := by
    have hd_idem : Matrix.diagonal dPos * Matrix.diagonal dPos = Matrix.diagonal dPos := by
      rw [Matrix.diagonal_mul_diagonal]
      congr 1; ext i; dsimp only [dPos]; split_ifs <;> norm_num
    dsimp only [P]
    calc (U * Matrix.diagonal dPos * Uᴴ) * (U * Matrix.diagonal dPos * Uᴴ)
        = U * Matrix.diagonal dPos * (Uᴴ * U) * Matrix.diagonal dPos * Uᴴ := by
          simp only [Matrix.mul_assoc]
      _ = U * (Matrix.diagonal dPos * Matrix.diagonal dPos) * Uᴴ := by
          rw [hU_star_mul, Matrix.mul_one]; simp only [Matrix.mul_assoc]
      _ = U * Matrix.diagonal dPos * Uᴴ := by rw [hd_idem]
  refine ⟨P, hP0, hP1, hPh, hP2, ?_⟩
  have hPH : (P * H).trace = ∑ i : α, dPos i * (lam i : ℂ) := by
    dsimp only [P]
    rw [hspec]
    have hmid : (U * Matrix.diagonal dPos * Uᴴ) *
        (U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ) =
        U * (Matrix.diagonal dPos * Matrix.diagonal (Complex.ofReal ∘ lam)) * Uᴴ := by
      calc (U * Matrix.diagonal dPos * Uᴴ) * (U * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ)
          = U * Matrix.diagonal dPos * (Uᴴ * U) * Matrix.diagonal (Complex.ofReal ∘ lam) * Uᴴ := by
            simp only [Matrix.mul_assoc]
        _ = U * (Matrix.diagonal dPos * Matrix.diagonal (Complex.ofReal ∘ lam)) * Uᴴ := by
            rw [hU_star_mul, Matrix.mul_one]; simp only [Matrix.mul_assoc]
    rw [hmid, Matrix.trace_mul_cycle, hU_star_mul, Matrix.one_mul, Matrix.diagonal_mul_diagonal]
    simp [Matrix.trace, Matrix.diag]
  have hsum_lam : ∑ i : α, lam i = 0 := by
    have h := congrArg Complex.re (hH.trace_eq_sum_eigenvalues.symm.trans htr0)
    simpa [lam] using h
  rw [hPH]
  simp only [Complex.re_sum]
  have hre : ∀ i ∈ (Finset.univ : Finset α),
      (dPos i * (lam i : ℂ)).re = (|lam i| + lam i) / 2 := by
    intro i _
    dsimp only [dPos]
    by_cases hl : 0 < lam i
    · simp [hl, abs_of_pos hl]
    · have hle : lam i ≤ 0 := not_lt.mp hl
      simp [hl, abs_of_nonpos hle]
  rw [Finset.sum_congr rfl hre]
  calc ∑ i : α, (|lam i| + lam i) / 2
      = (1 / 2 : ℝ) * (∑ i : α, |lam i|) + (1 / 2 : ℝ) * (∑ i : α, lam i) := by
        simp_rw [div_eq_inv_mul, ← Finset.mul_sum, Finset.sum_add_distrib]; ring
    _ = (1 / 2 : ℝ) * ∑ i : α, |lam i| := by rw [hsum_lam, mul_zero, add_zero]

private lemma traceDist_le_swap (ρ σ : DensityState α) :
    traceDist ρ.mat σ.mat ≤ traceDist σ.mat ρ.mat := by
  have h1 : (ρ.mat - σ.mat).IsHermitian := ρ.isHermitian.sub σ.isHermitian
  have h1_tr : (ρ.mat - σ.mat).trace = 0 := by
    rw [Matrix.trace_sub, ρ.trace_eq_one, σ.trace_eq_one, sub_self]
  have h2 : (σ.mat - ρ.mat).IsHermitian := σ.isHermitian.sub ρ.isHermitian
  have h2_tr : (σ.mat - ρ.mat).trace = 0 := by
    rw [Matrix.trace_sub, σ.trace_eq_one, ρ.trace_eq_one, sub_self]
  obtain ⟨P, hP0, hP1, hPatt⟩ := exists_proj_attaining_half_traceNormHerm h1 h1_tr
  have hQ := re_trace_effect_mul_le_half_traceNormHerm h2 h2_tr hP1 (by simpa using hP0)
  have heq_tr : (((1 - P) * (σ.mat - ρ.mat)).trace).re =
      ((P * (ρ.mat - σ.mat)).trace).re := by
    have hexp : (1 - P) * (σ.mat - ρ.mat) = (σ.mat - ρ.mat) + P * (ρ.mat - σ.mat) := by
      simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul]; abel
    rw [hexp, Matrix.trace_add, h2_tr, zero_add]
  unfold traceDist
  linarith

/-- Symmetry of trace distance on density states. -/
theorem traceDist_comm (ρ σ : DensityState α) :
    traceDist ρ.mat σ.mat = traceDist σ.mat ρ.mat :=
  le_antisymm (traceDist_le_swap ρ σ) (traceDist_le_swap σ ρ)

/-- Triangle inequality for trace distance on density states. -/
theorem traceDist_triangle (ρ ω σ : DensityState α) :
    traceDist ρ.mat σ.mat ≤ traceDist ρ.mat ω.mat + traceDist ω.mat σ.mat := by
  have h13 : (ρ.mat - σ.mat).IsHermitian := ρ.isHermitian.sub σ.isHermitian
  have h13_tr : (ρ.mat - σ.mat).trace = 0 := by
    rw [Matrix.trace_sub, ρ.trace_eq_one, σ.trace_eq_one, sub_self]
  have h12 : (ρ.mat - ω.mat).IsHermitian := ρ.isHermitian.sub ω.isHermitian
  have h12_tr : (ρ.mat - ω.mat).trace = 0 := by
    rw [Matrix.trace_sub, ρ.trace_eq_one, ω.trace_eq_one, sub_self]
  have h23 : (ω.mat - σ.mat).IsHermitian := ω.isHermitian.sub σ.isHermitian
  have h23_tr : (ω.mat - σ.mat).trace = 0 := by
    rw [Matrix.trace_sub, ω.trace_eq_one, σ.trace_eq_one, sub_self]
  obtain ⟨P, hP0, hP1, hPatt⟩ := exists_proj_attaining_half_traceNormHerm h13 h13_tr
  have ub12 := re_trace_effect_mul_le_half_traceNormHerm h12 h12_tr hP0 hP1
  have ub23 := re_trace_effect_mul_le_half_traceNormHerm h23 h23_tr hP0 hP1
  have hsplit : (P * (ρ.mat - σ.mat)).trace.re =
      (P * (ρ.mat - ω.mat)).trace.re + (P * (ω.mat - σ.mat)).trace.re := by
    have hm : P * (ρ.mat - σ.mat) = P * (ρ.mat - ω.mat) + P * (ω.mat - σ.mat) := by
      simp only [Matrix.mul_sub]; abel
    rw [hm, Matrix.trace_add, Complex.add_re]
  unfold traceDist
  linarith

end TraceDistance

/-! ## Section 4: Verbatim Section 5 Definitions (`arXiv:2306.12416v3`, Defs. 27–30) -/

section OperationalDefinitions

variable {A B : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]

/-- **Definition 27 (`arXiv:2306.12416v3`, p. 14)**:
A rate `R : ℝ` is `(n, ε)`-achievable for an input state `σ ∈ D(A^{⊗ n})` under `N : A → B`
if there exists an input state `σ̂ ∈ D(A^{⊗ n})` of rank `|σ̂| ≤ 2^{n R}` such that
`½ ‖N^{⊗ n}(σ̂) - N^{⊗ n}(σ)‖₁ ≤ ε`. -/
def IsAchievableResolvabilityRate (N : CPTPMap A B) (n : ℕ) (ε : ℝ)
    (σ : DensityState (Fin n → A)) (R : ℝ) : Prop :=
  ∃ σ_hat : DensityState (Fin n → A),
    (σ_hat.rank : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * R) ∧
    traceDist ((N.tensorPow n).mapState σ_hat).mat ((N.tensorPow n).mapState σ).mat ≤ ε

/-- `R_ε^0(N^{⊗ n}, σ^{A^n}) = inf { R : (n, ε)-achievable }` (Definition 27). -/
def R0_eps (N : CPTPMap A B) (n : ℕ) (ε : ℝ) (σ : DensityState (Fin n → A)) : ℝ :=
  sInf {R : ℝ | IsAchievableResolvabilityRate N n ε σ R}

/-- Worst-case blocklength-`n` `ε`-resolvability rate `sup_{σ^{A^n}} R_ε^0(N^{⊗ n}, σ^{A^n})`. -/
def worstCaseR0 (N : CPTPMap A B) (n : ℕ) (ε : ℝ) : ℝ :=
  sSup (Set.range (R0_eps N n ε))

/-- **Asymptotic Resolvability Rate `R(N)` (Definition 27, `arXiv:2306.12416v3`, p. 14)**:
`R(N) = sup_{ε > 0} limsup_{n → ∞} sup_{σ^{A^n}} R_ε^0(N^{⊗ n}, σ^{A^n})`. -/
def resolvabilityRate (N : CPTPMap A B) : ℝ :=
  sSup ((fun ε : ℝ => Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop) '' Set.Ioi 0)

/-- Expectation value `Re ⟨Φ | ω | Φ⟩` of a Hermitian matrix `ω` on a vector `Φ`. -/
def pureFidelity {γ : Type} [Fintype γ] (Φ : γ → ℂ) (ω : Matrix γ γ ℂ) : ℝ :=
  (star Φ ⬝ᵥ (ω *ᵥ Φ)).re

/-- **Definition 28 (`arXiv:2306.12416v3`, p. 15)**:
An `(n, Θ, ε)` quantum transmission code for `N : A → B` consists of a nonempty message
dimension `Θ ≥ 1`, CPTP encoder `E : C → A^{⊗ n}` (`C = Fin Θ`), and CPTP decoder
`D : B^{⊗ n} → C` such that for every pure state `|Φ⟩ ∈ C ⊗ C_R`, the purified distance
`P(|Φ⟩⟨Φ|, (id_{C_R} ⊗ (D ∘ N^{⊗ n} ∘ E))(|Φ⟩⟨Φ|)) = √(1 - ⟨Φ|ω|Φ⟩)` is at most `ε`. -/
structure QuantumTransmissionCode (N : CPTPMap A B) (n Θ : ℕ) (ε : ℝ) where
  hΘ : 0 < Θ
  enc : CPTPMap (Fin Θ) (Fin n → A)
  dec : CPTPMap (Fin n → B) (Fin Θ)
  err_le : ∀ (Φ : Fin Θ × Fin Θ → ℂ) (hΦ : ∑ p : Fin Θ × Fin Θ, Complex.normSq (Φ p) = 1),
    Real.sqrt (1 - pureFidelity Φ
      (((CPTPMap.id (Fin Θ)).tensor (dec.comp ((N.tensorPow n).comp enc))).mapState
        (DensityState.pure Φ hΦ)).mat) ≤ ε

/-- Maximum transmissible Hilbert-space dimension `N_E(n, ε | N)` (Definition 29). -/
def maxCodeDim (N : CPTPMap A B) (n : ℕ) (ε : ℝ) : ℕ :=
  sSup {Θ : ℕ | Nonempty (QuantumTransmissionCode N n Θ ε)}

/-- **Weak Converse Quantum Capacity `Q(N)` (Definition 29, `arXiv:2306.12416v3`, p. 15)**:
`Q(N) = inf_{ε ∈ (0, 1)} liminf_{n → ∞} (1 / n) log₂ N_E(n, ε | N)`. -/
def weakQuantumCapacity (N : CPTPMap A B) : ℝ :=
  sInf ((fun ε : ℝ =>
    Filter.liminf (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ))
      Filter.atTop) '' Set.Ioo 0 1)

/-- Predicate for strong-converse upper bounds `R ≥ 0` (Definition 30): every sequence of
`(n + 1, Θ_n, ε_n)` codes (`ε_n ≤ 1`) with `liminf (1 / (n + 1)) log₂ Θ_n > R` satisfies `ε_n → 1`. -/
def IsStrongConverseRate (N : CPTPMap A B) (R : ℝ) : Prop :=
  0 ≤ R ∧
  ∀ (Θ : ℕ → ℕ) (ε : ℕ → ℝ),
    (∀ n, ε n ≤ 1) →
    (∀ n, Nonempty (QuantumTransmissionCode N (n + 1) (Θ n) (ε n))) →
    R < Filter.liminf
      (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) * Real.logb 2 (Θ n : ℝ)) Filter.atTop →
    Filter.Tendsto ε Filter.atTop (𝓝 1)

/-- **Strong Converse Quantum Capacity `Q̂(N)` (Definition 30, `arXiv:2306.12416v3`, p. 15)**. -/
def strongConverseQuantumCapacity (N : CPTPMap A B) : ℝ :=
  sInf {R : ℝ | IsStrongConverseRate N R}

/-- **Atif–Pradhan–Winter Conjecture 33 (`arXiv:2306.12416v3`, p. 16)**:
`Q(N) ≤ R(N)` for every channel `N`. -/
def Conjecture33HoldsFor (N : CPTPMap A B) : Prop :=
  weakQuantumCapacity N ≤ resolvabilityRate N

/-- **Emergent Mind Open Problem Equality Statement**: `R(N) = Q(N)`. -/
def ResolvabilityEqualsCapacity (N : CPTPMap A B) : Prop :=
  resolvabilityRate N = weakQuantumCapacity N

/-! ### Order, Nonnegativity, and Invariance Properties -/

lemma achievable_nonneg_of_pos (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) {ε : ℝ}
    {σ : DensityState (Fin n → A)} {R : ℝ}
    (hR : IsAchievableResolvabilityRate N n ε σ R) : 0 ≤ R := by
  obtain ⟨σ_hat, hrank, _⟩ := hR
  have h1 : (1 : ℝ) ≤ (σ_hat.rank : ℝ) := by exact_mod_cast σ_hat.rank_pos
  have hpow : (2 : ℝ) ^ (0 : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * R) := by simpa using h1.trans hrank
  have hnR : (0 : ℝ) ≤ (n : ℝ) * R := (Real.rpow_le_rpow_left_iff (by norm_num)).mp hpow
  have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
  exact nonneg_of_mul_nonneg_right hnR hn_pos

lemma achievable_card_logb (N : CPTPMap A B) (n : ℕ) {ε : ℝ} (hε : 0 ≤ ε)
    (σ : DensityState (Fin n → A)) :
    IsAchievableResolvabilityRate N n ε σ (Real.logb 2 (Fintype.card A : ℝ)) := by
  have : Nonempty (Fin n → A) := σ.nonempty_of_state
  refine ⟨σ, ?_, ?_⟩
  · by_cases hn : n = 0
    · subst hn
      have hcard1 : Fintype.card (Fin 0 → A) = 1 := Fintype.card_unique
      have hr : σ.rank ≤ 1 := σ.rank_le_card.trans (le_of_eq hcard1)
      simpa using (show (σ.rank : ℝ) ≤ 1 by exact_mod_cast hr)
    · have hn_pos : 0 < n := Nat.pos_of_ne_zero hn
      have : Nonempty A := ⟨(Classical.arbitrary (Fin n → A)) ⟨0, hn_pos⟩⟩
      have hA_pos : (0 : ℝ) < (Fintype.card A : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
      have hr : (σ.rank : ℝ) ≤ (Fintype.card A : ℝ) ^ n := by
        have h1 := σ.rank_le_card
        rw [Fintype.card_pi, Finset.prod_const, Finset.card_fin] at h1
        exact_mod_cast h1
      have hpow : (2 : ℝ) ^ ((n : ℝ) * Real.logb 2 (Fintype.card A : ℝ)) =
          (Fintype.card A : ℝ) ^ n := by
        rw [mul_comm, Real.rpow_mul (by norm_num),
          Real.rpow_logb (by norm_num) (by norm_num) hA_pos, Real.rpow_natCast]
      linarith
  · rw [traceDist_self]; exact hε

lemma bddBelow_achievable_of_pos (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) (ε : ℝ)
    (σ : DensityState (Fin n → A)) :
    BddBelow {R : ℝ | IsAchievableResolvabilityRate N n ε σ R} :=
  ⟨0, fun _ hR => achievable_nonneg_of_pos N hn hR⟩

lemma R0_eps_nonneg (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) {ε : ℝ} (hε : 0 ≤ ε)
    (σ : DensityState (Fin n → A)) : 0 ≤ R0_eps N n ε σ :=
  le_csInf ⟨_, achievable_card_logb N n hε σ⟩ fun _ hR => achievable_nonneg_of_pos N hn hR

lemma R0_eps_le_of_achievable (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) {ε R : ℝ}
    {σ : DensityState (Fin n → A)} (hR : IsAchievableResolvabilityRate N n ε σ R) :
    R0_eps N n ε σ ≤ R :=
  csInf_le (bddBelow_achievable_of_pos N hn ε σ) hR

lemma R0_eps_le_card_logb (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) {ε : ℝ} (hε : 0 ≤ ε)
    (σ : DensityState (Fin n → A)) :
    R0_eps N n ε σ ≤ Real.logb 2 (Fintype.card A : ℝ) :=
  R0_eps_le_of_achievable N hn (achievable_card_logb N n hε σ)

lemma R0_eps_anti_eps (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n) {ε₁ ε₂ : ℝ}
    (h1 : 0 ≤ ε₁) (h12 : ε₁ ≤ ε₂) (σ : DensityState (Fin n → A)) :
    R0_eps N n ε₂ σ ≤ R0_eps N n ε₁ σ := by
  refine csInf_le_csInf (bddBelow_achievable_of_pos N hn ε₂ σ)
    ⟨_, achievable_card_logb N n h1 σ⟩ ?_
  rintro R ⟨σ_hat, hrank, hdist⟩
  exact ⟨σ_hat, hrank, hdist.trans h12⟩

lemma bddAbove_range_R0_eps [Nonempty A] (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n)
    {ε : ℝ} (hε : 0 ≤ ε) : BddAbove (Set.range (R0_eps N n ε)) := by
  refine ⟨Real.logb 2 (Fintype.card A : ℝ), ?_⟩
  rintro _ ⟨σ, rfl⟩
  exact R0_eps_le_card_logb N hn hε σ

lemma worstCaseR0_nonneg [Nonempty A] (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n)
    {ε : ℝ} (hε : 0 ≤ ε) : 0 ≤ worstCaseR0 N n ε := by
  let σ₀ : DensityState (Fin n → A) := DensityState.maximallyMixed (Fin n → A)
  exact (R0_eps_nonneg N hn hε σ₀).trans (le_csSup (bddAbove_range_R0_eps N hn hε) ⟨σ₀, rfl⟩)

lemma worstCaseR0_le_card_logb [Nonempty A] (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n)
    {ε : ℝ} (hε : 0 ≤ ε) : worstCaseR0 N n ε ≤ Real.logb 2 (Fintype.card A : ℝ) := by
  let σ₀ : DensityState (Fin n → A) := DensityState.maximallyMixed (Fin n → A)
  refine csSup_le ⟨R0_eps N n ε σ₀, ⟨σ₀, rfl⟩⟩ ?_
  rintro _ ⟨σ, rfl⟩
  exact R0_eps_le_card_logb N hn hε σ

lemma worstCaseR0_anti_eps [Nonempty A] (N : CPTPMap A B) {n : ℕ} (hn : 1 ≤ n)
    {ε₁ ε₂ : ℝ} (h1 : 0 ≤ ε₁) (h12 : ε₁ ≤ ε₂) :
    worstCaseR0 N n ε₂ ≤ worstCaseR0 N n ε₁ := by
  let σ₀ : DensityState (Fin n → A) := DensityState.maximallyMixed (Fin n → A)
  refine csSup_le ⟨R0_eps N n ε₂ σ₀, ⟨σ₀, rfl⟩⟩ ?_
  rintro _ ⟨σ, rfl⟩
  exact (R0_eps_anti_eps N hn h1 h12 σ).trans
    (le_csSup (bddAbove_range_R0_eps N hn h1) ⟨σ, rfl⟩)

lemma isBoundedUnder_worstCaseR0 [Nonempty A] (N : CPTPMap A B) {ε : ℝ} (hε : 0 ≤ ε) :
    Filter.IsBoundedUnder (· ≤ ·) Filter.atTop (fun n : ℕ => worstCaseR0 N n ε) := by
  refine ⟨Real.logb 2 (Fintype.card A : ℝ), ?_⟩
  rw [Filter.eventually_map]
  filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_le_card_logb N hn hε

lemma isCoboundedUnder_worstCaseR0 [Nonempty A] (N : CPTPMap A B) {ε : ℝ} (hε : 0 ≤ ε) :
    Filter.IsCoboundedUnder (· ≤ ·) Filter.atTop (fun n : ℕ => worstCaseR0 N n ε) := by
  refine Filter.IsBoundedUnder.isCoboundedUnder_le ⟨0, ?_⟩
  rw [Filter.eventually_map]
  filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_nonneg N hn hε

lemma limsup_worstCaseR0_anti_eps [Nonempty A] (N : CPTPMap A B) {ε₁ ε₂ : ℝ}
    (h1 : 0 ≤ ε₁) (h12 : ε₁ ≤ ε₂) :
    Filter.limsup (fun n : ℕ => worstCaseR0 N n ε₂) Filter.atTop ≤
      Filter.limsup (fun n : ℕ => worstCaseR0 N n ε₁) Filter.atTop := by
  refine Filter.limsup_le_limsup ?_
    (isCoboundedUnder_worstCaseR0 N (h1.trans h12))
    (isBoundedUnder_worstCaseR0 N h1)
  filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_anti_eps N hn h1 h12

/-- If `limsup_{n → ∞} worstCaseR0 N n ε = L` for every `ε ∈ (0, 1)`, then `resolvabilityRate N = L`. -/
lemma resolvabilityRate_eq_of_Ioo [Nonempty A] (N : CPTPMap A B) (L : ℝ)
    (hL : ∀ ε ∈ Set.Ioo (0 : ℝ) 1,
      Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop = L) :
    resolvabilityRate N = L := by
  unfold resolvabilityRate
  have h12 : (1 / 2 : ℝ) ∈ Set.Ioo (0 : ℝ) 1 := by constructor <;> norm_num
  have hmem : L ∈ (fun ε : ℝ => Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop) ''
      Set.Ioi 0 := ⟨1 / 2, by norm_num, hL (1 / 2) h12⟩
  have hupper : ∀ y ∈ (fun ε : ℝ => Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop) ''
      Set.Ioi 0, y ≤ L := by
    rintro _ ⟨ε, hε : 0 < ε, rfl⟩
    by_cases hlt : ε < 1
    · exact le_of_eq (hL ε ⟨hε, hlt⟩)
    · have hge : (1 / 2 : ℝ) ≤ ε := by linarith
      exact (limsup_worstCaseR0_anti_eps N (by norm_num) hge).trans (le_of_eq (hL (1 / 2) h12))
  exact le_antisymm (csSup_le ⟨L, hmem⟩ hupper) (le_csSup ⟨L, hupper⟩ hmem)

/-- **Mutual Post-Processing Invariance of `resolvabilityRate`**:
If `N₂ = Φ ∘ N₁` and `N₁ = Ψ ∘ N₂` for CPTP channels `Φ, Ψ`, then `R(N₁) = R(N₂)`. -/
theorem resolvabilityRate_eq_of_mutual_postproc {B₁ B₂ : Type}
    [Fintype B₁] [DecidableEq B₁] [Fintype B₂] [DecidableEq B₂]
    (N₁ : CPTPMap A B₁) (N₂ : CPTPMap A B₂)
    (Φ : CPTPMap B₁ B₂) (Ψ : CPTPMap B₂ B₁)
    (h12 : ∀ X, (Φ.comp N₁).apply X = N₂.apply X)
    (h21 : ∀ X, (Ψ.comp N₂).apply X = N₁.apply X) :
    resolvabilityRate N₁ = resolvabilityRate N₂ := by
  have htd : ∀ (n : ℕ) (ρ σ : DensityState (Fin n → A)),
      traceDist ((N₁.tensorPow n).mapState ρ).mat ((N₁.tensorPow n).mapState σ).mat =
        traceDist ((N₂.tensorPow n).mapState ρ).mat ((N₂.tensorPow n).mapState σ).mat := by
    intro n ρ σ
    have hm12 : ∀ ω : DensityState (Fin n → A),
        (Φ.tensorPow n).mapState ((N₁.tensorPow n).mapState ω) = (N₂.tensorPow n).mapState ω := by
      intro ω
      rw [← CPTPMap.tensorPow_comp_mapState]
      apply DensityState.ext
      exact CPTPMap.tensorPow_apply_congr (Φ.comp N₁) N₂ h12 n ω.mat
    have hm21 : ∀ ω : DensityState (Fin n → A),
        (Ψ.tensorPow n).mapState ((N₂.tensorPow n).mapState ω) = (N₁.tensorPow n).mapState ω := by
      intro ω
      rw [← CPTPMap.tensorPow_comp_mapState]
      apply DensityState.ext
      exact CPTPMap.tensorPow_apply_congr (Ψ.comp N₂) N₁ h21 n ω.mat
    apply le_antisymm
    · rw [← hm21 ρ, ← hm21 σ]
      exact traceDist_cptp_le (Ψ.tensorPow n) _ _
    · rw [← hm12 ρ, ← hm12 σ]
      exact traceDist_cptp_le (Φ.tensorPow n) _ _
  have hach : IsAchievableResolvabilityRate N₁ = IsAchievableResolvabilityRate N₂ := by
    ext n ε σ R
    simp only [IsAchievableResolvabilityRate, htd]
  have hR0 : R0_eps N₁ = R0_eps N₂ := by
    ext n ε σ; simp [R0_eps, hach]
  have hwc : worstCaseR0 N₁ = worstCaseR0 N₂ := by
    ext n ε; simp [worstCaseR0, hR0]
  simp [resolvabilityRate, hwc]

/-- Unitary input/output reindexing preserves `resolvabilityRate`. -/
theorem resolvabilityRate_conj_equiv {A' B' : Type}
    [Fintype A'] [DecidableEq A'] [Fintype B'] [DecidableEq B']
    (N : CPTPMap A B) (eA : A' ≃ A) (eB : B ≃ B') :
    resolvabilityRate ((CPTPMap.ofEquiv eB).comp (N.comp (CPTPMap.ofEquiv eA))) =
      resolvabilityRate N := by
  let M : CPTPMap A' B := N.comp (CPTPMap.ofEquiv eA)
  have hpost : resolvabilityRate ((CPTPMap.ofEquiv eB).comp M) = resolvabilityRate M := by
    refine resolvabilityRate_eq_of_mutual_postproc ((CPTPMap.ofEquiv eB).comp M) M
      (CPTPMap.ofEquiv eB.symm) (CPTPMap.ofEquiv eB) ?_ (fun _ => rfl)
    intro X
    simp only [CPTPMap.comp_apply, CPTPMap.ofEquiv_apply]
    ext b₁ b₂; simp
  rw [hpost]
  have hwc : ∀ (n : ℕ) (ε : ℝ), worstCaseR0 M n ε = worstCaseR0 N n ε := by
    intro n ε
    let eAn : (Fin n → A') ≃ (Fin n → A) := Equiv.piCongrRight fun _ => eA
    have hmap : ∀ ω : DensityState (Fin n → A'),
        (M.tensorPow n).mapState ω = (N.tensorPow n).mapState (ω.reindex eAn) := by
      intro ω
      dsimp only [M]
      rw [CPTPMap.tensorPow_comp_mapState]
      congr 1
      apply DensityState.ext
      rw [show ((CPTPMap.ofEquiv eA).tensorPow n).mapState ω =
          ((CPTPMap.ofEquiv eA).tensorPow n).mapState ω from rfl]
      change (((CPTPMap.ofEquiv eA).tensorPow n).apply ω.mat) = (ω.reindex eAn).mat
      rw [CPTPMap.tensorPow_ofEquiv_apply, CPTPMap.ofEquiv_apply]
      rfl
    have hR0 : ∀ σ' : DensityState (Fin n → A'),
        R0_eps M n ε σ' = R0_eps N n ε (σ'.reindex eAn) := by
      intro σ'
      unfold R0_eps
      congr 1; ext R
      constructor
      · rintro ⟨σ_hat', hrank, hdist⟩
        refine ⟨σ_hat'.reindex eAn, ?_, ?_⟩
        · simpa using hrank
        · rwa [← hmap σ_hat', ← hmap σ']
      · rintro ⟨σ_hat, hrank, hdist⟩
        refine ⟨σ_hat.reindex eAn.symm, ?_, ?_⟩
        · simpa using hrank
        · have hret : (σ_hat.reindex eAn.symm).reindex eAn = σ_hat := by
            ext x y; simp [DensityState.reindex]
          rw [hmap, hmap, hret]
          exact hdist
    have hrange : Set.range (R0_eps M n ε) = Set.range (R0_eps N n ε) := by
      ext y; constructor
      · rintro ⟨σ', rfl⟩; exact ⟨σ'.reindex eAn, (hR0 σ').symm⟩
      · rintro ⟨σ, rfl⟩
        have hret : (σ.reindex eAn.symm).reindex eAn = σ := by
          ext x y; simp [DensityState.reindex]
        exact ⟨σ.reindex eAn.symm, by rw [hR0, hret]⟩
    simp [worstCaseR0, hrange]
  simp [resolvabilityRate, hwc]

end OperationalDefinitions

/-! ## Section 5: Unified Isometric-Sector Strong Converse & Quantum Capacity Evaluation -/

section QuantumCapacityEvaluation

variable {A B : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]

/-- An **isometric sector factorization** of `N : A → B` through a finite sector space `M`:
each Kraus operator factors as `K_s = ι_s * π_s` where `ι_s : M → B` is an isometry
(`ι_sᴴ * ι_s = 1`). Note `∑_s π_sᴴ * π_s = 1` follows automatically from `N.trace_preserving`. -/
structure IsometricSectorFactorization (N : CPTPMap A B) (M : Type)
    [Fintype M] [DecidableEq M] where
  pi : N.ι → Matrix M A ℂ
  iota : N.ι → Matrix B M ℂ
  kraus_eq : ∀ s : N.ι, N.kraus s = iota s * pi s
  iota_isometry : ∀ s : N.ι, (iota s)ᴴ * iota s = 1

namespace IsometricSectorFactorization

lemma sum_pi_conjTranspose_mul {M : Type} [Fintype M] [DecidableEq M]
    {N : CPTPMap A B} (F : IsometricSectorFactorization N M) :
    ∑ s : N.ι, (F.pi s)ᴴ * F.pi s = 1 := by
  calc ∑ s : N.ι, (F.pi s)ᴴ * F.pi s
      = ∑ s : N.ι, (F.pi s)ᴴ * ((F.iota s)ᴴ * F.iota s) * F.pi s := by
        refine Finset.sum_congr rfl fun s _ => ?_
        rw [F.iota_isometry s, Matrix.mul_one]
    _ = ∑ s : N.ι, (N.kraus s)ᴴ * N.kraus s := by
        refine Finset.sum_congr rfl fun s _ => ?_
        rw [F.kraus_eq s, Matrix.conjTranspose_mul]
        simp only [Matrix.mul_assoc]
    _ = 1 := N.trace_preserving

/-- `IsometricSectorFactorization` lifts to `n`-fold tensor powers through `Fin n → M`. -/
def tensorPow {M : Type} [Fintype M] [DecidableEq M]
    {N : CPTPMap A B} (F : IsometricSectorFactorization N M) (n : ℕ) :
    IsometricSectorFactorization (N.tensorPow n) (Fin n → M) where
  pi := fun s => Matrix.of fun u x => ∏ j : Fin n, F.pi (s j) (u j) (x j)
  iota := fun s => Matrix.of fun y u => ∏ j : Fin n, F.iota (s j) (y j) (u j)
  kraus_eq := by
    intro s; ext y x
    rw [Matrix.mul_apply]
    simp only [CPTPMap.tensorPow, Matrix.of_apply, F.kraus_eq, Matrix.mul_apply, ← Finset.prod_mul_distrib]
    exact Fintype.prod_sum fun j u => F.iota (s j) (y j) u * F.pi (s j) u (x j)
  iota_isometry := by
    intro s; ext u₁ u₂
    rw [Matrix.mul_apply]
    simp only [Matrix.conjTranspose_apply, Matrix.of_apply, star_prod, ← Finset.prod_mul_distrib,
      Matrix.one_apply]
    rw [(Fintype.prod_sum fun (j : Fin n) (b : B) =>
      star (F.iota (s j) b (u₁ j)) * F.iota (s j) b (u₂ j)).symm]
    have h1 : ∀ j : Fin n,
        ∑ b : B, star (F.iota (s j) b (u₁ j)) * F.iota (s j) b (u₂ j) =
          (1 : Matrix M M ℂ) (u₁ j) (u₂ j) := by
      intro j
      change ((F.iota (s j))ᴴ * F.iota (s j)) (u₁ j) (u₂ j) = _
      rw [F.iota_isometry]
    simp_rw [h1, Matrix.one_apply]
    by_cases hu : u₁ = u₂
    · subst hu; simp
    · obtain ⟨j₀, hj₀⟩ : ∃ j, u₁ j ≠ u₂ j := by
        by_contra hall; push Not at hall; exact hu (funext hall)
      rw [Finset.prod_eq_zero (Finset.mem_univ j₀)]
      · simp [hu]
      · simp [hj₀]

end IsometricSectorFactorization

/-- Maximally entangled unit vector `|Φ⁺_Θ⟩ = Θ^{-1/2} ∑_i |i, i⟩`. -/
def maxEntVec (Θ : ℕ) : Fin Θ × Fin Θ → ℂ :=
  fun p => if p.1 = p.2 then ((1 : ℂ) / (Real.sqrt (Θ : ℝ) : ℂ)) else 0

lemma maxEntVec_normSq (Θ : ℕ) (hΘ : 0 < Θ) :
    ∑ p : Fin Θ × Fin Θ, Complex.normSq (maxEntVec Θ p) = 1 := by
  have hΘ_pos : (0 : ℝ) < (Θ : ℝ) := Nat.cast_pos.mpr hΘ
  have hsq : Real.sqrt (Θ : ℝ) * Real.sqrt (Θ : ℝ) = (Θ : ℝ) :=
    Real.mul_self_sqrt hΘ_pos.le
  rw [Fintype.sum_prod_type]
  have hrow : ∀ i : Fin Θ,
      ∑ j : Fin Θ, Complex.normSq (maxEntVec Θ (i, j)) = (1 : ℝ) / (Θ : ℝ) := by
    intro i
    rw [Finset.sum_eq_single i]
    · simp [maxEntVec, Complex.normSq_ofReal, hsq]
    · intro j _ hji; simp [maxEntVec, Ne.symm hji]
    · intro h; exact absurd (Finset.mem_univ i) h
  simp_rw [hrow, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  exact mul_one_div_cancel hΘ_pos.ne'

private lemma pureFidelity_maxEnt_eq {Θ : ℕ} (hΘ : 0 < Θ)
    (Ψ : CPTPMap (Fin Θ) (Fin Θ)) :
    pureFidelity (maxEntVec Θ)
      (((CPTPMap.id (Fin Θ)).tensor Ψ).mapState
        (DensityState.pure (maxEntVec Θ) (maxEntVec_normSq Θ hΘ))).mat =
      ((Θ : ℝ) ^ 2)⁻¹ * ∑ l : Ψ.ι, Complex.normSq ((Ψ.kraus l).trace) := by
  have hΘ_pos : (0 : ℝ) < (Θ : ℝ) := Nat.cast_pos.mpr hΘ
  have hsq : Real.sqrt (Θ : ℝ) * Real.sqrt (Θ : ℝ) = (Θ : ℝ) :=
    Real.mul_self_sqrt hΘ_pos.le
  let Φ := maxEntVec Θ
  unfold pureFidelity CPTPMap.mapState CPTPMap.apply DensityState.pure
  dsimp only
  have hsum : star Φ ⬝ᵥ ((∑ s : Unit × Ψ.ι,
      ((CPTPMap.id (Fin Θ)).tensor Ψ).kraus s * Matrix.vecMulVec Φ (star Φ) *
        (((CPTPMap.id (Fin Θ)).tensor Ψ).kraus s)ᴴ) *ᵥ Φ) =
      ((∑ l : Ψ.ι, Complex.normSq
        (star Φ ⬝ᵥ ((((CPTPMap.id (Fin Θ)).tensor Ψ).kraus ((), l)) *ᵥ Φ)) : ℝ) : ℂ) := by
    rw [Matrix.sum_mulVec, dotProduct_sum, Fintype.sum_prod_type,
      Finset.univ_unique, Finset.sum_singleton, Complex.ofReal_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    let K := ((CPTPMap.id (Fin Θ)).tensor Ψ).kraus ((), l)
    have hK : star Φ ⬝ᵥ ((K * Matrix.vecMulVec Φ (star Φ) * Kᴴ) *ᵥ Φ) =
        (star Φ ⬝ᵥ (K *ᵥ Φ)) * star (star Φ ⬝ᵥ (K *ᵥ Φ)) := by
      have hvec : (K * Matrix.vecMulVec Φ (star Φ) * Kᴴ) *ᵥ Φ =
          fun p => (∑ r, K p r * Φ r) * (∑ q, ∑ t, Φ q * star (K q t) * star (Φ t)) := by
        ext p
        calc ((K * Matrix.vecMulVec Φ (star Φ) * Kᴴ) *ᵥ Φ) p
            = ∑ q, (∑ t, (∑ r, K p r * (Φ r * star (Φ t))) * star (K q t)) * Φ q := by
                simp only [Matrix.mulVec, dotProduct, Matrix.mul_apply, Matrix.vecMulVec_apply,
                  Matrix.conjTranspose_apply, Pi.star_apply]
          _ = ∑ q, ∑ t, ∑ r, K p r * (Φ r * star (Φ t)) * star (K q t) * Φ q := by
                simp_rw [Finset.sum_mul]
          _ = ∑ q, ∑ r, ∑ t, (K p r * Φ r) * (Φ q * star (K q t) * star (Φ t)) := by
                refine Finset.sum_congr rfl fun q _ => ?_
                rw [Finset.sum_comm]
                exact Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun t _ => by ring
          _ = ∑ r, ∑ q, ∑ t, (K p r * Φ r) * (Φ q * star (K q t) * star (Φ t)) :=
                Finset.sum_comm
          _ = (∑ r, K p r * Φ r) * (∑ q, ∑ t, Φ q * star (K q t) * star (Φ t)) := by
                simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
      rw [hvec]
      let S : ℂ := ∑ q, ∑ t, Φ q * star (K q t) * star (Φ t)
      have hS : star (star Φ ⬝ᵥ (K *ᵥ Φ)) = S := by
        simp only [S, dotProduct, Matrix.mulVec, Pi.star_apply, star_sum, star_mul, star_star,
          Finset.mul_sum]
        exact Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun t _ => by ring
      rw [hS]
      change (∑ p, (star Φ) p * ((∑ r, K p r * Φ r) * S)) =
        (∑ p, (star Φ) p * (∑ r, K p r * Φ r)) * S
      simp_rw [← mul_assoc, ← Finset.sum_mul]
    change star Φ ⬝ᵥ ((K * Matrix.vecMulVec Φ (star Φ) * Kᴴ) *ᵥ Φ) =
      (Complex.normSq (star Φ ⬝ᵥ (K *ᵥ Φ)) : ℂ)
    rw [hK, Complex.star_def, Complex.mul_conj]
  change (star Φ ⬝ᵥ ((∑ s : Unit × Ψ.ι,
      ((CPTPMap.id (Fin Θ)).tensor Ψ).kraus s * Matrix.vecMulVec Φ (star Φ) *
        (((CPTPMap.id (Fin Θ)).tensor Ψ).kraus s)ᴴ) *ᵥ Φ)).re = _
  rw [hsum]
  simp only [Complex.ofReal_re]
  have hinner : ∀ l : Ψ.ι,
      star Φ ⬝ᵥ ((((CPTPMap.id (Fin Θ)).tensor Ψ).kraus ((), l)) *ᵥ Φ) =
        ((1 : ℂ) / (Θ : ℂ)) * (Ψ.kraus l).trace := by
    intro l
    simp only [dotProduct, Matrix.mulVec, CPTPMap.tensor, CPTPMap.id, Matrix.of_apply,
      Matrix.one_apply, Fintype.sum_prod_type, Pi.star_apply]
    have h1 : ∀ i j : Fin Θ,
        star (Φ (i, j)) * (∑ a : Fin Θ, ∑ b : Fin Θ,
          (if i = a then (1 : ℂ) else 0) * Ψ.kraus l j b * Φ (a, b)) =
        if i = j then ((1 : ℂ) / (Θ : ℂ)) * Ψ.kraus l i i else 0 := by
      intro i j
      by_cases hij : i = j
      · subst hij
        rw [Finset.sum_eq_single i]
        · rw [Finset.sum_eq_single i]
          · simp only [Φ, maxEntVec, ↓reduceIte, one_mul, Complex.star_def]
            have hc : (starRingEnd ℂ) ((1 : ℂ) / ↑(Real.sqrt ↑Θ)) =
                (1 : ℂ) / ↑(Real.sqrt ↑Θ) := by simp [Complex.conj_ofReal]
            rw [hc]
            have hmul : ((1 : ℂ) / ↑(Real.sqrt ↑Θ)) * ((1 : ℂ) / ↑(Real.sqrt ↑Θ)) =
                (1 : ℂ) / (Θ : ℂ) := by
              have hne : (↑(Real.sqrt (Θ : ℝ)) : ℂ) ≠ 0 :=
                Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr hΘ_pos)
              field_simp [hne]
              rw [sq]; exact_mod_cast hsq.symm
            calc ((1 : ℂ) / ↑(Real.sqrt ↑Θ)) * (Ψ.kraus l i i * ((1 : ℂ) / ↑(Real.sqrt ↑Θ)))
                = (((1 : ℂ) / ↑(Real.sqrt ↑Θ)) * ((1 : ℂ) / ↑(Real.sqrt ↑Θ))) * Ψ.kraus l i i := by ring
              _ = ((1 : ℂ) / (Θ : ℂ)) * Ψ.kraus l i i := by rw [hmul]
          · intro b _ hbi; simp [Φ, maxEntVec, Ne.symm hbi]
          · intro h; exact absurd (Finset.mem_univ i) h
        · intro a _ hai
          refine Finset.sum_eq_zero fun b _ => ?_
          simp [Ne.symm hai]
        · intro h; exact absurd (Finset.mem_univ i) h
      · simp [Φ, maxEntVec, hij]
    simp_rw [h1, Finset.sum_ite_eq, Finset.mem_univ, reduceIte, ← Finset.mul_sum]
    rfl
  simp_rw [hinner, Complex.normSq_mul, Complex.normSq_div, Complex.normSq_one,
    Complex.normSq_natCast, ← Finset.mul_sum]
  ring

/-- **Unified Isometric-Sector Strong-Converse Code Bound**:
If `N : A → B` admits an `IsometricSectorFactorization` through `M`, then every `(n, Θ, ε)`
quantum transmission code satisfies `0 ≤ ε` and `1 - ε ^ 2 ≤ (|M| ^ n : ℝ) / Θ`. -/
theorem code_bound_of_isometric_sector {M : Type} [Fintype M] [DecidableEq M]
    {N : CPTPMap A B} (F : IsometricSectorFactorization N M)
    {n Θ : ℕ} {ε : ℝ} (code : QuantumTransmissionCode N n Θ ε) :
    0 ≤ ε ∧ 1 - ε ^ 2 ≤ ((Fintype.card M : ℝ) ^ n) / (Θ : ℝ) := by
  have hΘ := code.hΘ
  have hΘ_pos : (0 : ℝ) < (Θ : ℝ) := Nat.cast_pos.mpr hΘ
  let Fn := F.tensorPow n
  let Ψ : CPTPMap (Fin Θ) (Fin Θ) := code.dec.comp ((N.tensorPow n).comp code.enc)
  have herr := code.err_le (maxEntVec Θ) (maxEntVec_normSq Θ hΘ)
  have hε_nonneg : 0 ≤ ε := (Real.sqrt_nonneg _).trans herr
  refine ⟨hε_nonneg, ?_⟩
  let Fe : ℝ := pureFidelity (maxEntVec Θ)
    (((CPTPMap.id (Fin Θ)).tensor Ψ).mapState
      (DensityState.pure (maxEntVec Θ) (maxEntVec_normSq Θ hΘ))).mat
  have h1_sub_le : 1 - ε ^ 2 ≤ Fe := by
    change Real.sqrt (1 - Fe) ≤ ε at herr
    by_cases hx : 0 ≤ 1 - Fe
    · have hsq : (Real.sqrt (1 - Fe)) ^ 2 ≤ ε ^ 2 := by
        nlinarith [Real.sqrt_nonneg (1 - Fe)]
      rw [Real.sq_sqrt hx] at hsq
      linarith
    · have hgt : 1 < Fe := by linarith
      nlinarith [sq_nonneg ε]
  suffices hFe_le : Fe ≤ ((Fintype.card M : ℝ) ^ n) / (Θ : ℝ) from h1_sub_le.trans hFe_le
  dsimp only [Fe]
  rw [pureFidelity_maxEnt_eq hΘ Ψ]
  let Mn := Fin n → M
  have hcardMn : (Fintype.card Mn : ℝ) = (Fintype.card M : ℝ) ^ n := by
    simp [Mn]
  have hsum_bound : ∑ l : Ψ.ι, Complex.normSq ((Ψ.kraus l).trace) ≤
      (Fintype.card Mn : ℝ) * (Θ : ℝ) := by
    change ∑ l : code.dec.ι × ((N.tensorPow n).ι × code.enc.ι),
      Complex.normSq ((code.dec.kraus l.1 * ((N.tensorPow n).kraus l.2.1 * code.enc.kraus l.2.2)).trace) ≤ _
    rw [Fintype.sum_prod_type]
    have hsingle : ∀ (b : code.dec.ι) (sa : (N.tensorPow n).ι × code.enc.ι),
        Complex.normSq ((code.dec.kraus b * ((N.tensorPow n).kraus sa.1 * code.enc.kraus sa.2)).trace) ≤
          (Fintype.card Mn : ℝ) * ∑ u : Mn,
            (∑ j : Fin Θ, Complex.normSq ((Fn.pi sa.1 * code.enc.kraus sa.2) u j)) *
            (∑ k : Fin Θ, Complex.normSq ((code.dec.kraus b * Fn.iota sa.1) k u)) := by
      intro b ⟨s, a⟩
      let P : Matrix Mn (Fin Θ) ℂ := Fn.pi s * code.enc.kraus a
      let Q : Matrix (Fin Θ) Mn ℂ := code.dec.kraus b * Fn.iota s
      have hfactor : code.dec.kraus b * ((N.tensorPow n).kraus s * code.enc.kraus a) = Q * P := by
        dsimp only [P, Q]
        rw [Fn.kraus_eq s]
        simp only [Matrix.mul_assoc]
      have htr : (Q * P).trace = ∑ u : Mn, ∑ j : Fin Θ, P u j * Q j u := by
        rw [Matrix.trace_mul_comm]
        simp [Matrix.trace, Matrix.diag, Matrix.mul_apply]
      rw [hfactor, htr]
      refine (complex_normSq_sum_le Finset.univ _).trans ?_
      rw [Finset.card_univ]
      refine mul_le_mul_of_nonneg_left ?_ (Nat.cast_nonneg _)
      exact Finset.sum_le_sum fun u _ => complex_normSq_sum_mul_le Finset.univ _ _
    have hstep1 :
        ∑ b : code.dec.ι, ∑ sa : (N.tensorPow n).ι × code.enc.ι,
          Complex.normSq ((code.dec.kraus b * ((N.tensorPow n).kraus sa.1 * code.enc.kraus sa.2)).trace) ≤
        ∑ b : code.dec.ι, ∑ sa : (N.tensorPow n).ι × code.enc.ι,
          (Fintype.card Mn : ℝ) * ∑ u : Mn,
            (∑ j : Fin Θ, Complex.normSq ((Fn.pi sa.1 * code.enc.kraus sa.2) u j)) *
            (∑ k : Fin Θ, Complex.normSq ((code.dec.kraus b * Fn.iota sa.1) k u)) :=
      Finset.sum_le_sum fun b _ => Finset.sum_le_sum fun sa _ => hsingle b sa
    refine hstep1.trans (le_of_eq ?_)
    rw [Finset.sum_comm]
    simp_rw [← Finset.mul_sum]
    congr 1
    have hdec_one : ∀ (s : (N.tensorPow n).ι) (u : Mn),
        ∑ b : code.dec.ι, ∑ k : Fin Θ,
          Complex.normSq ((code.dec.kraus b * Fn.iota s) k u) = 1 := by
      intro s u
      have hnorm : ∀ b : code.dec.ι,
          ∑ k : Fin Θ, Complex.normSq ((code.dec.kraus b * Fn.iota s) k u) =
            (((Fn.iota s)ᴴ * ((code.dec.kraus b)ᴴ * code.dec.kraus b) * Fn.iota s) u u).re := by
        intro b
        let Q := code.dec.kraus b * Fn.iota s
        have hQ : (Fn.iota s)ᴴ * ((code.dec.kraus b)ᴴ * code.dec.kraus b) * Fn.iota s =
            Qᴴ * Q := by
          dsimp only [Q]; rw [Matrix.conjTranspose_mul]; simp only [Matrix.mul_assoc]
        rw [hQ, Matrix.mul_apply, Complex.re_sum]
        refine Finset.sum_congr rfl fun k _ => ?_
        rw [Matrix.conjTranspose_apply, mul_comm, Complex.star_def, Complex.mul_conj,
          Complex.ofReal_re]
      have hmat_sum : ∑ b : code.dec.ι,
          (Fn.iota s)ᴴ * ((code.dec.kraus b)ᴴ * code.dec.kraus b) * Fn.iota s = 1 := by
        rw [← Matrix.sum_mul, ← Matrix.mul_sum, code.dec.trace_preserving, Matrix.mul_one,
          Fn.iota_isometry s]
      simp_rw [hnorm, ← Complex.re_sum, ← Matrix.sum_apply]
      rw [hmat_sum, Matrix.one_apply_eq, Complex.one_re]
    have hcollapse : ∀ sa : (N.tensorPow n).ι × code.enc.ι,
        ∑ b : code.dec.ι, ∑ u : Mn,
          (∑ j : Fin Θ, Complex.normSq ((Fn.pi sa.1 * code.enc.kraus sa.2) u j)) *
          (∑ k : Fin Θ, Complex.normSq ((code.dec.kraus b * Fn.iota sa.1) k u)) =
        ∑ u : Mn, ∑ j : Fin Θ, Complex.normSq ((Fn.pi sa.1 * code.enc.kraus sa.2) u j) := by
      intro sa
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [← Finset.mul_sum, hdec_one sa.1 u, mul_one]
    simp_rw [hcollapse]
    rw [Fintype.sum_prod_type]
    have henc : ∀ (s : (N.tensorPow n).ι) (a : code.enc.ι),
        ∑ u : Mn, ∑ j : Fin Θ, Complex.normSq ((Fn.pi s * code.enc.kraus a) u j) =
          ∑ j : Fin Θ, (((code.enc.kraus a)ᴴ * ((Fn.pi s)ᴴ * Fn.pi s) * code.enc.kraus a) j j).re := by
      intro s a
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      let P := Fn.pi s * code.enc.kraus a
      have hP : (code.enc.kraus a)ᴴ * ((Fn.pi s)ᴴ * Fn.pi s) * code.enc.kraus a = Pᴴ * P := by
        dsimp only [P]; rw [Matrix.conjTranspose_mul]; simp only [Matrix.mul_assoc]
      rw [hP, Matrix.mul_apply, Complex.re_sum]
      refine Finset.sum_congr rfl fun u _ => ?_
      rw [Matrix.conjTranspose_apply, mul_comm, Complex.star_def, Complex.mul_conj,
        Complex.ofReal_re]
    simp_rw [henc]
    rw [Finset.sum_comm]
    have hsum_s : ∀ a : code.enc.ι,
        ∑ s : (N.tensorPow n).ι, ∑ j : Fin Θ,
          (((code.enc.kraus a)ᴴ * ((Fn.pi s)ᴴ * Fn.pi s) * code.enc.kraus a) j j).re =
        ∑ j : Fin Θ, (((code.enc.kraus a)ᴴ * code.enc.kraus a) j j).re := by
      intro a
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      have hmat_pi : ∑ c : (N.tensorPow n).ι,
          (code.enc.kraus a)ᴴ * ((Fn.pi c)ᴴ * Fn.pi c) * code.enc.kraus a =
          (code.enc.kraus a)ᴴ * code.enc.kraus a := by
        rw [← Matrix.sum_mul, ← Matrix.mul_sum, Fn.sum_pi_conjTranspose_mul, Matrix.mul_one]
      rw [← Complex.re_sum, ← Matrix.sum_apply, hmat_pi]
    simp_rw [hsum_s]
    rw [Finset.sum_comm]
    have hsum_j : ∀ j : Fin Θ,
        ∑ a : code.enc.ι, (((code.enc.kraus a)ᴴ * code.enc.kraus a) j j).re = 1 := by
      intro j
      rw [← Complex.re_sum, ← Matrix.sum_apply, code.enc.trace_preserving,
        Matrix.one_apply_eq, Complex.one_re]
    simp_rw [hsum_j, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul, mul_one]
  rw [← hcardMn]
  calc ((Θ : ℝ) ^ 2)⁻¹ * ∑ l : Ψ.ι, Complex.normSq ((Ψ.kraus l).trace)
      ≤ ((Θ : ℝ) ^ 2)⁻¹ * ((Fintype.card Mn : ℝ) * (Θ : ℝ)) :=
        mul_le_mul_of_nonneg_left hsum_bound (by positivity)
    _ = (Fintype.card Mn : ℝ) / (Θ : ℝ) := by field_simp [hΘ_pos.ne']

/-- **Zero-Error Multi-Shot Transmission from a 1-Shot CPTP Retract**:
If `D₁ ∘ N ∘ E₁ = id_M` (`[Nonempty M]`, `d = Fintype.card M`), then an `(n, d^n, ε)` quantum
transmission code exists for every `n : ℕ` and every `ε ≥ 0`. -/
theorem exists_code_of_retract {M : Type} [Fintype M] [DecidableEq M] [Nonempty M]
    (N : CPTPMap A B) (E₁ : CPTPMap M A) (D₁ : CPTPMap B M)
    (hret : ∀ X, (D₁.comp (N.comp E₁)).apply X = X)
    (n : ℕ) {ε : ℝ} (hε : 0 ≤ ε) :
    Nonempty (QuantumTransmissionCode N n (Fintype.card M ^ n) ε) := by
  have hd_pos : 0 < Fintype.card M ^ n := pow_pos Fintype.card_pos n
  let e : Fin (Fintype.card M ^ n) ≃ (Fin n → M) :=
    (Fintype.equivFinOfCardEq (by simp)).symm
  let enc : CPTPMap (Fin (Fintype.card M ^ n)) (Fin n → A) :=
    (E₁.tensorPow n).comp (CPTPMap.ofEquiv e)
  let dec : CPTPMap (Fin n → B) (Fin (Fintype.card M ^ n)) :=
    (CPTPMap.ofEquiv e.symm).comp (D₁.tensorPow n)
  have hid : ∀ Z : Matrix (Fin (Fintype.card M ^ n)) (Fin (Fintype.card M ^ n)) ℂ,
      (dec.comp ((N.tensorPow n).comp enc)).apply Z = (CPTPMap.id _).apply Z := by
    intro Z
    dsimp only [dec, enc]
    simp only [CPTPMap.comp_apply, CPTPMap.id_apply]
    rw [← CPTPMap.tensorPow_comp_apply N E₁ n, ← CPTPMap.tensorPow_comp_apply D₁ (N.comp E₁) n]
    have hpow := CPTPMap.tensorPow_apply_congr (D₁.comp (N.comp E₁)) (CPTPMap.id M)
      (fun X => by rw [hret, CPTPMap.id_apply]) n ((CPTPMap.ofEquiv e).apply Z)
    rw [hpow, CPTPMap.tensorPow_id_apply, CPTPMap.ofEquiv_apply, CPTPMap.ofEquiv_apply]
    ext i j; simp
  refine ⟨⟨hd_pos, enc, dec, fun Φ hΦ => ?_⟩⟩
  have htensor : (((CPTPMap.id (Fin (Fintype.card M ^ n))).tensor
      (dec.comp ((N.tensorPow n).comp enc))).mapState (DensityState.pure Φ hΦ)).mat =
      (DensityState.pure Φ hΦ).mat := by
    change ((CPTPMap.id _).tensor (dec.comp ((N.tensorPow n).comp enc))).apply
        (DensityState.pure Φ hΦ).mat = _
    rw [CPTPMap.tensor_apply_congr _ (CPTPMap.id _) _ (CPTPMap.id _) (fun _ => rfl) hid,
      CPTPMap.tensor_id_id_apply]
  rw [htensor]
  have hfid : pureFidelity Φ (DensityState.pure Φ hΦ).mat = 1 := by
    unfold pureFidelity DensityState.pure
    dsimp only
    have h1 : star Φ ⬝ᵥ (Matrix.vecMulVec Φ (star Φ) *ᵥ Φ) =
        (star Φ ⬝ᵥ Φ) * (star Φ ⬝ᵥ Φ) := by
      simp only [dotProduct, Matrix.mulVec, Matrix.vecMulVec_apply, Finset.sum_mul, Finset.mul_sum]
      refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
      ring
    have hnorm : star Φ ⬝ᵥ Φ = 1 := by
      simp only [dotProduct, Pi.star_apply]
      have hc : ∀ p, star (Φ p) * Φ p = (Complex.normSq (Φ p) : ℂ) := by
        intro p; rw [mul_comm, Complex.star_def, Complex.mul_conj]
      simp_rw [hc]
      exact_mod_cast hΦ
    rw [h1, hnorm, mul_one, Complex.one_re]
  rw [hfid, sub_self, Real.sqrt_zero]
  exact hε

/-- **Master Exact Quantum-Capacity Theorem (`Q(N) = Q̂(N) = log₂ |M|`)**:
Whenever `N : A → B` admits both a 1-shot CPTP retract onto `M` (`[Nonempty M]`) and an
`IsometricSectorFactorization` through `M`, both its weak converse quantum capacity `Q(N)`
and its strong converse quantum capacity `Q̂(N)` equal `log₂ |M|` exactly. -/
theorem capacities_eq_logb_of_retract_and_sector {M : Type}
    [Fintype M] [DecidableEq M] [Nonempty M]
    (N : CPTPMap A B) (E₁ : CPTPMap M A) (D₁ : CPTPMap B M)
    (hret : ∀ X, (D₁.comp (N.comp E₁)).apply X = X)
    (F : IsometricSectorFactorization N M) :
    weakQuantumCapacity N = Real.logb 2 (Fintype.card M : ℝ) ∧
    strongConverseQuantumCapacity N = Real.logb 2 (Fintype.card M : ℝ) := by
  let d : ℕ := Fintype.card M
  have hd_pos_nat : 0 < d := Fintype.card_pos
  have hd_ge1 : (1 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd_pos_nat
  have hd_pos : (0 : ℝ) < (d : ℝ) := by positivity
  constructor
  · -- Part 1: weakQuantumCapacity N = log₂ d
    have hlim_eps : ∀ ε ∈ Set.Ioo (0 : ℝ) 1,
        Filter.liminf (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ))
          Filter.atTop = Real.logb 2 (d : ℝ) := by
      rintro ε ⟨hε0, hε1⟩
      have h1sub_pos : 0 < 1 - ε ^ 2 := by nlinarith
      let c₂ : ℝ := -Real.logb 2 (1 - ε ^ 2)
      have htend : Tendsto
          (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ))
          atTop (𝓝 (Real.logb 2 (d : ℝ))) := by
        refine tendsto_of_one_over_n_sandwich (c₁ := 0) (c₂ := c₂) fun n hn => ?_
        have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
        have hcode_dn : d ^ n ∈ {Θ : ℕ | Nonempty (QuantumTransmissionCode N n Θ ε)} :=
          exists_code_of_retract N E₁ D₁ hret n hε0.le
        have hbdd : BddAbove {Θ : ℕ | Nonempty (QuantumTransmissionCode N n Θ ε)} := by
          refine ⟨⌊((d : ℝ) ^ n) / (1 - ε ^ 2)⌋₊, ?_⟩
          rintro Θ ⟨code⟩
          have hΘ_pos : (0 : ℝ) < (Θ : ℝ) := Nat.cast_pos.mpr code.hΘ
          have hb := (code_bound_of_isometric_sector F code).2
          have hΘ_le : (Θ : ℝ) ≤ ((d : ℝ) ^ n) / (1 - ε ^ 2) := by
            rw [le_div_iff₀ h1sub_pos]
            have hmul := (le_div_iff₀ hΘ_pos).mp hb
            linarith
          exact Nat.le_floor hΘ_le
        have hmax_ge : d ^ n ≤ maxCodeDim N n ε := le_csSup hbdd hcode_dn
        have hmax_le : (maxCodeDim N n ε : ℝ) ≤ ((d : ℝ) ^ n) / (1 - ε ^ 2) := by
          exact (Nat.cast_le.mpr (csSup_le ⟨d ^ n, hcode_dn⟩ fun Θ hΘ => by
            rcases hΘ with ⟨code⟩
            have hΘ_pos : (0 : ℝ) < (Θ : ℝ) := Nat.cast_pos.mpr code.hΘ
            have hb := (code_bound_of_isometric_sector F code).2
            have hΘ_le : (Θ : ℝ) ≤ ((d : ℝ) ^ n) / (1 - ε ^ 2) := by
              rw [le_div_iff₀ h1sub_pos]
              have hmul := (le_div_iff₀ hΘ_pos).mp hb
              linarith
            exact Nat.le_floor hΘ_le)).trans (Nat.floor_le (by positivity))
        have hmax_pos : (0 : ℝ) < (maxCodeDim N n ε : ℝ) := by
          have h1 : 0 < d ^ n := pow_pos hd_pos_nat n
          exact Nat.cast_pos.mpr (lt_of_lt_of_le h1 hmax_ge)
        constructor
        · simp only [zero_div, sub_zero]
          have hlog : Real.logb 2 ((d : ℝ) ^ n) ≤ Real.logb 2 (maxCodeDim N n ε : ℝ) := by
            refine Real.logb_le_logb_of_le (by norm_num) (pow_pos hd_pos n) ?_
            exact_mod_cast hmax_ge
          rw [Real.logb_pow] at hlog
          calc Real.logb 2 (d : ℝ)
              = (1 / (n : ℝ)) * ((n : ℝ) * Real.logb 2 (d : ℝ)) := by field_simp [hn_pos.ne']
            _ ≤ (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ) :=
              mul_le_mul_of_nonneg_left hlog (by positivity)
        · have hlog : Real.logb 2 (maxCodeDim N n ε : ℝ) ≤
              Real.logb 2 (((d : ℝ) ^ n) / (1 - ε ^ 2)) :=
            Real.logb_le_logb_of_le (by norm_num) hmax_pos hmax_le
          rw [Real.logb_div (pow_pos hd_pos n).ne' h1sub_pos.ne', Real.logb_pow] at hlog
          calc (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ)
              ≤ (1 / (n : ℝ)) * ((n : ℝ) * Real.logb 2 (d : ℝ) - Real.logb 2 (1 - ε ^ 2)) :=
                mul_le_mul_of_nonneg_left hlog (by positivity)
            _ = Real.logb 2 (d : ℝ) + c₂ / (n : ℝ) := by
                dsimp only [c₂]; field_simp [hn_pos.ne']; ring
      exact htend.liminf_eq
    unfold weakQuantumCapacity
    have h12 : (1 / 2 : ℝ) ∈ Set.Ioo (0 : ℝ) 1 := by constructor <;> norm_num
    have hmem : Real.logb 2 (d : ℝ) ∈
        (fun ε : ℝ => Filter.liminf
          (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ)) Filter.atTop) ''
        Set.Ioo 0 1 := ⟨1 / 2, h12, hlim_eps (1 / 2) h12⟩
    have hall : ∀ y ∈ (fun ε : ℝ => Filter.liminf
          (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (maxCodeDim N n ε : ℝ)) Filter.atTop) ''
        Set.Ioo 0 1, y = Real.logb 2 (d : ℝ) := by
      rintro _ ⟨ε, hε, rfl⟩; exact hlim_eps ε hε
    apply le_antisymm
    · exact csInf_le ⟨Real.logb 2 (d : ℝ), fun y hy => le_of_eq (hall y hy).symm⟩ hmem
    · exact le_csInf ⟨_, hmem⟩ fun y hy => le_of_eq (hall y hy).symm
  · -- Part 2: strongConverseQuantumCapacity N = log₂ d
    have hsc_d : IsStrongConverseRate N (Real.logb 2 (d : ℝ)) := by
      refine ⟨Real.logb_nonneg (by norm_num) hd_ge1, ?_⟩
      intro Θ ε hε_le1 hcodes hlim
      obtain ⟨r, hr_gt, hr_lt⟩ := exists_between hlim
      let δ : ℝ := r - Real.logb 2 (d : ℝ)
      have hδ_pos : 0 < δ := sub_pos.mpr hr_gt
      have hbdd_ge : Filter.IsBoundedUnder (· ≥ ·) Filter.atTop
          (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) * Real.logb 2 (Θ n : ℝ)) := by
        refine ⟨0, ?_⟩
        rw [Filter.eventually_map]
        refine Eventually.of_forall fun n => ?_
        obtain ⟨c⟩ := hcodes n
        have hΘ1 : (1 : ℝ) ≤ (Θ n : ℝ) := by exact_mod_cast c.hΘ
        exact mul_nonneg (by positivity) (Real.logb_nonneg (by norm_num) hΘ1)
      have hev := Filter.eventually_lt_of_lt_liminf hr_lt hbdd_ge
      have hq_pos : 0 < (2 : ℝ) ^ (-δ) := Real.rpow_pos_of_pos (by norm_num) _
      have hq_lt1 : (2 : ℝ) ^ (-δ) < 1 := by
        rw [← Real.rpow_zero 2]
        exact Real.rpow_lt_rpow_of_exponent_lt (by norm_num) (by linarith)
      have hlow_tend : Tendsto (fun n : ℕ => 1 - ((2 : ℝ) ^ (-δ)) ^ (n + 1)) atTop (𝓝 1) := by
        have hp : Tendsto (fun n : ℕ => ((2 : ℝ) ^ (-δ)) ^ (n + 1)) atTop (𝓝 0) :=
          (tendsto_add_atTop_iff_nat 1).mpr
            (tendsto_pow_atTop_nhds_zero_of_lt_one hq_pos.le hq_lt1)
        simpa using tendsto_const_nhds.sub hp
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow_tend tendsto_const_nhds ?_
        (Eventually.of_forall hε_le1)
      filter_upwards [hev] with n hn
      obtain ⟨c⟩ := hcodes n
      obtain ⟨hε0, hcb⟩ := code_bound_of_isometric_sector F c
      have hΘ_pos : (0 : ℝ) < (Θ n : ℝ) := Nat.cast_pos.mpr c.hΘ
      have hn1_pos : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) := by positivity
      have hlog_gt : ((n + 1 : ℕ) : ℝ) * r < Real.logb 2 (Θ n : ℝ) := by
        have hm := mul_lt_mul_of_pos_left hn hn1_pos
        field_simp [hn1_pos.ne'] at hm
        linarith
      have hrpow_lt : (2 : ℝ) ^ (((n + 1 : ℕ) : ℝ) * r) < (Θ n : ℝ) :=
        (Real.lt_logb_iff_rpow_lt (by norm_num) hΘ_pos).mp hlog_gt
      have hrpow_split : (2 : ℝ) ^ (((n + 1 : ℕ) : ℝ) * r) =
          ((d : ℝ) ^ (n + 1)) * ((2 : ℝ) ^ δ) ^ (n + 1) := by
        have hr_eq : r = Real.logb 2 (d : ℝ) + δ := by dsimp [δ]; ring
        rw [hr_eq, mul_add, Real.rpow_add (by norm_num)]
        congr 1
        · rw [mul_comm, Real.rpow_mul (by norm_num),
            Real.rpow_logb (by norm_num) (by norm_num) hd_pos, Real.rpow_natCast]
        · rw [mul_comm, Real.rpow_mul (by norm_num), Real.rpow_natCast]
      have hratio : ((d : ℝ) ^ (n + 1)) / (Θ n : ℝ) ≤ ((2 : ℝ) ^ (-δ)) ^ (n + 1) := by
        rw [div_le_iff₀ hΘ_pos]
        have hmul_one : ((2 : ℝ) ^ δ) ^ (n + 1) * ((2 : ℝ) ^ (-δ)) ^ (n + 1) = 1 := by
          rw [← mul_pow, ← Real.rpow_add (by norm_num), add_neg_cancel, Real.rpow_zero, one_pow]
        have h1 : (d : ℝ) ^ (n + 1) < (Θ n : ℝ) * ((2 : ℝ) ^ (-δ)) ^ (n + 1) := by
          have hm := mul_lt_mul_of_pos_right (hrpow_split ▸ hrpow_lt) (pow_pos hq_pos (n + 1))
          calc (d : ℝ) ^ (n + 1)
              = ((d : ℝ) ^ (n + 1)) * (((2 : ℝ) ^ δ) ^ (n + 1) * ((2 : ℝ) ^ (-δ)) ^ (n + 1)) := by
                rw [hmul_one, mul_one]
            _ = (((d : ℝ) ^ (n + 1)) * ((2 : ℝ) ^ δ) ^ (n + 1)) * ((2 : ℝ) ^ (-δ)) ^ (n + 1) := by
                ring
            _ < (Θ n : ℝ) * ((2 : ℝ) ^ (-δ)) ^ (n + 1) := hm
        linarith
      have hsq_ge : 1 - ((2 : ℝ) ^ (-δ)) ^ (n + 1) ≤ (ε n) ^ 2 := by
        have h := hcb.trans hratio
        linarith
      have hε_le1_n := hε_le1 n
      have hsq_le_self : (ε n) ^ 2 ≤ ε n := by nlinarith
      linarith
    have hsc_lb : ∀ R ∈ {R : ℝ | IsStrongConverseRate N R}, Real.logb 2 (d : ℝ) ≤ R := by
      intro R ⟨_, hsc⟩
      by_contra hlt
      push Not at hlt
      let Θseq : ℕ → ℕ := fun n => d ^ (n + 1)
      let εseq : ℕ → ℝ := fun _ => 0
      have hcodes0 : ∀ n, Nonempty (QuantumTransmissionCode N (n + 1) (Θseq n) (εseq n)) :=
        fun n => exists_code_of_retract N E₁ D₁ hret (n + 1) le_rfl
      have hconst : (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) * Real.logb 2 (Θseq n : ℝ)) =
          fun _ => Real.logb 2 (d : ℝ) := by
        ext n
        have hn1_ne : ((n + 1 : ℕ) : ℝ) ≠ 0 := by positivity
        dsimp only [Θseq]
        push_cast
        rw [Real.logb_pow]
        field_simp [hn1_ne]; push_cast; ring
      have hlim_eq : Filter.liminf
          (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) * Real.logb 2 (Θseq n : ℝ)) Filter.atTop =
          Real.logb 2 (d : ℝ) := by
        rw [hconst, Filter.liminf_const]
      have htend1 := hsc Θseq εseq (fun _ => by norm_num) hcodes0 (hlim_eq ▸ hlt)
      have h01 : (0 : ℝ) = 1 := tendsto_nhds_unique tendsto_const_nhds htend1
      norm_num at h01
    unfold strongConverseQuantumCapacity
    exact le_antisymm (csInf_le ⟨Real.logb 2 (d : ℝ), hsc_lb⟩ hsc_d)
      (le_csInf ⟨Real.logb 2 (d : ℝ), hsc_d⟩ hsc_lb)

end QuantumCapacityEvaluation

/-! ## Section 6: Partial-Trace & Bistochastic Depolarizing Channels (Refutation of Conjecture 33) -/

section PartialTraceSeparation

variable {B E : Type} [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E]

/-- Matrix partial trace `Tr_E(X)_{b₁, b₂} = ∑_{e : E} X_{(b₁, e), (b₂, e)}`. -/
def partialTraceMat (X : Matrix (B × E) (B × E) ℂ) : Matrix B B ℂ :=
  Matrix.of fun b₁ b₂ => ∑ e : E, X (b₁, e) (b₂, e)

/-- Slice projection `|b⟩⟨b, e| : B × E → B` for `e ∈ E`. -/
def sliceProj (e : E) : Matrix B (B × E) ℂ :=
  Matrix.of fun b p => if p = (b, e) then 1 else 0

lemma sliceProj_mul_conjTranspose (e : E) :
    sliceProj (B := B) e * (sliceProj (B := B) e)ᴴ = 1 := by
  ext b₁ b₂
  rw [Matrix.mul_apply]
  simp only [sliceProj, Matrix.conjTranspose_apply, Matrix.of_apply, Matrix.one_apply]
  rw [Finset.sum_eq_single (b₁, e)]
  · by_cases hb : b₁ = b₂
    · subst hb; simp
    · have hne : (b₁, e) ≠ (b₂, e) := fun h => hb (Prod.mk.inj h).1
      simp [hb, hne]
  · intro p _ hp; simp [hp]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- Partial-trace quantum channel `N_{B,E} = Tr_E : (B × E) → B`. -/
def partialTraceChannel (B E : Type) [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E] :
    CPTPMap (B × E) B where
  ι := E
  kraus := sliceProj
  trace_preserving := by
    ext ⟨b₁, e₁⟩ ⟨b₂, e₂⟩
    rw [Matrix.sum_apply]
    simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, sliceProj, Matrix.of_apply,
      Matrix.one_apply, Prod.mk.injEq]
    have hterm : ∀ e : E,
        ∑ b : B, star (if b₁ = b ∧ e₁ = e then (1 : ℂ) else 0) *
          (if b₂ = b ∧ e₂ = e then 1 else 0) =
        if e = e₁ then (if b₁ = b₂ ∧ e₁ = e₂ then 1 else 0) else 0 := by
      intro e
      by_cases he : e = e₁
      · subst he
        rw [Finset.sum_eq_single b₁]
        · by_cases hb : b₁ = b₂
          · subst hb; by_cases he2 : e = e₂ <;> simp [he2, Ne.symm]
          · simp [hb, Ne.symm hb]
        · intro b _ hb; simp [Ne.symm hb]
        · intro h; exact absurd (Finset.mem_univ b₁) h
      · refine (Finset.sum_eq_zero fun b _ => ?_).trans (by simp [he])
        simp [Ne.symm he]
    simp_rw [hterm, Finset.sum_ite_eq', Finset.mem_univ, reduceIte]

lemma partialTraceChannel_apply (X : Matrix (B × E) (B × E) ℂ) :
    (partialTraceChannel B E).apply X = partialTraceMat X := by
  ext b₁ b₂
  simp only [partialTraceChannel, CPTPMap.apply, Matrix.sum_apply, partialTraceMat, Matrix.of_apply]
  refine Finset.sum_congr rfl fun e _ => ?_
  rw [Matrix.mul_apply, Finset.sum_eq_single (b₂, e)]
  · rw [Matrix.mul_apply, Finset.sum_eq_single (b₁, e)]
    · simp [sliceProj, Matrix.conjTranspose_apply]
    · intro p _ hp; simp [sliceProj, hp]
    · intro h; exact absurd (Finset.mem_univ _) h
  · intro p _ hp; simp [sliceProj, Matrix.conjTranspose_apply, hp]
  · intro h; exact absurd (Finset.mem_univ _) h

/-- **Partial-Trace Rank Multiplication Inequality**:
For every matrix `X` on `B × E`, `rank (Tr_E X) ≤ |E| * rank X`. -/
theorem rank_partialTraceMat_le (X : Matrix (B × E) (B × E) ℂ) :
    (partialTraceMat X).rank ≤ Fintype.card E * X.rank := by
  rw [← partialTraceChannel_apply]
  unfold CPTPMap.apply partialTraceChannel
  dsimp only
  calc (∑ e : E, sliceProj e * X * (sliceProj e)ᴴ).rank
      ≤ ∑ e : E, (sliceProj e * X * (sliceProj e)ᴴ).rank := rank_finset_sum_le _ _
    _ ≤ ∑ _e : E, X.rank := by
        refine Finset.sum_le_sum fun e _ => ?_
        exact (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
    _ = Fintype.card E * X.rank := by
        rw [Finset.sum_const, Finset.card_univ, smul_eq_mul]

/-- **Exact `W * Wᴴ` Block-Purification Preimage Theorem (`ε = 0`)**:
For any nonempty finite `B` (`D = |B|`) and `E` (`K = |E|`), and every density state `ρ` on `B`,
there exists a density state `σ_hat` on `B × E` with exact partial trace
`(partialTraceChannel B E).mapState σ_hat = ρ` and `σ_hat.rank ≤ (D + K - 1) / K`. -/
theorem exists_low_rank_preimage_partialTrace [Nonempty B] [Nonempty E]
    (ρ : DensityState B) :
    ∃ σ_hat : DensityState (B × E),
      (partialTraceChannel B E).mapState σ_hat = ρ ∧
      σ_hat.rank ≤ (Fintype.card B + Fintype.card E - 1) / Fintype.card E := by
  let D := Fintype.card B
  let K := Fintype.card E
  have hD : 0 < D := Fintype.card_pos
  have hK : 0 < K := Fintype.card_pos
  let M : ℕ := (D + K - 1) / K
  have hD_le_MK : D ≤ M * K := by
    have hdiv := Nat.div_add_mod (D + K - 1) K
    have hmod := Nat.mod_lt (D + K - 1) hK
    dsimp only [M]
    have hmul : K * ((D + K - 1) / K) = ((D + K - 1) / K) * K := Nat.mul_comm _ _
    omega
  let eB : B ≃ Fin D := Fintype.equivFin B
  let eE : E ≃ Fin K := Fintype.equivFin E
  let qIdx : B → Fin M := fun i =>
    ⟨(eB i).val / K, (Nat.div_lt_iff_lt_mul hK).mpr (lt_of_lt_of_le (eB i).isLt hD_le_MK)⟩
  let rIdx : B → E := fun i => eE.symm ⟨(eB i).val % K, Nat.mod_lt _ hK⟩
  have hqr_inj : ∀ i₁ i₂ : B, qIdx i₁ = qIdx i₂ → rIdx i₁ = rIdx i₂ → i₁ = i₂ := by
    intro i₁ i₂ hq hr
    have hqv : (eB i₁).val / K = (eB i₂).val / K := congrArg Fin.val hq
    have hrv : (eB i₁).val % K = (eB i₂).val % K := by
      have h1 := congrArg eE hr
      simp only [rIdx, Equiv.apply_symm_apply] at h1
      exact congrArg Fin.val h1
    have hval : (eB i₁).val = (eB i₂).val := by
      have hd1 := Nat.div_add_mod (eB i₁).val K
      have hd2 := Nat.div_add_mod (eB i₂).val K
      rw [← hd1, ← hd2, hqv, hrv]
    exact eB.injective (Fin.ext hval)
  let hρ := ρ.isHermitian
  let U : Matrix B B ℂ := (hρ.eigenvectorUnitary : Matrix B B ℂ)
  let mu : B → ℝ := hρ.eigenvalues
  have hspec : ρ.mat = U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ := by
    simpa [U, mu, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hρ.spectral_theorem
  let W : Matrix (B × E) (Fin M) ℂ := Matrix.of fun p m =>
    ∑ i : B, if qIdx i = m ∧ rIdx i = p.2 then U p.1 i * (Real.sqrt (mu i) : ℂ) else 0
  have hpt : partialTraceMat (W * Wᴴ) = ρ.mat := by
    ext b₁ b₂
    simp only [partialTraceMat, Matrix.of_apply, Matrix.mul_apply, Matrix.conjTranspose_apply, W]
    have hcell : ∀ (e : E) (m : Fin M),
        (∑ i₁ : B, if qIdx i₁ = m ∧ rIdx i₁ = e then U b₁ i₁ * ↑(Real.sqrt (mu i₁)) else 0) *
          star (∑ i₂ : B, if qIdx i₂ = m ∧ rIdx i₂ = e then U b₂ i₂ * ↑(Real.sqrt (mu i₂)) else 0) =
        ∑ i₁ : B, if qIdx i₁ = m ∧ rIdx i₁ = e then
          U b₁ i₁ * (mu i₁ : ℂ) * star (U b₂ i₁) else 0 := by
      intro e m
      rw [star_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun i₁ _ => ?_
      by_cases h1 : qIdx i₁ = m ∧ rIdx i₁ = e
      · rw [ite_eq_left h1, Finset.mul_sum, Finset.sum_eq_single i₁]
        · simp only [ite_eq_left h1, star_mul]
          have hsq : (↑(Real.sqrt (mu i₁)) : ℂ) * star (↑(Real.sqrt (mu i₁)) : ℂ) = (mu i₁ : ℂ) := by
            rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul,
              Real.mul_self_sqrt (ρ.posSemidef.eigenvalues_nonneg i₁)]
          calc _ = U b₁ i₁ * ((↑(Real.sqrt (mu i₁)) : ℂ) * star (↑(Real.sqrt (mu i₁)) : ℂ)) * star (U b₂ i₁) := by ring
            _ = U b₁ i₁ * (mu i₁ : ℂ) * star (U b₂ i₁) := by rw [hsq]
        · intro i₂ _ hi₂
          have hnot : ¬ (qIdx i₂ = m ∧ rIdx i₂ = e) := fun h2 =>
            hi₂ (hqr_inj i₂ i₁ (h2.1.trans h1.1.symm) (h2.2.trans h1.2.symm))
          simp [hnot]
        · intro h; exact absurd (Finset.mem_univ i₁) h
      · simp [h1]
    simp_rw [hcell]
    have hswap :
        ∑ e : E, ∑ m : Fin M, ∑ i : B,
          (if qIdx i = m ∧ rIdx i = e then U b₁ i * (mu i : ℂ) * star (U b₂ i) else 0) =
        ∑ i : B, U b₁ i * (mu i : ℂ) * star (U b₂ i) := by
      rw [Finset.sum_comm]
      conv_lhs =>
        arg 2; ext m; rw [Finset.sum_comm]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_eq_single (qIdx i)]
      · rw [Finset.sum_eq_single (rIdx i)]
        · simp
        · intro e _ he; simp [Ne.symm he]
        · intro h; exact absurd (Finset.mem_univ _) h
      · intro m _ hm
        refine Finset.sum_eq_zero fun e _ => ?_
        simp [Ne.symm hm]
      · intro h; exact absurd (Finset.mem_univ _) h
    rw [hswap]
    conv_rhs => rw [hspec]
    rw [Matrix.mul_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Matrix.mul_diagonal]
    simp
  let σ_hat : DensityState (B × E) :=
    { mat := W * Wᴴ
      posSemidef := Matrix.posSemidef_self_mul_conjTranspose W
      trace_eq_one := by
        calc (W * Wᴴ).trace = ((partialTraceChannel B E).apply (W * Wᴴ)).trace :=
              ((partialTraceChannel B E).trace_apply _).symm
          _ = (partialTraceMat (W * Wᴴ)).trace := by rw [partialTraceChannel_apply]
          _ = ρ.mat.trace := by rw [hpt]
          _ = 1 := ρ.trace_eq_one }
  refine ⟨σ_hat, ?_, ?_⟩
  · apply DensityState.ext; change (partialTraceChannel B E).apply (W * Wᴴ) = ρ.mat
    rw [partialTraceChannel_apply, hpt]
  · change (W * Wᴴ).rank ≤ M
    calc (W * Wᴴ).rank ≤ W.rank := Matrix.rank_mul_le_left W Wᴴ
      _ ≤ Fintype.card (Fin M) := Matrix.rank_le_card_width W
      _ = M := Fintype.card_fin M

/-- Ancilla-preparation channel `J_E(ρ) = ρ ⊗ |e₀⟩⟨e₀| : B → B × E`. -/
def ancillaEmbed (B : Type) [Fintype B] [DecidableEq B] {E : Type}
    [Fintype E] [DecidableEq E] (e₀ : E) : CPTPMap B (B × E) where
  ι := Unit
  kraus := fun _ => (sliceProj e₀)ᴴ
  trace_preserving := by
    rw [Finset.univ_unique, Finset.sum_singleton, Matrix.conjTranspose_conjTranspose, sliceProj_mul_conjTranspose]

lemma partialTrace_comp_ancillaEmbed (e₀ : E) (X : Matrix B B ℂ) :
    ((partialTraceChannel B E).comp (ancillaEmbed B e₀)).apply X = X := by
  rw [CPTPMap.comp_apply, partialTraceChannel_apply]
  ext b₁ b₂
  unfold partialTraceMat ancillaEmbed CPTPMap.apply
  dsimp only
  rw [Finset.univ_unique (α := Unit), Finset.sum_singleton]
  simp only [Matrix.of_apply, Matrix.conjTranspose_conjTranspose]
  rw [Finset.sum_eq_single e₀]
  · rw [Matrix.mul_apply, Finset.sum_eq_single b₂]
    · rw [Matrix.mul_apply, Finset.sum_eq_single b₁]
      · simp [sliceProj]
      · intro b _ hb
        have hne : (b₁, e₀) ≠ (b, e₀) := fun h => hb (Prod.mk.inj h).1.symm
        simp [sliceProj, hne]
      · intro h; exact absurd (Finset.mem_univ b₁) h
    · intro b _ hb
      have hne : (b₂, e₀) ≠ (b, e₀) := fun h => hb (Prod.mk.inj h).1.symm
      simp [sliceProj, hne]
    · intro h; exact absurd (Finset.mem_univ b₂) h
  · intro e _ he
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_zero fun b _ => ?_
    have hne : (b₂, e) ≠ (b, e₀) := fun h => he (Prod.mk.inj h).2
    simp [sliceProj, hne]
  · intro h; exact absurd (Finset.mem_univ e₀) h

/-- Isometric sector factorization of `partialTraceChannel B E` through `B`. -/
def partialTraceSector (B E : Type) [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E] :
    IsometricSectorFactorization (partialTraceChannel B E) B where
  pi := sliceProj
  iota := fun _ => 1
  kraus_eq := fun _ => (Matrix.one_mul _).symm
  iota_isometry := fun _ => by simp

/-- **Exact Quantum Capacities of the Partial-Trace Channel**:
`Q(Tr_E) = Q̂(Tr_E) = log₂ |B|`. -/
theorem capacities_partialTraceChannel [Nonempty B] [Nonempty E] :
    weakQuantumCapacity (partialTraceChannel B E) = Real.logb 2 (Fintype.card B : ℝ) ∧
    strongConverseQuantumCapacity (partialTraceChannel B E) =
      Real.logb 2 (Fintype.card B : ℝ) := by
  let e₀ : E := Classical.arbitrary E
  exact capacities_eq_logb_of_retract_and_sector (partialTraceChannel B E)
    (ancillaEmbed B e₀) (CPTPMap.id B)
    (fun X => by simp [partialTrace_comp_ancillaEmbed e₀ X])
    (partialTraceSector B E)

/-- Exact equivalence `(Fin n → B × E) ≃ (Fin n → B) × (Fin n → E)`. -/
def prodPiEquiv (B E : Type) (n : ℕ) :
    (Fin n → B × E) ≃ (Fin n → B) × (Fin n → E) where
  toFun := fun f => (fun j => (f j).1, fun j => (f j).2)
  invFun := fun p j => (p.1 j, p.2 j)
  left_inv := fun _ => rfl
  right_inv := fun _ => rfl

lemma partialTraceChannel_tensorPow_apply (n : ℕ)
    (X : Matrix (Fin n → B × E) (Fin n → B × E) ℂ) :
    ((partialTraceChannel B E).tensorPow n).apply X =
      partialTraceMat (X.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm) := by
  ext y₁ y₂
  simp only [partialTraceChannel, CPTPMap.tensorPow, CPTPMap.apply, Matrix.sum_apply,
    partialTraceMat, Matrix.of_apply, Matrix.submatrix_apply]
  refine Finset.sum_congr rfl fun e _ => ?_
  let p₁ : Fin n → B × E := (prodPiEquiv B E n).symm (y₁, e)
  let p₂ : Fin n → B × E := (prodPiEquiv B E n).symm (y₂, e)
  rw [Matrix.mul_apply, Finset.sum_eq_single p₂]
  · rw [Matrix.mul_apply, Finset.sum_eq_single p₁]
    · simp only [Matrix.of_apply]
      have h1 : (∏ j : Fin n, sliceProj (B := B) (e j) (y₁ j) (p₁ j)) = 1 :=
        Finset.prod_eq_one fun j _ => by simp [sliceProj, p₁, prodPiEquiv]
      have h2 : (∏ j : Fin n, sliceProj (B := B) (e j) (y₂ j) (p₂ j)) = 1 :=
        Finset.prod_eq_one fun j _ => by simp [sliceProj, p₂, prodPiEquiv]
      simp [Matrix.conjTranspose_apply, h1, h2, p₁, p₂]
    · intro x _ hx
      obtain ⟨j₀, hj₀⟩ : ∃ j, x j ≠ p₁ j := by
        by_contra hall; push Not at hall; exact hx (funext hall)
      have h0 : (∏ j : Fin n, sliceProj (B := B) (e j) (y₁ j) (x j)) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ j₀) (by simp [sliceProj, p₁, prodPiEquiv] at hj₀ ⊢; exact hj₀)
      simp only [Matrix.of_apply]; rw [h0, zero_mul]
    · intro h; exact absurd (Finset.mem_univ p₁) h
  · intro x _ hx
    obtain ⟨j₀, hj₀⟩ : ∃ j, x j ≠ p₂ j := by
      by_contra hall; push Not at hall; exact hx (funext hall)
    have h0 : (∏ j : Fin n, sliceProj (B := B) (e j) (y₂ j) (x j)) = 0 :=
      Finset.prod_eq_zero (Finset.mem_univ j₀) (by simp [sliceProj, p₂, prodPiEquiv] at hj₀ ⊢; exact hj₀)
    simp [Matrix.conjTranspose_apply, h0]
  · intro h; exact absurd (Finset.mem_univ p₂) h

/-- **Exact Asymptotic Resolvability Rate of the Partial-Trace Channel**:
For any nonempty finite `B` (`d = |B|`) and `E` (`k = |E|`),
`R(Tr_E) = max (log₂ |B| - log₂ |E|) 0`. -/
theorem resolvabilityRate_partialTraceChannel [Nonempty B] [Nonempty E] :
    resolvabilityRate (partialTraceChannel B E) =
      max (Real.logb 2 (Fintype.card B : ℝ) - Real.logb 2 (Fintype.card E : ℝ)) 0 := by
  let d : ℕ := Fintype.card B
  let k : ℕ := Fintype.card E
  have hd_pos_nat : 0 < d := Fintype.card_pos
  have hk_pos_nat : 0 < k := Fintype.card_pos
  have hd_pos : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd_pos_nat
  have hk_pos : (0 : ℝ) < (k : ℝ) := Nat.cast_pos.mpr hk_pos_nat
  refine resolvabilityRate_eq_of_Ioo (partialTraceChannel B E) _ ?_
  rintro ε ⟨hε0, hε1⟩
  by_cases hdk : d ≤ k
  · -- Regime 1: `d ≤ k` (`R = 0` at every blocklength `n ≥ 1` with `ε = 0`)
    have hdiff_nonpos : Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ) ≤ 0 := by
      have hle : Real.logb 2 (d : ℝ) ≤ Real.logb 2 (k : ℝ) :=
        Real.logb_le_logb_of_le (by norm_num) hd_pos (by exact_mod_cast hdk)
      linarith
    rw [max_eq_right hdiff_nonpos]
    have hwc_zero : ∀ n : ℕ, 1 ≤ n → worstCaseR0 (partialTraceChannel B E) n ε = 0 := by
      intro n hn
      apply le_antisymm
      · let σ₀ := DensityState.maximallyMixed (Fin n → B × E)
        refine csSup_le ⟨_, ⟨σ₀, rfl⟩⟩ ?_
        rintro _ ⟨σ, rfl⟩
        refine R0_eps_le_of_achievable (partialTraceChannel B E) hn ?_
        let ρ_out : DensityState (Fin n → B) :=
          ((partialTraceChannel B E).tensorPow n).mapState σ
        obtain ⟨ω_hat, hω_pt, hω_rank⟩ :=
          exists_low_rank_preimage_partialTrace (E := Fin n → E) ρ_out
        let σ_hat : DensityState (Fin n → B × E) := ω_hat.reindex (prodPiEquiv B E n).symm
        have hmap_eq : ((partialTraceChannel B E).tensorPow n).mapState σ_hat = ρ_out := by
          apply DensityState.ext
          change ((partialTraceChannel B E).tensorPow n).apply σ_hat.mat = ρ_out.mat
          rw [partialTraceChannel_tensorPow_apply]
          have hsub : σ_hat.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm =
              ω_hat.mat := by
            ext p q; simp [σ_hat, DensityState.reindex]
          rw [hsub, ← partialTraceChannel_apply]
          exact congrArg DensityState.mat hω_pt
        have hdn_le_kn : d ^ n ≤ k ^ n := Nat.pow_le_pow_left hdk n
        have hcardBn : Fintype.card (Fin n → B) = d ^ n := by simp [d]
        have hcardEn : Fintype.card (Fin n → E) = k ^ n := by simp [k]
        have hkn_pos : 0 < k ^ n := pow_pos hk_pos_nat n
        have hdiv1 : (d ^ n + k ^ n - 1) / k ^ n ≤ 1 := by
          have hlt2 : (d ^ n + k ^ n - 1) / k ^ n < 2 :=
            (Nat.div_lt_iff_lt_mul hkn_pos).mpr (by omega)
          omega
        have hrank1 : σ_hat.rank ≤ 1 := by
          rw [DensityState.rank_reindex]
          rw [hcardBn, hcardEn] at hω_rank
          exact hω_rank.trans hdiv1
        refine ⟨σ_hat, ?_, ?_⟩
        · simp only [mul_zero, Real.rpow_zero]
          exact_mod_cast hrank1
        · rw [hmap_eq, traceDist_self]
          exact hε0.le
      · exact worstCaseR0_nonneg (partialTraceChannel B E) hn hε0.le
    have htend0 : Tendsto (fun n : ℕ => worstCaseR0 (partialTraceChannel B E) n ε)
        atTop (𝓝 0) := by
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [eventually_ge_atTop 1] with n hn using (hwc_zero n hn).symm
    exact htend0.limsup_eq
  · -- Regime 2: `k < d` (`R = log₂ d - log₂ k > 0`)
    push Not at hdk
    have hdiff_pos : 0 ≤ Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ) := by
      have hle : Real.logb 2 (k : ℝ) ≤ Real.logb 2 (d : ℝ) :=
        Real.logb_le_logb_of_le (by norm_num) hk_pos (by exact_mod_cast hdk.le)
      linarith
    rw [max_eq_left hdiff_pos]
    let L : ℝ := Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ)
    let c₁ : ℝ := -Real.logb 2 (1 - ε)
    have h1sub_pos : 0 < 1 - ε := by linarith
    have htend : Tendsto (fun n : ℕ => worstCaseR0 (partialTraceChannel B E) n ε)
        atTop (𝓝 L) := by
      refine tendsto_of_one_over_n_sandwich (c₁ := c₁) (c₂ := 1) fun n hn => ?_
      have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
      have hcardBn : Fintype.card (Fin n → B) = d ^ n := by simp [d]
      have hcardEn : Fintype.card (Fin n → E) = k ^ n := by simp [k]
      constructor
      · -- Finite-block converse via maximally mixed output state
        let πB := DensityState.maximallyMixed (Fin n → B)
        let e₀ : Fin n → E := fun _ => Classical.arbitrary E
        let σ_hard : DensityState (Fin n → B × E) :=
          (πB.prod (DensityState.basisState e₀)).reindex (prodPiEquiv B E n).symm
        have hmap_hard : ((partialTraceChannel B E).tensorPow n).mapState σ_hard = πB := by
          ext y₁ y₂
          change ((partialTraceChannel B E).tensorPow n).apply σ_hard.mat y₁ y₂ = πB.mat y₁ y₂
          rw [partialTraceChannel_tensorPow_apply]
          have hsub : σ_hard.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm =
              (πB.prod (DensityState.basisState e₀)).mat := by
            ext p q; simp [σ_hard, DensityState.reindex]
          rw [hsub]
          simp only [partialTraceMat, DensityState.prod, DensityState.basisState,
            DensityState.pure, Matrix.of_apply, Matrix.vecMulVec_apply]
          rw [Finset.sum_eq_single e₀]
          · simp
          · intro e _ he; simp [Pi.single_eq_of_ne he]
          · intro h; exact absurd (Finset.mem_univ e₀) h
        have hR0_lb : L - c₁ / (n : ℝ) ≤ R0_eps (partialTraceChannel B E) n ε σ_hard := by
          refine le_csInf ⟨_, achievable_card_logb _ n hε0.le σ_hard⟩ ?_
          rintro R ⟨σ_hat, hrank_pow, hdist⟩
          rw [hmap_hard] at hdist
          let τ := ((partialTraceChannel B E).tensorPow n).mapState σ_hat
          have hhel := traceDist_maximallyMixed_ge τ
          have htr_sym : traceDist πB.mat τ.mat ≤ traceDist τ.mat πB.mat := by
            have h1 : (πB.mat - τ.mat).IsHermitian := πB.isHermitian.sub τ.isHermitian
            have h1_tr : (πB.mat - τ.mat).trace = 0 := by
              rw [Matrix.trace_sub, πB.trace_eq_one, τ.trace_eq_one, sub_self]
            have h2 : (τ.mat - πB.mat).IsHermitian := τ.isHermitian.sub πB.isHermitian
            have h2_tr : (τ.mat - πB.mat).trace = 0 := by
              rw [Matrix.trace_sub, τ.trace_eq_one, πB.trace_eq_one, sub_self]
            obtain ⟨P, hP0, hP1, hPatt⟩ :=
              exists_proj_attaining_half_traceNormHerm h1 h1_tr
            have hQ := re_trace_effect_mul_le_half_traceNormHerm h2 h2_tr hP1
              (by simpa using hP0)
            have heq_tr : (((1 - P) * (τ.mat - πB.mat)).trace).re =
                ((P * (πB.mat - τ.mat)).trace).re := by
              have hexp : (1 - P) * (τ.mat - πB.mat) =
                  (τ.mat - πB.mat) + P * (πB.mat - τ.mat) := by
                simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul]
                abel
              rw [hexp, Matrix.trace_add, h2_tr, zero_add]
            unfold traceDist
            linarith
          have h1_sub_le : 1 - (τ.rank : ℝ) / ((d : ℝ) ^ n) ≤ ε := by
            have hcard_cast : (Fintype.card (Fin n → B) : ℝ) = (d : ℝ) ^ n := by
              exact_mod_cast hcardBn
            rw [hcard_cast] at hhel
            exact hhel.trans (htr_sym.trans hdist)
          have hτ_rank_le : τ.rank ≤ (k ^ n) * σ_hat.rank := by
            have hmat : τ.mat = partialTraceMat
                (σ_hat.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm) :=
              partialTraceChannel_tensorPow_apply n σ_hat.mat
            unfold DensityState.rank
            rw [hmat]
            calc (partialTraceMat
                  (σ_hat.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm)).rank
                ≤ Fintype.card (Fin n → E) *
                    (σ_hat.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm).rank :=
                  rank_partialTraceMat_le _
              _ = (k ^ n) * σ_hat.rank := by
                  rw [hcardEn, Matrix.rank_submatrix]; rfl
          have hdn_pos : 0 < (d : ℝ) ^ n := pow_pos hd_pos n
          have hkn_pos : 0 < (k : ℝ) ^ n := pow_pos hk_pos n
          have hτ_ge : (1 - ε) * ((d : ℝ) ^ n) ≤ (τ.rank : ℝ) := by
            have hm := mul_le_mul_of_nonneg_right h1_sub_le hdn_pos.le
            have hdiv : (1 - (τ.rank : ℝ) / ((d : ℝ) ^ n)) * ((d : ℝ) ^ n) =
                (d : ℝ) ^ n - (τ.rank : ℝ) := by field_simp [hdn_pos.ne']
            linarith
          have hpow_ge : (1 - ε) * (((d : ℝ) / (k : ℝ)) ^ n) ≤
              (2 : ℝ) ^ ((n : ℝ) * R) := by
            have hcast : (τ.rank : ℝ) ≤ ((k : ℝ) ^ n) * (σ_hat.rank : ℝ) := by
              exact_mod_cast hτ_rank_le
            have hchain : (1 - ε) * ((d : ℝ) ^ n) ≤
                ((k : ℝ) ^ n) * ((2 : ℝ) ^ ((n : ℝ) * R)) :=
              hτ_ge.trans (hcast.trans (mul_le_mul_of_nonneg_left hrank_pow hkn_pos.le))
            rw [div_pow, ← mul_div_assoc, div_le_iff₀ hkn_pos]
            linarith
          have hlhs_pos : 0 < (1 - ε) * (((d : ℝ) / (k : ℝ)) ^ n) :=
            mul_pos h1sub_pos (pow_pos (div_pos hd_pos hk_pos) n)
          have hlog := (Real.logb_le_iff_le_rpow (by norm_num) hlhs_pos).mpr hpow_ge
          rw [Real.logb_mul h1sub_pos.ne' (pow_pos (div_pos hd_pos hk_pos) n).ne',
            Real.logb_pow, Real.logb_div hd_pos.ne' hk_pos.ne'] at hlog
          have hdiv := div_le_div_of_nonneg_right hlog hn_pos.le
          have hrew1 : (Real.logb 2 (1 - ε) + (n : ℝ) * (Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ))) /
              (n : ℝ) = L - c₁ / (n : ℝ) := by
            dsimp only [L, c₁]; field_simp [hn_pos.ne']; ring
          have hrew2 : ((n : ℝ) * R) / (n : ℝ) = R := mul_div_cancel_left₀ R hn_pos.ne'
          rwa [hrew1, hrew2] at hdiv
        exact hR0_lb.trans
          (le_csSup (bddAbove_range_R0_eps (partialTraceChannel B E) hn hε0.le) ⟨σ_hard, rfl⟩)
      · -- Finite-block achievability (`worstCaseR0 ≤ L + 1 / n`)
        let σ₀ := DensityState.maximallyMixed (Fin n → B × E)
        refine csSup_le ⟨_, ⟨σ₀, rfl⟩⟩ ?_
        rintro _ ⟨σ, rfl⟩
        refine R0_eps_le_of_achievable (partialTraceChannel B E) hn ?_
        let ρ_out : DensityState (Fin n → B) :=
          ((partialTraceChannel B E).tensorPow n).mapState σ
        obtain ⟨ω_hat, hω_pt, hω_rank⟩ :=
          exists_low_rank_preimage_partialTrace (E := Fin n → E) ρ_out
        let σ_hat : DensityState (Fin n → B × E) := ω_hat.reindex (prodPiEquiv B E n).symm
        have hmap_eq : ((partialTraceChannel B E).tensorPow n).mapState σ_hat = ρ_out := by
          apply DensityState.ext
          change ((partialTraceChannel B E).tensorPow n).apply σ_hat.mat = ρ_out.mat
          rw [partialTraceChannel_tensorPow_apply]
          have hsub : σ_hat.mat.submatrix (prodPiEquiv B E n).symm (prodPiEquiv B E n).symm =
              ω_hat.mat := by
            ext p q; simp [σ_hat, DensityState.reindex]
          rw [hsub, ← partialTraceChannel_apply]
          exact congrArg DensityState.mat hω_pt
        have hkn_le_dn : k ^ n ≤ d ^ n := Nat.pow_le_pow_left hdk.le n
        have hkn_pos_nat : 0 < k ^ n := pow_pos hk_pos_nat n
        have hM_le : (d ^ n + k ^ n - 1) / k ^ n * (k ^ n) ≤ 2 * (d ^ n) := by
          have hdiv := Nat.div_mul_le_self (d ^ n + k ^ n - 1) (k ^ n)
          omega
        have hrank_le : (σ_hat.rank : ℝ) ≤ 2 * (((d : ℝ) / (k : ℝ)) ^ n) := by
          rw [DensityState.rank_reindex]
          rw [hcardBn, hcardEn] at hω_rank
          have hkn_pos : 0 < (k : ℝ) ^ n := pow_pos hk_pos n
          rw [div_pow, mul_div_assoc', le_div_iff₀ hkn_pos]
          have h1 : (ω_hat.rank * (k ^ n) : ℕ) ≤ 2 * (d ^ n) :=
            (Nat.mul_le_mul_right (k ^ n) hω_rank).trans hM_le
          exact_mod_cast h1
        have hrpow_eq : (2 : ℝ) ^ ((n : ℝ) * (L + 1 / (n : ℝ))) =
            2 * (((d : ℝ) / (k : ℝ)) ^ n) := by
          have hexp : (n : ℝ) * (L + 1 / (n : ℝ)) = 1 + (n : ℝ) * L := by
            field_simp [hn_pos.ne']; ring
          rw [hexp, Real.rpow_add (by norm_num), Real.rpow_one]
          congr 1
          dsimp only [L]
          rw [← Real.logb_div hd_pos.ne' hk_pos.ne', mul_comm, Real.rpow_mul (by norm_num),
            Real.rpow_logb (by norm_num) (by norm_num) (div_pos hd_pos hk_pos), Real.rpow_natCast]
        refine ⟨σ_hat, ?_, ?_⟩
        · rwa [hrpow_eq]
        · rw [hmap_eq, traceDist_self]; exact hε0.le
    exact htend.limsup_eq

/-! ### Equal-Dimension Bistochastic Depolarizing Product Channel `U_{depol, B, E}` -/

/-- CPTP preparation channel `X ↦ X ⊗ (I_E / |E|)` on `B → B × E`. -/
def prepMaximallyMixed (B E : Type) [Fintype B] [DecidableEq B]
    [Fintype E] [DecidableEq E] [Nonempty E] : CPTPMap B (B × E) where
  ι := E
  kraus := fun e => ((1 : ℂ) / (Real.sqrt (Fintype.card E : ℝ) : ℂ)) • (sliceProj e)ᴴ
  trace_preserving := by
    have hE_pos : (0 : ℝ) < (Fintype.card E : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
    have hsq : Real.sqrt (Fintype.card E : ℝ) * Real.sqrt (Fintype.card E : ℝ) =
        (Fintype.card E : ℝ) := Real.mul_self_sqrt hE_pos.le
    have hc : star ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) *
        ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) = ((Fintype.card E : ℂ)⁻¹) := by
      have hne : (↑(Real.sqrt (Fintype.card E : ℝ)) : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr hE_pos)
      simp only [Complex.star_def, map_div₀, map_one, Complex.conj_ofReal]
      field_simp [hne]
      rw [sq]; exact_mod_cast hsq.symm
    have hterm : ∀ e : E,
        (((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) • (sliceProj (B := B) e)ᴴ)ᴴ *
          (((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) • (sliceProj e)ᴴ) =
        ((Fintype.card E : ℂ)⁻¹) • (1 : Matrix B B ℂ) := by
      intro e
      rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_conjTranspose,
        Matrix.smul_mul, Matrix.mul_smul, smul_smul, hc, sliceProj_mul_conjTranspose]
    simp_rw [hterm, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ, smul_smul]
    have hne : (Fintype.card E : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    rw [mul_inv_cancel₀ hne, one_smul]

lemma partialTrace_comp_prepMaximallyMixed [Nonempty E] (X : Matrix B B ℂ) :
    ((partialTraceChannel B E).comp (prepMaximallyMixed B E)).apply X = X := by
  have hE_pos : (0 : ℝ) < (Fintype.card E : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
  have hsq : Real.sqrt (Fintype.card E : ℝ) * Real.sqrt (Fintype.card E : ℝ) =
      (Fintype.card E : ℝ) := Real.mul_self_sqrt hE_pos.le
  have hc : star ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) *
      ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) = ((Fintype.card E : ℂ)⁻¹) := by
    have hne : (↑(Real.sqrt (Fintype.card E : ℝ)) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr hE_pos)
    simp only [Complex.star_def, map_div₀, map_one, Complex.conj_ofReal]
    field_simp [hne]
    rw [sq]; exact_mod_cast hsq.symm
  rw [CPTPMap.comp_apply]
  unfold partialTraceChannel prepMaximallyMixed CPTPMap.apply
  dsimp only
  simp_rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_conjTranspose,
    Matrix.mul_smul, Matrix.smul_mul, smul_smul, hc, ← Finset.smul_sum]
  simp_rw [Matrix.mul_smul, Matrix.smul_mul, ← Finset.smul_sum, Matrix.mul_sum, Matrix.sum_mul]
  have hinner : ∀ e₁ : E,
      ∑ e₂ : E, sliceProj (B := B) e₁ * ((sliceProj e₂)ᴴ * X * sliceProj e₂) * (sliceProj e₁)ᴴ = X := by
    intro e₁
    rw [Finset.sum_eq_single e₁]
    · calc sliceProj e₁ * ((sliceProj e₁)ᴴ * X * sliceProj e₁) * (sliceProj e₁)ᴴ
          = (sliceProj e₁ * (sliceProj e₁)ᴴ) * X * (sliceProj e₁ * (sliceProj e₁)ᴴ) := by
            simp only [Matrix.mul_assoc]
        _ = X := by rw [sliceProj_mul_conjTranspose, Matrix.one_mul, Matrix.mul_one]
    · intro e₂ _ he₂
      have horth : sliceProj (B := B) e₁ * (sliceProj (B := B) e₂)ᴴ = 0 := by
        ext b₁ b₂
        rw [Matrix.mul_apply]
        refine Finset.sum_eq_zero fun p _ => ?_
        simp only [sliceProj, Matrix.conjTranspose_apply, Matrix.of_apply]
        by_cases hp : p = (b₁, e₁)
        · subst hp
          have hne : (b₁, e₁) ≠ (b₂, e₂) := fun h => he₂ (Prod.mk.inj h).2.symm
          simp [hne]
        · simp [hp]
      calc sliceProj e₁ * ((sliceProj e₂)ᴴ * X * sliceProj e₂) * (sliceProj e₁)ᴴ
          = (sliceProj e₁ * (sliceProj e₂)ᴴ) * X * sliceProj e₂ * (sliceProj e₁)ᴴ := by
            simp only [Matrix.mul_assoc]
        _ = 0 := by rw [horth, Matrix.zero_mul, Matrix.zero_mul, Matrix.zero_mul]
    · intro h; exact absurd (Finset.mem_univ e₁) h
  simp_rw [hinner, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ, smul_smul]
  have hne : (Fintype.card E : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  rw [inv_mul_cancel₀ hne, one_smul]

/-- Equal-dimension bistochastic channel `U_{depol, B, E}(σ) = Tr_E(σ) ⊗ (I_E / |E|)` on `B × E`. -/
def bistochasticDepol (B E : Type) [Fintype B] [DecidableEq B]
    [Fintype E] [DecidableEq E] [Nonempty E] : CPTPMap (B × E) (B × E) :=
  (prepMaximallyMixed B E).comp (partialTraceChannel B E)

/-- `bistochasticDepol B E` is strictly **unital** (`U_{depol, B, E}(I) = I`), hence bistochastic. -/
theorem bistochasticDepol_unital [Nonempty E] :
    (bistochasticDepol B E).apply 1 = 1 := by
  have hE_pos : (0 : ℝ) < (Fintype.card E : ℝ) := Nat.cast_pos.mpr Fintype.card_pos
  have hsq : Real.sqrt (Fintype.card E : ℝ) * Real.sqrt (Fintype.card E : ℝ) =
      (Fintype.card E : ℝ) := Real.mul_self_sqrt hE_pos.le
  have hc : ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) *
      star ((1 : ℂ) / ↑(Real.sqrt (Fintype.card E : ℝ))) = ((Fintype.card E : ℂ)⁻¹) := by
    have hne : (↑(Real.sqrt (Fintype.card E : ℝ)) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr hE_pos)
    simp only [Complex.star_def, map_div₀, map_one, Complex.conj_ofReal]
    field_simp [hne]
    rw [sq]; exact_mod_cast hsq.symm
  unfold bistochasticDepol
  rw [CPTPMap.comp_apply, partialTraceChannel_apply]
  have hpt1 : partialTraceMat (1 : Matrix (B × E) (B × E) ℂ) =
      (Fintype.card E : ℂ) • (1 : Matrix B B ℂ) := by
    ext b₁ b₂
    simp only [partialTraceMat, Matrix.of_apply, Matrix.one_apply, Prod.mk.injEq,
      Matrix.smul_apply, smul_eq_mul]
    by_cases hb : b₁ = b₂
    · subst hb; simp
    · simp [hb]
  rw [hpt1, CPTPMap.apply_smul]
  unfold prepMaximallyMixed CPTPMap.apply
  dsimp only
  simp_rw [Matrix.mul_one, Matrix.conjTranspose_smul, Matrix.conjTranspose_conjTranspose,
    Matrix.smul_mul, Matrix.mul_smul, smul_smul, hc, ← Finset.smul_sum, smul_smul]
  have hne : (Fintype.card E : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  rw [mul_inv_cancel₀ hne, one_smul]
  exact (partialTraceChannel B E).trace_preserving

/-- Isometric sector factorization of `bistochasticDepol B E` through `B`. -/
def bistochasticDepolSector (B E : Type) [Fintype B] [DecidableEq B]
    [Fintype E] [DecidableEq E] [Nonempty E] :
    IsometricSectorFactorization (bistochasticDepol B E) B where
  pi := fun p => let e₂ : E := p.2; ((1 : ℂ) / (Real.sqrt (Fintype.card E : ℝ) : ℂ)) • sliceProj (B := B) e₂
  iota := fun p => let e₁ : E := p.1; (sliceProj (B := B) e₁)ᴴ
  kraus_eq := by
    rintro ⟨(e₁ : E), (e₂ : E)⟩
    dsimp only [bistochasticDepol, CPTPMap.comp, prepMaximallyMixed, partialTraceChannel]
    ext b p'
    rw [Matrix.mul_apply, Matrix.mul_apply]
    refine Finset.sum_congr rfl fun _ _ => ?_
    simp only [Matrix.conjTranspose_apply, Matrix.smul_apply, smul_eq_mul]
    ring
  iota_isometry := by
    rintro ⟨(e₁ : E), (_ : E)⟩
    dsimp only
    rw [Matrix.conjTranspose_conjTranspose]
    exact sliceProj_mul_conjTranspose e₁

/-- **Exact Capacities and Resolvability Rate of `bistochasticDepol B E`**:
`Q = Q̂ = log₂ |B|`, whereas `R = max (log₂ |B| - log₂ |E|) 0`. -/
theorem resolvabilityRate_and_capacities_bistochasticDepol [Nonempty B] [Nonempty E] :
    resolvabilityRate (bistochasticDepol B E) =
      max (Real.logb 2 (Fintype.card B : ℝ) - Real.logb 2 (Fintype.card E : ℝ)) 0 ∧
    weakQuantumCapacity (bistochasticDepol B E) = Real.logb 2 (Fintype.card B : ℝ) ∧
    strongConverseQuantumCapacity (bistochasticDepol B E) = Real.logb 2 (Fintype.card B : ℝ) := by
  have hR : resolvabilityRate (bistochasticDepol B E) =
      resolvabilityRate (partialTraceChannel B E) := by
    refine (resolvabilityRate_eq_of_mutual_postproc (partialTraceChannel B E)
      (bistochasticDepol B E) (prepMaximallyMixed B E) (partialTraceChannel B E)
      (fun _ => rfl) ?_).symm
    intro X
    unfold bistochasticDepol
    rw [CPTPMap.comp_apply, CPTPMap.comp_apply, ← CPTPMap.comp_apply (partialTraceChannel B E),
      partialTrace_comp_prepMaximallyMixed]
  rw [hR, resolvabilityRate_partialTraceChannel]
  refine ⟨rfl, ?_⟩
  let e₀ : E := Classical.arbitrary E
  refine capacities_eq_logb_of_retract_and_sector (bistochasticDepol B E)
    (ancillaEmbed B e₀) (partialTraceChannel B E) ?_ (bistochasticDepolSector B E)
  intro X
  unfold bistochasticDepol
  simp only [CPTPMap.comp_apply]
  have h1 := partialTrace_comp_ancillaEmbed (B := B) e₀ X
  rw [CPTPMap.comp_apply] at h1
  rw [h1]
  have h2 := partialTrace_comp_prepMaximallyMixed (B := B) (E := E) X
  rw [CPTPMap.comp_apply] at h2
  exact h2

/-- **HEADLINE REFUTATION OF CONJECTURE 33 (`arXiv:2306.12416v3`, p. 16)**:
For all integers `2 ≤ d ≤ k` (in particular `d = k = 2`, a 4-dimensional input to 1-qubit output),
the partial-trace channel `N_{d,k} = Tr_{ℂ^k}` satisfies
`R(N_{d,k}) = 0 < log₂ d = Q(N_{d,k}) = Q̂(N_{d,k})`, strictly refuting `Q(N) ≤ R(N)`. -/
theorem refutation_conjecture33_partialTrace (d k : ℕ) (hd : 2 ≤ d) (hdk : d ≤ k) :
    have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
    have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
    resolvabilityRate (partialTraceChannel (Fin d) (Fin k)) = 0 ∧
    weakQuantumCapacity (partialTraceChannel (Fin d) (Fin k)) = Real.logb 2 (d : ℝ) ∧
    strongConverseQuantumCapacity (partialTraceChannel (Fin d) (Fin k)) = Real.logb 2 (d : ℝ) ∧
    resolvabilityRate (partialTraceChannel (Fin d) (Fin k)) <
      weakQuantumCapacity (partialTraceChannel (Fin d) (Fin k)) ∧
    ¬ Conjecture33HoldsFor (partialTraceChannel (Fin d) (Fin k)) := by
  have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
  have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  have hd_gt1 : (1 : ℝ) < (d : ℝ) := by exact_mod_cast (show 1 < d by omega)
  have hd_pos : (0 : ℝ) < (d : ℝ) := by linarith
  have hlog_pos : 0 < Real.logb 2 (d : ℝ) := Real.logb_pos (by norm_num) hd_gt1
  have hlog_le : Real.logb 2 (d : ℝ) ≤ Real.logb 2 (k : ℝ) :=
    Real.logb_le_logb_of_le (by norm_num) hd_pos (by exact_mod_cast hdk)
  have hR := resolvabilityRate_partialTraceChannel (B := Fin d) (E := Fin k)
  simp only [Fintype.card_fin] at hR
  rw [max_eq_right (by linarith)] at hR
  obtain ⟨hQ, hQhat⟩ := capacities_partialTraceChannel (B := Fin d) (E := Fin k)
  simp only [Fintype.card_fin] at hQ hQhat
  refine ⟨hR, hQ, hQhat, ?_, ?_⟩
  · rw [hR, hQ]; exact hlog_pos
  · unfold Conjecture33HoldsFor; rw [hR, hQ]; linarith

/-- **EQUAL-DIMENSION BISTOCHASTIC REFUTATION OF `R(N) = Q(N)`**:
For all `2 ≤ d ≤ k`, the equal-dimension unital CPTP (bistochastic) channel
`U_{depol, d, k}(σ) = Tr_{ℂ^k}(σ) ⊗ (I_k / k)` on `ℂ^d ⊗ ℂ^k` satisfies
`U_{depol, d, k}(I) = I`, `R = 0`, and `Q = Q̂ = log₂ d > 0`, refuting `R(N) = Q(N)` even when
input and output Hilbert spaces are identical and the channel is unital. -/
theorem refutation_equality_bistochasticDepol (d k : ℕ) (hd : 2 ≤ d) (hdk : d ≤ k) :
    have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
    have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
    (bistochasticDepol (Fin d) (Fin k)).apply 1 = 1 ∧
    resolvabilityRate (bistochasticDepol (Fin d) (Fin k)) = 0 ∧
    weakQuantumCapacity (bistochasticDepol (Fin d) (Fin k)) = Real.logb 2 (d : ℝ) ∧
    strongConverseQuantumCapacity (bistochasticDepol (Fin d) (Fin k)) = Real.logb 2 (d : ℝ) ∧
    ¬ ResolvabilityEqualsCapacity (bistochasticDepol (Fin d) (Fin k)) := by
  have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
  have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  have hd_gt1 : (1 : ℝ) < (d : ℝ) := by exact_mod_cast (show 1 < d by omega)
  have hd_pos : (0 : ℝ) < (d : ℝ) := by linarith
  have hlog_pos : 0 < Real.logb 2 (d : ℝ) := Real.logb_pos (by norm_num) hd_gt1
  have hlog_le : Real.logb 2 (d : ℝ) ≤ Real.logb 2 (k : ℝ) :=
    Real.logb_le_logb_of_le (by norm_num) hd_pos (by exact_mod_cast hdk)
  obtain ⟨hR, hQ, hQhat⟩ :=
    resolvabilityRate_and_capacities_bistochasticDepol (B := Fin d) (E := Fin k)
  simp only [Fintype.card_fin] at hR hQ hQhat
  rw [max_eq_right (by linarith)] at hR
  refine ⟨bistochasticDepol_unital, hR, hQ, hQhat, ?_⟩
  unfold ResolvabilityEqualsCapacity
  rw [hR, hQ]
  linarith

/-- **ARBITRARY NONZERO STRICT SEPARATION (`0 < R(N) < Q(N) = Q̂(N)`)**:
Whenever `2 ≤ k < d`, the bistochastic channel `U_{depol, d, k}` satisfies
`0 < log₂ d - log₂ k = R(U_{depol, d, k}) < log₂ d = Q(U_{depol, d, k}) = Q̂(U_{depol, d, k})`. -/
theorem strict_positive_gap_bistochasticDepol (d k : ℕ) (hk : 2 ≤ k) (hkd : k < d) :
    have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
    have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
    0 < resolvabilityRate (bistochasticDepol (Fin d) (Fin k)) ∧
    resolvabilityRate (bistochasticDepol (Fin d) (Fin k)) <
      weakQuantumCapacity (bistochasticDepol (Fin d) (Fin k)) ∧
    weakQuantumCapacity (bistochasticDepol (Fin d) (Fin k)) -
      resolvabilityRate (bistochasticDepol (Fin d) (Fin k)) = Real.logb 2 (k : ℝ) := by
  have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
  have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  have hk_gt1 : (1 : ℝ) < (k : ℝ) := by exact_mod_cast (show 1 < k by omega)
  have hk_pos : (0 : ℝ) < (k : ℝ) := by linarith
  have hlogk_pos : 0 < Real.logb 2 (k : ℝ) := Real.logb_pos (by norm_num) hk_gt1
  have hlog_lt : Real.logb 2 (k : ℝ) < Real.logb 2 (d : ℝ) :=
    Real.logb_lt_logb (by norm_num) hk_pos (by exact_mod_cast hkd)
  obtain ⟨hR, hQ, _⟩ :=
    resolvabilityRate_and_capacities_bistochasticDepol (B := Fin d) (E := Fin k)
  simp only [Fintype.card_fin] at hR hQ
  rw [max_eq_left (by linarith)] at hR
  refine ⟨by rw [hR]; linarith, by rw [hR, hQ]; linarith, by rw [hR, hQ]; ring⟩

end PartialTraceSeparation

/-! ## Section 7: Positive Structural Equality Classes (`R(N) = Q(N) = Q̂(N)`) -/

section PositiveEqualityClasses

variable {B E : Type} [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E]

/-- Degradable bistochastic dephasing-product channel `U_{deph, B, E} = id_B ⊗ Δ_E` on `B × E`. -/
def bistochasticDeph (B E : Type) [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E] :
    CPTPMap (B × E) (B × E) where
  ι := E
  kraus := fun e => (sliceProj e)ᴴ * sliceProj e
  trace_preserving := by
    have hidem : ∀ e : E,
        ((sliceProj (B := B) e)ᴴ * sliceProj (B := B) e)ᴴ * ((sliceProj e)ᴴ * sliceProj e) =
          (sliceProj e)ᴴ * sliceProj e := by
      intro e
      rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose]
      calc (sliceProj (B := B) e)ᴴ * sliceProj (B := B) e * ((sliceProj (B := B) e)ᴴ * sliceProj (B := B) e)
          = (sliceProj (B := B) e)ᴴ * (sliceProj (B := B) e * (sliceProj (B := B) e)ᴴ) * sliceProj (B := B) e := by
            simp only [Matrix.mul_assoc]
        _ = (sliceProj (B := B) e)ᴴ * sliceProj (B := B) e := by
            rw [sliceProj_mul_conjTranspose, Matrix.mul_one]
    simp_rw [hidem]
    exact (partialTraceChannel B E).trace_preserving

theorem bistochasticDeph_unital : (bistochasticDeph B E).apply 1 = 1 := by
  unfold bistochasticDeph CPTPMap.apply
  dsimp only
  simp_rw [Matrix.mul_one]
  have hidem : ∀ e : E,
      ((sliceProj (B := B) e)ᴴ * sliceProj (B := B) e) * ((sliceProj e)ᴴ * sliceProj e)ᴴ =
        (sliceProj e)ᴴ * sliceProj e := by
    intro e
    rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose]
    calc (sliceProj (B := B) e)ᴴ * sliceProj (B := B) e * ((sliceProj (B := B) e)ᴴ * sliceProj (B := B) e)
        = (sliceProj (B := B) e)ᴴ * (sliceProj (B := B) e * (sliceProj (B := B) e)ᴴ) * sliceProj (B := B) e := by
          simp only [Matrix.mul_assoc]
      _ = (sliceProj (B := B) e)ᴴ * sliceProj (B := B) e := by
          rw [sliceProj_mul_conjTranspose, Matrix.mul_one]
  simp_rw [hidem]
  exact (partialTraceChannel B E).trace_preserving

lemma bistochasticDeph_apply_entry (X : Matrix (B × E) (B × E) ℂ) (p q : B × E) :
    (bistochasticDeph B E).apply X p q = if p.2 = q.2 then X p q else 0 := by
  have hproj : ∀ e : E,
      ((sliceProj (B := B) e)ᴴ * sliceProj (B := B) e) =
        Matrix.diagonal fun r : B × E => if r.2 = e then (1 : ℂ) else 0 := by
    intro e
    ext ⟨b₁, e₁⟩ ⟨b₂, e₂⟩
    rw [Matrix.mul_apply, Matrix.diagonal_apply]
    simp only [Matrix.conjTranspose_apply, sliceProj, Matrix.of_apply, Prod.mk.injEq]
    by_cases h1 : e₁ = e
    · subst h1
      rw [Finset.sum_eq_single b₁]
      · by_cases hb : b₁ = b₂
        · subst hb; by_cases he2 : e₁ = e₂ <;> simp [he2, Ne.symm]
        · simp [hb, Ne.symm hb]
      · intro b _ hb; simp [Ne.symm hb]
      · intro h; exact absurd (Finset.mem_univ b₁) h
    · refine (Finset.sum_eq_zero fun b _ => ?_).trans ?_
      · simp [h1]
      · by_cases hpq : b₁ = b₂ ∧ e₁ = e₂
        · rcases hpq with ⟨rfl, rfl⟩; simp [h1]
        · simp [hpq]
  unfold bistochasticDeph CPTPMap.apply
  dsimp only
  simp_rw [hproj]
  rw [Matrix.sum_apply]
  have hterm : ∀ e : E,
      (Matrix.diagonal (fun r : B × E => if r.2 = e then (1 : ℂ) else 0) * X *
        (Matrix.diagonal (fun r : B × E => if r.2 = e then (1 : ℂ) else 0))ᴴ) p q =
      if e = p.2 then (if p.2 = q.2 then X p q else 0) else 0 := by
    intro e
    have hdh : (Matrix.diagonal (fun r : B × E => if r.2 = e then (1 : ℂ) else 0))ᴴ =
        Matrix.diagonal (fun r : B × E => if r.2 = e then (1 : ℂ) else 0) := by
      ext r₁ r₂
      by_cases h : r₁ = r₂
      · subst h; simp [Matrix.conjTranspose_apply]
      · simp [Matrix.conjTranspose_apply, h, Ne.symm h]
    rw [hdh, Matrix.mul_diagonal, Matrix.diagonal_mul]
    by_cases he : e = p.2
    · subst he
      by_cases hpq : p.2 = q.2
      · simp [hpq]
      · simp [hpq, Ne.symm hpq]
    · simp [Ne.symm he, he]
  simp_rw [hterm, Finset.sum_ite_eq', Finset.mem_univ, reduceIte]

lemma bistochasticDeph_tensorPow_apply (n : ℕ)
    (X : Matrix (Fin n → B × E) (Fin n → B × E) ℂ) (x y : Fin n → B × E) :
    ((bistochasticDeph B E).tensorPow n).apply X x y =
      if (fun j => (x j).2) = (fun j => (y j).2) then X x y else 0 := by
  have hkraus : ∀ e : Fin n → E,
      ((bistochasticDeph B E).tensorPow n).kraus e =
        Matrix.diagonal fun r : Fin n → B × E =>
          if (fun j => (r j).2) = e then (1 : ℂ) else 0 := by
    intro e
    ext r₁ r₂
    simp only [CPTPMap.tensorPow, bistochasticDeph, Matrix.of_apply, Matrix.diagonal_apply]
    have hj : ∀ j : Fin n,
        (((sliceProj (B := B) (e j))ᴴ * sliceProj (B := B) (e j)) (r₁ j) (r₂ j)) =
          if r₁ j = r₂ j ∧ (r₁ j).2 = e j then (1 : ℂ) else 0 := by
      intro j
      rw [Matrix.mul_apply]
      simp only [Matrix.conjTranspose_apply, sliceProj, Matrix.of_apply]
      by_cases h1 : (r₁ j).2 = e j
      · rw [Finset.sum_eq_single (r₁ j).1]
        · by_cases hr : r₁ j = r₂ j
          · rw [← hr, ← h1]; simp
          · have hne : r₂ j ≠ ((r₁ j).1, e j) := by
              intro h; apply hr; ext
              · exact (Prod.mk.inj h).1.symm
              · exact h1.trans (Prod.mk.inj h).2.symm
            simp [hr, hne, h1]
        · intro b _ hb
          have hne : r₁ j ≠ (b, e j) := fun h => hb (Prod.mk.inj h).1.symm
          simp [hne]
        · intro h; exact absurd (Finset.mem_univ _) h
      · refine (Finset.sum_eq_zero fun b _ => ?_).trans (by simp [h1])
        have hne : r₁ j ≠ (b, e j) := fun h => h1 (Prod.mk.inj h).2
        simp [hne]
    simp_rw [hj]
    by_cases hr : r₁ = r₂
    · subst hr
      simp only [true_and, ↓reduceIte]
      by_cases he : (fun j => (r₁ j).2) = e
      · rw [ite_eq_left he]
        exact Finset.prod_eq_one fun j _ => by simp [congrFun he j]
      · rw [ite_eq_right he]
        obtain ⟨j₀, hj₀⟩ : ∃ j, (r₁ j).2 ≠ e j := by
          by_contra hall; push Not at hall; exact he (funext hall)
        exact Finset.prod_eq_zero (Finset.mem_univ j₀) (by simp [hj₀])
    · simp only [hr, ↓reduceIte]
      obtain ⟨j₀, hj₀⟩ : ∃ j, r₁ j ≠ r₂ j := by
        by_contra hall; push Not at hall; exact hr (funext hall)
      exact Finset.prod_eq_zero (Finset.mem_univ j₀) (by simp [hj₀])
  unfold CPTPMap.apply
  rw [Matrix.sum_apply]
  have hsum_eq :
      (∑ e : Fin n → E,
        (((bistochasticDeph B E).tensorPow n).kraus e * X *
          (((bistochasticDeph B E).tensorPow n).kraus e)ᴴ) x y) =
      ∑ e : Fin n → E,
        (Matrix.diagonal (fun r : Fin n → B × E => if (fun j => (r j).2) = e then (1 : ℂ) else 0) * X *
          (Matrix.diagonal (fun r : Fin n → B × E => if (fun j => (r j).2) = e then (1 : ℂ) else 0))ᴴ) x y :=
    Finset.sum_congr rfl fun e _ => by rw [hkraus e]
  change (∑ e : Fin n → E,
      (((bistochasticDeph B E).tensorPow n).kraus e * X *
        (((bistochasticDeph B E).tensorPow n).kraus e)ᴴ) x y) = _
  rw [hsum_eq]
  have hterm : ∀ e : Fin n → E,
      (Matrix.diagonal (fun r : Fin n → B × E => if (fun j => (r j).2) = e then (1 : ℂ) else 0) * X *
        (Matrix.diagonal (fun r : Fin n → B × E => if (fun j => (r j).2) = e then (1 : ℂ) else 0))ᴴ) x y =
      if e = (fun j => (x j).2) then
        (if (fun j => (x j).2) = (fun j => (y j).2) then X x y else 0)
      else 0 := by
    intro e
    have hdh : (Matrix.diagonal (fun r : Fin n → B × E =>
          if (fun j => (r j).2) = e then (1 : ℂ) else 0))ᴴ =
        Matrix.diagonal (fun r : Fin n → B × E =>
          if (fun j => (r j).2) = e then (1 : ℂ) else 0) := by
      ext r₁ r₂
      by_cases h : r₁ = r₂
      · subst h; simp [Matrix.conjTranspose_apply]
      · simp [Matrix.conjTranspose_apply, h, Ne.symm h]
    rw [hdh, Matrix.mul_apply, Finset.sum_eq_single y]
    · rw [Matrix.mul_apply, Finset.sum_eq_single x]
      · rw [Matrix.diagonal_apply_eq, Matrix.diagonal_apply_eq]
        by_cases he : e = fun j => (x j).2
        · rw [ite_eq_left he, ite_eq_left he.symm, one_mul]
          by_cases hxy : (fun j => (x j).2) = fun j => (y j).2
          · rw [ite_eq_left hxy, ite_eq_left (hxy.symm.trans he.symm), mul_one]
          · have hyne : (fun j => (y j).2) ≠ e := fun h => hxy (he.symm.trans h.symm)
            rw [ite_eq_right hxy, ite_eq_right hyne, mul_zero]
        · have hxne : (fun j => (x j).2) ≠ e := Ne.symm he
          rw [ite_eq_right he, ite_eq_right hxne, zero_mul, zero_mul]
      · intro r _ hr; rw [Matrix.diagonal_apply_ne _ hr.symm, zero_mul]
      · intro h; exact absurd (Finset.mem_univ x) h
    · intro r _ hr; rw [Matrix.diagonal_apply_ne _ hr, mul_zero]
    · intro h; exact absurd (Finset.mem_univ y) h
  simp_rw [hterm, Finset.sum_ite_eq', Finset.mem_univ, reduceIte]

/-- **Exact Coherent Block-Superposition Preimage Theorem (`ε = 0`)**:
Every output `(id_B ⊗ Δ_E)(σ)` admits an exact density-state preimage `σ_hat = V * Vᴴ` on `B × E`
of rank `σ_hat.rank ≤ |B|`, independent of the classical register dimension `|E|`. -/
theorem exists_rank_card_preimage_bistochasticDeph
    (σ : DensityState (B × E)) :
    ∃ σ_hat : DensityState (B × E),
      (bistochasticDeph B E).mapState σ_hat = (bistochasticDeph B E).mapState σ ∧
      σ_hat.rank ≤ Fintype.card B := by
  let M : E → Matrix B B ℂ := fun e => sliceProj e * σ.mat * (sliceProj e)ᴴ
  have hM_psd : ∀ e : E, (M e).PosSemidef := fun e =>
    σ.posSemidef.mul_mul_conjTranspose_same (sliceProj e)
  have hM_entry : ∀ (e : E) (b₁ b₂ : B), M e b₁ b₂ = σ.mat (b₁, e) (b₂, e) := by
    intro e b₁ b₂
    dsimp only [M]
    rw [Matrix.mul_apply, Finset.sum_eq_single (b₂, e)]
    · rw [Matrix.mul_apply, Finset.sum_eq_single (b₁, e)]
      · simp [sliceProj, Matrix.conjTranspose_apply]
      · intro p _ hp; simp [sliceProj, hp]
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro p _ hp; simp [sliceProj, Matrix.conjTranspose_apply, hp]
    · intro h; exact absurd (Finset.mem_univ _) h
  let U : ∀ e : E, Matrix B B ℂ := fun e =>
    (((hM_psd e).isHermitian.eigenvectorUnitary : Matrix.unitaryGroup B ℂ) : Matrix B B ℂ)
  let mu : ∀ e : E, B → ℝ := fun e => (hM_psd e).isHermitian.eigenvalues
  let V : Matrix (B × E) B ℂ := Matrix.of fun p i =>
    U p.2 p.1 i * (Real.sqrt (mu p.2 i) : ℂ)
  have hblock : ∀ (e : E) (b₁ b₂ : B), (V * Vᴴ) (b₁, e) (b₂, e) = σ.mat (b₁, e) (b₂, e) := by
    intro e b₁ b₂
    rw [← hM_entry e b₁ b₂]
    have hspec : M e = U e * Matrix.diagonal (Complex.ofReal ∘ mu e) * (U e)ᴴ := by
      simpa [U, mu, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using
        (hM_psd e).isHermitian.spectral_theorem
    rw [Matrix.mul_apply]
    conv_rhs => rw [hspec]
    rw [Matrix.mul_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Matrix.mul_diagonal]
    simp only [V, Matrix.of_apply, Matrix.conjTranspose_apply, star_mul, Function.comp_apply]
    have hsq : (↑(Real.sqrt (mu e i)) : ℂ) * star (↑(Real.sqrt (mu e i)) : ℂ) = (mu e i : ℂ) := by
      rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul,
        Real.mul_self_sqrt ((hM_psd e).eigenvalues_nonneg i)]
    calc _ = U e b₁ i * ((↑(Real.sqrt (mu e i)) : ℂ) * star (↑(Real.sqrt (mu e i)) : ℂ)) * star (U e b₂ i) := by ring
      _ = U e b₁ i * (mu e i : ℂ) * star (U e b₂ i) := by rw [hsq]
  have hdeph_eq : (bistochasticDeph B E).apply (V * Vᴴ) =
      (bistochasticDeph B E).apply σ.mat := by
    ext ⟨b₁, e₁⟩ ⟨b₂, e₂⟩
    rw [bistochasticDeph_apply_entry, bistochasticDeph_apply_entry]
    by_cases he : e₁ = e₂
    · subst he; simp [hblock]
    · simp [he]
  let σ_hat : DensityState (B × E) :=
    { mat := V * Vᴴ
      posSemidef := Matrix.posSemidef_self_mul_conjTranspose V
      trace_eq_one := by
        calc (V * Vᴴ).trace = ((bistochasticDeph B E).apply (V * Vᴴ)).trace :=
              ((bistochasticDeph B E).trace_apply _).symm
          _ = ((bistochasticDeph B E).apply σ.mat).trace := by rw [hdeph_eq]
          _ = σ.mat.trace := (bistochasticDeph B E).trace_apply _
          _ = 1 := σ.trace_eq_one }
  refine ⟨σ_hat, ?_, ?_⟩
  · apply DensityState.ext; exact hdeph_eq
  · change (V * Vᴴ).rank ≤ Fintype.card B
    exact (Matrix.rank_mul_le_left V Vᴴ).trans (Matrix.rank_le_card_width V)

/-- Single-sector CPTP pinch-and-reset channel `Π_{e₀} : (B × E) → B`:
projects onto sector `e₀` and resets all orthogonal sectors `e ≠ e₀` to `|b₀⟩⟨b₀|`. -/
def sectorPinchReset {B E : Type} [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E]
    (b₀ : B) (e₀ : E) : CPTPMap (B × E) B where
  ι := Option {p : B × E // p.2 ≠ e₀}
  kraus := fun idx => match idx with
    | none => sliceProj e₀
    | some q => Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0
  trace_preserving := by
    ext ⟨b₁, e₁⟩ ⟨b₂, e₂⟩
    rw [Matrix.sum_apply, Fintype.sum_option]
    by_cases h1 : e₁ = e₀
    · subst h1
      have hnone : ((sliceProj (B := B) e₁)ᴴ * sliceProj (B := B) e₁) (b₁, e₁) (b₂, e₂) =
          (1 : Matrix (B × E) (B × E) ℂ) (b₁, e₁) (b₂, e₂) := by
        rw [Matrix.mul_apply, Finset.sum_eq_single b₁]
        · simp only [Matrix.conjTranspose_apply, sliceProj, Matrix.of_apply, Matrix.one_apply,
            Prod.mk.injEq, ↓reduceIte, star_one, one_mul]
          by_cases hb : b₁ = b₂ <;> by_cases he : e₁ = e₂ <;> simp [hb, Ne.symm, he]
        · intro b _ hb; simp [sliceProj, Matrix.conjTranspose_apply, Ne.symm hb]
        · intro h; exact absurd (Finset.mem_univ b₁) h
      have hsome : ∑ q : {p : B × E // p.2 ≠ e₁},
          (((Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ *
            Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) (b₁, e₁) (b₂, e₂)) = 0 := by
        refine Finset.sum_eq_zero fun q _ => ?_
        rw [Matrix.mul_apply]
        refine Finset.sum_eq_zero fun b _ => ?_
        have hne : (b₁, e₁) ≠ q.1 := fun h => q.2 (congrArg Prod.snd h).symm
        simp [Matrix.conjTranspose_apply, hne]
      rw [hnone, hsome, add_zero]
    · have hnone : ((sliceProj (B := B) e₀)ᴴ * sliceProj (B := B) e₀) (b₁, e₁) (b₂, e₂) = 0 := by
        rw [Matrix.mul_apply]
        refine Finset.sum_eq_zero fun b _ => ?_
        have hne : (b₁, e₁) ≠ (b, e₀) := fun h => h1 (Prod.mk.inj h).2
        simp [sliceProj, Matrix.conjTranspose_apply, hne]
      rw [hnone, zero_add]
      let q₀ : {p : B × E // p.2 ≠ e₀} := ⟨(b₁, e₁), h1⟩
      rw [Finset.sum_eq_single q₀]
      · rw [Matrix.mul_apply, Finset.sum_eq_single b₀]
        · simp only [Matrix.conjTranspose_apply, Matrix.of_apply, true_and, q₀, ↓reduceIte,
            star_one, one_mul, Matrix.one_apply]
          by_cases h : (b₁, e₁) = (b₂, e₂)
          · simp [h]
          · simp [h, Ne.symm h]
        · intro b _ hb; simp [Matrix.conjTranspose_apply, hb]
        · intro h; exact absurd (Finset.mem_univ b₀) h
      · intro q _ hq
        rw [Matrix.mul_apply]
        refine Finset.sum_eq_zero fun b _ => ?_
        have hne : (b₁, e₁) ≠ q.1 := fun h => hq (Subtype.ext h.symm)
        simp [Matrix.conjTranspose_apply, hne]
      · intro h; exact absurd (Finset.mem_univ q₀) h

lemma sectorPinchReset_rank_le (b₀ : B) (e₀ : E) (ω : DensityState (B × E)) :
    ((sectorPinchReset b₀ e₀).mapState ω).rank ≤ ω.rank + 1 := by
  unfold DensityState.rank CPTPMap.mapState sectorPinchReset CPTPMap.apply
  dsimp only
  rw [Fintype.sum_option]
  have hmain : (sliceProj e₀ * ω.mat * (sliceProj e₀)ᴴ).rank ≤ ω.rank :=
    (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
  let c : ℂ := ∑ q : {p : B × E // p.2 ≠ e₀}, ω.mat q.1 q.1
  have hrest_eq : (∑ q : {p : B × E // p.2 ≠ e₀},
      (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω.mat *
        (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ) =
      Matrix.vecMulVec (Pi.single b₀ c) (Pi.single b₀ 1) := by
    ext b₁ b₂
    rw [Matrix.sum_apply, Matrix.vecMulVec_apply]
    have hq : ∀ q : {p : B × E // p.2 ≠ e₀},
        ((Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω.mat *
          (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ) b₁ b₂ =
        if b₁ = b₀ ∧ b₂ = b₀ then ω.mat q.1 q.1 else 0 := by
      intro q
      rw [Matrix.mul_apply, Finset.sum_eq_single q.1]
      · rw [Matrix.mul_apply, Finset.sum_eq_single q.1]
        · by_cases hb1 : b₁ = b₀ <;> by_cases hb2 : b₂ = b₀ <;>
            simp [Matrix.conjTranspose_apply, hb1, hb2]
        · intro p _ hp; simp [hp]
        · intro h; exact absurd (Finset.mem_univ _) h
      · intro p _ hp; simp [Matrix.conjTranspose_apply, hp]
      · intro h; exact absurd (Finset.mem_univ _) h
    simp_rw [hq]
    by_cases hb : b₁ = b₀ ∧ b₂ = b₀
    · rcases hb with ⟨rfl, rfl⟩; simp [c]
    · simp only [hb, ↓reduceIte, Finset.sum_const_zero]
      by_cases hb1 : b₁ = b₀
      · subst hb1
        have hb2 : b₂ ≠ b₁ := fun h => hb ⟨rfl, h⟩
        simp [Pi.single_eq_of_ne hb2]
      · simp [Pi.single_eq_of_ne hb1]
  have hrest : (∑ q : {p : B × E // p.2 ≠ e₀},
      (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω.mat *
        (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ).rank ≤ 1 := by
    rw [hrest_eq]; exact Matrix.rank_vecMulVec_le _ _
  exact (rank_add_le _ _).trans (Nat.add_le_add hmain hrest)

lemma sectorPinchReset_on_ancilla (b₀ : B) (e₀ : E) (ρ : DensityState B) :
    (sectorPinchReset b₀ e₀).mapState (ρ.prod (DensityState.basisState e₀)) = ρ := by
  ext b₁ b₂
  change (sectorPinchReset b₀ e₀).apply (ρ.prod (DensityState.basisState e₀)).mat b₁ b₂ =
    ρ.mat b₁ b₂
  unfold sectorPinchReset CPTPMap.apply
  dsimp only
  rw [Fintype.sum_option, Matrix.add_apply]
  have h1 : (sliceProj (B := B) e₀ * (ρ.prod (DensityState.basisState e₀)).mat * (sliceProj (B := B) e₀)ᴴ) b₁ b₂ =
      ρ.mat b₁ b₂ := by
    rw [Matrix.mul_apply, Finset.sum_eq_single (b₂, e₀)]
    · rw [Matrix.mul_apply, Finset.sum_eq_single (b₁, e₀)]
      · simp [sliceProj, Matrix.conjTranspose_apply, DensityState.prod,
          DensityState.basisState, DensityState.pure, Matrix.vecMulVec_apply]
      · intro p _ hp; simp [sliceProj, hp]
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro p _ hp; simp [sliceProj, Matrix.conjTranspose_apply, hp]
    · intro h; exact absurd (Finset.mem_univ _) h
  have h2 : (∑ q : {p : B × E // p.2 ≠ e₀},
      (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) *
        (ρ.prod (DensityState.basisState e₀)).mat *
        (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ) b₁ b₂ = 0 := by
    rw [Matrix.sum_apply]
    refine Finset.sum_eq_zero fun q _ => ?_
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_zero fun p _ => ?_
    rw [Matrix.mul_apply]
    have h0 : ∑ r : B × E,
        (if b₁ = b₀ ∧ r = q.1 then (1 : ℂ) else 0) *
          (ρ.prod (DensityState.basisState e₀)).mat r p = 0 := by
      refine Finset.sum_eq_zero fun r _ => ?_
      by_cases hr : b₁ = b₀ ∧ r = q.1
      · rcases hr with ⟨_, rfl⟩
        simp [DensityState.prod, DensityState.basisState, DensityState.pure,
          Matrix.vecMulVec_apply, Pi.single_eq_of_ne q.2]
      · simp [hr]
    simp only [Matrix.of_apply]
    rw [h0, zero_mul]
  rw [h1, h2, add_zero]

/-- Isometric sector factorization of `bistochasticDeph B E` through `B`. -/
def bistochasticDephSector (B E : Type) [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E] :
    IsometricSectorFactorization (bistochasticDeph B E) B where
  pi := sliceProj (B := B)
  iota := fun e => (sliceProj (B := B) e)ᴴ
  kraus_eq := fun _ => rfl
  iota_isometry := fun e => by
    rw [Matrix.conjTranspose_conjTranspose]
    exact sliceProj_mul_conjTranspose e

/-- **POSITIVE STRUCTURAL EQUALITY I (`id_B ⊗ Δ_E`)**:
For every nonempty finite `B` (`d = |B|`) and `E` (`k = |E|`), the degradable bistochastic
channel `U_{deph, B, E} = id_B ⊗ Δ_E` satisfies `R = Q = Q̂ = log₂ |B|`. -/
theorem equality_bistochasticDeph [Nonempty B] [Nonempty E] :
    resolvabilityRate (bistochasticDeph B E) = Real.logb 2 (Fintype.card B : ℝ) ∧
    weakQuantumCapacity (bistochasticDeph B E) = Real.logb 2 (Fintype.card B : ℝ) ∧
    strongConverseQuantumCapacity (bistochasticDeph B E) = Real.logb 2 (Fintype.card B : ℝ) ∧
    ResolvabilityEqualsCapacity (bistochasticDeph B E) := by
  let d : ℕ := Fintype.card B
  have hd_pos_nat : 0 < d := Fintype.card_pos
  have hd_pos : (0 : ℝ) < (d : ℝ) := Nat.cast_pos.mpr hd_pos_nat
  let e₀_base : E := Classical.arbitrary E
  obtain ⟨hQ, hQhat⟩ := capacities_eq_logb_of_retract_and_sector (bistochasticDeph B E)
    (ancillaEmbed B e₀_base) (partialTraceChannel B E)
    (fun X => by
      simp only [CPTPMap.comp_apply]
      have hfix : (bistochasticDeph B E).apply ((ancillaEmbed B e₀_base).apply X) =
          (ancillaEmbed B e₀_base).apply X := by
        ext ⟨b₁, e₁⟩ ⟨b₂, e₂⟩
        rw [bistochasticDeph_apply_entry]
        by_cases he : e₁ = e₂
        · subst he; simp
        · simp only [he, ↓reduceIte]
          unfold ancillaEmbed CPTPMap.apply
          dsimp only
          rw [Finset.univ_unique (α := Unit), Finset.sum_singleton]
          simp only [Matrix.conjTranspose_conjTranspose, Matrix.mul_apply]
          refine (Finset.sum_eq_zero fun b _ => ?_).symm
          by_cases he2 : e₂ = e₀_base
          · subst he2
            have h0 : ∑ b' : B, (sliceProj (B := B) e₀_base)ᴴ (b₁, e₁) b' * X b' b = 0 := by
              refine Finset.sum_eq_zero fun b' _ => ?_
              have hne : (b₁, e₁) ≠ (b', e₀_base) := fun h => he (Prod.mk.inj h).2
              simp [sliceProj, Matrix.conjTranspose_apply, hne]
            rw [h0, zero_mul]
          · have hne : (b₂, e₂) ≠ (b, e₀_base) := fun h => he2 (Prod.mk.inj h).2
            simp [sliceProj, hne]
      rw [hfix]
      have hpt := partialTrace_comp_ancillaEmbed (B := B) e₀_base X
      rwa [CPTPMap.comp_apply] at hpt)
    (bistochasticDephSector B E)
  have hR : resolvabilityRate (bistochasticDeph B E) = Real.logb 2 (d : ℝ) := by
    refine resolvabilityRate_eq_of_Ioo (bistochasticDeph B E) _ ?_
    rintro ε ⟨hε0, hε1⟩
    by_cases hd1 : d = 1
    · have hlog0 : Real.logb 2 (d : ℝ) = 0 := by simp [hd1]
      rw [hlog0]
      have hwc0 : ∀ n : ℕ, 1 ≤ n → worstCaseR0 (bistochasticDeph B E) n ε = 0 := by
        intro n hn
        apply le_antisymm
        · let σ₀ := DensityState.maximallyMixed (Fin n → B × E)
          refine csSup_le ⟨_, ⟨σ₀, rfl⟩⟩ ?_
          rintro _ ⟨σ, rfl⟩
          refine R0_eps_le_of_achievable (bistochasticDeph B E) hn ?_
          let σ_prod : DensityState ((Fin n → B) × (Fin n → E)) :=
            σ.reindex (prodPiEquiv B E n)
          obtain ⟨ω_hat, hω_eq, hω_rank⟩ :=
            exists_rank_card_preimage_bistochasticDeph σ_prod
          let σ_hat : DensityState (Fin n → B × E) :=
            ω_hat.reindex (prodPiEquiv B E n).symm
          have hout_eq : ((bistochasticDeph B E).tensorPow n).mapState σ_hat =
              ((bistochasticDeph B E).tensorPow n).mapState σ := by
            ext x y
            change ((bistochasticDeph B E).tensorPow n).apply σ_hat.mat x y =
              ((bistochasticDeph B E).tensorPow n).apply σ.mat x y
            rw [bistochasticDeph_tensorPow_apply, bistochasticDeph_tensorPow_apply]
            have hentry := congrFun (congrFun (congrArg DensityState.mat hω_eq)
              (prodPiEquiv B E n x)) (prodPiEquiv B E n y)
            change (bistochasticDeph (Fin n → B) (Fin n → E)).apply ω_hat.mat
                (prodPiEquiv B E n x) (prodPiEquiv B E n y) =
              (bistochasticDeph (Fin n → B) (Fin n → E)).apply σ_prod.mat
                (prodPiEquiv B E n x) (prodPiEquiv B E n y) at hentry
            rw [bistochasticDeph_apply_entry, bistochasticDeph_apply_entry,
              show ((prodPiEquiv B E n) x).2 = (fun j => (x j).2) from rfl,
              show ((prodPiEquiv B E n) y).2 = (fun j => (y j).2) from rfl] at hentry
            simpa [σ_hat, σ_prod, DensityState.reindex, Matrix.submatrix_apply] using hentry
          have hcard1 : Fintype.card (Fin n → B) = 1 := by simp [d, hd1]
          refine ⟨σ_hat, ?_, ?_⟩
          · rw [DensityState.rank_reindex, mul_zero, Real.rpow_zero]
            rw [hcard1] at hω_rank
            exact_mod_cast hω_rank
          · rw [hout_eq, traceDist_self]; exact hε0.le
        · exact worstCaseR0_nonneg (bistochasticDeph B E) hn hε0.le
      have htend0 : Tendsto (fun n : ℕ => worstCaseR0 (bistochasticDeph B E) n ε)
          atTop (𝓝 0) := by
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_ge_atTop 1] with n hn using (hwc0 n hn).symm
      exact htend0.limsup_eq
    · -- `d ≥ 2`: use `sectorPinchReset` converse for `n` large enough that `(1 - ε) d^n > 1`
      have hd_ge2 : 2 ≤ d := by omega
      have h1sub_pos : 0 < 1 - ε := by linarith
      obtain ⟨N₀, hN₀⟩ := exists_nat_gt (2 / (1 - ε))
      let N₁ : ℕ := max 1 N₀
      let c₁ : ℝ := -(Real.logb 2 ((1 - ε) / 2))
      have hc_pos : 0 < (1 - ε) / 2 := by positivity
      have hlow : Tendsto (fun n : ℕ => Real.logb 2 (d : ℝ) - c₁ / (n : ℝ))
          atTop (𝓝 (Real.logb 2 (d : ℝ))) := by
        simpa using tendsto_const_nhds.sub (tendsto_const_div_nat_zero c₁)
      have htend : Tendsto (fun n : ℕ => worstCaseR0 (bistochasticDeph B E) n ε)
          atTop (𝓝 (Real.logb 2 (d : ℝ))) := by
        refine tendsto_of_tendsto_of_tendsto_of_le_of_le' hlow tendsto_const_nhds ?_ ?_
        · filter_upwards [eventually_ge_atTop N₁] with n hn_N1
          have hn : 1 ≤ n := le_trans (le_max_left 1 N₀) hn_N1
          have hn_N0 : N₀ ≤ n := le_trans (le_max_right 1 N₀) hn_N1
          have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
          have hcardBn : Fintype.card (Fin n → B) = d ^ n := by simp [d]
          have hdn_ge_n : n + 1 ≤ d ^ n := by
            calc n + 1 ≤ 2 ^ n := Nat.succ_le_of_lt (Nat.lt_two_pow_self)
              _ ≤ d ^ n := Nat.pow_le_pow_left hd_ge2 n
          have hdn_gt : 2 / (1 - ε) < (d : ℝ) ^ n := by
            have h1 : (N₀ : ℝ) ≤ (d : ℝ) ^ n := by exact_mod_cast (hn_N0.trans (by omega : n ≤ d ^ n))
            exact hN₀.trans_le h1
          let πB := DensityState.maximallyMixed (Fin n → B)
          let b₀ : Fin n → B := fun _ => Classical.arbitrary B
          let e₀ : Fin n → E := fun _ => e₀_base
          let σ_hard_prod : DensityState ((Fin n → B) × (Fin n → E)) :=
            πB.prod (DensityState.basisState e₀)
          let σ_hard : DensityState (Fin n → B × E) :=
            σ_hard_prod.reindex (prodPiEquiv B E n).symm
          have hR0_lb : Real.logb 2 (d : ℝ) - c₁ / (n : ℝ) ≤
              R0_eps (bistochasticDeph B E) n ε σ_hard := by
            refine le_csInf ⟨_, achievable_card_logb _ n hε0.le σ_hard⟩ ?_
            rintro R ⟨σ_hat, hrank_pow, hdist⟩
            let ω_out := (((bistochasticDeph B E).tensorPow n).mapState σ_hat).reindex
              (prodPiEquiv B E n)
            have hhard_out : (((bistochasticDeph B E).tensorPow n).mapState σ_hard).reindex
                (prodPiEquiv B E n) = σ_hard_prod := by
              ext ⟨x₁, s₁⟩ ⟨x₂, s₂⟩
              simp only [DensityState.reindex, Matrix.submatrix_apply]
              change ((bistochasticDeph B E).tensorPow n).apply σ_hard.mat
                ((prodPiEquiv B E n).symm (x₁, s₁)) ((prodPiEquiv B E n).symm (x₂, s₂)) =
                σ_hard_prod.mat (x₁, s₁) (x₂, s₂)
              rw [bistochasticDeph_tensorPow_apply]
              by_cases hs : s₁ = s₂
              · subst hs
                simp [σ_hard, DensityState.reindex, prodPiEquiv]
              · have hne : (fun j => (((prodPiEquiv B E n).symm (x₁, s₁)) j).2) ≠
                    (fun j => (((prodPiEquiv B E n).symm (x₂, s₂)) j).2) := hs
                simp only [hne, ↓reduceIte, σ_hard_prod, DensityState.prod,
                  DensityState.basisState, DensityState.pure, Matrix.of_apply,
                  Matrix.vecMulVec_apply]
                by_cases hs1 : s₁ = e₀
                · subst hs1; simp [Pi.single_eq_of_ne (Ne.symm hs)]
                · simp [Pi.single_eq_of_ne hs1]
            let τ : DensityState (Fin n → B) := (sectorPinchReset b₀ e₀).mapState ω_out
            have hdist_τ : traceDist τ.mat πB.mat ≤ ε := by
              have h1 := traceDist_cptp_le (sectorPinchReset b₀ e₀) ω_out σ_hard_prod
              rw [sectorPinchReset_on_ancilla b₀ e₀ πB] at h1
              have h2 : traceDist ω_out.mat σ_hard_prod.mat =
                  traceDist (((bistochasticDeph B E).tensorPow n).mapState σ_hat).mat
                    (((bistochasticDeph B E).tensorPow n).mapState σ_hard).mat := by
                rw [← hhard_out]
                exact traceDist_reindex (prodPiEquiv B E n) _ _
              exact h1.trans (h2.trans_le hdist)
            have hhel := traceDist_maximallyMixed_ge τ
            have htr_sym : traceDist πB.mat τ.mat ≤ traceDist τ.mat πB.mat := by
              have h1 : (πB.mat - τ.mat).IsHermitian := πB.isHermitian.sub τ.isHermitian
              have h1_tr : (πB.mat - τ.mat).trace = 0 := by
                rw [Matrix.trace_sub, πB.trace_eq_one, τ.trace_eq_one, sub_self]
              have h2 : (τ.mat - πB.mat).IsHermitian := τ.isHermitian.sub πB.isHermitian
              have h2_tr : (τ.mat - πB.mat).trace = 0 := by
                rw [Matrix.trace_sub, τ.trace_eq_one, πB.trace_eq_one, sub_self]
              obtain ⟨P, hP0, hP1, hPatt⟩ :=
                exists_proj_attaining_half_traceNormHerm h1 h1_tr
              have hQ := re_trace_effect_mul_le_half_traceNormHerm h2 h2_tr hP1
                (by simpa using hP0)
              have heq_tr : (((1 - P) * (τ.mat - πB.mat)).trace).re =
                  ((P * (πB.mat - τ.mat)).trace).re := by
                have hexp : (1 - P) * (τ.mat - πB.mat) =
                    (τ.mat - πB.mat) + P * (πB.mat - τ.mat) := by
                  simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul]; abel
                rw [hexp, Matrix.trace_add, h2_tr, zero_add]
              unfold traceDist
              linarith
            have h1_sub_le : 1 - (τ.rank : ℝ) / ((d : ℝ) ^ n) ≤ ε := by
              have hcard_cast : (Fintype.card (Fin n → B) : ℝ) = (d : ℝ) ^ n := by
                exact_mod_cast hcardBn
              rw [hcard_cast] at hhel
              exact hhel.trans (htr_sym.trans hdist_τ)
            have hdn_pos : 0 < (d : ℝ) ^ n := pow_pos hd_pos n
            have hτ_ge : (1 - ε) * ((d : ℝ) ^ n) ≤ (τ.rank : ℝ) := by
              have hm := mul_le_mul_of_nonneg_right h1_sub_le hdn_pos.le
              have hdiv : (1 - (τ.rank : ℝ) / ((d : ℝ) ^ n)) * ((d : ℝ) ^ n) =
                  (d : ℝ) ^ n - (τ.rank : ℝ) := by field_simp [hdn_pos.ne']
              linarith
            -- Bound `(sectorPinchReset b₀ e₀).mapState ω_out` directly via block `e₀` of `σ_hat`!
            have hblock_eq : sliceProj e₀ * ω_out.mat * (sliceProj e₀)ᴴ =
                sliceProj e₀ * (σ_hat.reindex (prodPiEquiv B E n)).mat * (sliceProj e₀)ᴴ := by
              ext y₁ y₂
              rw [Matrix.mul_apply, Finset.sum_eq_single (y₂, e₀),
                Matrix.mul_apply, Finset.sum_eq_single (y₁, e₀)]
              · rw [Matrix.mul_apply, Finset.sum_eq_single (y₂, e₀),
                  Matrix.mul_apply, Finset.sum_eq_single (y₁, e₀)]
                · simp only [ω_out, DensityState.reindex, Matrix.submatrix_apply]
                  change sliceProj e₀ y₁ (y₁, e₀) *
                    (((bistochasticDeph B E).tensorPow n).apply σ_hat.mat
                      ((prodPiEquiv B E n).symm (y₁, e₀))
                      ((prodPiEquiv B E n).symm (y₂, e₀))) *
                    (sliceProj e₀)ᴴ (y₂, e₀) y₂ = _
                  rw [bistochasticDeph_tensorPow_apply]
                  simp [prodPiEquiv]
                · intro p _ hp; simp [sliceProj, hp]
                · intro h; exact absurd (Finset.mem_univ _) h
                · intro p _ hp; simp [sliceProj, Matrix.conjTranspose_apply, hp]
                · intro h; exact absurd (Finset.mem_univ _) h
              · intro p _ hp; simp [sliceProj, hp]
              · intro h; exact absurd (Finset.mem_univ _) h
              · intro p _ hp; simp [sliceProj, Matrix.conjTranspose_apply, hp]
              · intro h; exact absurd (Finset.mem_univ _) h
            have hτ_rank_le : τ.rank ≤ σ_hat.rank + 1 := by
              dsimp only [τ]
              unfold DensityState.rank CPTPMap.mapState sectorPinchReset CPTPMap.apply
              dsimp only
              rw [Fintype.sum_option, hblock_eq]
              have hmain : (sliceProj e₀ * (σ_hat.reindex (prodPiEquiv B E n)).mat *
                  (sliceProj e₀)ᴴ).rank ≤ σ_hat.rank := by
                calc (sliceProj e₀ * (σ_hat.reindex (prodPiEquiv B E n)).mat *
                      (sliceProj e₀)ᴴ).rank
                    ≤ (σ_hat.reindex (prodPiEquiv B E n)).rank :=
                      (Matrix.rank_mul_le_left _ _).trans (Matrix.rank_mul_le_right _ _)
                  _ = σ_hat.rank := DensityState.rank_reindex _ _
              let csum : ℂ := ∑ q : {p : (Fin n → B) × (Fin n → E) // p.2 ≠ e₀},
                ω_out.mat q.1 q.1
              have hrest_eq : (∑ q : {p : (Fin n → B) × (Fin n → E) // p.2 ≠ e₀},
                  (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω_out.mat *
                    (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ) =
                  Matrix.vecMulVec (Pi.single b₀ csum) (Pi.single b₀ 1) := by
                ext y₁ y₂
                rw [Matrix.sum_apply, Matrix.vecMulVec_apply]
                have hq : ∀ q : {p : (Fin n → B) × (Fin n → E) // p.2 ≠ e₀},
                    ((Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω_out.mat *
                      (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ) y₁ y₂ =
                    if y₁ = b₀ ∧ y₂ = b₀ then ω_out.mat q.1 q.1 else 0 := by
                  intro q
                  rw [Matrix.mul_apply, Finset.sum_eq_single q.1]
                  · rw [Matrix.mul_apply, Finset.sum_eq_single q.1]
                    · by_cases hy1 : y₁ = b₀ <;> by_cases hy2 : y₂ = b₀ <;>
                        simp [Matrix.conjTranspose_apply, hy1, hy2]
                    · intro p _ hp; simp [hp]
                    · intro h; exact absurd (Finset.mem_univ _) h
                  · intro p _ hp; simp [Matrix.conjTranspose_apply, hp]
                  · intro h; exact absurd (Finset.mem_univ _) h
                simp_rw [hq]
                by_cases hy : y₁ = b₀ ∧ y₂ = b₀
                · rcases hy with ⟨rfl, rfl⟩; simp [csum]
                · simp only [hy, ↓reduceIte, Finset.sum_const_zero]
                  by_cases hy1 : y₁ = b₀
                  · subst hy1
                    have hy2 : y₂ ≠ b₀ := fun h => hy ⟨rfl, h⟩
                    simp [Pi.single_eq_of_ne hy2]
                  · simp [Pi.single_eq_of_ne hy1]
              have hrest : (∑ q : {p : (Fin n → B) × (Fin n → E) // p.2 ≠ e₀},
                  (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0) * ω_out.mat *
                    (Matrix.of fun b p => if b = b₀ ∧ p = q.1 then (1 : ℂ) else 0)ᴴ).rank ≤ 1 := by
                rw [hrest_eq]; exact Matrix.rank_vecMulVec_le _ _
              exact (rank_add_le _ _).trans (Nat.add_le_add hmain hrest)
            have h2_lt : (2 : ℝ) < (1 - ε) * ((d : ℝ) ^ n) :=
              (div_lt_iff₀' h1sub_pos).mp hdn_gt
            have hpow_ge : ((1 - ε) / 2) * ((d : ℝ) ^ n) ≤ (2 : ℝ) ^ ((n : ℝ) * R) := by
              have h1 : (τ.rank : ℝ) ≤ (σ_hat.rank : ℝ) + 1 := by exact_mod_cast hτ_rank_le
              have h2 : ((1 - ε) / 2) * ((d : ℝ) ^ n) + 1 ≤ (1 - ε) * ((d : ℝ) ^ n) := by
                linarith
              linarith
            have hlhs_pos : 0 < ((1 - ε) / 2) * ((d : ℝ) ^ n) := mul_pos hc_pos hdn_pos
            have hlog := (Real.logb_le_iff_le_rpow (by norm_num) hlhs_pos).mpr hpow_ge
            rw [Real.logb_mul hc_pos.ne' hdn_pos.ne', Real.logb_pow] at hlog
            have hdiv := div_le_div_of_nonneg_right hlog hn_pos.le
            have hrew1 : (Real.logb 2 ((1 - ε) / 2) + (n : ℝ) * Real.logb 2 (d : ℝ)) /
                (n : ℝ) = Real.logb 2 (d : ℝ) - c₁ / (n : ℝ) := by
              dsimp only [c₁]; field_simp [hn_pos.ne']; ring
            have hrew2 : ((n : ℝ) * R) / (n : ℝ) = R := mul_div_cancel_left₀ R hn_pos.ne'
            rwa [hrew1, hrew2] at hdiv
          exact hR0_lb.trans
            (le_csSup (bddAbove_range_R0_eps (bistochasticDeph B E) hn hε0.le) ⟨σ_hard, rfl⟩)
        · filter_upwards [eventually_ge_atTop 1] with n hn
          let σ₀ := DensityState.maximallyMixed (Fin n → B × E)
          refine csSup_le ⟨_, ⟨σ₀, rfl⟩⟩ ?_
          rintro _ ⟨σ, rfl⟩
          refine R0_eps_le_of_achievable (bistochasticDeph B E) hn ?_
          let σ_prod : DensityState ((Fin n → B) × (Fin n → E)) :=
            σ.reindex (prodPiEquiv B E n)
          obtain ⟨ω_hat, hω_eq, hω_rank⟩ :=
            exists_rank_card_preimage_bistochasticDeph σ_prod
          let σ_hat : DensityState (Fin n → B × E) :=
            ω_hat.reindex (prodPiEquiv B E n).symm
          have hout_eq : ((bistochasticDeph B E).tensorPow n).mapState σ_hat =
              ((bistochasticDeph B E).tensorPow n).mapState σ := by
            ext x y
            change ((bistochasticDeph B E).tensorPow n).apply σ_hat.mat x y =
              ((bistochasticDeph B E).tensorPow n).apply σ.mat x y
            rw [bistochasticDeph_tensorPow_apply, bistochasticDeph_tensorPow_apply]
            have hentry := congrFun (congrFun (congrArg DensityState.mat hω_eq)
              (prodPiEquiv B E n x)) (prodPiEquiv B E n y)
            change (bistochasticDeph (Fin n → B) (Fin n → E)).apply ω_hat.mat
                (prodPiEquiv B E n x) (prodPiEquiv B E n y) =
              (bistochasticDeph (Fin n → B) (Fin n → E)).apply σ_prod.mat
                (prodPiEquiv B E n x) (prodPiEquiv B E n y) at hentry
            rw [bistochasticDeph_apply_entry, bistochasticDeph_apply_entry,
              show ((prodPiEquiv B E n) x).2 = (fun j => (x j).2) from rfl,
              show ((prodPiEquiv B E n) y).2 = (fun j => (y j).2) from rfl] at hentry
            simpa [σ_hat, σ_prod, DensityState.reindex, Matrix.submatrix_apply] using hentry
          have hcardBn : Fintype.card (Fin n → B) = d ^ n := by simp [d]
          have hrpow : (2 : ℝ) ^ ((n : ℝ) * Real.logb 2 (d : ℝ)) = (d : ℝ) ^ n := by
            rw [mul_comm, Real.rpow_mul (by norm_num),
              Real.rpow_logb (by norm_num) (by norm_num) hd_pos, Real.rpow_natCast]
          refine ⟨σ_hat, ?_, ?_⟩
          · rw [DensityState.rank_reindex, hrpow]
            rw [hcardBn] at hω_rank
            exact_mod_cast hω_rank
          · rw [hout_eq, traceDist_self]; exact hε0.le
      exact htend.limsup_eq
  refine ⟨hR, hQ, hQhat, hR.trans hQ.symm⟩

/-- Concrete `Unit × E ≃ E` equivalence in `Type`. -/
def unitProdEquiv (E : Type) : Unit × E ≃ E where
  toFun := fun p => p.2
  invFun := fun e => ((), e)
  left_inv := fun ⟨(), _⟩ => rfl
  right_inv := fun _ => rfl

/-- Concrete `A × Unit ≃ A` equivalence in `Type`. -/
def prodUnitEquiv (A : Type) : A × Unit ≃ A where
  toFun := fun p => p.1
  invFun := fun a => (a, ())
  left_inv := fun ⟨_, ()⟩ => rfl
  right_inv := fun _ => rfl

/-- Complete dephasing channel `Δ_E(X) = ∑_{e : E} |e⟩⟨e| X |e⟩⟨e|` on `E`. -/
def completeDephasing (E : Type) [Fintype E] [DecidableEq E] : CPTPMap E E :=
  (CPTPMap.ofEquiv (unitProdEquiv E)).comp
    ((bistochasticDeph Unit E).comp (CPTPMap.ofEquiv (unitProdEquiv E).symm))

lemma completeDephasing_apply_entry (X : Matrix E E ℂ) (e₁ e₂ : E) :
    (completeDephasing E).apply X e₁ e₂ = if e₁ = e₂ then X e₁ e₂ else 0 := by
  unfold completeDephasing
  simp only [CPTPMap.comp_apply, CPTPMap.ofEquiv_apply, Matrix.submatrix_apply]
  rw [bistochasticDeph_apply_entry]
  rfl

/-- Isometric sector factorization of `completeDephasing E` through `Unit` (`|Unit| = 1`). -/
def completeDephasingSector (E : Type) [Fintype E] [DecidableEq E] :
    IsometricSectorFactorization (completeDephasing E) Unit where
  pi := fun p => let e₀ : E := p.2.1; Matrix.of fun _ e => if e = e₀ then (1 : ℂ) else 0
  iota := fun p => let e₀ : E := p.2.1; Matrix.of fun e _ => if e = e₀ then (1 : ℂ) else 0
  kraus_eq := by
    rintro ⟨(_ : Unit), (e₀ : E), (_ : Unit)⟩
    ext e₁ e₂
    rw [Matrix.mul_apply, Finset.sum_eq_single ()]
    · simp only [completeDephasing, CPTPMap.comp, CPTPMap.ofEquiv, bistochasticDeph,
        Matrix.mul_apply, Matrix.of_apply, Finset.univ_unique (α := Unit), Finset.sum_singleton]
      rw [Finset.sum_eq_single ((), e₁)]
      · rw [Finset.sum_eq_single ((), e₂)]
        · dsimp only [sliceProj, Matrix.conjTranspose_apply, Matrix.of_apply, unitProdEquiv]
          by_cases h1 : e₁ = e₀ <;> by_cases h2 : e₂ = e₀ <;> simp [h1, h2]
        · intro q _ hq
          simp [unitProdEquiv, hq.symm]
        · intro h; exact absurd (Finset.mem_univ _) h
      · intro q _ hq
        have hne : q.2 ≠ e₁ := fun h => hq (Prod.ext (Subsingleton.elim _ _) h)
        simp [unitProdEquiv, hne]
      · intro h; exact absurd (Finset.mem_univ _) h
    · intro u _ hu; exact absurd (Subsingleton.elim u ()) hu
    · intro h; exact absurd (Finset.mem_univ _) h
  iota_isometry := by
    rintro ⟨(_ : Unit), (e₀ : E), (_ : Unit)⟩
    ext u₁ u₂
    cases u₁; cases u₂
    dsimp only
    rw [Matrix.mul_apply, Finset.sum_eq_single e₀]
    · simp [Matrix.conjTranspose_apply]
    · intro e _ he; simp [Matrix.conjTranspose_apply, he]
    · intro h; exact absurd (Finset.mem_univ e₀) h

/-- **POSITIVE STRUCTURAL EQUALITY II (Complete Dephasing `Δ_E`)**:
For every nonempty finite `E`, complete dephasing `Δ_E` satisfies
`R(Δ_E) = Q(Δ_E) = Q̂(Δ_E) = 0` (even though classical capacity is `log₂ |E|`). -/
theorem equality_completeDephasing [Nonempty E] :
    resolvabilityRate (completeDephasing E) = 0 ∧
    weakQuantumCapacity (completeDephasing E) = 0 ∧
    strongConverseQuantumCapacity (completeDephasing E) = 0 ∧
    ResolvabilityEqualsCapacity (completeDephasing E) := by
  have hR : resolvabilityRate (completeDephasing E) = 0 := by
    unfold completeDephasing
    rw [resolvabilityRate_conj_equiv, (equality_bistochasticDeph (B := Unit) (E := E)).1]
    simp
  let e₀ : E := Classical.arbitrary E
  let E₁ : CPTPMap Unit E :=
    { ι := Unit
      kraus := fun _ => Matrix.of fun e _ => if e = e₀ then 1 else 0
      trace_preserving := by
        simp only [Finset.univ_unique, Finset.sum_singleton]
        ext u₁ u₂; cases u₁; cases u₂
        rw [Matrix.mul_apply, Finset.sum_eq_single e₀]
        · simp [Matrix.conjTranspose_apply]
        · intro e _ he; simp [Matrix.conjTranspose_apply, he]
        · intro h; exact absurd (Finset.mem_univ e₀) h }
  let D₁ : CPTPMap E Unit :=
    { ι := E
      kraus := fun e => Matrix.of fun _ e' => if e' = e then 1 else 0
      trace_preserving := by
        ext e₁ e₂
        rw [Matrix.sum_apply, Finset.sum_eq_single e₁]
        · rw [Matrix.mul_apply, Finset.sum_eq_single ()]
          · by_cases h : e₁ = e₂ <;> simp [Matrix.conjTranspose_apply, Matrix.one_apply, h, Ne.symm]
          · intro u _ hu; exact absurd (Subsingleton.elim u ()) hu
          · intro h; exact absurd (Finset.mem_univ _) h
        · intro e _ he
          rw [Matrix.mul_apply]
          refine Finset.sum_eq_zero fun _ _ => ?_
          simp [Matrix.conjTranspose_apply, Ne.symm he]
        · intro h; exact absurd (Finset.mem_univ e₁) h }
  obtain ⟨hQ, hQhat⟩ := capacities_eq_logb_of_retract_and_sector (completeDephasing E) E₁ D₁
    (fun X => by
      ext u₁ u₂; cases u₁; cases u₂
      have htr := ((D₁.comp ((completeDephasing E).comp E₁))).trace_apply X
      simpa [Matrix.trace, Finset.univ_unique] using htr)
    (completeDephasingSector E)
  simp only [Fintype.card_unique, Nat.cast_one, Real.logb_one] at hQ hQhat
  exact ⟨hR, hQ, hQhat, hR.trans hQ.symm⟩

/-- Isometric quantum channel `V_chan(X) = V * X * Vᴴ` for any isometry `Vᴴ * V = 1`. -/
def isometricChannel {A B : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (V : Matrix B A ℂ) (hV : Vᴴ * V = 1) : CPTPMap A B where
  ι := Unit
  kraus := fun _ => V
  trace_preserving := by simp [Finset.univ_unique, hV]

/-- CPTP left inverse of an isometric channel `V` (`Vᴴ * V = 1`), resetting `(1 - V * Vᴴ)` to `a₀`. -/
def isometricLeftInverse {A B : Type} [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]
    (V : Matrix B A ℂ) (hV : Vᴴ * V = 1) (a₀ : A) : CPTPMap B A where
  ι := Option B
  kraus := fun idx => match idx with
    | none => Vᴴ
    | some b => Matrix.of fun a b' => if a = a₀ then ((1 : Matrix B B ℂ) - V * Vᴴ) b b' else 0
  trace_preserving := by
    rw [Fintype.sum_option, Matrix.conjTranspose_conjTranspose]
    let P : Matrix B B ℂ := 1 - V * Vᴴ
    have hPh : Pᴴ = P := by
      simp [P, Matrix.conjTranspose_sub, Matrix.conjTranspose_mul]
    have hP2 : Pᴴ * P = P := by
      rw [hPh]
      dsimp only [P]
      simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.one_mul, Matrix.mul_one]
      have hVV : (V * Vᴴ) * (V * Vᴴ) = V * Vᴴ := by
        calc (V * Vᴴ) * (V * Vᴴ) = V * (Vᴴ * V) * Vᴴ := by simp only [Matrix.mul_assoc]
          _ = V * Vᴴ := by rw [hV, Matrix.mul_one]
      rw [hVV]; abel
    have hsum : ∑ b : B,
        (Matrix.of fun a b' => if a = a₀ then P b b' else 0)ᴴ *
          (Matrix.of fun a b' => if a = a₀ then P b b' else 0) = P := by
      conv_rhs => rw [← hP2]
      ext b₁ b₂
      rw [Matrix.sum_apply, Matrix.mul_apply]
      refine Finset.sum_congr rfl fun b _ => ?_
      rw [Matrix.mul_apply, Finset.sum_eq_single a₀]
      · simp [Matrix.conjTranspose_apply]
      · intro a _ ha; simp [Matrix.conjTranspose_apply, ha]
      · intro h; exact absurd (Finset.mem_univ a₀) h
    change V * Vᴴ + ∑ b : B,
      (Matrix.of fun a b' => if a = a₀ then P b b' else 0)ᴴ *
        (Matrix.of fun a b' => if a = a₀ then P b b' else 0) = 1
    rw [hsum]
    dsimp only [P]; abel

lemma isometricLeftInverse_comp {A B : Type} [Fintype A] [DecidableEq A]
    [Fintype B] [DecidableEq B] (V : Matrix B A ℂ) (hV : Vᴴ * V = 1) (a₀ : A)
    (X : Matrix A A ℂ) :
    ((isometricLeftInverse V hV a₀).comp (isometricChannel V hV)).apply X = X := by
  rw [CPTPMap.comp_apply]
  unfold isometricLeftInverse isometricChannel CPTPMap.apply
  dsimp only
  rw [Finset.univ_unique (α := Unit), Finset.sum_singleton, Fintype.sum_option]
  dsimp only
  have hmain : Vᴴ * (V * X * Vᴴ) * (Vᴴ)ᴴ = X := by
    rw [Matrix.conjTranspose_conjTranspose]
    calc Vᴴ * (V * X * Vᴴ) * V = (Vᴴ * V) * X * (Vᴴ * V) := by simp only [Matrix.mul_assoc]
      _ = X := by rw [hV, Matrix.one_mul, Matrix.mul_one]
  let P : Matrix B B ℂ := (1 : Matrix B B ℂ) - V * Vᴴ
  have hPV : ∀ b : B,
      (Matrix.of fun a b' => if a = a₀ then P b b' else 0) * V = 0 := by
    intro b
    have h0 : P * V = 0 := by
      dsimp only [P]
      rw [Matrix.sub_mul, Matrix.one_mul, Matrix.mul_assoc, hV, Matrix.mul_one, sub_self]
    ext a a'
    rw [Matrix.mul_apply]
    by_cases ha : a = a₀
    · subst ha
      simp only [Matrix.of_apply, ↓reduceIte, Matrix.zero_apply]
      exact congrFun (congrFun h0 b) a'
    · simp [ha]
  have hrest : ∑ b : B,
      (Matrix.of fun a b' => if a = a₀ then P b b' else 0) * (V * X * Vᴴ) *
        (Matrix.of fun a b' => if a = a₀ then P b b' else 0)ᴴ = 0 := by
    refine Finset.sum_eq_zero fun b _ => ?_
    calc (Matrix.of fun a b' => if a = a₀ then P b b' else 0) * (V * X * Vᴴ) *
          (Matrix.of fun a b' => if a = a₀ then P b b' else 0)ᴴ
        = ((Matrix.of fun a b' => if a = a₀ then P b b' else 0) * V) * X * Vᴴ *
          (Matrix.of fun a b' => if a = a₀ then P b b' else 0)ᴴ := by
          simp only [Matrix.mul_assoc]
      _ = 0 := by rw [hPV b, Matrix.zero_mul, Matrix.zero_mul, Matrix.zero_mul]
  rw [hmain, hrest, add_zero]

/-- **POSITIVE STRUCTURAL EQUALITY III (Isometric Quantum Channels)**:
For every isometric channel `V_chan(ρ) = V * ρ * Vᴴ` (`V : A → B`, `Vᴴ * V = 1`, `[Nonempty A]`),
`R(V_chan) = Q(V_chan) = Q̂(V_chan) = log₂ |A|`. -/
theorem equality_isometricChannel {A B : Type} [Fintype A] [DecidableEq A] [Nonempty A]
    [Fintype B] [DecidableEq B] (V : Matrix B A ℂ) (hV : Vᴴ * V = 1) :
    resolvabilityRate (isometricChannel V hV) = Real.logb 2 (Fintype.card A : ℝ) ∧
    weakQuantumCapacity (isometricChannel V hV) = Real.logb 2 (Fintype.card A : ℝ) ∧
    strongConverseQuantumCapacity (isometricChannel V hV) = Real.logb 2 (Fintype.card A : ℝ) ∧
    ResolvabilityEqualsCapacity (isometricChannel V hV) := by
  let a₀ : A := Classical.arbitrary A
  let F : IsometricSectorFactorization (isometricChannel V hV) A :=
    { pi := fun _ => 1
      iota := fun _ => V
      kraus_eq := fun _ => (Matrix.mul_one V).symm
      iota_isometry := fun _ => hV }
  obtain ⟨hQ, hQhat⟩ := capacities_eq_logb_of_retract_and_sector (isometricChannel V hV)
    (CPTPMap.id A) (isometricLeftInverse V hV a₀)
    (fun X => by
      have h := isometricLeftInverse_comp V hV a₀ X
      simpa [CPTPMap.comp_apply] using h)
    F
  have hR_id : resolvabilityRate (CPTPMap.id A) = Real.logb 2 (Fintype.card A : ℝ) := by
    let idConj := (CPTPMap.ofEquiv (prodUnitEquiv A)).comp
      ((bistochasticDeph A Unit).comp (CPTPMap.ofEquiv (prodUnitEquiv A).symm))
    have hid_eq : resolvabilityRate (CPTPMap.id A) = resolvabilityRate idConj := by
      refine resolvabilityRate_eq_of_mutual_postproc (CPTPMap.id A) idConj idConj (CPTPMap.id A) ?_ ?_
      · intro X
        simp only [CPTPMap.comp_apply, CPTPMap.id_apply]
      · intro X
        simp only [CPTPMap.comp_apply, CPTPMap.id_apply, idConj, CPTPMap.ofEquiv_apply]
        ext a₁ a₂
        simp only [Matrix.submatrix_apply]
        rw [bistochasticDeph_apply_entry]
        rfl
    rw [hid_eq, resolvabilityRate_conj_equiv, (equality_bistochasticDeph (B := A) (E := Unit)).1]
  have hR : resolvabilityRate (isometricChannel V hV) = Real.logb 2 (Fintype.card A : ℝ) := by
    rw [← hR_id]
    exact resolvabilityRate_eq_of_mutual_postproc (isometricChannel V hV) (CPTPMap.id A)
      (isometricLeftInverse V hV a₀) (isometricChannel V hV)
      (fun X => by rw [isometricLeftInverse_comp, CPTPMap.id_apply])
      (fun X => by simp [CPTPMap.comp_apply])
  exact ⟨hR, hQ, hQhat, hR.trans hQ.symm⟩

end PositiveEqualityClasses

/-! ## Section 8: Structural Fiber Mechanisms & Single-Channel Multi-Letter Superadditivity -/

section StructuralMechanisms

/-- **Linearly Injective Singleton-Fibre Mechanism**:
If a CPTP channel `N : A → B` has trivial linear kernel (`LinearMap.ker N.toLinearMap = ⊥`),
then every output density state `N(σ)` has a unique density-state preimage `{σ}`. -/
theorem injective_preimage_unique {A B : Type} [Fintype A] [DecidableEq A]
    [Fintype B] [DecidableEq B] (N : CPTPMap A B)
    (hinj : LinearMap.ker N.toLinearMap = ⊥)
    (ω σ : DensityState A) (hfib : N.mapState ω = N.mapState σ) :
    ω = σ := by
  have hlin : N.toLinearMap ω.mat = N.toLinearMap σ.mat :=
    congrArg DensityState.mat hfib
  exact DensityState.ext ((LinearMap.ker_eq_bot.mp hinj) hlin)

/-- **Degradable Coherent-Information Fibre-Constancy Mechanism**:
If `N : A → B` is degradable (`N^c = T ∘ N`), then for ANY state entropy functional `S_B` on `B`
and `S_E` on `E`, the coherent information `I_c(ω, N) := S_B(N(ω)) - S_E(N^c(ω))` is constant on
every output fibre `{ω : N(ω) = ρ}`, collapsing worst-case preimage minimization `min_{ω ∈ S(ρ, N)} I_c`
to `I_c(σ, N)`. -/
theorem degradable_coherentInfo_constant_on_fibres {A B E : Type}
    [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B] [Fintype E] [DecidableEq E]
    (N : CPTPMap A B) (Nc : CPTPMap A E) (T : CPTPMap B E)
    (hdeg : ∀ ω : DensityState A, Nc.mapState ω = T.mapState (N.mapState ω))
    (S_B : DensityState B → ℝ) (S_E : DensityState E → ℝ)
    (ω₁ ω₂ : DensityState A) (hfib : N.mapState ω₁ = N.mapState ω₂) :
    S_B (N.mapState ω₁) - S_E (Nc.mapState ω₁) =
      S_B (N.mapState ω₂) - S_E (Nc.mapState ω₂) := by
  rw [hdeg ω₁, hdeg ω₂, hfib]

/-! ### Qutrit-to-Qubit Channel `M_{3→2}`: 1-Copy Pure Preimages vs. 2-Copy Even-Parity Rigidity -/

/-- Qutrit-to-qubit erasure-into-maximally-mixed channel
`M_{3→2}(σ) = P_{01} σ P_{01}ᴴ + σ_{2,2} (I_2 / 2)` on `Fin 3 → Fin 2`. -/
def m32Channel : CPTPMap (Fin 3) (Fin 2) where
  ι := Fin 3
  kraus := fun s => match s with
    | 0 => Matrix.of fun b a => if a.val = b.val then 1 else 0
    | 1 => Matrix.of fun b a => if b = 0 ∧ a = 2 then (1 : ℂ) / (Real.sqrt 2 : ℂ) else 0
    | 2 => Matrix.of fun b a => if b = 1 ∧ a = 2 then (1 : ℂ) / (Real.sqrt 2 : ℂ) else 0
  trace_preserving := by
    have hsq : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    have hc : star ((1 : ℂ) / ↑(Real.sqrt 2)) * ((1 : ℂ) / ↑(Real.sqrt 2)) = (1 / 2 : ℂ) := by
      have hne : (↑(Real.sqrt 2) : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num))
      simp only [Complex.star_def, map_div₀, map_one, Complex.conj_ofReal]
      field_simp [hne]
      rw [sq]; exact_mod_cast hsq.symm
    ext a₁ a₂
    rw [Matrix.sum_apply, Fin.sum_univ_three]
    simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply, Matrix.of_apply,
      Matrix.one_apply]
    fin_cases a₁ <;> fin_cases a₂ <;> simp [Fin.isValue]
    · have hne : (↑(Real.sqrt 2) : ℂ) ≠ 0 :=
        Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num))
      field_simp [hne]
      rw [sq]; norm_cast; push_cast; linarith [hsq]

lemma m32Channel_apply_entry (X : Matrix (Fin 3) (Fin 3) ℂ) (b₁ b₂ : Fin 2) :
    m32Channel.apply X b₁ b₂ =
      X b₁.castSucc b₂.castSucc + (if b₁ = b₂ then ((1 / 2 : ℂ) * X 2 2) else 0) := by
  have hsq : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
  have hc : ((1 : ℂ) / ↑(Real.sqrt 2)) * star ((1 : ℂ) / ↑(Real.sqrt 2)) = (1 / 2 : ℂ) := by
    have hne : (↑(Real.sqrt 2) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num))
    simp only [Complex.star_def, map_div₀, map_one, Complex.conj_ofReal]
    field_simp [hne]
    rw [sq]; exact_mod_cast hsq.symm
  unfold m32Channel CPTPMap.apply
  dsimp only
  rw [Matrix.sum_apply, Fin.sum_univ_three]
  simp only [Matrix.mul_apply, Fin.sum_univ_three, Matrix.conjTranspose_apply, Matrix.of_apply]
  have hne : (↑(Real.sqrt 2) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (Real.sqrt_ne_zero'.mpr (by norm_num))
  have hinv2 : (↑(Real.sqrt 2) : ℂ)⁻¹ * (↑(Real.sqrt 2) : ℂ)⁻¹ = (2 : ℂ)⁻¹ := by
    field_simp [hne]; rw [sq]; exact_mod_cast hsq.symm
  fin_cases b₁ <;> fin_cases b₂ <;> simp [Fin.isValue, Fin.castSucc_zero, Fin.castSucc_one]
  · linear_combination X 2 2 * hinv2
  · linear_combination X 2 2 * hinv2

/-- **1-Copy Pure-Preimage Existence for `M_{3→2}` (`I_cov^(1)(M_{3→2}) = 0`)**:
Every 1-qubit density state `ρ ∈ D(ℂ^2)` admits an exact **rank-1 pure** preimage
`σ_hat ∈ D(ℂ^3)` (`σ_hat.rank = 1`) such that `M_{3→2}(σ_hat) = ρ`. -/
theorem m32_single_copy_pure_preimage (ρ : DensityState (Fin 2)) :
    ∃ σ_hat : DensityState (Fin 3),
      m32Channel.mapState σ_hat = ρ ∧ σ_hat.rank = 1 := by
  let hρ := ρ.isHermitian
  let U : Matrix (Fin 2) (Fin 2) ℂ := (hρ.eigenvectorUnitary : Matrix (Fin 2) (Fin 2) ℂ)
  let mu : Fin 2 → ℝ := hρ.eigenvalues
  have hU_mul_star : U * Uᴴ = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_mul_star_self hρ.eigenvectorUnitary
  have hU_star_mul : Uᴴ * U = 1 := by
    simpa [U, Matrix.star_eq_conjTranspose] using
      Unitary.coe_star_mul_self hρ.eigenvectorUnitary
  have hspec : ρ.mat = U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ := by
    simpa [U, mu, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hρ.spectral_theorem
  have hmu_sum : mu 0 + mu 1 = 1 := by
    have h := ρ.sum_eigenvalues_eq_one
    simpa [mu, Fin.sum_univ_two] using h
  have hmu0_nn : 0 ≤ mu 0 := ρ.posSemidef.eigenvalues_nonneg 0
  have hmu1_nn : 0 ≤ mu 1 := ρ.posSemidef.eigenvalues_nonneg 1
  let imax : Fin 2 := if (1 / 2 : ℝ) ≤ mu 0 then 0 else 1
  let imin : Fin 2 := if (1 / 2 : ℝ) ≤ mu 0 then 1 else 0
  have himax_ge : (1 / 2 : ℝ) ≤ mu imax := by
    dsimp only [imax]; split_ifs with h <;> linarith
  have himax_le : mu imax ≤ 1 := by
    dsimp only [imax]; split_ifs with h <;> linarith
  have himin_eq : mu imin = 1 - mu imax := by
    dsimp only [imax, imin]; split_ifs <;> linarith
  have hcol_norm : Complex.normSq (U 0 imax) + Complex.normSq (U 1 imax) = 1 := by
    have h := congrArg Complex.re (congrFun (congrFun hU_star_mul imax) imax)
    simp only [Matrix.mul_apply, Fin.sum_univ_two, Matrix.conjTranspose_apply,
      Matrix.one_apply_eq, Complex.add_re, Complex.one_re] at h
    have hc : ∀ j : Fin 2, (star (U j imax) * U j imax).re = Complex.normSq (U j imax) := by
      intro j; rw [mul_comm, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
    rwa [hc 0, hc 1] at h
  let α_amp : ℝ := Real.sqrt (2 * mu imax - 1)
  let β_amp : ℝ := Real.sqrt (2 - 2 * mu imax)
  have hα_sq : α_amp * α_amp = 2 * mu imax - 1 := Real.mul_self_sqrt (by linarith)
  have hβ_sq : β_amp * β_amp = 2 - 2 * mu imax := Real.mul_self_sqrt (by linarith)
  let ψ : Fin 3 → ℂ := fun a => match a with
    | 0 => (α_amp : ℂ) * U 0 imax
    | 1 => (α_amp : ℂ) * U 1 imax
    | 2 => (β_amp : ℂ)
  have hψ_norm : ∑ a : Fin 3, Complex.normSq (ψ a) = 1 := by
    rw [Fin.sum_univ_three]
    simp only [ψ, Fin.isValue, Complex.normSq_mul, Complex.normSq_ofReal]
    nlinarith
  refine ⟨DensityState.pure ψ hψ_norm, ?_, DensityState.rank_pure_eq_one ψ hψ_norm⟩
  ext b₁ b₂
  change m32Channel.apply (DensityState.pure ψ hψ_norm).mat b₁ b₂ = ρ.mat b₁ b₂
  rw [m32Channel_apply_entry]
  have hcast : ∀ b : Fin 2, ψ b.castSucc = (α_amp : ℂ) * U b imax := by
    intro b; fin_cases b <;> rfl
  have hψ2 : (DensityState.pure ψ hψ_norm).mat 2 2 = ((2 - 2 * mu imax : ℝ) : ℂ) := by
    simp only [DensityState.pure, Matrix.vecMulVec_apply, Pi.star_apply, ψ, Fin.isValue,
      Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul, hβ_sq]
  have hψ_b : (DensityState.pure ψ hψ_norm).mat b₁.castSucc b₂.castSucc =
      ((2 * mu imax - 1 : ℝ) : ℂ) * (U b₁ imax * star (U b₂ imax)) := by
    simp only [DensityState.pure, Matrix.vecMulVec_apply, Pi.star_apply, hcast, star_mul,
      Complex.star_def, Complex.conj_ofReal]
    calc _ = (↑α_amp * ↑α_amp) * (U b₁ imax * (starRingEnd ℂ) (U b₂ imax)) := by ring
      _ = ((2 * mu imax - 1 : ℝ) : ℂ) * (U b₁ imax * star (U b₂ imax)) := by
          rw [← Complex.ofReal_mul, hα_sq]; rfl
  rw [hψ_b, hψ2]
  have hId_b : (if b₁ = b₂ then (1 : ℂ) else 0) =
      U b₁ imax * star (U b₂ imax) + U b₁ imin * star (U b₂ imin) := by
    have h := congrFun (congrFun hU_mul_star b₁) b₂
    rw [Matrix.mul_apply, Fin.sum_univ_two, Matrix.one_apply] at h
    simp only [Matrix.conjTranspose_apply] at h
    by_cases hcond : (1 / 2 : ℝ) ≤ mu 0 <;> simp only [imax, imin, hcond, ↓reduceIte]
    · exact h.symm
    · rw [add_comm]; exact h.symm
  have hhalf : (if b₁ = b₂ then (1 / 2 : ℂ) * ((2 - 2 * mu imax : ℝ) : ℂ) else 0) =
      ((1 - mu imax : ℝ) : ℂ) * (if b₁ = b₂ then (1 : ℂ) else 0) := by
    by_cases hb : b₁ = b₂
    · subst hb; simp; ring
    · simp [hb]
  rw [hhalf, hId_b]
  have hspec_entry : ρ.mat b₁ b₂ =
      (mu imax : ℂ) * (U b₁ imax * star (U b₂ imax)) +
        (mu imin : ℂ) * (U b₁ imin * star (U b₂ imin)) := by
    conv_lhs => rw [hspec]
    rw [Matrix.mul_apply, Fin.sum_univ_two]
    simp only [Matrix.mul_diagonal, Function.comp_apply, Matrix.conjTranspose_apply]
    dsimp only [imax, imin]
    split_ifs with hcond
    · ring
    · ring
  rw [hspec_entry, himin_eq]
  push_cast
  ring

/-- 2-qubit maximally mixed even-parity state `ρ_even^(2) = ½ (|00⟩⟨00| + |11⟩⟨11|)`. -/
def evenParityState2 : DensityState (Fin 2 → Fin 2) where
  mat := Matrix.diagonal fun x => if x 0 = x 1 then (1 / 2 : ℂ) else 0
  posSemidef := Matrix.PosSemidef.diagonal fun x => by split_ifs <;> simp
  trace_eq_one := by
    let he : (Fin 2 → Fin 2) ≃ Fin 2 × Fin 2 :=
      { toFun := fun f => (f 0, f 1)
        invFun := fun p i => if i = 0 then p.1 else p.2
        left_inv := fun f => by ext i; fin_cases i <;> rfl
        right_inv := fun ⟨a, b⟩ => by simp }
    simp only [Matrix.trace, Matrix.diag, Matrix.diagonal_apply_eq]
    rw [← he.symm.sum_comp, Fintype.sum_prod_type]
    simp only [he, Equiv.coe_fn_symm_mk, Fin.sum_univ_two, Fin.isValue]
    norm_num

/-- Isometric embedding `ι^{⊗ 2}(ρ_even^(2))` on 2 qutrits `Fin 2 → Fin 3`. -/
def embeddedEvenParityState2 : DensityState (Fin 2 → Fin 3) where
  mat := Matrix.diagonal fun x =>
    if (x 0 = 0 ∧ x 1 = 0) ∨ (x 0 = 1 ∧ x 1 = 1) then (1 / 2 : ℂ) else 0
  posSemidef := Matrix.PosSemidef.diagonal fun x => by split_ifs <;> simp
  trace_eq_one := by
    let he : (Fin 2 → Fin 3) ≃ Fin 3 × Fin 3 :=
      { toFun := fun f => (f 0, f 1)
        invFun := fun p i => if i = 0 then p.1 else p.2
        left_inv := fun f => by ext i; fin_cases i <;> rfl
        right_inv := fun ⟨a, b⟩ => by simp }
    simp only [Matrix.trace, Matrix.diag, Matrix.diagonal_apply_eq]
    rw [← he.symm.sum_comp, Fintype.sum_prod_type]
    simp only [he, Equiv.coe_fn_symm_mk, Fin.sum_univ_three, Fin.isValue]
    norm_num

/-- **2-Copy Even-Parity Preimage Rigidity for `M_{3→2}` (Multi-Letter Superadditivity)**:
Unlike `n = 1` (where every output state has a rank-1 pure preimage), on `n = 2` copies the
even-parity output `ρ_even^(2)` has a **unique** 2-qutrit density-state preimage under
`M_{3→2}^{⊗ 2}`, namely `embeddedEvenParityState2` of rank `2 > 1`. -/
theorem m32_two_copy_even_parity_unique :
    (m32Channel.tensorPow 2).mapState embeddedEvenParityState2 = evenParityState2 ∧
    embeddedEvenParityState2.rank = 2 ∧
    ∀ ω : DensityState (Fin 2 → Fin 3),
      (m32Channel.tensorPow 2).mapState ω = evenParityState2 →
      ω = embeddedEvenParityState2 := by
  let he2 : (Fin 2 → Fin 2) ≃ Fin 2 × Fin 2 :=
    { toFun := fun f => (f 0, f 1)
      invFun := fun p i => if i = 0 then p.1 else p.2
      left_inv := fun f => by ext i; fin_cases i <;> rfl
      right_inv := fun ⟨a, b⟩ => by simp }
  let he3 : (Fin 2 → Fin 3) ≃ Fin 3 × Fin 3 :=
    { toFun := fun f => (f 0, f 1)
      invFun := fun p i => if i = 0 then p.1 else p.2
      left_inv := fun f => by ext i; fin_cases i <;> rfl
      right_inv := fun ⟨a, b⟩ => by simp }
  have hpow2_entry : ∀ (X : Matrix (Fin 2 → Fin 3) (Fin 2 → Fin 3) ℂ) (y₁ y₂ : Fin 2 → Fin 2),
      ((m32Channel.tensorPow 2).apply X) y₁ y₂ =
        X (fun j => (y₁ j).castSucc) (fun j => (y₂ j).castSucc) +
        (if y₁ 1 = y₂ 1 then (1 / 2 : ℂ) *
          X (he3.symm ((y₁ 0).castSucc, 2)) (he3.symm ((y₂ 0).castSucc, 2)) else 0) +
        (if y₁ 0 = y₂ 0 then (1 / 2 : ℂ) *
          X (he3.symm (2, (y₁ 1).castSucc)) (he3.symm (2, (y₂ 1).castSucc)) else 0) +
        (if y₁ 0 = y₂ 0 ∧ y₁ 1 = y₂ 1 then (1 / 4 : ℂ) *
          X (he3.symm (2, 2)) (he3.symm (2, 2)) else 0) := by
    intro X y₁ y₂
    rw [CPTPMap.tensorPow_two_apply m32Channel he3 (fun _ => rfl) (fun _ => rfl)]
    rw [m32Channel_apply_entry]
    simp only [Matrix.of_apply, m32Channel_apply_entry]
    have hcast_eq : (fun j : Fin 2 => (y₁ j).castSucc) =
        he3.symm ((y₁ 0).castSucc, (y₁ 1).castSucc) := by
      ext j; fin_cases j <;> rfl
    have hcast_eq2 : (fun j : Fin 2 => (y₂ j).castSucc) =
        he3.symm ((y₂ 0).castSucc, (y₂ 1).castSucc) := by
      ext j; fin_cases j <;> rfl
    rw [hcast_eq, hcast_eq2]
    (by_cases h0 : y₁ 0 = y₂ 0 <;> by_cases h1 : y₁ 1 = y₂ 1 <;> simp [h0, h1]); ring
  refine ⟨?_, ?_, ?_⟩
  · ext y₁ y₂
    change ((m32Channel.tensorPow 2).apply embeddedEvenParityState2.mat) y₁ y₂ =
      evenParityState2.mat y₁ y₂
    rw [hpow2_entry]
    rcases hy1 : he2 y₁ with ⟨u₀, u₁⟩
    rcases hy2 : he2 y₂ with ⟨v₀, v₁⟩
    have hy10 : y₁ 0 = u₀ := congrArg Prod.fst hy1
    have hy11 : y₁ 1 = u₁ := congrArg Prod.snd hy1
    have hy20 : y₂ 0 = v₀ := congrArg Prod.fst hy2
    have hy21 : y₂ 1 = v₁ := congrArg Prod.snd hy2
    have hy_eq : y₁ = y₂ ↔ u₀ = v₀ ∧ u₁ = v₁ := by
      constructor
      · intro h; subst h; exact ⟨hy10.symm.trans hy20, hy11.symm.trans hy21⟩
      · rintro ⟨h0, h1⟩; ext j; fin_cases j <;> simp [hy10, hy11, hy20, hy21, h0, h1]
    have hcast_eq : (fun j : Fin 2 => (y₁ j).castSucc) = (fun j : Fin 2 => (y₂ j).castSucc) ↔
        u₀ = v₀ ∧ u₁ = v₁ := by
      constructor
      · intro h
        have h0 := Fin.castSucc_injective 2 (congrFun h 0)
        have h1 := Fin.castSucc_injective 2 (congrFun h 1)
        exact ⟨hy10.symm.trans (h0.trans hy20), hy11.symm.trans (h1.trans hy21)⟩
      · rintro ⟨h0, h1⟩; ext j; fin_cases j <;> simp [hy10, hy11, hy20, hy21, h0, h1]
    have hsymm_eq : ∀ p q : Fin 3 × Fin 3, he3.symm p = he3.symm q ↔ p = q :=
      fun p q => he3.symm.injective.eq_iff
    have hcs_eq : ∀ a b : Fin 2, a.castSucc = b.castSucc ↔ a = b :=
      fun a b => (Fin.castSucc_injective 2).eq_iff
    simp only [embeddedEvenParityState2, evenParityState2, Matrix.diagonal_apply,
      hy_eq, hcast_eq, hy10, hy11, hy20, hy21, hsymm_eq, Prod.mk.injEq, hcs_eq]
    by_cases h0 : u₀ = v₀
    · subst h0
      by_cases h1 : u₁ = v₁
      · subst h1
        have h3_0 : he3.symm (u₀.castSucc, 2) 0 = u₀.castSucc := rfl
        have h3_1 : he3.symm (u₀.castSucc, 2) 1 = 2 := rfl
        have h3_2 : he3.symm (2, u₁.castSucc) 0 = 2 := rfl
        have h3_3 : he3.symm (2, u₁.castSucc) 1 = u₁.castSucc := rfl
        have h3_4 : he3.symm (2, 2) 0 = 2 := rfl
        have h3_5 : he3.symm (2, 2) 1 = 2 := rfl
        simp only [true_and, ↓reduceIte, h3_0, h3_1, h3_2, h3_3, h3_4, h3_5]
        fin_cases u₀ <;> fin_cases u₁ <;>
          simp [Fin.isValue, Fin.castSucc_zero, Fin.castSucc_one]
      · simp [h1]
    · simp [h0]
  · unfold DensityState.rank embeddedEvenParityState2
    dsimp only
    rw [Matrix.rank_diagonal]
    let Q : Fin 3 × Fin 3 → Prop := fun p => (p.1 = 0 ∧ p.2 = 0) ∨ (p.1 = 1 ∧ p.2 = 1)
    let _ : DecidablePred Q := fun _ => inferInstance
    have hpred : ∀ x : Fin 2 → Fin 3,
        ((if (x 0 = 0 ∧ x 1 = 0) ∨ (x 0 = 1 ∧ x 1 = 1) then (1 / 2 : ℂ) else 0) ≠ 0) ↔
          Q (he3 x) := by
      intro x
      dsimp [Q, he3]
      split_ifs with h <;> norm_num [h]
    rw [Fintype.card_congr (Equiv.subtypeEquiv he3 hpred)]
    decide
  · intro ω hω
    have hmat := congrArg DensityState.mat hω
    have hodd01 := congrFun (congrFun hmat (he2.symm (0, 1))) (he2.symm (0, 1))
    have hodd10 := congrFun (congrFun hmat (he2.symm (1, 0))) (he2.symm (1, 0))
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (0, 1)) (he2.symm (0, 1)) =
      evenParityState2.mat (he2.symm (0, 1)) (he2.symm (0, 1)) at hodd01
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (1, 0)) (he2.symm (1, 0)) =
      evenParityState2.mat (he2.symm (1, 0)) (he2.symm (1, 0)) at hodd10
    rw [hpow2_entry] at hodd01 hodd10
    have hrhs01 : evenParityState2.mat (he2.symm (0, 1)) (he2.symm (0, 1)) = 0 := by
      simp [evenParityState2, he2]
    have hrhs10 : evenParityState2.mat (he2.symm (1, 0)) (he2.symm (1, 0)) = 0 := by
      simp [evenParityState2, he2]
    rw [hrhs01] at hodd01
    rw [hrhs10] at hodd10
    have hcast01 : (fun j : Fin 2 => ((he2.symm (0, 1)) j).castSucc) = he3.symm (0, 1) := by
      ext j; fin_cases j <;> rfl
    have hcast10 : (fun j : Fin 2 => ((he2.symm (1, 0)) j).castSucc) = he3.symm (1, 0) := by
      ext j; fin_cases j <;> rfl
    have he2_01_0 : (he2.symm (0, 1) 0).castSucc = (0 : Fin 3) := rfl
    have he2_01_1 : (he2.symm (0, 1) 1).castSucc = (1 : Fin 3) := rfl
    have he2_10_0 : (he2.symm (1, 0) 0).castSucc = (1 : Fin 3) := rfl
    have he2_10_1 : (he2.symm (1, 0) 1).castSucc = (0 : Fin 3) := rfl
    rw [hcast01, he2_01_0, he2_01_1] at hodd01
    rw [hcast10, he2_10_0, he2_10_1] at hodd10
    simp only [↓reduceIte, and_self] at hodd01 hodd10
    have hre01 := congrArg Complex.re hodd01
    have hre10 := congrArg Complex.re hodd10
    simp only [Complex.add_re, Complex.mul_re, Complex.zero_re] at hre01 hre10
    have hhalf_re : ((1 / 2 : ℂ)).re = 1 / 2 ∧ ((1 / 2 : ℂ)).im = 0 := by constructor <;> norm_num
    have hquar_re : ((1 / 4 : ℂ)).re = 1 / 4 ∧ ((1 / 4 : ℂ)).im = 0 := by constructor <;> norm_num
    rw [hhalf_re.1, hhalf_re.2, hquar_re.1, hquar_re.2] at hre01 hre10
    simp only [zero_mul, sub_zero] at hre01 hre10
    have hd_nn : ∀ p : Fin 3 × Fin 3, 0 ≤ (ω.mat (he3.symm p) (he3.symm p)).re :=
      fun p => ω.diag_re_nonneg (he3.symm p)
    have hd_zero : ∀ p : Fin 3 × Fin 3,
        (ω.mat (he3.symm p) (he3.symm p)).re = 0 → ω.mat (he3.symm p) (he3.symm p) = 0 := by
      intro p hp
      exact Complex.ext hp (ω.diag_im_eq_zero (he3.symm p))
    have h01_0 : ω.mat (he3.symm (0, 1)) (he3.symm (0, 1)) = 0 :=
      hd_zero (0, 1) (by linarith [hd_nn (0, 1), hd_nn (0, 2), hd_nn (2, 1), hd_nn (2, 2)])
    have h02_0 : ω.mat (he3.symm (0, 2)) (he3.symm (0, 2)) = 0 :=
      hd_zero (0, 2) (by linarith [hd_nn (0, 1), hd_nn (0, 2), hd_nn (2, 1), hd_nn (2, 2)])
    have h21_0 : ω.mat (he3.symm (2, 1)) (he3.symm (2, 1)) = 0 :=
      hd_zero (2, 1) (by linarith [hd_nn (0, 1), hd_nn (0, 2), hd_nn (2, 1), hd_nn (2, 2)])
    have h22_0 : ω.mat (he3.symm (2, 2)) (he3.symm (2, 2)) = 0 :=
      hd_zero (2, 2) (by linarith [hd_nn (0, 1), hd_nn (0, 2), hd_nn (2, 1), hd_nn (2, 2)])
    have h10_0 : ω.mat (he3.symm (1, 0)) (he3.symm (1, 0)) = 0 :=
      hd_zero (1, 0) (by linarith [hd_nn (1, 0), hd_nn (1, 2), hd_nn (2, 0), hd_nn (2, 2)])
    have h12_0 : ω.mat (he3.symm (1, 2)) (he3.symm (1, 2)) = 0 :=
      hd_zero (1, 2) (by linarith [hd_nn (1, 0), hd_nn (1, 2), hd_nn (2, 0), hd_nn (2, 2)])
    have h20_0 : ω.mat (he3.symm (2, 0)) (he3.symm (2, 0)) = 0 :=
      hd_zero (2, 0) (by linarith [hd_nn (1, 0), hd_nn (1, 2), hd_nn (2, 0), hd_nn (2, 2)])
    have heven00 := congrFun (congrFun hmat (he2.symm (0, 0))) (he2.symm (0, 0))
    have heven11 := congrFun (congrFun hmat (he2.symm (1, 1))) (he2.symm (1, 1))
    have heven01 := congrFun (congrFun hmat (he2.symm (0, 0))) (he2.symm (1, 1))
    have heven10 := congrFun (congrFun hmat (he2.symm (1, 1))) (he2.symm (0, 0))
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (0, 0)) (he2.symm (0, 0)) = _ at heven00
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (1, 1)) (he2.symm (1, 1)) = _ at heven11
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (0, 0)) (he2.symm (1, 1)) = _ at heven01
    change ((m32Channel.tensorPow 2).apply ω.mat) (he2.symm (1, 1)) (he2.symm (0, 0)) = _ at heven10
    rw [hpow2_entry] at heven00 heven11 heven01 heven10
    have hc00 : (fun j : Fin 2 => ((he2.symm (0, 0)) j).castSucc) = he3.symm (0, 0) := by
      ext j; fin_cases j <;> rfl
    have hc11 : (fun j : Fin 2 => ((he2.symm (1, 1)) j).castSucc) = he3.symm (1, 1) := by
      ext j; fin_cases j <;> rfl
    rw [hc00] at heven00 heven01 heven10
    rw [hc11] at heven11 heven01 heven10
    have h00_val : ω.mat (he3.symm (0, 0)) (he3.symm (0, 0)) = 1 / 2 := by
      have h1 : (he2.symm (0, 0) 0).castSucc = (0 : Fin 3) := rfl
      have h2 : (he2.symm (0, 0) 1).castSucc = (0 : Fin 3) := rfl
      rw [h1, h2] at heven00
      simpa [evenParityState2, he2, h02_0, h20_0, h22_0] using heven00
    have h11_val : ω.mat (he3.symm (1, 1)) (he3.symm (1, 1)) = 1 / 2 := by
      have h1 : (he2.symm (1, 1) 0).castSucc = (1 : Fin 3) := rfl
      have h2 : (he2.symm (1, 1) 1).castSucc = (1 : Fin 3) := rfl
      rw [h1, h2] at heven11
      simpa [evenParityState2, he2, h12_0, h21_0, h22_0] using heven11
    have h00_11 : ω.mat (he3.symm (0, 0)) (he3.symm (1, 1)) = 0 := by
      have hneq0 : he2.symm (0, 0) 0 ≠ he2.symm (1, 1) 0 := by decide
      have hneq1 : he2.symm (0, 0) 1 ≠ he2.symm (1, 1) 1 := by decide
      have hneq : he2.symm (0, 0) ≠ he2.symm (1, 1) := fun h => hneq0 (congrFun h 0)
      simpa [evenParityState2, Matrix.diagonal_apply_ne _ hneq, hneq0, hneq1] using heven01
    have h11_00 : ω.mat (he3.symm (1, 1)) (he3.symm (0, 0)) = 0 := by
      have hneq0 : he2.symm (1, 1) 0 ≠ he2.symm (0, 0) 0 := by decide
      have hneq1 : he2.symm (1, 1) 1 ≠ he2.symm (0, 0) 1 := by decide
      have hneq : he2.symm (1, 1) ≠ he2.symm (0, 0) := fun h => hneq0 (congrFun h 0)
      simpa [evenParityState2, Matrix.diagonal_apply_ne _ hneq, hneq0, hneq1] using heven10
    ext x₁ x₂
    rw [← he3.symm_apply_apply x₁, ← he3.symm_apply_apply x₂]
    rcases hp1 : he3 x₁ with ⟨a₁, b₁⟩
    rcases hp2 : he3 x₂ with ⟨a₂, b₂⟩
    have hrc_not : ∀ p : Fin 3 × Fin 3, p ≠ (0, 0) → p ≠ (1, 1) →
        ω.mat (he3.symm p) (he3.symm p) = 0 := by
      rintro ⟨a, b⟩ h00 h11
      fin_cases a <;> fin_cases b
      · exact absurd rfl h00
      · exact h01_0
      · exact h02_0
      · exact h10_0
      · exact absurd rfl h11
      · exact h12_0
      · exact h20_0
      · exact h21_0
      · exact h22_0
    by_cases h1_even : (a₁, b₁) = (0, 0) ∨ (a₁, b₁) = (1, 1)
    · by_cases h2_even : (a₂, b₂) = (0, 0) ∨ (a₂, b₂) = (1, 1)
      · rcases h1_even with h1 | h1 <;> rcases h2_even with h2 | h2
        · rcases Prod.mk.inj h1 with ⟨rfl, rfl⟩; rcases Prod.mk.inj h2 with ⟨rfl, rfl⟩
          rw [h00_val]; simp [embeddedEvenParityState2, he3]
        · rcases Prod.mk.inj h1 with ⟨rfl, rfl⟩; rcases Prod.mk.inj h2 with ⟨rfl, rfl⟩
          rw [h00_11]
          simp [embeddedEvenParityState2]
        · rcases Prod.mk.inj h1 with ⟨rfl, rfl⟩; rcases Prod.mk.inj h2 with ⟨rfl, rfl⟩
          rw [h11_00]
          simp [embeddedEvenParityState2]
        · rcases Prod.mk.inj h1 with ⟨rfl, rfl⟩; rcases Prod.mk.inj h2 with ⟨rfl, rfl⟩
          rw [h11_val]; simp [embeddedEvenParityState2, he3]
      · push Not at h2_even
        have hd0 := hrc_not (a₂, b₂) h2_even.1 h2_even.2
        have hz := (ω.row_col_zero_of_diag_zero (he3.symm (a₂, b₂)) hd0 (he3.symm (a₁, b₁))).1
        rw [hz]
        have hne : he3.symm (a₁, b₁) ≠ he3.symm (a₂, b₂) := by
          intro h
          have heq := he3.symm.injective h
          rcases h1_even with h1 | h1
          · exact h2_even.1 (heq.symm.trans h1)
          · exact h2_even.2 (heq.symm.trans h1)
        simp [embeddedEvenParityState2, Matrix.diagonal_apply_ne _ hne]
    · push Not at h1_even
      have hd0 := hrc_not (a₁, b₁) h1_even.1 h1_even.2
      have hz := (ω.row_col_zero_of_diag_zero (he3.symm (a₁, b₁)) hd0 (he3.symm (a₂, b₂))).2
      rw [hz]
      by_cases h12 : he3.symm (a₁, b₁) = he3.symm (a₂, b₂)
      · rw [← h12]; dsimp only [embeddedEvenParityState2]; rw [Matrix.diagonal_apply_eq]
        have hnot : ¬ (((he3.symm (a₁, b₁)) 0 = 0 ∧ (he3.symm (a₁, b₁)) 1 = 0) ∨
            ((he3.symm (a₁, b₁)) 0 = 1 ∧ (he3.symm (a₁, b₁)) 1 = 1)) := by
          rintro (⟨h0, h1⟩ | ⟨h0, h1⟩)
          · exact h1_even.1 (Prod.ext h0 h1)
          · exact h1_even.2 (Prod.ext h0 h1)
        simp [hnot]
      · simp [embeddedEvenParityState2, Matrix.diagonal_apply_ne _ h12]

end StructuralMechanisms

/-! ## Section 9: Classical Identification via Quantum Channels & Strict Sharpening of Theorem 40

Formalizes Section 6 (Definitions 36–37, Corollary 39, and Theorem 40, pp. 17–20) of
Atif–Pradhan–Winter (`arXiv:2306.12416v3`) and proves unconditionally—from first principles
without spherical-measure axioms—that for **every** quantum channel `N : A → B` and **all**
error thresholds `λ₁ + λ₂ < 1`:

`C_{ID}(N) ≤ limsup_{n → ∞} (1 / n) log₂ log₂ N_{ID}(n, λ₁, λ₂ | N) ≤ log₂ |A| + R(N)`.

Because `R(N) < Q(N) = Q̂(N)` on `N_{d,k}` and `U_{depol,d,k}` (`d, k ≥ 2`), this bound
strictly improves upon Atif–Pradhan–Winter Theorem 40 (`log₂ |A| + Q̂(N)`) by
`min(log₂ d, log₂ k) > 0` bits, while unifying Corollary 39 (`R(N) = 0 ⟹ C_{ID}(N) ≤ log₂ |A|`)
and Winter's noiseless strong converse (`C_{ID}(id_d) ≤ 2 log₂ d`). -/

section ClassicalIdentification

variable {α A B : Type} [Fintype α] [DecidableEq α]
  [Fintype A] [DecidableEq A] [Fintype B] [DecidableEq B]

/-- Every density state `ρ` on `α` with `ρ.rank ≤ r` factors as `ρ.mat = W * Wᴴ` for an
`α × Fin r` Cholesky factor `W` of unit Frobenius norm `∑_{a, m} ‖W_{a, m}‖² = 1`. -/
lemma exists_cholesky_of_rank_le (ρ : DensityState α) {r : ℕ} (hr : ρ.rank ≤ r) :
    ∃ W : Matrix α (Fin r) ℂ,
      ρ.mat = W * Wᴴ ∧
      ∑ a : α, ∑ m : Fin r, Complex.normSq (W a m) = 1 := by
  let hρ := ρ.isHermitian
  let U : Matrix α α ℂ := (hρ.eigenvectorUnitary : Matrix α α ℂ)
  let mu : α → ℝ := hρ.eigenvalues
  have hspec : ρ.mat = U * Matrix.diagonal (Complex.ofReal ∘ mu) * Uᴴ := by
    simpa [U, mu, conjStarAlgAut_apply, Matrix.star_eq_conjTranspose] using hρ.spectral_theorem
  let S := {i : α // mu i ≠ 0}
  have hcardS : Fintype.card S ≤ r := hρ.rank_eq_card_non_zero_eigs ▸ hr
  let eS : S ≃ Fin (Fintype.card S) := Fintype.equivFin S
  let idxOpt : α → Option (Fin r) := fun i =>
    if hi : mu i ≠ 0 then
      some ⟨(eS ⟨i, hi⟩).val, lt_of_lt_of_le (eS ⟨i, hi⟩).isLt hcardS⟩
    else none
  have hidx_inj : ∀ (i₁ i₂ : α) (m : Fin r),
      idxOpt i₁ = some m → idxOpt i₂ = some m → i₁ = i₂ := by
    intro i₁ i₂ m h1 h2
    dsimp only [idxOpt] at h1 h2
    by_cases hi₁ : mu i₁ ≠ 0
    · rw [dite_eq_left hi₁] at h1
      by_cases hi₂ : mu i₂ ≠ 0
      · rw [dite_eq_left hi₂] at h2
        have hv1 : (eS ⟨i₁, hi₁⟩).val = m.val := congrArg Fin.val (Option.some.inj h1)
        have hv2 : (eS ⟨i₂, hi₂⟩).val = m.val := congrArg Fin.val (Option.some.inj h2)
        have heq : (⟨i₁, hi₁⟩ : S) = ⟨i₂, hi₂⟩ :=
          eS.injective (Fin.ext (hv1.trans hv2.symm))
        exact congrArg Subtype.val heq
      · rw [dite_eq_right hi₂] at h2; simp at h2
    · rw [dite_eq_right hi₁] at h1; simp at h1
  let W : Matrix α (Fin r) ℂ := Matrix.of fun a m =>
    ∑ i : α, if idxOpt i = some m then U a i * (Real.sqrt (mu i) : ℂ) else 0
  have hWW : ρ.mat = W * Wᴴ := by
    ext a₁ a₂
    have hlhs : ρ.mat a₁ a₂ = ∑ i : α, U a₁ i * (mu i : ℂ) * star (U a₂ i) := by
      conv_lhs => rw [hspec]
      rw [Matrix.mul_apply]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Matrix.mul_diagonal]
      simp
    rw [hlhs, Matrix.mul_apply]
    simp only [W, Matrix.of_apply, Matrix.conjTranspose_apply]
    have hcell : ∀ m : Fin r,
        (∑ i₁ : α, if idxOpt i₁ = some m then U a₁ i₁ * ↑(Real.sqrt (mu i₁)) else 0) *
          star (∑ i₂ : α, if idxOpt i₂ = some m then U a₂ i₂ * ↑(Real.sqrt (mu i₂)) else 0) =
        ∑ i₁ : α, if idxOpt i₁ = some m then U a₁ i₁ * (mu i₁ : ℂ) * star (U a₂ i₁) else 0 := by
      intro m
      rw [star_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun i₁ _ => ?_
      by_cases h1 : idxOpt i₁ = some m
      · rw [ite_eq_left h1, Finset.mul_sum, Finset.sum_eq_single i₁]
        · simp only [ite_eq_left h1, star_mul]
          have hsq : (↑(Real.sqrt (mu i₁)) : ℂ) * star (↑(Real.sqrt (mu i₁)) : ℂ) =
              (mu i₁ : ℂ) := by
            rw [Complex.star_def, Complex.conj_ofReal, ← Complex.ofReal_mul,
              Real.mul_self_sqrt (ρ.posSemidef.eigenvalues_nonneg i₁)]
          calc _ = U a₁ i₁ * ((↑(Real.sqrt (mu i₁)) : ℂ) * star (↑(Real.sqrt (mu i₁)) : ℂ)) *
                  star (U a₂ i₁) := by ring
            _ = U a₁ i₁ * (mu i₁ : ℂ) * star (U a₂ i₁) := by rw [hsq]
        · intro i₂ _ hi₂
          have hnot : idxOpt i₂ ≠ some m := fun h2 => hi₂ (hidx_inj i₂ i₁ m h2 h1)
          simp [hnot]
        · intro h; exact absurd (Finset.mem_univ i₁) h
      · simp [h1]
    simp_rw [hcell]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : mu i ≠ 0
    · let m₀ : Fin r := ⟨(eS ⟨i, hi⟩).val, lt_of_lt_of_le (eS ⟨i, hi⟩).isLt hcardS⟩
      have hopt : idxOpt i = some m₀ := dite_eq_left hi
      rw [Finset.sum_eq_single m₀]
      · simp [hopt]
      · intro m _ hm; simp [hopt, Ne.symm hm]
      · intro h; exact absurd (Finset.mem_univ m₀) h
    · have hi0 : mu i = 0 := not_not.mp hi
      have hopt : idxOpt i = none := dite_eq_right hi
      simp [hi0, hopt]
  refine ⟨W, hWW, ?_⟩
  have htr : (W * Wᴴ).trace.re = ∑ a : α, ∑ m : Fin r, Complex.normSq (W a m) := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply,
      Complex.re_sum]
    refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun m _ => ?_
    rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
  rw [← htr, ← hWW, ρ.trace_eq_one, Complex.one_re]

/-- **Trace-Distance to Frobenius-Distance Inequality on Cholesky Factors**:
For any density states `ρ₁ = W₁ W₁ᴴ` and `ρ₂ = W₂ W₂ᴴ`,
`(traceDist ρ₁ ρ₂)² ≤ 4 * ‖W₁ - W₂‖_F²`. -/
lemma traceDist_cholesky_sq_le (ρ₁ ρ₂ : DensityState α) {r : ℕ}
    (W₁ W₂ : Matrix α (Fin r) ℂ) (hW₁ : ρ₁.mat = W₁ * W₁ᴴ) (hW₂ : ρ₂.mat = W₂ * W₂ᴴ) :
    (traceDist ρ₁.mat ρ₂.mat) ^ 2 ≤
      4 * ∑ a : α, ∑ m : Fin r, Complex.normSq (W₁ a m - W₂ a m) := by
  have hnorm : ∀ (ρ : DensityState α) (W : Matrix α (Fin r) ℂ),
      ρ.mat = W * Wᴴ → ∑ p : α × Fin r, Complex.normSq (W p.1 p.2) = 1 := by
    intro ρ W hW
    rw [Fintype.sum_prod_type]
    have htr : (W * Wᴴ).trace.re = ∑ a : α, ∑ m : Fin r, Complex.normSq (W a m) := by
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply,
        Complex.re_sum]
      refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun m _ => ?_
      rw [Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
    rw [← htr, ← hW, ρ.trace_eq_one, Complex.one_re]
  have hnorm1 := hnorm ρ₁ W₁ hW₁
  have hnorm2 := hnorm ρ₂ W₂ hW₂
  have hH_herm : (ρ₁.mat - ρ₂.mat).IsHermitian := ρ₁.isHermitian.sub ρ₂.isHermitian
  have hH_tr : (ρ₁.mat - ρ₂.mat).trace = 0 := by
    rw [Matrix.trace_sub, ρ₁.trace_eq_one, ρ₂.trace_eq_one, sub_self]
  obtain ⟨P, _, hP1, hPh, hP2, hPatt⟩ :=
    exists_orthProj_attaining_half_traceNormHerm hH_herm hH_tr
  let Δ : Matrix α (Fin r) ℂ := W₁ - W₂
  let S : ℝ := ∑ p : α × Fin r, Complex.normSq (Δ p.1 p.2)
  have hPΔ_le : ∑ p : α × Fin r, Complex.normSq ((P * Δ) p.1 p.2) ≤ S := by
    dsimp only [S]
    rw [Fintype.sum_prod_type_right, Fintype.sum_prod_type_right]
    refine Finset.sum_le_sum fun m _ => ?_
    let v : α → ℂ := fun a => Δ a m
    have hPv_eq : ∑ a : α, Complex.normSq ((P * Δ) a m) = (star v ⬝ᵥ (P *ᵥ v)).re := by
      have h1 : (star (P *ᵥ v) ⬝ᵥ (P *ᵥ v)) = star v ⬝ᵥ ((Pᴴ * P) *ᵥ v) := by
        calc (star (P *ᵥ v) ⬝ᵥ (P *ᵥ v))
            = ∑ b, (∑ c, star (v c) * star (P b c)) * (∑ a, P b a * v a) := by
                simp only [dotProduct, Matrix.mulVec, Pi.star_apply, star_sum, star_mul]
          _ = ∑ b, ∑ c, ∑ a, (star (v c) * star (P b c)) * (P b a * v a) := by
                refine Finset.sum_congr rfl fun b _ => ?_
                rw [Finset.sum_mul]
                exact Finset.sum_congr rfl fun c _ => Finset.mul_sum _ _ _
          _ = ∑ c, ∑ b, ∑ a, (star (v c) * star (P b c)) * (P b a * v a) := Finset.sum_comm
          _ = ∑ c, ∑ a, ∑ b, star (v c) * ((star (P b c) * P b a) * v a) := by
                refine Finset.sum_congr rfl fun c _ => ?_
                rw [Finset.sum_comm]
                exact Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring
          _ = ∑ c, star (v c) * ∑ a, (∑ b, star (P b c) * P b a) * v a := by
                refine Finset.sum_congr rfl fun c _ => ?_
                simp_rw [← Finset.mul_sum]
                exact congrArg (star (v c) * ·)
                  (Finset.sum_congr rfl fun a _ => (Finset.sum_mul _ _ _).symm)
          _ = star v ⬝ᵥ ((Pᴴ * P) *ᵥ v) := by
                simp only [dotProduct, Matrix.mulVec, Matrix.mul_apply, Matrix.conjTranspose_apply,
                  Pi.star_apply]
      have h2 : (star (P *ᵥ v) ⬝ᵥ (P *ᵥ v)).re = ∑ a : α, Complex.normSq ((P * Δ) a m) := by
        simp only [dotProduct, Pi.star_apply, Complex.re_sum]
        refine Finset.sum_congr rfl fun a _ => ?_
        have hv : (P *ᵥ v) a = (P * Δ) a m := rfl
        rw [hv, mul_comm, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
      rw [← h2, h1, hPh, hP2]
    have hv_eq : ∑ a : α, Complex.normSq (Δ a m) = (star v ⬝ᵥ v).re := by
      simp only [dotProduct, Pi.star_apply, Complex.re_sum]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [mul_comm, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]
    have hdiff_nn : 0 ≤ (star v ⬝ᵥ ((1 - P) *ᵥ v)).re := hP1.re_dotProduct_nonneg v
    have hdiff_eq : (star v ⬝ᵥ ((1 - P) *ᵥ v)).re =
        (star v ⬝ᵥ v).re - (star v ⬝ᵥ (P *ᵥ v)).re := by
      rw [Matrix.sub_mulVec, Matrix.one_mulVec, dotProduct_sub, Complex.sub_re]
    linarith
  let z₁ : ℂ := ((P * Δ) * W₁ᴴ).trace
  let z₂ : ℂ := (W₂ * (P * Δ)ᴴ).trace
  have hPH_split : (P * (ρ₁.mat - ρ₂.mat)).trace = z₁ + z₂ := by
    have hdecomp : ρ₁.mat - ρ₂.mat = Δ * W₁ᴴ + W₂ * Δᴴ := by
      dsimp only [Δ]
      rw [hW₁, hW₂]
      simp only [Matrix.sub_mul, Matrix.mul_sub, Matrix.conjTranspose_sub]
      abel
    rw [hdecomp, Matrix.mul_add, Matrix.trace_add]
    congr 1
    · simp only [z₁, Matrix.mul_assoc]
    · calc (P * (W₂ * Δᴴ)).trace
          = ((W₂ * Δᴴ) * P).trace := Matrix.trace_mul_comm _ _
        _ = (W₂ * (Δᴴ * Pᴴ)).trace := by rw [Matrix.mul_assoc, hPh]
        _ = z₂ := by dsimp only [z₂]; rw [Matrix.conjTranspose_mul]
  have hz1_le : Complex.normSq z₁ ≤ S := by
    have hz1_sum : z₁ = ∑ p : α × Fin r, (P * Δ) p.1 p.2 * star (W₁ p.1 p.2) := by
      dsimp only [z₁]
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply]
      rw [Fintype.sum_prod_type]
    rw [hz1_sum]
    have hcs := complex_normSq_sum_mul_le (Finset.univ : Finset (α × Fin r))
      (fun p => (P * Δ) p.1 p.2) (fun p => star (W₁ p.1 p.2))
    have hstar1 : ∑ p : α × Fin r, Complex.normSq (star (W₁ p.1 p.2)) = 1 := by
      have hs : ∀ p : α × Fin r, Complex.normSq (star (W₁ p.1 p.2)) =
          Complex.normSq (W₁ p.1 p.2) := fun p => by
        rw [Complex.star_def, Complex.normSq_conj]
      simp_rw [hs, hnorm1]
    rw [hstar1, mul_one] at hcs
    exact hcs.trans hPΔ_le
  have hz2_le : Complex.normSq z₂ ≤ S := by
    have hz2_sum : z₂ = ∑ p : α × Fin r, W₂ p.1 p.2 * star ((P * Δ) p.1 p.2) := by
      dsimp only [z₂]
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply]
      rw [Fintype.sum_prod_type]
    rw [hz2_sum]
    have hcs := complex_normSq_sum_mul_le (Finset.univ : Finset (α × Fin r))
      (fun p => W₂ p.1 p.2) (fun p => star ((P * Δ) p.1 p.2))
    have hstar2 : ∑ p : α × Fin r, Complex.normSq (star ((P * Δ) p.1 p.2)) =
        ∑ p : α × Fin r, Complex.normSq ((P * Δ) p.1 p.2) :=
      Finset.sum_congr rfl fun p _ => by rw [Complex.star_def, Complex.normSq_conj]
    rw [hnorm2, hstar2, one_mul] at hcs
    exact hcs.trans hPΔ_le
  have htd_eq : traceDist ρ₁.mat ρ₂.mat = z₁.re + z₂.re := by
    unfold traceDist
    rw [← hPatt, hPH_split, Complex.add_re]
  have hre1 : z₁.re ^ 2 ≤ Complex.normSq z₁ := by
    rw [Complex.normSq_apply, ← sq, ← sq]; linarith [sq_nonneg z₁.im]
  have hre2 : z₂.re ^ 2 ≤ Complex.normSq z₂ := by
    rw [Complex.normSq_apply, ← sq, ← sq]; linarith [sq_nonneg z₂.im]
  have hS_eq : S = ∑ a : α, ∑ m : Fin r, Complex.normSq (W₁ a m - W₂ a m) := by
    dsimp only [S, Δ]; rw [Fintype.sum_prod_type]; rfl
  rw [htd_eq, ← hS_eq]
  nlinarith [sq_nonneg (z₁.re - z₂.re)]

/-- **Elementary Cholesky-Grid Packing Bound for Low-Rank Separated Quantum States**:
If `σ : Fin M → DensityState α` is a family of states on `α` (`D = |α|`) with `(σ i).rank ≤ r`
and pairwise trace distance `δ ≤ traceDist (σ i) (σ j)` (`δ > 0`) for all `i ≠ j`, then
`M ≤ (L + 1) ^ (2 * D * r)` with `L = ⌊32 * D * r / δ^2⌋₊ + 1`. -/
theorem card_low_rank_separated_le {r M : ℕ} {δ : ℝ} (hδ : 0 < δ)
    (σ : Fin M → DensityState α)
    (hrank : ∀ i : Fin M, (σ i).rank ≤ r)
    (hsep : ∀ i j : Fin M, i ≠ j → δ ≤ traceDist (σ i).mat (σ j).mat) :
    M ≤ (⌊(32 * (Fintype.card α : ℝ) * (r : ℝ)) / (δ ^ 2)⌋₊ + 2) ^
      (2 * Fintype.card α * r) := by
  by_cases hM : M = 0
  · subst hM; exact Nat.zero_le _
  let D : ℕ := Fintype.card α
  let L : ℕ := ⌊(32 * (D : ℝ) * (r : ℝ)) / (δ ^ 2)⌋₊ + 1
  have hL_pos : 0 < (L : ℝ) := by positivity
  have hL_ge1 : (1 : ℝ) ≤ (L : ℝ) := by
    dsimp only [L]; exact_mod_cast Nat.le_add_left 1 _
  have hex : ∀ i : Fin M, ∃ W : Matrix α (Fin r) ℂ,
      (σ i).mat = W * Wᴴ ∧ ∑ a : α, ∑ m : Fin r, Complex.normSq (W a m) = 1 :=
    fun i => exists_cholesky_of_rank_le (σ i) (hrank i)
  choose W hW_mat hW_norm using hex
  let Coord := α × Fin r × Fin 2
  let coordVal : Fin M → Coord → ℝ := fun i c =>
    if c.2.2 = 0 then (W i c.1 c.2.1).re else (W i c.1 c.2.1).im
  have hcoord_sq_le : ∀ (i : Fin M) (c : Coord), (coordVal i c) ^ 2 ≤ 1 := by
    intro i ⟨a, m, b⟩
    have h1 : Complex.normSq (W i a m) ≤ ∑ m' : Fin r, Complex.normSq (W i a m') :=
      Finset.single_le_sum (fun m' _ => Complex.normSq_nonneg _) (Finset.mem_univ m)
    have h2 : ∑ m' : Fin r, Complex.normSq (W i a m') ≤
        ∑ a' : α, ∑ m' : Fin r, Complex.normSq (W i a' m') :=
      Finset.single_le_sum
        (fun a' _ => Finset.sum_nonneg fun _ _ => Complex.normSq_nonneg _)
        (Finset.mem_univ a)
    have hns : Complex.normSq (W i a m) ≤ 1 := (h1.trans h2).trans_eq (hW_norm i)
    rw [Complex.normSq_apply, ← sq, ← sq] at hns
    dsimp only [coordVal]
    split_ifs
    · linarith [sq_nonneg (W i a m).im]
    · linarith [sq_nonneg (W i a m).re]
  have hscaled_bounds : ∀ (i : Fin M) (c : Coord),
      0 ≤ ((coordVal i c + 1) / 2) * (L : ℝ) ∧
        ((coordVal i c + 1) / 2) * (L : ℝ) ≤ (L : ℝ) := by
    intro i c
    have hsq := hcoord_sq_le i c
    have h1 : -1 ≤ coordVal i c := by nlinarith [sq_nonneg (coordVal i c + 1)]
    have h2 : coordVal i c ≤ 1 := by nlinarith [sq_nonneg (coordVal i c - 1)]
    constructor
    · exact mul_nonneg (by linarith) hL_pos.le
    · have hle1 : (coordVal i c + 1) / 2 ≤ 1 := by linarith
      nlinarith
  let gridMap : Fin M → (Coord → Fin (L + 1)) := fun i c =>
    ⟨⌊((coordVal i c + 1) / 2) * (L : ℝ)⌋₊, by
      have hle : ⌊((coordVal i c + 1) / 2) * (L : ℝ)⌋₊ ≤ L := by
        have hm := Nat.floor_mono (hscaled_bounds i c).2
        rwa [Nat.floor_natCast] at hm
      omega⟩
  have hgrid_inj : Function.Injective gridMap := by
    intro i j hij
    by_contra hne
    have hcoord_diff : ∀ c : Coord,
        (coordVal i c - coordVal j c) ^ 2 ≤ 4 / ((L : ℝ) ^ 2) := by
      intro c
      have hfl : ⌊((coordVal i c + 1) / 2) * (L : ℝ)⌋₊ =
          ⌊((coordVal j c + 1) / 2) * (L : ℝ)⌋₊ :=
        congrArg Fin.val (congrFun hij c)
      let u : ℝ := ((coordVal i c + 1) / 2) * (L : ℝ)
      let v : ℝ := ((coordVal j c + 1) / 2) * (L : ℝ)
      have hu_lo : (⌊u⌋₊ : ℝ) ≤ u := Nat.floor_le (hscaled_bounds i c).1
      have hu_hi : u < (⌊u⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one u
      have hv_lo : (⌊u⌋₊ : ℝ) ≤ v := by
        change (⌊((coordVal i c + 1) / 2) * (L : ℝ)⌋₊ : ℝ) ≤ v
        rw [hfl]
        exact Nat.floor_le (hscaled_bounds j c).1
      have hv_hi : v < (⌊u⌋₊ : ℝ) + 1 := by
        change v < (⌊((coordVal i c + 1) / 2) * (L : ℝ)⌋₊ : ℝ) + 1
        rw [hfl]
        exact Nat.lt_floor_add_one v
      have huv_sq : (u - v) ^ 2 ≤ 1 := by nlinarith
      have huv_eq : u - v = ((coordVal i c - coordVal j c) / 2) * (L : ℝ) := by
        dsimp only [u, v]; ring
      rw [huv_eq] at huv_sq
      have hL2_pos : 0 < (L : ℝ) ^ 2 := sq_pos_of_pos hL_pos
      rw [le_div_iff₀ hL2_pos]
      nlinarith
    have hfrob_eq : ∑ a : α, ∑ m : Fin r, Complex.normSq (W i a m - W j a m) =
        ∑ c : Coord, (coordVal i c - coordVal j c) ^ 2 := by
      dsimp only [Coord]
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [Fintype.sum_prod_type]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [Fin.sum_univ_two, Complex.normSq_apply]
      dsimp only [coordVal]
      simp only [Fin.isValue, ↓reduceIte, one_ne_zero, Complex.sub_re, Complex.sub_im]
      ring
    have hfrob_le : ∑ a : α, ∑ m : Fin r, Complex.normSq (W i a m - W j a m) ≤
        (8 * (D : ℝ) * (r : ℝ)) / ((L : ℝ) ^ 2) := by
      rw [hfrob_eq]
      have hsum_le := Finset.sum_le_sum fun c (_ : c ∈ (Finset.univ : Finset Coord)) =>
        hcoord_diff c
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at hsum_le
      have hcard_coord : (Fintype.card Coord : ℝ) = 2 * (D : ℝ) * (r : ℝ) := by
        dsimp only [Coord, D]
        simp only [Fintype.card_prod, Fintype.card_fin]
        push_cast; ring
      rw [hcard_coord] at hsum_le
      refine hsum_le.trans (le_of_eq ?_)
      ring
    have htd_sq_le : (traceDist (σ i).mat (σ j).mat) ^ 2 ≤
        (32 * (D : ℝ) * (r : ℝ)) / ((L : ℝ) ^ 2) := by
      have h1 := traceDist_cholesky_sq_le (σ i) (σ j) (W i) (W j) (hW_mat i) (hW_mat j)
      have h2 := mul_le_mul_of_nonneg_left hfrob_le (by norm_num : (0 : ℝ) ≤ 4)
      refine h1.trans (h2.trans_eq ?_)
      ring
    have hratio_lt : (32 * (D : ℝ) * (r : ℝ)) / ((L : ℝ) ^ 2) < δ ^ 2 := by
      have hδ2_pos : 0 < δ ^ 2 := sq_pos_of_pos hδ
      have hL2_pos : 0 < (L : ℝ) ^ 2 := sq_pos_of_pos hL_pos
      have hlt_L : (32 * (D : ℝ) * (r : ℝ)) / (δ ^ 2) < (L : ℝ) := by
        dsimp only [L]
        push_cast
        exact Nat.lt_floor_add_one _
      have hL_le_L2 : (L : ℝ) ≤ (L : ℝ) ^ 2 := by nlinarith
      have hlt_L2 : (32 * (D : ℝ) * (r : ℝ)) / (δ ^ 2) < (L : ℝ) ^ 2 := hlt_L.trans_le hL_le_L2
      rw [div_lt_iff₀ hL2_pos]
      have hm := (div_lt_iff₀ hδ2_pos).mp hlt_L2
      linarith
    have htd_ge : δ ≤ traceDist (σ i).mat (σ j).mat := hsep i j hne
    have htd_sq_ge : δ ^ 2 ≤ (traceDist (σ i).mat (σ j).mat) ^ 2 := by nlinarith
    linarith
  have hcard_inj := Fintype.card_le_of_injective gridMap hgrid_inj
  have hdom : Fintype.card (Fin M) = M := Fintype.card_fin M
  have hcod : Fintype.card (Coord → Fin (L + 1)) = (L + 1) ^ (2 * D * r) := by
    rw [Fintype.card_fun, Fintype.card_fin]
    congr 1
    dsimp only [Coord, D]
    simp only [Fintype.card_prod, Fintype.card_fin]
    ring
  rw [hdom, hcod] at hcard_inj
  simpa only [L, D, Nat.add_assoc] using hcard_inj

/-! ### Verbatim Section 6 Identification Definitions (`arXiv:2306.12416v3`, Defs. 36–37, pp. 17–18) -/

/-- **Definition 36 (`arXiv:2306.12416v3`, p. 17)**:
An `(n, M, lam₁, lam₂)` classical identification code for a quantum channel `N : A → B` consists of
`M` input density states `ρ_i ∈ D(A^{⊗ n})` and `M` test effects `0 ≼ D_i ≼ I_{B^{⊗ n}}` with
Type-I miss error `≤ lam₁` and Type-II false-alarm error `≤ lam₂`. -/
structure ClassicalIDCode (N : CPTPMap A B) (n M : ℕ) (lam₁ lam₂ : ℝ) where
  codeword : Fin M → DensityState (Fin n → A)
  effect : Fin M → Matrix (Fin n → B) (Fin n → B) ℂ
  effect_pos : ∀ i : Fin M, (effect i).PosSemidef
  effect_le_one : ∀ i : Fin M, (1 - effect i).PosSemidef
  typeI_err : ∀ i : Fin M,
    1 - lam₁ ≤ (effect i * ((N.tensorPow n).mapState (codeword i)).mat).trace.re
  typeII_err : ∀ i j : Fin M, i ≠ j →
    (effect j * ((N.tensorPow n).mapState (codeword i)).mat).trace.re ≤ lam₂

/-- Distinct codewords in any `(n, M, lam₁, lam₂)`-ID code have output trace distance `≥ 1 - lam₁ - lam₂`. -/
lemma idCode_pairwise_output_traceDist_ge {N : CPTPMap A B} {n M : ℕ} {lam₁ lam₂ : ℝ}
    (code : ClassicalIDCode N n M lam₁ lam₂) {i j : Fin M} (hij : i ≠ j) :
    1 - lam₁ - lam₂ ≤
      traceDist ((N.tensorPow n).mapState (code.codeword i)).mat
        ((N.tensorPow n).mapState (code.codeword j)).mat := by
  let ωi := (N.tensorPow n).mapState (code.codeword i)
  let ωj := (N.tensorPow n).mapState (code.codeword j)
  have h1 := code.typeI_err i
  have h2 := code.typeII_err j i hij.symm
  have hdiff_h : (ωi.mat - ωj.mat).IsHermitian := ωi.isHermitian.sub ωj.isHermitian
  have hdiff_tr : (ωi.mat - ωj.mat).trace = 0 := by
    rw [Matrix.trace_sub, ωi.trace_eq_one, ωj.trace_eq_one, sub_self]
  have hhel := re_trace_effect_mul_le_half_traceNormHerm hdiff_h hdiff_tr
    (code.effect_pos i) (code.effect_le_one i)
  have hsub : ((code.effect i) * (ωi.mat - ωj.mat)).trace.re =
      ((code.effect i) * ωi.mat).trace.re - ((code.effect i) * ωj.mat).trace.re := by
    rw [Matrix.mul_sub, Matrix.trace_sub, Complex.sub_re]
  unfold traceDist
  linarith

/-- **Finite-Block Resolvability Strong-Converse Bound on Identification Code Size**:
For any channel `N : A → B` (`[Nonempty A]`), blocklength `n ≥ 1`, error thresholds `lam₁ + lam₂ < 1`
(with `δ := (1 - lam₁ - lam₂) / 3 > 0`), and any `R_cov ≥ 0` satisfying `worstCaseR0 N n δ < R_cov`,
every `(n, M, lam₁, lam₂)`-ID code satisfies
`M ≤ (⌊32 * |A|^n * r / δ^2⌋₊ + 2) ^ (2 * |A|^n * r)` where `r = ⌊2^(n * R_cov)⌋₊`. -/
theorem idCode_card_le_of_worstCaseR0_lt [Nonempty A] (N : CPTPMap A B)
    {n M : ℕ} (hn : 1 ≤ n) {lam₁ lam₂ R_cov : ℝ} (hlam : lam₁ + lam₂ < 1) (_hR0 : 0 ≤ R_cov)
    (hwc : worstCaseR0 N n ((1 - lam₁ - lam₂) / 3) < R_cov)
    (code : ClassicalIDCode N n M lam₁ lam₂) :
    M ≤ (⌊(32 * ((Fintype.card A ^ n : ℕ) : ℝ) *
          ((⌊(2 : ℝ) ^ ((n : ℝ) * R_cov)⌋₊ : ℕ) : ℝ)) /
          (((1 - lam₁ - lam₂) / 3) ^ 2)⌋₊ + 2) ^
        (2 * (Fintype.card A ^ n) * ⌊(2 : ℝ) ^ ((n : ℝ) * R_cov)⌋₊) := by
  let δ : ℝ := (1 - lam₁ - lam₂) / 3
  have hδ : 0 < δ := by dsimp only [δ]; linarith
  let r : ℕ := ⌊(2 : ℝ) ^ ((n : ℝ) * R_cov)⌋₊
  have hex_hat : ∀ i : Fin M, ∃ σ_hat : DensityState (Fin n → A),
      (σ_hat.rank : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * R_cov) ∧
      traceDist ((N.tensorPow n).mapState σ_hat).mat
        ((N.tensorPow n).mapState (code.codeword i)).mat ≤ δ := by
    intro i
    have hlt : R0_eps N n δ (code.codeword i) < R_cov :=
      (le_csSup (bddAbove_range_R0_eps N hn hδ.le) ⟨code.codeword i, rfl⟩).trans_lt hwc
    obtain ⟨Ri, hRi_ach, hRi_lt⟩ : ∃ Ri ∈ {R : ℝ | IsAchievableResolvabilityRate N n δ
        (code.codeword i) R}, Ri < R_cov := by
      by_contra! hall
      exact not_le_of_gt hlt (le_csInf ⟨_, achievable_card_logb N n hδ.le (code.codeword i)⟩ hall)
    obtain ⟨σ_hat, hrank, hdist⟩ := hRi_ach
    have hn_nn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
    have hpow_le : (2 : ℝ) ^ ((n : ℝ) * Ri) ≤ (2 : ℝ) ^ ((n : ℝ) * R_cov) :=
      Real.rpow_le_rpow_of_exponent_le (by norm_num)
        (mul_le_mul_of_nonneg_left hRi_lt.le hn_nn)
    exact ⟨σ_hat, hrank.trans hpow_le, hdist⟩
  choose σ_hat hrank_pow hdist_le using hex_hat
  have hrank_nat : ∀ i : Fin M, (σ_hat i).rank ≤ r :=
    fun i => Nat.le_floor (hrank_pow i)
  have hsep_hat : ∀ i j : Fin M, i ≠ j → δ ≤ traceDist (σ_hat i).mat (σ_hat j).mat := by
    intro i j hij
    have hout_ij := idCode_pairwise_output_traceDist_ge code hij
    let ωi := (N.tensorPow n).mapState (code.codeword i)
    let ωj := (N.tensorPow n).mapState (code.codeword j)
    let τi := (N.tensorPow n).mapState (σ_hat i)
    let τj := (N.tensorPow n).mapState (σ_hat j)
    have htri1 : traceDist ωi.mat ωj.mat ≤ traceDist ωi.mat τi.mat + traceDist τi.mat ωj.mat :=
      traceDist_triangle ωi τi ωj
    have htri2 : traceDist τi.mat ωj.mat ≤ traceDist τi.mat τj.mat + traceDist τj.mat ωj.mat :=
      traceDist_triangle τi τj ωj
    have hdi : traceDist ωi.mat τi.mat ≤ δ := by
      rw [traceDist_comm]; exact hdist_le i
    have hdj : traceDist τj.mat ωj.mat ≤ δ := hdist_le j
    have hout_hat : δ ≤ traceDist τi.mat τj.mat := by
      have h3 : 3 * δ = 1 - lam₁ - lam₂ := by dsimp only [δ]; ring
      linarith
    exact hout_hat.trans (traceDist_cptp_le (N.tensorPow n) (σ_hat i) (σ_hat j))
  have hcardA : Fintype.card (Fin n → A) = Fintype.card A ^ n := by simp
  have hbound := card_low_rank_separated_le hδ σ_hat hrank_nat hsep_hat
  simpa only [hcardA, r, δ] using hbound

/-- Maximum message count `N(n, lam₁, lam₂)` of an `(n, M, lam₁, lam₂)` identification code (Def. 37). -/
def maxIDCodeSize (N : CPTPMap A B) (n : ℕ) (lam₁ lam₂ : ℝ) : ℕ :=
  sSup {M : ℕ | Nonempty (ClassicalIDCode N n M lam₁ lam₂)}

/-- **Classical Identification Capacity `C_{ID}(N)` (Definition 37, `arXiv:2306.12416v3`, p. 18)**:
`C_{ID}(N) = inf_{λ ∈ (0, 1/2)} liminf_{n → ∞} (1 / n) log₂ log₂ N(n, λ, λ)`. -/
def classicalIDCapacity (N : CPTPMap A B) : ℝ :=
  sInf ((fun lam : ℝ =>
    Filter.liminf
      (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ)))
      Filter.atTop) '' Set.Ioo 0 (1 / 2))

private lemma doubleLog_nat_nonneg (M : ℕ) :
    0 ≤ Real.logb 2 (Real.logb 2 (M : ℝ)) := by
  rcases M with _ | _ | k
  · simp
  · simp
  · have h2 : (2 : ℝ) ^ (1 : ℝ) ≤ ((k + 2 : ℕ) : ℝ) := by
      rw [Real.rpow_one]; exact_mod_cast (show 2 ≤ k + 2 by omega)
    have hpos : (0 : ℝ) < ((k + 2 : ℕ) : ℝ) := by positivity
    have h1 : 1 ≤ Real.logb 2 ((k + 2 : ℕ) : ℝ) :=
      (Real.le_logb_iff_rpow_le (by norm_num) hpos).mpr h2
    exact Real.logb_nonneg (by norm_num) h1

lemma bddAbove_resolvabilityRate_image [Nonempty A] (N : CPTPMap A B) :
    BddAbove ((fun ε : ℝ => Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop) ''
      Set.Ioi 0) := by
  refine ⟨Real.logb 2 (Fintype.card A : ℝ), ?_⟩
  rintro _ ⟨ε, hε : 0 < ε, rfl⟩
  refine Filter.limsup_le_of_le (isCoboundedUnder_worstCaseR0 N hε.le) ?_
  filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_le_card_logb N hn hε.le

lemma limsup_worstCaseR0_le_resolvabilityRate [Nonempty A] (N : CPTPMap A B)
    {ε : ℝ} (hε : 0 < ε) :
    Filter.limsup (fun n : ℕ => worstCaseR0 N n ε) Filter.atTop ≤ resolvabilityRate N :=
  le_csSup (bddAbove_resolvabilityRate_image N) ⟨ε, hε, rfl⟩

theorem resolvabilityRate_nonneg [Nonempty A] (N : CPTPMap A B) :
    0 ≤ resolvabilityRate N := by
  have h12 : (0 : ℝ) < 1 / 2 := by norm_num
  have h0 : 0 ≤ Filter.limsup (fun n : ℕ => worstCaseR0 N n (1 / 2)) Filter.atTop := by
    have hcobdd : Filter.IsCoboundedUnder (· ≥ ·) Filter.atTop
        (fun n : ℕ => worstCaseR0 N n (1 / 2)) :=
      Filter.IsBoundedUnder.isCoboundedUnder_ge (isBoundedUnder_worstCaseR0 N h12.le)
    have hinf : 0 ≤ Filter.liminf (fun n : ℕ => worstCaseR0 N n (1 / 2)) Filter.atTop := by
      refine Filter.le_liminf_of_le hcobdd ?_
      filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_nonneg N hn h12.le
    refine hinf.trans (Filter.liminf_le_limsup (isBoundedUnder_worstCaseR0 N h12.le) ?_)
    refine ⟨0, ?_⟩
    rw [Filter.eventually_map]
    filter_upwards [eventually_ge_atTop 1] with n hn using worstCaseR0_nonneg N hn h12.le
  exact h0.trans (limsup_worstCaseR0_le_resolvabilityRate N h12)

private lemma tendsto_logb_nat_div_nat_zero :
    Tendsto (fun n : ℕ => Real.logb 2 (n : ℝ) / (n : ℝ)) atTop (𝓝 0) := by
  have h1 := (Real.tendsto_pow_logb_div_mul_add_atTop (b := 2) 1 0 1 one_ne_zero).comp
    tendsto_natCast_atTop_atTop
  simpa only [Function.comp_def, pow_one, one_mul, add_zero] using h1

private lemma idCode_seq_bounded_and_limsup_le [Nonempty A] (N : CPTPMap A B)
    {lam₁ lam₂ : ℝ} (hlam : lam₁ + lam₂ < 1) (M : ℕ → ℕ)
    (hcodes : ∀ n : ℕ, 1 ≤ n → Nonempty (ClassicalIDCode N n (M n) lam₁ lam₂)) :
    Filter.IsBoundedUnder (· ≤ ·) Filter.atTop
      (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (M n : ℝ))) ∧
    Filter.limsup
      (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (M n : ℝ)))
      Filter.atTop ≤
      Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N := by
  let u : ℕ → ℝ := fun n => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (M n : ℝ))
  have hu_nn : ∀ n : ℕ, 0 ≤ u n :=
    fun n => mul_nonneg (by positivity) (doubleLog_nat_nonneg (M n))
  have hu_cobdd : Filter.IsCoboundedUnder (· ≤ ·) Filter.atTop u :=
    Filter.IsBoundedUnder.isCoboundedUnder_le
      ⟨0, by rw [Filter.eventually_map]; exact Eventually.of_forall hu_nn⟩
  let δ : ℝ := (1 - lam₁ - lam₂) / 3
  have hδ : 0 < δ := by dsimp only [δ]; linarith
  have hA_ge1 : (1 : ℝ) ≤ (Fintype.card A : ℝ) := by exact_mod_cast Fintype.card_pos (α := A)
  have hA_pos : (0 : ℝ) < (Fintype.card A : ℝ) := by positivity
  have hlogA_nn : 0 ≤ Real.logb 2 (Fintype.card A : ℝ) := Real.logb_nonneg (by norm_num) hA_ge1
  have hR_nn : 0 ≤ resolvabilityRate N := resolvabilityRate_nonneg N
  have h_majorant : ∀ η : ℝ, 0 < η →
      ∃ v : ℕ → ℝ,
        Tendsto v atTop (𝓝 (Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N + η)) ∧
        (∀ᶠ n : ℕ in atTop, u n ≤ v n) := by
    intro η hη
    let R_cov : ℝ := resolvabilityRate N + η
    have hRcov_pos : 0 < R_cov := by dsimp only [R_cov]; linarith
    let S_rate : ℝ := Real.logb 2 (Fintype.card A : ℝ) + R_cov
    have hS_pos : 0 < S_rate := by dsimp only [S_rate]; linarith
    let C_δ : ℝ := 32 / (δ ^ 2) + 2
    have hC_gt2 : 2 < C_δ := by
      have hpos : 0 < 32 / (δ ^ 2) := div_pos (by norm_num) (sq_pos_of_pos hδ)
      dsimp only [C_δ]; linarith
    have hlogC_gt1 : 1 < Real.logb 2 C_δ :=
      (Real.lt_logb_iff_rpow_lt (by norm_num) (by linarith)).mpr (by simpa using hC_gt2)
    let B_const : ℝ := Real.logb 2 C_δ + S_rate
    have hlog2B_pos : 0 < Real.logb 2 (2 * B_const) :=
      Real.logb_pos (by norm_num) (by dsimp only [B_const]; linarith [hlogC_gt1, hS_pos])
    let v : ℕ → ℝ := fun n =>
      S_rate + Real.logb 2 (2 * B_const) / (n : ℝ) + Real.logb 2 (n : ℝ) / (n : ℝ)
    have hv_tend : Tendsto v atTop (𝓝 S_rate) := by
      have ht1 := (tendsto_const_nhds (x := S_rate)).add
        (tendsto_const_div_nat_zero (Real.logb 2 (2 * B_const)))
      have ht2 := ht1.add tendsto_logb_nat_div_nat_zero
      simpa only [v, add_zero] using ht2
    have hlim_wc : Filter.limsup (fun n : ℕ => worstCaseR0 N n δ) Filter.atTop < R_cov :=
      (limsup_worstCaseR0_le_resolvabilityRate N hδ).trans_lt (by dsimp only [R_cov]; linarith)
    have hev_wc := Filter.eventually_lt_of_limsup_lt hlim_wc (isBoundedUnder_worstCaseR0 N hδ.le)
    refine ⟨v, by simpa only [S_rate, R_cov, add_assoc] using hv_tend, ?_⟩
    filter_upwards [eventually_ge_atTop 1, hev_wc] with n hn hwc_n
    have hn_pos : (0 : ℝ) < (n : ℝ) := by exact_mod_cast (show 0 < n by omega)
    have hn_ge1 : (1 : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    have hlogn_nn : 0 ≤ Real.logb 2 (n : ℝ) := Real.logb_nonneg (by norm_num) hn_ge1
    obtain ⟨code⟩ := hcodes n hn
    have hM_le := idCode_card_le_of_worstCaseR0_lt N hn hlam hRcov_pos.le hwc_n code
    rcases le_or_gt (M n) 1 with hM1 | hM2
    · have hu0 : u n = 0 := by
        have h01 : M n = 0 ∨ M n = 1 := by omega
        rcases h01 with hm | hm <;> simp [u, hm]
      rw [hu0]
      exact add_nonneg (add_nonneg hS_pos.le (div_nonneg hlog2B_pos.le hn_pos.le))
        (div_nonneg hlogn_nn hn_pos.le)
    · have hM_ge2 : (2 : ℝ) ≤ (M n : ℝ) := by exact_mod_cast (show 2 ≤ M n by omega)
      have hM_pos : (0 : ℝ) < (M n : ℝ) := by linarith
      let Dn : ℕ := Fintype.card A ^ n
      let rn : ℕ := ⌊(2 : ℝ) ^ ((n : ℝ) * R_cov)⌋₊
      let Ln2 : ℕ := ⌊(32 * (Dn : ℝ) * (rn : ℝ)) / (δ ^ 2)⌋₊ + 2
      have hrn_pos_nat : 1 ≤ rn := by
        dsimp only [rn]
        refine Nat.le_floor ?_
        have h0 : (2 : ℝ) ^ (0 : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * R_cov) :=
          Real.rpow_le_rpow_of_exponent_le (by norm_num) (by positivity)
        simpa using h0
      have hDn_pos_nat : 1 ≤ Dn := Nat.one_le_pow n _ Fintype.card_pos
      have hDr_ge1 : (1 : ℝ) ≤ (Dn : ℝ) * (rn : ℝ) := by
        exact_mod_cast Nat.mul_le_mul hDn_pos_nat hrn_pos_nat
      have hDr_le : (Dn : ℝ) * (rn : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * S_rate) := by
        have hD_eq : (Dn : ℝ) = (2 : ℝ) ^ ((n : ℝ) * Real.logb 2 (Fintype.card A : ℝ)) := by
          dsimp only [Dn]; push_cast
          rw [mul_comm, Real.rpow_mul (by norm_num),
            Real.rpow_logb (by norm_num) (by norm_num) hA_pos, Real.rpow_natCast]
        have hr_le : (rn : ℝ) ≤ (2 : ℝ) ^ ((n : ℝ) * R_cov) := Nat.floor_le (by positivity)
        calc (Dn : ℝ) * (rn : ℝ)
            ≤ ((2 : ℝ) ^ ((n : ℝ) * Real.logb 2 (Fintype.card A : ℝ))) *
                ((2 : ℝ) ^ ((n : ℝ) * R_cov)) := by
              rw [← hD_eq]; exact mul_le_mul_of_nonneg_left hr_le (by positivity)
          _ = (2 : ℝ) ^ ((n : ℝ) * S_rate) := by
              conv_rhs =>
                dsimp only [S_rate]
                rw [mul_add, Real.rpow_add (by norm_num)]
      have hLn2_le : (Ln2 : ℝ) ≤ C_δ * (2 : ℝ) ^ ((n : ℝ) * S_rate) := by
        have hfl : (⌊(32 * (Dn : ℝ) * (rn : ℝ)) / (δ ^ 2)⌋₊ : ℝ) ≤
            (32 * (Dn : ℝ) * (rn : ℝ)) / (δ ^ 2) := Nat.floor_le (by positivity)
        have h1 : (Ln2 : ℝ) ≤ C_δ * ((Dn : ℝ) * (rn : ℝ)) := by
          dsimp only [Ln2, C_δ]; push_cast
          have hrew : (32 * (Dn : ℝ) * (rn : ℝ)) / (δ ^ 2) =
              (32 / (δ ^ 2)) * ((Dn : ℝ) * (rn : ℝ)) := by ring
          have hexp : (32 / (δ ^ 2) + 2) * ((Dn : ℝ) * (rn : ℝ)) =
              (32 / (δ ^ 2)) * ((Dn : ℝ) * (rn : ℝ)) + 2 * ((Dn : ℝ) * (rn : ℝ)) := by ring
          linarith [hfl, hDr_ge1]
        exact h1.trans (mul_le_mul_of_nonneg_left hDr_le (by linarith))
      have hLn2_pos : (0 : ℝ) < (Ln2 : ℝ) := by dsimp only [Ln2]; positivity
      have hlogLn2_le : Real.logb 2 (Ln2 : ℝ) ≤ B_const * (n : ℝ) := by
        have h1 := Real.logb_le_logb_of_le (by norm_num : (1 : ℝ) < 2) hLn2_pos hLn2_le
        have hrp_ne : ((2 : ℝ) ^ ((n : ℝ) * S_rate)) ≠ 0 :=
          (Real.rpow_pos_of_pos (by norm_num) _).ne'
        rw [Real.logb_mul (by linarith) hrp_ne,
          Real.logb_rpow (by norm_num) (by norm_num)] at h1
        have h2 : Real.logb 2 C_δ + (n : ℝ) * S_rate ≤ B_const * (n : ℝ) := by
          dsimp only [B_const]
          have hmulC : Real.logb 2 C_δ ≤ Real.logb 2 C_δ * (n : ℝ) :=
            le_mul_of_one_le_right (by linarith [hlogC_gt1]) hn_ge1
          linarith
        exact h1.trans h2
      have hM_cast_le : (M n : ℝ) ≤ ((Ln2 : ℝ) ^ (2 * Dn * rn)) := by
        dsimp only [Ln2, Dn, rn, δ]; exact_mod_cast hM_le
      have hlogM_ge1 : 1 ≤ Real.logb 2 (M n : ℝ) :=
        (Real.le_logb_iff_rpow_le (by norm_num) hM_pos).mpr (by simpa using hM_ge2)
      have hlogM_le : Real.logb 2 (M n : ℝ) ≤
          (2 * B_const) * (n : ℝ) * ((2 : ℝ) ^ ((n : ℝ) * S_rate)) := by
        have h1 := Real.logb_le_logb_of_le (by norm_num : (1 : ℝ) < 2) hM_pos hM_cast_le
        rw [Real.logb_pow] at h1
        have hcast_exp : ((2 * Dn * rn : ℕ) : ℝ) ≤ 2 * ((2 : ℝ) ^ ((n : ℝ) * S_rate)) := by
          push_cast
          have hm := mul_le_mul_of_nonneg_left hDr_le (by norm_num : (0 : ℝ) ≤ 2)
          linarith
        have hLn2_ge2 : (2 : ℝ) ≤ (Ln2 : ℝ) := by
          dsimp only [Ln2]; exact_mod_cast Nat.le_add_left 2 _
        have hlogLn2_nn : 0 ≤ Real.logb 2 (Ln2 : ℝ) :=
          Real.logb_nonneg (by norm_num) (by linarith)
        calc Real.logb 2 (M n : ℝ)
            ≤ ((2 * Dn * rn : ℕ) : ℝ) * Real.logb 2 (Ln2 : ℝ) := h1
          _ ≤ (2 * ((2 : ℝ) ^ ((n : ℝ) * S_rate))) * (B_const * (n : ℝ)) :=
              mul_le_mul hcast_exp hlogLn2_le hlogLn2_nn (by positivity)
          _ = (2 * B_const) * (n : ℝ) * ((2 : ℝ) ^ ((n : ℝ) * S_rate)) := by ring
      have hlog2M_le : Real.logb 2 (Real.logb 2 (M n : ℝ)) ≤
          Real.logb 2 (2 * B_const) + Real.logb 2 (n : ℝ) + (n : ℝ) * S_rate := by
        have h1 := Real.logb_le_logb_of_le (by norm_num : (1 : ℝ) < 2)
          (lt_of_lt_of_le zero_lt_one hlogM_ge1) hlogM_le
        have hrp_ne : ((2 : ℝ) ^ ((n : ℝ) * S_rate)) ≠ 0 :=
          (Real.rpow_pos_of_pos (by norm_num) _).ne'
        rw [Real.logb_mul (mul_ne_zero (by linarith) hn_pos.ne') hrp_ne,
          Real.logb_mul (by linarith) hn_pos.ne',
          Real.logb_rpow (by norm_num) (by norm_num)] at h1
        exact h1
      have hmul := mul_le_mul_of_nonneg_left hlog2M_le (by positivity : (0 : ℝ) ≤ 1 / (n : ℝ))
      refine hmul.trans (le_of_eq ?_)
      dsimp only [v]
      field_simp [hn_pos.ne']
      ring
  obtain ⟨v₁, hv₁_tend, hv₁_le⟩ := h_majorant 1 zero_lt_one
  have hu_bdd : Filter.IsBoundedUnder (· ≤ ·) Filter.atTop u :=
    hv₁_tend.isBoundedUnder_le.mono_le hv₁_le
  refine ⟨hu_bdd, ?_⟩
  by_contra hgt
  push Not at hgt
  let η₀ : ℝ := (Filter.limsup u Filter.atTop -
    (Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N)) / 2
  have hη₀_pos : 0 < η₀ := by dsimp only [η₀]; linarith
  obtain ⟨v₀, hv₀_tend, hv₀_le⟩ := h_majorant η₀ hη₀_pos
  have hlim_le := Filter.limsup_le_limsup hv₀_le hu_cobdd hv₀_tend.isBoundedUnder_le
  rw [hv₀_tend.limsup_eq] at hlim_le
  dsimp only [η₀] at hlim_le
  linarith

/-- **THEOREM 6A (Universal Strong-Converse Identification Bound via `resolvabilityRate`)**:
For every finite-dimensional quantum channel `N : A → B` (`[Nonempty A]`), ALL error thresholds
`lam₁ + lam₂ < 1`, and ANY sequence `M : ℕ → ℕ` of `(n, M n, lam₁, lam₂)` identification codes,
`limsup_{n → ∞} (1 / n) log₂ log₂ (M n) ≤ log₂ |A| + R(N)`. -/
theorem idCode_strongConverse_limsup_le [Nonempty A] (N : CPTPMap A B)
    {lam₁ lam₂ : ℝ} (hlam : lam₁ + lam₂ < 1) (M : ℕ → ℕ)
    (hcodes : ∀ n : ℕ, 1 ≤ n → Nonempty (ClassicalIDCode N n (M n) lam₁ lam₂)) :
    Filter.limsup
      (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (M n : ℝ)))
      Filter.atTop ≤
      Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N :=
  (idCode_seq_bounded_and_limsup_le N hlam M hcodes).2

/-- Trivial 1-message identification code (`M = 1`, `effect = 1`) exists whenever `0 ≤ lam₁`. -/
lemma nonempty_one_msg_idCode [Nonempty A] (N : CPTPMap A B) (n : ℕ)
    {lam₁ lam₂ : ℝ} (hlam₁ : 0 ≤ lam₁) :
    Nonempty (ClassicalIDCode N n 1 lam₁ lam₂) := by
  refine ⟨{
    codeword := fun _ => DensityState.maximallyMixed (Fin n → A)
    effect := fun _ => 1
    effect_pos := fun _ => Matrix.PosSemidef.one
    effect_le_one := fun _ => by simpa using Matrix.PosSemidef.zero
    typeI_err := fun _ => by
      rw [Matrix.one_mul, ((N.tensorPow n).mapState _).trace_eq_one, Complex.one_re]
      linarith
    typeII_err := fun i j hij => absurd (Subsingleton.elim i j) hij
  }⟩

/-- **THEOREM 6B (Universal Resolvability Upper Bound on `classicalIDCapacity`)**:
For every finite-dimensional quantum channel `N : A → B` (`[Nonempty A]`),
`0 ≤ C_{ID}(N)` and `C_{ID}(N) ≤ log₂ |A| + R(N)`. -/
theorem classicalIDCapacity_le_logb_card_add_resolvabilityRate [Nonempty A]
    (N : CPTPMap A B) :
    0 ≤ classicalIDCapacity N ∧
    classicalIDCapacity N ≤
      Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N := by
  have hlam_sandwich : ∀ lam ∈ Set.Ioo (0 : ℝ) (1 / 2),
      0 ≤ Filter.liminf
        (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ)))
        Filter.atTop ∧
      Filter.liminf
        (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ)))
        Filter.atTop ≤
        Real.logb 2 (Fintype.card A : ℝ) + resolvabilityRate N := by
    rintro lam ⟨hlam0, hlam_half⟩
    have hlam : lam + lam < 1 := by linarith
    let δ : ℝ := (1 - lam - lam) / 3
    have hδ : 0 < δ := by dsimp only [δ]; linarith
    let R_top : ℝ := Real.logb 2 (Fintype.card A : ℝ) + 1
    have hRtop_pos : 0 < R_top := by
      have hA1 : (1 : ℝ) ≤ (Fintype.card A : ℝ) := by exact_mod_cast Fintype.card_pos (α := A)
      have hnn := Real.logb_nonneg (by norm_num : (1 : ℝ) < 2) hA1
      dsimp only [R_top]; linarith
    have hmax_mem : ∀ n : ℕ, 1 ≤ n →
        Nonempty (ClassicalIDCode N n (maxIDCodeSize N n lam lam) lam lam) := by
      intro n hn
      let S_n : Set ℕ := {M : ℕ | Nonempty (ClassicalIDCode N n M lam lam)}
      have hne_Sn : S_n.Nonempty := ⟨1, nonempty_one_msg_idCode N n hlam0.le⟩
      have hwc_lt : worstCaseR0 N n δ < R_top := by
        have hle := worstCaseR0_le_card_logb N hn hδ.le
        dsimp only [R_top]; linarith
      have hbdd_Sn : BddAbove S_n :=
        ⟨_, fun _ ⟨c⟩ => idCode_card_le_of_worstCaseR0_lt N hn hlam hRtop_pos.le hwc_lt c⟩
      exact Nat.sSup_mem hne_Sn hbdd_Sn
    let u : ℕ → ℝ := fun n =>
      (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ))
    have hu_nn : ∀ n : ℕ, 0 ≤ u n :=
      fun n => mul_nonneg (by positivity) (doubleLog_nat_nonneg _)
    obtain ⟨hu_bdd_le, hsup_le⟩ :=
      idCode_seq_bounded_and_limsup_le N hlam (fun n => maxIDCodeSize N n lam lam) hmax_mem
    have hu_bdd_ge : Filter.IsBoundedUnder (· ≥ ·) Filter.atTop u :=
      ⟨0, by rw [Filter.eventually_map]; exact Eventually.of_forall hu_nn⟩
    have hu_cobdd_ge : Filter.IsCoboundedUnder (· ≥ ·) Filter.atTop u :=
      Filter.IsBoundedUnder.isCoboundedUnder_ge hu_bdd_le
    refine ⟨Filter.le_liminf_of_le hu_cobdd_ge (Eventually.of_forall hu_nn),
      (Filter.liminf_le_limsup hu_bdd_le hu_bdd_ge).trans hsup_le⟩
  unfold classicalIDCapacity
  have h14 : (1 / 4 : ℝ) ∈ Set.Ioo (0 : ℝ) (1 / 2) := by constructor <;> norm_num
  have hmem14 := Set.mem_image_of_mem
    (fun lam : ℝ => Filter.liminf
      (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ)))
      Filter.atTop) h14
  have hbdd_below : BddBelow
      ((fun lam : ℝ => Filter.liminf
        (fun n : ℕ => (1 / (n : ℝ)) * Real.logb 2 (Real.logb 2 (maxIDCodeSize N n lam lam : ℝ)))
        Filter.atTop) '' Set.Ioo 0 (1 / 2)) := by
    refine ⟨0, ?_⟩
    rintro _ ⟨lam, hlam, rfl⟩
    exact (hlam_sandwich lam hlam).1
  refine ⟨le_csInf ⟨_, hmem14⟩ (by rintro _ ⟨lam, hlam, rfl⟩; exact (hlam_sandwich lam hlam).1),
    (csInf_le hbdd_below hmem14).trans (hlam_sandwich (1 / 4) h14).2⟩

/-- **Channel Simulation Monotonicity of Identification Codes**:
If `N₁ = D₁ ∘ N₂ ∘ E₁` (1-shot CPTP simulation), then every `(n, M, lam₁, lam₂)` identification code
for `N₁` induces an `(n, M, lam₁, lam₂)` identification code for `N₂`. -/
lemma idCode_of_simulation {A₁ B₁ A₂ B₂ : Type}
    [Fintype A₁] [DecidableEq A₁] [Fintype B₁] [DecidableEq B₁]
    [Fintype A₂] [DecidableEq A₂] [Fintype B₂] [DecidableEq B₂]
    (N₁ : CPTPMap A₁ B₁) (N₂ : CPTPMap A₂ B₂)
    (E₁ : CPTPMap A₁ A₂) (D₁ : CPTPMap B₂ B₁)
    (hsim : ∀ X, (D₁.comp (N₂.comp E₁)).apply X = N₁.apply X)
    {n M : ℕ} {lam₁ lam₂ : ℝ} (code : ClassicalIDCode N₁ n M lam₁ lam₂) :
    Nonempty (ClassicalIDCode N₂ n M lam₁ lam₂) := by
  have hout_eq : ∀ ω : DensityState (Fin n → A₁),
      (D₁.tensorPow n).mapState ((N₂.tensorPow n).mapState ((E₁.tensorPow n).mapState ω)) =
        (N₁.tensorPow n).mapState ω := by
    intro ω
    rw [← N₂.tensorPow_comp_mapState E₁ n ω, ← D₁.tensorPow_comp_mapState (N₂.comp E₁) n ω]
    apply DensityState.ext
    exact CPTPMap.tensorPow_apply_congr (D₁.comp (N₂.comp E₁)) N₁ hsim n ω.mat
  refine ⟨{
    codeword := fun i => (E₁.tensorPow n).mapState (code.codeword i)
    effect := fun i => (D₁.tensorPow n).dualApply (code.effect i)
    effect_pos := fun i => (D₁.tensorPow n).dualApply_posSemidef (code.effect_pos i)
    effect_le_one := fun i => by
      have h1 : 1 - (D₁.tensorPow n).dualApply (code.effect i) =
          (D₁.tensorPow n).dualApply (1 - code.effect i) := by
        rw [(D₁.tensorPow n).dualApply_sub, (D₁.tensorPow n).dualApply_one]
      rw [h1]
      exact (D₁.tensorPow n).dualApply_posSemidef (code.effect_le_one i)
    typeI_err := fun i => by
      rw [← (D₁.tensorPow n).trace_mul_apply]
      change 1 - lam₁ ≤ (code.effect i *
        ((D₁.tensorPow n).mapState
          ((N₂.tensorPow n).mapState ((E₁.tensorPow n).mapState (code.codeword i)))).mat).trace.re
      rw [hout_eq]
      exact code.typeI_err i
    typeII_err := fun i j hij => by
      rw [← (D₁.tensorPow n).trace_mul_apply]
      change (code.effect j *
        ((D₁.tensorPow n).mapState
          ((N₂.tensorPow n).mapState ((E₁.tensorPow n).mapState (code.codeword i)))).mat).trace.re ≤ lam₂
      rw [hout_eq]
      exact code.typeII_err i j hij
  }⟩

/-- **Mutual Simulation Invariance of `classicalIDCapacity`**:
If `N₁` and `N₂` mutually simulate each other via 1-shot CPTP pre/post-processing, then
`C_{ID}(N₁) = C_{ID}(N₂)`. -/
theorem classicalIDCapacity_eq_of_mutual_simulation {A₁ B₁ A₂ B₂ : Type}
    [Fintype A₁] [DecidableEq A₁] [Fintype B₁] [DecidableEq B₁]
    [Fintype A₂] [DecidableEq A₂] [Fintype B₂] [DecidableEq B₂]
    (N₁ : CPTPMap A₁ B₁) (N₂ : CPTPMap A₂ B₂)
    (E₁₂ : CPTPMap A₁ A₂) (D₁₂ : CPTPMap B₂ B₁)
    (E₂₁ : CPTPMap A₂ A₁) (D₂₁ : CPTPMap B₁ B₂)
    (h12 : ∀ X, (D₁₂.comp (N₂.comp E₁₂)).apply X = N₁.apply X)
    (h21 : ∀ X, (D₂₁.comp (N₁.comp E₂₁)).apply X = N₂.apply X) :
    classicalIDCapacity N₁ = classicalIDCapacity N₂ := by
  have hset : ∀ (n : ℕ) (lam₁ lam₂ : ℝ),
      {M : ℕ | Nonempty (ClassicalIDCode N₁ n M lam₁ lam₂)} =
        {M : ℕ | Nonempty (ClassicalIDCode N₂ n M lam₁ lam₂)} := by
    intro n lam₁ lam₂
    ext M; constructor
    · rintro ⟨c⟩; exact idCode_of_simulation N₁ N₂ E₁₂ D₁₂ h12 c
    · rintro ⟨c⟩; exact idCode_of_simulation N₂ N₁ E₂₁ D₂₁ h21 c
  have hmax : maxIDCodeSize N₁ = maxIDCodeSize N₂ := by
    ext n lam₁ lam₂; simp [maxIDCodeSize, hset]
  simp [classicalIDCapacity, hmax]

/-- Both `partialTraceChannel B E` and `bistochasticDepol B E` have the exact same classical
identification capacity as the noiseless channel `CPTPMap.id B` (whose upper bound is `2 log₂ |B|`
by Theorem 6B!). -/
theorem classicalIDCapacity_partialTrace_and_bistochasticDepol_eq_id
    {B E : Type} [Fintype B] [DecidableEq B] [Nonempty B]
    [Fintype E] [DecidableEq E] [Nonempty E] :
    classicalIDCapacity (partialTraceChannel B E) = classicalIDCapacity (CPTPMap.id B) ∧
    classicalIDCapacity (bistochasticDepol B E) = classicalIDCapacity (CPTPMap.id B) ∧
    classicalIDCapacity (CPTPMap.id B) ≤ 2 * Real.logb 2 (Fintype.card B : ℝ) := by
  let e₀ : E := Classical.arbitrary E
  have h1 : classicalIDCapacity (partialTraceChannel B E) = classicalIDCapacity (CPTPMap.id B) := by
    refine classicalIDCapacity_eq_of_mutual_simulation
      (partialTraceChannel B E) (CPTPMap.id B)
      (partialTraceChannel B E) (CPTPMap.id B)
      (ancillaEmbed B e₀) (CPTPMap.id B)
      (fun X => by simp)
      (fun X => by
        simp only [CPTPMap.comp_apply, CPTPMap.id_apply]
        have h := partialTrace_comp_ancillaEmbed (B := B) e₀ X
        rwa [CPTPMap.comp_apply] at h)
  have h2 : classicalIDCapacity (bistochasticDepol B E) =
      classicalIDCapacity (partialTraceChannel B E) := by
    refine classicalIDCapacity_eq_of_mutual_simulation
      (bistochasticDepol B E) (partialTraceChannel B E)
      (CPTPMap.id (B × E)) (prepMaximallyMixed B E)
      (CPTPMap.id (B × E)) (partialTraceChannel B E)
      (fun X => by simp [bistochasticDepol])
      (fun X => by
        unfold bistochasticDepol
        simp only [CPTPMap.comp_apply, CPTPMap.id_apply]
        have h := partialTrace_comp_prepMaximallyMixed (B := B) (E := E) ((partialTraceChannel B E).apply X)
        rwa [CPTPMap.comp_apply] at h)
  have h3 : classicalIDCapacity (CPTPMap.id B) ≤ 2 * Real.logb 2 (Fintype.card B : ℝ) := by
    have hle := (classicalIDCapacity_le_logb_card_add_resolvabilityRate (CPTPMap.id B)).2
    have hR_id : resolvabilityRate (CPTPMap.id B) = Real.logb 2 (Fintype.card B : ℝ) := by
      have hiso := (equality_isometricChannel (A := B) (B := B) 1 (by simp)).1
      have heq : isometricChannel (A := B) (B := B) 1 (by simp) = CPTPMap.id B := rfl
      rwa [heq] at hiso
    rw [hR_id] at hle
    linarith
  exact ⟨h1, h2.trans h1, h3⟩

/-- **THEOREM 6C (Strict Sharpening of Atif–Pradhan–Winter Theorem 40 Across `N_{d, k}` and `U_{depol, d, k}`)**:
For all `d ≥ 2, k ≥ 2`, our Theorem 6B bound `log₂ |A| + R(N)` strictly improves upon
Theorem 40 (`arXiv:2306.12416v3`, p. 20: `log₂ |A| + Q̂(N)`) by `min (log₂ d) (log₂ k) > 0` bits
for BOTH `partialTraceChannel (Fin d) (Fin k)` and the equal-dimension bistochastic channel
`bistochasticDepol (Fin d) (Fin k)` (reducing `3 log₂ d` to the tight `2 log₂ d` value when `d = k`). -/
theorem strict_sharpening_over_theorem40 (d k : ℕ) (hd : 2 ≤ d) (hk : 2 ≤ k) :
    have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
    have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
    let N_pt := partialTraceChannel (Fin d) (Fin k)
    let U_dp := bistochasticDepol (Fin d) (Fin k)
    let dimA : ℝ := (Fintype.card (Fin d × Fin k) : ℝ)
    classicalIDCapacity N_pt ≤ Real.logb 2 dimA + resolvabilityRate N_pt ∧
    classicalIDCapacity U_dp ≤ Real.logb 2 dimA + resolvabilityRate U_dp ∧
    (Real.logb 2 dimA + strongConverseQuantumCapacity N_pt) -
      (Real.logb 2 dimA + resolvabilityRate N_pt) =
      min (Real.logb 2 (d : ℝ)) (Real.logb 2 (k : ℝ)) ∧
    (Real.logb 2 dimA + strongConverseQuantumCapacity U_dp) -
      (Real.logb 2 dimA + resolvabilityRate U_dp) =
      min (Real.logb 2 (d : ℝ)) (Real.logb 2 (k : ℝ)) ∧
    0 < min (Real.logb 2 (d : ℝ)) (Real.logb 2 (k : ℝ)) := by
  have : Nonempty (Fin d) := ⟨⟨0, by omega⟩⟩
  have : Nonempty (Fin k) := ⟨⟨0, by omega⟩⟩
  dsimp only
  have hd_gt1 : (1 : ℝ) < (d : ℝ) := by exact_mod_cast (show 1 < d by omega)
  have hk_gt1 : (1 : ℝ) < (k : ℝ) := by exact_mod_cast (show 1 < k by omega)
  have hlogd_pos : 0 < Real.logb 2 (d : ℝ) := Real.logb_pos (by norm_num) hd_gt1
  have hlogk_pos : 0 < Real.logb 2 (k : ℝ) := Real.logb_pos (by norm_num) hk_gt1
  have hmin_pos : 0 < min (Real.logb 2 (d : ℝ)) (Real.logb 2 (k : ℝ)) :=
    lt_min hlogd_pos hlogk_pos
  have hRpt : resolvabilityRate (partialTraceChannel (Fin d) (Fin k)) =
      max (Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ)) 0 := by
    simpa using resolvabilityRate_partialTraceChannel (B := Fin d) (E := Fin k)
  have hQpt : strongConverseQuantumCapacity (partialTraceChannel (Fin d) (Fin k)) =
      Real.logb 2 (d : ℝ) := by
    simpa using (capacities_partialTraceChannel (B := Fin d) (E := Fin k)).2
  obtain ⟨hRdp, _, hQdp⟩ :=
    resolvabilityRate_and_capacities_bistochasticDepol (B := Fin d) (E := Fin k)
  simp only [Fintype.card_fin] at hRdp hQdp
  have hgap_eq : Real.logb 2 (d : ℝ) - max (Real.logb 2 (d : ℝ) - Real.logb 2 (k : ℝ)) 0 =
      min (Real.logb 2 (d : ℝ)) (Real.logb 2 (k : ℝ)) := by
    by_cases hle : Real.logb 2 (d : ℝ) ≤ Real.logb 2 (k : ℝ)
    · rw [max_eq_right (by linarith), min_eq_left hle]; ring
    · push Not at hle
      rw [max_eq_left (by linarith), min_eq_right hle.le]; ring
  refine ⟨(classicalIDCapacity_le_logb_card_add_resolvabilityRate _).2,
    (classicalIDCapacity_le_logb_card_add_resolvabilityRate _).2, ?_, ?_, hmin_pos⟩
  · rw [hQpt, hRpt]; linarith
  · rw [hQdp, hRdp]; linarith

end ClassicalIdentification

end QuantumResolvabilityVsCapacity

#print axioms QuantumResolvabilityVsCapacity.traceDist_cptp_le
#print axioms QuantumResolvabilityVsCapacity.traceDist_maximallyMixed_ge
#print axioms QuantumResolvabilityVsCapacity.code_bound_of_isometric_sector
#print axioms QuantumResolvabilityVsCapacity.capacities_eq_logb_of_retract_and_sector
#print axioms QuantumResolvabilityVsCapacity.rank_partialTraceMat_le
#print axioms QuantumResolvabilityVsCapacity.exists_low_rank_preimage_partialTrace
#print axioms QuantumResolvabilityVsCapacity.resolvabilityRate_partialTraceChannel
#print axioms QuantumResolvabilityVsCapacity.refutation_conjecture33_partialTrace
#print axioms QuantumResolvabilityVsCapacity.refutation_equality_bistochasticDepol
#print axioms QuantumResolvabilityVsCapacity.strict_positive_gap_bistochasticDepol
#print axioms QuantumResolvabilityVsCapacity.equality_bistochasticDeph
#print axioms QuantumResolvabilityVsCapacity.equality_completeDephasing
#print axioms QuantumResolvabilityVsCapacity.equality_isometricChannel
#print axioms QuantumResolvabilityVsCapacity.injective_preimage_unique
#print axioms QuantumResolvabilityVsCapacity.degradable_coherentInfo_constant_on_fibres
#print axioms QuantumResolvabilityVsCapacity.m32_single_copy_pure_preimage
#print axioms QuantumResolvabilityVsCapacity.m32_two_copy_even_parity_unique
#print axioms QuantumResolvabilityVsCapacity.traceDist_comm
#print axioms QuantumResolvabilityVsCapacity.traceDist_triangle
#print axioms QuantumResolvabilityVsCapacity.card_low_rank_separated_le
#print axioms QuantumResolvabilityVsCapacity.idCode_card_le_of_worstCaseR0_lt
#print axioms QuantumResolvabilityVsCapacity.idCode_strongConverse_limsup_le
#print axioms QuantumResolvabilityVsCapacity.classicalIDCapacity_le_logb_card_add_resolvabilityRate
#print axioms QuantumResolvabilityVsCapacity.classicalIDCapacity_partialTrace_and_bistochasticDepol_eq_id
#print axioms QuantumResolvabilityVsCapacity.strict_sharpening_over_theorem40
