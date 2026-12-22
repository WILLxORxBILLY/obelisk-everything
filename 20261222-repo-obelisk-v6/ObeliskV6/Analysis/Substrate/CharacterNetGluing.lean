import ObeliskV6.Analysis.Substrate.WiringInformation

/-!
# Character gluing, local mode nets, and superselection defect indices on Clifford word algebras

Mathlib (`ObeliskV6.Analysis.Substrate`).

Extends `CliffordWordAlgebra`, `CliffordConditionalExpectation`, `CliffordCompleteIndex`, and
`WiringInformation` with Mayer–Vietoris character gluing across overlapping word subspaces,
additive local mode nets, and exact complete-index factorization of non-local superselection
defects:

1. **Mayer–Vietoris character gluing and extension fibers (`char_gluing_iff_agree_on_inf`,
   `gluedChar_unique`, `char_extension_fiber_card_eq_completeIndex`):**
   Two local `ℤ/2`-linear character assignments `χ₁ : S₁ →ₗ[ZMod 2] ZMod 2` and
   `χ₂ : S₂ →ₗ[ZMod 2] ZMod 2` extend to a global character on `S₁ ⊔ S₂` if and only if their
   restrictions to `S₁ ⊓ S₂` coincide, and that global extension is unique. Extending a character
   from `S` to `T` (`S ≤ T`) has exact fiber cardinality `2^(dim T - dim S)`, matching
   `completeIndex (wordAlgebra F T) (condExp F S)`.
2. **Additive local mode nets (`modeSubspace_empty`, `modeSubspace_univ`, `modeSubspace_inter`,
   `modeSubspace_union`, `finrank_modeSubspace`):**
   Associating to each subset `R : Finset (Fin d)` the subspace `modeSubspace R` of words supported
   on `R` gives an exact lattice homomorphism (`∩ ↦ ⊓`, `∪ ↦ ⊔`) of `ℤ/2`-dimension `R.card`.
3. **Superselection gluing defect and non-local parity witness (`gluingDefect_eq_zero_iff`,
   `gluing_tower_factorization`, `nonlocal_parity_gluing_defect`):**
   For any ambient algebra `T ≥ S₁ ⊔ S₂`, the complete index from `S₁ ⊓ S₂` to `T` factors as
   `2^(gluingDefect T S₁ S₂)` times the product of the two local indices from `S₁ ⊓ S₂` to `S₁` and
   `S₂`. Local mode nets have zero defect, whereas restricting the two-mode parity algebra
   `span {(1, 1)}` to `{0}` and `{1}` collapses both local intersections to `⊥` and produces defect
   `1` (complete index `2`).
-/

namespace Obelisk.Substrate.CharacterNetGluing

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Obelisk.Substrate.CliffordWordAlgebra
open Obelisk.Substrate.WiringInformation
open scoped BigOperators

noncomputable section

universe u

/-! ## 1. Linear character assignments, overlap gluing, and extension fibers -/

abbrev CharAssignment {d : Nat} (S : WordSubspace d) := S →ₗ[ZMod 2] ZMod 2

def restrictChar {d : Nat} {S T : WordSubspace d} (h : S ≤ T)
    (χ : CharAssignment T) : CharAssignment S :=
  χ.comp (Submodule.inclusion h)

@[simp] theorem restrictChar_apply {d : Nat} {S T : WordSubspace d} (h : S ≤ T)
    (χ : CharAssignment T) (u : S) :
    restrictChar h χ u = χ ⟨u.1, h u.2⟩ := rfl

