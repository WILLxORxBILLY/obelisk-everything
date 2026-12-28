import ObeliskV6.Analysis.Substrate.CharacterNetGluing
import ObeliskV6.Fusion.Ising

/-!
# The Ising even-parity inclusion tower, period-2 center alternation, and Bratteli index `2`

Mathlib (`ObeliskV6.Analysis.Substrate`).

Constructs the Majorana / Ising even-parity observable tower inside `CliffordWordAlgebra`, links
its step complete index in `CliffordCompleteIndex` and its two-step Bratteli multi-matrix inclusions
in `FiniteInclusionIndex` directly to `ObeliskV6.Fusion.Ising` (`dsq N = 2`, `N ⊗ N = 1 ⊕ η`), and
proves the period-2 Bott / Bratteli center–factor alternation across all mode counts `d ≥ 1`:

1. **Even-parity tower and uniform step complete index `2 = d(N)²`
   (`finrank_evenWordSubspace`, `finrank_prefixEvenSubspace`, `even_in_full_completeIndex_eq_two`,
   `ising_tower_step_completeIndex`, `ising_tower_multi_step_completeIndex`):**
   On `d ≥ 1` generators, `evenWordSubspace d = ker (∑ i, v i)` has `ℤ/2`-dimension `d - 1` and
   exact complete index `2 = dsq .N` inside the full Clifford algebra `wordAlgebra F ⊤`. Along the
   prefix tower `prefixEvenSubspace d k` (`1 ≤ k ≤ d`, dimension `k - 1`), every single mode
   addition `k → k + 1` has complete index `2`, and `m` steps have complete index `2^m`.
2. **Period-2 center–factor alternation (`wordRadical_evenWordSubspace_of_odd`,
   `wordRadical_evenWordSubspace_of_even`, `ising_even_subalgebra_factor_iff_odd`):**
   Using two-bit parity probes `e_i + e_j ∈ evenWordSubspace d`, any radical element of
   `evenWordSubspace d` must be constant across all `d` coordinates (`c • allOnes d`). Hence:
   * for **odd** `d`, `wordRadical (evenWordSubspace d) = ⊥` (trivial center, factor algebra,
     `quantumDim = d - 1`);
   * for **even** `d ≥ 2`, `wordRadical (evenWordSubspace d) = span {allOnes d}` of `ℤ/2`-dimension
     `1` (two-block central split matching the two outcomes `1 ⊕ η` of `N ⊗ N`,
     `quantumDim = d - 2`).
3. **Bratteli multi-matrix inclusion indices (`ising_odd_to_even_bratteli_index`,
   `ising_even_to_odd_bratteli_index`):**
   Both alternating Bratteli steps `M_k(ℂ) ↪ M_k(ℂ) ⊕ M_k(ℂ)` (balanced weights `(1/2, 1/2)`) and
   `M_k(ℂ) ⊕ M_k(ℂ) ↪ M_{2k}(ℂ)` have exact `finiteCompleteIndex = 2 = dsq .N`, while unbalanced
   weights `(p, 1 - p)` strictly exceed `2` whenever `p ≠ 1 / 2`.
-/

namespace Obelisk.Substrate.IsingInclusionTower

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Obelisk.Substrate.CliffordWordAlgebra
open Obelisk.Substrate.CharacterNetGluing
open Obelisk.Substrate.FiniteInclusionIndex
open scoped BigOperators

noncomputable section

universe u

/-! ## 1. Even-parity observable subspaces and the Ising prefix tower -/

/-- Total `ℤ/2` parity linear functional `v ↦ ∑ i, v i` on `WordSpace d`. -/
def parityFunctional (d : Nat) : WordSpace d →ₗ[ZMod 2] ZMod 2 where
  toFun v := ∑ i : Fin d, v i
  map_add' u v := by simp [Finset.sum_add_distrib]
  map_smul' c u := by simp [← Finset.mul_sum]

/-- Even-weight observable word subspace `ker (parityFunctional d) ≤ WordSpace d`. -/
def evenWordSubspace (d : Nat) : WordSubspace d :=
  LinearMap.ker (parityFunctional d)

theorem mem_evenWordSubspace_iff {d : Nat} (v : WordSpace d) :
    v ∈ evenWordSubspace d ↔ (∑ i : Fin d, v i) = 0 := Iff.rfl

