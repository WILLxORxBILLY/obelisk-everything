import ObeliskV6.Analysis.Substrate.CliffordCompleteIndex
import ObeliskV6.Analysis.Substrate.FiniteInclusionIndex
import ObeliskV6.Analysis.Substrate.CliffordNativeOperations

/-!
# Information cost of native boundary wiring changes

Mathlib (`ObeliskV6.Analysis.Substrate`).

Given finite sets of native boundary word masks `W : Wiring d`, constructs the generated observable
algebra `wiringAlgebra F W`, decomposes its word dimension into classical center bits
`centerBits W` and quantum `coherenceRank W`, classifies any wiring enlargement into
`noNewInfo`, `purelyClassical`, or `createsCoherence`, and computes the exact complete-index cost.

**Proved.**
* `wiring_dim_split`, `wiring_dim_change_int`: exact split between center bits and coherence rank.
* `wiring_information_cost`, `wiring_log_information_cost`: exact complete index `2 ^ Δdim`.
* `wiring_change_trichotomy`: exact equivalence between `WiringEffect` and index/rank changes.
* `wiring_add_cost_eq_relative`, `wiring_add_cost_le`: commuting-square reduction for adding ports.
* Three native examples (`{e₀} → {e₀, e₁}`, `{e₀ ⊕ e₁} → {e₀ ⊕ e₁, e₂ ⊕ e₃}`,
  `{e₀, e₁} → {e₀, e₁, e₀ ⊕ e₁}`).
-/

namespace Obelisk.Substrate.WiringInformation

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Obelisk.Substrate.CliffordWordAlgebra

noncomputable section

/-! ## Native wiring and observable algebra -/

structure Wiring (d : Nat) where
  ports : Finset (Mask d)

def Wiring.union {d : Nat} (W₁ W₂ : Wiring d) : Wiring d :=
  ⟨W₁.ports ∪ W₂.ports⟩

def wiringSubspace {d : Nat} (W : Wiring d) : WordSubspace d :=
  Submodule.span (ZMod 2) (maskToVec '' (W.ports : Set (Mask d)))

theorem wiringSubspace_union {d : Nat} (W₁ W₂ : Wiring d) :
    wiringSubspace (W₁.union W₂) = wiringSubspace W₁ ⊔ wiringSubspace W₂ := by
  simp only [wiringSubspace, Wiring.union, Finset.coe_union, Set.image_union, Submodule.span_union]

def wiringAlgebra {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (W : Wiring d) : StarSubalgebra ℂ (Mat ι) :=
  wordAlgebra F (wiringSubspace W)

def centerBits {d : Nat} (W : Wiring d) : Nat :=
  Module.finrank (ZMod 2) (wordRadical (wiringSubspace W))

def coherenceRank {d : Nat} (W : Wiring d) : Nat :=
  quantumDim (wiringSubspace W)

theorem wiring_dim_split {d : Nat} (W : Wiring d) :
    Module.finrank (ZMod 2) (wiringSubspace W) = centerBits W + coherenceRank W := by
  unfold centerBits coherenceRank quantumDim
  have hle : Module.finrank (ZMod 2) (wordRadical (wiringSubspace W)) ≤
      Module.finrank (ZMod 2) (wiringSubspace W) :=
    Submodule.finrank_mono (wordRadical_le (wiringSubspace W))
  omega

theorem wiring_dim_change_int {d : Nat} {W₁ W₂ : Wiring d}
    (_h : wiringSubspace W₁ ≤ wiringSubspace W₂) :
    (Module.finrank (ZMod 2) (wiringSubspace W₂) : ℤ) -
        (Module.finrank (ZMod 2) (wiringSubspace W₁) : ℤ) =
      ((centerBits W₂ : ℤ) - (centerBits W₁ : ℤ)) +
        ((coherenceRank W₂ : ℤ) - (coherenceRank W₁ : ℤ)) := by
  have h1 := wiring_dim_split W₁
  have h2 := wiring_dim_split W₂
  omega

/-! ## Classification and exact information cost -/

inductive WiringEffect
  | noNewInfo
  | purelyClassical
  | createsCoherence
  deriving DecidableEq

def classifyWiringChange {d : Nat} (W₁ W₂ : Wiring d) : WiringEffect :=
  let S := wiringSubspace W₁
  let T := wiringSubspace W₁ ⊔ wiringSubspace W₂
  if Module.finrank (ZMod 2) T = Module.finrank (ZMod 2) S then
    .noNewInfo
  else if quantumDim T = quantumDim S then
    .purelyClassical
  else
    .createsCoherence

theorem wiring_information_cost {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) {W₁ W₂ : Wiring d}
    (h : wiringSubspace W₁ ≤ wiringSubspace W₂) :
    completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁)) =
      (2 : ℝ) ^ (Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (wiringSubspace W₁)) :=
  clifford_completeIndex_eq F hF h

