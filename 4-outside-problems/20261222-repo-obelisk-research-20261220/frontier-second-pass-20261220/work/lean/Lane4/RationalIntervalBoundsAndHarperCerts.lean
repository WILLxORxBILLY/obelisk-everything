import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FinCases
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Real.Sqrt

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace Lane4

/-!
# Breakthrough Lane 4 — Rational Interval Certificates & Quantum Harper (`n ≤ 9`)

This module formalizes in Lean 4.36.0 (`-DwarningAsError=true`, zero `sorryAx` or non-standard
foundations):
1. **Exact Rational Interval Calculus for `artanh` and `Real.log`**:
   Degree-11 Taylor lower bound and rational geometric-remainder upper bound proved from
   first principles via `HasDerivAt` and `monotoneOn_of_hasDerivWithinAt_nonneg`, lifted to
   arbitrary positive rationals via single-base `(5 / 4)^k` scaling (`|t| ≤ 1 / 17`).
2. **`ParityWyner` Tangent-Root Brackets (`n = 3, 4, 5, 6, 7, 8`)**:
   Kernel-certified width-`10⁻¹²` rational brackets `[a_lo, a_hi]` satisfying
   `H_n(a_lo) < 0 < H_n(a_hi)` and `∃ a ∈ (a_lo, a_hi), H_n(a) = 0`.
3. **Rationalized `C_occ` Lower-Bound Certificate (`OF-02` lower anchor)**:
   Kernel-certified proof at `(a₀, b₀) = (53555819 / 10^8, 1946846 / 10^8)` that
   `C_occ(a₀, b₀) > 1078066172756 / 10^12`.
4. **Exact Dyadic Rational Upper-Bound Certificates for `Quantum Harper` (`n ≤ 9`, `OF-03`)**:
   - Ordered-field dyadic recursive split `dyadicSplit_ordered_field`;
   - Exact `k ∈ {0, 1}` Rank-8 table (`1 ≤ r + s ≤ 8`) and sharp `k ∈ {0, 1, 2}` Rank-16
     dyadic rational Harper envelope (`1 ≤ r + s ≤ 16`, first `k = 3` transition at `8 + 9`);
   - All 8 exact 100-digit integer contraction & exclusion certificates for `n = 9` modes:
     `5 + 5 < 65 / 2`, Rank-15 (`5 + 10 < 55`, `6 + 9 < 57`, `7 + 8 < 58`), and Rank-16
     (`5 + 11 < 119 / 2`, `6 + 10 < 62`, `7 + 9 < 127 / 2`, `8 + 8 < 64001 / 1000`).
-/

/-! ## Section 1: Certified Rational Interval Enclosures for `artanh` & `Real.log` -/

