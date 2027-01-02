import ObeliskV6.Analysis.Substrate.CliffordWordAlgebra

/-!
# Conditional expectations onto observable Clifford word subalgebras

Mathlib (`ObeliskV6.Analysis.Substrate`).

For any `ℤ/2`-linear word subspace `S : WordSubspace d`, the uniform probability law
`annihilatorLaw S` supported on the `ℤ/2` dot-product annihilator `wordAnn S` has moment table
equal to the indicator of `S` (`moment_annihilatorLaw`). Its multiplier channel
`condExp F S = multiplier F F (annihilatorLaw S)` is the canonical trace-preserving conditional
expectation onto `wordAlgebra F S`.

**Proved.**
* `wordAnn_wordAnn`, `card_wordAnn`: double annihilator `wordAnn (wordAnn S) = S` and exact
  cardinality `2^(d - dim S)`.
* `moment_annihilatorLaw`: `moment (annihilatorLaw S).mass a = if maskToVec a ∈ S then 1 else 0`.
* `condExp_cptp`, `condExp_word`, `condExp_one`, `condExp_mem`, `condExp_eq_self_iff`:
  `condExp F S` is CPTP, unital, projects onto `wordAlgebra F S`, and fixes `A` iff
  `A ∈ wordAlgebra F S`.
* `condExp_comp`, `condExp_comm`, `condExp_idem`, `condExp_tower_left`, `condExp_tower_right`:
  commuting-square law `E_S ∘ E_T = E_{S ⊓ T} = E_T ∘ E_S` and tower identities.
* `condExp_trace_mul`, `condExp_selfAdjoint_trace`, `condExp_bimodule`, `condExp_conjTranspose`:
  trace preservation, Hilbert–Schmidt self-adjointness, `wordAlgebra F S`-bimodule property, and
  `*`-preservation.
-/

namespace Obelisk.Substrate.CliffordWordAlgebra

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Matrix
open scoped BigOperators

noncomputable section

universe u

/-! ## Binary dot-product annihilator and uniform annihilator sign law -/

def dot2 {d : Nat} (u v : WordSpace d) : ZMod 2 := ∑ i, u i * v i

theorem dot2_comm {d : Nat} (u v : WordSpace d) : dot2 u v = dot2 v u := by
  unfold dot2
  apply Finset.sum_congr rfl
  intro i _
  exact mul_comm _ _