theorem wiring_log_information_cost {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) {W₁ W₂ : Wiring d}
    (h : wiringSubspace W₁ ≤ wiringSubspace W₂) :
    Real.log (completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁))) / Real.log 2 =
      ((Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (wiringSubspace W₁) : Nat) : ℝ) := by
  have hlog2 : Real.log 2 ≠ 0 := (Real.log_pos (by norm_num)).ne'
  unfold wiringAlgebra
  rw [clifford_log_completeIndex F hF h]
  field_simp [hlog2]

theorem wiring_change_trichotomy {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) {W₁ W₂ : Wiring d}
    (h : wiringSubspace W₁ ≤ wiringSubspace W₂) :
    (classifyWiringChange W₁ W₂ = .noNewInfo ↔
        wiringSubspace W₁ = wiringSubspace W₂ ∧
          completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁)) = 1) ∧
      (classifyWiringChange W₁ W₂ = .purelyClassical ↔
        coherenceRank W₂ = coherenceRank W₁ ∧ centerBits W₁ < centerBits W₂ ∧
          completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁)) =
            (2 : ℝ) ^ (centerBits W₂ - centerBits W₁)) ∧
      (classifyWiringChange W₁ W₂ = .createsCoherence ↔
        coherenceRank W₁ < coherenceRank W₂ ∧ 2 ≤ coherenceRank W₂ - coherenceRank W₁ ∧
          1 < completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁))) := by
  have hsup : wiringSubspace W₁ ⊔ wiringSubspace W₂ = wiringSubspace W₂ := sup_eq_right.mpr h
  have hdim_le : Module.finrank (ZMod 2) (wiringSubspace W₁) ≤
      Module.finrank (ZMod 2) (wiringSubspace W₂) := Submodule.finrank_mono h
  have hcoh_le : coherenceRank W₁ ≤ coherenceRank W₂ := quantumDim_mono h
  have hs1 := wiring_dim_split W₁
  have hs2 := wiring_dim_split W₂
  have hidx := wiring_information_cost F hF h
  refine ⟨?_, ?_, ?_⟩
  · constructor
    · intro hcl
      dsimp only [classifyWiringChange] at hcl
      rw [hsup] at hcl
      split_ifs at hcl with hfin
      have heq : wiringSubspace W₁ = wiringSubspace W₂ :=
        Submodule.eq_of_le_of_finrank_eq h hfin.symm
      refine ⟨heq, ?_⟩
      unfold wiringAlgebra
      rw [clifford_completeIndex_eq_one_iff F hF h]
      exact heq
    · rintro ⟨heq, _⟩
      dsimp only [classifyWiringChange]
      rw [hsup, heq]
      simp
  · constructor
    · intro hcl
      dsimp only [classifyWiringChange] at hcl
      rw [hsup] at hcl
      split_ifs at hcl with hfin hq
      change coherenceRank W₂ = coherenceRank W₁ at hq
      have hfin' : Module.finrank (ZMod 2) (wiringSubspace W₁) <
          Module.finrank (ZMod 2) (wiringSubspace W₂) := lt_of_le_of_ne hdim_le (fun e => hfin e.symm)
      have hlt : centerBits W₁ < centerBits W₂ := by omega
      refine ⟨hq, hlt, ?_⟩
      rw [hidx]
      have hdiff : Module.finrank (ZMod 2) (wiringSubspace W₂) -
          Module.finrank (ZMod 2) (wiringSubspace W₁) = centerBits W₂ - centerBits W₁ := by omega
      rw [hdiff]
    · rintro ⟨hq, hlt, _⟩
      have hfin : Module.finrank (ZMod 2) (wiringSubspace W₂) ≠
          Module.finrank (ZMod 2) (wiringSubspace W₁) := by omega
      dsimp only [classifyWiringChange]
      rw [hsup]
      simp [hfin, show quantumDim (wiringSubspace W₂) = quantumDim (wiringSubspace W₁) from hq]
  · constructor
    · intro hcl
      dsimp only [classifyWiringChange] at hcl
      rw [hsup] at hcl
      split_ifs at hcl with hfin hq
      have hq' : coherenceRank W₁ ≠ coherenceRank W₂ := fun e => hq e.symm
      have hlt : coherenceRank W₁ < coherenceRank W₂ := lt_of_le_of_ne hcoh_le hq'
      have hev1 : Even (coherenceRank W₁) := even_quantumDim (wiringSubspace W₁)
      have hev2 : Even (coherenceRank W₂) := even_quantumDim (wiringSubspace W₂)
      rcases hev1 with ⟨k1, hk1⟩
      rcases hev2 with ⟨k2, hk2⟩
      have h2 : 2 ≤ coherenceRank W₂ - coherenceRank W₁ := by omega
      have hdim_lt : Module.finrank (ZMod 2) (wiringSubspace W₁) <
          Module.finrank (ZMod 2) (wiringSubspace W₂) :=
        lt_of_le_of_ne hdim_le (fun e => hfin e.symm)
      have hpos : 0 < Module.finrank (ZMod 2) (wiringSubspace W₂) -
          Module.finrank (ZMod 2) (wiringSubspace W₁) := Nat.sub_pos_of_lt hdim_lt
      have h1 : (1 : ℝ) < completeIndex (wiringAlgebra F W₂) (condExp F (wiringSubspace W₁)) := by
        rw [hidx]
        exact one_lt_pow₀ (by norm_num : (1 : ℝ) < 2) hpos.ne'
      exact ⟨hlt, h2, h1⟩
    · rintro ⟨hlt, _, _⟩
      have hq' : coherenceRank W₂ ≠ coherenceRank W₁ := hlt.ne'
      have hdim_lt : Module.finrank (ZMod 2) (wiringSubspace W₁) <
          Module.finrank (ZMod 2) (wiringSubspace W₂) := by
        rcases lt_or_eq_of_le hdim_le with hdl | hde
        · exact hdl
        · exfalso
          have heq : wiringSubspace W₁ = wiringSubspace W₂ :=
            Submodule.eq_of_le_of_finrank_eq h hde
          unfold coherenceRank at hlt
          rw [heq] at hlt
          exact lt_irrefl _ hlt
      dsimp only [classifyWiringChange]
      rw [hsup]
      simp [hdim_lt.ne', show quantumDim (wiringSubspace W₂) ≠ quantumDim (wiringSubspace W₁) from hq']