/-- Monotonicity on `[x, y]` from a nonnegative derivative on `(x, y)`. -/
private lemma mono_on_Icc {f f' : ℝ → ℝ} {x y : ℝ}
    (hf : ContinuousOn f (Set.Icc x y))
    (hd : ∀ t ∈ Set.Ioo x y, HasDerivAt f (f' t) t)
    (hs : ∀ t ∈ Set.Ioo x y, 0 ≤ f' t) :
    MonotoneOn f (Set.Icc x y) :=
  monotoneOn_of_hasDerivWithinAt_nonneg (convex_Icc x y) hf
    (fun t ht => by rw [interior_Icc] at ht ⊢; exact (hd t ht).hasDerivWithinAt)
    (fun t ht => by rw [interior_Icc] at ht; exact hs t ht)

/-- Degree-11 rational Taylor lower polynomial for `log ((1 + t) / (1 - t))` (`0 ≤ t < 1`). -/
def artanhPoly6Q (t : ℚ) : ℚ :=
  2 * (t + t ^ 3 / 3 + t ^ 5 / 5 + t ^ 7 / 7 + t ^ 9 / 9 + t ^ 11 / 11)

/-- Rational geometric-series remainder term `2 * t^13 / (13 * (1 - t^2))`. -/
def artanhRem6Q (t : ℚ) : ℚ :=
  2 * t ^ 13 / (13 * (1 - t ^ 2))

/-- Rational upper bound for `log ((1 + t) / (1 - t))` (`0 ≤ t < 1`). -/
def artanhUpper6Q (t : ℚ) : ℚ :=
  artanhPoly6Q t + artanhRem6Q t

/-- Real counterpart of `artanhPoly6Q`. -/
noncomputable def artanhPoly6R (t : ℝ) : ℝ :=
  2 * (t + t ^ 3 / 3 + t ^ 5 / 5 + t ^ 7 / 7 + t ^ 9 / 9 + t ^ 11 / 11)

/-- Real counterpart of `artanhRem6Q`. -/
noncomputable def artanhRem6R (t : ℝ) : ℝ :=
  2 * t ^ 13 / (13 * (1 - t ^ 2))

/-- Real counterpart of `artanhUpper6Q`. -/
noncomputable def artanhUpper6R (t : ℝ) : ℝ :=
  artanhPoly6R t + artanhRem6R t

lemma cast_artanhPoly6 (t : ℚ) : ((artanhPoly6Q t : ℚ) : ℝ) = artanhPoly6R (t : ℝ) := by
  unfold artanhPoly6Q artanhPoly6R
  push_cast
  rfl

lemma cast_artanhUpper6 (t : ℚ) : ((artanhUpper6Q t : ℚ) : ℝ) = artanhUpper6R (t : ℝ) := by
  unfold artanhUpper6Q artanhUpper6R artanhPoly6Q artanhPoly6R artanhRem6Q artanhRem6R
  push_cast
  rfl

private lemma hasDerivAt_artanhPoly6R (t : ℝ) :
    HasDerivAt artanhPoly6R (2 * (1 + t ^ 2 + t ^ 4 + t ^ 6 + t ^ 8 + t ^ 10)) t := by
  unfold artanhPoly6R
  have d1 : HasDerivAt (fun x : ℝ => x) 1 t := hasDerivAt_id' t
  have d3 : HasDerivAt (fun x : ℝ => x ^ 3 / 3) ((3 : ℕ) * t ^ 2 / 3) t :=
    (hasDerivAt_pow 3 t).div_const 3
  have d5 : HasDerivAt (fun x : ℝ => x ^ 5 / 5) ((5 : ℕ) * t ^ 4 / 5) t :=
    (hasDerivAt_pow 5 t).div_const 5
  have d7 : HasDerivAt (fun x : ℝ => x ^ 7 / 7) ((7 : ℕ) * t ^ 6 / 7) t :=
    (hasDerivAt_pow 7 t).div_const 7
  have d9 : HasDerivAt (fun x : ℝ => x ^ 9 / 9) ((9 : ℕ) * t ^ 8 / 9) t :=
    (hasDerivAt_pow 9 t).div_const 9
  have d11 : HasDerivAt (fun x : ℝ => x ^ 11 / 11) ((11 : ℕ) * t ^ 10 / 11) t :=
    (hasDerivAt_pow 11 t).div_const 11
  have dsum := (((((d1.add d3).add d5).add d7).add d9).add d11).const_mul 2
  exact dsum.congr_deriv (by push_cast; ring)

private lemma hasDerivAt_logRatio (t : ℝ) (h1 : -1 < t) (h2 : t < 1) :
    HasDerivAt (fun x : ℝ => Real.log (1 + x) - Real.log (1 - x)) (2 / (1 - t ^ 2)) t := by
  have l1 : HasDerivAt (fun x : ℝ => Real.log (1 + x)) (1 / (1 + t)) t := by
    simpa using ((hasDerivAt_id' t).const_add 1).log (by linarith)
  have l2 : HasDerivAt (fun x : ℝ => Real.log (1 - x)) (-1 / (1 - t)) t := by
    simpa using ((hasDerivAt_id' t).const_sub 1).log (by linarith)
  have e1 : 1 + t ≠ 0 := by linarith
  have e2 : 1 - t ≠ 0 := by linarith
  have e3 : 1 - t ^ 2 ≠ 0 := by nlinarith
  exact (l1.sub l2).congr_deriv (by field_simp [e1, e2, e3]; ring)

private lemma hasDerivAt_artanhRem6R (t : ℝ) (h1 : -1 < t) (h2 : t < 1) :
    HasDerivAt artanhRem6R
      ((26 * t ^ 12 * (1 - t ^ 2) + 4 * t ^ 14) / (13 * (1 - t ^ 2) ^ 2)) t := by
  unfold artanhRem6R
  have dnum : HasDerivAt (fun x : ℝ => 2 * x ^ 13) (2 * ((13 : ℕ) * t ^ 12)) t :=
    (hasDerivAt_pow 13 t).const_mul 2
  have dden : HasDerivAt (fun x : ℝ => 13 * (1 - x ^ 2)) (13 * (-((2 : ℕ) * t ^ 1))) t :=
    (((hasDerivAt_pow 2 t).const_sub 1).const_mul 13)
  have h1t : 1 - t ^ 2 ≠ 0 := by nlinarith
  have hden : (13 : ℝ) * (1 - t ^ 2) ≠ 0 := mul_ne_zero (by norm_num) h1t
  refine (dnum.div dden hden).congr_deriv ?_
  push_cast
  field_simp [h1t]
  ring

/-- **Fundamental Rational-Polynomial Enclosure for `Real.log ((1 + t) / (1 - t))`**:
    For every `t ∈ [0, 1)`,
    `artanhPoly6R t ≤ Real.log ((1 + t) / (1 - t)) ≤ artanhUpper6R t`. -/
theorem artanhPoly6_encloses_log_ratio (t : ℝ) (ht0 : 0 ≤ t) (ht1 : t < 1) :
    artanhPoly6R t ≤ Real.log ((1 + t) / (1 - t)) ∧
    Real.log ((1 + t) / (1 - t)) ≤ artanhUpper6R t := by
  have hlog_eq : Real.log ((1 + t) / (1 - t)) = Real.log (1 + t) - Real.log (1 - t) :=
    Real.log_div (by linarith) (by linarith)
  rw [hlog_eq]
  let gLo : ℝ → ℝ := fun x => (Real.log (1 + x) - Real.log (1 - x)) - artanhPoly6R x
  let gHi : ℝ → ℝ := fun x => artanhUpper6R x - (Real.log (1 + x) - Real.log (1 - x))
  have hdLo : ∀ x, -1 < x → x < 1 →
      HasDerivAt gLo (2 * x ^ 12 / (1 - x ^ 2)) x := by
    intro x hx1 hx2
    have hsub := (hasDerivAt_logRatio x hx1 hx2).sub (hasDerivAt_artanhPoly6R x)
    have hne : 1 - x ^ 2 ≠ 0 := by nlinarith
    exact hsub.congr_deriv (by field_simp [hne]; ring)
  have hdHi : ∀ x, -1 < x → x < 1 →
      HasDerivAt gHi (4 * x ^ 14 / (13 * (1 - x ^ 2) ^ 2)) x := by
    intro x hx1 hx2
    have hup : HasDerivAt artanhUpper6R
        (2 * (1 + x ^ 2 + x ^ 4 + x ^ 6 + x ^ 8 + x ^ 10) +
         (26 * x ^ 12 * (1 - x ^ 2) + 4 * x ^ 14) / (13 * (1 - x ^ 2) ^ 2)) x :=
      (hasDerivAt_artanhPoly6R x).add (hasDerivAt_artanhRem6R x hx1 hx2)
    have hsub := hup.sub (hasDerivAt_logRatio x hx1 hx2)
    have hne : 1 - x ^ 2 ≠ 0 := by nlinarith
    exact hsub.congr_deriv (by field_simp [hne]; ring)
  have hcontLo : ContinuousOn gLo (Set.Icc 0 t) := fun x hx =>
    (hdLo x (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt
  have hcontHi : ContinuousOn gHi (Set.Icc 0 t) := fun x hx =>
    (hdHi x (by linarith [hx.1]) (by linarith [hx.2])).continuousAt.continuousWithinAt
  have hmonoLo := mono_on_Icc hcontLo
    (fun x hx => hdLo x (by linarith [hx.1]) (by linarith [hx.2]))
    (fun x hx => by
      have hpos : 0 < 1 - x ^ 2 := by nlinarith [hx.1, hx.2]
      exact div_nonneg (by positivity) (le_of_lt hpos))
  have hmonoHi := mono_on_Icc hcontHi
    (fun x hx => hdHi x (by linarith [hx.1]) (by linarith [hx.2]))
    (fun x hx => by
      have hpos : 0 < 1 - x ^ 2 := by nlinarith [hx.1, hx.2]
      exact div_nonneg (by positivity) (by positivity))
  have h0_mem : (0 : ℝ) ∈ Set.Icc 0 t := ⟨le_refl 0, ht0⟩
  have ht_mem : t ∈ Set.Icc 0 t := ⟨ht0, le_refl t⟩
  have hLo_le := hmonoLo h0_mem ht_mem ht0
  have hHi_le := hmonoHi h0_mem ht_mem ht0
  have hgLo0 : gLo 0 = 0 := by simp [gLo, artanhPoly6R]
  have hgHi0 : gHi 0 = 0 := by simp [gHi, artanhUpper6R, artanhPoly6R, artanhRem6R]
  rw [hgLo0] at hLo_le
  rw [hgHi0] at hHi_le
  dsimp [gLo] at hLo_le
  dsimp [gHi] at hHi_le
  constructor <;> linarith

/-- Computable integer power on `ℚ` for fast kernel evaluation. -/
def ratZPow (base : ℚ) (k : ℤ) : ℚ :=
  if 0 ≤ k then base ^ k.natAbs else (base ^ k.natAbs)⁻¹

lemma ratZPow_pos (base : ℚ) (hb : 0 < base) (k : ℤ) : 0 < ratZPow base k := by
  unfold ratZPow
  split_ifs
  · exact pow_pos hb _
  · exact inv_pos.mpr (pow_pos hb _)

lemma real_log_ratZPow (base : ℚ) (_hb : 0 < base) (k : ℤ) :
    Real.log ((ratZPow base k : ℚ) : ℝ) = (k : ℝ) * Real.log (base : ℝ) := by
  unfold ratZPow
  split_ifs with hk
  · push_cast
    rw [Real.log_pow]
    have hk_eq : ((k.natAbs : ℤ) : ℝ) = (k : ℝ) := by
      exact_mod_cast Int.natAbs_of_nonneg hk
    simpa using congrArg (· * Real.log (base : ℝ)) hk_eq
  · push_cast
    rw [Real.log_inv, Real.log_pow]
    have hk_eq : (-(k.natAbs : ℤ)) = k := by omega
    have hk_r : -((k.natAbs : ℝ)) = (k : ℝ) := by
      have h1 : ((-(k.natAbs : ℤ) : ℤ) : ℝ) = (k : ℝ) := by exact_mod_cast hk_eq
      simpa using h1
    calc -((k.natAbs : ℝ) * Real.log (base : ℝ))
        = (-((k.natAbs : ℝ))) * Real.log (base : ℝ) := by ring
      _ = (k : ℝ) * Real.log (base : ℝ) := by rw [hk_r]

/-- Single-base `(5/4)^k` rational certificate for `Real.log q`:
    represents `q = (5/4)^k * ((1 + t)/(1 - t))` when `posSign = true`,
    or `q = (5/4)^k * ((1 - t)/(1 + t))` when `posSign = false`, with `0 ≤ t < 1`. -/
structure LogCert where
  k : ℤ
  posSign : Bool
  t : ℚ
  deriving DecidableEq

/-- Decidable algebraic check that `c : LogCert` exactly reconstructs `q : ℚ`. -/
def validLogCert (q : ℚ) (c : LogCert) : Bool :=
  let ratio := if c.posSign then (1 + c.t) / (1 - c.t) else (1 - c.t) / (1 + c.t)
  decide (0 < q ∧ 0 ≤ c.t ∧ c.t < 1 ∧ q = ratZPow (5 / 4) c.k * ratio)

/-- Certified rational interval `(lo, hi)` enclosing `Real.log (5 / 4)` (`t = 1 / 9`). -/
def log54Bounds : ℚ × ℚ :=
  (artanhPoly6Q (1 / 9), artanhUpper6Q (1 / 9))

theorem log54Bounds_sound :
    ((log54Bounds.1 : ℚ) : ℝ) ≤ Real.log (5 / 4 : ℝ) ∧
    Real.log (5 / 4 : ℝ) ≤ ((log54Bounds.2 : ℚ) : ℝ) := by
  have h54 : (5 / 4 : ℝ) = (1 + (1 / 9 : ℝ)) / (1 - (1 / 9 : ℝ)) := by norm_num
  have h := artanhPoly6_encloses_log_ratio (1 / 9 : ℝ) (by norm_num) (by norm_num)
  rw [← h54] at h
  unfold log54Bounds
  rw [cast_artanhPoly6, cast_artanhUpper6]
  push_cast
  exact h

/-- Certified rational interval `(lo, hi)` enclosing `Real.log 2` via `2 = (5/4)^3 * (128/125)`. -/
def log2Bounds : ℚ × ℚ :=
  (3 * log54Bounds.1 + artanhPoly6Q (3 / 253),
   3 * log54Bounds.2 + artanhUpper6Q (3 / 253))

theorem log2Bounds_sound :
    ((log2Bounds.1 : ℚ) : ℝ) ≤ Real.log 2 ∧
    Real.log 2 ≤ ((log2Bounds.2 : ℚ) : ℝ) ∧
    0 < log2Bounds.1 := by
  have h2 : (2 : ℝ) = (5 / 4 : ℝ) ^ (3 : ℕ) * ((1 + (3 / 253 : ℝ)) / (1 - (3 / 253 : ℝ))) := by
    norm_num
  have hlog2 : Real.log 2 =
      3 * Real.log (5 / 4 : ℝ) + Real.log ((1 + (3 / 253 : ℝ)) / (1 - (3 / 253 : ℝ))) := by
    rw [h2, Real.log_mul (by norm_num) (by norm_num), Real.log_pow]
    norm_num
  have h54 := log54Bounds_sound
  have h128 := artanhPoly6_encloses_log_ratio (3 / 253 : ℝ) (by norm_num) (by norm_num)
  have hpos : (0 : ℚ) < log2Bounds.1 := by decide +kernel
  refine ⟨?_, ?_, hpos⟩
  · unfold log2Bounds
    push_cast
    have hc := cast_artanhPoly6 (3 / 253)
    push_cast at hc
    linarith [h54.1, h128.1]
  · unfold log2Bounds
    push_cast
    have hc := cast_artanhUpper6 (3 / 253)
    push_cast at hc
    linarith [h54.2, h128.2]

/-- Certified rational interval `(lo, hi)` enclosing `Real.log q` from a `LogCert`. -/
def logEnclose (c : LogCert) : ℚ × ℚ :=
  let pLo := artanhPoly6Q c.t
  let pHi := artanhUpper6Q c.t
  let rLo := if c.posSign then pLo else -pHi
  let rHi := if c.posSign then pHi else -pLo
  if 0 ≤ c.k then
    ((c.k : ℚ) * log54Bounds.1 + rLo, (c.k : ℚ) * log54Bounds.2 + rHi)
  else
    ((c.k : ℚ) * log54Bounds.2 + rLo, (c.k : ℚ) * log54Bounds.1 + rHi)

/-- **Soundness of `LogCert` Rational Interval Enclosures**:
    Whenever `validLogCert q c = true`, `logEnclose c` rigorously brackets `Real.log (q : ℝ)`. -/
theorem logEnclose_sound (q : ℚ) (c : LogCert) (hv : validLogCert q c = true) :
    (((logEnclose c).1 : ℚ) : ℝ) ≤ Real.log (q : ℝ) ∧
    Real.log (q : ℝ) ≤ (((logEnclose c).2 : ℚ) : ℝ) := by
  have hv' : 0 < q ∧ 0 ≤ c.t ∧ c.t < 1 ∧
      q = ratZPow (5 / 4) c.k *
        (if c.posSign then (1 + c.t) / (1 - c.t) else (1 - c.t) / (1 + c.t)) := by
    simpa [validLogCert] using hv
  obtain ⟨_hq, ht0, ht1, hq_eq⟩ := hv'
  have ht0_r : (0 : ℝ) ≤ (c.t : ℝ) := by exact_mod_cast ht0
  have ht1_r : (c.t : ℝ) < 1 := by exact_mod_cast ht1
  have hart := artanhPoly6_encloses_log_ratio (c.t : ℝ) ht0_r ht1_r
  rw [← cast_artanhPoly6 c.t, ← cast_artanhUpper6 c.t] at hart
  have h54 := log54Bounds_sound
  have hpow_pos : (0 : ℝ) < ((ratZPow (5 / 4) c.k : ℚ) : ℝ) := by
    exact_mod_cast ratZPow_pos (5 / 4) (by norm_num) c.k
  have hlog_pow : Real.log ((ratZPow (5 / 4) c.k : ℚ) : ℝ) = (c.k : ℝ) * Real.log (5 / 4 : ℝ) := by
    simpa using real_log_ratZPow (5 / 4) (by norm_num) c.k
  unfold logEnclose
  cases hsign : c.posSign
  · -- posSign = false: ratio = (1 - t)/(1 + t) = ((1 + t)/(1 - t))⁻¹
    simp only [hsign, Bool.false_eq_true, ↓reduceIte] at hq_eq ⊢
    have hrat_pos : (0 : ℝ) < (1 - (c.t : ℝ)) / (1 + (c.t : ℝ)) :=
      div_pos (by linarith) (by linarith)
    have hq_r : (q : ℝ) = ((ratZPow (5 / 4) c.k : ℚ) : ℝ) * ((1 - (c.t : ℝ)) / (1 + (c.t : ℝ))) := by
      rw [hq_eq]; push_cast; rfl
    have hinv_eq : (1 - (c.t : ℝ)) / (1 + (c.t : ℝ)) = (((1 + (c.t : ℝ)) / (1 - (c.t : ℝ))))⁻¹ := by
      rw [inv_div]
    have hlog_q : Real.log (q : ℝ) =
        (c.k : ℝ) * Real.log (5 / 4 : ℝ) - Real.log ((1 + (c.t : ℝ)) / (1 - (c.t : ℝ))) := by
      rw [hq_r, Real.log_mul (ne_of_gt hpow_pos) (ne_of_gt hrat_pos), hlog_pow, hinv_eq, Real.log_inv]
      ring
    rw [hlog_q]
    split_ifs with hk
    · have hk_r : (0 : ℝ) ≤ (c.k : ℝ) := by exact_mod_cast hk
      have hm1 : (c.k : ℝ) * ((log54Bounds.1 : ℚ) : ℝ) ≤ (c.k : ℝ) * Real.log (5 / 4 : ℝ) :=
        mul_le_mul_of_nonneg_left h54.1 hk_r
      have hm2 : (c.k : ℝ) * Real.log (5 / 4 : ℝ) ≤ (c.k : ℝ) * ((log54Bounds.2 : ℚ) : ℝ) :=
        mul_le_mul_of_nonneg_left h54.2 hk_r
      push_cast
      constructor <;> linarith
    · have hk_r : (c.k : ℝ) ≤ 0 := by
        have hlt : c.k < 0 := by omega
        exact_mod_cast le_of_lt hlt
      have hm1 : (c.k : ℝ) * ((log54Bounds.2 : ℚ) : ℝ) ≤ (c.k : ℝ) * Real.log (5 / 4 : ℝ) :=
        mul_le_mul_of_nonpos_left h54.2 hk_r
      have hm2 : (c.k : ℝ) * Real.log (5 / 4 : ℝ) ≤ (c.k : ℝ) * ((log54Bounds.1 : ℚ) : ℝ) :=
        mul_le_mul_of_nonpos_left h54.1 hk_r
      push_cast
      constructor <;> linarith
  · -- posSign = true: ratio = (1 + t)/(1 - t)
    simp only [hsign, ↓reduceIte] at hq_eq ⊢
    have hrat_pos : (0 : ℝ) < (1 + (c.t : ℝ)) / (1 - (c.t : ℝ)) :=
      div_pos (by linarith) (by linarith)
    have hq_r : (q : ℝ) = ((ratZPow (5 / 4) c.k : ℚ) : ℝ) * ((1 + (c.t : ℝ)) / (1 - (c.t : ℝ))) := by
      rw [hq_eq]; push_cast; rfl
    have hlog_q : Real.log (q : ℝ) =
        (c.k : ℝ) * Real.log (5 / 4 : ℝ) + Real.log ((1 + (c.t : ℝ)) / (1 - (c.t : ℝ))) := by
      rw [hq_r, Real.log_mul (ne_of_gt hpow_pos) (ne_of_gt hrat_pos), hlog_pow]
    rw [hlog_q]
    split_ifs with hk
    · have hk_r : (0 : ℝ) ≤ (c.k : ℝ) := by exact_mod_cast hk
      have hm1 : (c.k : ℝ) * ((log54Bounds.1 : ℚ) : ℝ) ≤ (c.k : ℝ) * Real.log (5 / 4 : ℝ) :=
        mul_le_mul_of_nonneg_left h54.1 hk_r
      have hm2 : (c.k : ℝ) * Real.log (5 / 4 : ℝ) ≤ (c.k : ℝ) * ((log54Bounds.2 : ℚ) : ℝ) :=
        mul_le_mul_of_nonneg_left h54.2 hk_r
      push_cast
      constructor <;> linarith
    · have hk_r : (c.k : ℝ) ≤ 0 := by
        have hlt : c.k < 0 := by omega
        exact_mod_cast le_of_lt hlt
      have hm1 : (c.k : ℝ) * ((log54Bounds.2 : ℚ) : ℝ) ≤ (c.k : ℝ) * Real.log (5 / 4 : ℝ) :=
        mul_le_mul_of_nonpos_left h54.2 hk_r
      have hm2 : (c.k : ℝ) * Real.log (5 / 4 : ℝ) ≤ (c.k : ℝ) * ((log54Bounds.1 : ℚ) : ℝ) :=
        mul_le_mul_of_nonpos_left h54.1 hk_r
      push_cast
      constructor <;> linarith

/-! ## Section 2: `ParityWyner` Tangent-Root Brackets (`n = 3, 4, 5, 6, 7, 8`) -/

/-- Natural-unit binary entropy `h(p) = -p log p - (1 - p) log (1 - p)`. -/
noncomputable def binEntReal (p : ℝ) : ℝ :=
  -p * Real.log p - (1 - p) * Real.log (1 - p)

/-- Information in a binary reading of mean `a`: `f(a) = log 2 - h((1 + a)/2)`
    (matching `ObeliskV6.Analysis.Games.ParityFit.fN`). -/
noncomputable def fNReal (a : ℝ) : ℝ :=
  Real.log 2 - binEntReal ((1 + a) / 2)

/-- `artanh(a) = (log(1 + a) - log(1 - a)) / 2` (matching `ParityWyner.A`). -/
noncomputable def artanhReal (a : ℝ) : ℝ :=
  (Real.log (1 + a) - Real.log (1 - a)) / 2

/-- The `ParityWyner` tangent gap `H_n(a) = a * artanh(a) - n * f(a)`
    (matching `ObeliskV6.Analysis.Games.ParityWyner.H`). -/
noncomputable def parityWynerH (n : ℕ) (a : ℝ) : ℝ :=
  a * artanhReal a - (n : ℝ) * fNReal a

/-- Positive-coefficient linear-log representation of `parityWynerH n a` on `(-1, 1)`. -/
theorem parityWynerH_eq_linear_logs (n : ℕ) (a : ℝ) (h1 : -1 < a) (h2 : a < 1) :
    parityWynerH n a =
      -(((n : ℝ) + ((n : ℝ) - 1) * a) / 2) * Real.log (1 + a) -
      (((n : ℝ) - ((n : ℝ) - 1) * a) / 2) * Real.log (1 - a) := by
  unfold parityWynerH artanhReal fNReal binEntReal
  have e1 : Real.log ((1 + a) / 2) = Real.log (1 + a) - Real.log 2 :=
    Real.log_div (by linarith) (by norm_num)
  have e2 : Real.log (1 - (1 + a) / 2) = Real.log (1 - a) - Real.log 2 := by
    rw [show 1 - (1 + a) / 2 = (1 - a) / 2 by ring]
    exact Real.log_div (by linarith) (by norm_num)
  rw [e1, e2]
  ring

private lemma continuousOn_parityWynerH (n : ℕ) (aLo aHi : ℝ)
    (h1 : -1 < aLo) (h2 : aHi < 1) :
    ContinuousOn (parityWynerH n) (Set.Icc aLo aHi) := by
  let g : ℝ → ℝ := fun x =>
    -(((n : ℝ) + ((n : ℝ) - 1) * x) / 2) * Real.log (1 + x) -
    (((n : ℝ) - ((n : ℝ) - 1) * x) / 2) * Real.log (1 - x)
  have hg_cont : ContinuousOn g (Set.Icc aLo aHi) := by
    intro x hx
    have hx1 : -1 < x := by linarith [hx.1]
    have hx2 : x < 1 := by linarith [hx.2]
    have dc1 : HasDerivAt (fun y : ℝ => -(((n : ℝ) + ((n : ℝ) - 1) * y) / 2))
        (-(((n : ℝ) - 1) / 2)) x := by
      have h := (((hasDerivAt_id' x).const_mul ((n : ℝ) - 1)).const_add (n : ℝ)).div_const 2
      exact h.neg.congr_deriv (by ring)
    have dl1 : HasDerivAt (fun y : ℝ => Real.log (1 + y)) (1 / (1 + x)) x := by
      simpa using ((hasDerivAt_id' x).const_add 1).log (by linarith)
    have dc2 : HasDerivAt (fun y : ℝ => (((n : ℝ) - ((n : ℝ) - 1) * y) / 2))
        (-(((n : ℝ) - 1) / 2)) x := by
      have h := (((hasDerivAt_id' x).const_mul ((n : ℝ) - 1)).const_sub (n : ℝ)).div_const 2
      exact h.congr_deriv (by ring)
    have dl2 : HasDerivAt (fun y : ℝ => Real.log (1 - y)) (-1 / (1 - x)) x := by
      simpa using ((hasDerivAt_id' x).const_sub 1).log (by linarith)
    exact ((dc1.mul dl1).sub (dc2.mul dl2)).continuousAt.continuousWithinAt
  refine hg_cont.congr ?_
  intro x hx
  exact parityWynerH_eq_linear_logs n x (by linarith [hx.1]) (by linarith [hx.2])

/-- Decidable rational verifier for a `ParityWyner` tangent-root bracket `[aLo, aHi]`. -/
def checkParityWynerBracket (n : ℕ) (aLo aHi : ℚ)
    (cLoP cLoM cHiP cHiM : LogCert) : Bool :=
  let cP0 : ℚ := ((n : ℚ) + ((n : ℚ) - 1) * aLo) / 2
  let cM0 : ℚ := ((n : ℚ) - ((n : ℚ) - 1) * aLo) / 2
  let cP1 : ℚ := ((n : ℚ) + ((n : ℚ) - 1) * aHi) / 2
  let cM1 : ℚ := ((n : ℚ) - ((n : ℚ) - 1) * aHi) / 2
  let hHiAtLo : ℚ := -cP0 * (logEnclose cLoP).1 - cM0 * (logEnclose cLoM).1
  let hLoAtHi : ℚ := -cP1 * (logEnclose cHiP).2 - cM1 * (logEnclose cHiM).2
  validLogCert (1 + aLo) cLoP &&
  validLogCert (1 - aLo) cLoM &&
  validLogCert (1 + aHi) cHiP &&
  validLogCert (1 - aHi) cHiM &&
  decide (0 < aLo ∧ aLo < aHi ∧ aHi < 1 ∧ 0 < cP0 ∧ 0 < cM0 ∧ 0 < cP1 ∧ 0 < cM1 ∧
          hHiAtLo < 0 ∧ 0 < hLoAtHi)

/-- **General Soundness Theorem for `ParityWyner` Rational Tangent-Root Certificates**:
    If `checkParityWynerBracket n aLo aHi ... = true`, then `H_n(aLo) < 0 < H_n(aHi)` and
    there exists a tangent root `a ∈ (aLo, aHi)` with `parityWynerH n a = 0`. -/
theorem parityWyner_bracket_of_cert (n : ℕ) (aLo aHi : ℚ)
    (cLoP cLoM cHiP cHiM : LogCert)
    (hcert : checkParityWynerBracket n aLo aHi cLoP cLoM cHiP cHiM = true) :
    parityWynerH n (aLo : ℝ) < 0 ∧
    0 < parityWynerH n (aHi : ℝ) ∧
    (∃ a : ℝ, (aLo : ℝ) < a ∧ a < (aHi : ℝ) ∧ parityWynerH n a = 0) := by
  unfold checkParityWynerBracket at hcert
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hcert
  obtain ⟨⟨⟨⟨hvLoP, hvLoM⟩, hvHiP⟩, hvHiM⟩,
          ha0, hlt, ha1, hcP0, hcM0, hcP1, hcM1, hnegQ, hposQ⟩ := hcert
  have hbLoP := logEnclose_sound (1 + aLo) cLoP hvLoP
  have hbLoM := logEnclose_sound (1 - aLo) cLoM hvLoM
  have hbHiP := logEnclose_sound (1 + aHi) cHiP hvHiP
  have hbHiM := logEnclose_sound (1 - aHi) cHiM hvHiM
  have ha0_r : (0 : ℝ) < (aLo : ℝ) := by exact_mod_cast ha0
  have hlt_r : (aLo : ℝ) < (aHi : ℝ) := by exact_mod_cast hlt
  have ha1_r : (aHi : ℝ) < 1 := by exact_mod_cast ha1
  have hH_lo : parityWynerH n (aLo : ℝ) < 0 := by
    rw [parityWynerH_eq_linear_logs n (aLo : ℝ) (by linarith) (by linarith)]
    have hcP0_r : (0 : ℝ) < ((n : ℝ) + ((n : ℝ) - 1) * (aLo : ℝ)) / 2 := by exact_mod_cast hcP0
    have hcM0_r : (0 : ℝ) < ((n : ℝ) - ((n : ℝ) - 1) * (aLo : ℝ)) / 2 := by exact_mod_cast hcM0
    have h1p : Real.log ((1 + aLo : ℚ) : ℝ) = Real.log (1 + (aLo : ℝ)) := by push_cast; rfl
    have h1m : Real.log ((1 - aLo : ℚ) : ℝ) = Real.log (1 - (aLo : ℝ)) := by push_cast; rfl
    rw [h1p] at hbLoP; rw [h1m] at hbLoM
    have hm1 := mul_le_mul_of_nonneg_left hbLoP.1 (le_of_lt hcP0_r)
    have hm2 := mul_le_mul_of_nonneg_left hbLoM.1 (le_of_lt hcM0_r)
    have hneg_r :
        -(((n : ℝ) + ((n : ℝ) - 1) * (aLo : ℝ)) / 2) * (((logEnclose cLoP).1 : ℚ) : ℝ) -
         (((n : ℝ) - ((n : ℝ) - 1) * (aLo : ℝ)) / 2) * (((logEnclose cLoM).1 : ℚ) : ℝ) < 0 := by
      have hq :
          ((-(((n : ℚ) + ((n : ℚ) - 1) * aLo) / 2) * (logEnclose cLoP).1 -
            (((n : ℚ) - ((n : ℚ) - 1) * aLo) / 2) * (logEnclose cLoM).1 : ℚ) : ℝ) < 0 := by
        exact_mod_cast hnegQ
      push_cast at hq
      linarith
    linarith
  have hH_hi : 0 < parityWynerH n (aHi : ℝ) := by
    rw [parityWynerH_eq_linear_logs n (aHi : ℝ) (by linarith) (by linarith)]
    have hcP1_r : (0 : ℝ) < ((n : ℝ) + ((n : ℝ) - 1) * (aHi : ℝ)) / 2 := by exact_mod_cast hcP1
    have hcM1_r : (0 : ℝ) < ((n : ℝ) - ((n : ℝ) - 1) * (aHi : ℝ)) / 2 := by exact_mod_cast hcM1
    have h1p : Real.log ((1 + aHi : ℚ) : ℝ) = Real.log (1 + (aHi : ℝ)) := by push_cast; rfl
    have h1m : Real.log ((1 - aHi : ℚ) : ℝ) = Real.log (1 - (aHi : ℝ)) := by push_cast; rfl
    rw [h1p] at hbHiP; rw [h1m] at hbHiM
    have hm1 := mul_le_mul_of_nonneg_left hbHiP.2 (le_of_lt hcP1_r)
    have hm2 := mul_le_mul_of_nonneg_left hbHiM.2 (le_of_lt hcM1_r)
    have hpos_r :
        0 < -(((n : ℝ) + ((n : ℝ) - 1) * (aHi : ℝ)) / 2) * (((logEnclose cHiP).2 : ℚ) : ℝ) -
             (((n : ℝ) - ((n : ℝ) - 1) * (aHi : ℝ)) / 2) * (((logEnclose cHiM).2 : ℚ) : ℝ) := by
      have hq :
          (0 : ℝ) <
          ((-(((n : ℚ) + ((n : ℚ) - 1) * aHi) / 2) * (logEnclose cHiP).2 -
            (((n : ℚ) - ((n : ℚ) - 1) * aHi) / 2) * (logEnclose cHiM).2 : ℚ) : ℝ) := by
        exact_mod_cast hposQ
      push_cast at hq
      linarith
    linarith
  refine ⟨hH_lo, hH_hi, ?_⟩
  have hcont := continuousOn_parityWynerH n (aLo : ℝ) (aHi : ℝ) (by linarith) ha1_r
  have hivt := intermediate_value_Icc (le_of_lt hlt_r) hcont ⟨le_of_lt hH_lo, le_of_lt hH_hi⟩
  obtain ⟨a, ⟨ha_ge, ha_le⟩, ha_zero⟩ := hivt
  have hne_lo : a ≠ (aLo : ℝ) := by
    rintro rfl; linarith
  have hne_hi : a ≠ (aHi : ℝ) := by
    rintro rfl; linarith
  exact ⟨a, lt_of_le_of_ne ha_ge hne_lo.symm, lt_of_le_of_ne ha_le hne_hi, ha_zero⟩

-- Exact LogCert witnesses for ParityWyner n = 3, 4, 5, 6, 7, 8
def pw3LoP : LogCert := ⟨3, false, 5065793093 / 3901184206907⟩
def pw3LoM : LogCert := ⟨-13, false, 15173941479 / 534581872409⟩
def pw3HiP : LogCert := ⟨3, false, 1266448273 / 975296051727⟩
def pw3HiM : LogCert := ⟨-13, false, 3793485371 / 133645468101⟩

def pw4LoP : LogCert := ⟨3, true, 9371483073 / 985933983073⟩
def pw4LoM : LogCert := ⟨-21, true, 80906089426379 / 9088105344167371⟩
def pw4HiP : LogCert := ⟨3, true, 37485932293 / 3943735932293⟩
def pw4HiM : LogCert := ⟨-21, true, 323624355752391 / 36352421374716359⟩

def pw5LoP : LogCert := ⟨3, true, 4478711063 / 395103711063⟩
def pw5LoM : LogCert := ⟨-28, true, 11719364823653665197 / 306867270003006491053⟩
def pw5HiP : LogCert := ⟨3, true, 44787110631 / 3951037110631⟩
def pw5HiM : LogCert := ⟨-28, true, 23438729494719439769 / 613734539853425091481⟩

def pw6LoP : LogCert := ⟨3, true, 4637511831 / 395262511831⟩
def pw6LoM : LogCert := ⟨-34, false, 8557498563875866649963 / 1200368321050753308056213⟩
def pw6HiP : LogCert := ⟨3, true, 46375118311 / 3952625118311⟩
def pw6HiM : LogCert := ⟨-34, false, 17114999511937524315551 / 2400736639717320825096801⟩

def pw7LoP : LogCert := ⟨3, true, 46751954357 / 3953001954357⟩
def pw7LoM : LogCert := ⟨-40, false, 367952755782439831285950021 / 9535567558500602367907043771⟩
def pw7HiP : LogCert := ⟨3, true, 23375977179 / 1976500977179⟩
def pw7HiM : LogCert := ⟨-40, false, 183976396517671407952545323 / 4767783760623849691643951573⟩

def pw8LoP : LogCert := ⟨3, true, 23422201421 / 1976547201421⟩
def pw8LoM : LogCert := ⟨-47, true, 3959905737191323821142362662343 / 85089544151798005516931367806407⟩
def pw8HiP : LogCert := ⟨3, true, 46844402843 / 3953094402843⟩
def pw8HiM : LogCert := ⟨-47, true, 7919808563999601968914363996561 / 170179085393212965360492374284689⟩

/-- **Kernel-Certified `ParityWyner` Tangent-Root Brackets for `n = 3, 4, 5, 6`**
    (plus `n = 7, 8`), each of exact width `10⁻¹²`. -/
theorem parityWyner_tangent_brackets_n3_to_n6 :
    (parityWynerH 3 ((948059206907 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 3 ((948059206908 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((948059206907 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((948059206908 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 3 a = 0) ∧
    (parityWynerH 4 ((990610932292 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 4 ((990610932293 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((990610932292 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((990610932293 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 4 a = 0) ∧
    (parityWynerH 5 ((997912110630 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 5 ((997912110631 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((997912110630 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((997912110631 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 5 a = 0) ∧
    (parityWynerH 6 ((999500118310 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 6 ((999500118311 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999500118310 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999500118311 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 6 a = 0) :=
  ⟨parityWyner_bracket_of_cert 3 (948059206907 / 10 ^ 12) (948059206908 / 10 ^ 12)
     pw3LoP pw3LoM pw3HiP pw3HiM (by decide +kernel),
   parityWyner_bracket_of_cert 4 (990610932292 / 10 ^ 12) (990610932293 / 10 ^ 12)
     pw4LoP pw4LoM pw4HiP pw4HiM (by decide +kernel),
   parityWyner_bracket_of_cert 5 (997912110630 / 10 ^ 12) (997912110631 / 10 ^ 12)
     pw5LoP pw5LoM pw5HiP pw5HiM (by decide +kernel),
   parityWyner_bracket_of_cert 6 (999500118310 / 10 ^ 12) (999500118311 / 10 ^ 12)
     pw6LoP pw6LoM pw6HiP pw6HiM (by decide +kernel)⟩

theorem parityWyner_tangent_brackets_n7_n8 :
    (parityWynerH 7 ((999876954357 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 7 ((999876954358 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999876954357 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999876954358 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 7 a = 0) ∧
    (parityWynerH 8 ((999969402842 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 8 ((999969402843 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999969402842 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999969402843 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 8 a = 0) :=
  ⟨parityWyner_bracket_of_cert 7 (999876954357 / 10 ^ 12) (999876954358 / 10 ^ 12)
     pw7LoP pw7LoM pw7HiP pw7HiM (by decide +kernel),
   parityWyner_bracket_of_cert 8 (999969402842 / 10 ^ 12) (999969402843 / 10 ^ 12)
     pw8LoP pw8LoM pw8HiP pw8HiM (by decide +kernel)⟩

/-! ## Section 3: Kernel-Certified Rational Lower Bound `C_occ > 1078066172756 / 10^12` -/

/-- Collective occupation-code savings ratio `C_occ(a, b)` over `ℝ`:
    `(h(a) - h(b)) / ((1 - 2 * √(a * b)) * log 2)`. -/
noncomputable def cOccWitness (a b : ℝ) : ℝ :=
  (binEntReal a - binEntReal b) / ((1 - 2 * Real.sqrt (a * b)) * Real.log 2)

def cOccA0 : ℚ := 53555819 / 10 ^ 8
def cOccB0 : ℚ := 1946846 / 10 ^ 8
def cOccRLo : ℚ := 102110201251821 / 10 ^ 15

def cOccCertA0 : LogCert := ⟨-3, true, 2355819 / 104755819⟩
def cOccCert1mA0 : LogCert := ⟨-3, false, 4755819 / 97644181⟩
def cOccCertB0 : LogCert := ⟨-18, true, 709990962167 / 18302177006583⟩
def cOccCert1mB0 : LogCert := ⟨0, false, 973423 / 99026577⟩

def checkCOccLowerBound : Bool :=
  let haLo : ℚ := -cOccA0 * (logEnclose cOccCertA0).2 -
                  (1 - cOccA0) * (logEnclose cOccCert1mA0).2
  let hbHi : ℚ := -cOccB0 * (logEnclose cOccCertB0).1 -
                  (1 - cOccB0) * (logEnclose cOccCert1mB0).1
  let target : ℚ := 1078066172756 / 10 ^ 12
  validLogCert cOccA0 cOccCertA0 &&
  validLogCert (1 - cOccA0) cOccCert1mA0 &&
  validLogCert cOccB0 cOccCertB0 &&
  validLogCert (1 - cOccB0) cOccCert1mB0 &&
  decide (0 < cOccRLo ∧ cOccRLo ^ 2 ≤ cOccA0 * cOccB0 ∧
          cOccA0 * cOccB0 < 1 / 4 ∧
          target * (1 - 2 * cOccRLo) * log2Bounds.2 < haLo - hbHi)

/-- **Kernel-Certified Rational Lower Bound `C_occ > 1078066172756 / 10^12` (`OF-02` Anchor)**:
    At `(a₀, b₀) = (53555819 / 10^8, 1946846 / 10^8)`, the shared occupation encoder-decoder
    witness strictly exceeds `1.078066172756`. -/
theorem c_occ_exceeds_1078066172756_trillionths :
    (((1078066172756 / 10 ^ 12 : ℚ)) : ℝ) <
      cOccWitness (cOccA0 : ℝ) (cOccB0 : ℝ) := by
  have hc : checkCOccLowerBound = true := by decide +kernel
  unfold checkCOccLowerBound at hc
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨⟨⟨hvA, hv1A⟩, hvB⟩, hv1B⟩, hr_pos, hr_sq, hab_lt, hineqQ⟩ := hc
  have hbA := logEnclose_sound cOccA0 cOccCertA0 hvA
  have hb1A := logEnclose_sound (1 - cOccA0) cOccCert1mA0 hv1A
  have hbB := logEnclose_sound cOccB0 cOccCertB0 hvB
  have hb1B := logEnclose_sound (1 - cOccB0) cOccCert1mB0 hv1B
  have hlog2 := log2Bounds_sound
  have ha0_pos : (0 : ℝ) < (cOccA0 : ℝ) := by unfold cOccA0; norm_num
  have h1a0_pos : (0 : ℝ) < 1 - (cOccA0 : ℝ) := by unfold cOccA0; norm_num
  have hb0_pos : (0 : ℝ) < (cOccB0 : ℝ) := by unfold cOccB0; norm_num
  have h1b0_pos : (0 : ℝ) < 1 - (cOccB0 : ℝ) := by unfold cOccB0; norm_num
  have h1a_eq : Real.log ((1 - cOccA0 : ℚ) : ℝ) = Real.log (1 - (cOccA0 : ℝ)) := by
    push_cast; rfl
  have h1b_eq : Real.log ((1 - cOccB0 : ℚ) : ℝ) = Real.log (1 - (cOccB0 : ℝ)) := by
    push_cast; rfl
  rw [h1a_eq] at hb1A
  rw [h1b_eq] at hb1B
  -- Lower bound on binEntReal a₀ - binEntReal b₀
  have hnum_ge :
      (-(cOccA0 : ℝ) * (((logEnclose cOccCertA0).2 : ℚ) : ℝ) -
       (1 - (cOccA0 : ℝ)) * (((logEnclose cOccCert1mA0).2 : ℚ) : ℝ)) -
      (-(cOccB0 : ℝ) * (((logEnclose cOccCertB0).1 : ℚ) : ℝ) -
       (1 - (cOccB0 : ℝ)) * (((logEnclose cOccCert1mB0).1 : ℚ) : ℝ)) ≤
      binEntReal (cOccA0 : ℝ) - binEntReal (cOccB0 : ℝ) := by
    unfold binEntReal
    have m1 := mul_le_mul_of_nonneg_left hbA.2 (le_of_lt ha0_pos)
    have m2 := mul_le_mul_of_nonneg_left hb1A.2 (le_of_lt h1a0_pos)
    have m3 := mul_le_mul_of_nonneg_left hbB.1 (le_of_lt hb0_pos)
    have m4 := mul_le_mul_of_nonneg_left hb1B.1 (le_of_lt h1b0_pos)
    linarith
  -- Upper bound on positive denominator (1 - 2 * √(a₀ * b₀)) * log 2
  have hr_le_sqrt : (cOccRLo : ℝ) ≤ Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ)) := by
    have hr_nn : (0 : ℝ) ≤ (cOccRLo : ℝ) := by exact_mod_cast le_of_lt hr_pos
    have hsq_r : (cOccRLo : ℝ) ^ 2 ≤ (cOccA0 : ℝ) * (cOccB0 : ℝ) := by exact_mod_cast hr_sq
    exact Real.le_sqrt_of_sq_le hsq_r
  have hsqrt_lt_half : Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ)) < 1 / 2 := by
    rw [Real.sqrt_lt' (by norm_num : (0 : ℝ) < 1 / 2)]
    have hab_r : ((cOccA0 * cOccB0 : ℚ) : ℝ) < ((1 / 4 : ℚ) : ℝ) := by exact_mod_cast hab_lt
    push_cast at hab_r
    linarith
  have h1m2_pos : 0 < 1 - 2 * Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ)) := by linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hden_pos : 0 < (1 - 2 * Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ))) * Real.log 2 :=
    mul_pos h1m2_pos hlog2_pos
  have hden_le :
      (1 - 2 * Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ))) * Real.log 2 ≤
      (1 - 2 * (cOccRLo : ℝ)) * ((log2Bounds.2 : ℚ) : ℝ) := by
    refine mul_le_mul (by linarith) hlog2.2.1 (le_of_lt hlog2_pos) (by linarith)
  unfold cOccWitness
  rw [lt_div_iff₀ hden_pos]
  have htarg_pos : (0 : ℝ) < (((1078066172756 / 10 ^ 12 : ℚ)) : ℝ) := by norm_num
  have hprod_le :
      (((1078066172756 / 10 ^ 12 : ℚ)) : ℝ) *
        ((1 - 2 * Real.sqrt ((cOccA0 : ℝ) * (cOccB0 : ℝ))) * Real.log 2) ≤
      (((1078066172756 / 10 ^ 12 : ℚ)) : ℝ) *
        ((1 - 2 * (cOccRLo : ℝ)) * ((log2Bounds.2 : ℚ) : ℝ)) :=
    mul_le_mul_of_nonneg_left hden_le (le_of_lt htarg_pos)
  have hineq_r :
      (((1078066172756 / 10 ^ 12 : ℚ)) : ℝ) *
        ((1 - 2 * (cOccRLo : ℝ)) * ((log2Bounds.2 : ℚ) : ℝ)) <
      (-(cOccA0 : ℝ) * (((logEnclose cOccCertA0).2 : ℚ) : ℝ) -
       (1 - (cOccA0 : ℝ)) * (((logEnclose cOccCert1mA0).2 : ℚ) : ℝ)) -
      (-(cOccB0 : ℝ) * (((logEnclose cOccCertB0).1 : ℚ) : ℝ) -
       (1 - (cOccB0 : ℝ)) * (((logEnclose cOccCert1mB0).1 : ℚ) : ℝ)) := by
    have hq_cast :
        ((((1078066172756 / 10 ^ 12 : ℚ) * (1 - 2 * cOccRLo) * log2Bounds.2 : ℚ)) : ℝ) <
        (((-cOccA0 * (logEnclose cOccCertA0).2 -
           (1 - cOccA0) * (logEnclose cOccCert1mA0).2) -
          (-cOccB0 * (logEnclose cOccCertB0).1 -
           (1 - cOccB0) * (logEnclose cOccCert1mB0).1) : ℚ) : ℝ) := by
      exact_mod_cast hineqQ
    push_cast at hq_cast ⊢
    linarith
  linarith

/-! ## Section 4: Exact Dyadic Rational Upper-Bound Certificates for `Quantum Harper` (`n ≤ 9`) -/

private lemma split_ordered_field {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (x y u v : k) (hu : 0 ≤ u) (hv : 0 ≤ v) (hx : u ≤ x) (hy : v ≤ y) :
    2 * ((x - u) * (y - v)) ≤ x - u + (y - v) + max 0 (2 * x * y - x - y) := by
  have a : 0 ≤ max 0 (2 * x * y - x - y) := le_max_left _ _
  rcases le_total (2 * (x - u)) 1 with ha | ha
  · nlinarith [mul_le_mul_of_nonneg_right ha (sub_nonneg.mpr hy)]
  rcases le_total (2 * (y - v)) 1 with hb | hb
  · nlinarith [mul_le_mul_of_nonneg_right hb (sub_nonneg.mpr hx)]
  have b := le_max_right (0 : k) (2 * x * y - x - y)
  linarith [mul_le_mul_of_nonneg_right ha hv, mul_le_mul_of_nonneg_right hb hu, mul_nonneg hu hv]

/-- **Universal Ordered-Field Dyadic Split Subadditivity (`Quantum Harper` Induction Step)**:
    Generalizes `RectangularHarper.dyadicSplit` to `ℚ` and any linearly ordered field `k`. -/
theorem dyadicSplit_ordered_field {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (x y u v : k) (hx : 0 ≤ x) (hy : 0 ≤ y) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    2 * (min x v + min u y) ≤
      2 * (x * v + u * y) + max 0 (x + y - 2 * x * y) + max 0 (u + v - 2 * u * v) := by
  have id_max (a b : k) : max 0 (a + b - 2 * a * b) =
      a + b - 2 * a * b + max 0 (2 * a * b - a - b) := by
    rcases le_total (a + b - 2 * a * b) 0 with h | h
    · rw [max_eq_left h, max_eq_right (by linarith)]; ring
    · rw [max_eq_right h, max_eq_left (by linarith)]; ring
  rw [id_max, id_max]
  have _s := le_max_left (0 : k) (2 * x * y - x - y)
  have _t := le_max_left (0 : k) (2 * u * v - u - v)
  have _p := min_le_left x v
  have _q := min_le_right x v
  have _w := min_le_left u y
  have _z := min_le_right u y
  rcases le_total u x with a | a <;> rcases le_total v y with b | b
  · linarith [split_ordered_field x y u v hu hv a b]
  · linarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]
  · linarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]
  · linarith [split_ordered_field u v x y hx hy a b]

/-- Dyadic rational Harper upper envelope for `k ∈ {0, 1, 2}`:
    `B₂(r, s) = min (2rs, rs + r + s, rs / 2 + 2(r + s)) ∈ ℚ`. -/
def dyadicHarperK2 (r s : ℕ) : ℚ :=
  min (2 * (r : ℚ) * s)
    (min ((r : ℚ) * s + r + s) (((r : ℚ) * s) / 2 + 2 * (r + s)))

/-- Twice `dyadicHarperK2 r s` as an exact natural number `min (4rs, 2(rs+r+s), rs + 4(r+s))`. -/
def twiceDyadicHarperK2 (r s : ℕ) : ℕ :=
  min (4 * r * s) (min (2 * (r * s + r + s)) (r * s + 4 * (r + s)))

lemma cast_twiceDyadicHarperK2 (r s : ℕ) :
    ((twiceDyadicHarperK2 r s : ℕ) : ℚ) = 2 * dyadicHarperK2 r s := by
  unfold twiceDyadicHarperK2 dyadicHarperK2
  have h2 : (0 : ℚ) ≤ 2 := by norm_num
  rw [mul_min_of_nonneg _ _ h2, mul_min_of_nonneg _ _ h2]
  push_cast
  congr 1
  · ring
  congr 1
  ring

/-- **Kernel-Certified Dyadic Harper Power Table through Total Rank 16 (`n ≤ 9` Frontier)**:
    1. (`k ∈ {0, 1}`) For every `(r, s)` with `1 ≤ r + s ≤ 8`,
       `2 ^ min(2rs, rs + r + s) ≤ (r + s) ^ (r + s)`.
    2. (`k ∈ {0, 1, 2}`) For every `(r, s)` with `1 ≤ r + s ≤ 16`,
       `2 ^ (2 * B₂(r, s)) ≤ (r + s) ^ (2 * (r + s))`.
    3. Sharpness of the `k = 2 -> 3` transition: at `r + s = 17` (`(r, s) = (8, 9)`),
       `k ≤ 2` gives `2 ^ 140 > 17 ^ 34`, whereas `k = 3` (`rs / 4 + 3(r + s) = 69`)
       restores `2 ^ (4 * 69) ≤ 17 ^ (4 * 17)`. -/
theorem quantum_harper_dyadic_tables_through_rank16 :
    (∀ r s : Fin 9, 1 ≤ r.val + s.val → r.val + s.val ≤ 8 →
      2 ^ min (2 * r.val * s.val) (r.val * s.val + r.val + s.val) ≤
        (r.val + s.val) ^ (r.val + s.val)) ∧
    (∀ r s : Fin 17, 1 ≤ r.val + s.val → r.val + s.val ≤ 16 →
      2 ^ twiceDyadicHarperK2 r.val s.val ≤
        (r.val + s.val) ^ (2 * (r.val + s.val))) ∧
    ((17 : ℕ) ^ (2 * 17) < 2 ^ twiceDyadicHarperK2 8 9 ∧
     2 ^ (8 * 9 + 12 * (8 + 9)) ≤ (17 : ℕ) ^ (4 * 17)) := by
  refine ⟨?_, ?_, ?_⟩
  · decide +kernel
  · decide +kernel
  · decide +kernel

/-- **Logarithmic Projection-Harper Bridge through Total Rank 16**:
    For any `1 ≤ r + s ≤ 16`, any score `S : ℝ` satisfying the dyadic rational bound
    `S ≤ dyadicHarperK2 r s` satisfies the Quantum Projection Harper inequality
    `S * Real.log 2 ≤ (r + s) * Real.log (r + s)` (and strictly `<` when `S < dyadicHarperK2 r s`). -/
theorem dyadicHarperK2_implies_projection_harper {r s : ℕ}
    (hp : 1 ≤ r + s) (hd : r + s ≤ 16) (S : ℝ) :
    (S ≤ ((dyadicHarperK2 r s : ℚ) : ℝ) →
      S * Real.log 2 ≤ ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) ∧
    (S < ((dyadicHarperK2 r s : ℚ) : ℝ) →
      S * Real.log 2 < ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) := by
  have hr_lt : r < 17 := by omega
  have hs_lt : s < 17 := by omega
  have hpow_nat : 2 ^ twiceDyadicHarperK2 r s ≤ (r + s) ^ (2 * (r + s)) :=
    quantum_harper_dyadic_tables_through_rank16.2.1 ⟨r, hr_lt⟩ ⟨s, hs_lt⟩ hp hd
  have hpow_real : (2 : ℝ) ^ twiceDyadicHarperK2 r s ≤ ((r + s : ℕ) : ℝ) ^ (2 * (r + s)) := by
    exact_mod_cast hpow_nat
  have hlog_ineq := Real.log_le_log (by positivity) hpow_real
  rw [Real.log_pow, Real.log_pow] at hlog_ineq
  have hcast : ((twiceDyadicHarperK2 r s : ℕ) : ℝ) = 2 * ((dyadicHarperK2 r s : ℚ) : ℝ) := by
    have hq := cast_twiceDyadicHarperK2 r s
    have hr : (((twiceDyadicHarperK2 r s : ℕ) : ℚ) : ℝ) = ((2 * dyadicHarperK2 r s : ℚ) : ℝ) :=
      congrArg (fun x : ℚ => (x : ℝ)) hq
    simpa using hr
  rw [hcast] at hlog_ineq
  push_cast at hlog_ineq ⊢
  have henv : ((dyadicHarperK2 r s : ℚ) : ℝ) * Real.log 2 ≤
      ((r : ℝ) + (s : ℝ)) * Real.log ((r : ℝ) + (s : ℝ)) := by
    linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  constructor
  · intro hle
    exact (mul_le_mul_of_nonneg_right hle (le_of_lt hlog2_pos)).trans henv
  · intro hlt
    exact lt_of_lt_of_le (mul_lt_mul_of_pos_right hlt hlog2_pos) henv

/-! ### Nine-Mode (`n = 9`) Signed Integer Contraction Certificates (`5+5`, Rank 15, Rank 16) -/

/-- Unified signed integer contraction certificate predicate for `Quantum Harper` (`n = 9`):
    `scale = 100` for `5 + 5`, `scale = 225` (`15²`) for Rank 15, and `scale = 256` (`16²`) for Rank 16. -/
def SignedHarperFit (scale : ℕ) (m : ℝ) (cost : ℤ) (err : ℕ) : Prop :=
  ∃ test residual : ℝ,
    0 ≤ test ∧
    (10 : ℝ) ^ 95 * m + test = (cost : ℝ) + residual ∧
    (scale : ℝ) * residual ≤ (512 : ℝ) ^ 2 * (err : ℝ)

theorem signed_harper_envelope {κ : Type*} [Fintype κ] (scale : ℕ) (z v q : κ → ℝ)
    (weight : ∀ j, (scale : ℝ) * |z j| ≤ (512 : ℝ) ^ 2 * q j) :
    (scale : ℝ) * (∑ j, v j * z j) ≤ (512 : ℝ) ^ 2 * ∑ j, |v j| * q j := by
  rw [Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  have hsc : (0 : ℝ) ≤ (scale : ℝ) := Nat.cast_nonneg scale
  calc (scale : ℝ) * (v i * z i)
      ≤ (scale : ℝ) * |v i * z i| := mul_le_mul_of_nonneg_left (le_abs_self _) hsc
    _ = |v i| * ((scale : ℝ) * |z i|) := by rw [abs_mul]; ring
    _ ≤ |v i| * ((512 : ℝ) ^ 2 * q i) := mul_le_mul_of_nonneg_left (weight i) (abs_nonneg _)
    _ = (512 : ℝ) ^ 2 * (|v i| * q i) := by ring

theorem signed_harper_exclude {scale : ℕ} {x m t : ℝ} {b : ℤ} {e : ℕ}
    (hsc : 0 < scale) (ht : 0 ≤ t) (dom : x ≤ m)
    (lift : t ≤ m → SignedHarperFit scale m b e)
    (charge : (scale : ℤ) * b + 512 ^ 2 * (e : ℤ) < 0) :
    x < t := by
  by_contra h
  have hm : t ≤ m := le_trans (le_of_not_gt h) dom
  have hm_nn : 0 ≤ m := le_trans ht hm
  obtain ⟨test, res, hp, hi, he⟩ := lift hm
  have hc : (scale : ℝ) * (b : ℝ) + (512 : ℝ) ^ 2 * (e : ℝ) < 0 := by exact_mod_cast charge
  have hsc_r : (0 : ℝ) < (scale : ℝ) := by exact_mod_cast hsc
  have hmul : (scale : ℝ) * ((10 : ℝ) ^ 95 * m + test) =
      (scale : ℝ) * (b : ℝ) + (scale : ℝ) * res := by
    rw [hi]; ring
  have hnn : 0 ≤ (scale : ℝ) * ((10 : ℝ) ^ 95 * m + test) := by
    have h1 : 0 ≤ (10 : ℝ) ^ 95 * m + test := by positivity
    exact mul_nonneg (le_of_lt hsc_r) h1
  linarith

-- 1. Nine-mode 5 + 5 exact integer contraction (`T51`, S_{5,5} < 65 / 2)
def cost55 : ℤ := -99999999956265089602977919291978485303994490374441245491865229389995788042073452520020005867225088
def err55 : ℕ := 2740753151052251534260720636935373274445045279917405377939618371392743179900796245759007653888

-- 2. Nine-mode Rank 15 (`OF-03`: 5 + 10 < 55, 6 + 9 < 57, 7 + 8 < 58)
def cost510 : ℤ := -99999999365438346115431480413669622622082038253891922495893178961760241268703688244891050166976512
def err510 : ℕ := 16165452751342569524042030533554504704811691493328579573197800935794305992151594712256479232
def cost69 : ℤ := -99999999570264839758208145573224046873415371816309280931826486877305855292496697285490733261783040
def err69 : ℕ := 27536798294762809990113623087278068684011232486827013704392549866520318943641578833528750080
def cost78 : ℤ := -99999999792308980136270639785712163630483347567176419025227455947106136007038848728018256790552576
def err78 : ℕ := 150218596771183139077735473775778951465204292080841494135294713055445663183413087209275785216

-- 3. Nine-mode Rank 16 (`OF-03`: 5 + 11 < 119/2, 6 + 10 < 62, 7 + 9 < 127/2, 8 + 8 < 64001/1000)
def cost511 : ℤ := -99999999231577744407970064890411907084861762114760641759979118990463461709870716850304099664527360
def err511 : ℕ := 15069395350357224539163872742769358372218792262701646776281408575158482227345279494519783424
def cost610 : ℤ := -99999999383965913236804109860212595109973173358852635683608895662418991375641542287067143259291648
def err610 : ℕ := 22765778512211781687817604304413936528712236682661769830204261250409955183223461589911863296
def cost79 : ℤ := -99999999610184879418461136873123368621397185357577222361739772753069436518281501208880116182024192
def err79 : ℕ := 48168584418823991799194557161147729023081882203361319236458869791330227461002873253782355968
def cost88 : ℤ := -99999999827310394640818172267160539646534070059206200351908745882820265128347062193924246113091584
def err88 : ℕ := 14576019508132569828354864213398810576934440187880069434013283005232621473952356830272970293248

/-- Kernel verification of all 8 nine-mode (`n = 9`) 100-digit integer contraction charges
    and exact dyadic Harper target values (`B₂(r, s)`). -/
theorem nine_mode_all_eight_charges_and_dyadic_targets :
    (100 * cost55 + 512 ^ 2 * (err55 : ℤ) < 0 ∧ dyadicHarperK2 5 5 = 65 / 2) ∧
    (225 * cost510 + 512 ^ 2 * (err510 : ℤ) < 0 ∧ dyadicHarperK2 5 10 = 55) ∧
    (225 * cost69 + 512 ^ 2 * (err69 : ℤ) < 0 ∧ dyadicHarperK2 6 9 = 57) ∧
    (225 * cost78 + 512 ^ 2 * (err78 : ℤ) < 0 ∧ dyadicHarperK2 7 8 = 58) ∧
    (256 * cost511 + 512 ^ 2 * (err511 : ℤ) < 0 ∧ dyadicHarperK2 5 11 = 119 / 2) ∧
    (256 * cost610 + 512 ^ 2 * (err610 : ℤ) < 0 ∧ dyadicHarperK2 6 10 = 62) ∧
    (256 * cost79 + 512 ^ 2 * (err79 : ℤ) < 0 ∧ dyadicHarperK2 7 9 = 127 / 2) ∧
    (256 * cost88 + 512 ^ 2 * (err88 : ℤ) < 0 ∧ dyadicHarperK2 8 8 = 64) := by
  refine ⟨⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩,
          ⟨by decide, by decide +kernel⟩⟩

/-- **Nine-Mode (`n = 9`) Dyadic Rational Upper-Bound & Projection-Harper Closure Theorem**:
    Composes the 8 kernel-checked integer residual contractions with `dyadicHarperK2_implies_projection_harper`:
    - `5 + 5`: `S_{5,5} < 65 / 2` and `S_{5,5} * log 2 < 10 * log 10`;
    - Rank 15 (`5 + 10`, `6 + 9`, `7 + 8`): `S_{5,10} < 55`, `S_{6,9} < 57`, `S_{7,8} < 58`, and
      `S_{r,s} * log 2 < 15 * log 15` on all three parity splits;
    - Rank 16 (`5 + 11`, `6 + 10`, `7 + 9`, `8 + 8`): `S_{5,11} < 119 / 2`, `S_{6,10} < 62`,
      `S_{7,9} < 127 / 2` (with `S_{r,s} * log 2 < 16 * log 16` on all three), and
      `S_{8,8} < 64001 / 1000`. -/
theorem quantum_harper_nine_mode_dyadic_closure
    {s55 s510 s69 s78 s511 s610 s79 s88 : ℝ}
    (h55 : (65 : ℝ) / 2 ≤ s55 → SignedHarperFit 100 s55 cost55 err55)
    (h510 : (55 : ℝ) ≤ s510 → SignedHarperFit 225 s510 cost510 err510)
    (h69 : s510 < 55 → (57 : ℝ) ≤ s69 → SignedHarperFit 225 s69 cost69 err69)
    (h78 : s69 < 57 → (58 : ℝ) ≤ s78 → SignedHarperFit 225 s78 cost78 err78)
    (h511 : (119 : ℝ) / 2 ≤ s511 → SignedHarperFit 256 s511 cost511 err511)
    (h610 : s511 < 119 / 2 → (62 : ℝ) ≤ s610 → SignedHarperFit 256 s610 cost610 err610)
    (h79 : s610 < 62 → (127 : ℝ) / 2 ≤ s79 → SignedHarperFit 256 s79 cost79 err79)
    (h88 : (64001 : ℝ) / 1000 ≤ s88 → SignedHarperFit 256 s88 cost88 err88) :
    (s55 < 65 / 2 ∧ s55 * Real.log 2 < 10 * Real.log 10) ∧
    (s510 < 55 ∧ s69 < 57 ∧ s78 < 58 ∧
     s510 * Real.log 2 < 15 * Real.log 15 ∧
     s69 * Real.log 2 < 15 * Real.log 15 ∧
     s78 * Real.log 2 < 15 * Real.log 15) ∧
    (s511 < 119 / 2 ∧ s610 < 62 ∧ s79 < 127 / 2 ∧ s88 < 64001 / 1000 ∧
     s511 * Real.log 2 < 16 * Real.log 16 ∧
     s610 * Real.log 2 < 16 * Real.log 16 ∧
     s79 * Real.log 2 < 16 * Real.log 16) := by
  have c := nine_mode_all_eight_charges_and_dyadic_targets
  have b55 : s55 < 65 / 2 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s55) h55 c.1.1
  have b510 : s510 < 55 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s510) h510 c.2.1.1
  have b69 : s69 < 57 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s69) (h69 b510) c.2.2.1.1
  have b78 : s78 < 58 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s78) (h78 b69) c.2.2.2.1.1
  have b511 : s511 < 119 / 2 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s511) h511 c.2.2.2.2.1.1
  have b610 : s610 < 62 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s610) (h610 b511) c.2.2.2.2.2.1.1
  have b79 : s79 < 127 / 2 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s79) (h79 b610) c.2.2.2.2.2.2.1.1
  have b88 : s88 < 64001 / 1000 :=
    signed_harper_exclude (by decide) (by norm_num) (le_refl s88) h88 c.2.2.2.2.2.2.2.1
  have p55 : s55 * Real.log 2 < 10 * Real.log 10 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 5) (s := 5) (by decide) (by decide) s55).2
    rw [c.1.2] at h; norm_num at h; exact h b55
  have p510 : s510 * Real.log 2 < 15 * Real.log 15 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 5) (s := 10) (by decide) (by decide) s510).2
    rw [c.2.1.2] at h; norm_num at h; exact h b510
  have p69 : s69 * Real.log 2 < 15 * Real.log 15 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 6) (s := 9) (by decide) (by decide) s69).2
    rw [c.2.2.1.2] at h; norm_num at h; exact h b69
  have p78 : s78 * Real.log 2 < 15 * Real.log 15 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 7) (s := 8) (by decide) (by decide) s78).2
    rw [c.2.2.2.1.2] at h; norm_num at h; exact h b78
  have p511 : s511 * Real.log 2 < 16 * Real.log 16 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 5) (s := 11) (by decide) (by decide) s511).2
    rw [c.2.2.2.2.1.2] at h; norm_num at h; exact h b511
  have p610 : s610 * Real.log 2 < 16 * Real.log 16 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 6) (s := 10) (by decide) (by decide) s610).2
    rw [c.2.2.2.2.2.1.2] at h; norm_num at h; exact h b610
  have p79 : s79 * Real.log 2 < 16 * Real.log 16 := by
    have h := (dyadicHarperK2_implies_projection_harper (r := 7) (s := 9) (by decide) (by decide) s79).2
    rw [c.2.2.2.2.2.2.1.2] at h; norm_num at h; exact h b79
  exact ⟨⟨b55, p55⟩,
         ⟨b510, b69, b78, p510, p69, p78⟩,
         ⟨b511, b610, b79, b88, p511, p610, p79⟩⟩

end Lane4

#print axioms Lane4.artanhPoly6_encloses_log_ratio
#print axioms Lane4.log2Bounds_sound
#print axioms Lane4.logEnclose_sound
#print axioms Lane4.parityWynerH_eq_linear_logs
#print axioms Lane4.parityWyner_bracket_of_cert
#print axioms Lane4.parityWyner_tangent_brackets_n3_to_n6
#print axioms Lane4.parityWyner_tangent_brackets_n7_n8
#print axioms Lane4.c_occ_exceeds_1078066172756_trillionths
#print axioms Lane4.dyadicSplit_ordered_field
#print axioms Lane4.quantum_harper_dyadic_tables_through_rank16
#print axioms Lane4.dyadicHarperK2_implies_projection_harper
#print axioms Lane4.signed_harper_envelope
#print axioms Lane4.signed_harper_exclude
#print axioms Lane4.nine_mode_all_eight_charges_and_dyadic_targets
#print axioms Lane4.quantum_harper_nine_mode_dyadic_closure

