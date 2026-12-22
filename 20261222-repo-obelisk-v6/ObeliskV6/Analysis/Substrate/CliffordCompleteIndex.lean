import ObeliskV6.Analysis.Substrate.CliffordConditionalExpectation

/-!
# Exact complete index of observable Clifford word subalgebras

Mathlib (`ObeliskV6.Analysis.Substrate`).

Defines the complete index `completeIndex B E` of a channel `E : ChannelMap ι` relative to a
`*`-subalgebra `B : StarSubalgebra ℂ (Mat ι)` as the infimum of all `r ≥ 0` such that
`r • amplify E X - X` is positive semidefinite for every finite reference `κ` and every positive
semidefinite `X : Mat (κ × ι)` whose matrix blocks lie in `B`.

**Proved.**
* `clifford_completeIndex_bound_iff`, `clifford_completeIndex_eq`: for `S ≤ T : WordSubspace d`,
  `IsCompleteIndexBound (wordAlgebra F T) (condExp F S) r ↔ 2^(dim T - dim S) ≤ r` and
  `completeIndex (wordAlgebra F T) (condExp F S) = 2^(dim T - dim S)`.
* `clifford_completeIndex_eq_one_iff`: `completeIndex (wordAlgebra F T) (condExp F S) = 1 ↔ S = T`.
* `clifford_completeIndex_mul`: multiplicativity along towers `R ≤ S ≤ T`.
* `clifford_completeIndex_commuting_square`: local-to-global invariance
  `completeIndex (wordAlgebra F S) (condExp F (S ⊓ T)) = completeIndex (wordAlgebra F (S ⊔ T)) (condExp F T)`.
* `clifford_log_completeIndex`, `clifford_tree_capacity`: bit-cost logarithm and running-intersection
  inclusion–exclusion capacity across a tree of word subspaces.
-/

namespace Obelisk.Substrate.CliffordWordAlgebra

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Matrix
open scoped BigOperators ComplexOrder

noncomputable section

universe u

/-! ## Reference-amplified membership and complete index -/

def InAlgebraRef {ι : Type u} [Fintype ι] [DecidableEq ι]
    (B : StarSubalgebra ℂ (Mat ι)) {κ : Type u} (X : Mat (κ × ι)) : Prop :=
  ∀ p q : κ, (Matrix.of fun i j => X (p, i) (q, j)) ∈ B

def IsCompleteIndexBound {ι : Type u} [Fintype ι] [DecidableEq ι]
    (B : StarSubalgebra ℂ (Mat ι)) (E : ChannelMap ι) (r : ℝ) : Prop :=
  0 ≤ r ∧ ∀ (κ : Type u) [Fintype κ] [DecidableEq κ] (X : Mat (κ × ι)),
    InAlgebraRef B X → X.PosSemidef → (r • amplify E X - X).PosSemidef

def completeIndex {ι : Type u} [Fintype ι] [DecidableEq ι]
    (B : StarSubalgebra ℂ (Mat ι)) (E : ChannelMap ι) : ℝ :=
  sInf {r : ℝ | IsCompleteIndexBound B E r}

/-! ## Amplification and Choi helpers -/

theorem amplify_add {ι κ : Type u} [Fintype ι] [DecidableEq ι]
    (L M : ChannelMap ι) (X : Mat (κ × ι)) :
    amplify (L + M) X = amplify L X + amplify M X := by
  ext p q
  simp [amplify]

theorem amplify_sub {ι κ : Type u} [Fintype ι] [DecidableEq ι]
    (L M : ChannelMap ι) (X : Mat (κ × ι)) :
    amplify (L - M) X = amplify L X - amplify M X := by
  ext p q
  simp [amplify]

theorem amplify_rsmul {ι κ : Type u} [Fintype ι] [DecidableEq ι]
    (r : ℝ) (L : ChannelMap ι) (X : Mat (κ × ι)) :
    amplify ((r : ℂ) • L) X = r • amplify L X := by
  ext p q
  simp [amplify, Complex.real_smul]