theorem wiring_add_cost_eq_relative {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (W₁ W₂ : Wiring d) :
    completeIndex (wiringAlgebra F (W₁.union W₂)) (condExp F (wiringSubspace W₁)) =
      completeIndex (wiringAlgebra F W₂)
        (condExp F (wiringSubspace W₁ ⊓ wiringSubspace W₂ : WordSubspace d)) := by
  unfold wiringAlgebra
  rw [wiringSubspace_union, clifford_completeIndex_eq F hF le_sup_left,
    clifford_completeIndex_eq F hF inf_le_right]
  have hmod := Submodule.finrank_sup_add_finrank_inf_eq (wiringSubspace W₁) (wiringSubspace W₂)
  congr 1
  omega

theorem wiring_add_cost_le {d : Nat} {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (W₁ W₂ : Wiring d) :
    completeIndex (wiringAlgebra F (W₁.union W₂)) (condExp F (wiringSubspace W₁)) ≤
      completeIndex (wiringAlgebra F W₂) (condExp F (⊥ : WordSubspace d)) := by
  rw [wiring_add_cost_eq_relative F hF W₁ W₂]
  have h1 : completeIndex (wiringAlgebra F W₂)
        (condExp F (wiringSubspace W₁ ⊓ wiringSubspace W₂ : WordSubspace d)) =
      (2 : ℝ) ^ (Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (wiringSubspace W₁ ⊓ wiringSubspace W₂ : WordSubspace d)) :=
    clifford_completeIndex_eq F hF inf_le_right
  have h2 : completeIndex (wiringAlgebra F W₂) (condExp F (⊥ : WordSubspace d)) =
      (2 : ℝ) ^ (Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (⊥ : WordSubspace d)) :=
    clifford_completeIndex_eq F hF bot_le
  rw [h1, h2]
  have hexp : Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (wiringSubspace W₁ ⊓ wiringSubspace W₂ : WordSubspace d) ≤
      Module.finrank (ZMod 2) (wiringSubspace W₂) -
        Module.finrank (ZMod 2) (⊥ : WordSubspace d) := by
    simp only [finrank_bot, Nat.sub_zero]
    exact Nat.sub_le _ _
  exact pow_le_pow_right₀ (by norm_num : (1 : ℝ) ≤ 2) hexp

/-! ## Concrete native wiring examples -/

section Examples

private theorem zmod2_eq_zero_or_one (a : ZMod 2) : a = 0 ∨ a = 1 := by
  revert a
  decide

private theorem finrank_span_pair_of_ne {d : Nat} {u v : WordSpace d}
    (hli : ∀ a b : ZMod 2, a • u + b • v = 0 → a = 0 ∧ b = 0) :
    Module.finrank (ZMod 2) (Submodule.span (ZMod 2) ({u, v} : Set (WordSpace d))) = 2 := by
  let f : Fin 2 → WordSpace d := ![u, v]
  have hrange : Set.range f = ({u, v} : Set (WordSpace d)) := by
    ext x
    simp [f]
    tauto
  have hf : LinearIndependent (ZMod 2) f := by
    rw [Fintype.linearIndependent_iff]
    intro g hg i
    have hsum : g 0 • u + g 1 • v = 0 := by
      simpa [f, Fin.sum_univ_two] using hg
    have ⟨h0, h1⟩ := hli (g 0) (g 1) hsum
    fin_cases i <;> assumption
  rw [← hrange, finrank_span_eq_card hf, Fintype.card_fin]

private def maskE0 : Mask 2 := singletonMask 0
private def maskE1 : Mask 2 := singletonMask 1
private def maskE01 : Mask 2 := xorMask maskE0 maskE1

private def wE0 : Wiring 2 := ⟨{maskE0}⟩
private def wE0E1 : Wiring 2 := ⟨{maskE0, maskE1}⟩
private def wE0E1E01 : Wiring 2 := ⟨{maskE0, maskE1, maskE01}⟩

private theorem vecE0_ne_zero : maskToVec maskE0 ≠ 0 := by decide

private theorem comm_e0_e1 :
    commForm 2 (maskToVec maskE0) (maskToVec maskE1) = 1 := by decide

private theorem comm_e0_e0 :
    commForm 2 (maskToVec maskE0) (maskToVec maskE0) = 0 := commForm_self _

private theorem comm_e1_e1 :
    commForm 2 (maskToVec maskE1) (maskToVec maskE1) = 0 := commForm_self _

private theorem pair_e0_e1_li :
    ∀ a b : ZMod 2, a • maskToVec maskE0 + b • maskToVec maskE1 = 0 → a = 0 ∧ b = 0 := by
  intro a b h
  have h1 := congrArg (commForm 2 (maskToVec maskE0)) h
  simp only [map_add, map_smul, map_zero, smul_eq_mul, comm_e0_e0, comm_e0_e1, mul_zero, mul_one,
    zero_add] at h1
  have h2 := congrArg (commForm 2 (maskToVec maskE1)) h
  simp only [map_add, map_smul, map_zero, smul_eq_mul, comm_e1_e1, mul_zero, add_zero] at h2
  rw [commForm_symm (maskToVec maskE1) (maskToVec maskE0), comm_e0_e1, mul_one] at h2
  exact ⟨h2, h1⟩

private theorem wE0_subspace_eq :
    wiringSubspace wE0 = Submodule.span (ZMod 2) ({maskToVec maskE0} : Set (WordSpace 2)) := by
  simp [wiringSubspace, wE0]

private theorem wE0E1_subspace_eq :
    wiringSubspace wE0E1 =
      Submodule.span (ZMod 2) ({maskToVec maskE0, maskToVec maskE1} : Set (WordSpace 2)) := by
  simp [wiringSubspace, wE0E1, Set.image_insert_eq]

private theorem wE0_sub_wE0E1 : wiringSubspace wE0 ≤ wiringSubspace wE0E1 := by
  rw [wE0_subspace_eq, wE0E1_subspace_eq]
  exact Submodule.span_mono (by simp)

private theorem wE0_radical_eq : wordRadical (wiringSubspace wE0) = wiringSubspace wE0 := by
  apply le_antisymm (wordRadical_le _)
  intro u hu
  rw [mem_wordRadical_iff]
  refine ⟨hu, fun v hv => ?_⟩
  rw [wE0_subspace_eq, Submodule.mem_span_singleton] at hu hv
  rcases hu with ⟨a, rfl⟩
  rcases hv with ⟨b, rfl⟩
  simp [comm_e0_e0]

private theorem wE0E1_radical_eq_bot : wordRadical (wiringSubspace wE0E1) = ⊥ := by
  rw [eq_bot_iff]
  intro u hu
  rw [mem_wordRadical_iff] at hu
  rcases hu with ⟨hu_mem, hu_orth⟩
  rw [wE0E1_subspace_eq, Submodule.mem_span_pair] at hu_mem
  rcases hu_mem with ⟨a, b, rfl⟩
  have h0 : maskToVec maskE0 ∈ wiringSubspace wE0E1 := by
    rw [wE0E1_subspace_eq]; exact Submodule.subset_span (by simp)
  have h1 : maskToVec maskE1 ∈ wiringSubspace wE0E1 := by
    rw [wE0E1_subspace_eq]; exact Submodule.subset_span (by simp)
  have hb := hu_orth _ h0
  have ha := hu_orth _ h1
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    comm_e0_e0, mul_zero, zero_add] at hb
  rw [commForm_symm (maskToVec maskE1) (maskToVec maskE0), comm_e0_e1] at hb
  simp only [mul_one] at hb
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    comm_e0_e1, comm_e1_e1, mul_one, mul_zero, add_zero] at ha
  subst ha hb
  simp

