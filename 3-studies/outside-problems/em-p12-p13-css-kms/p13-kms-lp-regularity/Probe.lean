/-
  p13-kms-lp-regularity/Probe.lean
  Obelisk canon probe for Strike 2 (`strong-lp-regularity-from-kms-symmetry`,
  arXiv:2609.20753 Sec. 3.1 / Kastoryano-Temme arXiv:1207.3261 Def. 8 & Props. 8, 13).

  Imports read-only `Obelisk`, `ObeliskV6.Analysis.Substrate.ExteriorPositivity`, and
  `ObeliskV6.Analysis.Substrate.ExteriorSchatten` from `obelisk-v7` with ZERO Lake builds.
  Provides:
    1. Axiom checks on `Obelisk.recovery_iff_constant_on_fibres` and the anchored
       `ExteriorPositivity` / `ExteriorSchatten` theorems.
    2. Exact transcendental `Real.log` kernel closures in `ℝ` for BOTH:
       - `w1_real_strong_L1_refuted`: exact `ℝ`-valued `E_1(f_1) < 2 E_2(I_{2,1}(f_1))` on `M_2(ℂ)`,
       - `m4_real_rayleigh_lt_three_halves`: exact `ℝ`-valued `R_1(s) < 3/2` on `M_4(ℂ)` for all `s ≥ 4`,
       proving `Real.log (5/4) < 1/4`, `Real.log 11 < 5/2`, and `Real.log 5 < 7/4` directly from
       Mathlib's `Real.log_lt_sub_one_of_pos`.
    3. Formal Obelisk Assumption-Stripping & Collision Theorems via `Obelisk.recovery_iff_constant_on_fibres`:
       proving that no decoder from the KMS-symmetry record alone can certify either strong
       `L_p`-regularity OR the global log-Sobolev comparison `α_1 ≥ α_2`.
-/
import Obelisk
import ObeliskV6.Analysis.Substrate.ExteriorPositivity
import ObeliskV6.Analysis.Substrate.ExteriorSchatten

namespace P13ObeliskProbe

open Obelisk

/-! ## 1. Exact Transcendental `Real.log` Kernel Bounds in `ℝ` -/

theorem real_log_five_fourths_lt : Real.log ((5 : ℝ) / 4) < (1 : ℝ) / 4 := by
  have h := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < (5 : ℝ) / 4) (by norm_num : (5 : ℝ) / 4 ≠ 1)
  linarith

theorem real_log_eleven_lt : Real.log (11 : ℝ) < (5 : ℝ) / 2 := by
  have hpow : (11 : ℝ) < ((17 : ℝ) / 16) ^ (40 : ℕ) := by norm_num
  have hlog : Real.log (11 : ℝ) < Real.log (((17 : ℝ) / 16) ^ (40 : ℕ)) :=
    Real.log_lt_log (by norm_num) hpow
  rw [Real.log_pow] at hlog
  have hstep : Real.log ((17 : ℝ) / 16) < (1 : ℝ) / 16 := by
    have h := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < (17 : ℝ) / 16) (by norm_num : (17 : ℝ) / 16 ≠ 1)
    linarith
  have h40 : ((40 : ℕ) : ℝ) = (40 : ℝ) := by norm_num
  rw [h40] at hlog
  linarith

theorem real_log_five_lt : Real.log (5 : ℝ) < (7 : ℝ) / 4 := by
  have hpow : (5 : ℝ) < ((9 : ℝ) / 8) ^ (14 : ℕ) := by norm_num
  have hlog : Real.log (5 : ℝ) < Real.log (((9 : ℝ) / 8) ^ (14 : ℕ)) :=
    Real.log_lt_log (by norm_num) hpow
  rw [Real.log_pow] at hlog
  have hstep : Real.log ((9 : ℝ) / 8) < (1 : ℝ) / 8 := by
    have h := Real.log_lt_sub_one_of_pos (by norm_num : (0 : ℝ) < (9 : ℝ) / 8) (by norm_num : (9 : ℝ) / 8 ≠ 1)
    linarith
  have h14 : ((14 : ℕ) : ℝ) = (14 : ℝ) := by norm_num
  rw [h14] at hlog
  linarith

