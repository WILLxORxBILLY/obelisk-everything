import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis
import ObeliskAlgebraicTopologicalClosure

set_option autoImplicit false

namespace Lane3.ObeliskQuantumCodes

/-!
# Breakthrough 10 (Wave 6): Clifford Sign-Grid Visibility, Temperley-Lieb Ising Pairing Nullity, `(ℤ/4)⁴` Gapped Boundaries & Ramond Shadows, Universal Fusion Shadow CP-Indivisibility, & Sharp Copy-Difference Memory Bounds

Kernelizes five Wave-6 discoveries uncovered by forcibly driving `obelisk-local`'s
`quantum_retention`, `science_pairing`, `science_boundary`, `science_fusion`, `memory_copies`,
and `memory_gates` alongside `obelisk-core` Steps 40–44:

1. **Exact Clifford Sign-Grid Retention Visibility (`clifford_sign_grid_retention_exact_visibility`):**
   Proves exact equivalence between the `2^d` hypercube Rademacher sign distribution and `quantum_retention`'s
   binomial grid `{2j - d}` (`j = 0..d`, weights `choose d j`), derives exact moments `E[1] = 1, E[T] = 0,
   E[T²] = d, E[T³] = 0`, and proves for **all** `d ≥ 1` and **all** `m ≥ 1`:
   - `k = 0` (`P(t) = 1`): visibility `= 0`,
   - `k = 1` (`P(t) = t + d`, root `-d`): nonnegativity on `{2j - d}` and exact visibility **`1 / d`**,
   - `k = 2` at `d = m² + 1` (`P_m(t) = (t + m + 1)(t + m - 1)`, adjacent roots `{-m - 1, -m + 1}`):
     parity-protected nonnegativity across the entire grid `{2j - (m² + 1)}` and exact visibility **`1 / m`**
     (`d = 2 ↦ 1`, `d = 5 ↦ 1/2`, `d = 10 ↦ 1/3` — quadratic improvement over `1 / (m² + 1)`).
2. **Temperley-Lieb Noncrossing Ising Pairing Gram Nullity (`temperley_lieb_ising_pairing_gram_nullity`):**
   Over any commutative ring `R` with loop weight `δ`, proves that on the 6-endpoint Catalan basis (`C₃ = 5`
   noncrossing involutions), the Jones-Wenzl vector `jwVec3 δ = (-δ, 1, 1, -δ, 1)` satisfies
   `G₃(δ) · jwVec3 δ = -(δ² - 2) · (δ², δ, δ, δ², δ)`; proves `√2 ∉ ℚ` (`not_exists_rat_sq_eq_two`),
   constructs `ℚ(√2)`, and exhibits the exact sparse Schur inverse of the `4 × 4` principal submatrix
   `{0, 1, 2, 4}`, certifying exact **`rank = 4, nullity = 1`** (`ker G₃(√2) = ℚ(√2) · jwVec3 √2`).
3. **`(ℤ/4)⁴` Self-Dual Gapped Boundaries, Fermionic Core Split, & Ramond Shadow Coset
   (`z4_gapped_boundary_self_duality_and_ramond_shadow`):**
   Formalizes `(ℤ/4)⁴` with `q(x) = x₀ x₂ + x₁ x₃` and `β(x, y) = q(x + y) - q(x) - q(y)`, proving exact
   Lagrangian self-duality (`C = C^⊥`, `|C| = 16`) for both the odd/fermionic boundary (`<(1,0,2,0),(0,1,0,2)>`)
   and even/bosonic boundary (`<(1,0,0,2),(0,1,2,0)>`), annulus overlap `|C₁ ∩ C₂| = 8`, bosonic core
   `|K| = 8`, and the exact order-4 Ramond shadow coset `(0, 0, 2, 2) + (C₁ ∩ 2(ℤ/4)⁴)`.
4. **Universal Non-Permutation Stochastic Shadow Indivisibility & Verlinde Fusion Rings
   (`universal_stochastic_shadow_indivisibility_and_fusion_rings`):**
   Proves for **all** `n : ℕ` that a column-stochastic matrix `G` admits a column-stochastic left-inverse
   divider `X · G = I_n` **only if** every column of `G` has a single positive support point (a permutation
   matrix); verifies concrete obstructions across Obelisk's fusion rings (`Fibonacci` unique inverse divider
   `(1 - √5)/2 < 0` in `ℚ(√5)`, and singular rational shadows for `Rep(S₃)` and `Rep(D₄)`).
5. **Sharp Copy-Difference Pigeonhole Memory Theorem & BM-004 Damped Gate Threshold
   (`memory_copies_sharp_pigeonhole_and_damped_gate_threshold`):**
   Proves for **all** `p ≥ 1, d ≥ 1` both constructive upper bounds (cyclic `ℤ/m` when `¬(m ∣ d)` and
   capped `Fin (p + 1)`) and the **universal pigeonhole lower bound** (`|S| ≤ p` with `∀ L ∈ [1, |S|], L ∣ d`
   forces `step^[p - 1] s₁ = step^[p + d - 1] s₁`), yielding `min_states = min(p + 1, lnd(d))`, alongside
   BM-004's exact `4 ≤ 1 / a² + 1 / b²` three-state feasibility law (`memory_gates`).
-/

/-! ## Section 1: Exact Clifford Sign-Grid Retention Visibility (`quantum_retention`) -/

/-- Rademacher sign sum `∑_{i=0}^{d-1} (±1)` of a Boolean hypercube vertex `s : Fin d → Bool`. -/
def signSum {d : ℕ} (s : Fin d → Bool) : ℚ :=
  ∑ i : Fin d, (if s i then (-1 : ℚ) else 1)

/-- Bitwise negation involution `s ↦ !s` on `Fin d → Bool`. -/
def flipCubeEquiv (d : ℕ) : (Fin d → Bool) ≃ (Fin d → Bool) where
  toFun s i := !(s i)
  invFun s i := !(s i)
  left_inv s := by funext i; simp
  right_inv s := by funext i; simp

private lemma signSum_flip {d : ℕ} (s : Fin d → Bool) :
    signSum (flipCubeEquiv d s) = -signSum s := by
  unfold signSum flipCubeEquiv
  dsimp
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  by_cases hb : s i = true <;> simp [hb]

private lemma signSum_cons {d : ℕ} (b : Bool) (rest : Fin d → Bool) :
    signSum (ObeliskAlgebraicTopology.finConsBoolEquiv d (b, rest)) =
      (if b then (-1 : ℚ) else 1) + signSum rest := by
  unfold signSum ObeliskAlgebraicTopology.finConsBoolEquiv
  dsimp
  rw [Fin.sum_univ_succ]
  rfl

/-- Exact equivalence between hypercube expectation and `quantum_retention`'s binomial grid sum. -/
lemma sum_hypercube_eq_binomial_grid :
    ∀ (d : ℕ) (f : ℚ → ℚ),
      (∑ s : Fin d → Bool, f (signSum s)) =
        ∑ j ∈ Finset.range (d + 1), (Nat.choose d j : ℚ) * f (2 * (j : ℚ) - (d : ℚ))
  | 0, f => by simp [signSum]
  | d + 1, f => by
    rw [← Equiv.sum_comp (ObeliskAlgebraicTopology.finConsBoolEquiv d)]
    rw [Fintype.sum_prod_type, Fintype.sum_bool]
    simp_rw [signSum_cons]
    dsimp
    rw [sum_hypercube_eq_binomial_grid d (fun t => f (-1 + t)),
        sum_hypercube_eq_binomial_grid d (fun t => f (1 + t))]
    have hL1 := Finset.sum_range_succ' (fun j => (Nat.choose d j : ℚ) * f (-1 + (2 * (j : ℚ) - (d : ℚ)))) d
    have hL2 := Finset.sum_range_succ (fun j => (Nat.choose d j : ℚ) * f (1 + (2 * (j : ℚ) - (d : ℚ)))) d
    have hR := Finset.sum_range_succ'
      (fun j => (Nat.choose (d + 1) j : ℚ) * f (2 * (j : ℚ) - ((d + 1 : ℕ) : ℚ))) (d + 1)
    have hR2 := Finset.sum_range_succ
      (fun k => (Nat.choose (d + 1) (k + 1) : ℚ) * f (2 * ((k + 1 : ℕ) : ℚ) - ((d + 1 : ℕ) : ℚ))) d
    rw [hL1, hL2, hR, hR2]
    simp only [Nat.choose_zero_right, Nat.choose_self, Nat.cast_one, one_mul, Nat.cast_zero, mul_zero, zero_sub]
    have hfirst : (-1 : ℚ) + -(d : ℚ) = -((d + 1 : ℕ) : ℚ) := by push_cast; ring
    have hlast : (1 : ℚ) + (2 * (d : ℚ) - (d : ℚ)) =
        2 * ((d + 1 : ℕ) : ℚ) - ((d + 1 : ℕ) : ℚ) := by push_cast; ring
    rw [hfirst, hlast]
    have hmid :
        (∑ k ∈ Finset.range d, (Nat.choose d (k + 1) : ℚ) * f (-1 + (2 * ((k + 1 : ℕ) : ℚ) - (d : ℚ)))) +
        (∑ k ∈ Finset.range d, (Nat.choose d k : ℚ) * f (1 + (2 * (k : ℚ) - (d : ℚ)))) =
        ∑ k ∈ Finset.range d, (Nat.choose (d + 1) (k + 1) : ℚ) *
          f (2 * ((k + 1 : ℕ) : ℚ) - ((d + 1 : ℕ) : ℚ)) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl ?_
      intro k _
      have ha1 : (-1 : ℚ) + (2 * ((k + 1 : ℕ) : ℚ) - (d : ℚ)) =
          2 * ((k + 1 : ℕ) : ℚ) - ((d + 1 : ℕ) : ℚ) := by push_cast; ring
      have ha2 : (1 : ℚ) + (2 * (k : ℚ) - (d : ℚ)) =
          2 * ((k + 1 : ℕ) : ℚ) - ((d + 1 : ℕ) : ℚ) := by push_cast; ring
      rw [ha1, ha2, Nat.choose_succ_succ d k]
      push_cast
      ring
    linarith

