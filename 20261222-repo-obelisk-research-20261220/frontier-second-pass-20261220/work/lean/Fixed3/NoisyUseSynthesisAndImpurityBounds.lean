import Mathlib.Tactic
import Comp10_UseSynthesisAndGaugeFactorization
import Comp11_DualityThresholdAndFourTagPolarization
import Comp13_MaximalUnifiedGeneralization

set_option autoImplicit false

namespace Lane3.NoisySynthesis

/-!
# Breakthrough 2: Quantitative Noisy Use-Synthesis & Cross-Moment Impurity Bounds
## (`Comp10` × `Comp11` × `Comp13` Cross-Rung Theorem)

Generalizes `Comp10.unified_execution_iff` from deterministic `0/1` records to rational
stochastic/weighted record kernels `W : H → O → ℚ` (`W h o ≥ 0`, `∑ h, ∑ o, W h o = 1`) and
`n`-valued targets `Q : H → Fin n`, composing directly with `Comp13.universal_n_tag_polarization`
and `Comp11.duality_one_third_noise_threshold`:

1. **Collision / Randomized Error = Cross-Moment Impurity:** On every active observation fiber `o`,
   the average randomized/collision decoding error equals `1 - ∑ i, p(i | o)^2 = ∑_{i ≠ j} p(i | o) p(j | o)`.
2. **Sharp Universal Two-Sided Bayes-Impurity Sandwich:** Optimal deterministic Bayes error
   `1 - max_i p(i | o)` satisfies `(1/2) * (1 - ∑_i p_i^2) ≤ 1 - max_i p_i ≤ 1 - ∑_i p_i^2` with
   both constants `1/2` and `1` proved sharp across all `n ≥ 2`.
3. **Zero-Noise `Comp10` Limit & `Comp11` `p < 1/3` Kraus Threshold Bridge:** Global Bayes error
   vanishes iff global cross-moment impurity vanishes iff `Q` is constant on positive-weight fibers,
   recovering `Comp10.unified_execution_iff` on deterministic kernels and linking 4-tag depolarizing
   use-synthesis directly to `Comp11`'s `(1 - p)(1 - 3p) > 0 ↔ p < 1/3` Kraus duality threshold.
-/

/-! ## Section 1: Rational Stochastic / Weighted Record Kernels & Fiber Posteriors -/

/-- A normalized nonnegative rational joint record-observation kernel `W : H → O → ℚ`. -/
structure WeightedRecordKernel (H O : Type*) [Fintype H] [Fintype O] where
  W : H → O → ℚ
  nonneg : ∀ h o, 0 ≤ W h o
  sum_one : ∑ h : H, ∑ o : O, W h o = 1

/-- Marginal weight `p(o) = ∑_h W(h, o)` of observation fiber `o`. -/
def obsWeight {H O : Type*} [Fintype H] [Fintype O]
    (K : WeightedRecordKernel H O) (o : O) : ℚ :=
  ∑ h : H, K.W h o