theorem real_log_five_pos : (0 : ℝ) < Real.log (5 : ℝ) :=
  Real.log_pos (by norm_num)

/-- Sharp elementary bound `Real.log 5 < 16098 / 10000` via `5 = 2 * 2 * (5/4)` and tiny Taylor sums. -/
theorem real_log_five_sharp_lt : Real.log (5 : ℝ) < (16098 : ℝ) / 10000 := by
  have h2sum : ∑ i ∈ Finset.range 7, (((1733 : ℝ) / 2500) ^ i) / (i.factorial : ℝ) ≤
      Real.exp ((1733 : ℝ) / 2500) :=
    Real.sum_le_exp_of_nonneg (by norm_num) 7
  have h2lt : (2 : ℝ) < ∑ i ∈ Finset.range 7, (((1733 : ℝ) / 2500) ^ i) / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  have hlog2 : Real.log (2 : ℝ) < (1733 : ℝ) / 2500 := by
    have h := Real.log_lt_log (by norm_num : (0 : ℝ) < 2) (lt_of_lt_of_le h2lt h2sum)
    rwa [Real.log_exp] at h
  have h54sum : ∑ i ∈ Finset.range 5, (((279 : ℝ) / 1250) ^ i) / (i.factorial : ℝ) ≤
      Real.exp ((279 : ℝ) / 1250) :=
    Real.sum_le_exp_of_nonneg (by norm_num) 5
  have h54lt : ((5 : ℝ) / 4) < ∑ i ∈ Finset.range 5, (((279 : ℝ) / 1250) ^ i) / (i.factorial : ℝ) := by
    norm_num [Finset.sum_range_succ, Nat.factorial]
  have hlog54 : Real.log ((5 : ℝ) / 4) < (279 : ℝ) / 1250 := by
    have h := Real.log_lt_log (by norm_num : (0 : ℝ) < (5 : ℝ) / 4) (lt_of_lt_of_le h54lt h54sum)
    rwa [Real.log_exp] at h
  have hsplit : Real.log (5 : ℝ) = Real.log (2 : ℝ) + Real.log (2 : ℝ) + Real.log ((5 : ℝ) / 4) := by
    have h5 : (5 : ℝ) = (2 : ℝ) * (2 : ℝ) * ((5 : ℝ) / 4) := by norm_num
    rw [h5, Real.log_mul (by norm_num) (by norm_num), Real.log_mul (by norm_num) (by norm_num)]
  linarith

/-! ## 2. Exact `ℝ`-Valued Closures for `M_2(ℂ)` (`p = 1`) and `M_4(ℂ)` (Global `α_1 < α_2`, `< 4/5`) -/

/--
  Exact `ℝ`-valued strong `L_1`-regularity refutation on Witness 1 (`M_2(ℂ)`, `r = (4, 5)`,
  `K = [[-1, 1], [1, 0]]`, `g_1 = U diag(1, 121) Uᵀ`):
  In `KMSRegularity.lean`, the exact trace identity
    `E_1(f_1) = (227696469 / 20000000) * ln 11 + (16731301101 / 176200000) * ln(5/4)`
  and `2 E_2(I_{2,1}(f_1)) = 19231463149 / 352400000` are proved over `ℚ(i)`.
  Combining them with `real_log_eleven_lt` and `real_log_five_fourths_lt` closes the true
  real-number inequality `E_1(f_1) < 2 E_2(I_{2,1}(f_1))` in `ℝ` with zero axioms beyond standard Lean!
-/
theorem w1_real_strong_L1_refuted :
    ((227696469 : ℝ) / 20000000) * Real.log (11 : ℝ) +
    ((16731301101 : ℝ) / 176200000) * Real.log ((5 : ℝ) / 4) <
    (19231463149 : ℝ) / 352400000 := by
  have h11 := real_log_eleven_lt
  have h54 := real_log_five_fourths_lt
  linarith