def dot2Map {d : Nat} (S : WordSubspace d) :
    WordSpace d →ₗ[ZMod 2] Module.Dual (ZMod 2) S where
  toFun v :=
    { toFun := fun u => dot2 u.1 v
      map_add' := fun u₁ u₂ => by
        simp [dot2, add_mul, Finset.sum_add_distrib]
      map_smul' := fun c u => by
        simp [dot2, mul_assoc, ← Finset.mul_sum] }
  map_add' v₁ v₂ := by
    apply LinearMap.ext
    intro u
    simp [dot2, mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    apply LinearMap.ext
    intro u
    simp only [LinearMap.coe_mk, AddHom.coe_mk, LinearMap.smul_apply, smul_eq_mul,
      RingHom.id_apply, dot2, Pi.smul_apply]
    have h : (∑ i, u.1 i * (c * v i)) = c * ∑ i, u.1 i * v i := by
      simp_rw [← mul_assoc, mul_comm _ c, mul_assoc, ← Finset.mul_sum]
    exact h

def wordAnn {d : Nat} (S : WordSubspace d) : WordSubspace d where
  carrier := {v | ∀ u ∈ S, dot2 u v = 0}
  zero_mem' := fun _ _ => by simp [dot2]
  add_mem' := by
    rintro v₁ v₂ h₁ h₂ u hu
    simp [dot2, mul_add, Finset.sum_add_distrib]
    have h1' : (∑ i, u i * v₁ i) = 0 := h₁ u hu
    have h2' : (∑ i, u i * v₂ i) = 0 := h₂ u hu
    rw [h1', h2', add_zero]
  smul_mem' := by
    rintro c v hv u hu
    have h : (∑ i, u i * (c * v i)) = c * ∑ i, u i * v i := by
      simp_rw [← mul_assoc, mul_comm _ c, mul_assoc, ← Finset.mul_sum]
    have h0 : dot2 u v = 0 := hv u hu
    unfold dot2 at h0
    change (∑ i, u i * (c * v i)) = 0
    rw [h, h0, mul_zero]

theorem mem_wordAnn_iff {d : Nat} (S : WordSubspace d) (v : WordSpace d) :
    v ∈ wordAnn S ↔ ∀ u ∈ S, dot2 u v = 0 :=
  ⟨fun h => h, fun h => h⟩

theorem ker_dot2Map {d : Nat} (S : WordSubspace d) :
    LinearMap.ker (dot2Map S) = wordAnn S := by
  ext v
  rw [LinearMap.mem_ker, mem_wordAnn_iff]
  constructor
  · intro h u hu
    have h0 := congrArg (fun f : Module.Dual (ZMod 2) S => f ⟨u, hu⟩) h
    exact h0
  · intro h
    apply LinearMap.ext
    rintro ⟨u, hu⟩
    exact h u hu

theorem dot2Map_surjective {d : Nat} (S : WordSubspace d) :
    Function.Surjective (dot2Map S) := by
  intro φ
  obtain ⟨S', hcompl⟩ := Submodule.exists_isCompl S
  let proj : WordSpace d →ₗ[ZMod 2] S := S.projectionOnto S' hcompl
  let ψ : WordSpace d →ₗ[ZMod 2] ZMod 2 := φ.comp proj
  let v : WordSpace d := fun i => ψ (Pi.single i 1)
  refine ⟨v, ?_⟩
  apply LinearMap.ext
  rintro ⟨u, hu⟩
  change dot2 u v = φ ⟨u, hu⟩
  have hu_sum : (∑ i : Fin d, u i • Pi.single i (1 : ZMod 2)) = u := by
    ext j
    simp [Finset.sum_apply, Pi.single_apply]
  have h1 : ψ u = dot2 u v := by
    conv_lhs => rw [← hu_sum, map_sum]
    simp only [map_smul, smul_eq_mul, dot2, v]
  rw [← h1]
  simp only [ψ, LinearMap.comp_apply, proj]
  rw [Submodule.projectionOnto_apply_left hcompl ⟨u, hu⟩]

theorem finrank_wordAnn {d : Nat} (S : WordSubspace d) :
    Module.finrank (ZMod 2) (wordAnn S) + Module.finrank (ZMod 2) S = d := by
  have hrk := LinearMap.finrank_range_add_finrank_ker (dot2Map S)
  rw [LinearMap.range_eq_top.mpr (dot2Map_surjective S), finrank_top,
    Subspace.dual_finrank_eq, ker_dot2Map,
    show Module.finrank (ZMod 2) (WordSpace d) = d by simp] at hrk
  linarith

theorem card_wordAnn {d : Nat} (S : WordSubspace d) [Fintype (wordAnn S)] :
    Fintype.card (wordAnn S) = 2 ^ (d - Module.finrank (ZMod 2) S) := by
  rw [card_wordSubspace (wordAnn S)]
  congr 1
  have h := finrank_wordAnn S
  omega

theorem wordAnn_wordAnn {d : Nat} (S : WordSubspace d) :
    wordAnn (wordAnn S) = S := by
  have hle : S ≤ wordAnn (wordAnn S) := by
    intro u hu
    rw [mem_wordAnn_iff]
    intro v hv
    rw [dot2_comm]
    exact (mem_wordAnn_iff S v).mp hv u hu
  symm
  apply Submodule.eq_of_le_of_finrank_eq hle
  have h1 := finrank_wordAnn S
  have h2 := finrank_wordAnn (wordAnn S)
  omega

theorem chi_eq_neg_one_pow_dot2 {d : Nat} (a s : CliffordSign.Mask d) :
    chi a s = (-1 : ℝ) ^ (dot2 (maskToVec a) (maskToVec s)).val := by
  have hmod : ∀ (m : Nat) (x : ZMod 2),
      ((-1 : ℝ) ^ m = (-1 : ℝ) ^ x.val ↔ (m : ZMod 2) = x) := by
    intro m x
    have hm : ∀ k : Nat, (-1 : ℝ) ^ k = if (k : ZMod 2) = 0 then 1 else -1 := by
      intro k
      induction k with
      | zero => simp
      | succ k ih =>
          rw [pow_succ, ih, Nat.cast_succ]
          have h2 : (1 + 1 : ZMod 2) = 0 := rfl
          rcases (by decide : ∀ y : ZMod 2, y = 0 ∨ y = 1) (k : ZMod 2) with h | h <;>
            simp [h, h2]
    have hdec : ∀ y : ZMod 2, y = 0 ∨ y = 1 := by decide
    rw [hm m, hm x.val, ZMod.natCast_zmod_val]
    rcases hdec (m : ZMod 2) with h | h <;> rcases hdec x with h' | h' <;>
      simp [h, h'] <;> norm_num
  induction d with
  | zero => simp [chi, dot2]
  | succ d ih =>
      have ih' := ih (Fin.tail a) (Fin.tail s)
      unfold chi
      rw [Fin.prod_univ_succ]
      have hprod : (∏ i : Fin d, if a i.succ then sign (s i.succ) else 1) =
          chi (Fin.tail a) (Fin.tail s) := rfl
      rw [hprod, ih']
      have h0 : (if a 0 then sign (s 0) else 1) =
          (-1 : ℝ) ^ ((maskToVec a 0 * maskToVec s 0).val) := by
        cases ha : a 0 <;> cases hs : s 0 <;> simp [sign, maskToVec, ha, hs, ZMod.val_one]
      rw [h0, ← pow_add, hmod]
      push_cast
      rw [ZMod.natCast_zmod_val, ZMod.natCast_zmod_val]
      change maskToVec a 0 * maskToVec s 0 + dot2 (maskToVec (Fin.tail a)) (maskToVec (Fin.tail s)) =
        dot2 (maskToVec a) (maskToVec s)
      rw [dot2, dot2, Fin.sum_univ_succ]
      rfl

theorem chi_eq_one_of_mem_wordAnn {d : Nat} {S : WordSubspace d}
    {a s : CliffordSign.Mask d} (ha : maskToVec a ∈ S) (hs : maskToVec s ∈ wordAnn S) :
    chi a s = 1 := by
  rw [chi_eq_neg_one_pow_dot2, (mem_wordAnn_iff S _).mp hs _ ha]
  simp

noncomputable def annihilatorLaw {d : Nat} (S : WordSubspace d) : Law d where
  mass s := by
    classical
    exact if maskToVec s ∈ wordAnn S then
      ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹
    else 0
  nonneg s := by
    classical
    split_ifs <;> positivity
  total := by
    classical
    let _ : Fintype (wordAnn S) := Fintype.ofFinite _
    let _ : Fintype {s : CliffordSign.Mask d // maskToVec s ∈ wordAnn S} := Subtype.fintype _
    have hsum : (∑ s : CliffordSign.Mask d, if maskToVec s ∈ wordAnn S then
        ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0) =
      (Fintype.card {s : CliffordSign.Mask d // maskToVec s ∈ wordAnn S} : ℝ) *
        ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ := by
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      congr 2
      rw [Fintype.card_subtype]
    have heq : Fintype.card {s : CliffordSign.Mask d // maskToVec s ∈ wordAnn S} =
        Fintype.card (wordAnn S) := by
      apply Fintype.card_congr
      exact
        { toFun := fun ⟨s, hs⟩ => ⟨maskToVec s, hs⟩
          invFun := fun ⟨v, hv⟩ => ⟨vecToMask v, by simpa using hv⟩
          left_inv := fun ⟨s, _⟩ => by simp
          right_inv := fun ⟨v, _⟩ => by simp }
    rw [hsum, heq, card_wordAnn S]
    have hpos : (2 ^ (d - Module.finrank (ZMod 2) S) : ℝ) ≠ 0 := by positivity
    push_cast
    exact mul_inv_cancel₀ hpos

open Classical in
theorem moment_annihilatorLaw {d : Nat} (S : WordSubspace d) (a : CliffordSign.Mask d) :
    moment (annihilatorLaw S).mass a = if maskToVec a ∈ S then 1 else 0 := by
  classical
  unfold moment annihilatorLaw
  by_cases ha : maskToVec a ∈ S
  · rw [ite_eq_left ha]
    have hterm : ∀ s : CliffordSign.Mask d,
        chi a s * (if maskToVec s ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0) =
        if maskToVec s ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0 := by
      intro s
      split_ifs with hs
      · rw [chi_eq_one_of_mem_wordAnn ha hs, one_mul]
      · rw [mul_zero]
    simp_rw [hterm]
    exact (annihilatorLaw S).total
  · rw [ite_eq_right ha]
    have hnot : maskToVec a ∉ wordAnn (wordAnn S) := by rwa [wordAnn_wordAnn]
    rw [mem_wordAnn_iff] at hnot
    push Not at hnot
    rcases hnot with ⟨v₀, hv₀, hne⟩
    have hv₀_one : dot2 v₀ (maskToVec a) = 1 := by
      have hdec : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
      rcases hdec (dot2 v₀ (maskToVec a)) with h0 | h1
      · exact False.elim (hne h0)
      · exact h1
    let t₀ := vecToMask v₀
    have ht₀ : maskToVec t₀ ∈ wordAnn S := by simpa [t₀] using hv₀
    have hchi_t₀ : chi a t₀ = -1 := by
      rw [chi_eq_neg_one_pow_dot2, dot2_comm]
      have h1 : dot2 (maskToVec t₀) (maskToVec a) = 1 := by simpa [t₀] using hv₀_one
      rw [h1]
      simp [ZMod.val_one]
    have hbij : (∑ s : CliffordSign.Mask d,
        chi a (xorMask t₀ s) * (if maskToVec (xorMask t₀ s) ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0)) =
      ∑ s : CliffordSign.Mask d,
        chi a s * (if maskToVec s ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0) :=
      Fintype.sum_equiv (xorEquiv t₀) _ _ (fun _ => rfl)
    have hneg : (∑ s : CliffordSign.Mask d,
        chi a (xorMask t₀ s) * (if maskToVec (xorMask t₀ s) ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0)) =
      -(∑ s : CliffordSign.Mask d,
        chi a s * (if maskToVec s ∈ wordAnn S then
          ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ else 0)) := by
      rw [← Finset.sum_neg_distrib]
      apply Finset.sum_congr rfl
      intro s _
      have hmem_iff : maskToVec (xorMask t₀ s) ∈ wordAnn S ↔ maskToVec s ∈ wordAnn S := by
        rw [maskToVec_xor]
        constructor
        · intro hadd
          have := (wordAnn S).sub_mem hadd ht₀
          have hsub : maskToVec t₀ + maskToVec s - maskToVec t₀ = maskToVec s := by abel
          rwa [hsub] at this
        · intro hs
          exact (wordAnn S).add_mem ht₀ hs
      have hchi_mul : chi a (xorMask t₀ s) = -chi a s := by
        rw [chi_xor, hchi_t₀, neg_one_mul]
      simp only [hmem_iff, hchi_mul, neg_mul]
    rw [hbij] at hneg
    linarith

/-! ## Canonical conditional expectation onto `wordAlgebra F S` -/

noncomputable def condExp {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι]
    (F : BalancedData d ι) (S : WordSubspace d) : ChannelMap ι :=
  multiplier F F (annihilatorLaw S)

section Properties

variable {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable (F : BalancedData d ι) (hF : WordTraceless F)

theorem condExp_cptp (hF : WordTraceless F) (S : WordSubspace d) : CPTP (condExp F S) :=
  multiplier_cptp F F hF (annihilatorLaw S)

open Classical in
theorem condExp_word (hF : WordTraceless F) (S : WordSubspace d) (a : CliffordSign.Mask d) :
    condExp F S (CliffordSign.word (CliffordSign.gen F) a) =
      if maskToVec a ∈ S then CliffordSign.word (CliffordSign.gen F) a else 0 := by
  classical
  unfold condExp
  rw [multiplier_apply F F (annihilatorLaw S)]
  simp_rw [moment_annihilatorLaw, word_orthogonal F hF]
  rw [Finset.sum_eq_single a]
  · have hc0 : (Fintype.card ι : ℂ) ≠ 0 := by
      exact_mod_cast (ne_of_gt (BalancedData.card_pos (ι := ι)))
    by_cases ha : maskToVec a ∈ S
    · simp [ha, hc0]
    · simp [ha]
  · intro b _ hb
    simp [Ne.symm hb]
  · intro hmem
    exact False.elim (hmem (Finset.mem_univ a))

@[simp] theorem condExp_one (hF : WordTraceless F) (S : WordSubspace d) : condExp F S 1 = 1 := by
  have h := condExp_word F hF S (zeroMask d)
  simpa using h

theorem condExp_mem (S : WordSubspace d) (A : Mat ι) :
    condExp F S A ∈ wordAlgebra F S := by
  unfold condExp
  rw [multiplier_apply F F]
  refine ⟨fun b => (((Fintype.card ι : ℂ)⁻¹ * (moment (annihilatorLaw S).mass b : ℂ)) *
      (A * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace), ?_, rfl⟩
  intro b hb
  dsimp only
  rw [moment_annihilatorLaw, ite_eq_right hb]
  simp

theorem condExp_eq_self_of_mem (hF : WordTraceless F) {S : WordSubspace d} {A : Mat ι}
    (hA : A ∈ wordAlgebra F S) :
    condExp F S A = A := by
  classical
  rcases hA with ⟨c, hc, rfl⟩
  rw [map_sum]
  apply Finset.sum_congr rfl
  intro a _
  rw [map_smul, condExp_word F hF]
  by_cases ha : maskToVec a ∈ S
  · simp [ha]
  · simp [hc a ha]

theorem condExp_eq_self_iff (hF : WordTraceless F) (S : WordSubspace d) (A : Mat ι) :
    condExp F S A = A ↔ A ∈ wordAlgebra F S :=
  ⟨fun h => h ▸ condExp_mem F S A, fun h => condExp_eq_self_of_mem F hF h⟩

theorem condExp_comp (hF : WordTraceless F) (S T : WordSubspace d) :
    (condExp F S).comp (condExp F T) = condExp F (S ⊓ T) := by
  classical
  unfold condExp
  rw [multiplier_eq, multiplier_eq, multiplier_eq, tableMap_comp F F F hF]
  congr 1
  funext a
  rw [moment_annihilatorLaw, moment_annihilatorLaw, moment_annihilatorLaw]
  by_cases haS : maskToVec a ∈ S <;> by_cases haT : maskToVec a ∈ T <;>
    simp [haS, haT, Submodule.mem_inf]

theorem condExp_comm (hF : WordTraceless F) (S T : WordSubspace d) :
    (condExp F S).comp (condExp F T) = (condExp F T).comp (condExp F S) := by
  rw [condExp_comp F hF, condExp_comp F hF, inf_comm]

theorem condExp_idem (hF : WordTraceless F) (S : WordSubspace d) :
    (condExp F S).comp (condExp F S) = condExp F S := by
  rw [condExp_comp F hF, inf_idem]

theorem condExp_tower_left (hF : WordTraceless F) {S T : WordSubspace d} (hST : S ≤ T) :
    (condExp F S).comp (condExp F T) = condExp F S := by
  rw [condExp_comp F hF, inf_eq_left.mpr hST]

theorem condExp_tower_right (hF : WordTraceless F) {S T : WordSubspace d} (hST : S ≤ T) :
    (condExp F T).comp (condExp F S) = condExp F S := by
  rw [condExp_comp F hF, inf_eq_right.mpr hST]

theorem condExp_selfAdjoint_trace (S : WordSubspace d) (A B : Mat ι) :
    (condExp F S A * B).trace = (A * condExp F S B).trace := by
  unfold condExp
  rw [multiplier_apply F F, multiplier_apply F F, Finset.sum_mul, Finset.mul_sum,
    Matrix.trace_sum, Matrix.trace_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [smul_mul_assoc, mul_smul_comm, Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul,
    smul_eq_mul]
  have hwa : (CliffordSign.word (CliffordSign.gen F) b)ᴴ =
      ((-1 : ℂ) ^ revCount b) • CliffordSign.word (CliffordSign.gen F) b :=
    word_conjTranspose_eq F b
  have htr1 : (A * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace =
      ((-1 : ℂ) ^ revCount b) * (A * CliffordSign.word (CliffordSign.gen F) b).trace := by
    rw [hwa, mul_smul_comm, Matrix.trace_smul, smul_eq_mul]
  have htr2 : (B * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace =
      ((-1 : ℂ) ^ revCount b) * (B * CliffordSign.word (CliffordSign.gen F) b).trace := by
    rw [hwa, mul_smul_comm, Matrix.trace_smul, smul_eq_mul]
  rw [htr1, htr2, Matrix.trace_mul_comm (CliffordSign.word (CliffordSign.gen F) b) B]
  ring

theorem condExp_trace_mul (hF : WordTraceless F) (S : WordSubspace d) (A : Mat ι)
    {X : Mat ι} (hX : X ∈ wordAlgebra F S) :
    (X * condExp F S A).trace = (X * A).trace := by
  rw [Matrix.trace_mul_comm X (condExp F S A), condExp_selfAdjoint_trace F S A X,
    condExp_eq_self_of_mem F hF hX, Matrix.trace_mul_comm]

theorem condExp_conjTranspose (S : WordSubspace d) (A : Mat ι) :
    condExp F S (Aᴴ) = (condExp F S A)ᴴ := by
  unfold condExp
  rw [multiplier_apply F F, multiplier_apply F F, conjTranspose_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [conjTranspose_smul, star_mul', star_mul']
  have hcard : star ((Fintype.card ι : ℂ)⁻¹) = (Fintype.card ι : ℂ)⁻¹ := by simp
  have hm : star ((moment (annihilatorLaw S).mass b : ℂ)) =
      (moment (annihilatorLaw S).mass b : ℂ) := by simp
  have htr : (Aᴴ * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace =
      ((-1 : ℂ) ^ revCount b) * star (A * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace := by
    have h1 : (Aᴴ * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace =
        ((-1 : ℂ) ^ revCount b) * (Aᴴ * CliffordSign.word (CliffordSign.gen F) b).trace := by
      rw [word_conjTranspose_eq F b, mul_smul_comm, Matrix.trace_smul, smul_eq_mul]
    have h2 : star (A * (CliffordSign.word (CliffordSign.gen F) b)ᴴ).trace =
        (Aᴴ * CliffordSign.word (CliffordSign.gen F) b).trace := by
      rw [← Matrix.trace_conjTranspose, conjTranspose_mul, conjTranspose_conjTranspose,
        Matrix.trace_mul_comm]
    rw [h1, h2]
  rw [hcard, hm, htr, word_conjTranspose_eq F b, smul_smul]
  congr 1
  ring

omit [Nonempty ι] in
private theorem word_adj_mul_self (a : CliffordSign.Mask d) :
    (CliffordSign.word (CliffordSign.gen F) a)ᴴ *
      CliffordSign.word (CliffordSign.gen F) a = 1 := by
  have h := word_mul_conjTranspose (CliffordSign.gen F) (gen_hermitian F) (gen_square F) a
  have hadj : (CliffordSign.word (CliffordSign.gen F) a)ᴴ =
      ((-1 : ℂ) ^ revCount a) • CliffordSign.word (CliffordSign.gen F) a :=
    word_conjTranspose_eq F a
  rw [hadj] at h ⊢
  rw [mul_smul_comm] at h
  rwa [smul_mul_assoc]

theorem condExp_mul_word_left {S : WordSubspace d} {a : CliffordSign.Mask d}
    (ha : maskToVec a ∈ S) (A : Mat ι) :
    condExp F S (CliffordSign.word (CliffordSign.gen F) a * A) =
      CliffordSign.word (CliffordSign.gen F) a * condExp F S A := by
  classical
  unfold condExp
  rw [multiplier_apply F F, multiplier_apply F F, Finset.mul_sum]
  rw [← Fintype.sum_equiv (xorEquiv a) _ _ (fun _ => rfl)]
  simp_rw [show ∀ x, xorEquiv a x = xorMask a x from fun _ => rfl]
  apply Finset.sum_congr rfl
  intro b' _
  have hmem_iff : maskToVec (xorMask a b') ∈ S ↔ maskToVec b' ∈ S := by
    rw [maskToVec_xor]
    constructor
    · intro hadd
      have := S.sub_mem hadd ha
      have hsub : maskToVec a + maskToVec b' - maskToVec a = maskToVec b' := by abel
      rwa [hsub] at this
    · intro hb'
      exact S.add_mem ha hb'
  simp_rw [moment_annihilatorLaw, hmem_iff]
  rw [mul_smul_comm, word_mul_word]
  have hwa_b : (CliffordSign.word (CliffordSign.gen F) (xorMask a b'))ᴴ *
      CliffordSign.word (CliffordSign.gen F) a =
      ((-1 : ℂ) ^ crossCount a b') • (CliffordSign.word (CliffordSign.gen F) b')ᴴ := by
    have hmul : CliffordSign.word (CliffordSign.gen F) a *
        CliffordSign.word (CliffordSign.gen F) b' =
        ((-1 : ℂ) ^ crossCount a b') •
          CliffordSign.word (CliffordSign.gen F) (xorMask a b') := word_mul_word F a b'
    have hconj := congrArg Matrix.conjTranspose hmul
    rw [conjTranspose_mul, conjTranspose_smul, star_pow, star_neg, star_one] at hconj
    have hmul2 := congrArg (· * CliffordSign.word (CliffordSign.gen F) a) hconj
    simp only [mul_assoc, word_adj_mul_self F a, mul_one, smul_mul_assoc] at hmul2
    have hsq : ((-1 : ℂ) ^ crossCount a b') * ((-1 : ℂ) ^ crossCount a b') = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]
      simp
    have hmul3 := congrArg (((-1 : ℂ) ^ crossCount a b') • ·) hmul2
    simpa [smul_smul, hsq] using hmul3.symm
  have htr : ((CliffordSign.word (CliffordSign.gen F) a * A) *
      (CliffordSign.word (CliffordSign.gen F) (xorMask a b'))ᴴ).trace =
      ((-1 : ℂ) ^ crossCount a b') *
        (A * (CliffordSign.word (CliffordSign.gen F) b')ᴴ).trace := by
    rw [Matrix.trace_mul_cycle, hwa_b, smul_mul_assoc, Matrix.trace_smul, smul_eq_mul,
      Matrix.trace_mul_comm]
  rw [htr, smul_smul]
  congr 1
  ring

theorem condExp_mul_word_right {S : WordSubspace d} {a : CliffordSign.Mask d}
    (ha : maskToVec a ∈ S) (A : Mat ι) :
    condExp F S (A * CliffordSign.word (CliffordSign.gen F) a) =
      condExp F S A * CliffordSign.word (CliffordSign.gen F) a := by
  classical
  unfold condExp
  rw [multiplier_apply F F, multiplier_apply F F, Finset.sum_mul]
  rw [← Fintype.sum_equiv (xorEquiv a) _ _ (fun _ => rfl)]
  simp_rw [show ∀ x, xorEquiv a x = xorMask a x from fun _ => rfl]
  apply Finset.sum_congr rfl
  intro b' _
  have hmem_iff : maskToVec (xorMask a b') ∈ S ↔ maskToVec b' ∈ S := by
    rw [maskToVec_xor]
    constructor
    · intro hadd
      have := S.sub_mem hadd ha
      have hsub : maskToVec a + maskToVec b' - maskToVec a = maskToVec b' := by abel
      rwa [hsub] at this
    · intro hb'
      exact S.add_mem ha hb'
  simp_rw [moment_annihilatorLaw, hmem_iff]
  rw [smul_mul_assoc, xorMask_comm a b', word_mul_word]
  have hwa_b : CliffordSign.word (CliffordSign.gen F) a *
      (CliffordSign.word (CliffordSign.gen F) (xorMask b' a))ᴴ =
      ((-1 : ℂ) ^ crossCount b' a) • (CliffordSign.word (CliffordSign.gen F) b')ᴴ := by
    have hmul : CliffordSign.word (CliffordSign.gen F) b' *
        CliffordSign.word (CliffordSign.gen F) a =
        ((-1 : ℂ) ^ crossCount b' a) •
          CliffordSign.word (CliffordSign.gen F) (xorMask b' a) := word_mul_word F b' a
    have hconj := congrArg Matrix.conjTranspose hmul
    rw [conjTranspose_mul, conjTranspose_smul, star_pow, star_neg, star_one] at hconj
    have hmul2 := congrArg (CliffordSign.word (CliffordSign.gen F) a * ·) hconj
    have hww : CliffordSign.word (CliffordSign.gen F) a *
        (CliffordSign.word (CliffordSign.gen F) a)ᴴ = 1 :=
      word_mul_conjTranspose (CliffordSign.gen F) (gen_hermitian F) (gen_square F) a
    simp only [← mul_assoc, hww, one_mul, mul_smul_comm] at hmul2
    have hsq : ((-1 : ℂ) ^ crossCount b' a) * ((-1 : ℂ) ^ crossCount b' a) = 1 := by
      rw [← pow_add, ← two_mul, pow_mul]
      simp
    have hmul3 := congrArg (((-1 : ℂ) ^ crossCount b' a) • ·) hmul2
    simpa [smul_smul, hsq] using hmul3.symm
  have htr : ((A * CliffordSign.word (CliffordSign.gen F) a) *
      (CliffordSign.word (CliffordSign.gen F) (xorMask b' a))ᴴ).trace =
      ((-1 : ℂ) ^ crossCount b' a) *
        (A * (CliffordSign.word (CliffordSign.gen F) b')ᴴ).trace := by
    rw [mul_assoc A, hwa_b, mul_smul_comm, Matrix.trace_smul, smul_eq_mul]
  rw [htr, smul_smul]
  congr 1
  ring

theorem condExp_bimodule {S : WordSubspace d} {X Y : Mat ι}
    (hX : X ∈ wordAlgebra F S) (hY : Y ∈ wordAlgebra F S) (A : Mat ι) :
    condExp F S (X * A * Y) = X * condExp F S A * Y := by
  have hleft : ∀ Z ∈ wordAlgebra F S, ∀ M : Mat ι, condExp F S (Z * M) = Z * condExp F S M := by
    rintro Z ⟨c, hc, rfl⟩ M
    rw [Finset.sum_mul, map_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro a _
    rw [smul_mul_assoc, map_smul, smul_mul_assoc]
    by_cases ha : maskToVec a ∈ S
    · rw [condExp_mul_word_left F ha]
    · simp [hc a ha]
  have hright : ∀ Z ∈ wordAlgebra F S, ∀ M : Mat ι, condExp F S (M * Z) = condExp F S M * Z := by
    rintro Z ⟨c, hc, rfl⟩ M
    rw [Finset.mul_sum, map_sum, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    rw [mul_smul_comm, map_smul, mul_smul_comm]
    by_cases ha : maskToVec a ∈ S
    · rw [condExp_mul_word_right F ha]
    · simp [hc a ha]
  rw [hright Y hY (X * A), hleft X hX A]

end Properties

end
end Obelisk.Substrate.CliffordWordAlgebra