theorem parityFunctional_surjective {d : Nat} (hd : 0 < d) :
    Function.Surjective (parityFunctional d) := by
  intro b
  refine ⟨Pi.single ⟨0, hd⟩ b, ?_⟩
  simp [parityFunctional]

theorem finrank_evenWordSubspace {d : Nat} (hd : 0 < d) :
    Module.finrank (ZMod 2) (evenWordSubspace d) = d - 1 := by
  have hrk := LinearMap.finrank_range_add_finrank_ker (parityFunctional d)
  rw [LinearMap.range_eq_top.mpr (parityFunctional_surjective hd), finrank_top] at hrk
  have h1 : Module.finrank (ZMod 2) (ZMod 2) = 1 := Module.finrank_self (ZMod 2)
  have hd_dim : Module.finrank (ZMod 2) (WordSpace d) = d := by
    simp [WordSpace]
  rw [h1, hd_dim] at hrk
  unfold evenWordSubspace
  omega

/-- First `k` mode indices `{i : Fin d | i.val < k}`. -/
def prefixModes (d k : Nat) : Finset (Fin d) :=
  Finset.univ.filter (fun i : Fin d => i.val < k)

theorem card_prefixModes {d k : Nat} (hk : k ≤ d) :
    (prefixModes d k).card = k := by
  let e : Fin k ≃ {i : Fin d // i ∈ prefixModes d k} :=
    { toFun := fun j => ⟨⟨j.val, Nat.lt_of_lt_of_le j.isLt hk⟩, by simp [prefixModes, j.isLt]⟩
      invFun := fun i => ⟨i.1.val, (Finset.mem_filter.mp i.2).2⟩
      left_inv := fun j => by ext; rfl
      right_inv := fun i => by ext; rfl }
  have hc := Fintype.card_congr e
  simpa [Fintype.card_coe] using hc.symm

/-- Prefix even-parity word subspace on the first `k` of `d` modes. -/
def prefixEvenSubspace (d k : Nat) : WordSubspace d :=
  modeSubspace (prefixModes d k) ⊓ evenWordSubspace d

theorem prefixEvenSubspace_mono {d : Nat} {k₁ k₂ : Nat} (h : k₁ ≤ k₂) :
    prefixEvenSubspace d k₁ ≤ prefixEvenSubspace d k₂ := by
  refine inf_le_inf_right _ (modeSubspace_mono fun i hi => ?_)
  simp only [prefixModes, Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
  exact Nat.lt_of_lt_of_le hi h

theorem finrank_prefixEvenSubspace {d k : Nat} (hk1 : 1 ≤ k) (hkd : k ≤ d) :
    Module.finrank (ZMod 2) (prefixEvenSubspace d k) = k - 1 := by
  let S := modeSubspace (prefixModes d k)
  let pS : ↥S →ₗ[ZMod 2] ZMod 2 := (parityFunctional d).comp S.subtype
  have hpS_surj : Function.Surjective pS := by
    intro b
    have h0d : 0 < d := by omega
    let v : WordSpace d := Pi.single ⟨0, h0d⟩ b
    have hvS : v ∈ S := by
      intro i hi
      simp only [prefixModes, Finset.mem_filter, Finset.mem_univ, true_and, not_lt] at hi
      have hne : i ≠ ⟨0, h0d⟩ := by
        intro heq
        have : i.val = 0 := congrArg Fin.val heq
        omega
      simp [v, hne]
    refine ⟨⟨v, hvS⟩, ?_⟩
    simp [pS, parityFunctional, v]
  have hrk := LinearMap.finrank_range_add_finrank_ker pS
  rw [LinearMap.range_eq_top.mpr hpS_surj, finrank_top] at hrk
  have h1 : Module.finrank (ZMod 2) (ZMod 2) = 1 := Module.finrank_self (ZMod 2)
  have hSdim : Module.finrank (ZMod 2) S = k := by
    dsimp only [S]
    rw [finrank_modeSubspace, card_prefixModes hkd]
  have hker_eq : LinearMap.ker pS = (prefixEvenSubspace d k).comap S.subtype := by
    ext ⟨v, hv⟩
    simp only [LinearMap.mem_ker, Submodule.mem_comap, Submodule.coe_subtype, pS,
      LinearMap.coe_comp, Function.comp_apply, prefixEvenSubspace, Submodule.mem_inf,
      evenWordSubspace]
    exact ⟨fun hp => ⟨hv, hp⟩, fun h => h.2⟩
  have hker_dim : Module.finrank (ZMod 2) ↥(LinearMap.ker pS) =
      Module.finrank (ZMod 2) ↥(prefixEvenSubspace d k) := by
    rw [hker_eq]
    exact LinearEquiv.finrank_eq
      (Submodule.comapSubtypeEquivOfLe (inf_le_left : prefixEvenSubspace d k ≤ S))
  rw [h1, hSdim, hker_dim] at hrk
  omega

/-- **Even-in-full Clifford inclusion index `2 = d(N)²`:** on every `d ≥ 1`, the even-parity
subalgebra sits inside the full Clifford word algebra with exact complete index `2`. -/
theorem even_in_full_completeIndex_eq_two {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (hd : 0 < d) :
    completeIndex (wordAlgebra F ⊤) (condExp F (evenWordSubspace d)) = 2 ∧
    completeIndex (wordAlgebra F ⊤) (condExp F (evenWordSubspace d)) =
      (ObeliskV6.Fusion.Ising.dsq .N : ℝ) := by
  have hidx := clifford_completeIndex_eq F hF (le_top : evenWordSubspace d ≤ ⊤)
  have htop : Module.finrank (ZMod 2) ↥(⊤ : WordSubspace d) = d := by
    rw [finrank_top]; simp [WordSpace]
  rw [htop, finrank_evenWordSubspace hd] at hidx
  have hsub : d - (d - 1) = 1 := by omega
  rw [hsub, pow_one] at hidx
  refine ⟨hidx, ?_⟩
  rw [hidx]
  simp [ObeliskV6.Fusion.Ising.dsq]

/-- **Single-step Ising tower complete index:** every step `k → k + 1` (`1 ≤ k`, `k + 1 ≤ d`) of the
prefix even-parity observable tower has exact complete index `2 = d(N)²`. -/
theorem ising_tower_step_completeIndex {d k : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    (hk1 : 1 ≤ k) (hkd : k + 1 ≤ d) :
    completeIndex (wordAlgebra F (prefixEvenSubspace d (k + 1)))
      (condExp F (prefixEvenSubspace d k)) = 2 ∧
    completeIndex (wordAlgebra F (prefixEvenSubspace d (k + 1)))
      (condExp F (prefixEvenSubspace d k)) = (ObeliskV6.Fusion.Ising.dsq .N : ℝ) := by
  have hle : prefixEvenSubspace d k ≤ prefixEvenSubspace d (k + 1) :=
    prefixEvenSubspace_mono (Nat.le_succ k)
  have hidx := clifford_completeIndex_eq F hF hle
  rw [finrank_prefixEvenSubspace (by omega) hkd,
    finrank_prefixEvenSubspace hk1 (by omega)] at hidx
  have hsub : (k + 1 - 1) - (k - 1) = 1 := by omega
  rw [hsub, pow_one] at hidx
  refine ⟨hidx, ?_⟩
  rw [hidx]; simp [ObeliskV6.Fusion.Ising.dsq]

/-- **Multi-step Ising tower complete index:** `m` steps from `k` to `k + m` (`1 ≤ k`,
`k + m ≤ d`) have multiplicative complete index `2^m`. -/
theorem ising_tower_multi_step_completeIndex {d k m : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    (hk1 : 1 ≤ k) (hkd : k + m ≤ d) :
    completeIndex (wordAlgebra F (prefixEvenSubspace d (k + m)))
      (condExp F (prefixEvenSubspace d k)) = (2 : ℝ) ^ m := by
  have hle : prefixEvenSubspace d k ≤ prefixEvenSubspace d (k + m) :=
    prefixEvenSubspace_mono (Nat.le_add_right k m)
  rw [clifford_completeIndex_eq F hF hle,
    finrank_prefixEvenSubspace (by omega) hkd,
    finrank_prefixEvenSubspace hk1 (by omega)]
  have hsub : (k + m - 1) - (k - 1) = m := by omega
  rw [hsub]

/-! ## 2. Period-2 Bott / Bratteli center–factor alternation -/

/-- All-ones volume word `(1, 1, …, 1) : WordSpace d`. -/
def allOnes (d : Nat) : WordSpace d := fun _ => 1

private theorem radical_evenWord_const {d : Nat} {u : WordSpace d}
    (hu : u ∈ wordRadical (evenWordSubspace d)) (i j : Fin d) :
    u i = u j := by
  let vij : WordSpace d := Pi.single i 1 + Pi.single j 1
  have hvij : vij ∈ evenWordSubspace d := by
    rw [mem_evenWordSubspace_iff]
    simp only [vij, Pi.add_apply, Finset.sum_add_distrib, Pi.single_apply,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
    decide
  have hcomm : commForm d u vij = 0 := ((mem_wordRadical_iff _ _).mp hu).2 vij hvij
  have hu0 : (∑ k : Fin d, u k) = 0 := ((mem_wordRadical_iff _ _).mp hu).1
  have hv0 : (∑ k : Fin d, vij k) = 0 := (mem_evenWordSubspace_iff vij).mp hvij
  rw [commForm_apply, hu0, hv0, zero_mul, zero_sub, neg_eq_zero] at hcomm
  have hpair : (∑ k : Fin d, u k * vij k) = u i + u j := by
    simp [vij, mul_add, Finset.sum_add_distrib, Pi.single_apply]
  rw [hpair] at hcomm
  have hz2 : ∀ a b : ZMod 2, a + b = 0 → a = b := by decide
  exact hz2 (u i) (u j) hcomm

private theorem sum_allOnes_eq_natCast (d : Nat) :
    (∑ _i : Fin d, (1 : ZMod 2)) = (d : ZMod 2) := by
  simp

/-- **Odd-`d` factor theorem:** when `d` is odd, `wordRadical (evenWordSubspace d) = ⊥` and
`quantumDim (evenWordSubspace d) = d - 1`. -/
theorem wordRadical_evenWordSubspace_of_odd {d : Nat} (hodd : Odd d) :
    wordRadical (evenWordSubspace d) = ⊥ ∧
    quantumDim (evenWordSubspace d) = d - 1 := by
  have hd : 0 < d := by rcases hodd with ⟨k, rfl⟩; omega
  have hrad : wordRadical (evenWordSubspace d) = ⊥ := by
    apply le_antisymm _ bot_le
    intro u hu
    rw [Submodule.mem_bot]
    have hconst : ∀ i : Fin d, u i = u ⟨0, hd⟩ := fun i => radical_evenWord_const hu i ⟨0, hd⟩
    have hu_sum : (∑ i : Fin d, u i) = 0 := ((mem_wordRadical_iff _ _).mp hu).1
    have hsum_c : (∑ i : Fin d, u i) = u ⟨0, hd⟩ * (d : ZMod 2) := by
      calc (∑ i : Fin d, u i) = ∑ _i : Fin d, u ⟨0, hd⟩ :=
            Finset.sum_congr rfl (fun i _ => hconst i)
        _ = (d : ZMod 2) * u ⟨0, hd⟩ := by simp
        _ = u ⟨0, hd⟩ * (d : ZMod 2) := mul_comm _ _
    rw [hsum_c] at hu_sum
    have hd1 : (d : ZMod 2) = 1 := by
      rcases hodd with ⟨k, rfl⟩
      push_cast
      have h2 : (2 : ZMod 2) = 0 := rfl
      rw [h2, zero_mul, zero_add]
    rw [hd1, mul_one] at hu_sum
    ext i
    rw [hconst i, hu_sum]
    rfl
  refine ⟨hrad, ?_⟩
  unfold quantumDim
  rw [finrank_evenWordSubspace hd, hrad, finrank_bot, Nat.sub_zero]

/-- **Even-`d` two-channel center theorem:** when `d ≥ 2` is even,
`wordRadical (evenWordSubspace d) = span {allOnes d}` of `ℤ/2`-dimension `1` (representing a
`2`-dimensional complex center matching `N ⊗ N = 1 ⊕ η`), and
`quantumDim (evenWordSubspace d) = d - 2`. -/
theorem wordRadical_evenWordSubspace_of_even {d : Nat} (hd : 0 < d) (heven : Even d) :
    wordRadical (evenWordSubspace d) =
      Submodule.span (ZMod 2) ({allOnes d} : Set (WordSpace d)) ∧
    Module.finrank (ZMod 2) (wordRadical (evenWordSubspace d)) = 1 ∧
    quantumDim (evenWordSubspace d) = d - 2 := by
  have hd0 : (d : ZMod 2) = 0 := by
    rcases heven with ⟨k, rfl⟩
    push_cast
    have h2 : (2 : ZMod 2) = 0 := rfl
    rw [← two_mul, h2, zero_mul]
  have hall_even : allOnes d ∈ evenWordSubspace d := by
    rw [mem_evenWordSubspace_iff]
    simpa [allOnes] using hd0
  have hall_rad : allOnes d ∈ wordRadical (evenWordSubspace d) := by
    rw [mem_wordRadical_iff]
    refine ⟨hall_even, fun v hv => ?_⟩
    rw [commForm_apply]
    have h1 : (∑ i : Fin d, allOnes d i) = 0 := (mem_evenWordSubspace_iff _).mp hall_even
    have hv0 : (∑ i : Fin d, v i) = 0 := (mem_evenWordSubspace_iff _).mp hv
    have h2 : (∑ i : Fin d, allOnes d i * v i) = ∑ i : Fin d, v i := by
      simp [allOnes]
    rw [h1, zero_mul, h2, hv0, sub_zero]
  have hrad : wordRadical (evenWordSubspace d) =
      Submodule.span (ZMod 2) ({allOnes d} : Set (WordSpace d)) := by
    apply le_antisymm
    · intro u hu
      rw [Submodule.mem_span_singleton]
      refine ⟨u ⟨0, hd⟩, ?_⟩
      ext i
      have hc := radical_evenWord_const hu i ⟨0, hd⟩
      simp [allOnes, hc]
    · rw [Submodule.span_singleton_le_iff_mem]
      exact hall_rad
  have hall_ne : allOnes d ≠ 0 := by
    intro h0
    have := congrFun h0 ⟨0, hd⟩
    exact one_ne_zero this
  have hdim_rad : Module.finrank (ZMod 2) (wordRadical (evenWordSubspace d)) = 1 := by
    rw [hrad]
    exact finrank_span_singleton hall_ne
  refine ⟨hrad, hdim_rad, ?_⟩
  unfold quantumDim
  rw [finrank_evenWordSubspace hd, hdim_rad]
  omega

/-- **Exact factor characterization of the even-parity Ising observable algebra:** for `d ≥ 1`,
`wordAlgebra F (evenWordSubspace d)` has trivial center (is a factor) **if and only if `Odd d`**. -/
theorem ising_even_subalgebra_factor_iff_odd {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (hd : 0 < d) :
    (∀ A ∈ wordAlgebra F (evenWordSubspace d),
      (∀ B ∈ wordAlgebra F (evenWordSubspace d), A * B = B * A) →
        A ∈ wordAlgebra F ⊥) ↔ Odd d := by
  rw [wordAlgebra_factor_iff F hF (evenWordSubspace d)]
  rcases Nat.even_or_odd d with hev | hodd
  · obtain ⟨_, hdim1, _⟩ := wordRadical_evenWordSubspace_of_even hd hev
    constructor
    · intro hbot
      rw [hbot, finrank_bot] at hdim1
      exact absurd hdim1 (by decide)
    · intro ho
      exact False.elim ((Nat.not_odd_iff_even.mpr hev) ho)
  · obtain ⟨hbot, _⟩ := wordRadical_evenWordSubspace_of_odd hodd
    exact ⟨fun _ => hodd, fun _ => hbot⟩

/-! ## 3. Alternating Bratteli multi-matrix step inclusions (`FiniteInclusionIndex`) -/

/-- Odd-to-even Bratteli step `M_k(ℂ) ↪ M_k(ℂ) ⊕ M_k(ℂ)` with trace weights `(p, 1 - p)`. -/
def isingOddToEvenData (k : Nat) (hk : 0 < k) (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
    InclusionData Unit (Fin 2) where
  m := fun _ => k
  m_pos := fun _ => hk
  a := fun _ _ => 1
  col_nonempty := fun _ => ⟨(), Nat.zero_lt_one⟩
  row_nonempty := fun _ => ⟨0, Nat.zero_lt_one⟩
  t := fun j => if j = 0 then p else 1 - p
  t_pos := fun j => by fin_cases j <;> simp [hp0, sub_pos.mpr hp1]

/-- Even-to-odd Bratteli step `M_k(ℂ) ⊕ M_k(ℂ) ↪ M_{2k}(ℂ)` with ambient trace weight `1`. -/
def isingEvenToOddData (k : Nat) (hk : 0 < k) :
    InclusionData (Fin 2) Unit where
  m := fun _ => k
  m_pos := fun _ => hk
  a := fun _ _ => 1
  col_nonempty := fun _ => ⟨0, Nat.zero_lt_one⟩
  row_nonempty := fun _ => ⟨(), Nat.zero_lt_one⟩
  t := fun _ => 1
  t_pos := fun _ => zero_lt_one

/-- **Odd-to-even Bratteli step index:** `M_k(ℂ) ↪ M_k(ℂ) ⊕ M_k(ℂ)` has complete index
`(min p (1 - p))⁻¹ ≥ 2`, achieving the Ising index `2 = d(N)²` **if and only if** `p = 1 / 2`. -/
theorem ising_odd_to_even_bratteli_index (k : Nat) (hk : 0 < k)
    (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
    finiteCompleteIndex (isingOddToEvenData k hk p hp0 hp1) = (min p (1 - p))⁻¹ ∧
    (finiteCompleteIndex (isingOddToEvenData k hk p hp0 hp1) =
      (ObeliskV6.Fusion.Ising.dsq .N : ℝ) ↔ p = 1 / 2) := by
  let D := isingOddToEvenData k hk p hp0 hp1
  have hidx : finiteCompleteIndex D = (min p (1 - p))⁻¹ := by
    rw [finiteCompleteIndex_eq D]
    have hs : s D () = 1 := by
      simp [s, D, isingOddToEvenData, Fin.sum_univ_two]
    have hb0 : blockIndex D 0 = p⁻¹ := by
      simp only [blockIndex, Fintype.sum_unique, hs]
      simp [D, isingOddToEvenData]
    have hb1 : blockIndex D 1 = (1 - p)⁻¹ := by
      simp only [blockIndex, Fintype.sum_unique, hs]
      simp [D, isingOddToEvenData]
    have hsup : inclusionIndex D = max (blockIndex D 0) (blockIndex D 1) := by
      unfold inclusionIndex
      have h2 : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
      simp [h2, Finset.sup'_insert, Finset.sup'_singleton]
    rw [hsup, hb0, hb1]
    rcases le_total p (1 - p) with h | h
    · rw [min_eq_left h, max_eq_left (inv_anti₀ hp0 h)]
    · rw [min_eq_right h, max_eq_right (inv_anti₀ (sub_pos.mpr hp1) h)]
  refine ⟨hidx, ?_⟩
  rw [hidx]
  change (min p (1 - p))⁻¹ = (2 : ℝ) ↔ p = 1 / 2
  rw [← classical_two_block_index p hp0 hp1]
  exact classical_two_block_index_eq_two_iff p hp0 hp1

/-- **Even-to-odd Bratteli step index:** `M_k(ℂ) ⊕ M_k(ℂ) ↪ M_{2k}(ℂ)` has exact complete index
`2 = d(N)² = sumL (fus N N)` matching the two fusion outcomes `1 ⊕ η` of `N ⊗ N`. -/
theorem ising_even_to_odd_bratteli_index (k : Nat) (hk : 0 < k) :
    finiteCompleteIndex (isingEvenToOddData k hk) = 2 ∧
    finiteCompleteIndex (isingEvenToOddData k hk) = (ObeliskV6.Fusion.Ising.dsq .N : ℝ) ∧
    ObeliskV6.Fusion.Ising.sumL (ObeliskV6.Fusion.Ising.fus .N .N) = 2 := by
  let D := isingEvenToOddData k hk
  have hidx : finiteCompleteIndex D = 2 := by
    rw [finiteCompleteIndex_eq D]
    have hsup : inclusionIndex D = blockIndex D () :=
      le_antisymm (Finset.sup'_le _ _ fun j _ => by cases j; exact le_rfl)
        (Finset.le_sup' (blockIndex D) (Finset.mem_univ ()))
    have hs : ∀ i : Fin 2, s D i = 1 := fun i => by simp [s, D, isingEvenToOddData]
    rw [hsup, blockIndex]
    simp only [hs]
    simp [D, isingEvenToOddData]
  exact ⟨hidx, by rw [hidx]; simp [ObeliskV6.Fusion.Ising.dsq], ObeliskV6.Fusion.Ising.N_N_two.2.2.2⟩

end

end Obelisk.Substrate.IsingInclusionTower