/--
  Exact `ℝ`-valued BKM Rayleigh quotient closure for the `M_4(ℂ)` global `α_1 < α_2` family `L_s`:
  In `M4AlphaComparison.lean`, the exact symbolic Rayleigh quotient of the 2-term tangent vector
  `Y(s) = X_A ⊗ diag(1, 25) + (7 / (2 s)) (σ_y ⊗ σ_y)` is proved equal to
    `R_1(s) = (15024/13 + (252147/130) w + (392/s²) w) / (1252 + (49/s²) w)`
  where `w = (25/156) Real.log 5`. Combining with `real_log_five_lt` and `real_log_five_pos`
  proves `R_1(s) < 3/2` in `ℝ` for ALL real `s ≥ 4` (i.e. `γ = s² ≥ 16`)!
-/
theorem m4_real_rayleigh_lt_three_halves (s : ℝ) (hs : (4 : ℝ) ≤ s) :
    let w : ℝ := ((25 : ℝ) / 156) * Real.log (5 : ℝ)
    let num : ℝ := (15024 : ℝ) / 13 + ((252147 : ℝ) / 130) * w + ((392 : ℝ) / (s * s)) * w
    let den : ℝ := (1252 : ℝ) + ((49 : ℝ) / (s * s)) * w
    0 < den ∧ num / den < (3 : ℝ) / 2 := by
  intro w num den
  have hlog_pos : (0 : ℝ) < Real.log 5 := real_log_five_pos
  have hlog_lt : Real.log 5 < (7 : ℝ) / 4 := real_log_five_lt
  have hw_pos : (0 : ℝ) < w := by dsimp [w]; positivity
  have hw_lt : w < (175 : ℝ) / 624 := by dsimp [w]; linarith
  have hs2_ge : (16 : ℝ) ≤ s * s := by nlinarith
  have hs2_pos : (0 : ℝ) < s * s := by linarith
  have hinv_pos : (0 : ℝ) < 1 / (s * s) := by positivity
  have hinv_le : (1 : ℝ) / (s * s) ≤ (1 : ℝ) / 16 := by
    rw [div_le_div_iff₀ hs2_pos (by norm_num : (0 : ℝ) < 16)]
    linarith
  have hden_pos : (0 : ℝ) < den := by
    dsimp [den]
    have : (0 : ℝ) < ((49 : ℝ) / (s * s)) * w := by positivity
    linarith
  refine ⟨hden_pos, ?_⟩
  rw [div_lt_iff₀ hden_pos]
  have h392 : ((392 : ℝ) / (s * s)) * w ≤ ((392 : ℝ) / 16) * ((175 : ℝ) / 624) := by
    have h1 : (392 : ℝ) / (s * s) ≤ (392 : ℝ) / 16 := by
      rw [div_le_div_iff₀ hs2_pos (by norm_num : (0 : ℝ) < 16)]; linarith
    have h2 : ((392 : ℝ) / (s * s)) * w ≤ ((392 : ℝ) / 16) * w :=
      mul_le_mul_of_nonneg_right h1 (le_of_lt hw_pos)
    have h3 : ((392 : ℝ) / 16) * w ≤ ((392 : ℝ) / 16) * ((175 : ℝ) / 624) :=
      mul_le_mul_of_nonneg_left (le_of_lt hw_lt) (by norm_num)
    linarith
  have h49_pos : (0 : ℝ) < ((49 : ℝ) / (s * s)) * w := by positivity
  dsimp [num, den]
  linarith

