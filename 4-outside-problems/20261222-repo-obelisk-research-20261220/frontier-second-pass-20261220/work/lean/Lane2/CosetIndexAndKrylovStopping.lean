import Comp13_MaximalUnifiedGeneralization
import ChromaticCutBlindness
import UniversalEvenDegSelfCalibration

set_option autoImplicit false
set_option maxHeartbeats 800000

namespace Lane2.CosetIndexAndKrylovStopping

open scoped Classical

/-!
# Finite Subgroup Double-Coset / Product-Set Index (`T09`) & Krylov / Hankel Stopping (`T06`)

Via the Obelisk compulsory-distinction and fiber-quotient algorithm
(`Obelisk.recovery_iff_constant_on_fibres` / `Comp13.universal_recovery_iff` /
`Comp13.universal_modular_subspace_law`):
1. **`T09` (`IndexTheorem.md`)**: Proves the Finite Subgroup Product-Set Cardinality Law
   (`|H * K| * |H ⊓ K| = |H| * |K|`), the Sensor-Join Index Deficit
   (`|H * K| ≤ |H ⊔ K|` with equality iff `H * K = K * H`), the Greatest Common Coset Record
   theorem (`H ⊔ K` via `Obelisk.recovery_iff_constant_on_fibres`), and the exact two-stage
   averaging total-variation defect `(1 / 2) * ∑ g, |p_{HK}(g) - p_J(g)| = 1 - |H * K| / |H ⊔ K|`.
2. **`T06` (`Carrier.md`)**: Proves the Exact Linear Krylov / Hankel Dimension-Stopping Theorem
   over any field `k` and finite-dimensional vector space `V` (`t ≤ finrank V - finrank W_0`),
   instantiates multi-letter operator Krylov filtrations, and derives the `N = r + D - b`
   direct-sum Hankel horizon theorem (including the `r = 3, D = 16, b = 3 ⟹ N = 16` quantum
   four-level realization bound).
-/

/-! ## Section 1: Finite Subgroup Product-Set Cardinality Law & Sensor-Join Deficit (`T09`) -/

/-- Carrier of `H : Subgroup G` as a `Finset G`. -/
noncomputable def subgroupFinset {G : Type*} [Group G] [Fintype G] (H : Subgroup G) : Finset G :=
  Finset.univ.filter (fun g => g ∈ H)

/-- Pointwise product set `H * K = {h * k | h ∈ H, k ∈ K}` as a `Finset G`. -/
noncomputable def prodFinset {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) : Finset G :=
  Finset.univ.filter (fun g => ∃ h ∈ H, ∃ k ∈ K, h * k = g)

theorem mem_subgroupFinset {G : Type*} [Group G] [Fintype G] (H : Subgroup G) (g : G) :
    g ∈ subgroupFinset H ↔ g ∈ H := by
  simp [subgroupFinset]

theorem mem_prodFinset {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) (g : G) :
    g ∈ prodFinset H K ↔ ∃ h ∈ H, ∃ k ∈ K, h * k = g := by
  simp [prodFinset]

theorem subgroupFinset_card {G : Type*} [Group G] [Fintype G] (H : Subgroup G) :
    (subgroupFinset H).card = Fintype.card H := by
  have hbij : (subgroupFinset H).card = (Finset.univ : Finset H).card := by
    apply Finset.card_bij (fun g hg => (⟨g, (mem_subgroupFinset H g).mp hg⟩ : H))
    · intro _ _; exact Finset.mem_univ _
    · intro _ _ _ _ h; exact congrArg Subtype.val h
    · intro x _; exact ⟨x.val, (mem_subgroupFinset H x.val).mpr x.2, Subtype.ext rfl⟩
  simpa using hbij

theorem one_mem_prodFinset {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    (1 : G) ∈ prodFinset H K := by
  rw [mem_prodFinset]
  exact ⟨1, H.one_mem, 1, K.one_mem, mul_one 1⟩

theorem prodFinset_card_pos {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    0 < (prodFinset H K).card :=
  Finset.card_pos.mpr ⟨1, one_mem_prodFinset H K⟩

/-- Finite Subgroup Double-Coset / Product-Set Cardinality Law (`T09`):
    `|H * K| * |(H ⊓ K : Subgroup G)| = |H| * |K|`. -/
theorem subgroup_product_cardinality_law {G : Type*} [Group G] [Fintype G]
    (H K : Subgroup G) :
    (prodFinset H K).card * Fintype.card (H ⊓ K : Subgroup G) =
      Fintype.card H * Fintype.card K := by
  let fiber : G → Finset (H × K) :=
    fun g => Finset.univ.filter (fun p : H × K => p.1.val * p.2.val = g)
  have hfiber_card : ∀ g ∈ prodFinset H K,
      (fiber g).card = Fintype.card (H ⊓ K : Subgroup G) := by
    intro g hg
    obtain ⟨h₀, hh₀, k₀, hk₀, hmul₀⟩ := (mem_prodFinset H K g).mp hg
    symm
    rw [← Finset.card_univ]
    apply Finset.card_bij
      (fun (d : (H ⊓ K : Subgroup G)) _ =>
        ((⟨h₀ * d.val, H.mul_mem hh₀ d.2.1⟩ : H),
         (⟨d.val⁻¹ * k₀, K.mul_mem (K.inv_mem d.2.2) hk₀⟩ : K)))
    · intro d _
      simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and]
      calc (h₀ * d.val) * (d.val⁻¹ * k₀) = h₀ * k₀ := by group
        _ = g := hmul₀
    · intro d₁ _ d₂ _ heq
      have h1 : h₀ * d₁.val = h₀ * d₂.val := congrArg (fun p : H × K => p.1.val) heq
      exact Subtype.ext (mul_left_cancel h1)
    · intro p hp
      rcases p with ⟨h, k⟩
      simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and] at hp
      have hhk : h.val * k.val = h₀ * k₀ := hp.trans hmul₀.symm
      have hdH : h₀⁻¹ * h.val ∈ H := H.mul_mem (H.inv_mem hh₀) h.2
      have hd_eq : h₀⁻¹ * h.val = k₀ * k.val⁻¹ := by
        calc h₀⁻¹ * h.val = h₀⁻¹ * (h.val * k.val) * k.val⁻¹ := by group
          _ = h₀⁻¹ * (h₀ * k₀) * k.val⁻¹ := by rw [hhk]
          _ = k₀ * k.val⁻¹ := by group
      have hdK : h₀⁻¹ * h.val ∈ K := by
        rw [hd_eq]
        exact K.mul_mem hk₀ (K.inv_mem k.2)
      refine ⟨⟨h₀⁻¹ * h.val, ⟨hdH, hdK⟩⟩, Finset.mem_univ _, ?_⟩
      apply Prod.ext
      · apply Subtype.ext
        dsimp
        group
      · apply Subtype.ext
        dsimp
        calc (h₀⁻¹ * h.val)⁻¹ * k₀ = h.val⁻¹ * (h₀ * k₀) := by group
          _ = h.val⁻¹ * (h.val * k.val) := by rw [← hhk]
          _ = k.val := by group
  have hbi : (prodFinset H K).biUnion fiber = (Finset.univ : Finset (H × K)) := by
    ext p
    simp only [Finset.mem_biUnion, fiber, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact ⟨p.1.val * p.2.val, (mem_prodFinset H K _).mpr ⟨p.1.val, p.1.2, p.2.val, p.2.2, rfl⟩, rfl⟩
  have hdisj : ∀ g₁ ∈ prodFinset H K, ∀ g₂ ∈ prodFinset H K, g₁ ≠ g₂ →
      Disjoint (fiber g₁) (fiber g₂) := by
    intro g₁ _ g₂ _ hne
    rw [Finset.disjoint_left]
    intro p hp₁ hp₂
    simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and] at hp₁ hp₂
    exact hne (hp₁.symm.trans hp₂)
  calc (prodFinset H K).card * Fintype.card (H ⊓ K : Subgroup G)
      = ∑ _g ∈ prodFinset H K, Fintype.card (H ⊓ K : Subgroup G) := by simp
    _ = ∑ g ∈ prodFinset H K, (fiber g).card :=
        (Finset.sum_congr rfl (fun g hg => hfiber_card g hg)).symm
    _ = ((prodFinset H K).biUnion fiber).card := (Finset.card_biUnion hdisj).symm
    _ = (Finset.univ : Finset (H × K)).card := by rw [hbi]
    _ = Fintype.card H * Fintype.card K := by simp [Fintype.card_prod]

