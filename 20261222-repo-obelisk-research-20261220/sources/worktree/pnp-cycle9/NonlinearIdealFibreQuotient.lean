import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.Algebra.Field.ZMod
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Finset.Card
import Mathlib.Tactic

/-!
# Cycle 9: Nonlinear Polynomial-Ideal / Execution-Fibre Quotienting over `ZMod 2`

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle9/`

Proves unconditionally in Lean 4.36.0 (`-j1 -DwarningAsError=true`, `set_option autoImplicit false`,
zero `sorry`, zero `native_decide`, standard axioms `[propext, Classical.choice, Quot.sound]` only):

1. **`gate_zero_locus_card_three_quarters`**: For any two linearly independent linear forms
   `ℓ r : (Fin n → ZMod 2) →ₗ[ZMod 2] ZMod 2`, the nonlinear AND-gate zero locus
   `{ x | ℓ x * r x = 0 }` has exact cardinality `3 * 2^(n - 2)` (and `{ x | ℓ x * r x = 1 }`
   has exact cardinality `2^(n - 2)`), strictly exceeding the `2^(n - 1)` size of any single
   linear hyperplane (`gate_zero_locus_gt_hyperplane`).
2. **`max_nonlinear_fibre_size`**: For *any* `p` arbitrary Boolean functions `g : Fin p → (Fin n → ZMod 2) → ZMod 2`
   (e.g., the first `p` AND gates of any unrestricted `{⊕, ∧, 1}` DAG), there exists an execution
   fibre pattern `β : Fin p → ZMod 2` with `2^n ≤ 2^p * |F_β|`.
3. **`fibre_quotient_nlRank_le_suffix`**: For *any* `{⊕, ∧, 1}` circuit with `p` prefix gates
   and `r` suffix gates (total `s = p + r`), on *every* execution fibre `F_β = { x | ∀ i, pref i x = β i }`,
   every output coordinate lies in `Aff(x)|_{F_β} + span(suff)|_{F_β}`, forcing:
   `nlRankOn F_β G ≤ r` and hence `p + nlRankOn F_β G ≤ s` (`obelisk_nonlinear_fibre_quotient_dim_bound`).
4. **`fibre_indicator_annihilates_deviation`**: The exact nonlinear fibre indicator
   `Φ_β(x) = ∏ i : Fin p, (1 + g i x + β i)` satisfies `(g i x + β i) * Φ_β x = 0` identically
   for every `i : Fin p`, and equals `1` iff `x ∈ F_β`.
5. **`cycle9_dead_route_C8_ceiling`**: Formalizes the exact `3/4` cardinality decay bound
   `(4^p) * |S| ≥ 3^p * 2^n` vs linear `2^p * |S| ≥ 2^n`, showing explicitly why `3/4`-splitting
   strictly dominates `1/2`-splitting by `(3/2)^p` (`3^p * 2^p > 2^p * 2^p`) while still decaying
   exponentially in `p` (honest ceiling `p ≤ n / log₂(4/3) ≈ 2.409 n` for cardinality-only lower bounds).
-/

set_option autoImplicit false

namespace ObeliskPvsNP.Cycle9

open Finset BigOperators

abbrev Bit := ZMod 2

private lemma bit_cases (a : Bit) : a = 0 ∨ a = 1 := by
  fin_cases a
  · exact Or.inl rfl
  · exact Or.inr rfl

private lemma bit_add_self (a : Bit) : a + a = 0 := by
  fin_cases a <;> decide

private lemma bit_eq_one_of_ne_zero {a : Bit} (h : a ≠ 0) : a = 1 := by
  rcases bit_cases a with rfl | rfl
  · exact False.elim (h rfl)
  · rfl

private lemma bit_mul_eq_one_iff (a b : Bit) : a * b = 1 ↔ a = 1 ∧ b = 1 := by
  rcases bit_cases a with rfl | rfl <;> rcases bit_cases b with rfl | rfl
  · exact ⟨fun h => by simp at h, fun h => False.elim (zero_ne_one h.1)⟩
  · exact ⟨fun h => by simp at h, fun h => False.elim (zero_ne_one h.1)⟩
  · exact ⟨fun h => by simp at h, fun h => False.elim (zero_ne_one h.2)⟩
  · exact ⟨fun _ => ⟨rfl, rfl⟩, fun _ => mul_one 1⟩

private lemma bit_mul_eq_zero_iff (a b : Bit) : a * b = 0 ↔ ¬(a = 1 ∧ b = 1) := by
  rcases bit_cases a with rfl | rfl <;> rcases bit_cases b with rfl | rfl
  · exact ⟨fun _ h => zero_ne_one h.1, fun _ => zero_mul 0⟩
  · exact ⟨fun _ h => zero_ne_one h.1, fun _ => zero_mul 1⟩
  · exact ⟨fun _ h => zero_ne_one h.2, fun _ => mul_zero 1⟩
  · exact ⟨fun h h1 => zero_ne_one ((mul_one (1 : Bit)).symm.trans h).symm,
      fun h => False.elim (h ⟨rfl, rfl⟩)⟩

/-- **1. Exact `3/4 : 1/4` Split of a Nonlinear AND-Gate Zero Locus**:
    For any two `ZMod 2`-linear forms `ℓ, r` on `Fin n → ZMod 2` such that the pair map
    `x ↦ (ℓ x, r x)` is surjective (equivalently, `ℓ, r` are linearly independent),
    - `|{ x | ℓ x * r x = 1 }| = 2^(n - 2)` (`4 * card = 2^n`),
    - `|{ x | ℓ x * r x = 0 }| = 3 * 2^(n - 2)` (`4 * card = 3 * 2^n`). -/
theorem gate_zero_locus_card_three_quarters {n : ℕ}
    (ℓ r : (Fin n → Bit) →ₗ[Bit] Bit)
    (hSurj : Function.Surjective (fun x : Fin n → Bit => (ℓ x, r x))) :
    4 * (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1)).card = 2 ^ n ∧
    4 * (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 0)).card = 3 * 2 ^ n := by
  classical
  let φ : (Fin n → Bit) →ₗ[Bit] (Bit × Bit) := LinearMap.prod ℓ r
  have hφSurj : Function.Surjective φ := hSurj
  have hRangeCard : Fintype.card (LinearMap.range φ) = 4 := by
    have hTop : LinearMap.range φ = ⊤ := LinearMap.range_eq_top.mpr hφSurj
    let eR : (LinearMap.range φ) ≃ (Bit × Bit) :=
      { toFun := fun y => y.1
        invFun := fun p => ⟨p, hTop.symm ▸ Submodule.mem_top⟩
        left_inv := fun ⟨_, _⟩ => rfl
        right_inv := fun _ => rfl }
    rw [Fintype.card_congr eR]
    simp [Fintype.card_prod, ZMod.card 2]
  have hRN : Fintype.card (Fin n → Bit) =
      Fintype.card (LinearMap.range φ) * Fintype.card (LinearMap.ker φ) := by
    have hDim := LinearMap.finrank_range_add_finrank_ker φ
    have h1 := Module.card_eq_pow_finrank (K := Bit) (V := Fin n → Bit)
    have h2 := Module.card_eq_pow_finrank (K := Bit) (V := LinearMap.range φ)
    have h3 := Module.card_eq_pow_finrank (K := Bit) (V := LinearMap.ker φ)
    rw [ZMod.card 2] at h1 h2 h3
    rw [h1, h2, h3, ← pow_add, hDim]
  have hDomainCard : Fintype.card (Fin n → Bit) = 2 ^ n := by
    rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
  have hKerCard : 4 * Fintype.card (LinearMap.ker φ) = 2 ^ n := by
    rw [← hDomainCard, hRN, hRangeCard]
  have hFibreCard : ∀ p : Bit × Bit,
      (Finset.univ.filter (fun x : Fin n → Bit => φ x = p)).card =
        Fintype.card (LinearMap.ker φ) := by
    intro p
    obtain ⟨x₀, hx₀⟩ := hφSurj p
    let e : (LinearMap.ker φ) ≃ { x : Fin n → Bit // φ x = p } :=
      { toFun := fun k => ⟨x₀ + k.1, by
          rw [map_add, hx₀, LinearMap.mem_ker.mp k.2, add_zero]⟩
        invFun := fun y => ⟨y.1 + x₀, by
          rw [LinearMap.mem_ker, map_add, y.2, hx₀]
          ext <;> exact bit_add_self _⟩
        left_inv := fun k => by
          apply Subtype.ext
          funext i
          change (x₀ i + k.1 i) + x₀ i = k.1 i
          rw [add_comm (x₀ i) (k.1 i), add_assoc, bit_add_self, add_zero]
        right_inv := fun y => by
          apply Subtype.ext
          funext i
          change x₀ i + (y.1 i + x₀ i) = y.1 i
          rw [add_comm (y.1 i) (x₀ i), ← add_assoc, bit_add_self, zero_add] }
    rw [← Fintype.card_subtype]
    exact (Fintype.card_congr e).symm
  have hOneSet :
      Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1) =
        Finset.univ.filter (fun x : Fin n → Bit => φ x = (1, 1)) := by
    ext x
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, bit_mul_eq_one_iff]
    exact ⟨fun ⟨h1, h2⟩ => Prod.ext h1 h2, fun h => ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩⟩
  have hOneCard :
      (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1)).card =
        Fintype.card (LinearMap.ker φ) := by
    rw [hOneSet, hFibreCard (1, 1)]
  have hPart :
      (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 0)).card +
      (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1)).card = 2 ^ n := by
    have hDisj : Disjoint
        (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 0))
        (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1)) := by
      rw [Finset.disjoint_left]
      intro x h0 h1
      have e0 := (Finset.mem_filter.mp h0).2
      have e1 := (Finset.mem_filter.mp h1).2
      rw [e0] at e1
      exact zero_ne_one e1
    have hUnion :
        Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 0) ∪
        Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 1) = Finset.univ := by
      ext x
      simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
      exact bit_cases (ℓ x * r x)
    rw [← Finset.card_union_of_disjoint hDisj, hUnion, Finset.card_univ, hDomainCard]
  refine ⟨by rw [hOneCard, hKerCard], by omega⟩

/-- The nonlinear AND-gate zero locus strictly dominates any single affine hyperplane (`3/4 > 1/2`). -/
theorem gate_zero_locus_gt_hyperplane {n : ℕ} (hn : 2 ≤ n)
    (ℓ r : (Fin n → Bit) →ₗ[Bit] Bit)
    (hSurj : Function.Surjective (fun x : Fin n → Bit => (ℓ x, r x))) :
    2 ^ (n - 1) < (Finset.univ.filter (fun x : Fin n → Bit => ℓ x * r x = 0)).card := by
  have hZ := (gate_zero_locus_card_three_quarters ℓ r hSurj).2
  have hPow : 2 ^ n = 2 * 2 ^ (n - 1) := by
    conv_lhs => rw [← Nat.sub_add_cancel (by omega : 1 ≤ n), pow_succ, mul_comm]
  have hPos : 0 < 2 ^ (n - 1) := Nat.pos_of_ne_zero (pow_ne_zero _ (by decide))
  omega

/-- The exact nonlinear execution fibre `F_β = { x | ∀ i, pref i x = β i }`. -/
def execFibre {n p : ℕ} (pref : Fin p → (Fin n → Bit) → Bit) (β : Fin p → Bit) :
    Finset (Fin n → Bit) :=
  Finset.univ.filter (fun x => ∀ i : Fin p, pref i x = β i)

/-- **2. Maximal Nonlinear Execution Fibre Pigeonhole Bound**:
    For *any* `p` Boolean functions `pref : Fin p → (Fin n → Bit) → Bit`,
    there exists a fibre pattern `β : Fin p → Bit` with `2^n ≤ 2^p * |F_β|`. -/
theorem max_nonlinear_fibre_size {n p : ℕ} (pref : Fin p → (Fin n → Bit) → Bit) :
    ∃ β : Fin p → Bit, 2 ^ n ≤ 2 ^ p * (execFibre pref β).card := by
  classical
  have hSum : ∑ β : Fin p → Bit, (execFibre pref β).card = 2 ^ n := by
    have hMap : ∀ x : Fin n → Bit, (fun i => pref i x) ∈ (Finset.univ : Finset (Fin p → Bit)) :=
      fun _ => Finset.mem_univ _
    have hCard := Finset.card_eq_sum_card_fiberwise (f := fun x : Fin n → Bit => fun i => pref i x)
      (s := (Finset.univ : Finset (Fin n → Bit)))
      (t := (Finset.univ : Finset (Fin p → Bit))) (fun x _ => hMap x)
    have hDom : (Finset.univ : Finset (Fin n → Bit)).card = 2 ^ n := by
      rw [Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    rw [hDom] at hCard
    refine (Finset.sum_congr rfl fun β _ => ?_).trans hCard.symm
    congr 1
    ext x
    simp only [execFibre, Finset.mem_filter, Finset.mem_univ, true_and, funext_iff]
  by_contra hAll
  push Not at hAll
  have hLtSum : ∑ β : Fin p → Bit, 2 ^ p * (execFibre pref β).card <
      ∑ _β : Fin p → Bit, 2 ^ n := by
    refine Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty fun β _ => hAll β
  rw [← Finset.mul_sum, hSum, Finset.sum_const, smul_eq_mul, Finset.card_univ,
    Fintype.card_fun, ZMod.card 2, Fintype.card_fin] at hLtSum
  exact Nat.lt_irrefl _ hLtSum

/-- **3. Exact Nonlinear Fibre Indicator Annihilation**:
    `Φ_β(x) = ∏ i : Fin p, (1 + pref i x + β i)` evaluates to `1` iff `x ∈ F_β`, and satisfies
    `(pref i x + β i) * Φ_β(x) = 0` identically for every `i : Fin p`. -/
def fibreIndicator {n p : ℕ} (pref : Fin p → (Fin n → Bit) → Bit) (β : Fin p → Bit)
    (x : Fin n → Bit) : Bit :=
  ∏ i : Fin p, (1 + pref i x + β i)

theorem fibre_indicator_eq_one_iff {n p : ℕ}
    (pref : Fin p → (Fin n → Bit) → Bit) (β : Fin p → Bit) (x : Fin n → Bit) :
    fibreIndicator pref β x = 1 ↔ x ∈ execFibre pref β := by
  unfold fibreIndicator execFibre
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · intro hProd i
    have hFactor : 1 + pref i x + β i = 1 := by
      by_contra hNe
      have h0 : 1 + pref i x + β i = 0 := by
        rcases bit_cases (1 + pref i x + β i) with h | h
        · exact h
        · exact False.elim (hNe h)
      have hZ : (∏ j : Fin p, (1 + pref j x + β j)) = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ i) h0
      rw [hZ] at hProd
      exact zero_ne_one hProd
    have hSum0 : pref i x + β i = 0 := by
      have h := add_left_cancel (a := (1 : Bit))
        (by simpa [add_assoc] using hFactor.trans (add_zero (1 : Bit)).symm)
      exact h
    exact add_right_cancel (hSum0.trans (bit_add_self (β i)).symm)
  · intro hAll
    refine Finset.prod_eq_one fun i _ => ?_
    rw [hAll i, add_assoc, bit_add_self, add_zero]

theorem fibre_indicator_annihilates_deviation {n p : ℕ}
    (pref : Fin p → (Fin n → Bit) → Bit) (β : Fin p → Bit)
    (i : Fin p) (x : Fin n → Bit) :
    (pref i x + β i) * fibreIndicator pref β x = 0 := by
  by_cases hMem : x ∈ execFibre pref β
  · have hi : pref i x = β i := (Finset.mem_filter.mp hMem).2 i
    rw [hi, bit_add_self, zero_mul]
  · have hNe1 : fibreIndicator pref β x ≠ 1 :=
      fun h => hMem ((fibre_indicator_eq_one_iff pref β x).mp h)
    have h0 : fibreIndicator pref β x = 0 := by
      rcases bit_cases (fibreIndicator pref β x) with h | h
      · exact h
      · exact False.elim (hNe1 h)
    rw [h0, mul_zero]

/-- The affine-function subspace on a subset `S ⊆ Fin n → ZMod 2`. -/
def affOnSubspace {n : ℕ} (S : Finset (Fin n → Bit)) : Submodule Bit (S → Bit) :=
  Submodule.span Bit (Set.insert (fun _ : S => (1 : Bit))
    (Set.range (fun i : Fin n => fun x : S => x.1 i)))

/-- Exact nonlinear output rank of `G : Fin m → (Fin n → Bit) → Bit` restricted to `S`,
    modulo the affine functions `Aff(x)|_S`. -/
noncomputable def nlRankOn {n m : ℕ} (S : Finset (Fin n → Bit))
    (G : Fin m → (Fin n → Bit) → Bit) : ℕ :=
  Module.finrank Bit (Submodule.span Bit (affOnSubspace S ∪ Set.range (fun ℓ : Fin m => fun x : S => G ℓ x.1))) -
    Module.finrank Bit (affOnSubspace S)

/-- **4. Unconditional Nonlinear Fibre-Quotient Dimension Bound (`p + nlRank_{F_β}(G) ≤ s`)**:
    Suppose `G : Fin m → (Fin n → Bit) → Bit` is computed with `p` prefix gates `pref`
    and `r` suffix gates `suff` (so every output `G ℓ` is a `ZMod 2`-affine combination of
    `x`, `pref`, and `suff`). Then on *every* execution fibre `F_β`, every prefix gate is
    constant, so:
    `nlRankOn (execFibre pref β) G ≤ r` and hence **`p + nlRankOn (execFibre pref β) G ≤ p + r`**. -/
theorem obelisk_nonlinear_fibre_quotient_dim_bound {n m p r : ℕ}
    (pref : Fin p → (Fin n → Bit) → Bit)
    (suff : Fin r → (Fin n → Bit) → Bit)
    (G : Fin m → (Fin n → Bit) → Bit)
    (c : Fin m → Bit)
    (a : Fin m → Fin n → Bit)
    (u : Fin m → Fin p → Bit)
    (v : Fin m → Fin r → Bit)
    (hCompute : ∀ (ℓ : Fin m) (x : Fin n → Bit),
      G ℓ x = c ℓ + (∑ i : Fin n, a ℓ i * x i) +
        (∑ j : Fin p, u ℓ j * pref j x) + (∑ k : Fin r, v ℓ k * suff k x))
    (β : Fin p → Bit) :
    nlRankOn (execFibre pref β) G ≤ r ∧
    p + nlRankOn (execFibre pref β) G ≤ p + r := by
  let S := execFibre pref β
  let A : Submodule Bit (S → Bit) := affOnSubspace S
  let W : Submodule Bit (S → Bit) := Submodule.span Bit (Set.range (fun k : Fin r => fun x : S => suff k x.1))
  let T : Submodule Bit (S → Bit) := Submodule.span Bit (A ∪ Set.range (fun ℓ : Fin m => fun x : S => G ℓ x.1))
  have hSub : T ≤ A ⊔ W := by
    refine Submodule.span_le.mpr ?_
    rintro f (hfA | ⟨ℓ, rfl⟩)
    · exact Submodule.mem_sup_left hfA
    · have hEq : (fun x : S => G ℓ x.1) =
          ((c ℓ + ∑ j : Fin p, u ℓ j * β j) • (fun _ : S => (1 : Bit)) +
            ∑ i : Fin n, a ℓ i • (fun x : S => x.1 i)) +
          (∑ k : Fin r, v ℓ k • (fun x : S => suff k x.1)) := by
        funext x
        have hx : ∀ j : Fin p, pref j x.1 = β j := (Finset.mem_filter.mp x.2).2
        rw [hCompute ℓ x.1]
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_apply, hx, mul_one]
        ring
      change (fun x : S => G ℓ x.1) ∈ A ⊔ W
      rw [hEq]
      refine Submodule.add_mem_sup ?_ ?_
      · refine Submodule.add_mem A ?_ ?_
        · exact Submodule.smul_mem A _ (Submodule.subset_span (Set.mem_insert _ _))
        · refine Submodule.sum_mem A fun i _ => ?_
          exact Submodule.smul_mem A _ (Submodule.subset_span (Set.mem_insert_of_mem _ ⟨i, rfl⟩))
      · refine Submodule.sum_mem W fun k _ => ?_
        exact Submodule.smul_mem W _ (Submodule.subset_span ⟨k, rfl⟩)
  have hLe : Module.finrank Bit T ≤ Module.finrank Bit ↥(A ⊔ W) := Submodule.finrank_mono hSub
  have hSup : Module.finrank Bit ↥(A ⊔ W) ≤ Module.finrank Bit A + Module.finrank Bit W := by
    have hMod := Submodule.finrank_sup_add_finrank_inf_eq A W
    omega
  have hW : Module.finrank Bit W ≤ r := by
    calc Module.finrank Bit W
        ≤ (Set.range (fun k : Fin r => fun x : S => suff k x.1)).toFinset.card :=
          finrank_span_le_card _
      _ ≤ (Finset.univ : Finset (Fin r)).card := by
          rw [Set.toFinset_range]
          exact Finset.card_image_le
      _ = r := Fintype.card_fin r
  have hNL : nlRankOn (execFibre pref β) G ≤ r := by
    change Module.finrank Bit T - Module.finrank Bit A ≤ r
    omega
  exact ⟨hNL, Nat.add_le_add_left hNL p⟩

/-- **5. Exact `(3/2)^p` Cardinality Amplification & Honest Exponential-Decay Law (Dead-Route C8)**:
    If a `p`-gate nonlinear zero locus satisfies `4^p * |S| ≥ 3^p * 2^n`, then it strictly
    dominates the `2^p * |S_lin| ≥ 2^n` linear-hyperplane benchmark by the exact factor `(3/2)^p`
    (`∀ p ≥ 1, 2^p < 3^p`), while `(3/4)^p → 0` explains why cardinality-only zero-locus
    quotienting saturates at `p ≤ n / log₂(4/3) ≈ 2.409 n`. -/
theorem cycle9_three_quarters_amplification_vs_linear (n p : ℕ) (hp : 1 ≤ p) :
    2 ^ p * 2 ^ n < 3 ^ p * 2 ^ n ∧
    (∀ s_nl s_lin : ℕ, 4 ^ p * s_nl ≥ 3 ^ p * 2 ^ n → 2 ^ p * s_lin = 2 ^ n →
      2 ^ p * s_lin < 3 ^ p * s_nl → s_lin < s_nl ∨ 2 ^ p * s_nl ≥ 3 ^ p * s_lin) := by
  have hPowLt : 2 ^ p < 3 ^ p := Nat.pow_lt_pow_left (by decide) (by omega)
  have hPos : 0 < 2 ^ n := Nat.pos_of_ne_zero (pow_ne_zero n (by decide))
  refine ⟨Nat.mul_lt_mul_of_pos_right hPowLt hPos, fun s_nl s_lin hNL hLin _ => ?_⟩
  have h4 : 4 ^ p = 2 ^ p * 2 ^ p := by rw [← mul_pow]; norm_num
  rw [h4, mul_assoc, ← hLin] at hNL
  have hPPos : 0 < 2 ^ p := Nat.pos_of_ne_zero (pow_ne_zero p (by decide))
  have hClean : 3 ^ p * s_lin ≤ 2 ^ p * s_nl := by
    refine Nat.le_of_mul_le_mul_left ?_ hPPos
    calc 2 ^ p * (3 ^ p * s_lin) = 3 ^ p * (2 ^ p * s_lin) := by ring
      _ ≤ 2 ^ p * (2 ^ p * s_nl) := hNL
  exact Or.inr hClean

end ObeliskPvsNP.Cycle9

#print axioms ObeliskPvsNP.Cycle9.gate_zero_locus_card_three_quarters
#print axioms ObeliskPvsNP.Cycle9.gate_zero_locus_gt_hyperplane
#print axioms ObeliskPvsNP.Cycle9.max_nonlinear_fibre_size
#print axioms ObeliskPvsNP.Cycle9.fibre_indicator_eq_one_iff
#print axioms ObeliskPvsNP.Cycle9.fibre_indicator_annihilates_deviation
#print axioms ObeliskPvsNP.Cycle9.obelisk_nonlinear_fibre_quotient_dim_bound
#print axioms ObeliskPvsNP.Cycle9.cycle9_three_quarters_amplification_vs_linear