theorem example_create_coherence {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData 2 ι) (hF : WordTraceless F) :
    centerBits wE0 = 1 ∧ centerBits wE0E1 = 0 ∧
      coherenceRank wE0 = 0 ∧ coherenceRank wE0E1 = 2 ∧
      classifyWiringChange wE0 wE0E1 = .createsCoherence ∧
      completeIndex (wiringAlgebra F wE0E1) (condExp F (wiringSubspace wE0)) = 2 := by
  have hdim0 : Module.finrank (ZMod 2) (wiringSubspace wE0) = 1 := by
    rw [wE0_subspace_eq]
    exact finrank_span_singleton vecE0_ne_zero
  have hdim1 : Module.finrank (ZMod 2) (wiringSubspace wE0E1) = 2 := by
    rw [wE0E1_subspace_eq]
    exact finrank_span_pair_of_ne pair_e0_e1_li
  have hc0 : centerBits wE0 = 1 := by
    unfold centerBits
    rw [wE0_radical_eq, hdim0]
  have hc1 : centerBits wE0E1 = 0 := by
    unfold centerBits
    rw [wE0E1_radical_eq_bot, finrank_bot]
  have hq0 : coherenceRank wE0 = 0 := by
    have := wiring_dim_split wE0
    omega
  have hq1 : coherenceRank wE0E1 = 2 := by
    have := wiring_dim_split wE0E1
    omega
  have htr := (wiring_change_trichotomy F hF wE0_sub_wE0E1).2.2
  have hcl : classifyWiringChange wE0 wE0E1 = .createsCoherence :=
    htr.mpr ⟨by omega, by omega, by
      rw [wiring_information_cost F hF wE0_sub_wE0E1, hdim1, hdim0]
      norm_num⟩
  have hidx : completeIndex (wiringAlgebra F wE0E1) (condExp F (wiringSubspace wE0)) = 2 := by
    rw [wiring_information_cost F hF wE0_sub_wE0E1, hdim1, hdim0]
    norm_num
  exact ⟨hc0, hc1, hq0, hq1, hcl, hidx⟩