/-- Joint target-observation weight `p(Q = i, o) = ∑_{h : Q h = i} W(h, o)`. -/
def tagObsWeight {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (i : Fin n) : ℚ :=
  ∑ h : H, if Q h = i then K.W h o else 0

/-- Posterior target distribution `p(i | o) = p(Q = i, o) / p(o)` on observation fiber `o`. -/
def posterior {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (i : Fin n) : ℚ :=
  tagObsWeight K Q o i / obsWeight K o

theorem obsWeight_nonneg {H O : Type*} [Fintype H] [Fintype O]
    (K : WeightedRecordKernel H O) (o : O) :
    0 ≤ obsWeight K o :=
  Finset.sum_nonneg (fun h _ => K.nonneg h o)

theorem sum_obsWeight_eq_one {H O : Type*} [Fintype H] [Fintype O]
    (K : WeightedRecordKernel H O) :
    ∑ o : O, obsWeight K o = 1 := by
  dsimp [obsWeight]
  rw [Finset.sum_comm]
  exact K.sum_one

theorem tagObsWeight_nonneg {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (i : Fin n) :
    0 ≤ tagObsWeight K Q o i := by
  refine Finset.sum_nonneg ?_
  intro h _
  split_ifs
  · exact K.nonneg h o
  · exact le_rfl

theorem sum_tagObsWeight_eq_obsWeight {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) :
    ∑ i : Fin n, tagObsWeight K Q o i = obsWeight K o := by
  dsimp [tagObsWeight, obsWeight]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro h _
  simp [Finset.sum_ite_eq]

theorem posterior_nonneg {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (i : Fin n) :
    0 ≤ posterior K Q o i :=
  div_nonneg (tagObsWeight_nonneg K Q o i) (obsWeight_nonneg K o)

theorem posterior_sum_one {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (ho : 0 < obsWeight K o) :
    ∑ i : Fin n, posterior K Q o i = 1 := by
  dsimp [posterior]
  rw [← Finset.sum_div, sum_tagObsWeight_eq_obsWeight, div_self (ne_of_gt ho)]

/-! ## Section 2: Collision Decoding Error = Exact Cross-Moment Impurity (`Comp13` Polarization) -/

/-- Randomized / Thompson collision decoding error `∑_i p_i (1 - p_i)`. -/
def collisionError {n : ℕ} (p : Fin n → ℚ) : ℚ :=
  ∑ i : Fin n, p i * (1 - p i)

/-- Quadratic / Gini linear impurity `1 - ∑_i p_i^2`. -/
def linearImpurity {n : ℕ} (p : Fin n → ℚ) : ℚ :=
  1 - ∑ i : Fin n, p i ^ 2

/-- Off-diagonal cross-moment impurity `∑_{i ≠ j} p_i p_j`. -/
def crossMomentImpurity {n : ℕ} (p : Fin n → ℚ) : ℚ :=
  ∑ i : Fin n, ∑ j : Fin n, if i ≠ j then p i * p j else 0

/-- **Part (a) — Simplex Polarization Theorem**:
    For any normalized `n`-tag vector `p : Fin n → ℚ` (`∑_i p_i = 1`), randomized collision decoding
    error equals `1 - ∑_i p_i^2` and equals the exact off-diagonal cross-moment sum `∑_{i ≠ j} p_i p_j`. -/
theorem collision_error_eq_cross_moment_impurity {n : ℕ} (p : Fin n → ℚ)
    (hsum : ∑ i : Fin n, p i = 1) :
    collisionError p = linearImpurity p ∧
      linearImpurity p = crossMomentImpurity p := by
  refine ⟨?_, Comp13.universal_n_tag_polarization n p hsum⟩
  dsimp [collisionError, linearImpurity]
  have hterm : ∀ i : Fin n, p i * (1 - p i) = p i - p i ^ 2 := fun i => by ring
  simp_rw [hterm, Finset.sum_sub_distrib, hsum]

/-- **Part (a) — Fiber Posterior Collision-Impurity Theorem**:
    On every active observation fiber `o` (`0 < obsWeight K o`), average randomized/collision
    decoding error equals `1 - ∑_i p(i | o)^2 = ∑_{i ≠ j} p(i | o) p(j | o)`. -/
theorem fiber_collision_error_eq_cross_moment_impurity
    {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) (o : O) (ho : 0 < obsWeight K o) :
    collisionError (posterior K Q o) = 1 - ∑ i : Fin n, (posterior K Q o i) ^ 2 ∧
      1 - ∑ i : Fin n, (posterior K Q o i) ^ 2 = crossMomentImpurity (posterior K Q o) :=
  collision_error_eq_cross_moment_impurity (posterior K Q o) (posterior_sum_one K Q o ho)

/-! ## Section 3: Optimal Deterministic Bayes Error & Sharp Universal Two-Sided Sandwich -/

/-- Maximum posterior probability `max_i p_i` over `Fin n` (`0 < n`). -/
def maxProb {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) : ℚ :=
  Finset.univ.sup' ⟨⟨0, hn⟩, Finset.mem_univ _⟩ p

/-- Optimal deterministic Bayes decoding error `1 - max_i p_i` (`0 < n`). -/
def bayesError {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) : ℚ :=
  1 - maxProb hn p

theorem le_maxProb {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) (i : Fin n) :
    p i ≤ maxProb hn p :=
  Finset.le_sup' p (Finset.mem_univ i)

private lemma exists_mem_eq_sup'_aux {α : Type*} [DecidableEq α]
    (s : Finset α) (hs : s.Nonempty) (p : α → ℚ) :
    ∃ a ∈ s, p a = s.sup' hs p := by
  induction s using Finset.induction_on with
  | empty =>
    exact (Finset.not_nonempty_empty hs).elim
  | @insert a t hat ih =>
    by_cases ht : t.Nonempty
    · have hrewrite : (insert a t).sup' hs p = max (p a) (t.sup' ht p) :=
        Finset.sup'_insert ht p
      rcases max_choice (p a) (t.sup' ht p) with hmax | hmax
      · exact ⟨a, Finset.mem_insert_self a t, (hrewrite.trans hmax).symm⟩
      · rcases ih ht with ⟨b, hbt, hb⟩
        exact ⟨b, Finset.mem_insert_of_mem hbt, hb.trans (hrewrite.trans hmax).symm⟩
    · have hteq : t = ∅ := Finset.not_nonempty_iff_eq_empty.mp ht
      subst hteq
      refine ⟨a, Finset.mem_singleton_self a, ?_⟩
      simp

/-- An optimal MAP class `i₀ : Fin n` always attains `maxProb hn p`, minimizing deterministic error `1 - p i`. -/
theorem exists_optimal_map_tag {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ) :
    (∃ i₀ : Fin n, p i₀ = maxProb hn p ∧ 1 - p i₀ = bayesError hn p) ∧
    (∀ c : Fin n, bayesError hn p ≤ 1 - p c) := by
  refine ⟨?_, ?_⟩
  · rcases exists_mem_eq_sup'_aux Finset.univ ⟨⟨0, hn⟩, Finset.mem_univ _⟩ p with ⟨i₀, _, hi₀⟩
    exact ⟨i₀, hi₀, by dsimp [bayesError, maxProb]; rw [hi₀]⟩
  · intro c
    dsimp [bayesError]
    linarith [le_maxProb hn p c]

/-- **Part (b) — Universal Two-Sided Bayes-vs-Impurity Sandwich**:
    For every `n > 0` and every probability vector `p : Fin n → ℚ` (`p_i ≥ 0`, `∑_i p_i = 1`),
    `(1/2) * (1 - ∑_i p_i^2) ≤ 1 - max_i p_i ≤ 1 - ∑_i p_i^2`,
    and equivalently in terms of `crossMomentImpurity p`. -/
theorem universal_bayes_impurity_sandwich {n : ℕ} (hn : 0 < n) (p : Fin n → ℚ)
    (hnonneg : ∀ i : Fin n, 0 ≤ p i) (hsum : ∑ i : Fin n, p i = 1) :
    (1 / 2 : ℚ) * (1 - ∑ i : Fin n, p i ^ 2) ≤ 1 - maxProb hn p ∧
    1 - maxProb hn p ≤ 1 - ∑ i : Fin n, p i ^ 2 ∧
    (1 / 2 : ℚ) * crossMomentImpurity p ≤ bayesError hn p ∧
    bayesError hn p ≤ crossMomentImpurity p := by
  set M := maxProb hn p
  -- Upper bound: ∑_i p_i^2 ≤ M * ∑_i p_i = M
  have hsum_sq_le : ∑ i : Fin n, p i ^ 2 ≤ M := by
    have hstep : ∑ i : Fin n, p i ^ 2 ≤ ∑ i : Fin n, M * p i := by
      refine Finset.sum_le_sum ?_
      intro i _
      rw [sq]
      exact mul_le_mul_of_nonneg_right (le_maxProb hn p i) (hnonneg i)
    rw [← Finset.mul_sum, hsum, mul_one] at hstep
    exact hstep
  -- Lower bound: 2*M - 1 ≤ M^2 = p(i₀)^2 ≤ ∑_i p_i^2
  rcases (exists_optimal_map_tag hn p).1 with ⟨i₀, hi₀, _⟩
  have hM2_le : M ^ 2 ≤ ∑ i : Fin n, p i ^ 2 := by
    have hsingle : p i₀ ^ 2 ≤ ∑ i : Fin n, p i ^ 2 :=
      Finset.single_le_sum (fun i _ => sq_nonneg (p i)) (Finset.mem_univ i₀)
    simpa [hi₀] using hsingle
  have hsq_id : (M - 1) ^ 2 = M ^ 2 - 2 * M + 1 := by ring
  have h2M_le : 2 * M - 1 ≤ M ^ 2 := by
    linarith [sq_nonneg (M - 1), hsq_id]
  have hlo : (1 / 2 : ℚ) * (1 - ∑ i : Fin n, p i ^ 2) ≤ 1 - M := by
    linarith [h2M_le, hM2_le]
  have hhi : 1 - M ≤ 1 - ∑ i : Fin n, p i ^ 2 := by
    linarith [hsum_sq_le]
  have hpol : 1 - ∑ i : Fin n, p i ^ 2 = crossMomentImpurity p :=
    Comp13.universal_n_tag_polarization n p hsum
  refine ⟨hlo, hhi, ?_, ?_⟩
  · dsimp [bayesError]; rw [← hpol]; exact hlo
  · dsimp [bayesError]; rw [← hpol]; exact hhi

/-- 2-support test distribution `(1 - ε, ε, 0, ..., 0)` on `Fin n` (`n ≥ 2`). -/
def twoSupportDist {n : ℕ} (_hn2 : 2 ≤ n) (ε : ℚ) (i : Fin n) : ℚ :=
  if i.val = 0 then 1 - ε else if i.val = 1 then ε else 0

private lemma sum_twoSupportDist {n : ℕ} (hn2 : 2 ≤ n) (ε : ℚ) :
    ∑ i : Fin n, twoSupportDist hn2 ε i = 1 := by
  let i0 : Fin n := ⟨0, by omega⟩
  let i1 : Fin n := ⟨1, by omega⟩
  have h01 : i0 ≠ i1 := by
    intro h
    have hv := congrArg Fin.val h
    dsimp [i0, i1] at hv
    omega
  have hrest : ∀ i : Fin n, i ≠ i0 → i ≠ i1 → twoSupportDist hn2 ε i = 0 := by
    intro i h0 h1
    have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
    have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
    simp [twoSupportDist, hv0, hv1]
  have hsub : ({i0, i1} : Finset (Fin n)) ⊆ Finset.univ := Finset.subset_univ _
  rw [← Finset.sum_subset hsub (fun x _ hx => by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
    exact hrest x hx.1 hx.2)]
  rw [Finset.sum_pair h01]
  dsimp [twoSupportDist, i0, i1]
  ring

private lemma sum_sq_twoSupportDist {n : ℕ} (hn2 : 2 ≤ n) (ε : ℚ) :
    ∑ i : Fin n, (twoSupportDist hn2 ε i) ^ 2 = (1 - ε) ^ 2 + ε ^ 2 := by
  let i0 : Fin n := ⟨0, by omega⟩
  let i1 : Fin n := ⟨1, by omega⟩
  have h01 : i0 ≠ i1 := by
    intro h
    have hv := congrArg Fin.val h
    dsimp [i0, i1] at hv
    omega
  have hrest : ∀ i : Fin n, i ≠ i0 → i ≠ i1 → (twoSupportDist hn2 ε i) ^ 2 = 0 := by
    intro i h0 h1
    have hv0 : i.val ≠ 0 := fun hv => h0 (Fin.ext hv)
    have hv1 : i.val ≠ 1 := fun hv => h1 (Fin.ext hv)
    simp [twoSupportDist, hv0, hv1]
  have hsub : ({i0, i1} : Finset (Fin n)) ⊆ Finset.univ := Finset.subset_univ _
  rw [← Finset.sum_subset hsub (fun x _ hx => by
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
    exact hrest x hx.1 hx.2)]
  rw [Finset.sum_pair h01]
  dsimp [twoSupportDist, i0, i1]

/-- **Sharpness of Both Constants `1/2` and `1`** across every target arity `n ≥ 2`:
    1. Upper constant `1` is attained with positive impurity (`1/2`) at `ε = 1/2`.
    2. Lower constant `1/2` cannot be increased: for every `c > 1/2`, some valid noisy distribution
       satisfies `1 - max_i p_i < c * (1 - ∑_i p_i^2)`. -/
theorem universal_bayes_impurity_sandwich_sharp {n : ℕ} (hn2 : 2 ≤ n) :
    let hn : 0 < n := by omega
    (∃ p : Fin n → ℚ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧
      0 < 1 - ∑ i, p i ^ 2 ∧ 1 - maxProb hn p = 1 - ∑ i, p i ^ 2) ∧
    (∀ c : ℚ, (1 / 2 : ℚ) < c →
      ∃ p : Fin n → ℚ, (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1 ∧
        0 < 1 - ∑ i, p i ^ 2 ∧ 1 - maxProb hn p < c * (1 - ∑ i, p i ^ 2)) := by
  intro hn
  refine ⟨?_, ?_⟩
  · -- ε = 1/2 achieves exact upper equality 1/2 = 1/2
    let p := twoSupportDist hn2 (1 / 2)
    have hp_nn : ∀ i : Fin n, 0 ≤ p i := by
      intro i
      dsimp [p, twoSupportDist]
      split_ifs <;> norm_num
    have hp_max : maxProb hn p = 1 / 2 := by
      apply le_antisymm
      · refine Finset.sup'_le _ _ ?_
        intro i _
        dsimp [p, twoSupportDist]
        split_ifs <;> norm_num
      · have h0 : p ⟨0, hn⟩ = 1 / 2 := by dsimp [p, twoSupportDist]; norm_num
        rw [← h0]
        exact le_maxProb hn p ⟨0, hn⟩
    refine ⟨p, hp_nn, sum_twoSupportDist hn2 (1 / 2), ?_, ?_⟩
    · rw [sum_sq_twoSupportDist hn2 (1 / 2)]; norm_num
    · rw [hp_max, sum_sq_twoSupportDist hn2 (1 / 2)]; norm_num
  · -- For c > 1/2, pick ε = min (1/4) ((2*c - 1) / (4*c)) ∈ (0, 1/4]
    intro c hc
    have hc_pos : 0 < c := by linarith
    have h4c_pos : 0 < 4 * c := by linarith
    let ε : ℚ := min (1 / 4) ((2 * c - 1) / (4 * c))
    have hε_pos : 0 < ε := by
      refine lt_min (by norm_num) ?_
      exact div_pos (by linarith) h4c_pos
    have hε_le_quarter : ε ≤ 1 / 4 := min_le_left _ _
    have hε_le_frac : ε ≤ (2 * c - 1) / (4 * c) := min_le_right _ _
    let p := twoSupportDist hn2 ε
    have hp_nn : ∀ i : Fin n, 0 ≤ p i := by
      intro i
      dsimp [p, twoSupportDist]
      split_ifs <;> linarith
    have hp_max : maxProb hn p = 1 - ε := by
      apply le_antisymm
      · refine Finset.sup'_le _ _ ?_
        intro i _
        dsimp [p, twoSupportDist]
        split_ifs <;> linarith
      · have h0 : p ⟨0, hn⟩ = 1 - ε := by simp [p, twoSupportDist]
        rw [← h0]
        exact le_maxProb hn p ⟨0, hn⟩
    have himp_eq : 1 - ∑ i : Fin n, p i ^ 2 = 2 * ε * (1 - ε) := by
      dsimp [p]
      rw [sum_sq_twoSupportDist hn2 ε]
      ring
    refine ⟨p, hp_nn, sum_twoSupportDist hn2 ε, ?_, ?_⟩
    · rw [himp_eq]
      exact mul_pos (by linarith) (by linarith)
    · rw [hp_max, himp_eq]
      have h4c_mul : ε * (4 * c) ≤ 2 * c - 1 := (le_div_iff₀ h4c_pos).mp hε_le_frac
      have hstrict : 2 * c * ε < 2 * c - 1 := by
        have hpos_ce : 0 < 2 * c * ε := mul_pos (by linarith) hε_pos
        linarith
      -- Need: 1 - (1 - ε) < c * (2 * ε * (1 - ε)), i.e., ε < ε * (2 * c * (1 - ε))
      have h1_lt : 1 < 2 * c * (1 - ε) := by linarith
      have hmul_lt := mul_lt_mul_of_pos_left h1_lt hε_pos
      linarith

/-! ## Section 4: Global Kernel Sandwich & Zero-Noise Limit Recovering `Comp10.unified_execution_iff` -/

/-- Expected Bayes decoding error across all observation fibers `o : O`. -/
def globalBayesError {H O : Type*} [Fintype H] [Fintype O] {n : ℕ} (hn : 0 < n)
    (K : WeightedRecordKernel H O) (Q : H → Fin n) : ℚ :=
  ∑ o : O, obsWeight K o *
    (if 0 < obsWeight K o then bayesError hn (posterior K Q o) else 0)

/-- Expected cross-moment impurity across all observation fibers `o : O`. -/
def globalCrossImpurity {H O : Type*} [Fintype H] [Fintype O] {n : ℕ}
    (K : WeightedRecordKernel H O) (Q : H → Fin n) : ℚ :=
  ∑ o : O, obsWeight K o *
    (if 0 < obsWeight K o then crossMomentImpurity (posterior K Q o) else 0)

/-- **Global Noisy Use-Synthesis Sandwich**:
    Integrating fiber-wise polarization bounds against `obsWeight K o` preserves the universal
    `(1/2)`-to-`1` sandwich across the entire stochastic record kernel `K`. -/
theorem global_noisy_use_synthesis_sandwich
    {H O : Type*} [Fintype H] [Fintype O] {n : ℕ} (hn : 0 < n)
    (K : WeightedRecordKernel H O) (Q : H → Fin n) :
    0 ≤ globalCrossImpurity K Q ∧
    (1 / 2 : ℚ) * globalCrossImpurity K Q ≤ globalBayesError hn K Q ∧
    globalBayesError hn K Q ≤ globalCrossImpurity K Q := by
  have hterm_nn : ∀ o : O,
      0 ≤ obsWeight K o * (if 0 < obsWeight K o then crossMomentImpurity (posterior K Q o) else 0) := by
    intro o
    refine mul_nonneg (obsWeight_nonneg K o) ?_
    split_ifs with ho
    · refine Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => ?_))
      split_ifs
      · exact mul_nonneg (posterior_nonneg K Q o i) (posterior_nonneg K Q o j)
      · exact le_rfl
    · exact le_rfl
  refine ⟨Finset.sum_nonneg (fun o _ => hterm_nn o), ?_, ?_⟩
  · dsimp [globalCrossImpurity, globalBayesError]
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum ?_
    intro o _
    split_ifs with ho
    · have hs := (universal_bayes_impurity_sandwich hn (posterior K Q o)
        (posterior_nonneg K Q o) (posterior_sum_one K Q o ho)).2.2.1
      have hm := mul_le_mul_of_nonneg_left hs (obsWeight_nonneg K o)
      linarith
    · simp
  · dsimp [globalCrossImpurity, globalBayesError]
    refine Finset.sum_le_sum ?_
    intro o _
    split_ifs with ho
    · have hs := (universal_bayes_impurity_sandwich hn (posterior K Q o)
        (posterior_nonneg K Q o) (posterior_sum_one K Q o ho)).2.2.2
      exact mul_le_mul_of_nonneg_left hs (obsWeight_nonneg K o)
    · simp

/-- **Support-Wise Zero-Noise Characterization**:
    Global Bayes error vanishes iff global cross-moment impurity vanishes iff `Q` is constant on
    every positive-weight support fiber `{h | 0 < W h o}`. -/
theorem global_zero_error_iff_support_fiber_constancy
    {H O : Type*} [Fintype H] [Fintype O] {n : ℕ} (hn : 0 < n)
    (K : WeightedRecordKernel H O) (Q : H → Fin n) :
    (globalBayesError hn K Q = 0 ↔ globalCrossImpurity K Q = 0) ∧
    (globalCrossImpurity K Q = 0 ↔
      ∀ (o : O) (h₁ h₂ : H), 0 < K.W h₁ o → 0 < K.W h₂ o → Q h₁ = Q h₂) := by
  have hsand := global_noisy_use_synthesis_sandwich hn K Q
  have h1 : globalBayesError hn K Q = 0 ↔ globalCrossImpurity K Q = 0 := by
    constructor <;> intro hz <;> linarith [hsand.1, hsand.2.1, hsand.2.2]
  refine ⟨h1, ?_⟩
  constructor
  · intro himp0 o h₁ h₂ hw₁ hw₂
    by_contra hne
    have ho_pos : 0 < obsWeight K o := by
      have hle : K.W h₁ o ≤ obsWeight K o :=
        Finset.single_le_sum (fun h _ => K.nonneg h o) (Finset.mem_univ h₁)
      linarith
    have ht1_pos : 0 < tagObsWeight K Q o (Q h₁) := by
      have hle : (if Q h₁ = Q h₁ then K.W h₁ o else 0) ≤ tagObsWeight K Q o (Q h₁) :=
        Finset.single_le_sum (f := fun h => if Q h = Q h₁ then K.W h o else 0)
          (fun h _ => by split_ifs <;> [exact K.nonneg h o; exact le_rfl])
          (Finset.mem_univ h₁)
      simp only [↓reduceIte] at hle
      exact lt_of_lt_of_le hw₁ hle
    have ht2_pos : 0 < tagObsWeight K Q o (Q h₂) := by
      have hle : (if Q h₂ = Q h₂ then K.W h₂ o else 0) ≤ tagObsWeight K Q o (Q h₂) :=
        Finset.single_le_sum (f := fun h => if Q h = Q h₂ then K.W h o else 0)
          (fun h _ => by split_ifs <;> [exact K.nonneg h o; exact le_rfl])
          (Finset.mem_univ h₂)
      simp only [↓reduceIte] at hle
      exact lt_of_lt_of_le hw₂ hle
    have hp1_pos : 0 < posterior K Q o (Q h₁) := div_pos ht1_pos ho_pos
    have hp2_pos : 0 < posterior K Q o (Q h₂) := div_pos ht2_pos ho_pos
    have hpair_pos : 0 < (if Q h₁ ≠ Q h₂ then posterior K Q o (Q h₁) * posterior K Q o (Q h₂) else 0) := by
      simp [hne, mul_pos hp1_pos hp2_pos]
    have hrow_le : (if Q h₁ ≠ Q h₂ then posterior K Q o (Q h₁) * posterior K Q o (Q h₂) else 0) ≤
        ∑ j : Fin n, (if Q h₁ ≠ j then posterior K Q o (Q h₁) * posterior K Q o j else 0) :=
      Finset.single_le_sum
        (f := fun j => if Q h₁ ≠ j then posterior K Q o (Q h₁) * posterior K Q o j else 0)
        (fun j _ => by split_ifs <;> [exact mul_nonneg (posterior_nonneg K Q o (Q h₁)) (posterior_nonneg K Q o j); exact le_rfl])
        (Finset.mem_univ (Q h₂))
    have hcross_le : (∑ j : Fin n, if Q h₁ ≠ j then posterior K Q o (Q h₁) * posterior K Q o j else 0) ≤
        crossMomentImpurity (posterior K Q o) :=
      Finset.single_le_sum
        (f := fun i => ∑ j : Fin n, if i ≠ j then posterior K Q o i * posterior K Q o j else 0)
        (fun i _ => Finset.sum_nonneg (fun j _ => by
          split_ifs <;> [exact mul_nonneg (posterior_nonneg K Q o i) (posterior_nonneg K Q o j); exact le_rfl]))
        (Finset.mem_univ (Q h₁))
    have hcross_pos : 0 < crossMomentImpurity (posterior K Q o) :=
      lt_of_lt_of_le hpair_pos (le_trans hrow_le hcross_le)
    have hterm_pos : 0 < obsWeight K o * (if 0 < obsWeight K o then crossMomentImpurity (posterior K Q o) else 0) := by
      simp [ho_pos, mul_pos ho_pos hcross_pos]
    have hglob_le : obsWeight K o * (if 0 < obsWeight K o then crossMomentImpurity (posterior K Q o) else 0) ≤
        globalCrossImpurity K Q :=
      Finset.single_le_sum
        (f := fun o' => obsWeight K o' * (if 0 < obsWeight K o' then crossMomentImpurity (posterior K Q o') else 0))
        (fun o' _ => by
          refine mul_nonneg (obsWeight_nonneg K o') ?_
          split_ifs
          · exact Finset.sum_nonneg (fun i _ => Finset.sum_nonneg (fun j _ => by
              split_ifs <;> [exact mul_nonneg (posterior_nonneg K Q o' i) (posterior_nonneg K Q o' j); exact le_rfl]))
          · exact le_rfl) (Finset.mem_univ o)
    linarith
  · intro hconst
    dsimp [globalCrossImpurity]
    refine Finset.sum_eq_zero ?_
    intro o _
    split_ifs with ho
    · suffices hcross0 : crossMomentImpurity (posterior K Q o) = 0 by
        rw [hcross0, mul_zero]
      dsimp [crossMomentImpurity]
      refine Finset.sum_eq_zero (fun i _ => Finset.sum_eq_zero (fun j _ => ?_))
      by_cases hij : i = j
      · simp [hij]
      · simp only [hij, not_false_eq_true, ↓reduceIte]
        by_contra hprod_ne
        have hpi_ne : posterior K Q o i ≠ 0 := left_ne_zero_of_mul hprod_ne
        have hpj_ne : posterior K Q o j ≠ 0 := right_ne_zero_of_mul hprod_ne
        have hti_pos : 0 < tagObsWeight K Q o i := by
          have hnn := tagObsWeight_nonneg K Q o i
          have hne : tagObsWeight K Q o i ≠ 0 := fun hz => hpi_ne (by dsimp [posterior]; rw [hz, zero_div])
          exact lt_of_le_of_ne hnn hne.symm
        have htj_pos : 0 < tagObsWeight K Q o j := by
          have hnn := tagObsWeight_nonneg K Q o j
          have hne : tagObsWeight K Q o j ≠ 0 := fun hz => hpj_ne (by dsimp [posterior]; rw [hz, zero_div])
          exact lt_of_le_of_ne hnn hne.symm
        have hex_i : ∃ h₁ : H, Q h₁ = i ∧ 0 < K.W h₁ o := by
          by_contra hall
          push Not at hall
          have hzero : tagObsWeight K Q o i = 0 := by
            refine Finset.sum_eq_zero (fun h _ => ?_)
            split_ifs with hq
            · exact le_antisymm (hall h hq) (K.nonneg h o)
            · rfl
          linarith
        have hex_j : ∃ h₂ : H, Q h₂ = j ∧ 0 < K.W h₂ o := by
          by_contra hall
          push Not at hall
          have hzero : tagObsWeight K Q o j = 0 := by
            refine Finset.sum_eq_zero (fun h _ => ?_)
            split_ifs with hq
            · exact le_antisymm (hall h hq) (K.nonneg h o)
            · rfl
          linarith
        rcases hex_i with ⟨h₁, hq₁, hw₁⟩
        rcases hex_j with ⟨h₂, hq₂, hw₂⟩
        exact hij (hq₁.symm.trans ((hconst o h₁ h₂ hw₁ hw₂).trans hq₂))
    · simp

/-- Deterministic record `R : H → O` embedded as a `0/1`-fiber weighted kernel under any positive prior `μ`. -/
def deterministicKernel {H O : Type*} [Fintype H] [Fintype O] [DecidableEq O]
    (μ : H → ℚ) (hμ_nn : ∀ h, 0 ≤ μ h) (hμ_sum : ∑ h : H, μ h = 1)
    (R : H → O) : WeightedRecordKernel H O where
  W h o := if R h = o then μ h else 0
  nonneg h _ := by split_ifs <;> [exact hμ_nn h; exact le_rfl]
  sum_one := by
    have hrow : ∀ h : H, (∑ o : O, if R h = o then μ h else 0) = μ h := by
      intro h
      simp [Finset.sum_ite_eq]
    simp_rw [hrow]
    exact hμ_sum

/-- **Zero-Noise Limit Recovering `Comp10.unified_execution_iff`**:
    When `K` is the deterministic record kernel of `R : H → O` under any strictly positive prior `μ`,
    `globalBayesError = 0 ↔ globalCrossImpurity = 0 ↔ fiber constancy ↔ exact decoder existence`. -/
theorem zero_noise_limit_recovers_comp10
    {H O : Type*} [Fintype H] [Fintype O] [DecidableEq O] {n : ℕ} (hn : 0 < n)
    (μ : H → ℚ) (hμ_pos : ∀ h : H, 0 < μ h) (hμ_sum : ∑ h : H, μ h = 1)
    (R : H → O) (Q : H → Fin n) :
    let K := deterministicKernel μ (fun h => le_of_lt (hμ_pos h)) hμ_sum R
    (globalBayesError hn K Q = 0 ↔ globalCrossImpurity K Q = 0) ∧
    (globalCrossImpurity K Q = 0 ↔ (∀ h₁ h₂ : H, R h₁ = R h₂ → Q h₁ = Q h₂)) ∧
    ((∀ h₁ h₂ : H, R h₁ = R h₂ → Q h₁ = Q h₂) ↔ (∃ decode : O → Fin n, ∀ h : H, decode (R h) = Q h)) := by
  intro K
  have hgen := global_zero_error_iff_support_fiber_constancy hn K Q
  refine ⟨hgen.1, ?_, (@Comp10.unified_execution_iff H O (Fin n) ⟨⟨0, hn⟩⟩ R Q).symm⟩
  rw [hgen.2]
  constructor
  · intro hsupp h₁ h₂ hR
    apply hsupp (R h₁) h₁ h₂
    · dsimp [K, deterministicKernel]; simp [hμ_pos h₁]
    · dsimp [K, deterministicKernel]; simp [hR.symm, hμ_pos h₂]
  · intro hfib o h₁ h₂ hw₁ hw₂
    dsimp [K, deterministicKernel] at hw₁ hw₂
    have hr₁ : R h₁ = o := by by_contra hne; simp [hne] at hw₁
    have hr₂ : R h₂ = o := by by_contra hne; simp [hne] at hw₂
    exact hfib h₁ h₂ (hr₁.trans hr₂.symm)

/-! ## Section 5: Bridge to `Comp11` Depolarizing `p < 1/3` Kraus Threshold -/

/-- Symmetric 4-tag depolarizing posterior around tag `0 : Fin 4`:
    true tag `0` retains weight `1 - 3p`, while each of the 3 error tags `1, 2, 3` carries `p`. -/
def depolarizing4Tag (p : ℚ) (i : Fin 4) : ℚ :=
  if i.val = 0 then 1 - 3 * p else p

/-- **Cross-Rung Bridge (`Comp10` × `Comp11` × `Comp13`)**:
    For the 4-tag depolarizing posterior `depolarizing4Tag p` (`0 ≤ p < 1`):
    1. Normalized sum `∑_i w_i = 1` holds identically, and nonnegativity `∀ i, 0 ≤ w_i` holds
       iff the `Comp11` Kraus witness `(1 - p)(1 - 3p) ≥ 0` (`p ≤ 1/3`).
    2. Strict survival of the true tag `0 < w_0` holds iff `(1 - p)(1 - 3p) > 0` iff `p < 1/3`
       (`Comp11.duality_one_third_noise_threshold`).
    3. Cross-moment impurity equals `6 * p * (1 - 2 * p)` (via `Comp11` / `Comp13` polarization),
       and in the MAP-identifiable regime `0 ≤ p ≤ 1/4`, Bayes error equals `3 * p` with
       `3 * p * (1 - 2 * p) ≤ 3 * p ≤ 6 * p * (1 - 2 * p)` (attaining upper equality `3/4` at `p = 1/4`
       and vanishing to `0` at the deterministic `Comp10` limit `p = 0`). -/
theorem depolarizing_four_tag_kraus_impurity_bridge (p : ℚ) (hp0 : 0 ≤ p) (hp1 : p < 1) :
    (∑ i : Fin 4, depolarizing4Tag p i = 1) ∧
    ((∀ i : Fin 4, 0 ≤ depolarizing4Tag p i) ↔ p ≤ 1 / 3) ∧
    ((0 < depolarizing4Tag p 0) ↔ (0 < (1 - p) * (1 - 3 * p) ∧ p < 1 / 3)) ∧
    (crossMomentImpurity (depolarizing4Tag p) = 6 * p * (1 - 2 * p)) ∧
    (p ≤ 1 / 4 →
      bayesError (by decide) (depolarizing4Tag p) = 3 * p ∧
      3 * p * (1 - 2 * p) ≤ 3 * p ∧
      3 * p ≤ 6 * p * (1 - 2 * p)) := by
  have hsum : ∑ i : Fin 4, depolarizing4Tag p i = 1 := by
    simp [Fin.sum_univ_four, depolarizing4Tag]
    ring
  have hkraus_nn := Comp11.duality_kraus_witness_nonneg p hp0 hp1
  have hkraus_pos := Comp11.duality_one_third_noise_threshold p hp1
  refine ⟨hsum, ?_, ?_, ?_, ?_⟩
  · rw [← hkraus_nn]
    constructor
    · intro hall
      have h0 := hall 0
      dsimp [depolarizing4Tag] at h0
      exact mul_nonneg (by linarith) h0
    · intro hkw i
      have h13 : 0 ≤ 1 - 3 * p := nonneg_of_mul_nonneg_right hkw (by linarith)
      fin_cases i <;> dsimp [depolarizing4Tag] <;> linarith
  · constructor
    · intro hw0
      dsimp [depolarizing4Tag] at hw0
      have hp13 : p < 1 / 3 := by linarith
      exact ⟨hkraus_pos.mpr hp13, hp13⟩
    · rintro ⟨_, hp13⟩
      dsimp [depolarizing4Tag]
      linarith
  · have hpol4 := Comp11.four_tag_impurity_polarization_identity (1 - 3 * p) p p p (by ring)
    have hpol_univ := Comp13.universal_n_tag_polarization 4 (depolarizing4Tag p) hsum
    change 1 - ∑ i : Fin 4, (depolarizing4Tag p i) ^ 2 = crossMomentImpurity (depolarizing4Tag p) at hpol_univ
    rw [← hpol_univ]
    simp [Fin.sum_univ_four, depolarizing4Tag]
    linarith [hpol4]
  · intro hp4
    have hmax : maxProb (by decide) (depolarizing4Tag p) = 1 - 3 * p := by
      apply le_antisymm
      · refine Finset.sup'_le _ _ ?_
        intro i _
        fin_cases i <;> dsimp [depolarizing4Tag] <;> linarith
      · have hle0 := le_maxProb (by decide) (depolarizing4Tag p) 0
        simpa [depolarizing4Tag] using hle0
    have hbayes : bayesError (by decide) (depolarizing4Tag p) = 3 * p := by
      dsimp [bayesError]
      rw [hmax]
      ring
    refine ⟨hbayes, ?_, ?_⟩
    · nlinarith
    · nlinarith

end Lane3.NoisySynthesis

#print axioms Lane3.NoisySynthesis.collision_error_eq_cross_moment_impurity
#print axioms Lane3.NoisySynthesis.fiber_collision_error_eq_cross_moment_impurity
#print axioms Lane3.NoisySynthesis.exists_optimal_map_tag
#print axioms Lane3.NoisySynthesis.universal_bayes_impurity_sandwich
#print axioms Lane3.NoisySynthesis.universal_bayes_impurity_sandwich_sharp
#print axioms Lane3.NoisySynthesis.global_noisy_use_synthesis_sandwich
#print axioms Lane3.NoisySynthesis.global_zero_error_iff_support_fiber_constancy
#print axioms Lane3.NoisySynthesis.zero_noise_limit_recovers_comp10
#print axioms Lane3.NoisySynthesis.depolarizing_four_tag_kraus_impurity_bridge