theorem amplify_rawChoi {ι : Type u} [Fintype ι] [DecidableEq ι]
    (L M : ChannelMap ι) :
    amplify L (rawChoi M) = rawChoi (L.comp M) := by
  ext p q
  simp only [amplify, rawChoi, LinearMap.comp_apply]
  rfl

theorem rawChoi_condExp_inAlgebraRef {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (T : WordSubspace d) :
    InAlgebraRef (wordAlgebra F T) (rawChoi (condExp F T)) := by
  intro p q
  have heq : (Matrix.of fun i j => rawChoi (condExp F T) (p, i) (q, j)) =
      condExp F T (Matrix.single p q (1 : ℂ)) := by
    ext i j
    simp [rawChoi]
  rw [heq]
  exact condExp_mem F T _

theorem amplify_condExp_eq_self {d : Nat} {ι κ : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (T : WordSubspace d)
    {X : Mat (κ × ι)} (hX : InAlgebraRef (wordAlgebra F T) X) :
    amplify (condExp F T) X = X := by
  ext p q
  have hblk := condExp_eq_self_of_mem F hF (hX p.1 q.1)
  exact congrArg (fun M : Mat ι => M p.2 q.2) hblk

theorem tableMap_sub {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (D F : BalancedData d ι) (c₁ c₂ : Mask d → ℝ) :
    tableMap D F (fun a => c₁ a - c₂ a) = tableMap D F c₁ - tableMap D F c₂ := by
  apply LinearMap.ext
  intro A
  rw [LinearMap.sub_apply, tableMap_apply, tableMap_apply, tableMap_apply, ← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro b _
  rw [← sub_smul]
  congr 1
  push_cast
  ring

theorem tableMap_rsmul {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (D F : BalancedData d ι) (r : ℝ) (c : Mask d → ℝ) :
    tableMap D F (fun a => r * c a) = (r : ℂ) • tableMap D F c := by
  apply LinearMap.ext
  intro A
  rw [LinearMap.smul_apply, tableMap_apply, tableMap_apply, Finset.smul_sum]
  apply Finset.sum_congr rfl
  intro b _
  rw [smul_smul]
  congr 1
  push_cast
  ring

theorem tableChoi_sub {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (D F : BalancedData d ι) (c₁ c₂ : Mask d → ℝ) :
    tableChoi D F (fun a => c₁ a - c₂ a) = tableChoi D F c₁ - tableChoi D F c₂ := by
  rw [← rawChoi_fromChoi (tableChoi D F (fun a => c₁ a - c₂ a)),
    ← rawChoi_fromChoi (tableChoi D F c₁),
    ← rawChoi_fromChoi (tableChoi D F c₂)]
  change rawChoi (tableMap D F (fun a => c₁ a - c₂ a)) =
    rawChoi (tableMap D F c₁) - rawChoi (tableMap D F c₂)
  rw [tableMap_sub]
  ext p q
  simp [rawChoi]

theorem tableChoi_rsmul {d : Nat} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (D F : BalancedData d ι) (r : ℝ) (c : Mask d → ℝ) :
    tableChoi D F (fun a => r * c a) = r • tableChoi D F c := by
  rw [← rawChoi_fromChoi (tableChoi D F (fun a => r * c a)),
    ← rawChoi_fromChoi (tableChoi D F c)]
  change rawChoi (tableMap D F (fun a => r * c a)) = r • rawChoi (tableMap D F c)
  rw [tableMap_rsmul]
  ext p q
  simp [rawChoi, Complex.real_smul]

theorem inverse_sub {d : Nat} (c₁ c₂ : Mask d → ℝ) (s : Mask d) :
    inverse (fun a => c₁ a - c₂ a) s = inverse c₁ s - inverse c₂ s := by
  unfold inverse
  simp_rw [mul_sub, Finset.sum_sub_distrib]
  ring

theorem inverse_smul {d : Nat} (r : ℝ) (c : Mask d → ℝ) (s : Mask d) :
    inverse (fun a => r * c a) s = r * inverse c s := by
  unfold inverse
  have h : (∑ a, chi a s * (r * c a)) = r * ∑ a, chi a s * c a := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro a _
    ring
  rw [h]
  ring

/-! ## Exact complete index for Clifford conditional expectations -/

theorem wordAnn_antitone {d : Nat} {S T : WordSubspace d} (hST : S ≤ T) :
    wordAnn T ≤ wordAnn S := by
  intro v hv
  rw [mem_wordAnn_iff] at hv ⊢
  intro u hu
  exact hv u (hST hu)

theorem inverse_annihilator_diff {d : Nat} (S T : WordSubspace d) (r : ℝ) (s : Mask d) :
    inverse (fun a => r * moment (annihilatorLaw S).mass a - moment (annihilatorLaw T).mass a) s =
      r * (annihilatorLaw S).mass s - (annihilatorLaw T).mass s := by
  rw [inverse_sub, inverse_smul, inverse_moment, inverse_moment]

theorem clifford_completeIndex_bound_iff {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {S T : WordSubspace d} (hST : S ≤ T) (r : ℝ) :
    IsCompleteIndexBound (wordAlgebra F T) (condExp F S) r ↔
      (2 : ℝ) ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) ≤ r := by
  have hdim_le : Module.finrank (ZMod 2) S ≤ Module.finrank (ZMod 2) T :=
    Submodule.finrank_mono hST
  have hT_le_d : Module.finrank (ZMod 2) T ≤ d := by
    have h := Submodule.finrank_le T
    simpa using h
  have hpow_eq : ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ) /
      ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ) =
      (2 : ℝ) ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) := by
    have hsum : d - Module.finrank (ZMod 2) S =
        (d - Module.finrank (ZMod 2) T) + (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) := by
      omega
    push_cast
    rw [hsum, pow_add]
    have hne : (2 : ℝ) ^ (d - Module.finrank (ZMod 2) T) ≠ 0 := by positivity
    field_simp [hne]
  constructor
  · rintro ⟨_, hbound⟩
    let X := rawChoi (condExp F T)
    have hXpsd : X.PosSemidef := rawChoi_psd_of_cp _ (condExp_cptp F hF T).1
    have hXalg : InAlgebraRef (wordAlgebra F T) X := rawChoi_condExp_inAlgebraRef F T
    have hpsd := hbound ι X hXalg hXpsd
    have hamp : amplify (condExp F S) X = rawChoi (condExp F S) := by
      dsimp only [X]
      rw [amplify_rawChoi, condExp_tower_left F hF hST]
    rw [hamp] at hpsd
    have hchoi : r • rawChoi (condExp F S) - rawChoi (condExp F T) =
        tableChoi F F (fun a => r * moment (annihilatorLaw S).mass a -
          moment (annihilatorLaw T).mass a) := by
      rw [tableChoi_sub, tableChoi_rsmul]
      have hS : rawChoi (condExp F S) = tableChoi F F (moment (annihilatorLaw S).mass) := by
        dsimp only [condExp]
        rw [multiplier_eq, tableMap, rawChoi_fromChoi]
      have hT : rawChoi (condExp F T) = tableChoi F F (moment (annihilatorLaw T).mass) := by
        dsimp only [condExp]
        rw [multiplier_eq, tableMap, rawChoi_fromChoi]
      rw [hS, hT]
    rw [hchoi] at hpsd
    have hnonneg := inverse_nonneg_of_psd F F hF _ hpsd (zeroMask d)
    rw [inverse_annihilator_diff] at hnonneg
    have h0S : (annihilatorLaw S).mass (zeroMask d) =
        ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ := by
      classical
      unfold annihilatorLaw
      simp [maskToVec_zero]
    have h0T : (annihilatorLaw T).mass (zeroMask d) =
        ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ)⁻¹ := by
      classical
      unfold annihilatorLaw
      simp [maskToVec_zero]
    rw [h0S, h0T] at hnonneg
    have hposS : (0 : ℝ) < ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ) := by positivity
    have hmul := mul_le_mul_of_nonneg_right (by linarith :
      ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ)⁻¹ ≤
        r * ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹) hposS.le
    rw [mul_assoc, inv_mul_cancel₀ (ne_of_gt hposS), mul_one, ← div_eq_inv_mul, hpow_eq] at hmul
    exact hmul
  · intro hr
    have hr0 : 0 ≤ r := le_trans (by positivity) hr
    refine ⟨hr0, fun κ _ _ X hXalg hXpsd => ?_⟩
    have hfix : amplify (condExp F T) X = X := amplify_condExp_eq_self F hF T hXalg
    let L : ChannelMap ι :=
      tableMap F F (fun a => r * moment (annihilatorLaw S).mass a - moment (annihilatorLaw T).mass a)
    have hL : L = (r : ℂ) • condExp F S - condExp F T := by
      dsimp only [L, condExp]
      rw [tableMap_sub, tableMap_rsmul, multiplier_eq, multiplier_eq]
    have hamp : r • amplify (condExp F S) X - X = amplify L X := by
      conv_lhs => rhs; rw [← hfix]
      rw [hL, amplify_sub, amplify_rsmul]
    rw [hamp]
    have hcp : CompletelyPositive L := by
      rw [tableMap_cp_iff F F hF]
      intro s
      rw [inverse_annihilator_diff]
      classical
      by_cases hsT : maskToVec s ∈ wordAnn T
      · have hsS : maskToVec s ∈ wordAnn S := wordAnn_antitone hST hsT
        have hmS : (annihilatorLaw S).mass s =
            ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ := by
          unfold annihilatorLaw
          simp [hsS]
        have hmT : (annihilatorLaw T).mass s =
            ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ)⁻¹ := by
          unfold annihilatorLaw
          simp [hsT]
        rw [hmS, hmT]
        have hposS : (0 : ℝ) < ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ) := by positivity
        have h1 : ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ)⁻¹ ≤
            r * ((2 ^ (d - Module.finrank (ZMod 2) S) : ℕ) : ℝ)⁻¹ := by
          have hposT : (0 : ℝ) < ((2 ^ (d - Module.finrank (ZMod 2) T) : ℕ) : ℝ) := by positivity
          have this' := mul_le_mul_of_nonneg_right hr (inv_nonneg.mpr hposS.le)
          rw [← hpow_eq] at this'
          field_simp [ne_of_gt hposS, ne_of_gt hposT] at this' ⊢
          exact this'
        linarith
      · have hmT : (annihilatorLaw T).mass s = 0 := by
          unfold annihilatorLaw
          simp [hsT]
        rw [hmT, sub_zero]
        exact mul_nonneg hr0 ((annihilatorLaw S).nonneg s)
    exact hcp κ X hXpsd