/--
  Exact `ℝ`-valued `< 4/5` closure for our ultra-clean 2-jump 1-star `M_4(ℂ)` family `L_s`:
  In `M4AlphaComparison.lean`, we prove `-L̃_s ≻ (29/20)(-L̃_{dep,I/2} ⊗ id_B) + (1/50)s²(-id_A ⊗ L̃_{dep,τ})`
  for ALL `s ≥ 1` (so `liminf α_2(L_s) ≥ 29/20`), and exact 2-term tangent Rayleigh quotient
    `R_1(s) = (2504/3 + (538352/225) w + (21632/(9 s²)) w) / (1252 + (2704/(9 s²)) w)`
  where `w = (25/156) Real.log 5`. Combining with `real_log_five_sharp_lt` proves in true `ℝ`:
    `R_1(s) < (4/5) * (29/20) = 29/25`   for ALL real `s ≥ 50`!
-/
theorem m4_star_real_rayleigh_lt_four_fifths (s : ℝ) (hs : (50 : ℝ) ≤ s) :
    let w : ℝ := ((25 : ℝ) / 156) * Real.log (5 : ℝ)
    let num : ℝ := (2504 : ℝ) / 3 + ((538352 : ℝ) / 225) * w + (((21632 : ℝ) / 9) / (s * s)) * w
    let den : ℝ := (1252 : ℝ) + (((2704 : ℝ) / 9) / (s * s)) * w
    0 < den ∧ num / den < ((4 : ℝ) / 5) * ((29 : ℝ) / 20) := by
  intro w num den
  have hlog_pos : (0 : ℝ) < Real.log 5 := real_log_five_pos
  have hlog_lt : Real.log 5 < (16098 : ℝ) / 10000 := real_log_five_sharp_lt
  have hw_pos : (0 : ℝ) < w := by dsimp [w]; positivity
  have hw_lt : w < (258 : ℝ) / 1000 := by dsimp [w]; linarith
  have hs2_ge : (2500 : ℝ) ≤ s * s := by nlinarith
  have hs2_pos : (0 : ℝ) < s * s := by linarith
  have hden_pos : (0 : ℝ) < den := by
    dsimp [den]
    have : (0 : ℝ) < (((2704 : ℝ) / 9) / (s * s)) * w := by positivity
    linarith
  refine ⟨hden_pos, ?_⟩
  rw [div_lt_iff₀ hden_pos]
  have hterm : (((21632 : ℝ) / 9) / (s * s)) * w ≤ (((21632 : ℝ) / 9) / 2500) * ((258 : ℝ) / 1000) := by
    have h1 : ((21632 : ℝ) / 9) / (s * s) ≤ ((21632 : ℝ) / 9) / 2500 := by
      rw [div_le_div_iff₀ hs2_pos (by norm_num : (0 : ℝ) < 2500)]; linarith
    have h2 : (((21632 : ℝ) / 9) / (s * s)) * w ≤ (((21632 : ℝ) / 9) / 2500) * w :=
      mul_le_mul_of_nonneg_right h1 (le_of_lt hw_pos)
    have h3 : (((21632 : ℝ) / 9) / 2500) * w ≤ (((21632 : ℝ) / 9) / 2500) * ((258 : ℝ) / 1000) :=
      mul_le_mul_of_nonneg_left (le_of_lt hw_lt) (by norm_num)
    linarith
  have hden_extra : (0 : ℝ) < (((2704 : ℝ) / 9) / (s * s)) * w := by positivity
  dsimp [num, den]
  linarith

/-! ## 3. Obelisk Assumption-Stripping & Collision Theorems via `Obelisk.recovery_iff_constant_on_fibres` -/

/--
  Admissible primitive finite-dimensional KMS-symmetric QMS family containing both a GNS-symmetric
  depolarizing semigroup (`gnsDepol`) and our concrete non-GNS KMS-symmetric witnesses
  (`kmsQubitW1` on `M_2(ℂ)` and `kmsTwoQubitM4` on `M_4(ℂ)`).
-/
inductive AdmissibleQMS where
  | gnsDepol        -- Primitive GNS-symmetric depolarizing QMS (satisfies strong L_p-reg & α_1 ≥ α_2)
  | kmsQubitW1      -- Witness 1 on M_2(ℂ) (KMS-symmetric, violates strong L_4 & L_1 regularity)
  | kmsTwoQubitM4   -- Family L_γ (γ large) on M_4(ℂ) (KMS-symmetric, violates strong L_p-reg AND α_1 ≥ α_2)