private def maskB01 : Mask 4 := xorMask (singletonMask 0) (singletonMask 1)
private def maskB23 : Mask 4 := xorMask (singletonMask 2) (singletonMask 3)
private def wB01 : Wiring 4 := ⟨{maskB01}⟩
private def wB01B23 : Wiring 4 := ⟨{maskB01, maskB23}⟩

private theorem vecB01_ne_zero : maskToVec maskB01 ≠ 0 := by decide
private theorem comm_b01_b23 : commForm 4 (maskToVec maskB01) (maskToVec maskB23) = 0 := by decide

private theorem pair_b01_b23_li :
    ∀ a b : ZMod 2, a • maskToVec maskB01 + b • maskToVec maskB23 = 0 → a = 0 ∧ b = 0 := by
  intro a b h
  rcases zmod2_eq_zero_or_one a with rfl | rfl <;>
    rcases zmod2_eq_zero_or_one b with rfl | rfl
  · exact ⟨rfl, rfl⟩
  · exfalso; revert h; decide
  · exfalso; revert h; decide
  · exfalso; revert h; decide

private theorem wB01_subspace_eq :
    wiringSubspace wB01 = Submodule.span (ZMod 2) ({maskToVec maskB01} : Set (WordSpace 4)) := by
  simp [wiringSubspace, wB01]