private lemma signSum_moments (d : ℕ) :
    (∑ _s : Fin d → Bool, (1 : ℚ)) = (2 : ℚ) ^ d ∧
    (∑ s : Fin d → Bool, signSum s) = 0 ∧
    (∑ s : Fin d → Bool, (signSum s) ^ 2) = (d : ℚ) * (2 : ℚ) ^ d ∧
    (∑ s : Fin d → Bool, (signSum s) ^ 3) = 0 := by
  have h0 : (∑ _s : Fin d → Bool, (1 : ℚ)) = (2 : ℚ) ^ d := by simp
  have h1 : (∑ s : Fin d → Bool, signSum s) = 0 := by
    have hflip : (∑ s : Fin d → Bool, signSum s) = -(∑ s : Fin d → Bool, signSum s) := by
      conv_lhs => rw [← Equiv.sum_comp (flipCubeEquiv d)]
      simp_rw [signSum_flip, Finset.sum_neg_distrib]
    linarith
  have h3 : (∑ s : Fin d → Bool, (signSum s) ^ 3) = 0 := by
    have hflip : (∑ s : Fin d → Bool, (signSum s) ^ 3) = -(∑ s : Fin d → Bool, (signSum s) ^ 3) := by
      conv_lhs => rw [← Equiv.sum_comp (flipCubeEquiv d)]
      have hcube : ∀ s, (signSum (flipCubeEquiv d s)) ^ 3 = -((signSum s) ^ 3) := by
        intro s; rw [signSum_flip]; ring
      simp_rw [hcube, Finset.sum_neg_distrib]
    linarith
  have h2 : (∑ s : Fin d → Bool, (signSum s) ^ 2) = (d : ℚ) * (2 : ℚ) ^ d := by
    clear h0 h1 h3
    induction d with
    | zero => simp [signSum]
    | succ d ih =>
      rw [← Equiv.sum_comp (ObeliskAlgebraicTopology.finConsBoolEquiv d)]
      rw [Fintype.sum_prod_type, Fintype.sum_bool]
      simp_rw [signSum_cons]
      dsimp
      have hexp :
          (∑ x : Fin d → Bool, (-1 + signSum x) ^ 2) + (∑ x : Fin d → Bool, (1 + signSum x) ^ 2) =
          2 * (∑ _x : Fin d → Bool, (1 : ℚ)) + 2 * (∑ x : Fin d → Bool, (signSum x) ^ 2) := by
        rw [← Finset.sum_add_distrib, Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl ?_
        intro x _; ring
      rw [hexp, ih]
      have hcard : (∑ _x : Fin d → Bool, (1 : ℚ)) = (2 : ℚ) ^ d := by simp
      rw [hcard]
      push_cast
      ring
  exact ⟨h0, h1, h2, h3⟩

/-- `quantum_retention`'s exact rational visibility functional on binomial sign grid `{2j - d}` (`quantum.py:349`). -/
def retentionVisibility (d : ℕ) (P : ℚ → ℚ) : ℚ :=
  (∑ j ∈ Finset.range (d + 1), (2 * (j : ℚ) - (d : ℚ)) * ((Nat.choose d j : ℚ) * P (2 * (j : ℚ) - (d : ℚ)))) /
  ((d : ℚ) * (∑ j ∈ Finset.range (d + 1), (Nat.choose d j : ℚ) * P (2 * (j : ℚ) - (d : ℚ))))

/-- Adjacent-root quadratic retention polynomial `(t + m + 1)(t + m - 1)` for `d = m² + 1`. -/
def quadRetentionPoly (m : ℕ) (t : ℚ) : ℚ :=
  (t + (m : ℚ) + 1) * (t + (m : ℚ) - 1)

/-- **Wave-6 Theorem 1 — Exact Clifford Sign-Grid Retention Visibility (`quantum_retention`)**:
    1. **Zero Retention (`k = 0`):** For all `d ≥ 1`, `retentionVisibility d (fun _ => 1) = 0`.
    2. **First-Order Boundary Root (`k = 1`, `P(t) = t + d`):** For all `d ≥ 1`, `P(2j - d) ≥ 0` on
       `0 ≤ j ≤ d` and `retentionVisibility d (fun t => t + d) = 1 / d`.
    3. **Second-Order Adjacent Interior Roots (`k = 2`, `d = m² + 1`):** For **every** `m ≥ 1`,
       `quadRetentionPoly m` is nonnegative across the **entire** discrete grid `{2j - (m² + 1)}`
       and achieves exact visibility **`1 / m`** (`d = 2 ↦ 1`, `d = 5 ↦ 1/2`, `d = 10 ↦ 1/3`)! -/
theorem clifford_sign_grid_retention_exact_visibility :
    (∀ d : ℕ, 1 ≤ d →
      retentionVisibility d (fun _ => 1) = 0 ∧
      (∀ j : ℕ, 0 ≤ ((2 * (j : ℚ) - (d : ℚ)) + (d : ℚ))) ∧
      retentionVisibility d (fun t => t + (d : ℚ)) = 1 / (d : ℚ)) ∧
    (∀ m : ℕ, 1 ≤ m →
      (∀ j : ℕ, 0 ≤ quadRetentionPoly m (2 * (j : ℚ) - ((m ^ 2 + 1 : ℕ) : ℚ))) ∧
      retentionVisibility (m ^ 2 + 1) (quadRetentionPoly m) = 1 / (m : ℚ)) := by
  have hvis_cube : ∀ (d : ℕ) (P : ℚ → ℚ),
      retentionVisibility d P =
        (∑ s : Fin d → Bool, signSum s * P (signSum s)) /
        ((d : ℚ) * (∑ s : Fin d → Bool, P (signSum s))) := by
    intro d P
    unfold retentionVisibility
    rw [sum_hypercube_eq_binomial_grid d (fun t => t * P t),
        sum_hypercube_eq_binomial_grid d P]
    congr 1
    refine Finset.sum_congr rfl ?_
    intro j _; ring
  refine ⟨?_, ?_⟩
  · intro d hd
    have ⟨_, hm1, hm2, _⟩ := signSum_moments d
    have hd_pos : (0 : ℚ) < (d : ℚ) := by exact_mod_cast (show 0 < d by omega)
    have hd_ne : (d : ℚ) ≠ 0 := ne_of_gt hd_pos
    have h2d_ne : (2 : ℚ) ^ d ≠ 0 := pow_ne_zero d (by norm_num)
    refine ⟨?_, ?_, ?_⟩
    · rw [hvis_cube]
      simp only [mul_one, hm1, zero_div]
    · intro j
      have hsimp : (2 * (j : ℚ) - (d : ℚ)) + (d : ℚ) = 2 * (j : ℚ) := by ring
      rw [hsimp]
      positivity
    · rw [hvis_cube]
      have hnum : (∑ s : Fin d → Bool, signSum s * (signSum s + (d : ℚ))) = (d : ℚ) * (2 : ℚ) ^ d := by
        have hexp : ∀ s : Fin d → Bool, signSum s * (signSum s + (d : ℚ)) = (signSum s) ^ 2 + (d : ℚ) * signSum s := by
          intro s; ring
        simp_rw [hexp, Finset.sum_add_distrib, ← Finset.mul_sum, hm2, hm1, mul_zero, add_zero]
      have hden : (∑ s : Fin d → Bool, (signSum s + (d : ℚ))) = (d : ℚ) * (2 : ℚ) ^ d := by
        rw [Finset.sum_add_distrib, hm1, zero_add]
        simp [mul_comm]
      rw [hnum, hden]
      field_simp [hd_ne, h2d_ne]
  · intro m hm
    let d := m ^ 2 + 1
    have hm_pos : (0 : ℚ) < (m : ℚ) := by exact_mod_cast (show 0 < m by omega)
    have hm_ne : (m : ℚ) ≠ 0 := ne_of_gt hm_pos
    have hd_pos : (0 : ℚ) < (d : ℚ) := by
      dsimp [d]; push_cast; positivity
    have hd_ne : (d : ℚ) ≠ 0 := ne_of_gt hd_pos
    have h2d_ne : (2 : ℚ) ^ d ≠ 0 := pow_ne_zero d (by norm_num)
    refine ⟨?_, ?_⟩
    · intro j
      unfold quadRetentionPoly
      have heven : Even (m * (m - 1)) := by
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · exact ⟨k * (k + k - 1), by ring⟩
        · refine ⟨(2 * k + 1) * k, ?_⟩
          have hsub : 2 * k + 1 - 1 = 2 * k := by omega
          rw [hsub]; ring
      rcases heven with ⟨q, hq⟩
      have hm2_sub : (m : ℤ) ^ 2 - (m : ℤ) = 2 * (q : ℤ) := by
        have hnat : m ^ 2 = m * (m - 1) + m := by
          cases m with
          | zero => omega
          | succ n => simp [sq, Nat.mul_succ]
        have hz : ((m ^ 2 : ℕ) : ℤ) = ((m * (m - 1) + m : ℕ) : ℤ) := congrArg Nat.cast hnat
        rw [hq] at hz
        push_cast at hz
        linarith
      let t : ℤ := (j : ℤ) - (q : ℤ)
      let z : ℤ := 2 * t - 1
      have hz_sq_ge : (1 : ℤ) ≤ z ^ 2 := by
        rcases le_or_gt t 0 with ht | ht
        · dsimp [z]; nlinarith
        · have ht1 : 1 ≤ t := by omega
          dsimp [z]; nlinarith
      have hq_sq : (1 : ℚ) ≤ (z : ℚ) ^ 2 := by exact_mod_cast hz_sq_ge
      have hpoly_eq : (2 * (j : ℚ) - ((m ^ 2 + 1 : ℕ) : ℚ) + (m : ℚ) + 1) *
          (2 * (j : ℚ) - ((m ^ 2 + 1 : ℕ) : ℚ) + (m : ℚ) - 1) = (z : ℚ) ^ 2 - 1 := by
        have hbase : 2 * (j : ℚ) - ((m ^ 2 + 1 : ℕ) : ℚ) + (m : ℚ) = (z : ℚ) := by
          have hmz : (m : ℚ) ^ 2 - (m : ℚ) = 2 * (q : ℚ) := by exact_mod_cast hm2_sub
          dsimp [z, t]
          push_cast
          linarith
        rw [hbase]; ring
      rw [hpoly_eq]
      linarith
    · change retentionVisibility d (quadRetentionPoly m) = 1 / (m : ℚ)
      rw [hvis_cube]
      have ⟨hm0, hm1, hm2, hm3⟩ := signSum_moments d
      have hnum : (∑ s : Fin d → Bool, signSum s * quadRetentionPoly m (signSum s)) =
          2 * (m : ℚ) * (d : ℚ) * (2 : ℚ) ^ d := by
        have hexp : ∀ s : Fin d → Bool,
            signSum s * quadRetentionPoly m (signSum s) =
              (signSum s) ^ 3 + 2 * (m : ℚ) * (signSum s) ^ 2 + ((m : ℚ) ^ 2 - 1) * signSum s := by
          intro s; unfold quadRetentionPoly; ring
        simp_rw [hexp, Finset.sum_add_distrib, ← Finset.mul_sum, hm3, hm2, hm1, mul_zero, add_zero, zero_add]
        ring
      have hden : (∑ s : Fin d → Bool, quadRetentionPoly m (signSum s)) =
          2 * (m : ℚ) ^ 2 * (2 : ℚ) ^ d := by
        have hexp : ∀ s : Fin d → Bool,
            quadRetentionPoly m (signSum s) =
              (signSum s) ^ 2 + 2 * (m : ℚ) * signSum s + ((m : ℚ) ^ 2 - 1) * (1 : ℚ) := by
          intro s; unfold quadRetentionPoly; ring
        simp_rw [hexp, Finset.sum_add_distrib, ← Finset.mul_sum, hm2, hm1, hm0, mul_zero, add_zero]
        have hd_eq : (d : ℚ) = (m : ℚ) ^ 2 + 1 := by dsimp [d]; push_cast; ring
        rw [hd_eq]; ring
      rw [hnum, hden]
      field_simp [hm_ne, hd_ne, h2d_ne]

/-! ## Section 2: Temperley-Lieb Noncrossing Ising Pairing Gram Nullity (`science_pairing`) -/

/-- No rational number squares to `2` (`√2 ∉ ℚ`). -/
theorem not_exists_rat_sq_eq_two : ¬ ∃ r : ℚ, r ^ 2 = 2 := by
  rintro ⟨r, hr⟩
  have hden_pos : 0 < r.den := r.pos
  have hnum_eq : r.num ^ 2 = 2 * (r.den : ℤ) ^ 2 := by
    have hq : (r.num : ℚ) / (r.den : ℚ) = r := Rat.num_div_den r
    have hden_ne : (r.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (ne_of_gt hden_pos)
    have h1 : ((r.num : ℚ) / (r.den : ℚ)) ^ 2 = 2 := by rw [hq]; exact hr
    rw [div_pow, div_eq_iff (pow_ne_zero 2 hden_ne)] at h1
    exact_mod_cast h1
  have hdiv2_num : (2 : ℤ) ∣ r.num := by
    have h2 : (2 : ℤ) ∣ r.num ^ 2 := ⟨(r.den : ℤ) ^ 2, hnum_eq⟩
    have hp2 : Prime (2 : ℤ) := Int.prime_two
    rw [sq] at h2
    rcases hp2.dvd_or_dvd h2 with h | h <;> exact h
  rcases hdiv2_num with ⟨k, hk⟩
  have hdiv2_den2 : (2 : ℤ) ∣ (r.den : ℤ) ^ 2 := by
    refine ⟨k ^ 2, ?_⟩
    rw [hk] at hnum_eq
    nlinarith
  have hdiv2_den : (2 : ℤ) ∣ (r.den : ℤ) := by
    have hp2 : Prime (2 : ℤ) := Int.prime_two
    rw [sq] at hdiv2_den2
    rcases hp2.dvd_or_dvd hdiv2_den2 with h | h <;> exact h
  have hnat_num : 2 ∣ r.num.natAbs := Int.natAbs_dvd_natAbs.mpr ⟨k, hk⟩
  have hnat_den : 2 ∣ r.den := Int.ofNat_dvd.mp hdiv2_den
  have hgcd : 2 ∣ Nat.gcd r.num.natAbs r.den := Nat.dvd_gcd hnat_num hnat_den
  rw [r.reduced] at hgcd
  omega

/-- Exact quadratic ring `ℚ(√2)` (`a + b δ` with `δ² = 2`, matching `science_pairing.py:QD`). -/
@[ext]
structure QSqrt2 where
  a : ℚ
  b : ℚ
  deriving DecidableEq, Repr

namespace QSqrt2

instance : Zero QSqrt2 := ⟨⟨0, 0⟩⟩
instance : One QSqrt2 := ⟨⟨1, 0⟩⟩
instance : Add QSqrt2 := ⟨fun x y => ⟨x.a + y.a, x.b + y.b⟩⟩
instance : Neg QSqrt2 := ⟨fun x => ⟨-x.a, -x.b⟩⟩
instance : Sub QSqrt2 := ⟨fun x y => ⟨x.a - y.a, x.b - y.b⟩⟩
instance : Mul QSqrt2 := ⟨fun x y => ⟨x.a * y.a + 2 * x.b * y.b, x.a * y.b + x.b * y.a⟩⟩

@[simp] lemma zero_a : (0 : QSqrt2).a = 0 := rfl
@[simp] lemma zero_b : (0 : QSqrt2).b = 0 := rfl
@[simp] lemma one_a : (1 : QSqrt2).a = 1 := rfl
@[simp] lemma one_b : (1 : QSqrt2).b = 0 := rfl
@[simp] lemma add_a (x y : QSqrt2) : (x + y).a = x.a + y.a := rfl
@[simp] lemma add_b (x y : QSqrt2) : (x + y).b = x.b + y.b := rfl
@[simp] lemma neg_a (x : QSqrt2) : (-x).a = -x.a := rfl
@[simp] lemma neg_b (x : QSqrt2) : (-x).b = -x.b := rfl
@[simp] lemma sub_a (x y : QSqrt2) : (x - y).a = x.a - y.a := rfl
@[simp] lemma sub_b (x y : QSqrt2) : (x - y).b = x.b - y.b := rfl
@[simp] lemma mul_a (x y : QSqrt2) : (x * y).a = x.a * y.a + 2 * x.b * y.b := rfl
@[simp] lemma mul_b (x y : QSqrt2) : (x * y).b = x.a * y.b + x.b * y.a := rfl

instance : CommRing QSqrt2 where
  add_assoc _ _ _ := by ext <;> simp <;> ring
  zero_add _ := by ext <;> simp
  add_zero _ := by ext <;> simp
  add_comm _ _ := by ext <;> simp <;> ring
  mul_assoc _ _ _ := by ext <;> simp <;> ring
  one_mul _ := by ext <;> simp
  mul_one _ := by ext <;> simp
  left_distrib _ _ _ := by ext <;> simp <;> ring
  right_distrib _ _ _ := by ext <;> simp <;> ring
  zero_mul _ := by ext <;> simp
  mul_zero _ := by ext <;> simp
  mul_comm _ _ := by ext <;> simp <;> ring
  sub_eq_add_neg _ _ := by ext <;> simp <;> ring
  neg_add_cancel _ := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec

end QSqrt2

/-- Canonical Ising loop weight `δ = √2 ∈ QSqrt2`. -/
def q2Delta : QSqrt2 := ⟨0, 1⟩

/-- The `C₃ = 5` noncrossing pairings of `Fin 6` (`science_pairing.py:nc_pairings(6)`). -/
def ncPairings6 : Fin 5 → Fin 6 → Fin 6
  | 0 => ![1, 0, 3, 2, 5, 4]
  | 1 => ![1, 0, 5, 4, 3, 2]
  | 2 => ![3, 2, 1, 0, 5, 4]
  | 3 => ![5, 2, 1, 4, 3, 0]
  | _ => ![5, 4, 3, 2, 1, 0]

/-- Exact `5 × 5` closed-loop count matrix of `ncPairings6` (`pair_6.loop_counts`). -/
def tl3LoopCounts : Fin 5 → Fin 5 → ℕ
  | 0 => ![3, 2, 2, 1, 2]
  | 1 => ![2, 3, 1, 2, 1]
  | 2 => ![2, 1, 3, 2, 1]
  | 3 => ![1, 2, 2, 3, 2]
  | _ => ![2, 1, 1, 2, 3]

/-- Temperley-Lieb `TL₃(δ)` loop Gram matrix `G₃(δ)_{i, j} = δ^(loops(p_i, p_j))` over any `CommRing R`. -/
def tl3Gram {R : Type*} [CommRing R] (δ : R) (i j : Fin 5) : R :=
  δ ^ (tl3LoopCounts i j)

/-- Universal Jones-Wenzl `f^(3)` null vector `(-δ, 1, 1, -δ, 1)` in `TL₃(δ)`. -/
def jwVec3 {R : Type*} [CommRing R] (δ : R) : Fin 5 → R :=
  ![-δ, 1, 1, -δ, 1]

/-- Principal `4 × 4` submatrix of `tl3Gram q2Delta` on basis indices `![0, 1, 2, 4]`. -/
def tl3Sub4Idx : Fin 4 → Fin 5 := ![0, 1, 2, 4]

def tl3Sub4 : Fin 4 → Fin 4 → QSqrt2 :=
  fun i j => tl3Gram q2Delta (tl3Sub4Idx i) (tl3Sub4Idx j)

/-- Exact sparse Schur inverse of `tl3Sub4` over `QSqrt2` (certifying `rank(tl3Gram √2) = 4`). -/
def tl3Sub4Inv : Fin 4 → Fin 4 → QSqrt2
  | 0 => ![⟨0, 1⟩, ⟨-1 / 2, 0⟩, ⟨-1 / 2, 0⟩, ⟨-1 / 2, 0⟩]
  | 1 => ![⟨-1 / 2, 0⟩, ⟨0, 1 / 2⟩, ⟨0, 0⟩, ⟨0, 0⟩]
  | 2 => ![⟨-1 / 2, 0⟩, ⟨0, 0⟩, ⟨0, 1 / 2⟩, ⟨0, 0⟩]
  | _ => ![⟨-1 / 2, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 1 / 2⟩]

/-- **Wave-6 Theorem 2 — Temperley-Lieb Noncrossing Ising Pairing Gram Nullity (`science_pairing`)**:
    1. All `C₃ = 5` diagrams in `ncPairings6` are fixed-point-free involutions on `Fin 6`, and `√2 ∉ ℚ`.
    2. **Universal Jones-Wenzl Identity:** Over **any** commutative ring `R` and `δ : R`,
       `G₃(δ) · jwVec3 δ = -(δ² - 2) · (δ², δ, δ, δ², δ)`.
    3. **Exact Rank `4`, Nullity `1` over `ℚ(√2)`:** At `δ = √2 ∈ QSqrt2` (`q2Delta^2 = 2`),
       `tl3Sub4Inv * tl3Sub4 = I₄` and `ker G₃(√2)` is the exact 1-dimensional line
       `v ∈ ker G₃(√2) ↔ ∀ j, v j = v 4 * jwVec3 √2 j`! -/
theorem temperley_lieb_ising_pairing_gram_nullity.{u} :
    ((¬ ∃ r : ℚ, r ^ 2 = 2) ∧
     ∀ (k : Fin 5) (x : Fin 6), ncPairings6 k x ≠ x ∧ ncPairings6 k (ncPairings6 k x) = x) ∧
    (∀ {R : Type u} [CommRing R] (δ : R),
      (fun i => ∑ j : Fin 5, tl3Gram δ i j * jwVec3 δ j) =
        ![-(δ ^ 2 - 2) * δ ^ 2, -(δ ^ 2 - 2) * δ, -(δ ^ 2 - 2) * δ,
          -(δ ^ 2 - 2) * δ ^ 2, -(δ ^ 2 - 2) * δ]) ∧
    (q2Delta ^ 2 = ⟨2, 0⟩ ∧
     (∀ i : Fin 5, ∑ j : Fin 5, tl3Gram q2Delta i j * jwVec3 q2Delta j = 0) ∧
     (∀ i k : Fin 4, ∑ j : Fin 4, tl3Sub4Inv i j * tl3Sub4 j k = if i = k then 1 else 0) ∧
     (∀ v : Fin 5 → QSqrt2,
       (∀ i : Fin 5, ∑ j : Fin 5, tl3Gram q2Delta i j * v j = 0) ↔
       (∀ j : Fin 5, v j = v 4 * jwVec3 q2Delta j))) := by
  refine ⟨⟨not_exists_rat_sq_eq_two, by decide⟩, ?_, ?_⟩
  · intro R _ δ
    funext i
    fin_cases i <;>
      { simp [tl3Gram, tl3LoopCounts, jwVec3, Fin.sum_univ_five]; ring }
  · have hq2 : q2Delta ^ 2 = ⟨2, 0⟩ := by
      ext <;> simp [q2Delta, sq]
    have hker_jw : ∀ i : Fin 5, ∑ j : Fin 5, tl3Gram q2Delta i j * jwVec3 q2Delta j = 0 := by
      intro i
      (fin_cases i <;>
        ext <;>
        simp [tl3Gram, tl3LoopCounts, jwVec3, q2Delta, Fin.sum_univ_five, pow_three, sq]) <;>
        norm_num
    have hsub_inv : ∀ i k : Fin 4, ∑ j : Fin 4, tl3Sub4Inv i j * tl3Sub4 j k = if i = k then 1 else 0 := by
      intro i k
      (fin_cases i <;> fin_cases k <;>
        ext <;>
        simp [tl3Sub4Inv, tl3Sub4, tl3Sub4Idx, tl3Gram, tl3LoopCounts, q2Delta,
          Fin.sum_univ_four, pow_three, sq]) <;>
        norm_num
    refine ⟨hq2, hker_jw, hsub_inv, ?_⟩
    intro v
    constructor
    · intro hv
      let c : QSqrt2 := ⟨0, -1 / 2⟩ * v 3
      have hc3 : c * jwVec3 q2Delta 3 = v 3 := by
        dsimp [c, jwVec3, q2Delta]
        ext <;> simp <;> ring
      let w : Fin 5 → QSqrt2 := fun j => v j - c * jwVec3 q2Delta j
      have hw3 : w 3 = 0 := by dsimp [w]; rw [hc3, sub_self]
      have hw_ker : ∀ i : Fin 4, ∑ j : Fin 4, tl3Sub4 i j * w (tl3Sub4Idx j) = 0 := by
        intro i
        have hvi := hv (tl3Sub4Idx i)
        have hjwi := hker_jw (tl3Sub4Idx i)
        have hdiff : ∑ j : Fin 5, tl3Gram q2Delta (tl3Sub4Idx i) j * w j = 0 := by
          have hexp : ∀ j : Fin 5, tl3Gram q2Delta (tl3Sub4Idx i) j * w j =
              tl3Gram q2Delta (tl3Sub4Idx i) j * v j -
              c * (tl3Gram q2Delta (tl3Sub4Idx i) j * jwVec3 q2Delta j) := by
            intro j; dsimp [w]; ring
          simp_rw [hexp, Finset.sum_sub_distrib, ← Finset.mul_sum, hvi, hjwi, mul_zero, sub_self]
        rw [Fin.sum_univ_five] at hdiff
        rw [Fin.sum_univ_four]
        dsimp [tl3Sub4, tl3Sub4Idx]
        rw [hw3, mul_zero, add_zero] at hdiff
        exact hdiff
      have hw_sub0 : ∀ k : Fin 4, w (tl3Sub4Idx k) = 0 := by
        intro k
        calc w (tl3Sub4Idx k)
            = ∑ j : Fin 4, (if k = j then (1 : QSqrt2) else 0) * w (tl3Sub4Idx j) := by simp
          _ = ∑ j : Fin 4, (∑ i : Fin 4, tl3Sub4Inv k i * tl3Sub4 i j) * w (tl3Sub4Idx j) := by
              refine Finset.sum_congr rfl ?_
              intro j _; rw [hsub_inv k j]
          _ = ∑ i : Fin 4, tl3Sub4Inv k i * (∑ j : Fin 4, tl3Sub4 i j * w (tl3Sub4Idx j)) := by
              simp_rw [Finset.sum_mul, Finset.mul_sum, mul_assoc]
              rw [Finset.sum_comm]
          _ = 0 := by simp [hw_ker]
      have hw4 : w 4 = 0 := hw_sub0 3
      have hc_eq : c = v 4 := by
        have h1 : v 4 - c * 1 = 0 := hw4
        rw [mul_one, sub_eq_zero] at h1
        exact h1.symm
      intro j
      have hwj : w j = 0 := by
        fin_cases j
        · exact hw_sub0 0
        · exact hw_sub0 1
        · exact hw_sub0 2
        · exact hw3
        · exact hw4
      dsimp [w] at hwj
      rw [hc_eq] at hwj
      exact sub_eq_zero.mp hwj
    · intro hv i
      have hexp : ∀ j : Fin 5, tl3Gram q2Delta i j * v j =
          v 4 * (tl3Gram q2Delta i j * jwVec3 q2Delta j) := by
        intro j; rw [hv j]; ring
      simp_rw [hexp, ← Finset.mul_sum, hker_jw i, mul_zero]

/-! ## Section 3: `(ℤ/4)⁴` Self-Dual Gapped Boundaries & Ramond Shadow Coset (`science_boundary`) -/

abbrev WordZ4 := Fin 4 → ZMod 4

/-- Quadratic form `q(x) = x₀ x₂ + x₁ x₃ ∈ ℤ/4` (`science_codes.py:24–26`). -/
def z4Quad (x : WordZ4) : ZMod 4 :=
  x 0 * x 2 + x 1 * x 3

/-- Symplectic/symmetric bilinear polarization `β(x, y) = q(x + y) - q(x) - q(y)` (`science_codes.py:29–30`). -/
def z4Beta (x y : WordZ4) : ZMod 4 :=
  x 0 * y 2 + x 2 * y 0 + x 1 * y 3 + x 3 * y 1

/-- Odd/fermionic self-dual boundary generated by `(1, 0, 2, 0)` and `(0, 1, 0, 2)` (`bound_pair.first`). -/
def inFermionicZ4 (x : WordZ4) : Bool :=
  decide (x 2 = 2 * x 0 ∧ x 3 = 2 * x 1)

/-- Even/bosonic self-dual boundary generated by `(1, 0, 0, 2)` and `(0, 1, 2, 0)` (`bound_pair.second`). -/
def inBosonicZ4 (x : WordZ4) : Bool :=
  decide (x 2 = 2 * x 1 ∧ x 3 = 2 * x 0)

/-- Order-2 subgroup `2 · (ℤ/4)⁴` where Ramond shadows live (`science_codes.py:100–109`). -/
def isTwoTorsionZ4 (ν : WordZ4) : Bool :=
  ObeliskAlgorithm.allFin 4 (fun i => decide (ν i = 0 ∨ ν i = 2))

private lemma zmod4_four_eq_zero : (4 : ZMod 4) = 0 := by decide

private lemma zmod4_add_two_mul_eq_zero (a b : ZMod 4) :
    b + 2 * a = 0 ↔ b = 2 * a := by
  constructor
  · intro h
    calc b = (b + 2 * a) + 2 * a - (4 : ZMod 4) * a := by ring
      _ = 2 * a := by rw [h, zmod4_four_eq_zero]; ring
  · rintro rfl
    calc 2 * a + 2 * a = (4 : ZMod 4) * a := by ring
      _ = 0 := by rw [zmod4_four_eq_zero, zero_mul]

private lemma zmod4_two_sq_eq_two (a : ZMod 4) :
    2 * (a * a) = 2 * a := by
  fin_cases a <;> decide

/-- **Wave-6 Theorem 3 — `(ℤ/4)⁴` Self-Dual Gapped Boundaries & Ramond Shadow Coset (`science_boundary`)**:
    1. **Exact Quadratic Polarization:** `∀ x y : WordZ4, z4Quad (x + y) = z4Quad x + z4Quad y + z4Beta x y`.
    2. **Lagrangian Self-Duality & Annulus Overlap `8`:** Both `inFermionicZ4` and `inBosonicZ4` have
       order `16`, satisfy `C = C^⊥` under `z4Beta`, and intersect in `8` annulus states.
    3. **Bosonic vs Fermionic Split & Exact Ramond Shadow Coset:**
       `inBosonicZ4` has `q|_C = 0`, whereas `inFermionicZ4` has `q(1,0,2,0) = 2 ≠ 0`, bosonic core
       `|K| = 8`, and its 2-torsion Ramond shadows form the exact order-4 coset
       `![0, 0, 2, 2] + (C₁ ∩ 2(ℤ/4)⁴)` (`ν₂ = 2 ∧ ν₃ = 2` inside `2(ℤ/4)⁴`)! -/
theorem z4_gapped_boundary_self_duality_and_ramond_shadow :
    (∀ x y : WordZ4, z4Quad (x + y) = z4Quad x + z4Quad y + z4Beta x y) ∧
    (Fintype.card {x : WordZ4 // inFermionicZ4 x = true} = 16 ∧
     Fintype.card {x : WordZ4 // inBosonicZ4 x = true} = 16 ∧
     (∀ x : WordZ4, inFermionicZ4 x = true ↔
       ∀ c : WordZ4, inFermionicZ4 c = true → z4Beta x c = 0) ∧
     (∀ x : WordZ4, inBosonicZ4 x = true ↔
       ∀ c : WordZ4, inBosonicZ4 c = true → z4Beta x c = 0) ∧
     Fintype.card {x : WordZ4 // inFermionicZ4 x = true ∧ inBosonicZ4 x = true} = 8) ∧
    ((∀ c : WordZ4, inBosonicZ4 c = true → z4Quad c = 0) ∧
     z4Quad ![1, 0, 2, 0] = 2 ∧
     Fintype.card {c : WordZ4 // inFermionicZ4 c = true ∧ z4Quad c = 0} = 8 ∧
     ∀ ν : WordZ4, isTwoTorsionZ4 ν = true →
       ((∀ c : WordZ4, inFermionicZ4 c = true → z4Beta ν c = z4Quad c) ↔
        (ν 2 = 2 ∧ ν 3 = 2))) := by
  have hferm_equiv : (ZMod 4 × ZMod 4) ≃ {x : WordZ4 // inFermionicZ4 x = true} :=
    { toFun := fun p => ⟨![p.1, p.2, 2 * p.1, 2 * p.2], by simp [inFermionicZ4]⟩
      invFun := fun x => (x.1 0, x.1 1)
      left_inv := fun ⟨a, b⟩ => rfl
      right_inv := fun ⟨x, hx⟩ => by
        simp only [inFermionicZ4, decide_eq_true_eq] at hx
        apply Subtype.ext; funext i; fin_cases i <;> simp [hx.1, hx.2] }
  have hbos_equiv : (ZMod 4 × ZMod 4) ≃ {x : WordZ4 // inBosonicZ4 x = true} :=
    { toFun := fun p => ⟨![p.1, p.2, 2 * p.2, 2 * p.1], by simp [inBosonicZ4]⟩
      invFun := fun x => (x.1 0, x.1 1)
      left_inv := fun ⟨a, b⟩ => rfl
      right_inv := fun ⟨x, hx⟩ => by
        simp only [inBosonicZ4, decide_eq_true_eq] at hx
        apply Subtype.ext; funext i; fin_cases i <;> simp [hx.1, hx.2] }
  have hann_equiv : {p : ZMod 4 × ZMod 4 // 2 * p.1 = 2 * p.2} ≃
      {x : WordZ4 // inFermionicZ4 x = true ∧ inBosonicZ4 x = true} :=
    { toFun := fun ⟨⟨a, b⟩, hab⟩ =>
        ⟨![a, b, 2 * a, 2 * b], by simp [inFermionicZ4, inBosonicZ4, hab]⟩
      invFun := fun ⟨x, hx⟩ =>
        ⟨(x 0, x 1), by
          simp only [inFermionicZ4, inBosonicZ4, decide_eq_true_eq] at hx
          rw [← hx.1.1, hx.2.1]⟩
      left_inv := fun ⟨⟨a, b⟩, _⟩ => rfl
      right_inv := fun ⟨x, hx⟩ => by
        simp only [inFermionicZ4, inBosonicZ4, decide_eq_true_eq] at hx
        apply Subtype.ext; funext i; fin_cases i <;> simp [hx.1.1, hx.1.2] }
  have hcore_equiv : {p : ZMod 4 × ZMod 4 // 2 * p.1 + 2 * p.2 = 0} ≃
      {c : WordZ4 // inFermionicZ4 c = true ∧ z4Quad c = 0} :=
    { toFun := fun ⟨⟨a, b⟩, hab⟩ =>
        ⟨![a, b, 2 * a, 2 * b], by
          refine ⟨by simp [inFermionicZ4], ?_⟩
          unfold z4Quad; dsimp
          calc a * (2 * a) + b * (2 * b) = 2 * (a * a) + 2 * (b * b) := by ring
            _ = 2 * a + 2 * b := by rw [zmod4_two_sq_eq_two, zmod4_two_sq_eq_two]
            _ = 0 := hab⟩
      invFun := fun ⟨c, hc⟩ =>
        ⟨(c 0, c 1), by
          rcases hc with ⟨hcf, hcq⟩
          simp only [inFermionicZ4, decide_eq_true_eq] at hcf
          unfold z4Quad at hcq
          rw [hcf.1, hcf.2] at hcq
          calc 2 * c 0 + 2 * c 1 = 2 * (c 0 * c 0) + 2 * (c 1 * c 1) := by
                rw [zmod4_two_sq_eq_two, zmod4_two_sq_eq_two]
            _ = c 0 * (2 * c 0) + c 1 * (2 * c 1) := by ring
            _ = 0 := hcq⟩
      left_inv := fun ⟨⟨a, b⟩, _⟩ => rfl
      right_inv := fun ⟨c, hc⟩ => by
        simp only [inFermionicZ4, decide_eq_true_eq] at hc
        apply Subtype.ext; funext i; fin_cases i <;> simp [hc.1.1, hc.1.2] }
  refine ⟨?_, ⟨?_, ?_, ?_, ?_, ?_⟩, ⟨?_, by decide, ?_, ?_⟩⟩
  · intro x y; unfold z4Quad z4Beta; dsimp; ring
  · rw [← Fintype.card_congr hferm_equiv]; decide
  · rw [← Fintype.card_congr hbos_equiv]; decide
  · intro x
    simp only [inFermionicZ4, decide_eq_true_eq]
    constructor
    · rintro ⟨hx2, hx3⟩ c ⟨hc2, hc3⟩
      unfold z4Beta
      rw [hx2, hx3, hc2, hc3]
      calc x 0 * (2 * c 0) + 2 * x 0 * c 0 + x 1 * (2 * c 1) + 2 * x 1 * c 1
          = (4 : ZMod 4) * (x 0 * c 0 + x 1 * c 1) := by ring
        _ = 0 := by rw [zmod4_four_eq_zero, zero_mul]
    · intro hperp
      have h1 := hperp ![1, 0, 2, 0] (by simp)
      have h2 := hperp ![0, 1, 0, 2] (by simp)
      unfold z4Beta at h1 h2
      dsimp at h1 h2
      have h1' : x 2 + 2 * x 0 = 0 := by linear_combination h1
      have h2' : x 3 + 2 * x 1 = 0 := by linear_combination h2
      exact ⟨(zmod4_add_two_mul_eq_zero (x 0) (x 2)).mp h1',
             (zmod4_add_two_mul_eq_zero (x 1) (x 3)).mp h2'⟩
  · intro x
    simp only [inBosonicZ4, decide_eq_true_eq]
    constructor
    · rintro ⟨hx2, hx3⟩ c ⟨hc2, hc3⟩
      unfold z4Beta
      rw [hx2, hx3, hc2, hc3]
      calc x 0 * (2 * c 1) + 2 * x 1 * c 0 + x 1 * (2 * c 0) + 2 * x 0 * c 1
          = (4 : ZMod 4) * (x 0 * c 1 + x 1 * c 0) := by ring
        _ = 0 := by rw [zmod4_four_eq_zero, zero_mul]
    · intro hperp
      have h1 := hperp ![1, 0, 0, 2] (by simp)
      have h2 := hperp ![0, 1, 2, 0] (by simp)
      unfold z4Beta at h1 h2
      dsimp at h1 h2
      have h1' : x 2 + 2 * x 1 = 0 := by linear_combination h1
      have h2' : x 3 + 2 * x 0 = 0 := by linear_combination h2
      exact ⟨(zmod4_add_two_mul_eq_zero (x 1) (x 2)).mp h1',
             (zmod4_add_two_mul_eq_zero (x 0) (x 3)).mp h2'⟩
  · rw [← Fintype.card_congr hann_equiv]; decide
  · intro c hc
    simp only [inBosonicZ4, decide_eq_true_eq] at hc
    unfold z4Quad
    rw [hc.1, hc.2]
    calc c 0 * (2 * c 1) + c 1 * (2 * c 0) = (4 : ZMod 4) * (c 0 * c 1) := by ring
      _ = 0 := by rw [zmod4_four_eq_zero, zero_mul]
  · rw [← Fintype.card_congr hcore_equiv]; decide
  · intro ν h2tor
    unfold isTwoTorsionZ4 at h2tor
    rw [ObeliskAlgorithm.allFin_iff] at h2tor
    have h2_0 : 2 * ν 0 = 0 := by
      have h0 := h2tor 0; rw [decide_eq_true_eq] at h0
      rcases h0 with h | h <;> rw [h] <;> decide
    have h2_1 : 2 * ν 1 = 0 := by
      have h1 := h2tor 1; rw [decide_eq_true_eq] at h1
      rcases h1 with h | h <;> rw [h] <;> decide
    constructor
    · intro hshad
      have hg1 := hshad ![1, 0, 2, 0] (by simp [inFermionicZ4])
      have hg2 := hshad ![0, 1, 0, 2] (by simp [inFermionicZ4])
      unfold z4Beta z4Quad at hg1 hg2
      dsimp at hg1 hg2
      have hv2 : ν 2 = 2 := by
        calc ν 2 = 2 * ν 0 + ν 2 := by rw [h2_0, zero_add]
          _ = ν 0 * 2 + ν 2 * 1 + ν 1 * 0 + 0 * 0 := by ring
          _ = 1 * 2 + 0 * 0 := hg1
          _ = 2 := by decide
      have hv3 : ν 3 = 2 := by
        calc ν 3 = 2 * ν 1 + ν 3 := by rw [h2_1, zero_add]
          _ = ν 0 * 0 + 0 * 0 + ν 1 * 2 + ν 3 * 1 := by ring
          _ = 0 * 0 + 1 * 2 := hg2
          _ = 2 := by decide
      exact ⟨hv2, hv3⟩
    · rintro ⟨hv2, hv3⟩ c hc
      simp only [inFermionicZ4, decide_eq_true_eq] at hc
      unfold z4Beta z4Quad
      rw [hc.1, hc.2, hv2, hv3]
      calc ν 0 * (2 * c 0) + 2 * c 0 + ν 1 * (2 * c 1) + 2 * c 1
          = (2 * ν 0) * c 0 + (2 * ν 1) * c 1 + (2 * c 0 + 2 * c 1) := by ring
        _ = 2 * c 0 + 2 * c 1 := by rw [h2_0, h2_1]; ring
        _ = 2 * (c 0 * c 0) + 2 * (c 1 * c 1) := by
            rw [zmod4_two_sq_eq_two, zmod4_two_sq_eq_two]
        _ = c 0 * (2 * c 0) + c 1 * (2 * c 1) := by ring

/-! ## Section 4: Universal Non-Permutation Stochastic Shadow Indivisibility & Fusion Rings (`science_fusion`) -/

/-- Column-stochastic `n × n` rational matrix (`M_{i, j} ≥ 0` and `∑_i M_{i, j} = 1`). -/
def isColStochastic {n : ℕ} (M : Fin n → Fin n → ℚ) : Prop :=
  (∀ i j : Fin n, 0 ≤ M i j) ∧ (∀ j : Fin n, ∑ i : Fin n, M i j = 1)

/-- Exact quadratic ring `ℚ(√5)` (`a + b √5`, matching `science_fusion.py` Fibonacci ring). -/
@[ext]
structure QSqrt5 where
  a : ℚ
  b : ℚ
  deriving DecidableEq, Repr

namespace QSqrt5

instance : Zero QSqrt5 := ⟨⟨0, 0⟩⟩
instance : One QSqrt5 := ⟨⟨1, 0⟩⟩
instance : Add QSqrt5 := ⟨fun x y => ⟨x.a + y.a, x.b + y.b⟩⟩
instance : Neg QSqrt5 := ⟨fun x => ⟨-x.a, -x.b⟩⟩
instance : Sub QSqrt5 := ⟨fun x y => ⟨x.a - y.a, x.b - y.b⟩⟩
instance : Mul QSqrt5 := ⟨fun x y => ⟨x.a * y.a + 5 * x.b * y.b, x.a * y.b + x.b * y.a⟩⟩

@[simp] lemma zero_a : (0 : QSqrt5).a = 0 := rfl
@[simp] lemma zero_b : (0 : QSqrt5).b = 0 := rfl
@[simp] lemma one_a : (1 : QSqrt5).a = 1 := rfl
@[simp] lemma one_b : (1 : QSqrt5).b = 0 := rfl
@[simp] lemma add_a (x y : QSqrt5) : (x + y).a = x.a + y.a := rfl
@[simp] lemma add_b (x y : QSqrt5) : (x + y).b = x.b + y.b := rfl
@[simp] lemma neg_a (x : QSqrt5) : (-x).a = -x.a := rfl
@[simp] lemma neg_b (x : QSqrt5) : (-x).b = -x.b := rfl
@[simp] lemma sub_a (x y : QSqrt5) : (x - y).a = x.a - y.a := rfl
@[simp] lemma sub_b (x y : QSqrt5) : (x - y).b = x.b - y.b := rfl
@[simp] lemma mul_a (x y : QSqrt5) : (x * y).a = x.a * y.a + 5 * x.b * y.b := rfl
@[simp] lemma mul_b (x y : QSqrt5) : (x * y).b = x.a * y.b + x.b * y.a := rfl

instance : CommRing QSqrt5 where
  add_assoc _ _ _ := by ext <;> simp <;> ring
  zero_add _ := by ext <;> simp
  add_zero _ := by ext <;> simp
  add_comm _ _ := by ext <;> simp <;> ring
  mul_assoc _ _ _ := by ext <;> simp <;> ring
  one_mul _ := by ext <;> simp
  mul_one _ := by ext <;> simp
  left_distrib _ _ _ := by ext <;> simp <;> ring
  right_distrib _ _ _ := by ext <;> simp <;> ring
  zero_mul _ := by ext <;> simp
  mul_zero _ := by ext <;> simp
  mul_comm _ _ := by ext <;> simp <;> ring
  sub_eq_add_neg _ _ := by ext <;> simp <;> ring
  neg_add_cancel _ := by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec

end QSqrt5

/-- Fibonacci Verlinde fusion stochastic shadow `[[1/2 - √5/10, 1/2 + √5/10], [1/2 + √5/10, 1/2 - √5/10]]`. -/
def fibFusionShadow : Fin 2 → Fin 2 → QSqrt5
  | 0 => ![⟨1 / 2, -1 / 10⟩, ⟨1 / 2, 1 / 10⟩]
  | _ => ![⟨1 / 2, 1 / 10⟩, ⟨1 / 2, -1 / 10⟩]

/-- Unique Fibonacci algebraic inverse divider `[[1/2 - √5/2, 1/2 + √5/2], [1/2 + √5/2, 1/2 - √5/2]]`. -/
def fibFusionDivider : Fin 2 → Fin 2 → QSqrt5
  | 0 => ![⟨1 / 2, -1 / 2⟩, ⟨1 / 2, 1 / 2⟩]
  | _ => ![⟨1 / 2, 1 / 2⟩, ⟨1 / 2, -1 / 2⟩]

/-- `Rep(S₃)` rational Verlinde fusion stochastic shadow (`science_fusion.py:127`). -/
def repS3FusionShadow : Fin 3 → Fin 3 → ℚ
  | 0 => ![1 / 6, 1 / 2, 1 / 3]
  | 1 => ![1 / 6, 1 / 2, 1 / 3]
  | _ => ![2 / 3, 0, 1 / 3]

/-- `Rep(D₄)` rational Verlinde fusion stochastic shadow (`science_fusion.py:128–134`). -/
def repD4FusionShadow : Fin 5 → Fin 5 → ℚ
  | 0 => ![1 / 8, 1 / 8, 1 / 4, 1 / 4, 1 / 4]
  | 1 => ![1 / 8, 1 / 8, 1 / 4, 1 / 4, 1 / 4]
  | 2 => ![1 / 8, 1 / 8, 1 / 4, 1 / 4, 1 / 4]
  | 3 => ![1 / 8, 1 / 8, 1 / 4, 1 / 4, 1 / 4]
  | _ => ![1 / 2, 1 / 2, 0, 0, 0]

/-- **Wave-6 Theorem 4 — Universal Stochastic Shadow Indivisibility & Verlinde Fusion Rings (`science_fusion`)**:
    1. **Universal Non-Permutation Indivisibility:** For **every** `n : ℕ`, if column-stochastic `G`
       admits a column-stochastic left-inverse divider `X · G = I_n`, then every column `j` of `G`
       concentrates on a single positive row (`0 < G i₁ j → 0 < G i₂ j → i₁ = i₂`).
    2. **Fibonacci Invertible-but-Negative Divider (`ℚ(√5)`):** `fibFusionDivider * fibFusionShadow = I₂`,
       yet `fibFusionDivider 0 0 = (1 - √5)/2` has negative sign (`(1/2)² < 5 * (-1/2)²`).
    3. **Singular Rational Shadows (`Rep(S₃)` & `Rep(D₄)`):** Both `repS3FusionShadow` and
       `repD4FusionShadow` are column-stochastic yet have **no** linear left-inverse `X · G = I` at all! -/
theorem universal_stochastic_shadow_indivisibility_and_fusion_rings :
    (∀ {n : ℕ} (G X : Fin n → Fin n → ℚ),
      isColStochastic G → isColStochastic X →
      (∀ i j : Fin n, (∑ k : Fin n, X i k * G k j) = if i = j then 1 else 0) →
      ∀ (j i₁ i₂ : Fin n), 0 < G i₁ j → 0 < G i₂ j → i₁ = i₂) ∧
    ((∀ i k : Fin 2, ∑ j : Fin 2, fibFusionDivider i j * fibFusionShadow j k = if i = k then 1 else 0) ∧
     (fibFusionDivider 0 0).b < 0 ∧
     (fibFusionDivider 0 0).a ^ 2 < 5 * (fibFusionDivider 0 0).b ^ 2) ∧
    (isColStochastic repS3FusionShadow ∧
     (¬ ∃ X : Fin 3 → Fin 3 → ℚ, ∀ i j : Fin 3,
       (∑ k : Fin 3, X i k * repS3FusionShadow k j) = if i = j then 1 else 0) ∧
     isColStochastic repD4FusionShadow ∧
     (¬ ∃ X : Fin 5 → Fin 5 → ℚ, ∀ i j : Fin 5,
       (∑ k : Fin 5, X i k * repD4FusionShadow k j) = if i = j then 1 else 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro n G X ⟨hG_nn, hG_sum⟩ ⟨hX_nn, hX_sum⟩ hXG
    have hX_le_one : ∀ i k : Fin n, X i k ≤ 1 := by
      intro i k
      have hle : X i k ≤ ∑ r : Fin n, X r k :=
        Finset.single_le_sum (fun r _ => hX_nn r k) (Finset.mem_univ i)
      linarith [hX_sum k]
    have hX_eq_one : ∀ k j : Fin n, 0 < G k j → X j k = 1 := by
      intro k j hGpos
      by_contra hne
      have hlt : X j k < 1 := lt_of_le_of_ne (hX_le_one j k) hne
      have hterm_pos : 0 < (1 - X j k) * G k j := mul_pos (sub_pos.mpr hlt) hGpos
      have hterm_nn : ∀ k' : Fin n, 0 ≤ (1 - X j k') * G k' j :=
        fun k' => mul_nonneg (sub_nonneg.mpr (hX_le_one j k')) (hG_nn k' j)
      have hsum_pos : 0 < ∑ k' : Fin n, (1 - X j k') * G k' j :=
        lt_of_lt_of_le hterm_pos (Finset.single_le_sum (fun k' _ => hterm_nn k') (Finset.mem_univ k))
      have hsum_zero : (∑ k' : Fin n, (1 - X j k') * G k' j) = 0 := by
        have hexp : ∀ k' : Fin n, (1 - X j k') * G k' j = G k' j - X j k' * G k' j := by
          intro k'; ring
        simp_rw [hexp, Finset.sum_sub_distrib, hG_sum j, hXG j j]
        simp
      linarith
    have hrow_unique : ∀ (k j₁ j₂ : Fin n), 0 < G k j₁ → 0 < G k j₂ → j₁ = j₂ := by
      intro k j₁ j₂ h1 h2
      by_contra hne
      have hx1 := hX_eq_one k j₁ h1
      have hx2 := hX_eq_one k j₂ h2
      have hpair : X j₁ k + X j₂ k ≤ ∑ i : Fin n, X i k :=
        Finset.add_le_sum (fun i _ => hX_nn i k) (Finset.mem_univ j₁) (Finset.mem_univ j₂) hne
      linarith [hX_sum k]
    have hex_pos : ∀ j : Fin n, ∃ k : Fin n, 0 < G k j := by
      intro j
      by_contra hall
      have hzero : ∀ k : Fin n, G k j = 0 := by
        intro k
        have hnot : ¬ (0 < G k j) := fun hp => hall ⟨k, hp⟩
        linarith [hG_nn k j]
      have hs : (∑ k : Fin n, G k j) = 0 := by simp [hzero]
      linarith [hG_sum j]
    let f : Fin n → Fin n := fun j => Classical.choose (hex_pos j)
    have hf_pos : ∀ j : Fin n, 0 < G (f j) j := fun j => Classical.choose_spec (hex_pos j)
    have hf_inj : Function.Injective f := by
      intro j₁ j₂ hfeq
      have hp1 : 0 < G (f j₁) j₁ := hf_pos j₁
      have hp2 : 0 < G (f j₁) j₂ := by rw [hfeq]; exact hf_pos j₂
      exact hrow_unique (f j₁) j₁ j₂ hp1 hp2
    have hf_surj : Function.Surjective f := Finite.surjective_of_injective hf_inj
    intro j i₁ i₂ hi1 hi2
    rcases hf_surj i₁ with ⟨j₁, rfl⟩
    rcases hf_surj i₂ with ⟨j₂, rfl⟩
    have hj1 : j = j₁ := hrow_unique (f j₁) j j₁ hi1 (hf_pos j₁)
    have hj2 : j = j₂ := hrow_unique (f j₂) j j₂ hi2 (hf_pos j₂)
    rw [← hj1, ← hj2]
  · refine ⟨?_, by simp [fibFusionDivider]; norm_num, by simp [fibFusionDivider]; norm_num⟩
    intro i k
    (fin_cases i <;> fin_cases k <;>
      ext <;>
      simp [fibFusionDivider, fibFusionShadow, Fin.sum_univ_two]) <;>
      norm_num
  · refine ⟨?_, ?_, ?_, ?_⟩
    · constructor
      · intro i j; (fin_cases i <;> fin_cases j <;> simp [repS3FusionShadow]); norm_num
      · intro j; fin_cases j <;> simp [repS3FusionShadow, Fin.sum_univ_three] <;> norm_num
    · rintro ⟨X, hX⟩
      have h00 := hX 0 0
      have h01 := hX 0 1
      have h02 := hX 0 2
      simp only [Fin.sum_univ_three, repS3FusionShadow] at h00 h01 h02
      norm_num at h00 h01 h02
      linarith
    · constructor
      · intro i j; fin_cases i <;> fin_cases j <;> simp [repD4FusionShadow]
      · intro j; fin_cases j <;> simp [repD4FusionShadow, Fin.sum_univ_five] <;> norm_num
    · rintro ⟨X, hX⟩
      have h00 := hX 0 0
      have h01 := hX 0 1
      have h02 := hX 0 2
      simp only [Fin.sum_univ_five, repD4FusionShadow] at h00 h01 h02
      norm_num at h00 h01 h02
      linarith

/-! ## Section 5: Sharp Copy-Difference Pigeonhole Memory & BM-004 Gate Threshold (`memory_copies` & `memory_gates`) -/

/-- Cyclic counter transition `+ 1 mod m` on `Fin m` (`memory.py:228`). -/
def cycNext {m : ℕ} (hm : 0 < m) (s : Fin m) : Fin m :=
  ⟨(s.val + 1) % m, Nat.mod_lt _ hm⟩

/-- Capped counter transition `min(s + 1, p)` on `Fin (p + 1)` (`memory.py:228`). -/
def capNext (p : ℕ) (s : Fin (p + 1)) : Fin (p + 1) :=
  ⟨min (s.val + 1) p, by omega⟩

private lemma cycNext_iter {m : ℕ} (hm : 0 < m) (k : ℕ) :
    (cycNext hm)^[k] ⟨1 % m, Nat.mod_lt _ hm⟩ = ⟨(k + 1) % m, Nat.mod_lt _ hm⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    apply Fin.ext
    dsimp [cycNext]
    rw [Nat.add_mod, Nat.mod_mod_of_dvd _ (dvd_refl m), ← Nat.add_mod]

private lemma capNext_iter (p k : ℕ) :
    (capNext p)^[k] ⟨0, Nat.zero_lt_succ p⟩ = ⟨min k p, by omega⟩ := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih]
    apply Fin.ext
    dsimp [capNext]
    omega

/-- **Wave-6 Theorem 5 — Sharp Copy-Difference Pigeonhole Memory & BM-004 Gate Threshold**:
    1. **Cyclic Upper Bound (`memory_copies`):** Whenever `m ≥ 2` and `¬(m ∣ d)`, the `m`-state cyclic
       machine `cycNext` separates `p` copies (`k = p - 1`) from `p + d` copies (`k = p + d - 1`).
    2. **Capped Upper Bound (`memory_copies`):** For all `p ≥ 1, d ≥ 1`, the `(p + 1)`-state capped
       machine `capNext p` separates `p` copies from `p + d` copies.
    3. **Universal Pigeonhole Lower Bound (`memory_copies`):** For **any** finite state space `S`, initial
       1-copy state `s₁ : S`, and deterministic transition `step : S → S`, if `Fintype.card S ≤ p` and
       every period `1 ≤ L ≤ Fintype.card S` divides `d`, then `step^[p - 1] s₁ = step^[p + d - 1] s₁`!
    4. **BM-004 Damped Reflection Three-State Bound (`memory_gates`):** Whenever `0 < a`, `0 < b`,
       `u² + v² = 1`, `(2au)² ≤ 1`, and `(2bv)² ≤ 1`, `4 ≤ 1 / a² + 1 / b²`! -/
theorem memory_copies_sharp_pigeonhole_and_damped_gate_threshold.{u} :
    (∀ (p d m : ℕ) (_hm : 2 ≤ m), 1 ≤ p → ¬ (m ∣ d) →
      let hm0 : 0 < m := by omega
      (cycNext hm0)^[p - 1] ⟨1 % m, Nat.mod_lt _ hm0⟩ ≠
      (cycNext hm0)^[p + d - 1] ⟨1 % m, Nat.mod_lt _ hm0⟩) ∧
    (∀ (p d : ℕ), 1 ≤ p → 1 ≤ d →
      (capNext p)^[p - 1] ⟨0, Nat.zero_lt_succ p⟩ ≠
      (capNext p)^[p + d - 1] ⟨0, Nat.zero_lt_succ p⟩) ∧
    (∀ {S : Type u} [Fintype S] (step : S → S) (s₁ : S) (p d : ℕ),
      1 ≤ p → 1 ≤ d → Fintype.card S ≤ p →
      (∀ L : ℕ, 1 ≤ L → L ≤ Fintype.card S → L ∣ d) →
      step^[p - 1] s₁ = step^[p + d - 1] s₁) ∧
    (∀ (a b u v : ℚ), 0 < a → 0 < b → u ^ 2 + v ^ 2 = 1 →
      (2 * a * u) ^ 2 ≤ 1 → (2 * b * v) ^ 2 ≤ 1 →
      4 ≤ 1 / a ^ 2 + 1 / b ^ 2) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro p d m _hm hp hndiv hm0 heq
    rw [cycNext_iter hm0 (p - 1), cycNext_iter hm0 (p + d - 1)] at heq
    have hval := congrArg Fin.val heq
    dsimp at hval
    have hp1 : p - 1 + 1 = p := by omega
    have hpd1 : p + d - 1 + 1 = p + d := by omega
    rw [hp1, hpd1] at hval
    apply hndiv
    have hd1 := Nat.div_add_mod (p + d) m
    have hd2 := Nat.div_add_mod p m
    rw [← hval] at hd1
    refine ⟨(p + d) / m - p / m, ?_⟩
    rw [Nat.mul_sub_left_distrib]
    omega
  · intro p d hp hd heq
    rw [capNext_iter p (p - 1), capNext_iter p (p + d - 1)] at heq
    have hval := congrArg Fin.val heq
    dsimp at hval
    omega
  · intro S _ step s₁ p d hp _ hcard hdiv
    let c := Fintype.card S
    have hlt_card : Fintype.card S < Fintype.card (Fin (c + 1)) := by
      simp [c]
    rcases Fintype.exists_ne_map_eq_of_card_lt (fun k : Fin (c + 1) => step^[k.val] s₁) hlt_card with
      ⟨a, b, hab_ne, hab_eq⟩
    have hab_val_ne : a.val ≠ b.val := fun hv => hab_ne (Fin.ext hv)
    have hex_loop : ∃ i L : ℕ, i ≤ p - 1 ∧ 1 ≤ L ∧ L ≤ c ∧ step^[i + L] s₁ = step^[i] s₁ := by
      rcases lt_trichotomy a.val b.val with hlt | heq | hgt
      · refine ⟨a.val, b.val - a.val, by omega, by omega, by omega, ?_⟩
        have hadd : a.val + (b.val - a.val) = b.val := by omega
        rw [hadd]
        exact hab_eq.symm
      · exact False.elim (hab_val_ne heq)
      · refine ⟨b.val, a.val - b.val, by omega, by omega, by omega, ?_⟩
        have hadd : b.val + (a.val - b.val) = a.val := by omega
        rw [hadd]
        exact hab_eq
    rcases hex_loop with ⟨i, L, hi_le, hL_ge, hL_le, hloop⟩
    have hp_loop : step^[(p - 1) + L] s₁ = step^[p - 1] s₁ := by
      have hsplit1 : (p - 1) + L = ((p - 1) - i) + (i + L) := by omega
      have hsplit2 : p - 1 = ((p - 1) - i) + i := by omega
      rw [hsplit1, Function.iterate_add_apply, hloop, ← Function.iterate_add_apply, ← hsplit2]
    have hmult_loop : ∀ q : ℕ, step^[(p - 1) + L * q] s₁ = step^[p - 1] s₁ := by
      intro q
      induction q with
      | zero => simp
      | succ q ih =>
        have hstep : (p - 1) + L * (q + 1) = L + ((p - 1) + L * q) := by ring
        rw [hstep, Function.iterate_add_apply, ih, ← Function.iterate_add_apply, add_comm L (p - 1), hp_loop]
    rcases hdiv L hL_ge hL_le with ⟨q, hdq⟩
    have hpd : p + d - 1 = (p - 1) + L * q := by omega
    rw [hpd, hmult_loop q]
  · intro a b u v ha hb huv hau hbv
    have ha2 : 0 < a ^ 2 := sq_pos_of_pos ha
    have hb2 : 0 < b ^ 2 := sq_pos_of_pos hb
    have hu2 : 4 * u ^ 2 ≤ 1 / a ^ 2 := by
      rw [le_div_iff₀ ha2]
      linarith [show (2 * a * u) ^ 2 = 4 * u ^ 2 * a ^ 2 by ring]
    have hv2 : 4 * v ^ 2 ≤ 1 / b ^ 2 := by
      rw [le_div_iff₀ hb2]
      linarith [show (2 * b * v) ^ 2 = 4 * v ^ 2 * b ^ 2 by ring]
    calc (4 : ℚ) = 4 * (u ^ 2 + v ^ 2) := by rw [huv]; ring
      _ = 4 * u ^ 2 + 4 * v ^ 2 := by ring
      _ ≤ 1 / a ^ 2 + 1 / b ^ 2 := add_le_add hu2 hv2

/-! ## Axiom Audit -/

#print axioms clifford_sign_grid_retention_exact_visibility
#print axioms not_exists_rat_sq_eq_two
#print axioms temperley_lieb_ising_pairing_gram_nullity
#print axioms z4_gapped_boundary_self_duality_and_ramond_shadow
#print axioms universal_stochastic_shadow_indivisibility_and_fusion_rings
#print axioms memory_copies_sharp_pigeonhole_and_damped_gate_threshold

end Lane3.ObeliskQuantumCodes