theorem clifford_completeIndex_eq {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {S T : WordSubspace d} (hST : S ≤ T) :
    completeIndex (wordAlgebra F T) (condExp F S) =
      (2 : ℝ) ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) := by
  unfold completeIndex
  have hset : {r : ℝ | IsCompleteIndexBound (wordAlgebra F T) (condExp F S) r} =
      Set.Ici ((2 : ℝ) ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S)) := by
    ext r
    exact clifford_completeIndex_bound_iff F hF hST r
  rw [hset, csInf_Ici]

theorem clifford_completeIndex_eq_one_iff {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {S T : WordSubspace d} (hST : S ≤ T) :
    completeIndex (wordAlgebra F T) (condExp F S) = 1 ↔ S = T := by
  rw [clifford_completeIndex_eq F hF hST]
  constructor
  · intro h
    have h0 : Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S = 0 := by
      by_contra hne
      have hpos : 0 < Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S :=
        Nat.pos_of_ne_zero hne
      have hgt : (1 : ℝ) < (2 : ℝ) ^ (Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S) :=
        one_lt_pow₀ (by norm_num) hne
      linarith
    have hle : Module.finrank (ZMod 2) T ≤ Module.finrank (ZMod 2) S := by omega
    exact Submodule.eq_of_le_of_finrank_eq hST (le_antisymm (Submodule.finrank_mono hST) hle)
  · rintro rfl
    simp

theorem clifford_completeIndex_mul {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {R S T : WordSubspace d} (hRS : R ≤ S) (hST : S ≤ T) :
    completeIndex (wordAlgebra F T) (condExp F R) =
      completeIndex (wordAlgebra F S) (condExp F R) *
        completeIndex (wordAlgebra F T) (condExp F S) := by
  rw [clifford_completeIndex_eq F hF (le_trans hRS hST),
    clifford_completeIndex_eq F hF hRS,
    clifford_completeIndex_eq F hF hST, ← pow_add]
  congr 1
  have h1 : Module.finrank (ZMod 2) R ≤ Module.finrank (ZMod 2) S := Submodule.finrank_mono hRS
  have h2 : Module.finrank (ZMod 2) S ≤ Module.finrank (ZMod 2) T := Submodule.finrank_mono hST
  omega

theorem clifford_completeIndex_commuting_square {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F) (S T : WordSubspace d) :
    completeIndex (wordAlgebra F S) (condExp F (S ⊓ T)) =
      completeIndex (wordAlgebra F (S ⊔ T)) (condExp F T) := by
  rw [clifford_completeIndex_eq F hF (@inf_le_left (WordSubspace d) _ S T),
    clifford_completeIndex_eq F hF (@le_sup_right (WordSubspace d) _ S T)]
  congr 1
  have h := Submodule.finrank_sup_add_finrank_inf_eq S T
  have h1 : Module.finrank (ZMod 2) (S ⊓ T : WordSubspace d) ≤ Module.finrank (ZMod 2) S :=
    Submodule.finrank_mono inf_le_left
  have h2 : Module.finrank (ZMod 2) T ≤ Module.finrank (ZMod 2) (S ⊔ T : WordSubspace d) :=
    Submodule.finrank_mono le_sup_right
  omega

theorem clifford_log_completeIndex {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    {S T : WordSubspace d} (hST : S ≤ T) :
    Real.log (completeIndex (wordAlgebra F T) (condExp F S)) =
      ((Module.finrank (ZMod 2) T - Module.finrank (ZMod 2) S : ℕ) : ℝ) * Real.log 2 := by
  rw [clifford_completeIndex_eq F hF hST, Real.log_pow]

/-- Running-intersection inclusion–exclusion capacity for a tree of subspaces:
if each `S (i+1)` shares `I i` with `⨆ j ≤ i, S j` (i.e. `(⨆ j ≤ i, S j) ⊓ S (i+1) = I i`),
then the total complete index from `⊥` to `⨆ i, S i` telescopes via the commuting-square law. -/
theorem clifford_tree_capacity {d : Nat} {ι : Type u}
    [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData d ι) (hF : WordTraceless F)
    (n : Nat) (S : Fin (n + 1) → WordSubspace d) (I : Fin n → WordSubspace d)
    (hI : ∀ i : Fin n,
      (Finset.univ.filter (fun j : Fin (n + 1) => j.val ≤ i.val) |>.sup S) ⊓ S i.succ = I i)
    (hIle : ∀ i : Fin n, I i ≤ S i.succ) :
    completeIndex (wordAlgebra F (Finset.univ.sup S)) (condExp F ⊥) =
      completeIndex (wordAlgebra F (S 0)) (condExp F ⊥) *
        ∏ i : Fin n, completeIndex (wordAlgebra F (S i.succ)) (condExp F (I i)) := by
  induction n with
  | zero =>
      simp only [Finset.univ_eq_empty, Finset.prod_empty, mul_one]
      have h0 : Finset.univ.sup S = S 0 := by
        rw [show (Finset.univ : Finset (Fin 1)) = {0} from rfl, Finset.sup_singleton]
      rw [h0]
  | succ n ih =>
      let S' : Fin (n + 1) → WordSubspace d := fun j => S j.castSucc
      let I' : Fin n → WordSubspace d := fun i => I i.castSucc
      have huniv : (Finset.univ : Finset (Fin (n + 2))) =
          insert (Fin.last (n + 1)) (Finset.image Fin.castSucc Finset.univ) := by
        ext j
        simp only [Finset.mem_univ, Finset.mem_insert, Finset.mem_image, true_and, true_iff]
        exact Fin.lastCases (Or.inl rfl) (fun k => Or.inr ⟨k, rfl⟩) j
      have hsup_eq : Finset.univ.sup S = Finset.univ.sup S' ⊔ S (Fin.last (n + 1)) := by
        rw [huniv, Finset.sup_insert, Finset.sup_image, sup_comm]
        rfl
      have hpref_eq : (Finset.univ.filter (fun j : Fin (n + 2) => j.val ≤ n) |>.sup S) =
          Finset.univ.sup S' := by
        have hfilt : (Finset.univ.filter (fun j : Fin (n + 2) => j.val ≤ n)) =
            Finset.image Fin.castSucc Finset.univ := by
          ext j
          simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image, Fin.exists_iff]
          constructor
          · intro hj
            refine ⟨j.val, by omega, ?_⟩
            ext
            simp
          · rintro ⟨a, ha, rfl⟩
            simpa using Nat.le_of_lt_succ ha
        rw [hfilt, Finset.sup_image]
        rfl
      have hI' : ∀ i : Fin n,
          (Finset.univ.filter (fun j : Fin (n + 1) => j.val ≤ i.val) |>.sup S') ⊓ S' i.succ = I' i := by
        intro i
        have h := hI i.castSucc
        simp only [← Fin.castSucc_succ] at h
        have hfilt : Finset.image Fin.castSucc (Finset.univ.filter (fun j : Fin (n + 1) => j.val ≤ i.val)) =
            Finset.univ.filter (fun j : Fin (n + 2) => j.val ≤ i.castSucc.val) := by
          ext j
          simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and]
          constructor
          · rintro ⟨k, hk, rfl⟩
            simpa using hk
          · intro hj
            have hlt : j.val < n + 1 := by
              have : i.castSucc.val < n + 1 := i.castSucc.isLt
              omega
            exact ⟨⟨j.val, hlt⟩, hj, by ext; simp⟩
        dsimp only [S', I']
        rw [← h, ← hfilt, Finset.sup_image]
        rfl
      have hIle' : ∀ i : Fin n, I' i ≤ S' i.succ := fun i => hIle i.castSucc
      have ih' := ih S' I' hI' hIle'
      have hmul := clifford_completeIndex_mul F hF
        (bot_le : ⊥ ≤ Finset.univ.sup S')
        (le_sup_left : Finset.univ.sup S' ≤ Finset.univ.sup S' ⊔ S (Fin.last (n + 1)))
      have hsq := clifford_completeIndex_commuting_square F hF
        (S (Fin.last (n + 1))) (Finset.univ.sup S')
      rw [sup_comm, inf_comm] at hsq
      have hlast : (Finset.univ.sup S') ⊓ S (Fin.last (n + 1)) = I (Fin.last n) := by
        rw [← hpref_eq]
        exact hI (Fin.last n)
      rw [hsup_eq, hmul, ih', ← hsq, hlast]
      rw [Fin.prod_univ_castSucc]
      simp only [S', I', Fin.castSucc_zero, Fin.castSucc_succ, Fin.succ_last]
      ring

end
end Obelisk.Substrate.CliffordWordAlgebra