private theorem wB01B23_subspace_eq :
    wiringSubspace wB01B23 =
      Submodule.span (ZMod 2) ({maskToVec maskB01, maskToVec maskB23} : Set (WordSpace 4)) := by
  simp [wiringSubspace, wB01B23, Set.image_insert_eq]

private theorem wB01_sub_wB01B23 : wiringSubspace wB01 ≤ wiringSubspace wB01B23 := by
  rw [wB01_subspace_eq, wB01B23_subspace_eq]
  exact Submodule.span_mono (by simp)

private theorem wB01_radical_eq : wordRadical (wiringSubspace wB01) = wiringSubspace wB01 := by
  apply le_antisymm (wordRadical_le _)
  intro u hu
  rw [mem_wordRadical_iff]
  refine ⟨hu, fun v hv => ?_⟩
  rw [wB01_subspace_eq, Submodule.mem_span_singleton] at hu hv
  rcases hu with ⟨a, rfl⟩
  rcases hv with ⟨b, rfl⟩
  simp [commForm_self]

private theorem wB01B23_radical_eq :
    wordRadical (wiringSubspace wB01B23) = wiringSubspace wB01B23 := by
  apply le_antisymm (wordRadical_le _)
  intro u hu
  rw [mem_wordRadical_iff]
  refine ⟨hu, fun v hv => ?_⟩
  rw [wB01B23_subspace_eq, Submodule.mem_span_pair] at hu hv
  rcases hu with ⟨a, b, rfl⟩
  rcases hv with ⟨c, d, rfl⟩
  have hsymm : commForm 4 (maskToVec maskB23) (maskToVec maskB01) = 0 := by
    rw [commForm_symm, comm_b01_b23]
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    commForm_self, comm_b01_b23, hsymm, mul_zero, add_zero]

theorem example_purely_classical {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData 4 ι) (hF : WordTraceless F) :
    centerBits wB01 = 1 ∧ centerBits wB01B23 = 2 ∧
      coherenceRank wB01 = 0 ∧ coherenceRank wB01B23 = 0 ∧
      classifyWiringChange wB01 wB01B23 = .purelyClassical ∧
      completeIndex (wiringAlgebra F wB01B23) (condExp F (wiringSubspace wB01)) = 2 := by
  have hdim0 : Module.finrank (ZMod 2) (wiringSubspace wB01) = 1 := by
    rw [wB01_subspace_eq]
    exact finrank_span_singleton vecB01_ne_zero
  have hdim1 : Module.finrank (ZMod 2) (wiringSubspace wB01B23) = 2 := by
    rw [wB01B23_subspace_eq]
    exact finrank_span_pair_of_ne pair_b01_b23_li
  have hc0 : centerBits wB01 = 1 := by
    unfold centerBits
    rw [wB01_radical_eq, hdim0]
  have hc1 : centerBits wB01B23 = 2 := by
    unfold centerBits
    rw [wB01B23_radical_eq, hdim1]
  have hq0 : coherenceRank wB01 = 0 := by
    have := wiring_dim_split wB01
    omega
  have hq1 : coherenceRank wB01B23 = 0 := by
    have := wiring_dim_split wB01B23
    omega
  have htr := (wiring_change_trichotomy F hF wB01_sub_wB01B23).2.1
  have hidx : completeIndex (wiringAlgebra F wB01B23) (condExp F (wiringSubspace wB01)) = 2 := by
    rw [wiring_information_cost F hF wB01_sub_wB01B23, hdim1, hdim0]
    norm_num
  have hcl : classifyWiringChange wB01 wB01B23 = .purelyClassical :=
    htr.mpr ⟨by omega, by omega, by rw [hidx, hc1, hc0]; norm_num⟩
  exact ⟨hc0, hc1, hq0, hq1, hcl, hidx⟩