/-- Every element of `H * K` lies in the subgroup join `H ⊔ K`. -/
theorem prodFinset_subset_sup {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    prodFinset H K ⊆ subgroupFinset (H ⊔ K) := by
  intro g hg
  rw [mem_subgroupFinset]
  obtain ⟨h, hh, k, hk, rfl⟩ := (mem_prodFinset H K g).mp hg
  exact (H ⊔ K).mul_mem ((le_sup_left : H ≤ H ⊔ K) hh) ((le_sup_right : K ≤ H ⊔ K) hk)

theorem prodFinset_card_swap {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    (prodFinset H K).card = (prodFinset K H).card := by
  apply Finset.card_bij (fun g _ => g⁻¹)
  · intro g hg
    obtain ⟨h, hh, k, hk, rfl⟩ := (mem_prodFinset H K g).mp hg
    rw [mem_prodFinset]
    exact ⟨k⁻¹, K.inv_mem hk, h⁻¹, H.inv_mem hh, by group⟩
  · intro g₁ _ g₂ _ heq
    exact inv_injective heq
  · intro g hg
    obtain ⟨k, hk, h, hh, rfl⟩ := (mem_prodFinset K H g).mp hg
    refine ⟨(k * h)⁻¹, ?_, inv_inv (k * h)⟩
    rw [mem_prodFinset]
    exact ⟨h⁻¹, H.inv_mem hh, k⁻¹, K.inv_mem hk, by group⟩

/-- Sensor-Join Index Deficit Theorem (`T09`, `IndexTheorem.md` §2):
    `|H * K| ≤ |H ⊔ K|`, with equality `|H * K| = |H ⊔ K|` if and only if `H * K = K * H`. -/
theorem sensor_join_index_deficit {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    (prodFinset H K).card ≤ Fintype.card (H ⊔ K : Subgroup G) ∧
    ((prodFinset H K).card = Fintype.card (H ⊔ K : Subgroup G) ↔
      prodFinset H K = prodFinset K H) := by
  have hle : (prodFinset H K).card ≤ Fintype.card (H ⊔ K : Subgroup G) := by
    rw [← subgroupFinset_card (H ⊔ K)]
    exact Finset.card_le_card (prodFinset_subset_sup H K)
  refine ⟨hle, ?_⟩
  constructor
  · intro heq
    rw [← subgroupFinset_card (H ⊔ K)] at heq
    have hHK_eq : prodFinset H K = subgroupFinset (H ⊔ K) :=
      Finset.eq_of_subset_of_card_le (prodFinset_subset_sup H K) (le_of_eq heq.symm)
    have hKH_sub : prodFinset K H ⊆ subgroupFinset (H ⊔ K) := by
      have h1 := prodFinset_subset_sup K H
      rwa [sup_comm] at h1
    have hKH_card : (prodFinset K H).card = (subgroupFinset (H ⊔ K)).card := by
      rw [← prodFinset_card_swap H K, heq]
    have hKH_eq : prodFinset K H = subgroupFinset (H ⊔ K) :=
      Finset.eq_of_subset_of_card_le hKH_sub (le_of_eq hKH_card.symm)
    exact hHK_eq.trans hKH_eq.symm
  · intro hcomm
    let HKSub : Subgroup G :=
      { carrier := {g : G | g ∈ prodFinset H K}
        one_mem' := one_mem_prodFinset H K
        mul_mem' := by
          intro x y hx hy
          obtain ⟨h₁, hh₁, k₁, hk₁, rfl⟩ := (mem_prodFinset H K x).mp hx
          obtain ⟨h₂, hh₂, k₂, hk₂, rfl⟩ := (mem_prodFinset H K y).mp hy
          have hmid : k₁ * h₂ ∈ prodFinset K H :=
            (mem_prodFinset K H _).mpr ⟨k₁, hk₁, h₂, hh₂, rfl⟩
          rw [← hcomm] at hmid
          obtain ⟨h₃, hh₃, k₃, hk₃, h3⟩ := (mem_prodFinset H K _).mp hmid
          exact (mem_prodFinset H K _).mpr
            ⟨h₁ * h₃, H.mul_mem hh₁ hh₃, k₃ * k₂, K.mul_mem hk₃ hk₂, by
              calc (h₁ * h₃) * (k₃ * k₂) = h₁ * (h₃ * k₃) * k₂ := by group
                _ = h₁ * (k₁ * h₂) * k₂ := by rw [h3]
                _ = (h₁ * k₁) * (h₂ * k₂) := by group⟩
        inv_mem' := by
          intro x hx
          obtain ⟨h, hh, k, hk, rfl⟩ := (mem_prodFinset H K x).mp hx
          have hinv : (h * k)⁻¹ ∈ prodFinset K H :=
            (mem_prodFinset K H _).mpr ⟨k⁻¹, K.inv_mem hk, h⁻¹, H.inv_mem hh, by group⟩
          rwa [← hcomm] at hinv }
    have hH_le : H ≤ HKSub := fun h hh =>
      (mem_prodFinset H K h).mpr ⟨h, hh, 1, K.one_mem, mul_one h⟩
    have hK_le : K ≤ HKSub := fun k hk =>
      (mem_prodFinset H K k).mpr ⟨1, H.one_mem, k, hk, one_mul k⟩
    have hsup_le : H ⊔ K ≤ HKSub := sup_le hH_le hK_le
    have hsub2 : subgroupFinset (H ⊔ K) ⊆ prodFinset H K := fun g hg =>
      hsup_le ((mem_subgroupFinset (H ⊔ K) g).mp hg)
    have hEqSet : prodFinset H K = subgroupFinset (H ⊔ K) :=
      Finset.Subset.antisymm (prodFinset_subset_sup H K) hsub2
    rw [hEqSet, subgroupFinset_card]

/-- Cross-Multiplied Subgroup Join vs Modular Subspace Comparison (`IndexTheorem.md` §§2, 6):
    `|H| * |K| ≤ |H ⊔ K| * |H ⊓ K|`, with equality iff `H * K = K * H`
    (contrasting with `Comp13.universal_modular_subspace_law`, where linear subspaces always have
    zero additive deficit). -/
theorem subgroup_join_meet_product_deficit {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    Fintype.card H * Fintype.card K ≤
      Fintype.card (H ⊔ K : Subgroup G) * Fintype.card (H ⊓ K : Subgroup G) ∧
    (Fintype.card H * Fintype.card K =
      Fintype.card (H ⊔ K : Subgroup G) * Fintype.card (H ⊓ K : Subgroup G) ↔
      prodFinset H K = prodFinset K H) := by
  have hlaw := (subgroup_product_cardinality_law H K).symm
  obtain ⟨hle, hiff⟩ := sensor_join_index_deficit H K
  have hpos : 0 < Fintype.card (H ⊓ K : Subgroup G) := Fintype.card_pos
  refine ⟨?_, ?_⟩
  · rw [hlaw]
    exact Nat.mul_le_mul_right _ hle
  · rw [hlaw, Nat.mul_left_inj (Nat.ne_of_gt hpos)]
    exact hiff

/-- Obelisk Greatest Common Coset Record Theorem (`IndexTheorem.md` §1):
    Via `Obelisk.recovery_iff_constant_on_fibres`, a deterministic function `q : G → α` is
    simultaneously constant on right `H`-cosets (`y * x⁻¹ ∈ H`) and right `K`-cosets
    (`y * x⁻¹ ∈ K`) if and only if `q` is constant on right `(H ⊔ K)`-cosets. -/
theorem obelisk_greatest_common_coset_record_iff {G : Type*} [Group G] {α : Type}
    (H K : Subgroup G) (q : G → α) :
    ((∀ x y : G, y * x⁻¹ ∈ H → q x = q y) ∧ (∀ x y : G, y * x⁻¹ ∈ K → q x = q y)) ↔
      (∀ x y : G, y * x⁻¹ ∈ H ⊔ K → q x = q y) := by
  constructor
  · rintro ⟨hH, hK⟩
    let S : Subgroup G :=
      { carrier := {g : G | ∀ z : G, q (g * z) = q z}
        one_mem' := fun z => by simp
        mul_mem' := fun {a b} ha hb z => by rw [mul_assoc, ha (b * z), hb z]
        inv_mem' := fun {a} ha z => by
          have := ha (a⁻¹ * z)
          simpa [mul_assoc] using this.symm }
    have hHS : H ≤ S := fun h hh z => (hH z (h * z) (by simpa [mul_assoc] using hh)).symm
    have hKS : K ≤ S := fun k hk z => (hK z (k * z) (by simpa [mul_assoc] using hk)).symm
    have hsup : H ⊔ K ≤ S := sup_le hHS hKS
    intro x y hxy
    have hS : ∀ z : G, q ((y * x⁻¹) * z) = q z := hsup hxy
    have := hS x
    simpa [mul_assoc] using this.symm
  · intro hJ
    refine ⟨fun x y h => hJ x y ((le_sup_left : H ≤ H ⊔ K) h),
            fun x y h => hJ x y ((le_sup_right : K ≤ H ⊔ K) h)⟩

/-- Exact Two-Stage Averaging Total-Variation Defect over `ℚ` (`IndexTheorem.md` §2):
    `(1 / 2) * ∑ g : G, |p_{HK}(g) - p_J(g)| = 1 - |H * K| / |H ⊔ K|`. -/
theorem two_stage_averaging_tv_defect {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    let A := prodFinset H K
    let B := subgroupFinset (H ⊔ K)
    let pHK : G → ℚ := fun g => if g ∈ A then 1 / (A.card : ℚ) else 0
    let pJ : G → ℚ := fun g => if g ∈ B then 1 / (B.card : ℚ) else 0
    (1 / 2 : ℚ) * (∑ g : G, |pHK g - pJ g|) =
      1 - (A.card : ℚ) / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := by
  intro A B pHK pJ
  have hAB : A ⊆ B := prodFinset_subset_sup H K
  have hA_pos_nat : 0 < A.card := prodFinset_card_pos H K
  have hAB_le_nat : A.card ≤ B.card := Finset.card_le_card hAB
  have hB_pos_nat : 0 < B.card := lt_of_lt_of_le hA_pos_nat hAB_le_nat
  have hA_pos : (0 : ℚ) < (A.card : ℚ) := Nat.cast_pos.mpr hA_pos_nat
  have hB_pos : (0 : ℚ) < (B.card : ℚ) := Nat.cast_pos.mpr hB_pos_nat
  have hAB_le : (A.card : ℚ) ≤ (B.card : ℚ) := Nat.cast_le.mpr hAB_le_nat
  have hsplit_univ : ∑ g : G, |pHK g - pJ g| =
      (∑ g ∈ B, |pHK g - pJ g|) + ∑ g ∈ Finset.univ \ B, |pHK g - pJ g| := by
    rw [← Finset.sum_sdiff (Finset.subset_univ B), add_comm]
  have hout : ∑ g ∈ Finset.univ \ B, |pHK g - pJ g| = 0 := by
    apply Finset.sum_eq_zero
    intro g hg
    have hgnotB : g ∉ B := (Finset.mem_sdiff.mp hg).2
    have hgnotA : g ∉ A := fun h => hgnotB (hAB h)
    simp [pHK, pJ, hgnotA, hgnotB]
  have hsplit_B : ∑ g ∈ B, |pHK g - pJ g| =
      (∑ g ∈ A, |pHK g - pJ g|) + ∑ g ∈ B \ A, |pHK g - pJ g| := by
    rw [← Finset.sum_sdiff hAB, add_comm]
  have hinv_le : (1 : ℚ) / (B.card : ℚ) ≤ 1 / (A.card : ℚ) :=
    one_div_le_one_div_of_le hA_pos hAB_le
  have hinA : ∑ g ∈ A, |pHK g - pJ g| = 1 - (A.card : ℚ) / (B.card : ℚ) := by
    have hterm : ∀ g ∈ A, |pHK g - pJ g| = 1 / (A.card : ℚ) - 1 / (B.card : ℚ) := by
      intro g hg
      have hgB : g ∈ B := hAB hg
      simp only [pHK, pJ, hg, hgB, ↓reduceIte]
      exact abs_of_nonneg (sub_nonneg.mpr hinv_le)
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
    have hA_ne : (A.card : ℚ) ≠ 0 := ne_of_gt hA_pos
    have hB_ne : (B.card : ℚ) ≠ 0 := ne_of_gt hB_pos
    field_simp [hA_ne, hB_ne]
  have hinBA : ∑ g ∈ B \ A, |pHK g - pJ g| = 1 - (A.card : ℚ) / (B.card : ℚ) := by
    have hterm : ∀ g ∈ B \ A, |pHK g - pJ g| = 1 / (B.card : ℚ) := by
      intro g hg
      rcases Finset.mem_sdiff.mp hg with ⟨hgB, hgnotA⟩
      simp only [pHK, pJ, hgnotA, hgB, ↓reduceIte, zero_sub, abs_neg]
      exact abs_of_pos (one_div_pos.mpr hB_pos)
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
    have hcard_sdiff : ((B \ A).card : ℚ) = (B.card : ℚ) - (A.card : ℚ) := by
      have hnat : (B \ A).card + A.card = B.card := Finset.card_sdiff_add_card_eq_card hAB
      have hq : ((B \ A).card : ℚ) + (A.card : ℚ) = (B.card : ℚ) := by exact_mod_cast hnat
      linarith
    rw [hcard_sdiff]
    have hB_ne : (B.card : ℚ) ≠ 0 := ne_of_gt hB_pos
    field_simp [hB_ne]
  rw [hsplit_univ, hout, add_zero, hsplit_B, hinA, hinBA, subgroupFinset_card (H ⊔ K)]
  ring

/-! ## Section 2: Exact Linear Krylov / Hankel Dimension-Stopping & `r + D - b` Bound (`T06`) -/

/-- Exact Linear Krylov / Hankel Dimension-Stopping Theorem (`T06`, `Carrier.md` §3):
    Over any field `k` and finite-dimensional vector space `V`, any nested subspace filtration
    `W 0 ≤ W 1 ≤ ... ≤ V` where `W (t + 1) = W t` propagates (`∀ m, W (t + m) = W t`) stabilizes
    at some step `t ≤ finrank k V - finrank k (W 0)`, and hence is constant for all
    `s ≥ finrank k V - finrank k (W 0)`. -/
theorem krylov_filtration_dimension_stopping {k V : Type*}
    [Field k] [AddCommGroup V] [Module k V] [FiniteDimensional k V]
    (W : ℕ → Submodule k V)
    (hmono : ∀ t : ℕ, W t ≤ W (t + 1))
    (hstop : ∀ t : ℕ, W (t + 1) = W t → ∀ m : ℕ, W (t + m) = W t) :
    (∃ t ≤ Module.finrank k V - Module.finrank k (W 0),
      W (t + 1) = W t ∧ ∀ m : ℕ, W (t + m) = W t) ∧
    (∀ s : ℕ, Module.finrank k V - Module.finrank k (W 0) ≤ s →
      W s = W (Module.finrank k V - Module.finrank k (W 0))) := by
  let N := Module.finrank k V - Module.finrank k (W 0)
  have hstrict_growth : ∀ j : ℕ, (∀ t < j, W (t + 1) ≠ W t) →
      Module.finrank k (W 0) + j ≤ Module.finrank k (W j) := by
    intro j
    induction j with
    | zero => intro _; simp
    | succ j ih =>
      intro hne
      have hj := ih (fun t ht => hne t (Nat.lt_succ_of_lt ht))
      have hlt_sub : W j < W (j + 1) :=
        lt_of_le_of_ne (hmono j) (hne j (Nat.lt_succ_self j)).symm
      have hlt_dim : Module.finrank k (W j) < Module.finrank k (W (j + 1)) :=
        Submodule.finrank_lt_finrank_of_lt hlt_sub
      omega
  have hex : ∃ t ≤ N, W (t + 1) = W t := by
    by_contra hnone
    push Not at hnone
    have hgrow := hstrict_growth (N + 1) (fun t ht => hnone t (by omega))
    have hle0 : Module.finrank k (W 0) ≤ Module.finrank k V := Submodule.finrank_le (W 0)
    have hleN : Module.finrank k (W (N + 1)) ≤ Module.finrank k V :=
      Submodule.finrank_le (W (N + 1))
    omega
  obtain ⟨t, htN, htEq⟩ := hex
  refine ⟨⟨t, htN, htEq, hstop t htEq⟩, ?_⟩
  intro s hsN
  have hWN : W N = W t := by
    have : N = t + (N - t) := by omega
    rw [this]
    exact hstop t htEq (N - t)
  have hWs : W s = W t := by
    have : s = t + (s - t) := by omega
    rw [this]
    exact hstop t htEq (s - t)
  exact hWs.trans hWN.symm

/-- Multi-letter operator Krylov subspace filtration `W₀, W₁, ...` under `T : E → (V →ₗ[k] V)`. -/
def krylovFiltration {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) : ℕ → Submodule k V
  | 0 => W₀
  | t + 1 => krylovFiltration W₀ T t ⊔ ⨆ e : E, Submodule.map (T e) (krylovFiltration W₀ T t)

theorem krylovFiltration_mono {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) (t : ℕ) :
    krylovFiltration W₀ T t ≤ krylovFiltration W₀ T (t + 1) :=
  le_sup_left

theorem krylovFiltration_mono_le {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) {a b : ℕ} (hab : a ≤ b) :
    krylovFiltration W₀ T a ≤ krylovFiltration W₀ T b := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hab
  clear hab
  induction d with
  | zero => simp
  | succ d ih => exact ih.trans (krylovFiltration_mono W₀ T (a + d))

theorem krylovFiltration_propagate {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) (t : ℕ)
    (hEq : krylovFiltration W₀ T (t + 1) = krylovFiltration W₀ T t) :
    ∀ m : ℕ, krylovFiltration W₀ T (t + m) = krylovFiltration W₀ T t
  | 0 => rfl
  | m + 1 => by
    have ihm := krylovFiltration_propagate W₀ T t hEq m
    change krylovFiltration W₀ T (t + m + 1) = krylovFiltration W₀ T t
    simp only [krylovFiltration, ihm]
    exact hEq

/-- Left-to-right word action `evalWord T [e₁, ..., eₙ] x = T eₙ (... (T e₁ x))` (`Carrier.md` §1). -/
def evalWord {k V E : Type*} [Semiring k] [AddCommMonoid V] [Module k V]
    (T : E → (V →ₗ[k] V)) (w : List E) (x : V) : V :=
  w.foldl (fun v e => T e v) x

theorem evalWord_append_singleton {k V E : Type*} [Semiring k] [AddCommMonoid V] [Module k V]
    (T : E → (V →ₗ[k] V)) (w : List E) (e : E) (x : V) :
    evalWord T (w ++ [e]) x = T e (evalWord T w x) := by
  simp [evalWord]

private theorem evalWord_rev_mem_krylov {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) :
    ∀ (u : List E) {x : V}, x ∈ W₀ → evalWord T u.reverse x ∈ krylovFiltration W₀ T u.length
  | [], _, hx => by simpa [evalWord, krylovFiltration] using hx
  | e :: es, x, hx => by
    simp only [List.reverse_cons, evalWord_append_singleton, List.length_cons]
    have ih := evalWord_rev_mem_krylov W₀ T es hx
    have hmap : T e (evalWord T es.reverse x) ∈
        Submodule.map (T e) (krylovFiltration W₀ T es.length) :=
      Submodule.mem_map_of_mem ih
    have hle : Submodule.map (T e) (krylovFiltration W₀ T es.length) ≤
        krylovFiltration W₀ T (es.length + 1) :=
      le_iSup (fun e' : E => Submodule.map (T e') (krylovFiltration W₀ T es.length)) e |>.trans le_sup_right
    exact hle hmap

theorem evalWord_mem_krylovFiltration {k V E : Type*} [Field k] [AddCommGroup V] [Module k V]
    (W₀ : Submodule k V) (T : E → (V →ₗ[k] V)) (w : List E) {x : V} (hx : x ∈ W₀) :
    evalWord T w x ∈ krylovFiltration W₀ T w.length := by
  have h := evalWord_rev_mem_krylov W₀ T w.reverse hx
  simpa [List.reverse_reverse, List.length_reverse] using h

private theorem krylovFiltration_le_word_span {k V E I : Type*}
    [Field k] [AddCommGroup V] [Module k V]
    (T : E → (V →ₗ[k] V)) (g : I → V) :
    ∀ m : ℕ,
      krylovFiltration (Submodule.span k (Set.range g)) T m ≤
        Submodule.span k {z : V | ∃ i : I, ∃ w : List E, w.length ≤ m ∧ z = evalWord T w (g i)}
  | 0 => by
    apply Submodule.span_le.mpr
    rintro z ⟨i, rfl⟩
    exact Submodule.subset_span ⟨i, [], le_refl 0, rfl⟩
  | m + 1 => by
    let S₁ := Submodule.span k
      {z : V | ∃ i : I, ∃ w : List E, w.length ≤ m + 1 ∧ z = evalWord T w (g i)}
    have ih := krylovFiltration_le_word_span T g m
    apply sup_le
    · refine ih.trans (Submodule.span_mono ?_)
      rintro z ⟨i, w, hlen, rfl⟩
      exact ⟨i, w, by omega, rfl⟩
    · apply iSup_le
      intro e
      rw [Submodule.map_le_iff_le_comap]
      refine ih.trans ?_
      rw [Submodule.span_le]
      rintro z ⟨i, w, hlen, rfl⟩
      change T e (evalWord T w (g i)) ∈ S₁
      rw [← evalWord_append_singleton]
      exact Submodule.subset_span ⟨i, w ++ [e], by simp; omega, rfl⟩

/-- Exact `r + D - b` Direct-Sum Hankel Stopping Theorem (`T06`, `Carrier.md` §3):
    For a target system `(V₁, L, l, p)` of dimension `r = finrank V₁` with initial start span
    dimension `b = finrank (span (range p))`, and a candidate model `(V₂, A, q, s)` of dimension
    `D = finrank V₂`, agreement on all words of length `≤ r + D - b` is **necessary and sufficient**
    for agreement on ALL words of ALL finite lengths forever. -/
theorem hankel_r_plus_D_minus_b_stopping {k V₁ V₂ I E : Type*}
    [Field k]
    [AddCommGroup V₁] [Module k V₁] [FiniteDimensional k V₁]
    [AddCommGroup V₂] [Module k V₂] [FiniteDimensional k V₂]
    (L : E → (V₁ →ₗ[k] V₁)) (l : V₁ →ₗ[k] k) (p : I → V₁)
    (A : E → (V₂ →ₗ[k] V₂)) (q : V₂ →ₗ[k] k) (s : I → V₂) :
    let r := Module.finrank k V₁
    let D := Module.finrank k V₂
    let b := Module.finrank k (Submodule.span k (Set.range p))
    (∀ i : I, ∀ w : List E, w.length ≤ r + D - b →
      l (evalWord L w (p i)) = q (evalWord A w (s i))) ↔
    (∀ i : I, ∀ w : List E,
      l (evalWord L w (p i)) = q (evalWord A w (s i))) := by
  intro r D b
  constructor
  · intro hshort i w
    let T : E → (V₁ × V₂ →ₗ[k] V₁ × V₂) := fun e => (L e).prodMap (A e)
    let δ : V₁ × V₂ →ₗ[k] k :=
      l.comp (LinearMap.fst k V₁ V₂) - q.comp (LinearMap.snd k V₁ V₂)
    let start : I → V₁ × V₂ := fun j => (p j, s j)
    let U₀ : Submodule k (V₁ × V₂) := Submodule.span k (Set.range start)
    have heval_prod : ∀ (u : List E) (x₁ : V₁) (x₂ : V₂),
        evalWord T u (x₁, x₂) = (evalWord L u x₁, evalWord A u x₂) := by
      intro u
      induction u with
      | nil => intro x₁ x₂; rfl
      | cons e es ih =>
        intro x₁ x₂
        exact ih (L e x₁) (A e x₂)
    have hB_le : Submodule.span k (Set.range p) ≤
        Submodule.map (LinearMap.fst k V₁ V₂) U₀ := by
      apply Submodule.span_le.mpr
      rintro x ⟨j, rfl⟩
      exact ⟨(p j, s j), Submodule.subset_span ⟨j, rfl⟩, rfl⟩
    have hb_le_U₀ : b ≤ Module.finrank k U₀ := by
      calc b ≤ Module.finrank k (Submodule.map (LinearMap.fst k V₁ V₂) U₀) :=
            Submodule.finrank_mono hB_le
        _ ≤ Module.finrank k U₀ := Submodule.finrank_map_le (LinearMap.fst k V₁ V₂) U₀
    have hdim_prod : Module.finrank k (V₁ × V₂) = r + D := Module.finrank_prod
    let N₀ := Module.finrank k (V₁ × V₂) - Module.finrank k U₀
    have hN₀_le : N₀ ≤ r + D - b := by omega
    have hstab := (krylov_filtration_dimension_stopping
      (krylovFiltration U₀ T) (krylovFiltration_mono U₀ T) (krylovFiltration_propagate U₀ T)).2
    have hUN₀_ker : krylovFiltration U₀ T N₀ ≤ LinearMap.ker δ := by
      refine (krylovFiltration_le_word_span T start N₀).trans ?_
      rw [Submodule.span_le]
      rintro z ⟨j, u, hlen, rfl⟩
      change δ (evalWord T u (p j, s j)) = 0
      rw [heval_prod]
      simp only [δ, LinearMap.sub_apply, LinearMap.comp_apply, LinearMap.fst_apply,
        LinearMap.snd_apply, sub_eq_zero]
      exact hshort j u (hlen.trans hN₀_le)
    have hmem_w : evalWord T w (p i, s i) ∈ krylovFiltration U₀ T w.length :=
      evalWord_mem_krylovFiltration U₀ T w (Submodule.subset_span ⟨i, rfl⟩)
    have hmem_N₀ : evalWord T w (p i, s i) ∈ krylovFiltration U₀ T N₀ := by
      by_cases hle : w.length ≤ N₀
      · exact krylovFiltration_mono_le U₀ T hle hmem_w
      · have hge : N₀ ≤ w.length := by omega
        rwa [hstab w.length hge] at hmem_w
    have hzero : δ (evalWord T w (p i, s i)) = 0 := hUN₀_ker hmem_N₀
    rw [heval_prod] at hzero
    simpa [δ, sub_eq_zero] using hzero
  · intro hall i w _
    exact hall i w

/-- Concrete Quantum 4-Level Rank-3 Full-Start Horizon (`Carrier.md` §3):
    For a rank-3 target (`r = 3`) whose starts span all 3 dimensions (`b = 3`) against a 4-level
    quantum operator space (`D = 4^2 = 16`), agreement through word length `16` (`3 + 16 - 3 = 16`)
    guarantees agreement forever. -/
theorem quantum_four_level_rank_three_horizon_16 :
    3 + 4 ^ 2 - 3 = 16 := by
  decide

/-! ## Section 3: Three-Definition Complete-Index Equivalence (`CANON.md` §1, `IndexTheorem.md` §3),
    Non-Abelian `S_3` Inhabitant, & Exact `T06` `r + D - b` Horizon Sharpness Witness -/

/-- Definition 1 of Complete Index (`CANON.md:26`): combinatorial subgroup cardinality ratio `|H| / |D|`. -/
noncomputable def cosetRatioIndex {G : Type*} [Group G] [Fintype G] (D H : Subgroup G) : ℚ :=
  (Fintype.card H : ℚ) / (Fintype.card D : ℚ)

/-- Normalized left-`H` averaging expectation `(E_H f)(x) = |H|⁻¹ ∑_{h ∈ H} f(h * x)`. -/
noncomputable def avgH {G : Type*} [Group G] [Fintype G]
    (H : Subgroup G) (f : G → ℚ) (x : G) : ℚ :=
  (1 / (Fintype.card H : ℚ)) * ∑ h ∈ subgroupFinset H, f (h * x)

/-- Indicator projection `e_D` of subgroup `D`. -/
noncomputable def indSubgroup {G : Type*} [Group G] (D : Subgroup G) (g : G) : ℚ :=
  if g ∈ D then 1 else 0

/-- Definition 2 of Complete Index (`CANON.md:26`): reciprocal of `H`-averaged diagonal `D`-projection at `1`. -/
noncomputable def diagReturnReciprocalIndex {G : Type*} [Group G] [Fintype G]
    (D H : Subgroup G) : ℚ :=
  (avgH H (indSubgroup D) 1)⁻¹

/-- Three-Definition Complete-Index Equivalence & Four-Subgroup Excess Index Identity
    (`CANON.md:26` & `IndexTheorem.md` §3):
    For any `D ≤ H` in a finite group `G`:
    1. Combinatorial ratio `cosetRatioIndex D H` equals `diagReturnReciprocalIndex D H`,
    2. `cosetRatioIndex D H` dominates every nonnegative `D`-left-invariant observable `f : G → ℚ`,
    3. `cosetRatioIndex D H` is the LEAST constant `lam : ℚ` with that domination property,
    4. Applied to `(H, K, D = H ⊓ K, J = H ⊔ K)`, the excess index ratio equals `Δ = |J| / |H * K|`. -/
theorem complete_index_three_definitions_eq {G : Type*} [Group G] [Fintype G]
    (D H : Subgroup G) (hDH : D ≤ H) :
    cosetRatioIndex D H = diagReturnReciprocalIndex D H ∧
    (∀ f : G → ℚ, (∀ g : G, 0 ≤ f g) → (∀ d ∈ D, ∀ x : G, f (d * x) = f x) →
      ∀ x : G, f x ≤ cosetRatioIndex D H * avgH H f x) ∧
    (∀ lam : ℚ,
      (∀ f : G → ℚ, (∀ g : G, 0 ≤ f g) → (∀ d ∈ D, ∀ x : G, f (d * x) = f x) →
        ∀ x : G, f x ≤ lam * avgH H f x) →
      cosetRatioIndex D H ≤ lam) := by
  have hsub : subgroupFinset D ⊆ subgroupFinset H := fun g hg =>
    (mem_subgroupFinset H g).mpr (hDH ((mem_subgroupFinset D g).mp hg))
  have hH_pos : (0 : ℚ) < (Fintype.card H : ℚ) := Nat.cast_pos.mpr Fintype.card_pos
  have hD_pos : (0 : ℚ) < (Fintype.card D : ℚ) := Nat.cast_pos.mpr Fintype.card_pos
  have hH_ne : (Fintype.card H : ℚ) ≠ 0 := ne_of_gt hH_pos
  have hD_ne : (Fintype.card D : ℚ) ≠ 0 := ne_of_gt hD_pos
  have havg_ind : avgH H (indSubgroup D) 1 = (Fintype.card D : ℚ) / (Fintype.card H : ℚ) := by
    unfold avgH
    have hsplit : ∑ h ∈ subgroupFinset H, indSubgroup D (h * 1) =
        (∑ h ∈ subgroupFinset D, indSubgroup D (h * 1)) +
        ∑ h ∈ subgroupFinset H \ subgroupFinset D, indSubgroup D (h * 1) := by
      rw [← Finset.sum_sdiff hsub, add_comm]
    have hin : ∑ h ∈ subgroupFinset D, indSubgroup D (h * 1) = (Fintype.card D : ℚ) := by
      have h1 : ∀ h ∈ subgroupFinset D, indSubgroup D (h * 1) = 1 := by
        intro h hh
        rw [mul_one]
        have hhD : h ∈ D := (mem_subgroupFinset D h).mp hh
        simp [indSubgroup, hhD]
      rw [Finset.sum_congr rfl h1, Finset.sum_const, subgroupFinset_card D, nsmul_eq_mul, mul_one]
    have hout : ∑ h ∈ subgroupFinset H \ subgroupFinset D, indSubgroup D (h * 1) = 0 := by
      apply Finset.sum_eq_zero
      intro h hh
      rw [mul_one]
      have hnot : h ∉ D := fun hd => (Finset.mem_sdiff.mp hh).2 ((mem_subgroupFinset D h).mpr hd)
      simp [indSubgroup, hnot]
    rw [hsplit, hin, hout, add_zero]
    ring
  refine ⟨?_, ?_, ?_⟩
  · unfold cosetRatioIndex diagReturnReciprocalIndex
    rw [havg_ind, inv_div]
  · intro f hnonneg hinv x
    have hsum_le : ∑ d ∈ subgroupFinset D, f (d * x) ≤ ∑ h ∈ subgroupFinset H, f (h * x) :=
      Finset.sum_le_sum_of_subset_of_nonneg hsub (fun h _ _ => hnonneg (h * x))
    have hsum_D : ∑ d ∈ subgroupFinset D, f (d * x) = (Fintype.card D : ℚ) * f x := by
      have hterm : ∀ d ∈ subgroupFinset D, f (d * x) = f x := fun d hd =>
        hinv d ((mem_subgroupFinset D d).mp hd) x
      rw [Finset.sum_congr rfl hterm, Finset.sum_const, subgroupFinset_card D, nsmul_eq_mul]
    rw [hsum_D] at hsum_le
    unfold cosetRatioIndex avgH
    have hprod : cosetRatioIndex D H * ((1 / (Fintype.card H : ℚ)) * ∑ h ∈ subgroupFinset H, f (h * x)) =
        (∑ h ∈ subgroupFinset H, f (h * x)) / (Fintype.card D : ℚ) := by
      unfold cosetRatioIndex
      field_simp [hH_ne, hD_ne]
    change f x ≤ cosetRatioIndex D H * ((1 / (Fintype.card H : ℚ)) * ∑ h ∈ subgroupFinset H, f (h * x))
    rw [hprod, le_div_iff₀ hD_pos]
    linarith
  · intro lam hdom
    have hind_nonneg : ∀ g : G, 0 ≤ indSubgroup D g := by
      intro g; unfold indSubgroup; split_ifs <;> norm_num
    have hind_inv : ∀ d ∈ D, ∀ x : G, indSubgroup D (d * x) = indSubgroup D x := by
      intro d hd x
      unfold indSubgroup
      have hiff : d * x ∈ D ↔ x ∈ D := D.mul_mem_cancel_left hd
      by_cases hx : x ∈ D
      · simp [hx, hiff.mpr hx]
      · have hnot : d * x ∉ D := fun h => hx (hiff.mp h)
        simp [hx, hnot]
    have h1 := hdom (indSubgroup D) hind_nonneg hind_inv 1
    have hind1 : indSubgroup D 1 = 1 := by simp [indSubgroup, D.one_mem]
    rw [hind1, havg_ind] at h1
    unfold cosetRatioIndex
    rw [div_le_iff₀ hD_pos]
    have hmul : (Fintype.card H : ℚ) ≤ lam * (Fintype.card D : ℚ) := by
      have := mul_le_mul_of_nonneg_right h1 (le_of_lt hH_pos)
      have hsimp : lam * ((Fintype.card D : ℚ) / (Fintype.card H : ℚ)) * (Fintype.card H : ℚ) =
          lam * (Fintype.card D : ℚ) := by
        field_simp [hH_ne]
      linarith
    exact hmul

/-- Four-Subgroup Complete-Index Excess Identity (`IndexTheorem.md` §3):
    `([J : H] * [J : K]) / [J : D] = |J| / |H * K|`. -/
theorem four_subgroup_complete_index_excess {G : Type*} [Group G] [Fintype G]
    (H K : Subgroup G) :
    let D : Subgroup G := H ⊓ K
    let J : Subgroup G := H ⊔ K
    (cosetRatioIndex H J * cosetRatioIndex K J) / cosetRatioIndex D J =
      (Fintype.card J : ℚ) / ((prodFinset H K).card : ℚ) := by
  intro D J
  have hH : (Fintype.card H : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt Fintype.card_pos)
  have hK : (Fintype.card K : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt Fintype.card_pos)
  have hD : (Fintype.card D : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt Fintype.card_pos)
  have hJ : (Fintype.card J : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt Fintype.card_pos)
  have hHK : ((prodFinset H K).card : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Nat.ne_of_gt (prodFinset_card_pos H K))
  have hlaw_nat := subgroup_product_cardinality_law H K
  have hlaw_q : ((prodFinset H K).card : ℚ) * (Fintype.card D : ℚ) =
      (Fintype.card H : ℚ) * (Fintype.card K : ℚ) := by
    exact_mod_cast hlaw_nat
  unfold cosetRatioIndex
  field_simp [hH, hK, hD, hJ, hHK]
  rw [← hlaw_q]
  ring

/-- Order-2 subgroup `{1, σ}` generated by an involution `σ * σ = 1`. -/
def pairSubgroup {G : Type*} [Group G] (σ : G) (hsq : σ * σ = 1) : Subgroup G :=
  { carrier := {g : G | g = 1 ∨ g = σ}
    one_mem' := Or.inl rfl
    mul_mem' := by
      intro a b ha hb
      rcases ha with ha | ha <;> rcases hb with hb | hb <;> simp [ha, hb, hsq]
    inv_mem' := by
      intro a ha
      rcases ha with ha | ha
      · simp [ha]
      · rw [ha]
        exact Or.inr (mul_eq_one_iff_inv_eq.mp hsq) }

/-- Non-Vacuous Non-Abelian `S_3` (`Equiv.Perm (Fin 3)`) Inhabitant (`CANON.md:24`):
    Transpositions `H = {1, swap 0 1}` and `K = {1, swap 1 2}` satisfy `|H * K| = 4 < 6 = |H ⊔ K|`,
    `H * K ≠ K * H`, `Δ = 3 / 2`, and two-stage averaging TV defect `= 1 / 3`. -/
theorem s3_noncommuting_coset_deficit_inhabitant :
    let s01 : Equiv.Perm (Fin 3) := Equiv.swap 0 1
    let s12 : Equiv.Perm (Fin 3) := Equiv.swap 1 2
    let H := pairSubgroup s01 (by decide)
    let K := pairSubgroup s12 (by decide)
    (prodFinset H K).card = 4 ∧
    Fintype.card (H ⊔ K : Subgroup (Equiv.Perm (Fin 3))) = 6 ∧
    prodFinset H K ≠ prodFinset K H ∧
    (1 : ℚ) - ((prodFinset H K).card : ℚ) /
        (Fintype.card (H ⊔ K : Subgroup (Equiv.Perm (Fin 3))) : ℚ) = 1 / 3 := by
  intro s01 s12 H K
  have hHK_set : prodFinset H K = ({1, s01, s12, s01 * s12} : Finset (Equiv.Perm (Fin 3))) := by
    ext g
    simp only [mem_prodFinset, Finset.mem_insert, Finset.mem_singleton]
    change (∃ h, (h = 1 ∨ h = s01) ∧ ∃ k, (k = 1 ∨ k = s12) ∧ h * k = g) ↔ _
    constructor
    · rintro ⟨h, rfl | rfl, k, rfl | rfl, rfl⟩ <;> simp
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨1, Or.inl rfl, 1, Or.inl rfl, mul_one 1⟩
      · exact ⟨s01, Or.inr rfl, 1, Or.inl rfl, mul_one s01⟩
      · exact ⟨1, Or.inl rfl, s12, Or.inr rfl, one_mul s12⟩
      · exact ⟨s01, Or.inr rfl, s12, Or.inr rfl, rfl⟩
  have hHK_card : (prodFinset H K).card = 4 := by
    rw [hHK_set]
    decide
  have hsup_top : (H ⊔ K : Subgroup (Equiv.Perm (Fin 3))) = ⊤ := by
    rw [eq_top_iff]
    intro g _
    have hall : g ∈ ({1, s01, s12, s01 * s12, s12 * s01, s01 * s12 * s01} :
        Finset (Equiv.Perm (Fin 3))) := by
      have huniv : ({1, s01, s12, s01 * s12, s12 * s01, s01 * s12 * s01} :
          Finset (Equiv.Perm (Fin 3))) = Finset.univ := by decide
      rw [huniv]
      exact Finset.mem_univ g
    have hs01 : s01 ∈ H ⊔ K := (le_sup_left : H ≤ H ⊔ K) (Or.inr rfl)
    have hs12 : s12 ∈ H ⊔ K := (le_sup_right : K ≤ H ⊔ K) (Or.inr rfl)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hall
    rcases hall with rfl | rfl | rfl | rfl | rfl | rfl
    · exact (H ⊔ K).one_mem
    · exact hs01
    · exact hs12
    · exact (H ⊔ K).mul_mem hs01 hs12
    · exact (H ⊔ K).mul_mem hs12 hs01
    · exact (H ⊔ K).mul_mem ((H ⊔ K).mul_mem hs01 hs12) hs01
  have hJ_card : Fintype.card (H ⊔ K : Subgroup (Equiv.Perm (Fin 3))) = 6 := by
    rw [← subgroupFinset_card (H ⊔ K)]
    have htop_fin : subgroupFinset (H ⊔ K) = (Finset.univ : Finset (Equiv.Perm (Fin 3))) := by
      ext g
      simp [mem_subgroupFinset, hsup_top]
    rw [htop_fin]
    decide
  have hne_comm : prodFinset H K ≠ prodFinset K H := by
    intro hcomm
    have h6 := (sensor_join_index_deficit H K).2.mpr hcomm
    omega
  refine ⟨hHK_card, hJ_card, hne_comm, ?_⟩
  rw [hHK_card, hJ_card]
  norm_num

/-- Exact Horizon Sharpness Witness for `T06` (`r = 2, D = 3, b = 1 ⟹ r + D - b = 4`, `CANON.md:21`):
    Exhibits concrete finite-dimensional `ℚ`-systems `(V₁ = Fin 2 → ℚ, V₂ = Fin 3 → ℚ)` with
    `r = 2, D = 3, b = 1` that agree on **EVERY** word of length `≤ 3 = r + D - b - 1` yet diverge
    at word length `4 = r + D - b` (`-21 / 8 ≠ -29 / 8`), proving `r + D - b` is unimprovable. -/
theorem hankel_r_plus_D_minus_b_sharpness_witness :
    let L : Unit → ((Fin 2 → ℚ) →ₗ[ℚ] (Fin 2 → ℚ)) := fun _ =>
      { toFun := fun x i => if i = 0 then x 0 else 2 * x 1
        map_add' := fun x y => by ext i; fin_cases i <;> simp; ring
        map_smul' := fun c x => by ext i; fin_cases i <;> simp; ring }
    let A : Unit → ((Fin 3 → ℚ) →ₗ[ℚ] (Fin 3 → ℚ)) := fun _ =>
      { toFun := fun y j => if j = 0 then 3 * y 0 else if j = 1 then 4 * y 1 else 5 * y 2
        map_add' := fun x y => by ext j; fin_cases j <;> simp <;> ring
        map_smul' := fun c x => by ext j; fin_cases j <;> simp <;> ring }
    let l : (Fin 2 → ℚ) →ₗ[ℚ] ℚ :=
      { toFun := fun x => x 0 + x 1
        map_add' := fun x y => by simp; ring
        map_smul' := fun c x => by simp; ring }
    let q : (Fin 3 → ℚ) →ₗ[ℚ] ℚ :=
      { toFun := fun y => y 0 + y 1 + y 2
        map_add' := fun x y => by simp; ring
        map_smul' := fun c x => by simp; ring }
    let p : Unit → (Fin 2 → ℚ) := fun _ => ![1 / 24, -1 / 6]
    let s : Unit → (Fin 3 → ℚ) := fun _ => ![-1 / 4, 1 / 6, -1 / 24]
    let r := Module.finrank ℚ (Fin 2 → ℚ)
    let D := Module.finrank ℚ (Fin 3 → ℚ)
    let b := Module.finrank ℚ (Submodule.span ℚ (Set.range p))
    (r = 2 ∧ D = 3 ∧ b = 1 ∧ r + D - b = 4) ∧
    (∀ i : Unit, ∀ w : List Unit, w.length ≤ r + D - b - 1 →
      l (evalWord L w (p i)) = q (evalWord A w (s i))) ∧
    (l (evalWord L [(), (), (), ()] (p ())) ≠ q (evalWord A [(), (), (), ()] (s ()))) := by
  intro L A l q p s r D b
  have hr : r = 2 := by simp [r]
  have hD : D = 3 := by simp [D]
  have hb : b = 1 := by
    dsimp [b]
    have hrange : Set.range p = {p ()} := by
      ext x
      constructor
      · rintro ⟨⟨⟩, rfl⟩; rfl
      · rintro rfl; exact ⟨(), rfl⟩
    rw [hrange]
    let e : ℚ ≃ₗ[ℚ] Submodule.span ℚ ({p ()} : Set (Fin 2 → ℚ)) :=
      LinearEquiv.ofBijective
        ((LinearMap.id.smulRight (p ())).codRestrict (Submodule.span ℚ {p ()})
          (fun c => Submodule.mem_span_singleton.mpr ⟨c, rfl⟩))
        ⟨by
           intro c₁ c₂ heq
           have h0 := congrFun (congrArg Subtype.val heq) 0
           simp only [LinearMap.codRestrict_apply, LinearMap.smulRight_apply, LinearMap.id_apply,
             Pi.smul_apply, smul_eq_mul, p, Matrix.cons_val_zero] at h0
           linarith,
         by
           rintro ⟨x, hx⟩
           obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.mp hx
           exact ⟨c, rfl⟩⟩
    rw [← e.finrank_eq, Module.finrank_self]
  have hN : r + D - b = 4 := by omega
  refine ⟨⟨hr, hD, hb, hN⟩, ?_, ?_⟩
  · intro i w hw
    rw [hN] at hw
    cases i
    rcases w with _ | ⟨⟨⟩, _ | ⟨⟨⟩, _ | ⟨⟨⟩, _ | ⟨⟨⟩, w⟩⟩⟩⟩
    · norm_num [evalWord, L, A, l, q, p, s]
    · norm_num [evalWord, L, A, l, q, p, s]
    · norm_num [evalWord, L, A, l, q, p, s]
    · norm_num [evalWord, L, A, l, q, p, s]
    · simp only [List.length_cons] at hw
      omega
  · norm_num [evalWord, L, A, l, q, p, s]

/-! ## Section 4: Multi-Observer Wyner Box Collapse (`IndexTheorem.md` §4 / `C68`) &
    Minimal Observable Hankel Quotient `W ⧸ unobsKer A q` (`Carrier.md` §2) -/

/-- Multi-Observer Joint Coset Equivalence (`IndexTheorem.md` §4):
    `r` right-coset observers `H : Fin r → Subgroup G` agree on `x, y : G` if and only if
    `y * x⁻¹` belongs to the joint intersection `⨅ i : Fin r, H i`. -/
theorem multi_observer_joint_coset_iff {G : Type*} [Group G] {r : ℕ}
    (H : Fin r → Subgroup G) (x y : G) :
    (∀ i : Fin r, y * x⁻¹ ∈ H i) ↔ y * x⁻¹ ∈ (⨅ i : Fin r, H i : Subgroup G) :=
  Subgroup.mem_iInf.symm

/-- 3-Observer Even-Parity Wyner Box-Collapse Theorem (`IndexTheorem.md` §4 / `C68`):
    On the 4-element even-parity support `Ω₃ = {(b₀, b₁, b₂) | b₀ ⊕ b₁ ⊕ b₂ = 0}`:
    1. `|Ω₃| = 4`,
    2. Every 2-observer marginal (`(1,2)`, `(1,3)`, `(2,3)`) hits EVERY pair in `Bool × Bool`
       with uniform multiplicity `1`,
    3. Yet EVERY Cartesian product box `B₀ × B₁ × B₂ ⊆ Ω₃` has cardinality `≤ 1` (`b = 1`,
       forcing Wyner shared-source cost `log₂(4 / 1) = 2 = 3 - 1` bits). -/
theorem three_observer_even_parity_wyner_box_collapse :
    let Ω₃ : Finset (Bool × Bool × Bool) :=
      Finset.univ.filter (fun p => xor (xor p.1 p.2.1) p.2.2 = false)
    Ω₃.card = 4 ∧
    (∀ a b : Bool,
      (Ω₃.filter (fun p => p.1 = a ∧ p.2.1 = b)).card = 1 ∧
      (Ω₃.filter (fun p => p.1 = a ∧ p.2.2 = b)).card = 1 ∧
      (Ω₃.filter (fun p => p.2.1 = a ∧ p.2.2 = b)).card = 1) ∧
    (∀ B₀ B₁ B₂ : Finset Bool,
      (∀ b₀ ∈ B₀, ∀ b₁ ∈ B₁, ∀ b₂ ∈ B₂, (b₀, b₁, b₂) ∈ Ω₃) →
      B₀.card * B₁.card * B₂.card ≤ 1) := by
  refine ⟨by decide, by decide, ?_⟩
  decide

private theorem evalWord_zero {k W E : Type*} [Semiring k] [AddCommMonoid W] [Module k W]
    (A : E → (W →ₗ[k] W)) : ∀ w : List E, evalWord A w (0 : W) = 0
  | [] => rfl
  | e :: es => by
    simp only [evalWord, List.foldl_cons, map_zero]
    exact evalWord_zero A es

private theorem evalWord_add {k W E : Type*} [Semiring k] [AddCommMonoid W] [Module k W]
    (A : E → (W →ₗ[k] W)) :
    ∀ (w : List E) (u v : W), evalWord A w (u + v) = evalWord A w u + evalWord A w v
  | [], _, _ => rfl
  | e :: es, u, v => by
    simp only [evalWord, List.foldl_cons, map_add]
    exact evalWord_add A es (A e u) (A e v)

private theorem evalWord_smul {k W E : Type*} [Semiring k] [AddCommMonoid W] [Module k W]
    (A : E → (W →ₗ[k] W)) :
    ∀ (w : List E) (c : k) (v : W), evalWord A w (c • v) = c • evalWord A w v
  | [], _, _ => rfl
  | e :: es, c, v => by
    simp only [evalWord, List.foldl_cons, map_smul]
    exact evalWord_smul A es c (A e v)

/-- Unobservable / indistinguishable state kernel `K = {v ∈ W | ∀ w, q (A_w v) = 0}` (`Carrier.md` §2). -/
def unobsKer {k W E : Type*} [Semiring k] [AddCommMonoid W] [Module k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) : Submodule k W where
  carrier := {v : W | ∀ w : List E, q (evalWord A w v) = 0}
  zero_mem' w := by rw [evalWord_zero, map_zero]
  add_mem' {u v} hu hv w := by rw [evalWord_add, map_add, hu w, hv w, add_zero]
  smul_mem' c {v} hv w := by rw [evalWord_smul, map_smul, hv w, smul_zero]

theorem unobsKer_invariant {k W E : Type*} [Semiring k] [AddCommMonoid W] [Module k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) (e : E) {v : W}
    (hv : v ∈ unobsKer A q) : A e v ∈ unobsKer A q :=
  fun w => hv (e :: w)

/-- Induced transition operator on the minimal observable quotient `W ⧸ unobsKer A q`. -/
def quotStep {k W E : Type*} [Ring k] [AddCommGroup W] [Module k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) (e : E) :
    (W ⧸ unobsKer A q) →ₗ[k] (W ⧸ unobsKer A q) :=
  Submodule.mapQ (unobsKer A q) (unobsKer A q) (A e)
    (fun _ hv => unobsKer_invariant A q e hv)

/-- Induced readout functional on `W ⧸ unobsKer A q`. -/
def quotReadout {k W E : Type*} [Ring k] [AddCommGroup W] [Module k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) :
    (W ⧸ unobsKer A q) →ₗ[k] k :=
  Submodule.liftQ (unobsKer A q) q (fun _ hv => hv [])

private theorem mkQ_evalWord_eq {k W E : Type*} [Ring k] [AddCommGroup W] [Module k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) :
    ∀ (w : List E) (v : W),
      evalWord (quotStep A q) w (Submodule.mkQ (unobsKer A q) v) =
      Submodule.mkQ (unobsKer A q) (evalWord A w v)
  | [], _ => rfl
  | e :: es, v => by
    simp only [evalWord, List.foldl_cons]
    have hstep : quotStep A q e (Submodule.mkQ (unobsKer A q) v) =
        Submodule.mkQ (unobsKer A q) (A e v) := rfl
    rw [hstep]
    exact mkQ_evalWord_eq A q es (A e v)

/-- Minimal Observable Hankel Quotient & Finite-Cutoff Kernel Theorem (`Carrier.md` §§2–3):
    1. `W ⧸ unobsKer A q` reproduces all word evaluations (`quotReadout ∘ evalWord (quotStep) ∘ mkQ = q ∘ evalWord A`),
    2. `W ⧸ unobsKer A q` is observationally minimal (zero unobservable nonzero quotient states),
    3. When `W` is finite-dimensional over field `k`, testing words of length
       `≤ finrank k W - 1` (for `v ≠ 0`, hence `≤ finrank k W - 1` unconditionally whenever
       `1 ≤ finrank k W`, and `≤ finrank k W` for all `W`) suffices to certify `v ∈ unobsKer A q`! -/
theorem observable_quotient_intertwining_and_cutoff {k W E : Type*}
    [Field k] [AddCommGroup W] [Module k W] [FiniteDimensional k W]
    (A : E → (W →ₗ[k] W)) (q : W →ₗ[k] k) :
    (∀ (v : W) (w : List E),
      quotReadout A q (evalWord (quotStep A q) w (Submodule.mkQ (unobsKer A q) v)) =
      q (evalWord A w v)) ∧
    (∀ z : W ⧸ unobsKer A q,
      (∀ w : List E, quotReadout A q (evalWord (quotStep A q) w z) = 0) → z = 0) ∧
    (∀ v : W,
      v ∈ unobsKer A q ↔
        ∀ w : List E, w.length ≤ Module.finrank k W - 1 → q (evalWord A w v) = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · intro v w
    rw [mkQ_evalWord_eq]
    rfl
  · intro z hz
    obtain ⟨v, rfl⟩ := Submodule.mkQ_surjective (unobsKer A q) z
    apply (Submodule.Quotient.mk_eq_zero (unobsKer A q)).mpr
    intro w
    have := hz w
    rwa [mkQ_evalWord_eq] at this
  · intro v
    constructor
    · intro hv w _
      exact hv w
    · intro hshort
      by_cases hv0 : v = 0
      · subst hv0
        exact (unobsKer A q).zero_mem
      · let p : Unit → W := fun _ => v
        have hrange : Set.range p = {v} := by
          ext x
          constructor
          · rintro ⟨⟨⟩, rfl⟩; rfl
          · rintro rfl; exact ⟨(), rfl⟩
        have hb1 : Module.finrank k (Submodule.span k (Set.range p)) = 1 := by
          rw [hrange]
          exact finrank_span_singleton hv0
        let A₀ : E → ((Fin 0 → k) →ₗ[k] (Fin 0 → k)) := fun _ => 0
        let q₀ : (Fin 0 → k) →ₗ[k] k := 0
        let s₀ : Unit → (Fin 0 → k) := fun _ => 0
        have hD0 : Module.finrank k (Fin 0 → k) = 0 := Module.finrank_fin_fun k
        have hstop := (hankel_r_plus_D_minus_b_stopping A q p A₀ q₀ s₀).mp
        have hall : ∀ (i : Unit) (w : List E),
            q (evalWord A w (p i)) = q₀ (evalWord A₀ w (s₀ i)) := by
          apply hstop
          intro _ w hw
          rw [hD0, hb1] at hw
          simpa [q₀] using hshort w (by omega)
        intro w
        simpa [p, q₀] using hall () w

/-! ## Section 4B: Level-4 Obelisk Universal `r`-Observer Even-Parity Wyner Box Collapse (`C68` for all `r`),
    Three-Domain Complete Index Separation (`IndexTheorem.md` §3), & Computable DP Domination (`Carrier.md` §5) -/

/-- Even-parity support `Ω_r = {x : Fin r → Bool | |x| % 2 = 0}` for `r` binary observers. -/
def evenParityCube (r : ℕ) : Finset (Fin r → Bool) :=
  Finset.univ.filter (fun x => Lane2.ChromaticCutBlindness.hammingWeight x % 2 = 0)

/-- Universal `r`-Observer Even-Parity Wyner Box-Collapse Theorem (`IndexTheorem.md` §4 / `C68` for ALL `r ≥ 2`):
    1. `|Ω_r| = 2 ^ (r - 1)`,
    2. Every `(r - 1)`-observer proper marginal is 100% uniform (each `(r - 1)`-tuple occurs with
       exact multiplicity `1` in `Ω_r`),
    3. Yet EVERY Cartesian product box `∏_{i : Fin r} B_i ⊆ Ω_r` collapses to cardinality `≤ 1`
       (`b = 1`, forcing exact Wyner shared-source cost `log₂(2^(r-1) / 1) = r - 1` bits for all `r ≥ 2`)! -/
theorem universal_r_observer_even_parity_wyner_collapse {r : ℕ} (hr : 2 ≤ r) :
    (evenParityCube r).card = 2 ^ (r - 1) ∧
    (∀ (i₀ : Fin r) (y : Fin r → Bool),
      ((evenParityCube r).filter (fun x => ∀ i : Fin r, i ≠ i₀ → x i = y i)).card = 1) ∧
    (∀ B : Fin r → Finset Bool,
      (∀ x : Fin r → Bool, (∀ i : Fin r, x i ∈ B i) → x ∈ evenParityCube r) →
      ∏ i : Fin r, (B i).card ≤ 1) := by
  have : Nonempty (Fin r) := ⟨⟨0, by omega⟩⟩
  refine ⟨?_, ?_, ?_⟩
  · have hc := (Lane2.ChromaticCutBlindness.even_odd_hammingWeight_card (E := Fin r)).1
    simpa [evenParityCube, Fintype.card_fin] using hc
  · intro i₀ y
    let x₀ : Fin r → Bool := Function.update y i₀ false
    let x₁ : Fin r → Bool := Function.update y i₀ true
    have hstep := Lane2.ChromaticCutBlindness.hammingWeight_update_true_eq_succ y i₀
    have hcand : ∀ x : Fin r → Bool,
        (∀ i : Fin r, i ≠ i₀ → x i = y i) ↔ (x = x₀ ∨ x = x₁) := by
      intro x
      constructor
      · intro hagree
        cases hxi : x i₀
        · left
          funext i
          by_cases hi : i = i₀
          · subst hi; simp [x₀, hxi]
          · simp [x₀, hi, hagree i hi]
        · right
          funext i
          by_cases hi : i = i₀
          · subst hi; simp [x₁, hxi]
          · simp [x₁, hi, hagree i hi]
      · rintro (rfl | rfl) i hi <;> simp [x₀, x₁, hi]
    by_cases hm0 : Lane2.ChromaticCutBlindness.hammingWeight x₀ % 2 = 0
    · have hm1 : Lane2.ChromaticCutBlindness.hammingWeight x₁ % 2 = 1 := by
        change Lane2.ChromaticCutBlindness.hammingWeight (Function.update y i₀ false) % 2 = 0 at hm0
        change Lane2.ChromaticCutBlindness.hammingWeight (Function.update y i₀ true) % 2 = 1
        omega
      have hset : (evenParityCube r).filter (fun x => ∀ i : Fin r, i ≠ i₀ → x i = y i) = {x₀} := by
        ext x
        simp only [evenParityCube, Finset.mem_filter, Finset.mem_univ, true_and, hcand,
          Finset.mem_singleton]
        constructor
        · rintro ⟨hpar, rfl | rfl⟩
          · rfl
          · omega
        · rintro rfl
          exact ⟨hm0, Or.inl rfl⟩
      rw [hset, Finset.card_singleton]
    · have hm1 : Lane2.ChromaticCutBlindness.hammingWeight x₁ % 2 = 0 := by
        change ¬ Lane2.ChromaticCutBlindness.hammingWeight (Function.update y i₀ false) % 2 = 0 at hm0
        change Lane2.ChromaticCutBlindness.hammingWeight (Function.update y i₀ true) % 2 = 0
        omega
      have hset : (evenParityCube r).filter (fun x => ∀ i : Fin r, i ≠ i₀ → x i = y i) = {x₁} := by
        ext x
        simp only [evenParityCube, Finset.mem_filter, Finset.mem_univ, true_and, hcand,
          Finset.mem_singleton]
        constructor
        · rintro ⟨hpar, rfl | rfl⟩
          · omega
          · rfl
        · rintro rfl
          exact ⟨hm1, Or.inr rfl⟩
      rw [hset, Finset.card_singleton]
  · intro B hbox
    by_cases hemp : ∃ i : Fin r, B i = ∅
    · obtain ⟨i₀, hi₀⟩ := hemp
      have hzero : ∏ i : Fin r, (B i).card = 0 :=
        Finset.prod_eq_zero (Finset.mem_univ i₀) (by simp [hi₀])
      omega
    · push Not at hemp
      have hnon : ∀ i : Fin r, (B i).Nonempty := hemp
      let x₀ : Fin r → Bool := fun i => (hnon i).choose
      have hx₀_mem : ∀ i : Fin r, x₀ i ∈ B i := fun i => (hnon i).choose_spec
      have hall1 : ∀ i : Fin r, (B i).card = 1 := by
        intro i₀
        have hge1 : 1 ≤ (B i₀).card := Finset.card_pos.mpr (hnon i₀)
        have hle2 : (B i₀).card ≤ 2 := by
          calc (B i₀).card ≤ (Finset.univ : Finset Bool).card :=
              Finset.card_le_card (Finset.subset_univ _)
            _ = 2 := by decide
        by_contra hne1
        have hcard2 : (B i₀).card = 2 := by omega
        have huniv : B i₀ = Finset.univ :=
          Finset.eq_of_subset_of_card_le (Finset.subset_univ _) (by simp [hcard2])
        have hmem_f : ∀ i : Fin r, Function.update x₀ i₀ false i ∈ B i := by
          intro i
          by_cases hi : i = i₀
          · subst hi; simp [huniv]
          · simp [hi, hx₀_mem i]
        have hmem_t : ∀ i : Fin r, Function.update x₀ i₀ true i ∈ B i := by
          intro i
          by_cases hi : i = i₀
          · subst hi; simp [huniv]
          · simp [hi, hx₀_mem i]
        have hf_ev := (Finset.mem_filter.mp (hbox _ hmem_f)).2
        have ht_ev := (Finset.mem_filter.mp (hbox _ hmem_t)).2
        have hstep := Lane2.ChromaticCutBlindness.hammingWeight_update_true_eq_succ x₀ i₀
        omega
      have hprod1 : ∏ i : Fin r, (B i).card = 1 :=
        Finset.prod_eq_one (fun i _ => hall1 i)
      omega

/-- Clifford word-subalgebra complete index formula `2 ^ (dim T - dim S)` (`IndexTheorem.md` §3 / `C108`). -/
def cliffordWordIndex (dimS dimT : ℕ) : ℚ := (2 : ℚ) ^ (dimT - dimS)

/-- Trace-weighted classical two-block complete index formula `(min p (1 - p))⁻¹` (`IndexTheorem.md` §3 / `C109`). -/
def classicalTwoBlockFormula (p : ℚ) : ℚ := (min p (1 - p))⁻¹

/-- Three-Domain Complete Index Numerical Collision & Spectrum Separation (`IndexTheorem.md` §3 line 83):
    1. **Numerical Collision at `2`**: The index-2 subgroup `H = {1, swap 0 1} ≤ S_3` (`[H : ⊥] = 2`),
       the codimension-1 Clifford word inclusion (`2^(1 - 0) = 2`), and the balanced classical two-block
       trace inclusion (`p = 1/2 ⟹ (min p (1 - p))⁻¹ = 2`) ALL evaluate to `2`, while for `0 < p < 1`
       `classicalTwoBlockFormula p = 2 ↔ p = 1 / 2`.
    2. **Spectrum Separation**: The regular-coset complete index `[S_3 : ⊥] = 6` lies strictly outside
       the Clifford power-of-two spectrum (`∀ k : ℕ, (6 : ℚ) ≠ 2 ^ k`), while `classicalTwoBlockFormula (2/5) = 5/2`
       is non-integral — proving equal numerical index values do not identify the underlying algebra domain! -/
theorem three_domain_complete_index_collision_and_separation :
    let H : Subgroup (Equiv.Perm (Fin 3)) := pairSubgroup (Equiv.swap 0 1) (by decide)
    (cosetRatioIndex (⊥ : Subgroup (Equiv.Perm (Fin 3))) H = 2 ∧
     cliffordWordIndex 0 1 = 2 ∧
     classicalTwoBlockFormula (1 / 2) = 2) ∧
    (∀ p : ℚ, 0 < p → p < 1 → (classicalTwoBlockFormula p = 2 ↔ p = 1 / 2)) ∧
    (cosetRatioIndex (⊥ : Subgroup (Equiv.Perm (Fin 3))) (⊤ : Subgroup (Equiv.Perm (Fin 3))) = 6 ∧
     (∀ k : ℕ, (6 : ℚ) ≠ (2 : ℚ) ^ k) ∧
     classicalTwoBlockFormula (2 / 5) = 5 / 2) := by
  intro H
  have hbot_fin : (subgroupFinset (⊥ : Subgroup (Equiv.Perm (Fin 3)))).card = 1 := by
    have hs : subgroupFinset (⊥ : Subgroup (Equiv.Perm (Fin 3))) = {1} := by
      ext g; simp [mem_subgroupFinset]
    rw [hs]; decide
  have hbot_all : ∀ {inst : Fintype (⊥ : Subgroup (Equiv.Perm (Fin 3)))},
      @Fintype.card (⊥ : Subgroup (Equiv.Perm (Fin 3))) inst = 1 := by
    intro inst
    rw [← hbot_fin, subgroupFinset_card]
    exact congrArg (@Fintype.card _) (Subsingleton.elim _ _)
  have hH_card : Fintype.card H = 2 := by
    rw [← subgroupFinset_card H]
    have hs : subgroupFinset H = ({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))) := by
      ext g
      simp only [mem_subgroupFinset, Finset.mem_insert, Finset.mem_singleton]
      rfl
    rw [hs]; decide
  have htop_fin : (subgroupFinset (⊤ : Subgroup (Equiv.Perm (Fin 3)))).card = 6 := by
    have hs : subgroupFinset (⊤ : Subgroup (Equiv.Perm (Fin 3))) = Finset.univ := by
      ext g; simp [mem_subgroupFinset]
    rw [hs]; decide
  have htop_all : ∀ {inst : Fintype (⊤ : Subgroup (Equiv.Perm (Fin 3)))},
      @Fintype.card (⊤ : Subgroup (Equiv.Perm (Fin 3))) inst = 6 := by
    intro inst
    rw [← htop_fin, subgroupFinset_card]
    exact congrArg (@Fintype.card _) (Subsingleton.elim _ _)
  refine ⟨⟨?_, by norm_num [cliffordWordIndex], ?_⟩, ?_, ⟨?_, ?_, ?_⟩⟩
  · unfold cosetRatioIndex
    rw [hH_card, hbot_all]
    norm_num
  · unfold classicalTwoBlockFormula
    norm_num
  · intro p hp0 hp1
    unfold classicalTwoBlockFormula
    constructor
    · intro h
      have hmin : min p (1 - p) = 1 / 2 := by
        have := congrArg Inv.inv h
        simpa using this
      rcases min_cases p (1 - p) with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
    · rintro rfl
      norm_num
  · unfold cosetRatioIndex
    rw [htop_all, hbot_all]
    norm_num
  · intro k hk
    have hnat : (6 : ℕ) = 2 ^ k := by exact_mod_cast hk
    rcases k with _ | _ | _ | k
    · omega
    · omega
    · omega
    · have h8 : 8 ≤ 2 ^ (k + 3) := by
        calc 8 = 2 ^ 3 := by decide
          _ ≤ 2 ^ (k + 3) := Nat.pow_le_pow_right (by decide) (by omega)
      omega
  · unfold classicalTwoBlockFormula
    have hmin : min ((2 : ℚ) / 5) (1 - 2 / 5) = 2 / 5 := min_eq_left (by norm_num)
    rw [hmin]
    norm_num

/-- Computable Pre-Lift Dynamic-Programming Domination Functional (`Carrier.md` §5 lines 54–56):
    `F_0(p) = max (l p) 0`, `F_{n+1}(p) = max (F_0(p)) (max_a ∑_y F_n(L_{(a, y)} p))`. -/
noncomputable def domValue {V Cmd Out : Type*} [AddCommGroup V] [Module ℚ V]
    [Fintype Cmd] [Nonempty Cmd] [Fintype Out]
    (L : Cmd × Out → (V →ₗ[ℚ] V)) (l : V →ₗ[ℚ] ℚ) : ℕ → V → ℚ
  | 0, p => max (l p) 0
  | n + 1, p =>
      max (max (l p) 0)
        ((Finset.univ : Finset Cmd).sup' Finset.univ_nonempty
          (fun a => ∑ y : Out, domValue L l n (L (a, y) p)))

theorem domValue_nonneg {V Cmd Out : Type*} [AddCommGroup V] [Module ℚ V]
    [Fintype Cmd] [Nonempty Cmd] [Fintype Out]
    (L : Cmd × Out → (V →ₗ[ℚ] V)) (l : V →ₗ[ℚ] ℚ) :
    ∀ (n : ℕ) (p : V), 0 ≤ domValue L l n p
  | 0, p => le_max_right (l p) 0
  | _n + 1, p => le_trans (le_max_right (l p) 0) (le_max_left _ _)

/-- Exact Computable Pre-Lift Domination Obstruction Theorem (`Carrier.md` §5 lines 54–58):
    1. For every horizon `n` and word `w` with `|w| ≤ n`, `max (l (evalWord L w p)) 0 ≤ domValue L l n p`,
    2. `domValue L l n p = 0` if and only if `l (evalWord L w p) ≤ 0` for every word `w` of length `≤ n`,
    3. Applied to signed residual `p_i - s • p_j`, `∀ n, domValue L l n (p_i - s • p_j) = 0` holds
       if and only if every word evaluation satisfies `l (evalWord L w p_i) ≤ s * l (evalWord L w p_j)`! -/
theorem computable_dp_domination_obstruction_iff {V Cmd Out : Type*}
    [AddCommGroup V] [Module ℚ V] [Fintype Cmd] [Nonempty Cmd] [Fintype Out]
    (L : Cmd × Out → (V →ₗ[ℚ] V)) (l : V →ₗ[ℚ] ℚ) :
    (∀ (n : ℕ) (p : V) (w : List (Cmd × Out)),
      w.length ≤ n → max (l (evalWord L w p)) 0 ≤ domValue L l n p) ∧
    (∀ (n : ℕ) (p : V),
      domValue L l n p = 0 ↔
        ∀ w : List (Cmd × Out), w.length ≤ n → l (evalWord L w p) ≤ 0) ∧
    (∀ (p_i p_j : V) (s : ℚ),
      (∀ n : ℕ, domValue L l n (p_i - s • p_j) = 0) ↔
        ∀ w : List (Cmd × Out), l (evalWord L w p_i) ≤ s * l (evalWord L w p_j)) := by
  have hword_le : ∀ (n : ℕ) (p : V) (w : List (Cmd × Out)),
      w.length ≤ n → max (l (evalWord L w p)) 0 ≤ domValue L l n p := by
    intro n
    induction n with
    | zero =>
      intro p w hw
      cases w with
      | nil => exact le_rfl
      | cons _ _ => simp at hw
    | succ m ih =>
      intro p w hw
      cases w with
      | nil =>
        exact le_max_left _ _
      | cons ay ws =>
        rcases ay with ⟨a, y⟩
        simp only [List.length_cons] at hw
        have hih := ih (L (a, y) p) ws (by omega)
        have hsum_le : domValue L l m (L (a, y) p) ≤
            ∑ y' : Out, domValue L l m (L (a, y') p) :=
          Finset.single_le_sum (fun y' _ => domValue_nonneg L l m (L (a, y') p))
            (Finset.mem_univ y)
        have hsup_le : (∑ y' : Out, domValue L l m (L (a, y') p)) ≤
            (Finset.univ : Finset Cmd).sup' Finset.univ_nonempty
              (fun a' => ∑ y' : Out, domValue L l m (L (a', y') p)) :=
          Finset.le_sup' (fun a' => ∑ y' : Out, domValue L l m (L (a', y') p))
            (Finset.mem_univ a)
        exact le_trans hih (le_trans hsum_le (le_trans hsup_le (le_max_right _ _)))
  have hzero_iff : ∀ (n : ℕ) (p : V),
      domValue L l n p = 0 ↔
        ∀ w : List (Cmd × Out), w.length ≤ n → l (evalWord L w p) ≤ 0 := by
    intro n
    induction n with
    | zero =>
      intro p
      constructor
      · intro h0 w hw
        cases w with
        | nil =>
          have hle : l p ≤ max (l p) 0 := le_max_left _ _
          change max (l p) 0 = 0 at h0
          rw [h0] at hle
          exact hle
        | cons _ _ => simp at hw
      · intro hall
        have hnil := hall [] (by simp)
        exact max_eq_right hnil
    | succ m ih =>
      intro p
      constructor
      · intro h0 w hw
        have hle := hword_le (m + 1) p w hw
        rw [h0] at hle
        exact le_trans (le_max_left _ _) hle
      · intro hall
        have hnil : max (l p) 0 = 0 := max_eq_right (hall [] (by simp))
        have hsup0 : (Finset.univ : Finset Cmd).sup' Finset.univ_nonempty
            (fun a => ∑ y : Out, domValue L l m (L (a, y) p)) ≤ 0 := by
          apply Finset.sup'_le
          intro a _
          have hsum0 : ∑ y : Out, domValue L l m (L (a, y) p) = 0 := by
            apply Finset.sum_eq_zero
            intro y _
            apply (ih (L (a, y) p)).mpr
            intro ws hws
            exact hall ((a, y) :: ws) (by simp; omega)
          linarith
        have hsup_nn : 0 ≤ (Finset.univ : Finset Cmd).sup' Finset.univ_nonempty
            (fun a => ∑ y : Out, domValue L l m (L (a, y) p)) := by
          obtain ⟨a₀⟩ := ‹Nonempty Cmd›
          have h0_sum : 0 ≤ ∑ y : Out, domValue L l m (L (a₀, y) p) :=
            Finset.sum_nonneg (fun y _ => domValue_nonneg L l m (L (a₀, y) p))
          exact le_trans h0_sum
            (Finset.le_sup' (fun a => ∑ y : Out, domValue L l m (L (a, y) p))
              (Finset.mem_univ a₀))
        have hsup_eq : (Finset.univ : Finset Cmd).sup' Finset.univ_nonempty
            (fun a => ∑ y : Out, domValue L l m (L (a, y) p)) = 0 :=
          le_antisymm hsup0 hsup_nn
        simp [domValue, hnil, hsup_eq]
  refine ⟨hword_le, hzero_iff, ?_⟩
  intro p_i p_j s
  have hlin : ∀ w : List (Cmd × Out),
      l (evalWord L w (p_i - s • p_j)) =
        l (evalWord L w p_i) - s * l (evalWord L w p_j) := by
    intro w
    have hsub : p_i - s • p_j = p_i + (-s) • p_j := by
      rw [neg_smul, sub_eq_add_neg]
    rw [hsub, evalWord_add, evalWord_smul, map_add, map_smul, smul_eq_mul]
    ring
  constructor
  · intro hall0 w
    have hw0 := (hzero_iff w.length (p_i - s • p_j)).mp (hall0 w.length) w le_rfl
    rw [hlin w] at hw0
    linarith
  · intro hallw n
    apply (hzero_iff n (p_i - s • p_j)).mpr
    intro w _
    rw [hlin w]
    linarith [hallw w]

/-! ## Section 4C: Level-5 Obelisk Contextual Normal-Core Shrinkage (`IndexTheorem.md` §1),
    `P047` Compatible Subspace Gap Survival (`IndexTheorem.md` §6), & Involutive Selector Undo (`Synthesis.md` §5) -/

/-- Right-history period subgroup `H_f = {h ∈ G | ∀ z, f (h * z) = f z}` (`IndexTheorem.md` §1). -/
def rightPeriodSubgroup {G Y : Type*} [Group G] (f : G → Y) : Subgroup G where
  carrier := {h : G | ∀ z : G, f (h * z) = f z}
  one_mem' z := by simp
  mul_mem' {a b} ha hb z := by rw [mul_assoc, ha (b * z), hb z]
  inv_mem' {a} ha z := by
    have h := ha (a⁻¹ * z)
    rw [mul_inv_cancel_left] at h
    exact h.symm

/-- Two-sided contextual normal core `⋂_u u⁻¹ H u = {k ∈ G | ∀ u, u * k * u⁻¹ ∈ H}` (`IndexTheorem.md` §1). -/
def contextualCore {G : Type*} [Group G] (H : Subgroup G) : Subgroup G where
  carrier := {k : G | ∀ u : G, u * k * u⁻¹ ∈ H}
  one_mem' u := by simp [H.one_mem]
  mul_mem' {a b} ha hb u := by
    have hgrp : u * (a * b) * u⁻¹ = (u * a * u⁻¹) * (u * b * u⁻¹) := by group
    rw [hgrp]
    exact H.mul_mem (ha u) (hb u)
  inv_mem' {a} ha u := by
    have hgrp : u * a⁻¹ * u⁻¹ = (u * a * u⁻¹)⁻¹ := by group
    rw [hgrp]
    exact H.inv_mem (ha u)

/-- Right-Only vs Two-Sided Contextual Period Core Theorem (`IndexTheorem.md` §1 line 14 & `Synthesis.md` §1):
    1. Right-only history agreement (`∀ g, f (x * g) = f (y * g)`) holds iff `y * x⁻¹ ∈ rightPeriodSubgroup f`,
    2. Two-sided contextual agreement (`∀ u g, f (u * x * g) = f (u * y * g)`) holds iff
       `y * x⁻¹ ∈ contextualCore (rightPeriodSubgroup f)`,
    3. `contextualCore H` is the largest conjugation-normal subgroup of `G` contained in `H`,
    4. On `S_3 = Equiv.Perm (Fin 3)`, `H = {1, swap 0 1}` has order `2` yet `contextualCore H = ⊥` (order `1`)! -/
theorem contextual_left_conjugate_core_iff :
    (∀ {G Y : Type} [Group G] (f : G → Y) (x y : G),
      ((∀ g : G, f (x * g) = f (y * g)) ↔ y * x⁻¹ ∈ rightPeriodSubgroup f) ∧
      ((∀ u g : G, f (u * x * g) = f (u * y * g)) ↔
        y * x⁻¹ ∈ contextualCore (rightPeriodSubgroup f))) ∧
    (∀ {G : Type} [Group G] (H : Subgroup G),
      contextualCore H ≤ H ∧
      (∀ u : G, ∀ k ∈ contextualCore H, u * k * u⁻¹ ∈ contextualCore H) ∧
      (∀ N : Subgroup G, (∀ u : G, ∀ n ∈ N, u * n * u⁻¹ ∈ N) → N ≤ H → N ≤ contextualCore H)) ∧
    (let H : Subgroup (Equiv.Perm (Fin 3)) := pairSubgroup (Equiv.swap 0 1) (by decide)
     (subgroupFinset H).card = 2 ∧ contextualCore H = ⊥) := by
  have hright : ∀ {G Y : Type} [Group G] (f : G → Y) (x y : G),
      (∀ g : G, f (x * g) = f (y * g)) ↔ y * x⁻¹ ∈ rightPeriodSubgroup f := by
    intro G Y _ f x y
    constructor
    · intro h z
      have hz := h (x⁻¹ * z)
      have hmul : y * (x⁻¹ * z) = y * x⁻¹ * z := (mul_assoc y x⁻¹ z).symm
      have hx : x * (x⁻¹ * z) = z := mul_inv_cancel_left x z
      rw [hx] at hz
      rw [← hmul]
      exact hz.symm
    · intro h g
      have hg := h (x * g)
      have hmul : y * x⁻¹ * (x * g) = y * g := by group
      rw [hmul] at hg
      exact hg.symm
  refine ⟨?_, ?_, ?_⟩
  · intro G Y _ f x y
    refine ⟨hright f x y, ?_⟩
    constructor
    · intro hctx u
      have hu := (hright f (u * x) (u * y)).mp (fun g => hctx u g)
      have hgrp : (u * y) * (u * x)⁻¹ = u * (y * x⁻¹) * u⁻¹ := by group
      rwa [hgrp] at hu
    · intro hcore u g
      apply (hright f (u * x) (u * y)).mpr
      have hgrp : (u * y) * (u * x)⁻¹ = u * (y * x⁻¹) * u⁻¹ := by group
      rw [hgrp]
      exact hcore u
  · intro G _ H
    refine ⟨?_, ?_, ?_⟩
    · intro k hk
      simpa using hk 1
    · intro u k hk v
      have hgrp : v * (u * k * u⁻¹) * v⁻¹ = (v * u) * k * (v * u)⁻¹ := by group
      rw [hgrp]
      exact hk (v * u)
    · intro N hnorm hNH n hn u
      exact hNH (hnorm u n hn)
  · dsimp only
    let H : Subgroup (Equiv.Perm (Fin 3)) := pairSubgroup (Equiv.swap 0 1) (by decide)
    refine ⟨?_, ?_⟩
    · have hs : subgroupFinset H = ({1, Equiv.swap 0 1} : Finset (Equiv.Perm (Fin 3))) := by
        ext g
        simp only [mem_subgroupFinset, Finset.mem_insert, Finset.mem_singleton]
        rfl
      rw [hs]
      decide
    · rw [eq_bot_iff]
      intro k hk
      have hk1 : k = 1 ∨ k = Equiv.swap 0 1 := by
        have h1 : 1 * k * (1 : Equiv.Perm (Fin 3))⁻¹ ∈ H := hk 1
        simp only [one_mul, inv_one, mul_one] at h1
        exact h1
      rcases hk1 with rfl | rfl
      · exact Subgroup.one_mem _
      · exfalso
        have hconj : (Equiv.swap 1 2 : Equiv.Perm (Fin 3)) * Equiv.swap 0 1 *
            (Equiv.swap 1 2)⁻¹ ∈ H := hk (Equiv.swap 1 2)
        change (Equiv.swap 1 2 : Equiv.Perm (Fin 3)) * Equiv.swap 0 1 * (Equiv.swap 1 2)⁻¹ = 1 ∨
          (Equiv.swap 1 2 : Equiv.Perm (Fin 3)) * Equiv.swap 0 1 * (Equiv.swap 1 2)⁻¹ =
            Equiv.swap 0 1 at hconj
        revert hconj
        decide

/-- Common operator-family subspace compatibility `(∀ i, Φ_i(F) ⊆ U)` (`IndexTheorem.md` §6 / `P047`). -/
def MapsInto {k V₁ V₂ I : Type*} [Semiring k]
    [AddCommMonoid V₁] [Module k V₁] [AddCommMonoid V₂] [Module k V₂]
    (Φ : I → (V₁ →ₗ[k] V₂)) (F : Submodule k V₁) (U : Submodule k V₂) : Prop :=
  ∀ (i : I) (x : V₁), x ∈ F → Φ i x ∈ U

/-- Integer dimension gap `g(F, U) = finrank F - finrank U` (`IndexTheorem.md` §6 / `P047`). -/
noncomputable def subspaceGap {k V₁ V₂ : Type*} [Field k]
    [AddCommGroup V₁] [Module k V₁] [AddCommGroup V₂] [Module k V₂]
    (F : Submodule k V₁) (U : Submodule k V₂) : ℤ :=
  (Module.finrank k F : ℤ) - (Module.finrank k U : ℤ)

/-- `P047` Compatible Subspace Lattice Closure & Gap-Survival Theorem (`IndexTheorem.md` §6 lines 121–125):
    1. Any linear map family `Φ` sending `F → U` and `E → W` sends `F ⊔ E → U ⊔ W` and `F ⊓ E → U ⊓ W`,
    2. `g(F ⊓ E, U ⊓ W) + g(F ⊔ E, U ⊔ W) = g(F, U) + g(E, W)`,
    3. Maximality of `g(E, W)` (`g(F ⊔ E, U ⊔ W) ≤ g(E, W)`) forces **`g(F, U) ≤ g(F ⊓ E, U ⊓ W)`**! -/
theorem p047_compatible_subspace_gap_survival {k V₁ V₂ I : Type*} [Field k]
    [AddCommGroup V₁] [Module k V₁] [FiniteDimensional k V₁]
    [AddCommGroup V₂] [Module k V₂] [FiniteDimensional k V₂]
    (Φ : I → (V₁ →ₗ[k] V₂))
    (F E : Submodule k V₁) (U W : Submodule k V₂) :
    (MapsInto Φ F U → MapsInto Φ E W →
      MapsInto Φ (F ⊔ E) (U ⊔ W) ∧ MapsInto Φ (F ⊓ E) (U ⊓ W)) ∧
    (subspaceGap (F ⊓ E) (U ⊓ W) + subspaceGap (F ⊔ E) (U ⊔ W) =
      subspaceGap F U + subspaceGap E W) ∧
    (subspaceGap (F ⊔ E) (U ⊔ W) ≤ subspaceGap E W →
      subspaceGap F U ≤ subspaceGap (F ⊓ E) (U ⊓ W)) := by
  have hmod₁ := Comp13.universal_modular_subspace_law F E
  have hmod₂ := Comp13.universal_modular_subspace_law U W
  have hgap_eq : subspaceGap (F ⊓ E) (U ⊓ W) + subspaceGap (F ⊔ E) (U ⊔ W) =
      subspaceGap F U + subspaceGap E W := by
    unfold subspaceGap
    omega
  refine ⟨?_, hgap_eq, fun hmax => by omega⟩
  intro hFU hEW
  constructor
  · intro i x hx
    rcases Submodule.mem_sup.mp hx with ⟨y, hy, z, hz, rfl⟩
    rw [map_add]
    exact Submodule.add_mem_sup (hFU i y hy) (hEW i z hz)
  · intro i x hx
    exact ⟨hFU i x hx.1, hEW i x hx.2⟩

/-- Involutive Selector Self-Undo & Agreement-Test Commutator Theorem (`Synthesis.md` §5 line 72):
    1. For involutions `a, b : S → S`, `a (b s) = b (a s) ↔ a (b (a s)) = b s`,
    2. An involution `a` preserves its own disagreement bit `decide (a s ≠ s)`, so ANY controller
       `ctrlStep s := if sel (decide (a s ≠ s)) then a s else s` whose decision to apply `a` depends
       only on `a`'s disagreement bit immediately undoes its own action (`ctrlStep (ctrlStep s) = s`)! -/
theorem involutive_selector_self_undo_and_commutator_iff {S : Type*} [DecidableEq S]
    (a b : S → S) (ha : ∀ s : S, a (a s) = s) :
    (∀ s : S, a (b s) = b (a s) ↔ a (b (a s)) = b s) ∧
    (∀ s : S, decide (a (a s) ≠ a s) = decide (a s ≠ s)) ∧
    (∀ (sel : Bool → Bool) (s : S),
      let ctrlStep := fun x : S => if sel (decide (a x ≠ x)) then a x else x
      ctrlStep (ctrlStep s) = s) := by
  have hdis : ∀ s : S, decide (a (a s) ≠ a s) = decide (a s ≠ s) := by
    intro s
    rw [ha s]
    apply decide_eq_decide.mpr
    exact ⟨Ne.symm, Ne.symm⟩
  refine ⟨?_, hdis, ?_⟩
  · intro s
    constructor
    · intro h
      rw [← h, ha (b s)]
    · intro h
      rw [← h, ha (b (a s))]
  · intro sel s
    dsimp only
    by_cases hsel : sel (decide (a s ≠ s)) = true
    · rw [ite_eq_left hsel, hdis s, ite_eq_left hsel, ha s]
    · rw [ite_eq_right hsel, ite_eq_right hsel]

/-! ## Section 4D: Level-6 Obelisk Classical Shared-Source CHSH `±2` Bound vs Noncommutative
    Landau–Tsirelson Commutator-Square Identity & Rational Pauli `14/5` / `8` Witnesses (`Synthesis.md` §3) -/

/-- Local hidden-variable CHSH combination `a₀(l) b₀(l) + a₀(l) b₁(l) + a₁(l) b₀(l) - a₁(l) b₁(l)`. -/
def chshLocal {Λ : Type*} (a₀ a₁ b₀ b₁ : Λ → ℚ) (l : Λ) : ℚ :=
  a₀ l * b₀ l + a₀ l * b₁ l + a₁ l * b₀ l - a₁ l * b₁ l

/-- Universal Classical Shared-Source CHSH Convex-Mixture `±2` Bound (`Synthesis.md` §3 line 47):
    For ANY finite shared hidden-variable space `Λ`, ANY local responses `a₀, a₁, b₀, b₁ : Λ → [-1, 1]`,
    and ANY shared-source probability distribution `p : ProbDist Λ`:
    1. Every deterministic fiber value satisfies `|chshLocal a₀ a₁ b₀ b₁ l| ≤ 2`, and
    2. Every convex shared-source expectation satisfies
       `|∑ l : Λ, p.val l * chshLocal a₀ a₁ b₀ b₁ l| ≤ 2`. -/
theorem classical_chsh_shared_source_bound {Λ : Type*} [Fintype Λ]
    (a₀ a₁ b₀ b₁ : Λ → ℚ)
    (ha₀ : ∀ l : Λ, |a₀ l| ≤ 1) (ha₁ : ∀ l : Λ, |a₁ l| ≤ 1)
    (hb₀ : ∀ l : Λ, |b₀ l| ≤ 1) (hb₁ : ∀ l : Λ, |b₁ l| ≤ 1)
    (p : Lane2.ChromaticCutBlindness.ProbDist Λ) :
    (∀ l : Λ, |chshLocal a₀ a₁ b₀ b₁ l| ≤ 2) ∧
    |∑ l : Λ, p.val l * chshLocal a₀ a₁ b₀ b₁ l| ≤ 2 := by
  have hpt : ∀ l : Λ, |chshLocal a₀ a₁ b₀ b₁ l| ≤ 2 := by
    intro l
    obtain ⟨hb0_lo, hb0_hi⟩ := abs_le.mp (hb₀ l)
    obtain ⟨hb1_lo, hb1_hi⟩ := abs_le.mp (hb₁ l)
    have hfac : chshLocal a₀ a₁ b₀ b₁ l =
        a₀ l * (b₀ l + b₁ l) + a₁ l * (b₀ l - b₁ l) := by
      unfold chshLocal
      ring
    have hsum_abs : |b₀ l + b₁ l| + |b₀ l - b₁ l| ≤ 2 := by
      by_cases h1 : 0 ≤ b₀ l + b₁ l <;> by_cases h2 : 0 ≤ b₀ l - b₁ l
      · rw [abs_of_nonneg h1, abs_of_nonneg h2]; linarith
      · rw [abs_of_nonneg h1, abs_of_neg (lt_of_not_ge h2)]; linarith
      · rw [abs_of_neg (lt_of_not_ge h1), abs_of_nonneg h2]; linarith
      · rw [abs_of_neg (lt_of_not_ge h1), abs_of_neg (lt_of_not_ge h2)]; linarith
    rw [hfac]
    calc |a₀ l * (b₀ l + b₁ l) + a₁ l * (b₀ l - b₁ l)|
        ≤ |a₀ l * (b₀ l + b₁ l)| + |a₁ l * (b₀ l - b₁ l)| := abs_add_le _ _
      _ = |a₀ l| * |b₀ l + b₁ l| + |a₁ l| * |b₀ l - b₁ l| := by rw [abs_mul, abs_mul]
      _ ≤ 1 * |b₀ l + b₁ l| + 1 * |b₀ l - b₁ l| := by
          apply add_le_add
          · exact mul_le_mul_of_nonneg_right (ha₀ l) (abs_nonneg _)
          · exact mul_le_mul_of_nonneg_right (ha₁ l) (abs_nonneg _)
      _ = |b₀ l + b₁ l| + |b₀ l - b₁ l| := by ring
      _ ≤ 2 := hsum_abs
  refine ⟨hpt, abs_le.mpr ⟨?_, ?_⟩⟩
  · calc (-2 : ℚ) = (∑ l : Λ, p.val l) * (-2) := by rw [p.property.2]; ring
      _ = ∑ l : Λ, p.val l * (-2) := Finset.sum_mul _ _ _
      _ ≤ ∑ l : Λ, p.val l * chshLocal a₀ a₁ b₀ b₁ l := by
          apply Finset.sum_le_sum
          intro l _
          exact mul_le_mul_of_nonneg_left (abs_le.mp (hpt l)).1 (p.property.1 l)
  · calc (∑ l : Λ, p.val l * chshLocal a₀ a₁ b₀ b₁ l)
        ≤ ∑ l : Λ, p.val l * 2 := by
          apply Finset.sum_le_sum
          intro l _
          exact mul_le_mul_of_nonneg_left (abs_le.mp (hpt l)).2 (p.property.1 l)
      _ = (∑ l : Λ, p.val l) * 2 := (Finset.sum_mul _ _ _).symm
      _ = 2 := by rw [p.property.2]; ring

/-- Noncommutative CHSH operator `A₀ B₀ + A₀ B₁ + A₁ B₀ - A₁ B₁` in any ring `R`. -/
def chshOp {R : Type*} [Ring R] (A₀ A₁ B₀ B₁ : R) : R :=
  A₀ * B₀ + A₀ * B₁ + A₁ * B₀ - A₁ * B₁

/-- Universal Noncommutative Landau–Tsirelson Commutator-Square Identity (`Synthesis.md` §3 line 47):
    In ANY unital associative ring `R`, for involutions `A₀, A₁, B₀, B₁ : R` (`X * X = 1`)
    with cross-commuting Alice and Bob generators (`A_i * B_j = B_j * A_i`):
    1. `C * C = 4 - (A₀ * A₁ - A₁ * A₀) * (B₀ * B₁ - B₁ * B₀)` where `C = chshOp A₀ A₁ B₀ B₁`,
    2. **Assumption-Stripping Commutative Collapse**: Whenever either Alice's observables commute
       (`A₀ * A₁ = A₁ * A₀`) or Bob's observables commute (`B₀ * B₁ = B₁ * B₀`), `C * C = 4`! -/
theorem noncommutative_tsirelson_commutator_square_identity {R : Type*} [Ring R]
    (A₀ A₁ B₀ B₁ : R)
    (hA₀ : A₀ * A₀ = 1) (hA₁ : A₁ * A₁ = 1)
    (hB₀ : B₀ * B₀ = 1) (hB₁ : B₁ * B₁ = 1)
    (h00 : A₀ * B₀ = B₀ * A₀) (h01 : A₀ * B₁ = B₁ * A₀)
    (h10 : A₁ * B₀ = B₀ * A₁) (h11 : A₁ * B₁ = B₁ * A₁) :
    let C := chshOp A₀ A₁ B₀ B₁
    C * C = (4 : R) - (A₀ * A₁ - A₁ * A₀) * (B₀ * B₁ - B₁ * B₀) ∧
    ((A₀ * A₁ = A₁ * A₀ ∨ B₀ * B₁ = B₁ * B₀) → C * C = (4 : R)) := by
  intro C
  let P : R := B₀ + B₁
  let M : R := B₀ - B₁
  have hC_eq : C = A₀ * P + A₁ * M := by
    dsimp [C, chshOp, P, M]
    simp only [mul_add, mul_sub]
    abel
  have hPA₀ : P * A₀ = A₀ * P := by
    dsimp [P]; rw [add_mul, mul_add, h00, h01]
  have hPA₁ : P * A₁ = A₁ * P := by
    dsimp [P]; rw [add_mul, mul_add, h10, h11]
  have hMA₀ : M * A₀ = A₀ * M := by
    dsimp [M]; rw [sub_mul, mul_sub, h00, h01]
  have hMA₁ : M * A₁ = A₁ * M := by
    dsimp [M]; rw [sub_mul, mul_sub, h10, h11]
  have hPP_MM : P * P + M * M = (4 : R) := by
    dsimp [P, M]
    simp only [add_mul, mul_add, sub_mul, mul_sub, hB₀, hB₁]
    have h4 : (1 : R) + 1 + 1 + 1 = (4 : R) := by norm_num
    rw [← h4]
    abel
  have hPM : P * M = - (B₀ * B₁ - B₁ * B₀) := by
    dsimp [P, M]
    simp only [add_mul, mul_sub, hB₀, hB₁]
    abel
  have hMP : M * P = B₀ * B₁ - B₁ * B₀ := by
    dsimp [P, M]
    simp only [sub_mul, mul_add, hB₀, hB₁]
    abel
  have ht00 : (A₀ * P) * (A₀ * P) = P * P := by
    calc (A₀ * P) * (A₀ * P) = A₀ * (P * A₀) * P := by simp only [mul_assoc]
      _ = (A₀ * A₀) * (P * P) := by rw [hPA₀]; simp only [mul_assoc]
      _ = P * P := by rw [hA₀, one_mul]
  have ht11 : (A₁ * M) * (A₁ * M) = M * M := by
    calc (A₁ * M) * (A₁ * M) = A₁ * (M * A₁) * M := by simp only [mul_assoc]
      _ = (A₁ * A₁) * (M * M) := by rw [hMA₁]; simp only [mul_assoc]
      _ = M * M := by rw [hA₁, one_mul]
  have ht01 : (A₀ * P) * (A₁ * M) = - ((A₀ * A₁) * (B₀ * B₁ - B₁ * B₀)) := by
    calc (A₀ * P) * (A₁ * M) = A₀ * (P * A₁) * M := by simp only [mul_assoc]
      _ = (A₀ * A₁) * (P * M) := by rw [hPA₁]; simp only [mul_assoc]
      _ = - ((A₀ * A₁) * (B₀ * B₁ - B₁ * B₀)) := by rw [hPM, mul_neg]
  have ht10 : (A₁ * M) * (A₀ * P) = (A₁ * A₀) * (B₀ * B₁ - B₁ * B₀) := by
    calc (A₁ * M) * (A₀ * P) = A₁ * (M * A₀) * P := by simp only [mul_assoc]
      _ = (A₁ * A₀) * (M * P) := by rw [hMA₀]; simp only [mul_assoc]
      _ = (A₁ * A₀) * (B₀ * B₁ - B₁ * B₀) := by rw [hMP]
  have hmain : C * C = (4 : R) - (A₀ * A₁ - A₁ * A₀) * (B₀ * B₁ - B₁ * B₀) := by
    calc C * C = (A₀ * P + A₁ * M) * (A₀ * P + A₁ * M) := by rw [hC_eq]
      _ = (A₀ * P) * (A₀ * P) + (A₀ * P) * (A₁ * M) +
            ((A₁ * M) * (A₀ * P) + (A₁ * M) * (A₁ * M)) := by
          simp only [add_mul, mul_add]
          abel
      _ = (P * P + M * M) - ((A₀ * A₁) * (B₀ * B₁ - B₁ * B₀) -
            (A₁ * A₀) * (B₀ * B₁ - B₁ * B₀)) := by
          rw [ht00, ht01, ht10, ht11]
          abel
      _ = (4 : R) - (A₀ * A₁ - A₁ * A₀) * (B₀ * B₁ - B₁ * B₀) := by
          rw [hPP_MM, sub_mul]
  refine ⟨hmain, ?_⟩
  rintro (hA | hB)
  · rw [hmain, hA, sub_self, zero_mul, sub_zero]
  · rw [hmain, hB, sub_self, mul_zero, sub_zero]

/-- Two-qubit Kronecker Pauli matrices `Z ⊗ I, X ⊗ I, I ⊗ Z, I ⊗ X` on `ℚ^4`. -/
def pauliZI : Matrix (Fin 4) (Fin 4) ℚ :=
  !![1, 0, 0, 0;
     0, 1, 0, 0;
     0, 0, -1, 0;
     0, 0, 0, -1]

def pauliXI : Matrix (Fin 4) (Fin 4) ℚ :=
  !![0, 0, 1, 0;
     0, 0, 0, 1;
     1, 0, 0, 0;
     0, 1, 0, 0]

def pauliIZ : Matrix (Fin 4) (Fin 4) ℚ :=
  !![1, 0, 0, 0;
     0, -1, 0, 0;
     0, 0, 1, 0;
     0, 0, 0, -1]

def pauliIX : Matrix (Fin 4) (Fin 4) ℚ :=
  !![0, 1, 0, 0;
     1, 0, 0, 0;
     0, 0, 0, 1;
     0, 0, 1, 0]

/-- Concrete Rational Pauli CHSH Violation (`14/5 > 2`) & Tsirelson Squared Ceiling `8` Witness
    (`Synthesis.md` §3 line 47):
    1. **Pure Rational Bell Violation (`14/5 = 2.8 > 2`)**: Using the `(4/5, 3/5)` rational
       Pythagorean Pauli involutions `B₀ = (4/5)(I ⊗ Z) + (3/5)(I ⊗ X)` and
       `B₁ = (4/5)(I ⊗ Z) - (3/5)(I ⊗ X)` commuting with `A₀ = Z ⊗ I, A₁ = X ⊗ I`, all four
       generators square to `1`, cross-commute, and satisfy
       `C_pyth.mulVec ![1, 0, 0, 1] = (14 / 5 : ℚ) • ![1, 0, 0, 1]` (`14 / 5 > 2`, strictly
       breaking the universal classical shared-source ceiling `2` over pure `ℚ`!),
    2. **Exact Tsirelson Squared Ceiling `8` (`(2√2)^2 = 8 > 4`)**: Using the integer Pauli
       involutions `(pauliZI, pauliXI, pauliIZ, pauliIX)`, `(C_max * C_max).mulVec ![0, 1, 1, 0] =
       (8 : ℚ) • ![0, 1, 1, 0]`, attaining Tsirelson's maximal commutator-square eigenvalue `8`! -/
theorem rational_pauli_chsh_violation_and_tsirelson_eight :
    let B₀ : Matrix (Fin 4) (Fin 4) ℚ := (4 / 5 : ℚ) • pauliIZ + (3 / 5 : ℚ) • pauliIX
    let B₁ : Matrix (Fin 4) (Fin 4) ℚ := (4 / 5 : ℚ) • pauliIZ - (3 / 5 : ℚ) • pauliIX
    let C_pyth := chshOp pauliZI pauliXI B₀ B₁
    let C_max := chshOp pauliZI pauliXI pauliIZ pauliIX
    (pauliZI * pauliZI = 1 ∧ pauliXI * pauliXI = 1 ∧ B₀ * B₀ = 1 ∧ B₁ * B₁ = 1) ∧
    (pauliZI * B₀ = B₀ * pauliZI ∧ pauliZI * B₁ = B₁ * pauliZI ∧
     pauliXI * B₀ = B₀ * pauliXI ∧ pauliXI * B₁ = B₁ * pauliXI) ∧
    (C_pyth.mulVec ![1, 0, 0, 1] = (14 / 5 : ℚ) • (![1, 0, 0, 1] : Fin 4 → ℚ) ∧
     (2 : ℚ) < 14 / 5) ∧
    ((C_max * C_max).mulVec ![0, 1, 1, 0] = (8 : ℚ) • (![0, 1, 1, 0] : Fin 4 → ℚ)) := by
  intro B₀ B₁ C_pyth C_max
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ⟨?_, ?_, ?_, ?_⟩, ⟨?_, by norm_num⟩, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [pauliZI, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [pauliXI, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₀, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₁, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₀, pauliZI, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₁, pauliZI, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₀, pauliXI, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j; fin_cases i <;> fin_cases j <;>
      norm_num [B₁, pauliXI, pauliIZ, pauliIX, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i; fin_cases i <;>
      norm_num [C_pyth, chshOp, B₀, B₁, pauliZI, pauliXI, pauliIZ, pauliIX,
        Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i; fin_cases i <;>
      norm_num [C_max, chshOp, pauliZI, pauliXI, pauliIZ, pauliIX,
        Matrix.mulVec, dotProduct, Matrix.mul_apply, Fin.sum_univ_four]

/-! ## Section 4E: Level-7 Obelisk Partial-Transpose Complete-Positivity Failure (`C041`, `Carrier.md` §2),
    Finite-Cutoff Bernoulli Tolerance Amplification (`Carrier.md` §4), &
    Shared-Correction Block-Triangular Congruence / `(2, 0)` Slice Obstruction (`Synthesis.md` §4) -/

/-- Partial transpose `(id₂ ⊗ transpose₂)` on two-qubit `4 × 4` matrices (`Fin 4 ≃ Fin 2 × Fin 2`),
    transposing Bob's low-bit index `i % 2 ↔ j % 2` inside each `2 × 2` Alice block. -/
def partialTranspose4 (M : Matrix (Fin 4) (Fin 4) ℚ) : Matrix (Fin 4) (Fin 4) ℚ :=
  fun i j =>
    M ⟨2 * (i.val / 2) + j.val % 2, by have := i.isLt; have := j.isLt; omega⟩
      ⟨2 * (j.val / 2) + i.val % 2, by have := i.isLt; have := j.isLt; omega⟩

/-- Normalized maximally entangled two-qubit Bell density matrix `(1/2) |Φ⁺⟩⟨Φ⁺|` over `ℚ`. -/
def bellState4 : Matrix (Fin 4) (Fin 4) ℚ :=
  (1 / 2 : ℚ) • !![1, 0, 0, 1;
                   0, 0, 0, 0;
                   0, 0, 0, 0;
                   1, 0, 0, 1]

/-- Explicit `2 × 2` Kronecker tensor product `(X ⊗ Y)_{2a+b, 2a'+b'}` on `ℚ^4`. -/
def kron2x2 (X Y : Matrix (Fin 2) (Fin 2) ℚ) : Matrix (Fin 4) (Fin 4) ℚ :=
  fun i j =>
    X ⟨i.val / 2, by have := i.isLt; omega⟩ ⟨j.val / 2, by have := j.isLt; omega⟩ *
    Y ⟨i.val % 2, by have := i.isLt; omega⟩ ⟨j.val % 2, by have := j.isLt; omega⟩

/-- Complete-Positivity Failure of Transposition (`Carrier.md` §2 line 21, `C041`):
    1. **Positivity Preservation Alone**: On ANY finite dimension `I`, matrix transposition
       preserves every quadratic form (`x ⬝ᵥ (Mᵀ x) = x ⬝ᵥ (M x)`), so `M` is PSD iff `Mᵀ` is PSD.
    2. **Kronecker Action `(id₂ ⊗ transpose₂)`**: On every tensor product `kron2x2 A B`,
       `partialTranspose4` equals `kron2x2 A Bᵀ`.
    3. **Entangled Negativity (`-1/2` Eigenvalue)**: `bellState4` has unit trace, is symmetric, and
       is positive semidefinite (`∀ w, 0 ≤ w ⬝ᵥ (bellState4 w)`), YET `(partialTranspose4 bellState4)`
       acts on the antisymmetric singlet `![0, 1, -1, 0]` with **eigenvalue `-1 / 2 < 0`**
       (`singlet ⬝ᵥ ((partialTranspose4 bellState4) singlet) = -1 < 0`)! -/
theorem partial_transpose_positivity_vs_entangled_negativity :
    (∀ {I : Type} [Fintype I] (M : Matrix I I ℚ) (x : I → ℚ),
      x ⬝ᵥ (M.transpose.mulVec x) = x ⬝ᵥ (M.mulVec x)) ∧
    (∀ (A B : Matrix (Fin 2) (Fin 2) ℚ),
      partialTranspose4 (kron2x2 A B) = kron2x2 A B.transpose) ∧
    ((∑ i : Fin 4, bellState4 i i = 1) ∧
     bellState4.transpose = bellState4 ∧
     (∀ w : Fin 4 → ℚ, 0 ≤ w ⬝ᵥ (bellState4.mulVec w)) ∧
     (partialTranspose4 bellState4).mulVec ![0, 1, -1, 0] =
       (-1 / 2 : ℚ) • (![0, 1, -1, 0] : Fin 4 → ℚ) ∧
     (![0, 1, -1, 0] : Fin 4 → ℚ) ⬝ᵥ ((partialTranspose4 bellState4).mulVec ![0, 1, -1, 0]) = -1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro I _ M x
    simp only [Matrix.mulVec, dotProduct, Matrix.transpose_apply]
    have hl : (∑ i : I, x i * ∑ j : I, M j i * x j) =
        ∑ i : I, ∑ j : I, (x i * (M j i * x j)) := by
      apply Finset.sum_congr rfl
      intro i _
      rw [Finset.mul_sum]
    have hr : (∑ j : I, x j * ∑ i : I, M j i * x i) =
        ∑ j : I, ∑ i : I, (x j * (M j i * x i)) := by
      apply Finset.sum_congr rfl
      intro j _
      rw [Finset.mul_sum]
    rw [hl, hr, Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro j _
    apply Finset.sum_congr rfl
    intro i _
    ring
  · intro A B
    ext i j
    fin_cases i <;> fin_cases j <;> rfl
  · norm_num [bellState4, Fin.sum_univ_four]
  · ext i j; fin_cases i <;> fin_cases j <;> norm_num [bellState4]
  · intro w
    have hsq : w ⬝ᵥ (bellState4.mulVec w) = (1 / 2 : ℚ) * (w 0 + w 3) ^ 2 := by
      simp [bellState4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
      ring
    rw [hsq]
    positivity
  · ext i; fin_cases i <;>
      norm_num [partialTranspose4, bellState4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]
  · norm_num [partialTranspose4, bellState4, Matrix.mulVec, dotProduct, Fin.sum_univ_four]

/-- Length-`n` total-variation distance `1 - (1 - δ)^n` between independent Bernoulli(`0`) and
    Bernoulli(`δ`) 1-state processes (`Carrier.md` §4 line 45). -/
def bernoulliTV (δ : ℚ) (n : ℕ) : ℚ :=
  1 - (1 - δ) ^ n

private lemma bernoulliTV_le_mul {δ : ℚ} (h0 : 0 ≤ δ) (h1 : δ ≤ 1) :
    ∀ n : ℕ, bernoulliTV δ n ≤ (n : ℚ) * δ
  | 0 => by simp [bernoulliTV]
  | n + 1 => by
      have ih := bernoulliTV_le_mul h0 h1 n
      have hpow_le : (1 - δ) ^ n ≤ 1 := pow_le_one₀ (by linarith) (by linarith)
      have hmul_le : (1 - δ) ^ n * δ ≤ δ := by
        calc (1 - δ) ^ n * δ ≤ 1 * δ := mul_le_mul_of_nonneg_right hpow_le h0
          _ = δ := one_mul δ
      have hstep : bernoulliTV δ (n + 1) = bernoulliTV δ n + (1 - δ) ^ n * δ := by
        unfold bernoulliTV
        rw [pow_succ]
        ring
      rw [hstep]
      push_cast
      linarith

private lemma one_add_mul_le_pow {u : ℚ} (hu : 0 ≤ u) :
    ∀ n : ℕ, 1 + (n : ℚ) * u ≤ (1 + u) ^ n
  | 0 => by simp
  | n + 1 => by
      have ih := one_add_mul_le_pow hu n
      have h1_le : 1 ≤ 1 + (n : ℚ) * u := by
        have hn0 : (0 : ℚ) ≤ (n : ℚ) := Nat.cast_nonneg n
        linarith [mul_nonneg hn0 hu]
      have hpow_ge1 : 1 ≤ (1 + u) ^ n := le_trans h1_le ih
      have hmul_ge : u ≤ (1 + u) ^ n * u := by
        calc u = 1 * u := (one_mul u).symm
          _ ≤ (1 + u) ^ n * u := mul_le_mul_of_nonneg_right hpow_ge1 hu
      rw [pow_succ]
      push_cast
      linarith [(by ring : (1 + u) ^ n * (1 + u) = (1 + u) ^ n + (1 + u) ^ n * u)]

/-- Finite-Cutoff Bernoulli Tolerance Non-Reusability / Amplification Theorem (`Carrier.md` §4 line 45):
    1. **Arbitrarily Small at Any Fixed Finite Cutoff `N ≥ 1`**: For EVERY finite horizon `N ≥ 1`
       and EVERY tolerance `ε > 0`, choosing `δ = min 1 (ε / N) ∈ (0, 1]` makes `0 ≤ bernoulliTV δ k ≤ ε`
       for ALL word lengths `k ≤ N`,
    2. **Yet Amplifies Arbitrarily Close to `1` Later**: For EVERY `δ ∈ (0, 1]` and EVERY `η > 0`,
       there exists a longer horizon `M : ℕ` with `1 - η < bernoulliTV δ M` (`TV → 1`), proving
       approximate agreement at the exact stopping cutoff `N` cannot be extrapolated to all lengths! -/
theorem bernoulli_cutoff_tolerance_amplification :
    (∀ (N : ℕ), 1 ≤ N → ∀ (ε : ℚ), 0 < ε →
      ∃ δ : ℚ, 0 < δ ∧ δ ≤ 1 ∧ ∀ k : ℕ, k ≤ N → 0 ≤ bernoulliTV δ k ∧ bernoulliTV δ k ≤ ε) ∧
    (∀ (δ : ℚ), 0 < δ → δ ≤ 1 → ∀ (η : ℚ), 0 < η →
      ∃ M : ℕ, 1 - η < bernoulliTV δ M) := by
  refine ⟨?_, ?_⟩
  · intro N hN ε hε
    have hN_pos : (0 : ℚ) < (N : ℚ) := by exact_mod_cast (by omega : 0 < N)
    let δ : ℚ := min 1 (ε / (N : ℚ))
    have hδ_pos : 0 < δ := lt_min (by norm_num) (div_pos hε hN_pos)
    have hδ_le1 : δ ≤ 1 := min_le_left 1 _
    have hδ_le_div : δ ≤ ε / (N : ℚ) := min_le_right 1 _
    refine ⟨δ, hδ_pos, hδ_le1, ?_⟩
    intro k hk
    have hpow_le1 : (1 - δ) ^ k ≤ 1 := pow_le_one₀ (by linarith) (by linarith)
    have hnn : 0 ≤ bernoulliTV δ k := by
      unfold bernoulliTV; linarith
    have hk_le_N : (k : ℚ) ≤ (N : ℚ) := by exact_mod_cast hk
    have hle_ε : bernoulliTV δ k ≤ ε := by
      calc bernoulliTV δ k ≤ (k : ℚ) * δ := bernoulliTV_le_mul (le_of_lt hδ_pos) hδ_le1 k
        _ ≤ (N : ℚ) * δ := mul_le_mul_of_nonneg_right hk_le_N (le_of_lt hδ_pos)
        _ ≤ (N : ℚ) * (ε / (N : ℚ)) := mul_le_mul_of_nonneg_left hδ_le_div (le_of_lt hN_pos)
        _ = ε := mul_div_cancel₀ ε (ne_of_gt hN_pos)
    exact ⟨hnn, hle_ε⟩
  · intro δ hδ0 hδ1 η hη
    by_cases hδ_eq1 : δ = 1
    · subst hδ_eq1
      refine ⟨1, ?_⟩
      unfold bernoulliTV
      linarith
    · have hδ_lt1 : δ < 1 := lt_of_le_of_ne hδ1 hδ_eq1
      have h1m_pos : 0 < 1 - δ := by linarith
      let u : ℚ := δ / (1 - δ)
      have hu_pos : 0 < u := div_pos hδ0 h1m_pos
      obtain ⟨M, hM⟩ := exists_nat_gt (1 / (η * u))
      refine ⟨M, ?_⟩
      have h1pu : 1 + u = 1 / (1 - δ) := by
        dsimp [u]
        field_simp [ne_of_gt h1m_pos]
        ring
      have hMu : 1 / η < (M : ℚ) * u := by
        have h1 : (1 / (η * u)) * u < (M : ℚ) * u :=
          mul_lt_mul_of_pos_right hM hu_pos
        have h2 : (1 / (η * u)) * u = 1 / η := by
          field_simp [ne_of_gt hη, ne_of_gt hu_pos]
        linarith
      have hbern : 1 / η < (1 / (1 - δ)) ^ M := by
        have hb := one_add_mul_le_pow (le_of_lt hu_pos) M
        rw [h1pu] at hb
        linarith
      have hpow_pos : 0 < (1 - δ) ^ M := pow_pos h1m_pos M
      have hinv_pow : (1 / (1 - δ)) ^ M = 1 / ((1 - δ) ^ M) := one_div_pow (1 - δ) M
      rw [hinv_pow] at hbern
      have hlt_η : (1 - δ) ^ M < η := by
        have hm1 := mul_lt_mul_of_pos_right hbern hpow_pos
        rw [one_div_mul_cancel (ne_of_gt hpow_pos)] at hm1
        have hm2 := mul_lt_mul_of_pos_left hm1 hη
        have hcancel : η * (1 / η * (1 - δ) ^ M) = (1 - δ) ^ M := by
          field_simp [ne_of_gt hη]
        linarith
      unfold bernoulliTV
      linarith

/-- Shared-Correction Block-Triangular Congruence & `(2, 0)` Slice-Gluing Obstruction
    (`Synthesis.md` §4 line 58):
    1. **Universal Block-Triangular Congruence**: Over ANY commutative ring `R`, for block defect
       matrix `M = [[D, B], [Bᵀ, N]]` (`Nᵀ = N`) and invertible triangular matrix
       `P = [[1, -X], [0, 1]]` (`P_inv = [[1, X], [0, 1]]`),
       `P * M * Pᵀ = [[D - B Xᵀ - X Bᵀ + X N Xᵀ, B - X N], [(B - X N)ᵀ, N]]`
       (over `ZMod 2`, the upper-left block vanishes iff `D = B Xᵀ + X Bᵀ + X N Xᵀ`!).
    2. **Universal Characteristic-2 Un-Glueable `(2, 0)` XOR Slice Obstruction**: Over ANY nontrivial
       characteristic-2 commutative ring `R` (`(1 : R) + 1 = 0`, `(1 : R) ≠ 0`, e.g., `ZMod 2` or `𝔽_{2^k}`),
       exhibits two explicit functional slices `(D₁, B₁, N₁)` and `(D₂, B₂, N₂)` (`I = Fin 2, J = Fin 1`)
       that **each** possess a valid correction (`X₁ = !![0; 1]` and `X₂ = !![1; 1]`), yet their sum
       `(D₁ + D₂, B₁ + B₂, N₁ + N₂)` has `B₁ + B₂ = 0`, `N₁ + N₂ = 0` (**bottom/side rank `0`**), and
       `(D₁ + D₂).det = 1 ≠ 0` (**upper-left rank `2`**), allowing **NO** correction `X` whatsoever! -/
theorem shared_correction_triangular_congruence_and_slice_obstruction :
    (∀ {R I J : Type} [CommRing R]
        [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
        (D : Matrix I I R) (B : Matrix I J R) (N : Matrix J J R) (X : Matrix I J R),
      N.transpose = N →
      let P := Matrix.fromBlocks (1 : Matrix I I R) (-X) 0 (1 : Matrix J J R)
      let P_inv := Matrix.fromBlocks (1 : Matrix I I R) X 0 (1 : Matrix J J R)
      let M := Matrix.fromBlocks D B B.transpose N
      (P * P_inv = 1 ∧ P_inv * P = 1) ∧
      P * M * P.transpose =
        Matrix.fromBlocks
          (D - B * X.transpose - X * B.transpose + X * N * X.transpose)
          (B - X * N)
          (B - X * N).transpose
          N) ∧
    (∀ {R : Type} [CommRing R], (1 : R) + 1 = 0 → (1 : R) ≠ 0 →
      ∃ (D₁ D₂ : Matrix (Fin 2) (Fin 2) R)
        (B₁ B₂ : Matrix (Fin 2) (Fin 1) R)
        (N₁ N₂ : Matrix (Fin 1) (Fin 1) R),
      (∃ X₁ : Matrix (Fin 2) (Fin 1) R,
        D₁ = B₁ * X₁.transpose + X₁ * B₁.transpose + X₁ * N₁ * X₁.transpose) ∧
      (∃ X₂ : Matrix (Fin 2) (Fin 1) R,
        D₂ = B₂ * X₂.transpose + X₂ * B₂.transpose + X₂ * N₂ * X₂.transpose) ∧
      B₁ + B₂ = 0 ∧
      N₁ + N₂ = 0 ∧
      (D₁ + D₂).det = 1 ∧
      ¬ ∃ X : Matrix (Fin 2) (Fin 1) R,
          D₁ + D₂ = (B₁ + B₂) * X.transpose + X * (B₁ + B₂).transpose +
            X * (N₁ + N₂) * X.transpose) := by
  refine ⟨?_, ?_⟩
  · intro R I J _ _ _ _ _ D B N X hN P P_inv M
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · dsimp [P, P_inv]
      rw [Matrix.fromBlocks_multiply]
      simp [Matrix.fromBlocks_one]
    · dsimp [P, P_inv]
      rw [Matrix.fromBlocks_multiply]
      simp [Matrix.fromBlocks_one]
    · dsimp [P, M]
      rw [Matrix.fromBlocks_transpose, Matrix.fromBlocks_multiply, Matrix.fromBlocks_multiply]
      simp only [Matrix.transpose_one, Matrix.transpose_zero, Matrix.transpose_neg,
        Matrix.one_mul, Matrix.mul_one, Matrix.zero_mul, Matrix.mul_zero,
        Matrix.neg_mul, Matrix.mul_neg, zero_add]
      have h1 : D + -(X * B.transpose) + -((B + -(X * N)) * X.transpose) =
          D - B * X.transpose - X * B.transpose + X * N * X.transpose := by
        rw [Matrix.add_mul, Matrix.neg_mul]
        abel
      have h2 : B + -(X * N) = B - X * N := (sub_eq_add_neg B (X * N)).symm
      have h3 : B.transpose + -(N * X.transpose) = (B - X * N).transpose := by
        rw [Matrix.transpose_sub, Matrix.transpose_mul, hN, sub_eq_add_neg]
      rw [h1, h2, h3]
  · intro R _ hchar2 h10
    let D₁ : Matrix (Fin 2) (Fin 2) R := fun i j => if i = 0 ∧ j = 0 then 0 else 1
    let D₂ : Matrix (Fin 2) (Fin 2) R := fun i j => if i = j then 1 else 0
    let B₁ : Matrix (Fin 2) (Fin 1) R := fun i _ => if i = 0 then 1 else 0
    let B₂ : Matrix (Fin 2) (Fin 1) R := fun i _ => if i = 0 then 1 else 0
    let N₁ : Matrix (Fin 1) (Fin 1) R := fun _ _ => 1
    let N₂ : Matrix (Fin 1) (Fin 1) R := fun _ _ => 1
    let X₁ : Matrix (Fin 2) (Fin 1) R := fun i _ => if i = 0 then 0 else 1
    let X₂ : Matrix (Fin 2) (Fin 1) R := fun _ _ => 1
    have hB0 : B₁ + B₂ = 0 := by
      ext i j
      change B₁ i j + B₂ i j = 0
      fin_cases i <;> fin_cases j
      · exact hchar2
      · exact add_zero 0
    have hN0 : N₁ + N₂ = 0 := by
      ext i j
      change N₁ i j + N₂ i j = 0
      fin_cases i; fin_cases j
      exact hchar2
    have hneg1 : (-1 : R) = 1 := by
      calc (-1 : R) = -1 + (1 + 1) := by rw [hchar2, add_zero]
        _ = 1 := by ring
    have hX₁ : D₁ = B₁ * X₁.transpose + X₁ * B₁.transpose + X₁ * N₁ * X₁.transpose := by
      ext i j
      change D₁ i j =
        (∑ k : Fin 1, B₁ i k * X₁ j k) + (∑ k : Fin 1, X₁ i k * B₁ j k) +
          (∑ k : Fin 1, (∑ l : Fin 1, X₁ i l * N₁ l k) * X₁ j k)
      simp only [Fin.sum_univ_one]
      fin_cases i <;> fin_cases j <;> dsimp [D₁, B₁, N₁, X₁] <;> ring
    have hX₂ : D₂ = B₂ * X₂.transpose + X₂ * B₂.transpose + X₂ * N₂ * X₂.transpose := by
      ext i j
      change D₂ i j =
        (∑ k : Fin 1, B₂ i k * X₂ j k) + (∑ k : Fin 1, X₂ i k * B₂ j k) +
          (∑ k : Fin 1, (∑ l : Fin 1, X₂ i l * N₂ l k) * X₂ j k)
      simp only [Fin.sum_univ_one]
      fin_cases i <;> fin_cases j <;> dsimp [D₂, B₂, N₂, X₂]
      · simp only [mul_one]; rw [hchar2, zero_add]
      · simp only [mul_one, mul_zero, add_zero]; exact hchar2.symm
      · simp only [mul_one, zero_add]; exact hchar2.symm
      · ring
    have hdet : (D₁ + D₂).det = 1 := by
      rw [Matrix.det_fin_two]
      change (D₁ 0 0 + D₂ 0 0) * (D₁ 1 1 + D₂ 1 1) -
        (D₁ 0 1 + D₂ 0 1) * (D₁ 1 0 + D₂ 1 0) = 1
      dsimp [D₁, D₂]
      calc ((0 : R) + 1) * (1 + 1) - (1 + 0) * (1 + 0)
          = (1 + 1) - 1 := by ring
        _ = -1 := by rw [hchar2, zero_sub]
        _ = 1 := hneg1
    refine ⟨D₁, D₂, B₁, B₂, N₁, N₂, ⟨X₁, hX₁⟩, ⟨X₂, hX₂⟩, hB0, hN0, hdet, ?_⟩
    rintro ⟨X, hX⟩
    rw [hB0, hN0] at hX
    simp only [Matrix.zero_mul, Matrix.transpose_zero, Matrix.mul_zero, add_zero] at hX
    have h01 : (D₁ + D₂) 0 1 = 1 := by
      change D₁ 0 1 + D₂ 0 1 = 1
      dsimp [D₁, D₂]
      exact add_zero 1
    rw [hX] at h01
    exact h10 h01.symm

/-! ## Section 4F: Level-8 Five-Way Subgroup Averaging Commutation (`IndexTheorem.md` §2) & Unit-Overlap Rectangle Bound (`IndexTheorem.md` §5) -/

section SubgroupAveragingAndUnitOverlap

/-- Left-coset uniform subgroup averaging operator `(A_S f)(x) = (1 / |S|) ∑_{s ∈ S} f(s * x)` over `ℚ`
    (`IndexTheorem.md` §2 lines 55–62). -/
noncomputable def avgSubgroup {G : Type*} [Group G] [Fintype G]
    (S : Subgroup G) (f : G → ℚ) (x : G) : ℚ :=
  (1 / (Fintype.card S : ℚ)) * ∑ s ∈ subgroupFinset S, f (s * x)

private lemma sum_subgroupFinset_eq_univ {G : Type*} [Group G] [Fintype G]
    (S : Subgroup G) (φ : G → ℚ) :
    ∑ g ∈ subgroupFinset S, φ g = ∑ s : S, φ s.val := by
  symm
  apply Finset.sum_bij (fun (s : S) _ => s.val)
  · intro s _; exact (mem_subgroupFinset S s.val).mpr s.2
  · intro s₁ _ s₂ _ h; exact Subtype.ext h
  · intro g hg; exact ⟨⟨g, (mem_subgroupFinset S g).mp hg⟩, Finset.mem_univ _, rfl⟩
  · intro _ _; rfl

private lemma sum_subgroup_mul_eq_card_inf_mul_sum_prodFinset
    {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) (ψ : G → ℚ) :
    (∑ h : H, ∑ k : K, ψ (h.val * k.val)) =
      (Fintype.card (H ⊓ K : Subgroup G) : ℚ) * ∑ g ∈ prodFinset H K, ψ g := by
  let fiber : G → Finset (H × K) :=
    fun g => Finset.univ.filter (fun p : H × K => p.1.val * p.2.val = g)
  have hfiber_card : ∀ g ∈ prodFinset H K,
      (fiber g).card = Fintype.card (H ⊓ K : Subgroup G) := by
    intro g hg
    obtain ⟨h₀, hh₀, k₀, hk₀, hmul₀⟩ := (mem_prodFinset H K g).mp hg
    symm
    rw [← Finset.card_univ]
    apply Finset.card_bij
      (fun (d : (H ⊓ K : Subgroup G)) _ =>
        ((⟨h₀ * d.val, H.mul_mem hh₀ d.2.1⟩ : H),
         (⟨d.val⁻¹ * k₀, K.mul_mem (K.inv_mem d.2.2) hk₀⟩ : K)))
    · intro d _
      simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and]
      calc (h₀ * d.val) * (d.val⁻¹ * k₀) = h₀ * k₀ := by group
        _ = g := hmul₀
    · intro d₁ _ d₂ _ heq
      have h1 : h₀ * d₁.val = h₀ * d₂.val := congrArg (fun p : H × K => p.1.val) heq
      exact Subtype.ext (mul_left_cancel h1)
    · intro p hp
      rcases p with ⟨h, k⟩
      simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and] at hp
      have hhk : h.val * k.val = h₀ * k₀ := hp.trans hmul₀.symm
      have hdH : h₀⁻¹ * h.val ∈ H := H.mul_mem (H.inv_mem hh₀) h.2
      have hd_eq : h₀⁻¹ * h.val = k₀ * k.val⁻¹ := by
        calc h₀⁻¹ * h.val = h₀⁻¹ * (h.val * k.val) * k.val⁻¹ := by group
          _ = h₀⁻¹ * (h₀ * k₀) * k.val⁻¹ := by rw [hhk]
          _ = k₀ * k.val⁻¹ := by group
      have hdK : h₀⁻¹ * h.val ∈ K := by
        rw [hd_eq]; exact K.mul_mem hk₀ (K.inv_mem k.2)
      refine ⟨⟨h₀⁻¹ * h.val, ⟨hdH, hdK⟩⟩, Finset.mem_univ _, ?_⟩
      apply Prod.ext
      · apply Subtype.ext; dsimp; group
      · apply Subtype.ext; dsimp
        calc (h₀⁻¹ * h.val)⁻¹ * k₀ = h.val⁻¹ * (h₀ * k₀) := by group
          _ = h.val⁻¹ * (h.val * k.val) := by rw [← hhk]
          _ = k.val := by group
  have hbi : (prodFinset H K).biUnion fiber = (Finset.univ : Finset (H × K)) := by
    ext p
    simp only [Finset.mem_biUnion, fiber, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
    exact ⟨p.1.val * p.2.val, (mem_prodFinset H K _).mpr ⟨p.1.val, p.1.2, p.2.val, p.2.2, rfl⟩, rfl⟩
  have hdisj : ∀ g₁ ∈ prodFinset H K, ∀ g₂ ∈ prodFinset H K, g₁ ≠ g₂ →
      Disjoint (fiber g₁) (fiber g₂) := by
    intro g₁ _ g₂ _ hne
    rw [Finset.disjoint_left]
    intro p hp₁ hp₂
    simp only [fiber, Finset.mem_filter, Finset.mem_univ, true_and] at hp₁ hp₂
    exact hne (hp₁.symm.trans hp₂)
  calc (∑ h : H, ∑ k : K, ψ (h.val * k.val))
      = ∑ p ∈ (Finset.univ : Finset (H × K)), ψ (p.1.val * p.2.val) :=
        (Fintype.sum_prod_type (fun p : H × K => ψ (p.1.val * p.2.val))).symm
    _ = ∑ p ∈ (prodFinset H K).biUnion fiber, ψ (p.1.val * p.2.val) := by rw [hbi]
    _ = ∑ g ∈ prodFinset H K, ∑ p ∈ fiber g, ψ (p.1.val * p.2.val) :=
        Finset.sum_biUnion hdisj
    _ = ∑ g ∈ prodFinset H K, (Fintype.card (H ⊓ K : Subgroup G) : ℚ) * ψ g := by
        apply Finset.sum_congr rfl
        intro g hg
        have hconst : ∀ p ∈ fiber g, ψ (p.1.val * p.2.val) = ψ g := by
          intro p hp
          rw [(Finset.mem_filter.mp hp).2]
        rw [Finset.sum_congr rfl hconst, Finset.sum_const, nsmul_eq_mul, hfiber_card g hg]
    _ = (Fintype.card (H ⊓ K : Subgroup G) : ℚ) * ∑ g ∈ prodFinset H K, ψ g := by
        rw [← Finset.mul_sum]

/-- Unconditional Two-Stage Subgroup Averaging Representation Identity:
    For **EVERY** pair of subgroups `H, K ≤ G` (even non-permutable ones!), the composed averaging
    operator `avgSubgroup H (avgSubgroup K f)` is the exact uniform average over the product set
    `K * H` (`prodFinset K H`), because every element of `K * H` has uniformly `|K ⊓ H|` factorizations! -/
theorem avgSubgroup_comp_eq_uniform_prodFinset
    {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) (f : G → ℚ) (x : G) :
    avgSubgroup H (avgSubgroup K f) x =
      (1 / ((prodFinset K H).card : ℚ)) * ∑ g ∈ prodFinset K H, f (g * x) := by
  unfold avgSubgroup
  rw [sum_subgroupFinset_eq_univ H]
  have hinner : ∀ h : H,
      (1 / (Fintype.card K : ℚ)) * (∑ s ∈ subgroupFinset K, f (s * (h.val * x))) =
        (1 / (Fintype.card K : ℚ)) * ∑ k : K, f ((k.val * h.val) * x) := by
    intro h
    rw [sum_subgroupFinset_eq_univ K]
    congr 1
    apply Finset.sum_congr rfl
    intro k _
    rw [mul_assoc]
  simp_rw [hinner, ← Finset.mul_sum]
  rw [Finset.sum_comm]
  rw [sum_subgroup_mul_eq_card_inf_mul_sum_prodFinset K H (fun g => f (g * x))]
  have hlaw := subgroup_product_cardinality_law K H
  have hlaw_q : ((prodFinset K H).card : ℚ) * (Fintype.card (K ⊓ H : Subgroup G) : ℚ) =
      (Fintype.card K : ℚ) * (Fintype.card H : ℚ) := by
    exact_mod_cast hlaw
  have hH_ne : (Fintype.card H : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hK_ne : (Fintype.card K : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have hP_ne : ((prodFinset K H).card : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Nat.ne_of_gt (prodFinset_card_pos K H))
  have hcoef : (1 / (Fintype.card H : ℚ)) *
      ((1 / (Fintype.card K : ℚ)) * (Fintype.card (K ⊓ H : Subgroup G) : ℚ)) =
      1 / ((prodFinset K H).card : ℚ) := by
    field_simp [hH_ne, hK_ne, hP_ne]
    linarith [hlaw_q]
  calc (1 / (Fintype.card H : ℚ)) *
        ((1 / (Fintype.card K : ℚ)) *
          ((Fintype.card (K ⊓ H : Subgroup G) : ℚ) * ∑ g ∈ prodFinset K H, f (g * x)))
      = ((1 / (Fintype.card H : ℚ)) *
          ((1 / (Fintype.card K : ℚ)) * (Fintype.card (K ⊓ H : Subgroup G) : ℚ))) *
          ∑ g ∈ prodFinset K H, f (g * x) := by ring
    _ = (1 / ((prodFinset K H).card : ℚ)) * ∑ g ∈ prodFinset K H, f (g * x) := by rw [hcoef]

private lemma sum_indicator_inv_eq_ite {G : Type*} [Group G] [Fintype G]
    (S : Finset G) (g : G) :
    (∑ u ∈ S, (if u * g⁻¹ = 1 then (1 : ℚ) else 0)) = if g ∈ S then 1 else 0 := by
  have hcond : ∀ u : G, (u * g⁻¹ = 1) ↔ (u = g) := fun u => mul_inv_eq_one
  simp_rw [hcond]
  exact Finset.sum_ite_eq' S g (fun _ => (1 : ℚ))

/-- Five-Way Subgroup Permutability & Averaging-Operator Commutation Equivalence
    (`IndexTheorem.md` §2 lines 55–62):
    For ANY finite group `G` and subgroups `H, K ≤ G`, all FIVE conditions are equivalent:
    1. Setwise subgroup permutability: `H * K = K * H` (`prodFinset H K = prodFinset K H`).
    2. Join saturation: `H * K = H ⊔ K` (`prodFinset H K = subgroupFinset (H ⊔ K)`).
    3. Zero product-cardinality deficit: `|H| * |K| = |H ⊔ K| * |H ⊓ K|`.
    4. Exact join projection: `∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup (H ⊔ K) f`.
    5. Averaging operator commutation: `∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup K (avgSubgroup H f)`. -/
theorem five_way_subgroup_averaging_commutation_iff
    {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    (prodFinset H K = prodFinset K H ↔ prodFinset H K = subgroupFinset (H ⊔ K)) ∧
    (prodFinset H K = subgroupFinset (H ⊔ K) ↔
      Fintype.card H * Fintype.card K =
        Fintype.card (H ⊔ K : Subgroup G) * Fintype.card (H ⊓ K : Subgroup G)) ∧
    (Fintype.card H * Fintype.card K =
        Fintype.card (H ⊔ K : Subgroup G) * Fintype.card (H ⊓ K : Subgroup G) ↔
      (∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup (H ⊔ K) f)) ∧
    ((∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup (H ⊔ K) f) ↔
      (∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup K (avgSubgroup H f))) ∧
    ((∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup K (avgSubgroup H f)) ↔
      prodFinset H K = prodFinset K H) := by
  have h12 : prodFinset H K = prodFinset K H ↔ prodFinset H K = subgroupFinset (H ⊔ K) := by
    constructor
    · intro hcomm
      have hcard : (prodFinset H K).card = (subgroupFinset (H ⊔ K)).card := by
        rw [subgroupFinset_card]
        exact (sensor_join_index_deficit H K).2.mpr hcomm
      exact Finset.eq_of_subset_of_card_le (prodFinset_subset_sup H K) (le_of_eq hcard.symm)
    · intro hsup
      have hcard : (prodFinset H K).card = Fintype.card (H ⊔ K : Subgroup G) := by
        rw [hsup, subgroupFinset_card]
      exact (sensor_join_index_deficit H K).2.mp hcard
  have h13 : prodFinset H K = prodFinset K H ↔
      Fintype.card H * Fintype.card K =
        Fintype.card (H ⊔ K : Subgroup G) * Fintype.card (H ⊓ K : Subgroup G) :=
    (subgroup_join_meet_product_deficit H K).2.symm
  have h14 : prodFinset H K = prodFinset K H ↔
      (∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup (H ⊔ K) f) := by
    constructor
    · intro hcomm f
      funext x
      rw [avgSubgroup_comp_eq_uniform_prodFinset H K f x]
      have hKH_eq : prodFinset K H = subgroupFinset (H ⊔ K) :=
        hcomm.symm.trans (h12.mp hcomm)
      rw [hKH_eq, subgroupFinset_card (H ⊔ K)]
      rfl
    · intro hall
      let f₀ : G → ℚ := fun z => if z = 1 then 1 else 0
      have hKH_sub : prodFinset K H ⊆ subgroupFinset (H ⊔ K) := by
        have h1 := prodFinset_subset_sup K H
        rwa [sup_comm] at h1
      have hsup_sub : subgroupFinset (H ⊔ K) ⊆ prodFinset K H := by
        intro g hg
        have hev := congrFun (hall f₀) g⁻¹
        rw [avgSubgroup_comp_eq_uniform_prodFinset H K f₀ g⁻¹] at hev
        unfold avgSubgroup at hev
        dsimp [f₀] at hev
        rw [sum_indicator_inv_eq_ite (prodFinset K H) g,
          sum_indicator_inv_eq_ite (subgroupFinset (H ⊔ K)) g] at hev
        simp only [hg, ↓reduceIte, mul_one] at hev
        have hpos_J : (0 : ℚ) < 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) :=
          one_div_pos.mpr (Nat.cast_pos.mpr Fintype.card_pos)
        by_contra hg_not
        simp only [hg_not, ↓reduceIte, mul_zero] at hev
        linarith
      have hKH_eq : prodFinset K H = subgroupFinset (H ⊔ K) :=
        Finset.Subset.antisymm hKH_sub hsup_sub
      have hcard_HK : (prodFinset H K).card = Fintype.card (H ⊔ K : Subgroup G) := by
        rw [prodFinset_card_swap H K, hKH_eq, subgroupFinset_card]
      exact (sensor_join_index_deficit H K).2.mp hcard_HK
  have h15 : prodFinset H K = prodFinset K H ↔
      (∀ f : G → ℚ, avgSubgroup H (avgSubgroup K f) = avgSubgroup K (avgSubgroup H f)) := by
    constructor
    · intro hcomm f
      funext x
      rw [avgSubgroup_comp_eq_uniform_prodFinset H K f x,
        avgSubgroup_comp_eq_uniform_prodFinset K H f x, hcomm]
    · intro hall
      let f₀ : G → ℚ := fun z => if z = 1 then 1 else 0
      ext g
      have hev := congrFun (hall f₀) g⁻¹
      rw [avgSubgroup_comp_eq_uniform_prodFinset H K f₀ g⁻¹,
        avgSubgroup_comp_eq_uniform_prodFinset K H f₀ g⁻¹] at hev
      dsimp [f₀] at hev
      rw [sum_indicator_inv_eq_ite (prodFinset K H) g,
        sum_indicator_inv_eq_ite (prodFinset H K) g] at hev
      have hpos_KH : (0 : ℚ) < 1 / ((prodFinset K H).card : ℚ) :=
        one_div_pos.mpr (Nat.cast_pos.mpr (prodFinset_card_pos K H))
      have hpos_HK : (0 : ℚ) < 1 / ((prodFinset H K).card : ℚ) :=
        one_div_pos.mpr (Nat.cast_pos.mpr (prodFinset_card_pos H K))
      constructor
      · intro hgHK
        by_contra hgKH
        simp only [hgHK, hgKH, ↓reduceIte, mul_one, mul_zero] at hev
        linarith
      · intro hgKH
        by_contra hgHK
        simp only [hgHK, hgKH, ↓reduceIte, mul_one, mul_zero] at hev
        linarith
  exact ⟨h12, h12.symm.trans h13, h13.symm.trans h14, h14.symm.trans h15, h15.symm⟩

/-- Universal Unit-Overlap Bipartite Incidence Rectangle Bound (`IndexTheorem.md` §5 line 115):
    In ANY finite bipartite incidence relation `R : U → V → Prop` with row degrees `≤ d`,
    column degrees `≤ d`, and pairwise row overlap `≤ 1` (`|N(u₁) ∩ N(u₂)| ≤ 1` for `u₁ ≠ u₂`),
    EVERY all-ones rectangle `A × B` (`∀ u ∈ A, ∀ v ∈ B, R u v`) has area **`A.card * B.card ≤ d`**
    (instantiating `d = 3` proves the `48`-site `3`-regular unit-overlap rectangle bound `b ≤ 3`,
    forbidding every `2 × 2` rectangle of area `4`)! -/
theorem bipartite_unit_overlap_rectangle_bound
    {U V : Type*} [Fintype U] [Fintype V] [DecidableEq U] [DecidableEq V]
    (R : U → V → Prop) [DecidableRel R] (d : ℕ)
    (hrow : ∀ u : U, (Finset.univ.filter (fun v : V => R u v)).card ≤ d)
    (hcol : ∀ v : V, (Finset.univ.filter (fun u : U => R u v)).card ≤ d)
    (hpair : ∀ u₁ u₂ : U, u₁ ≠ u₂ →
      (Finset.univ.filter (fun v : V => R u₁ v ∧ R u₂ v)).card ≤ 1)
    (A : Finset U) (B : Finset V) (hrect : ∀ u ∈ A, ∀ v ∈ B, R u v) :
    A.card * B.card ≤ d := by
  by_cases hA2 : 2 ≤ A.card
  · by_cases hB2 : 2 ≤ B.card
    · obtain ⟨u₁, hu₁, u₂, hu₂, hu_ne⟩ := Finset.one_lt_card.mp (by omega : 1 < A.card)
      obtain ⟨v₁, hv₁, v₂, hv₂, hv_ne⟩ := Finset.one_lt_card.mp (by omega : 1 < B.card)
      have hsub : ({v₁, v₂} : Finset V) ⊆
          Finset.univ.filter (fun v : V => R u₁ v ∧ R u₂ v) := by
        intro v hv
        rcases Finset.mem_insert.mp hv with hv1 | hv2
        · rw [hv1]
          exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hrect u₁ hu₁ v₁ hv₁, hrect u₂ hu₂ v₁ hv₁⟩
        · rw [Finset.mem_singleton.mp hv2]
          exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, hrect u₁ hu₁ v₂ hv₂, hrect u₂ hu₂ v₂ hv₂⟩
      have h2le : 2 ≤ (Finset.univ.filter (fun v : V => R u₁ v ∧ R u₂ v)).card := by
        have hc : ({v₁, v₂} : Finset V).card = 2 := Finset.card_pair hv_ne
        rw [← hc]
        exact Finset.card_le_card hsub
      have hle1 := hpair u₁ u₂ hu_ne
      omega
    · have hBle1 : B.card = 0 ∨ B.card = 1 := by omega
      rcases hBle1 with hB0 | hB1
      · rw [hB0, mul_zero]; exact Nat.zero_le d
      · obtain ⟨v₀, hv₀_eq⟩ := Finset.card_eq_one.mp hB1
        have hv₀ : v₀ ∈ B := by rw [hv₀_eq]; exact Finset.mem_singleton_self v₀
        have hA_sub : A ⊆ Finset.univ.filter (fun u : U => R u v₀) :=
          fun u hu => Finset.mem_filter.mpr ⟨Finset.mem_univ _, hrect u hu v₀ hv₀⟩
        have hA_le : A.card ≤ d := le_trans (Finset.card_le_card hA_sub) (hcol v₀)
        rw [hB1, mul_one]
        exact hA_le
  · have hAle1 : A.card = 0 ∨ A.card = 1 := by omega
    rcases hAle1 with hA0 | hA1
    · rw [hA0, zero_mul]; exact Nat.zero_le d
    · obtain ⟨u₀, hu₀_eq⟩ := Finset.card_eq_one.mp hA1
      have hu₀ : u₀ ∈ A := by rw [hu₀_eq]; exact Finset.mem_singleton_self u₀
      have hB_sub : B ⊆ Finset.univ.filter (fun v : V => R u₀ v) :=
        fun v hv => Finset.mem_filter.mpr ⟨Finset.mem_univ _, hrect u₀ hu₀ v hv⟩
      have hB_le : B.card ≤ d := le_trans (Finset.card_le_card hB_sub) (hrow u₀)
      rw [hA1, one_mul]
      exact hB_le

end SubgroupAveragingAndUnitOverlap

/-! ## Section 4G: Level-9 Exact Two-Stage Averaging `L²` Spectral Norm-Squared Deficit (`IndexTheorem.md` §2) -/

section SubgroupL2Deficit

/-- Exact Two-Stage Subgroup Averaging `L²` Norm-Squared Deficit over `ℚ` (`IndexTheorem.md` §2):
    `∑ g : G, (pHK g - pJ g) ^ 2 = 1 / |H * K| - 1 / |H ⊔ K| ≥ 0`, with equality `= 0`
    **if and only if** `H * K = K * H`! -/
theorem two_stage_averaging_l2_defect {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    let A := prodFinset H K
    let B := subgroupFinset (H ⊔ K)
    let pHK : G → ℚ := fun g => if g ∈ A then 1 / (A.card : ℚ) else 0
    let pJ : G → ℚ := fun g => if g ∈ B then 1 / (B.card : ℚ) else 0
    (∑ g : G, (pHK g - pJ g) ^ 2) =
      1 / (A.card : ℚ) - 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ∧
    (0 ≤ ∑ g : G, (pHK g - pJ g) ^ 2) ∧
    ((∑ g : G, (pHK g - pJ g) ^ 2) = 0 ↔ prodFinset H K = prodFinset K H) := by
  intro A B pHK pJ
  have hAB : A ⊆ B := prodFinset_subset_sup H K
  have hA_pos_nat : 0 < A.card := prodFinset_card_pos H K
  have hAB_le_nat : A.card ≤ B.card := Finset.card_le_card hAB
  have hB_pos_nat : 0 < B.card := lt_of_lt_of_le hA_pos_nat hAB_le_nat
  have hA_pos : (0 : ℚ) < (A.card : ℚ) := Nat.cast_pos.mpr hA_pos_nat
  have hB_pos : (0 : ℚ) < (B.card : ℚ) := Nat.cast_pos.mpr hB_pos_nat
  have hA_ne : (A.card : ℚ) ≠ 0 := ne_of_gt hA_pos
  have hB_ne : (B.card : ℚ) ≠ 0 := ne_of_gt hB_pos
  have hsplit_univ : ∑ g : G, (pHK g - pJ g) ^ 2 =
      (∑ g ∈ B, (pHK g - pJ g) ^ 2) + ∑ g ∈ Finset.univ \ B, (pHK g - pJ g) ^ 2 := by
    rw [← Finset.sum_sdiff (Finset.subset_univ B), add_comm]
  have hout : ∑ g ∈ Finset.univ \ B, (pHK g - pJ g) ^ 2 = 0 := by
    apply Finset.sum_eq_zero
    intro g hg
    have hgnotB : g ∉ B := (Finset.mem_sdiff.mp hg).2
    have hgnotA : g ∉ A := fun h => hgnotB (hAB h)
    simp [pHK, pJ, hgnotA, hgnotB]
  have hsplit_B : ∑ g ∈ B, (pHK g - pJ g) ^ 2 =
      (∑ g ∈ A, (pHK g - pJ g) ^ 2) + ∑ g ∈ B \ A, (pHK g - pJ g) ^ 2 := by
    rw [← Finset.sum_sdiff hAB, add_comm]
  have hinA : ∑ g ∈ A, (pHK g - pJ g) ^ 2 =
      (A.card : ℚ) * (1 / (A.card : ℚ) - 1 / (B.card : ℚ)) ^ 2 := by
    have hterm : ∀ g ∈ A, (pHK g - pJ g) ^ 2 = (1 / (A.card : ℚ) - 1 / (B.card : ℚ)) ^ 2 := by
      intro g hg
      have hgB : g ∈ B := hAB hg
      simp [pHK, pJ, hg, hgB]
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
  have hinBA : ∑ g ∈ B \ A, (pHK g - pJ g) ^ 2 =
      ((B.card : ℚ) - (A.card : ℚ)) * (1 / (B.card : ℚ)) ^ 2 := by
    have hterm : ∀ g ∈ B \ A, (pHK g - pJ g) ^ 2 = (1 / (B.card : ℚ)) ^ 2 := by
      intro g hg
      rcases Finset.mem_sdiff.mp hg with ⟨hgB, hgnotA⟩
      simp [pHK, pJ, hgnotA, hgB]
    rw [Finset.sum_congr rfl hterm, Finset.sum_const, nsmul_eq_mul]
    have hcard_sdiff : ((B \ A).card : ℚ) = (B.card : ℚ) - (A.card : ℚ) := by
      have hnat : (B \ A).card + A.card = B.card := Finset.card_sdiff_add_card_eq_card hAB
      have hq : ((B \ A).card : ℚ) + (A.card : ℚ) = (B.card : ℚ) := by exact_mod_cast hnat
      linarith
    rw [hcard_sdiff]
  have hformula : (∑ g : G, (pHK g - pJ g) ^ 2) =
      1 / (A.card : ℚ) - 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := by
    rw [hsplit_univ, hout, add_zero, hsplit_B, hinA, hinBA, subgroupFinset_card (H ⊔ K)]
    have hJ_ne : (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ≠ 0 := by
      rw [← subgroupFinset_card (H ⊔ K)]; exact hB_ne
    field_simp [hA_ne, hJ_ne]
    ring
  have hnonneg : 0 ≤ ∑ g : G, (pHK g - pJ g) ^ 2 :=
    Finset.sum_nonneg (fun g _ => sq_nonneg (pHK g - pJ g))
  have hzero_iff : (∑ g : G, (pHK g - pJ g) ^ 2) = 0 ↔ prodFinset H K = prodFinset K H := by
    rw [hformula, sub_eq_zero]
    have hJ_ne : (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ≠ 0 :=
      Nat.cast_ne_zero.mpr Fintype.card_ne_zero
    constructor
    · intro heq
      have hq_eq : (A.card : ℚ) = (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := by
        have h1 : (1 : ℚ) / (A.card : ℚ) = 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := heq
        have hmul : (Fintype.card (H ⊔ K : Subgroup G) : ℚ) = (A.card : ℚ) := by
          field_simp [hA_ne, hJ_ne] at h1
          linarith
        exact hmul.symm
      have hnat_eq : A.card = Fintype.card (H ⊔ K : Subgroup G) := by exact_mod_cast hq_eq
      exact (sensor_join_index_deficit H K).2.mp hnat_eq
    · intro hcomm
      have hnat_eq : A.card = Fintype.card (H ⊔ K : Subgroup G) :=
        (sensor_join_index_deficit H K).2.mpr hcomm
      rw [hnat_eq]
  exact ⟨hformula, hnonneg, hzero_iff⟩

end SubgroupL2Deficit

/-! ## Section 4H: Level-10 Grand Obelisk Fiber-Index Unification & `Δ / TV / L²` Curvature Trinity -/

section GrandObeliskUnification

/-- Universal Obelisk Fiber-Index Repair Capacity Law (`CANON.md` Grand Unification):
    For **ANY** finite state space `S`, **ANY** observation map `obs : S → O`, and **ANY** finite
    auxiliary repair alphabet `Y`, there exists a repair channel `aux : S → Y` making the joint
    map `x ↦ (obs x, aux x)` injective **if and only if** EVERY observation fiber has cardinality
    `|(Finset.univ.filter (fun x : S => obs x = o))| ≤ Fintype.card Y`!
    This single exact law simultaneously unifies `T60` chromatic blindness, `S17.39` post-backup
    switch capacity, all-`(n, m, r)` `EvenDeg` self-calibration, `T09` coset recovery, and Hamming
    sphere-packing! -/
theorem obelisk_universal_repair_capacity_iff
    {S O Y : Type*} [Fintype S] [DecidableEq O] [Fintype Y]
    (obs : S → O) :
    (∃ aux : S → Y, Function.Injective (fun x : S => (obs x, aux x))) ↔
      ∀ o : O, (Finset.univ.filter (fun x : S => obs x = o)).card ≤ Fintype.card Y := by
  constructor
  · rintro ⟨aux, hinj⟩ o
    let F : Finset S := Finset.univ.filter (fun x : S => obs x = o)
    have hfinj : Function.Injective (fun x : ↥F => aux x.val) := by
      intro x₁ x₂ heq
      have ho₁ : obs x₁.val = o := (Finset.mem_filter.mp x₁.property).2
      have ho₂ : obs x₂.val = o := (Finset.mem_filter.mp x₂.property).2
      exact Subtype.ext (hinj (Prod.ext (ho₁.trans ho₂.symm) heq))
    have hle := Fintype.card_le_of_injective _ hfinj
    rw [Fintype.card_coe] at hle
    exact hle
  · intro hbound
    have hex : ∀ o : O, Nonempty (↥(Finset.univ.filter (fun x : S => obs x = o)) ↪ Y) := by
      intro o
      have hcard : Fintype.card ↥(Finset.univ.filter (fun x : S => obs x = o)) ≤ Fintype.card Y := by
        rw [Fintype.card_coe]
        exact hbound o
      exact Function.Embedding.nonempty_of_card_le hcard
    let emb : ∀ o : O, ↥(Finset.univ.filter (fun x : S => obs x = o)) ↪ Y :=
      fun o => Classical.choice (hex o)
    refine ⟨fun x => emb (obs x) ⟨x, Finset.mem_filter.mpr ⟨Finset.mem_univ x, rfl⟩⟩, ?_⟩
    intro x₁ x₂ hpair
    have hobs : obs x₁ = obs x₂ := (Prod.mk.inj hpair).1
    have haux : emb (obs x₁) ⟨x₁, Finset.mem_filter.mpr ⟨Finset.mem_univ x₁, rfl⟩⟩ =
        emb (obs x₂) ⟨x₂, Finset.mem_filter.mpr ⟨Finset.mem_univ x₂, rfl⟩⟩ := (Prod.mk.inj hpair).2
    have hsub : (⟨x₁, Finset.mem_filter.mpr ⟨Finset.mem_univ x₁, hobs⟩⟩ :
          ↥(Finset.univ.filter (fun x : S => obs x = obs x₂))) =
        ⟨x₂, Finset.mem_filter.mpr ⟨Finset.mem_univ x₂, rfl⟩⟩ := by
      apply (emb (obs x₂)).injective
      have hcast : ∀ (o : O) (ho : obs x₁ = o) (heq : o = obs x₂),
          emb o ⟨x₁, Finset.mem_filter.mpr ⟨Finset.mem_univ x₁, ho⟩⟩ =
            emb (obs x₂) ⟨x₁, Finset.mem_filter.mpr ⟨Finset.mem_univ x₁, ho.trans heq⟩⟩ := by
        intro o ho heq; subst heq; rfl
      exact (hcast (obs x₁) rfl hobs).symm.trans haux
    exact congrArg Subtype.val hsub

/-- Exact Non-Abelian Coset Curvature Trinity Identity (`IndexTheorem.md` §2):
    Locks the complete index excess `Δ = |H ⊔ K| / |H * K|`, the `L¹` total-variation defect
    `TV = 1 - |H * K| / |H ⊔ K|`, and the `L²` spectral norm-squared deficit
    `L² = 1 / |H * K| - 1 / |H ⊔ K|` via `TV = 1 - Δ⁻¹` and `L² = TV / |H * K| = (Δ - 1) / |H ⊔ K|`! -/
theorem obelisk_coset_curvature_trinity_identity
    {G : Type*} [Group G] [Fintype G] (H K : Subgroup G) :
    let A := prodFinset H K
    let B := subgroupFinset (H ⊔ K)
    let pHK : G → ℚ := fun g => if g ∈ A then 1 / (A.card : ℚ) else 0
    let pJ : G → ℚ := fun g => if g ∈ B then 1 / (B.card : ℚ) else 0
    let Δ : ℚ := (Fintype.card (H ⊔ K : Subgroup G) : ℚ) / (A.card : ℚ)
    let TV : ℚ := (1 / 2 : ℚ) * ∑ g : G, |pHK g - pJ g|
    let L2 : ℚ := ∑ g : G, (pHK g - pJ g) ^ 2
    TV = 1 - 1 / Δ ∧
    L2 = TV / (A.card : ℚ) ∧
    L2 = (Δ - 1) / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ∧
    (Δ = 1 ↔ TV = 0) ∧
    (TV = 0 ↔ L2 = 0) ∧
    (L2 = 0 ↔ prodFinset H K = prodFinset K H) := by
  intro A B pHK pJ Δ TV L2
  have hTV : TV = 1 - (A.card : ℚ) / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) :=
    two_stage_averaging_tv_defect H K
  have hL2_all := two_stage_averaging_l2_defect H K
  have hL2 : L2 = 1 / (A.card : ℚ) - 1 / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := hL2_all.1
  have hL2_zero : L2 = 0 ↔ prodFinset H K = prodFinset K H := hL2_all.2.2
  have hA_ne : (A.card : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr (Nat.ne_of_gt (prodFinset_card_pos H K))
  have hJ_ne : (Fintype.card (H ⊔ K : Subgroup G) : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have h1 : TV = 1 - 1 / Δ := by
    rw [hTV]; dsimp [Δ]; field_simp [hA_ne, hJ_ne]
  have h2 : L2 = TV / (A.card : ℚ) := by
    rw [hL2, hTV]; field_simp [hA_ne, hJ_ne]
  have h3 : L2 = (Δ - 1) / (Fintype.card (H ⊔ K : Subgroup G) : ℚ) := by
    rw [hL2]; dsimp [Δ]; field_simp [hA_ne, hJ_ne]
  have h4 : Δ = 1 ↔ TV = 0 := by
    rw [h1]
    constructor
    · intro h; rw [h]; norm_num
    · intro h
      have hΔ_ne : Δ ≠ 0 := div_ne_zero hJ_ne hA_ne
      field_simp [hΔ_ne] at h
      linarith
  have h5 : TV = 0 ↔ L2 = 0 := by
    rw [h2, div_eq_zero_iff]
    exact ⟨fun h => Or.inl h, fun h => h.resolve_right hA_ne⟩
  exact ⟨h1, h2, h3, h4, h5, hL2_zero⟩

/-- Level-11 Obelisk Data-Processing Monotonicity & Sub-Multiplicativity of Fiber Index:
    For ANY finite post-processing chain `S --obs₁--> O₁ --obs₂--> O₂`:
    1. Every `obs₁`-fiber embeds inside the corresponding `(obs₂ ∘ obs₁)`-fiber (post-processing
       NEVER shrinks repair capacity);
    2. If every `obs₁`-fiber has size `≤ c₁` and every `obs₂`-fiber has size `≤ c₂`, then every
       `(obs₂ ∘ obs₁)`-fiber has size `≤ c₁ * c₂` (yielding bit-budget subadditivity)! -/
theorem obelisk_fiber_index_data_processing_and_submultiplicativity
    {S O₁ O₂ : Type*} [Fintype S] [Fintype O₁] [DecidableEq O₁] [DecidableEq O₂]
    (obs₁ : S → O₁) (obs₂ : O₁ → O₂) :
    (∀ x : S,
      (Finset.univ.filter (fun s : S => obs₁ s = obs₁ x)).card ≤
        (Finset.univ.filter (fun s : S => obs₂ (obs₁ s) = obs₂ (obs₁ x))).card) ∧
    (∀ (c₁ c₂ : ℕ),
      (∀ o₁ : O₁, (Finset.univ.filter (fun s : S => obs₁ s = o₁)).card ≤ c₁) →
      (∀ o₂ : O₂, (Finset.univ.filter (fun o₁ : O₁ => obs₂ o₁ = o₂)).card ≤ c₂) →
      ∀ o₂ : O₂, (Finset.univ.filter (fun s : S => obs₂ (obs₁ s) = o₂)).card ≤ c₁ * c₂) := by
  constructor
  · intro x
    apply Finset.card_le_card
    intro s hs
    have h1 : obs₁ s = obs₁ x := (Finset.mem_filter.mp hs).2
    exact Finset.mem_filter.mpr ⟨Finset.mem_univ s, congrArg obs₂ h1⟩
  · intro c₁ c₂ h₁ h₂ o₂
    let F₂ : Finset O₁ := Finset.univ.filter (fun o₁ : O₁ => obs₂ o₁ = o₂)
    let fib₁ : O₁ → Finset S := fun o₁ => Finset.univ.filter (fun s : S => obs₁ s = o₁)
    have hbi : F₂.biUnion fib₁ = Finset.univ.filter (fun s : S => obs₂ (obs₁ s) = o₂) := by
      ext s
      simp only [Finset.mem_biUnion, F₂, fib₁, Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨o₁, ho₁, hs⟩; rw [hs, ho₁]
      · intro hs; exact ⟨obs₁ s, hs, rfl⟩
    have hdisj : ∀ a ∈ F₂, ∀ b ∈ F₂, a ≠ b → Disjoint (fib₁ a) (fib₁ b) := by
      intro a _ b _ hne
      rw [Finset.disjoint_left]
      intro s ha hb
      exact hne ((Finset.mem_filter.mp ha).2.symm.trans (Finset.mem_filter.mp hb).2)
    calc (Finset.univ.filter (fun s : S => obs₂ (obs₁ s) = o₂)).card
        = (F₂.biUnion fib₁).card := by rw [hbi]
      _ = ∑ o₁ ∈ F₂, (fib₁ o₁).card := Finset.card_biUnion hdisj
      _ ≤ ∑ _o₁ ∈ F₂, c₁ := Finset.sum_le_sum (fun o₁ _ => h₁ o₁)
      _ = F₂.card * c₁ := by simp
      _ ≤ c₂ * c₁ := Nat.mul_le_mul_right c₁ (h₂ o₂)
      _ = c₁ * c₂ := mul_comm c₂ c₁

end GrandObeliskUnification

/-! ## Section 5: Grand Breakthrough Lane 2 Unified Composition (`Comp3` + `Comp8` + `Comp13`) -/

/-- Master Breakthrough Lane 2 Composition Theorem:
    Simultaneously composes all four universalized breakthroughs (`T60`/`T59` Chromatic Cut
    Blindness & 14-Row Packing, Universal `(n, m)` `EvenDeg` + `C76` Self-Calibration, `T09`
    Subgroup Product-Set & Join-Deficit Law, and `T06` Krylov / Hankel `r + D - b` Stopping)
    with `Comp3`, `Comp8`, and `Comp13`. -/
theorem lane2_grand_unified_composition :
    -- (1) Universal Chromatic Cut Blindness (T60) + Comp3 K_5 collision + 14-row 462-cut bound (T59)
    ((∀ {V : Type} [Fintype V] (G : SimpleGraph V) (t : ℕ),
        (∀ cuts : Fin t → V → Bool, ∃ u v : V, G.Adj u v ∧ ∀ k : Fin t, cuts k u = cuts k v) ↔
          (∀ c : V → (Fin t → Bool), ∃ u v : V, G.Adj u v ∧ c u = c v)) ∧
     (∀ cuts : Fin 2 → Fin 5 → Bool, ∃ (a b : Fin 5) (hab : a ≠ b),
        ∀ g : CutRecovery.Graph (Fin 5),
          CutRecovery.table cuts (Comp3.toggleEdge a b hab g) = CutRecovery.table cuts g) ∧
     (Lane2.ChromaticCutBlindness.balancedCuts11.card = 462 ∧ 7 * 46 + 6 * 22 = 454 ∧ 454 < 462)) ∧
    -- (2) Universal (n, m) Coupled EvenDeg + C76 Self-Calibration + Comp8 Flux Calibration
    ((∀ n m : ℕ, 2 ≤ n → 1 ≤ m →
        ((∃ cuts : Fin m → Fin n → Bool,
            Lane2.UniversalEvenDegSelfCalibration.MenuSelfCalibrates n m cuts) ↔
          (n % 2 = 0 ∧ n < 2 ^ (m + 1)))) ∧
     (∀ (x : Comp8.Vec3) (p : Comp8.Bit),
        let y := Comp8.disp3 x p; y.1 + y.2.1 + y.2.2 = p)) ∧
    -- (3) Subgroup Sensor-Join Index (T09) contrasted with Comp13 Modular Subspace Law
    ((∀ {G : Type} [Group G] [Fintype G] (H K : Subgroup G),
        (prodFinset H K).card * Fintype.card (H ⊓ K : Subgroup G) =
          Fintype.card H * Fintype.card K ∧
        (prodFinset H K).card ≤ Fintype.card (H ⊔ K : Subgroup G) ∧
        ((prodFinset H K).card = Fintype.card (H ⊔ K : Subgroup G) ↔
          prodFinset H K = prodFinset K H)) ∧
     (∀ {k V : Type} [Field k] [AddCommGroup V] [Module k V] [FiniteDimensional k V]
        (U W : Submodule k V),
        Module.finrank k (U ⊔ W : Submodule k V) + Module.finrank k (U ⊓ W : Submodule k V) =
          Module.finrank k U + Module.finrank k W)) ∧
    -- (4) Exact Krylov / Hankel Dimension-Stopping & r + D - b Horizon (T06)
    (∀ {k V₁ V₂ I E : Type} [Field k]
        [AddCommGroup V₁] [Module k V₁] [FiniteDimensional k V₁]
        [AddCommGroup V₂] [Module k V₂] [FiniteDimensional k V₂]
        (L : E → (V₁ →ₗ[k] V₁)) (l : V₁ →ₗ[k] k) (p : I → V₁)
        (A : E → (V₂ →ₗ[k] V₂)) (q : V₂ →ₗ[k] k) (s : I → V₂),
      (∀ i : I, ∀ w : List E,
          w.length ≤ Module.finrank k V₁ + Module.finrank k V₂ -
              Module.finrank k (Submodule.span k (Set.range p)) →
            l (evalWord L w (p i)) = q (evalWord A w (s i))) ↔
      (∀ i : I, ∀ w : List E,
          l (evalWord L w (p i)) = q (evalWord A w (s i)))) := by
  refine ⟨⟨fun G t => Lane2.ChromaticCutBlindness.universal_chromatic_cut_blindness_iff G t,
           fun cuts => by
             obtain ⟨a, b, hab, h⟩ :=
               Lane2.ChromaticCutBlindness.k5_two_cut_parity_collision_from_universal cuts
             exact ⟨a, b, hab, fun g => (h g).1⟩,
           ⟨Lane2.ChromaticCutBlindness.balancedCuts11_card, by decide, by decide⟩⟩,
          ⟨Lane2.UniversalEvenDegSelfCalibration.universal_evendeg_self_calibration_iff,
           Comp8.three_delivery_internal_calibration⟩,
          ⟨fun H K => ⟨subgroup_product_cardinality_law H K,
                       (sensor_join_index_deficit H K).1,
                       (sensor_join_index_deficit H K).2⟩,
           fun U W => Comp13.universal_modular_subspace_law U W⟩,
          fun L l p A q s => hankel_r_plus_D_minus_b_stopping L l p A q s⟩

end Lane2.CosetIndexAndKrylovStopping

#print axioms Lane2.CosetIndexAndKrylovStopping.subgroup_product_cardinality_law
#print axioms Lane2.CosetIndexAndKrylovStopping.sensor_join_index_deficit
#print axioms Lane2.CosetIndexAndKrylovStopping.subgroup_join_meet_product_deficit
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_greatest_common_coset_record_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.two_stage_averaging_tv_defect
#print axioms Lane2.CosetIndexAndKrylovStopping.krylov_filtration_dimension_stopping
#print axioms Lane2.CosetIndexAndKrylovStopping.hankel_r_plus_D_minus_b_stopping
#print axioms Lane2.CosetIndexAndKrylovStopping.quantum_four_level_rank_three_horizon_16
#print axioms Lane2.CosetIndexAndKrylovStopping.complete_index_three_definitions_eq
#print axioms Lane2.CosetIndexAndKrylovStopping.four_subgroup_complete_index_excess
#print axioms Lane2.CosetIndexAndKrylovStopping.s3_noncommuting_coset_deficit_inhabitant
#print axioms Lane2.CosetIndexAndKrylovStopping.hankel_r_plus_D_minus_b_sharpness_witness
#print axioms Lane2.CosetIndexAndKrylovStopping.multi_observer_joint_coset_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.three_observer_even_parity_wyner_box_collapse
#print axioms Lane2.CosetIndexAndKrylovStopping.observable_quotient_intertwining_and_cutoff
#print axioms Lane2.CosetIndexAndKrylovStopping.universal_r_observer_even_parity_wyner_collapse
#print axioms Lane2.CosetIndexAndKrylovStopping.three_domain_complete_index_collision_and_separation
#print axioms Lane2.CosetIndexAndKrylovStopping.computable_dp_domination_obstruction_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.contextual_left_conjugate_core_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.p047_compatible_subspace_gap_survival
#print axioms Lane2.CosetIndexAndKrylovStopping.involutive_selector_self_undo_and_commutator_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.classical_chsh_shared_source_bound
#print axioms Lane2.CosetIndexAndKrylovStopping.noncommutative_tsirelson_commutator_square_identity
#print axioms Lane2.CosetIndexAndKrylovStopping.rational_pauli_chsh_violation_and_tsirelson_eight
#print axioms Lane2.CosetIndexAndKrylovStopping.partial_transpose_positivity_vs_entangled_negativity
#print axioms Lane2.CosetIndexAndKrylovStopping.bernoulli_cutoff_tolerance_amplification
#print axioms Lane2.CosetIndexAndKrylovStopping.shared_correction_triangular_congruence_and_slice_obstruction
#print axioms Lane2.CosetIndexAndKrylovStopping.avgSubgroup_comp_eq_uniform_prodFinset
#print axioms Lane2.CosetIndexAndKrylovStopping.five_way_subgroup_averaging_commutation_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.bipartite_unit_overlap_rectangle_bound
#print axioms Lane2.CosetIndexAndKrylovStopping.two_stage_averaging_l2_defect
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_universal_repair_capacity_iff
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_coset_curvature_trinity_identity
#print axioms Lane2.CosetIndexAndKrylovStopping.obelisk_fiber_index_data_processing_and_submultiplicativity
#print axioms Lane2.CosetIndexAndKrylovStopping.lane2_grand_unified_composition