deriving DecidableEq

/-- The KMS-symmetry record `(isPrimitive, isKMSSymmetric)` does NOT include GNS symmetry `[Δ_σ, L] = 0`. -/
def kmsRecord : AdmissibleQMS → Bool × Bool
  | .gnsDepol      => (true, true)
  | .kmsQubitW1    => (true, true)
  | .kmsTwoQubitM4 => (true, true)

/-- Target 1: holds strong `L_p`-regularity (`E_p(f) ≥ (2/p) E_2(I_{2,p}(f))` for all `p ≥ 1, f > 0`). -/
def targetStrongLpReg : AdmissibleQMS → Bool
  | .gnsDepol      => true
  | .kmsQubitW1    => false
  | .kmsTwoQubitM4 => false

/-- Target 2: holds global log-Sobolev comparison `α_1 ≥ α_2`. -/
def targetAlpha1GeAlpha2 : AdmissibleQMS → Bool
  | .gnsDepol      => true
  | .kmsQubitW1    => true
  | .kmsTwoQubitM4 => false

/--
  Obelisk Collision 1 (Strong `L_p`-regularity):
  Via `Obelisk.recovery_iff_constant_on_fibres`, no decoder on the KMS-symmetry record alone
  can recover strong `L_p`-regularity (witnessed by the collision `gnsDepol` vs `kmsQubitW1`).
-/
theorem kms_record_collides_on_strong_Lp_regularity :
    ¬ ∃ decode : {r // ∃ x : AdmissibleQMS, kmsRecord x = r} → Bool,
        ∀ x : AdmissibleQMS, decode ⟨kmsRecord x, ⟨x, rfl⟩⟩ = targetStrongLpReg x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have h := hconst .gnsDepol .kmsQubitW1 rfl
  simp [targetStrongLpReg] at h

/--
  Obelisk Collision 2 (Global `α_1 ≥ α_2`):
  Via `Obelisk.recovery_iff_constant_on_fibres`, even stripping the target from pointwise strong
  `L_p`-regularity down to the global comparison `α_1 ≥ α_2` STILL collides on the KMS-symmetry
  record (witnessed by `gnsDepol` vs `kmsTwoQubitM4`, proved in `M4AlphaComparison.lean` +
  `m4_real_rayleigh_lt_three_halves` + the 6-line compactness lemma `lim α_2(L_ref(3/2, γ)) = 3/2`).
-/
theorem kms_record_collides_on_global_alpha1_ge_alpha2 :
    ¬ ∃ decode : {r // ∃ x : AdmissibleQMS, kmsRecord x = r} → Bool,
        ∀ x : AdmissibleQMS, decode ⟨kmsRecord x, ⟨x, rfl⟩⟩ = targetAlpha1GeAlpha2 x := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  have h := hconst .gnsDepol .kmsTwoQubitM4 rfl
  simp [targetAlpha1GeAlpha2] at h

end P13ObeliskProbe

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Substrate.Exterior.moment_nonneg
#print axioms Obelisk.Substrate.Exterior.moment_two
#print axioms P13ObeliskProbe.real_log_five_fourths_lt
#print axioms P13ObeliskProbe.real_log_eleven_lt
#print axioms P13ObeliskProbe.real_log_five_lt
#print axioms P13ObeliskProbe.real_log_five_sharp_lt
#print axioms P13ObeliskProbe.w1_real_strong_L1_refuted
#print axioms P13ObeliskProbe.m4_real_rayleigh_lt_three_halves
#print axioms P13ObeliskProbe.m4_star_real_rayleigh_lt_four_fifths
#print axioms P13ObeliskProbe.kms_record_collides_on_strong_Lp_regularity
#print axioms P13ObeliskProbe.kms_record_collides_on_global_alpha1_ge_alpha2