private theorem wE0E1_eq_wE0E1E01 : wiringSubspace wE0E1 = wiringSubspace wE0E1E01 := by
  apply le_antisymm
  · simp only [wiringSubspace]
    exact Submodule.span_mono (Set.image_mono (by intro x hx; simp [wE0E1, wE0E1E01] at hx ⊢; tauto))
  · simp only [wiringSubspace, wE0E1E01, wE0E1, Finset.coe_insert, Finset.coe_singleton,
      Set.image_insert_eq, Set.image_singleton, Submodule.span_le, Set.insert_subset_iff,
      Set.singleton_subset_iff]
    refine ⟨Submodule.subset_span (by simp), Submodule.subset_span (by simp), ?_⟩
    have hsum : maskToVec maskE01 = maskToVec maskE0 + maskToVec maskE1 := by
      simp [maskE01]
    rw [hsum]
    exact Submodule.add_mem _ (Submodule.subset_span (by simp)) (Submodule.subset_span (by simp))

theorem example_no_new_info {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData 2 ι) (hF : WordTraceless F) :
    centerBits wE0E1 = 0 ∧ centerBits wE0E1E01 = 0 ∧
      coherenceRank wE0E1 = 2 ∧ coherenceRank wE0E1E01 = 2 ∧
      classifyWiringChange wE0E1 wE0E1E01 = .noNewInfo ∧
      completeIndex (wiringAlgebra F wE0E1E01) (condExp F (wiringSubspace wE0E1)) = 1 := by
  have hsub : wiringSubspace wE0E1 ≤ wiringSubspace wE0E1E01 := wE0E1_eq_wE0E1E01.le
  have hdim1 : Module.finrank (ZMod 2) (wiringSubspace wE0E1) = 2 := by
    rw [wE0E1_subspace_eq]
    exact finrank_span_pair_of_ne pair_e0_e1_li
  have hc1 : centerBits wE0E1 = 0 := by
    unfold centerBits
    rw [wE0E1_radical_eq_bot, finrank_bot]
  have hc2 : centerBits wE0E1E01 = 0 := by
    unfold centerBits
    rw [← wE0E1_eq_wE0E1E01, wE0E1_radical_eq_bot, finrank_bot]
  have hq1 : coherenceRank wE0E1 = 2 := by
    have := wiring_dim_split wE0E1
    omega
  have hq2 : coherenceRank wE0E1E01 = 2 := by
    unfold coherenceRank
    rw [← wE0E1_eq_wE0E1E01]
    exact hq1
  have hcl : classifyWiringChange wE0E1 wE0E1E01 = .noNewInfo :=
    ((wiring_change_trichotomy F hF hsub).1).mpr ⟨wE0E1_eq_wE0E1E01,
      (clifford_completeIndex_eq_one_iff F hF hsub).mpr wE0E1_eq_wE0E1E01⟩
  have hidx : completeIndex (wiringAlgebra F wE0E1E01) (condExp F (wiringSubspace wE0E1)) = 1 :=
    (clifford_completeIndex_eq_one_iff F hF hsub).mpr wE0E1_eq_wE0E1E01
  exact ⟨hc1, hc2, hq1, hq2, hcl, hidx⟩

end Examples

end
end Obelisk.Substrate.WiringInformation