/-- **Uniqueness of glued characters:** two characters on `S₁ ⊔ S₂` agreeing on `S₁` and `S₂`
are equal. -/
theorem gluedChar_unique {d : Nat} {S₁ S₂ : WordSubspace d}
    {χ χ' : CharAssignment (S₁ ⊔ S₂)}
    (h₁ : restrictChar le_sup_left χ = restrictChar le_sup_left χ')
    (h₂ : restrictChar le_sup_right χ = restrictChar le_sup_right χ') :
    χ = χ' := by
  ext ⟨w, hw⟩
  obtain ⟨u₁, hu₁, u₂, hu₂, rfl⟩ := Submodule.mem_sup.mp hw
  have split_eq : (⟨u₁ + u₂, hw⟩ : ↥(S₁ ⊔ S₂)) =
      ⟨u₁, (le_sup_left : S₁ ≤ S₁ ⊔ S₂) hu₁⟩ + ⟨u₂, (le_sup_right : S₂ ≤ S₁ ⊔ S₂) hu₂⟩ := rfl
  rw [split_eq, map_add, map_add]
  have e₁ := LinearMap.congr_fun h₁ ⟨u₁, hu₁⟩
  have e₂ := LinearMap.congr_fun h₂ ⟨u₂, hu₂⟩
  simp only [restrictChar_apply] at e₁ e₂
  rw [e₁, e₂]

/-- **Mayer–Vietoris character gluing theorem:** local `ℤ/2`-characters `χ₁` on `S₁` and `χ₂` on
`S₂` glue to `S₁ ⊔ S₂` **if and only if** they agree on `S₁ ⊓ S₂`. -/
theorem char_gluing_iff_agree_on_inf {d : Nat} (S₁ S₂ : WordSubspace d)
    (χ₁ : CharAssignment S₁) (χ₂ : CharAssignment S₂) :
    (∃ χ : CharAssignment (S₁ ⊔ S₂),
      restrictChar le_sup_left χ = χ₁ ∧ restrictChar le_sup_right χ = χ₂) ↔
      restrictChar inf_le_left χ₁ = restrictChar inf_le_right χ₂ := by
  constructor
  · rintro ⟨χ, rfl, rfl⟩
    ext ⟨w, hw⟩
    rfl
  · intro hagree
    classical
    let φ : (↥S₁ × ↥S₂) →ₗ[ZMod 2] ↥(S₁ ⊔ S₂) :=
      { toFun := fun p => ⟨p.1.1 + p.2.1, Submodule.add_mem_sup p.1.2 p.2.2⟩
        map_add' := fun p q => by
          ext; simp [add_assoc, add_left_comm, add_comm]
        map_smul' := fun c p => by
          ext; simp [smul_add] }
    let ψ : (↥S₁ × ↥S₂) →ₗ[ZMod 2] ZMod 2 :=
      { toFun := fun p => χ₁ p.1 + χ₂ p.2
        map_add' := fun p q => by
          simp [map_add, add_assoc, add_left_comm, add_comm]
        map_smul' := fun c p => by
          simp [map_smul, smul_eq_mul, mul_add] }
    have hsurj : Function.Surjective φ := by
      rintro ⟨w, hw⟩
      obtain ⟨u₁, hu₁, u₂, hu₂, rfl⟩ := Submodule.mem_sup.mp hw
      exact ⟨(⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩), rfl⟩
    have hker : ∀ p : ↥S₁ × ↥S₂, φ p = 0 → ψ p = 0 := by
      rintro ⟨⟨u₁, hu₁⟩, ⟨u₂, hu₂⟩⟩ hp
      have hsum : u₁ + u₂ = 0 := congrArg Subtype.val hp
      have heq : u₁ = u₂ := by
        ext i
        have hi : u₁ i + u₂ i = 0 := congrFun hsum i
        have hz2 : ∀ a b : ZMod 2, a + b = 0 → a = b := by decide
        exact hz2 _ _ hi
      subst heq
      have hinf : u₁ ∈ S₁ ⊓ S₂ := ⟨hu₁, hu₂⟩
      have hag := LinearMap.congr_fun hagree ⟨u₁, hinf⟩
      simp only [restrictChar_apply] at hag
      change χ₁ ⟨u₁, hu₁⟩ + χ₂ ⟨u₁, hu₂⟩ = 0
      rw [← hag]
      have h2 : ∀ a : ZMod 2, a + a = 0 := by decide
      exact h2 _
    let b := Module.finBasis (ZMod 2) ↥(S₁ ⊔ S₂)
    choose pre hpre using fun k => hsurj (b k)
    let σ : ↥(S₁ ⊔ S₂) →ₗ[ZMod 2] (↥S₁ × ↥S₂) := b.constr (ZMod 2) pre
    have hφσ : φ.comp σ = LinearMap.id := by
      apply b.ext
      intro k
      simp [σ, hpre k]
    let χ : CharAssignment (S₁ ⊔ S₂) := ψ.comp σ
    have hχ_φ : ∀ p : ↥S₁ × ↥S₂, χ (φ p) = ψ p := by
      intro p
      have hdiff_ker : φ (σ (φ p) - p) = 0 := by
        rw [map_sub]
        have hid : φ (σ (φ p)) = φ p := LinearMap.congr_fun hφσ (φ p)
        rw [hid, sub_self]
      have hψ0 : ψ (σ (φ p) - p) = 0 := hker _ hdiff_ker
      rw [map_sub, sub_eq_zero] at hψ0
      exact hψ0
    refine ⟨χ, ?_, ?_⟩
    · ext u₁
      have h1 := hχ_φ (u₁, 0)
      have hφ1 : φ (u₁, 0) = ⟨u₁.1, (le_sup_left : S₁ ≤ S₁ ⊔ S₂) u₁.2⟩ := by ext; simp [φ]
      rw [hφ1] at h1
      simpa [restrictChar_apply, ψ] using h1
    · ext u₂
      have h2 := hχ_φ (0, u₂)
      have hφ2 : φ (0, u₂) = ⟨u₂.1, (le_sup_right : S₂ ≤ S₁ ⊔ S₂) u₂.2⟩ := by ext; simp [φ]
      rw [hφ2] at h2
      simpa [restrictChar_apply, ψ] using h2

/-- Surjectivity of character restriction `restrictChar hST` for `S ≤ T`. -/
theorem restrictChar_surjective {d : Nat} {S T : WordSubspace d} (hST : S ≤ T) :
    Function.Surjective (restrictChar hST) := by
  intro χ₀
  classical
  let S' : Submodule (ZMod 2) ↥T := S.comap T.subtype
  obtain ⟨K, hK⟩ := Submodule.exists_isCompl S'
  let eS : ↥S ≃ₗ[ZMod 2] ↥S' :=
    { toFun := fun u => ⟨⟨u.1, hST u.2⟩, u.2⟩
      invFun := fun u => ⟨u.1.1, u.2⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  let χS' : ↥S' →ₗ[ZMod 2] ZMod 2 := χ₀.comp eS.symm.toLinearMap
  let projS' : ↥T →ₗ[ZMod 2] ↥S' := Submodule.projectionOnto S' K hK
  refine ⟨χS'.comp projS', ?_⟩
  ext u
  have hmem : (⟨u.1, hST u.2⟩ : ↥T) ∈ S' := u.2
  have hp : projS' ⟨u.1, hST u.2⟩ = ⟨⟨u.1, hST u.2⟩, hmem⟩ :=
    Submodule.projectionOnto_apply_left hK ⟨⟨u.1, hST u.2⟩, hmem⟩
  change χS' (projS' ⟨u.1, hST u.2⟩) = χ₀ u
  rw [hp]
  rfl

/-- **Exact character-extension fiber count vs complete index:** for `S ≤ T : WordSubspace d` and
any character `χ₀` on `S`, the extension fiber `{χ : CharAssignment T | restrictChar hST χ = χ₀}`
has cardinality `2^(dim T - dim S)`, matching `completeIndex (wordAlgebra F T) (condExp F S)`. -/
theorem char_extension_fiber_card_eq_completeIndex
    {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {S T : WordSubspace d} (hST : S ≤ T) (χ₀ : CharAssignment S)
    [Fintype {χ : CharAssignment T // restrictChar hST χ = χ₀}] :
    Fintype.card {χ : CharAssignment T // restrictChar hST χ = χ₀} =
      2 ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) ∧
    (Fintype.card {χ : CharAssignment T // restrictChar hST χ = χ₀} : ℝ) =
      completeIndex (wordAlgebra F T) (condExp F S) := by
  classical
  obtain ⟨χ_base, hbase⟩ := restrictChar_surjective hST χ₀
  let rMap : CharAssignment T →ₗ[ZMod 2] CharAssignment S :=
    { toFun := restrictChar hST
      map_add' := fun a b => by ext u; rfl
      map_smul' := fun c a => by ext u; rfl }
  have _ : Finite (CharAssignment T) :=
    Finite.of_injective (fun f : CharAssignment T => (f : ↥T → ZMod 2)) DFunLike.coe_injective
  let _ : Fintype ↥(LinearMap.ker rMap) := Fintype.ofFinite _
  let eFib : ↥(LinearMap.ker rMap) ≃ {χ : CharAssignment T // restrictChar hST χ = χ₀} :=
    { toFun := fun η => ⟨χ_base + η.1, by
        change rMap (χ_base + η.1) = χ₀
        rw [map_add, LinearMap.mem_ker.mp η.2, add_zero]
        exact hbase⟩
      invFun := fun χ => ⟨χ.1 - χ_base, by
        rw [LinearMap.mem_ker, map_sub]
        change restrictChar hST χ.1 - restrictChar hST χ_base = 0
        rw [χ.2, hbase, sub_self]⟩
      left_inv := fun η => by ext; simp
      right_inv := fun χ => by ext; simp }
  have hrank := LinearMap.finrank_range_add_finrank_ker rMap
  have hsurj : LinearMap.range rMap = ⊤ := LinearMap.range_eq_top.mpr (restrictChar_surjective hST)
  rw [hsurj, finrank_top] at hrank
  have hdualT : Module.finrank (ZMod 2) (CharAssignment T) = Module.finrank (ZMod 2) T :=
    Subspace.dual_finrank_eq
  have hdualS : Module.finrank (ZMod 2) (CharAssignment S) = Module.finrank (ZMod 2) S :=
    Subspace.dual_finrank_eq
  rw [hdualT, hdualS] at hrank
  have hle : Module.finrank (ZMod 2) S ≤ Module.finrank (ZMod 2) T := Submodule.finrank_mono hST
  have hker_dim : Module.finrank (ZMod 2) ↥(LinearMap.ker rMap) =
      Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S := by omega
  have hcard : Fintype.card {χ : CharAssignment T // restrictChar hST χ = χ₀} =
      2 ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) := by
    rw [← Fintype.card_congr eFib]
    have hc := Module.card_eq_pow_finrank (K := ZMod 2) (V := ↥(LinearMap.ker rMap))
    simpa [ZMod.card, hker_dim] using hc
  refine ⟨hcard, ?_⟩
  rw [hcard, clifford_completeIndex_eq F hF hST]
  push_cast
  rfl

/-! ## 2. Additive local mode nets -/

/-- Local word subspace supported on a finite subset of modes `R ⊆ Fin d`. -/
def modeSubspace {d : Nat} (R : Finset (Fin d)) : WordSubspace d where
  carrier := {v | ∀ i, i ∉ R → v i = 0}
  zero_mem' := fun _ _ => rfl
  add_mem' := fun {u v} hu hv i hi => by simp [hu i hi, hv i hi]
  smul_mem' := fun c {u} hu i hi => by simp [hu i hi]

theorem mem_modeSubspace_iff {d : Nat} (R : Finset (Fin d)) (v : WordSpace d) :
    v ∈ modeSubspace R ↔ ∀ i, i ∉ R → v i = 0 := Iff.rfl

@[simp] theorem modeSubspace_empty (d : Nat) :
    modeSubspace (∅ : Finset (Fin d)) = ⊥ := by
  apply le_antisymm
  · intro v hv
    rw [Submodule.mem_bot]
    ext i
    exact hv i (by simp)
  · exact bot_le

@[simp] theorem modeSubspace_univ (d : Nat) :
    modeSubspace (Finset.univ : Finset (Fin d)) = ⊤ := by
  apply le_antisymm le_top
  intro v _ i hi
  exact False.elim (hi (Finset.mem_univ i))

theorem modeSubspace_mono {d : Nat} {R₁ R₂ : Finset (Fin d)} (h : R₁ ⊆ R₂) :
    modeSubspace R₁ ≤ modeSubspace R₂ :=
  fun _ hv i hi => hv i (fun h1 => hi (h h1))

theorem modeSubspace_inter {d : Nat} (R₁ R₂ : Finset (Fin d)) :
    modeSubspace (R₁ ∩ R₂) = modeSubspace R₁ ⊓ modeSubspace R₂ := by
  apply le_antisymm
  · exact le_inf (modeSubspace_mono Finset.inter_subset_left)
      (modeSubspace_mono Finset.inter_subset_right)
  · rintro v ⟨hv₁, hv₂⟩ i hi
    rw [Finset.mem_inter, not_and_or] at hi
    rcases hi with h1 | h2
    · exact hv₁ i h1
    · exact hv₂ i h2

theorem modeSubspace_union {d : Nat} (R₁ R₂ : Finset (Fin d)) :
    modeSubspace (R₁ ∪ R₂) = modeSubspace R₁ ⊔ modeSubspace R₂ := by
  apply le_antisymm
  · intro v hv
    let v₁ : WordSpace d := fun i => if i ∈ R₁ then v i else 0
    let v₂ : WordSpace d := fun i => if i ∉ R₁ ∧ i ∈ R₂ then v i else 0
    have hv₁ : v₁ ∈ modeSubspace R₁ := fun i hi => by simp [v₁, hi]
    have hv₂ : v₂ ∈ modeSubspace R₂ := fun i hi => by simp [v₂, hi]
    have heq : v = v₁ + v₂ := by
      ext i
      by_cases h1 : i ∈ R₁
      · simp [v₁, v₂, h1]
      · by_cases h2 : i ∈ R₂
        · simp [v₁, v₂, h1, h2]
        · have h12 : i ∉ R₁ ∪ R₂ := by simp [Finset.mem_union, h1, h2]
          simp [v₁, v₂, h1, h2, hv i h12]
    rw [heq]
    exact Submodule.add_mem_sup hv₁ hv₂
  · exact sup_le (modeSubspace_mono Finset.subset_union_left)
      (modeSubspace_mono Finset.subset_union_right)

theorem finrank_modeSubspace {d : Nat} (R : Finset (Fin d)) :
    Module.finrank (ZMod 2) (modeSubspace R) = R.card := by
  classical
  let e : ↥(modeSubspace R) ≃ₗ[ZMod 2] (R → ZMod 2) :=
    { toFun := fun v j => v.1 j.1
      invFun := fun f => ⟨fun i => if hi : i ∈ R then f ⟨i, hi⟩ else 0,
        fun i hi => by simp [hi]⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun ⟨v, hv⟩ => by
        ext i
        by_cases hi : i ∈ R
        · simp [hi]
        · simp [hi, hv i hi]
      right_inv := fun f => by
        ext ⟨j, hj⟩
        simp [hj] }
  rw [LinearEquiv.finrank_eq e, Module.finrank_pi, Fintype.card_coe]

/-! ## 3. Superselection gluing defect and non-local parity witness -/

/-- Superselection gluing defect `dim T - dim (S₁ ⊔ S₂)` of an ambient word subspace `T` over
a pair of local subspaces `S₁, S₂`. -/
def gluingDefect {d : Nat} (T S₁ S₂ : WordSubspace d) : Nat :=
  Module.finrank (ZMod 2) ↥T - Module.finrank (ZMod 2) ↥(S₁ ⊔ S₂)

theorem gluingDefect_eq_zero_iff {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {T S₁ S₂ : WordSubspace d} (hT : S₁ ⊔ S₂ ≤ T) :
    gluingDefect T S₁ S₂ = 0 ↔
      T = S₁ ⊔ S₂ ∧ completeIndex (wordAlgebra F T) (condExp F (S₁ ⊔ S₂)) = 1 := by
  have hle : Module.finrank (ZMod 2) ↥(S₁ ⊔ S₂) ≤ Module.finrank (ZMod 2) ↥T :=
    Submodule.finrank_mono hT
  constructor
  · intro h0
    unfold gluingDefect at h0
    have hfeq : Module.finrank (ZMod 2) ↥(S₁ ⊔ S₂) = Module.finrank (ZMod 2) ↥T := by omega
    have heq : S₁ ⊔ S₂ = T := Submodule.eq_of_le_of_finrank_eq hT hfeq
    refine ⟨heq.symm, ?_⟩
    rw [clifford_completeIndex_eq_one_iff F hF hT]
    exact heq
  · rintro ⟨rfl, _⟩
    simp [gluingDefect]

theorem gluingDefect_modeSubspace {d : Nat} (R₁ R₂ : Finset (Fin d)) :
    gluingDefect (modeSubspace (R₁ ∪ R₂)) (modeSubspace R₁) (modeSubspace R₂) = 0 := by
  unfold gluingDefect
  rw [modeSubspace_union]
  exact Nat.sub_self _

/-- **Mayer–Vietoris complete-index tower factorization with superselection defect:**
for `S₁ ⊔ S₂ ≤ T`, the complete index from `S₁ ⊓ S₂` to `T` factors into `2^(gluingDefect T S₁ S₂)`
times the product of the two local indices `[S₁ : S₁ ⊓ S₂]` and `[S₂ : S₁ ⊓ S₂]`. -/
theorem gluing_tower_factorization {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {T S₁ S₂ : WordSubspace d} (hT : S₁ ⊔ S₂ ≤ T) :
    completeIndex (wordAlgebra F T) (condExp F (S₁ ⊓ S₂)) =
      (2 : ℝ) ^ gluingDefect T S₁ S₂ *
        completeIndex (wordAlgebra F S₁) (condExp F (S₁ ⊓ S₂)) *
        completeIndex (wordAlgebra F S₂) (condExp F (S₁ ⊓ S₂)) := by
  have hinf_sup : S₁ ⊓ S₂ ≤ S₁ ⊔ S₂ := le_trans inf_le_left le_sup_left
  have hmul1 := clifford_completeIndex_mul F hF hinf_sup hT
  have hmul2 := clifford_completeIndex_mul F hF
    (inf_le_left : S₁ ⊓ S₂ ≤ S₁) (le_sup_left : S₁ ≤ S₁ ⊔ S₂)
  have hsq := clifford_completeIndex_commuting_square F hF S₂ S₁
  rw [sup_comm S₂ S₁, inf_comm S₂ S₁] at hsq
  have hdef : completeIndex (wordAlgebra F T) (condExp F (S₁ ⊔ S₂)) =
      (2 : ℝ) ^ gluingDefect T S₁ S₂ :=
    clifford_completeIndex_eq F hF hT
  rw [hmul1, hmul2, ← hsq, hdef]
  ring

/-- Two-mode non-local parity subspace `span {(1, 1)} ≤ WordSpace 2`. -/
def twoModeParitySubspace : WordSubspace 2 :=
  Submodule.span (ZMod 2) ({(fun _ => 1 : WordSpace 2)} : Set (WordSpace 2))

/-- **Non-local superselection witness:** restricting `twoModeParitySubspace = span {(1, 1)}` to
the single-mode subspaces `{0}` and `{1}` collapses both local restrictions to `⊥`, giving
`gluingDefect = 1` and exact superselection complete index `2`. -/
theorem nonlocal_parity_gluing_defect {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData 2 ι) (hF : WordTraceless F) :
    let T := twoModeParitySubspace
    let L₀ := T ⊓ modeSubspace ({0} : Finset (Fin 2))
    let L₁ := T ⊓ modeSubspace ({1} : Finset (Fin 2))
    L₀ = ⊥ ∧ L₁ = ⊥ ∧
    gluingDefect T L₀ L₁ = 1 ∧
    completeIndex (wordAlgebra F T) (condExp F (L₀ ⊔ L₁)) = 2 := by
  intro T L₀ L₁
  let u11 : WordSpace 2 := fun _ => 1
  have hu11_ne : u11 ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    exact one_ne_zero h0
  have hL0 : L₀ = ⊥ := by
    apply le_antisymm _ bot_le
    rintro v ⟨hvT, hv0⟩
    rw [Submodule.mem_bot]
    change v ∈ twoModeParitySubspace at hvT
    rw [twoModeParitySubspace, Submodule.mem_span_singleton] at hvT
    rcases hvT with ⟨a, rfl⟩
    have h1 : (a • u11) 1 = 0 := hv0 1 (by decide)
    simp [u11] at h1
    simp [h1]
  have hL1 : L₁ = ⊥ := by
    apply le_antisymm _ bot_le
    rintro v ⟨hvT, hv1⟩
    rw [Submodule.mem_bot]
    change v ∈ twoModeParitySubspace at hvT
    rw [twoModeParitySubspace, Submodule.mem_span_singleton] at hvT
    rcases hvT with ⟨a, rfl⟩
    have h0 : (a • u11) 0 = 0 := hv1 0 (by decide)
    simp [u11] at h0
    simp [h0]
  have hdimT : Module.finrank (ZMod 2) ↥T = 1 :=
    finrank_span_singleton hu11_ne
  have hdef : gluingDefect T L₀ L₁ = 1 := by
    unfold gluingDefect
    rw [hL0, hL1, bot_sup_eq, hdimT, finrank_bot]
  have hle : L₀ ⊔ L₁ ≤ T := sup_le inf_le_left inf_le_left
  refine ⟨hL0, hL1, hdef, ?_⟩
  rw [clifford_completeIndex_eq F hF hle, hL0, hL1, bot_sup_eq, hdimT, finrank_bot]
  norm_num

end

end Obelisk.Substrate.CharacterNetGluing
