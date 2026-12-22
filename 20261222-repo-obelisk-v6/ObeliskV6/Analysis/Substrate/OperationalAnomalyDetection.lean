import ObeliskV6.Analysis.Substrate.OperationalFusionIndex
import ObeliskV6.Analysis.Games.OperationalTransgression
import ObeliskV6.Analysis.Information.SystemONormalForm

/-!
# Operational 3-cocycle anomaly detection via complete index and System O normal form

Mathlib (`ObeliskV6.Analysis.Substrate`).

Joins the observable-algebra complete-index tower (`CliffordCompleteIndex`, `FiniteInclusionIndex`,
`OperationalFusionIndex`) and the general finite-dimensional System O normal form
(`SystemONormalForm`) to 3-cocycle transgression in twisted quantum doubles `Z(Vec_{(ℤ/2)^n}^ω)`
(`MixedFluxMultiplicity`, `OperationalTransgression`):

1. **Gauge-invariant flux complete index and Clifford/matrix carrier agreement
   (`fluxCompleteIndex`, `fluxCompleteIndex_eq_clifford_completeIndex`,
   `fluxCompleteIndex_gauge_invariant`, `irred_carrier_index_eq_fluxCompleteIndex`):**
   Because `ElemAb2 n = WordSpace n = Fin n → ZMod 2`, the transgressed commutator radical
   `rad c g : WordSubspace n` of any `c : NormalizedCocycle3 n` at flux `g` defines a gauge-invariant
   complete index `fluxCompleteIndex c g = 2^(n - finrank (rad c g))` coinciding both with
   `completeIndex (wordAlgebra F ⊤) (condExp F (rad c g))` and with `(Fintype.card ι)^2 =
   finiteCompleteIndex (singleMatrixData (Fintype.card ι) _)` for every irreducible projective
   `g`-flux representation `ρ : ProjRep c g ι`.
2. **Sharp anomaly-free vs. anomalous flux threshold and System O embedding
   (`fluxCompleteIndex_eq_one_iff`, `anomalous_flux_threshold_ge_four`,
   `real_anomalous_pair_systemO_normal_form`):**
   `fluxCompleteIndex c g = 1` iff `rad c g = ⊤` (`∀ x y, B c g x y = 1`, scalar `1 × 1` sector).
   Whenever `∃ x y, B c g x y = -1`, any irreducible projective `g`-flux realization carries an
   anticommuting unitary pair `ρ.U x * ρ.U y + ρ.U y * ρ.U x = 0`, forcing `Fintype.card ι ≥ 2` and
   `fluxCompleteIndex c g ≥ 4`; if `(x, y)` admits a real symmetric involution realization,
   `SystemONormalForm` forces `Even (Fintype.card ι)` and orthogonal equivalence to
   `(blockZ m, blockX m)`.
3. **Explicit Type-III `(ℤ/2)³` anomaly witness vs. trivial cocycle null control
   (`trivialCocycle3`, `typeIIICocycle3`, `trivialCocycle3_fluxCompleteIndex_eq_one`,
   `typeIIICocycle3_anomalous_flux_index_eq_four`):**
   The trivial 3-cocycle has `fluxCompleteIndex = 1` on every flux `g : ElemAb2 n`, whereas the
   Type-III cubic 3-cocycle `ω(a, b, d) = (-1)^{a₀ b₁ d₂}` on `(ℤ/2)³` has transgressed commutator
   `B_g(x, y) = (-1)^{g₀(x₁ y₂ + y₁ x₂) + g₁(x₀ y₂ + y₀ x₂) + g₂(x₀ y₁ + y₀ x₁)}`, radical
   `rad (1, 0, 0) = span {(1, 0, 0)}` of dimension `1`, and exact anomalous complete index `4`.
-/

namespace Obelisk.Substrate.OperationalAnomalyDetection

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Obelisk.Substrate.CliffordWordAlgebra
open Obelisk.Substrate.FiniteInclusionIndex
open ObeliskV6.Analysis.Games.MixedFluxMultiplicity
open ObeliskV6.Analysis.Games.OperationalTransgression
open ObeliskV6.Analysis.Information.SystemOMultiplicity
open ObeliskV6.Analysis.Information.SystemONormalForm
open Matrix
open scoped BigOperators

noncomputable section

universe u

/-! ## 1. Gauge-invariant flux complete index and irreducible carrier index identity -/

/-- Operational complete index `2^(n - dim_{ℤ/2}(rad c g))` of the `g`-flux transgressed sector of
a normalized 3-cocycle `c : NormalizedCocycle3 n` on `ElemAb2 n = WordSpace n`. -/
def fluxCompleteIndex {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) : ℝ :=
  (2 : ℝ) ^ (n - Module.finrank (ZMod 2) ↥(rad c g))

theorem finrank_rad_le {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    Module.finrank (ZMod 2) ↥(rad c g) ≤ n := by
  have hle : Module.finrank (ZMod 2) ↥(rad c g) ≤
      Module.finrank (ZMod 2) (ElemAb2 n) := Submodule.finrank_le (rad c g)
  have hn : Module.finrank (ZMod 2) (ElemAb2 n) = n := by simp [ElemAb2]
  omega

/-- Exact agreement between `fluxCompleteIndex c g` and the Clifford observable-algebra complete
index `[wordAlgebra F ⊤ : wordAlgebra F (rad c g)]`. -/
theorem fluxCompleteIndex_eq_clifford_completeIndex
    {n : ℕ} {ι : Type u} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (F : BalancedData n ι) (hF : WordTraceless F)
    (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    completeIndex (wordAlgebra F ⊤) (condExp F (rad c g)) = fluxCompleteIndex c g := by
  rw [clifford_completeIndex_eq F hF (le_top : (rad c g : WordSubspace n) ≤ ⊤)]
  have htop : Module.finrank (ZMod 2) ↥(⊤ : WordSubspace n) = n := by
    rw [finrank_top]; simp [WordSpace]
  rw [htop]
  rfl

theorem rad_gauge_invariant {n : ℕ} (c : NormalizedCocycle3 n) (b : NormalizedCochain2 n)
    (g : ElemAb2 n) :
    rad (mulCoboundary c b) g = rad c g := by
  ext z
  simp only [mem_rad_iff, B_gauge_invariant]

/-- Gauge invariance of `fluxCompleteIndex` under 3-coboundary shifts `ω ↦ ω · dβ`. -/
theorem fluxCompleteIndex_gauge_invariant {n : ℕ} (c : NormalizedCocycle3 n)
    (b : NormalizedCochain2 n) (g : ElemAb2 n) :
    fluxCompleteIndex (mulCoboundary c b) g = fluxCompleteIndex c g := by
  unfold fluxCompleteIndex
  rw [rad_gauge_invariant]

/-- **Irreducible projective carrier complete-index identity:** for every irreducible projective
`g`-flux representation `ρ : ProjRep c g ι`, the matrix carrier dimension `d_g = Fintype.card ι`
satisfies `d_g ^ 2 = fluxCompleteIndex c g` and matches `finiteCompleteIndex (singleMatrixData d_g _)`,
so `n - dim_{ℤ/2}(rad c g)` is always even. -/
theorem irred_carrier_index_eq_fluxCompleteIndex {n : ℕ} (c : NormalizedCocycle3 n)
    {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) (hIrr : IsIrreducible c ρ) :
    (Fintype.card ι) ^ 2 = 2 ^ (n - Module.finrank (ZMod 2) ↥(rad c g)) ∧
    ((Fintype.card ι : ℝ) ^ 2) = fluxCompleteIndex c g ∧
    finiteCompleteIndex (singleMatrixData (Fintype.card ι) Fintype.card_pos) =
      fluxCompleteIndex c g := by
  classical
  have hprod := irred_card_sq_mul_rad c ρ hIrr
  rw [card_rad_eq_pow c g] at hprod
  have hle := finrank_rad_le c g
  have hpow_split : 2 ^ n =
      2 ^ (n - Module.finrank (ZMod 2) ↥(rad c g)) *
        2 ^ Module.finrank (ZMod 2) ↥(rad c g) := by
    rw [← pow_add, Nat.sub_add_cancel hle]
  rw [hpow_split] at hprod
  have hpos : 0 < 2 ^ Module.finrank (ZMod 2) ↥(rad c g) :=
    Nat.pow_pos (by decide : 0 < 2)
  have hnat : (Fintype.card ι) ^ 2 = 2 ^ (n - Module.finrank (ZMod 2) ↥(rad c g)) :=
    Nat.mul_right_cancel hpos hprod
  have hreal : ((Fintype.card ι : ℝ) ^ 2) = fluxCompleteIndex c g := by
    unfold fluxCompleteIndex
    exact_mod_cast hnat
  refine ⟨hnat, hreal, ?_⟩
  rw [single_matrix_index (Fintype.card ι) Fintype.card_pos, hreal]

/-! ## 2. Sharp anomaly-free vs. anomalous flux dichotomy and System O normal form -/

theorem B_eq_one_or_neg_one_of_cocycle {n : ℕ} (c : NormalizedCocycle3 n)
    (g x y : ElemAb2 n) :
    B c g x y = 1 ∨ B c g x y = -1 :=
  sq_eq_one_iff.mp (B_sq_one c g x y)

/-- **Anomaly-free flux characterization (`fluxCompleteIndex = 1`):** `fluxCompleteIndex c g = 1`
if and only if `rad c g = ⊤`, equivalently `B c g x y = 1` for all `x, y : ElemAb2 n`. -/
theorem fluxCompleteIndex_eq_one_iff {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    fluxCompleteIndex c g = 1 ↔ (∀ x y : ElemAb2 n, B c g x y = 1) := by
  have hle := finrank_rad_le c g
  constructor
  · intro h1
    unfold fluxCompleteIndex at h1
    have hexp0 : n - Module.finrank (ZMod 2) ↥(rad c g) = 0 := by
      by_contra hne
      have hpos : 1 ≤ n - Module.finrank (ZMod 2) ↥(rad c g) := Nat.pos_of_ne_zero hne
      have hge2 : (2 : ℝ) ^ 1 ≤ (2 : ℝ) ^ (n - Module.finrank (ZMod 2) ↥(rad c g)) :=
        pow_le_pow_right₀ (by norm_num) hpos
      linarith
    have hfeq : Module.finrank (ZMod 2) ↥(rad c g) = Module.finrank (ZMod 2) (ElemAb2 n) := by
      have hn : Module.finrank (ZMod 2) (ElemAb2 n) = n := by simp [ElemAb2]
      omega
    have htop : rad c g = ⊤ := Submodule.eq_top_of_finrank_eq hfeq
    intro x y
    have hx : x ∈ rad c g := by rw [htop]; exact Submodule.mem_top
    exact hx y
  · intro hall
    have htop : rad c g = ⊤ := by
      ext x
      simp only [Submodule.mem_top, iff_true, mem_rad_iff]
      exact hall x
    unfold fluxCompleteIndex
    rw [htop, finrank_top]
    have hn : Module.finrank (ZMod 2) (ElemAb2 n) = n := by simp [ElemAb2]
    rw [hn, Nat.sub_self, pow_zero]

/-- Whenever `B c g x y = -1`, the projective operators `ρ.U x` and `ρ.U y` anticommute in every
projective `g`-flux representation `ρ`. -/
theorem anomalous_pair_anticommute {n : ℕ} (c : NormalizedCocycle3 n)
    {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) {x y : ElemAb2 n} (hB : B c g x y = -1) :
    ρ.U x * ρ.U y + ρ.U y * ρ.U x = 0 := by
  have hα : alpha c g x y = -alpha c g y x := by
    unfold B at hB
    have hz := alpha_ne_zero c g y x
    field_simp [hz] at hB
    linear_combination hB
  rw [ρ.mul_law x y, ρ.mul_law y x, add_comm y x, hα, neg_smul, neg_add_cancel]

/-- **Sharp anomalous flux jump (`1 → ≥ 4`):** a flux sector `g` carries a non-trivial transgressed
commutator sign `∃ x y, B c g x y = -1` if and only if `4 ≤ fluxCompleteIndex c g`, and every
irreducible projective `g`-flux representation has anticommuting unitary operators and carrier
dimension `Fintype.card ι ≥ 2`. -/
theorem anomalous_flux_threshold_ge_four {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    (∃ x y : ElemAb2 n, B c g x y = -1) ↔ 4 ≤ fluxCompleteIndex c g := by
  constructor
  · rintro ⟨x, y, hB⟩
    obtain ⟨ι, hfin, hdec, hne, ρ, hIrr⟩ := exists_irred_projRep c g
    let _ := hfin; let _ := hdec; let _ := hne
    have hanti := anomalous_pair_anticommute c ρ hB
    have hcard_ge2 : 2 ≤ Fintype.card ι := by
      by_contra hlt
      have hpos : 0 < Fintype.card ι := Fintype.card_pos
      have hc1 : Fintype.card ι = 1 := by omega
      have hsub : Subsingleton ι := Fintype.card_le_one_iff_subsingleton.mp hc1.le
      let i₀ : ι := Classical.arbitrary ι
      have hcomm : ρ.U x * ρ.U y = ρ.U y * ρ.U x := by
        ext i j
        have hi : i = i₀ := Subsingleton.elim i i₀
        have hj : j = i₀ := Subsingleton.elim j i₀
        subst hi hj
        simp only [Matrix.mul_apply]
        have hu : (Finset.univ : Finset ι) = {i₀} := by
          ext k; simp [Subsingleton.elim k i₀]
        simp [hu, mul_comm]
      rw [← hcomm] at hanti
      have hzero : ρ.U x * ρ.U y = 0 := by
        ext i j
        have hij := congrFun (congrFun hanti i) j
        simp only [Matrix.add_apply, Matrix.zero_apply] at hij ⊢
        linear_combination hij / 2
      have hunit : (ρ.U x * ρ.U y) * (ρ.U y)ᴴ * (ρ.U x)ᴴ = 1 := by
        rw [Matrix.mul_assoc (ρ.U x) (ρ.U y) (ρ.U y)ᴴ, ρ.unitary y, Matrix.mul_one, ρ.unitary x]
      rw [hzero, Matrix.zero_mul, Matrix.zero_mul] at hunit
      have h01 := congrFun (congrFun hunit i₀) i₀
      simp at h01
    have hsq_ge4 : (4 : ℝ) ≤ (Fintype.card ι : ℝ) ^ 2 := by
      have hc2 : (2 : ℝ) ≤ (Fintype.card ι : ℝ) := by exact_mod_cast hcard_ge2
      nlinarith
    rw [(irred_carrier_index_eq_fluxCompleteIndex c ρ hIrr).2.1] at hsq_ge4
    exact hsq_ge4
  · intro hge4
    by_contra hnone
    push Not at hnone
    have hall : ∀ x y : ElemAb2 n, B c g x y = 1 := by
      intro x y
      rcases B_eq_one_or_neg_one_of_cocycle c g x y with h1 | hm1
      · exact h1
      · exact False.elim (hnone x y hm1)
    have hidx1 : fluxCompleteIndex c g = 1 := (fluxCompleteIndex_eq_one_iff c g).mpr hall
    linarith

/-- **System O orthogonal normal form for real symmetric anomalous flux pairs:** whenever a pair
`x, y : ElemAb2 n` with `B c g x y = -1` is realized by real symmetric involutions `Ux, Uy` on a
finite carrier `ι` (`Ux * Uy + Uy * Ux = 0`), `SystemONormalForm` forces `Even (Fintype.card ι)`
and gives an orthogonal equivalence `Q` conjugating `(Ux, Uy)` simultaneously to
`(blockZ m, blockX m)`. -/
theorem real_anomalous_pair_systemO_normal_form
    {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n)
    (hB : B c g x y = -1)
    {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (Ux Uy : Matrix ι ι ℝ)
    (hUxsym : Uxᵀ = Ux) (hUysym : Uyᵀ = Uy)
    (hUx : Ux * Ux = 1) (hUy : Uy * Uy = 1)
    (hcomm : Ux * Uy = (if B c g x y = -1 then (-1 : ℝ) else 1) • (Uy * Ux)) :
    Even (Fintype.card ι) ∧
    ∃ (m : ℕ) (_ : 0 < m),
      Fintype.card ι = 2 * m ∧
      ∃ Q : Matrix ι (Fin 2 × Fin m) ℝ,
        Qᵀ * Q = 1 ∧ Q * Qᵀ = 1 ∧
        Qᵀ * Ux * Q = blockZ m ∧
        Qᵀ * Uy * Q = blockX m := by
  have hanti : Ux * Uy + Uy * Ux = 0 := by
    rw [hcomm]
    simp only [hB, ↓reduceIte, neg_one_smul, neg_add_cancel]
  refine ⟨systemO_even_card Ux Uy hUxsym hUysym hUx hUy hanti, ?_⟩
  obtain ⟨m, Q, hcard, hQtQ, hQQt, hZ, hX⟩ :=
    systemO_orthogonal_normal_form Ux Uy hUxsym hUysym hUx hUy hanti
  have hm_pos : 0 < m := by
    have hc : 0 < Fintype.card ι := Fintype.card_pos
    omega
  exact ⟨m, hm_pos, hcard, Q, hQtQ, hQQt, hZ, hX⟩

/-! ## 3. Explicit Type-III cubic 3-cocycle witness on `(ℤ/2)³` vs. trivial cocycle control -/

/-- Null-control trivial normalized 3-cocycle `ω = 1` on `ElemAb2 n`. -/
def trivialCocycle3 (n : ℕ) : NormalizedCocycle3 n where
  ω _ _ _ := 1
  unit_mod _ _ _ := by simp
  cocycle _ _ _ _ := by simp
  norm_left _ _ := rfl
  norm_mid _ _ := rfl
  norm_right _ _ := rfl

theorem trivialCocycle3_fluxCompleteIndex_eq_one (n : ℕ) (g : ElemAb2 n) :
    fluxCompleteIndex (trivialCocycle3 n) g = 1 := by
  rw [fluxCompleteIndex_eq_one_iff]
  intro x y
  simp [B, alpha, trivialCocycle3]

/-- Character `(-1)^t : ℂ` of `t : ZMod 2`. -/
def zmod2Sign (t : ZMod 2) : ℂ := if t = 1 then -1 else 1

@[simp] theorem zmod2Sign_zero : zmod2Sign 0 = 1 := by
  simp [zmod2Sign, (by decide : (0 : ZMod 2) ≠ 1)]

@[simp] theorem zmod2Sign_one : zmod2Sign 1 = -1 := by
  simp [zmod2Sign]

theorem zmod2Sign_add (s t : ZMod 2) :
    zmod2Sign (s + t) = zmod2Sign s * zmod2Sign t := by
  rcases zmod2_eq_zero_or_one s with rfl | rfl <;>
    rcases zmod2_eq_zero_or_one t with rfl | rfl <;>
    simp [zmod2Sign_zero, zmod2Sign_one, (by decide : (1 : ZMod 2) + 1 = 0)]

theorem zmod2Sign_inv (t : ZMod 2) : (zmod2Sign t)⁻¹ = zmod2Sign t := by
  rcases zmod2_eq_zero_or_one t with rfl | rfl <;>
    simp [zmod2Sign_zero, zmod2Sign_one]

theorem zmod2Sign_unit (t : ZMod 2) : zmod2Sign t * star (zmod2Sign t) = 1 := by
  rcases zmod2_eq_zero_or_one t with rfl | rfl <;>
    simp [zmod2Sign_zero, zmod2Sign_one]

/-- Trilinear cubic phase `a₀ b₁ d₂` on `ElemAb2 3 = Fin 3 → ZMod 2`. -/
def typeIIIPhase (a b d : ElemAb2 3) : ZMod 2 := a 0 * b 1 * d 2

/-- Type-III normalized 3-cocycle `ω(a, b, d) = (-1)^{a₀ b₁ d₂}` on `(ℤ/2)³`. -/
def typeIIICocycle3 : NormalizedCocycle3 3 where
  ω a b d := zmod2Sign (typeIIIPhase a b d)
  unit_mod a b d := zmod2Sign_unit _
  cocycle a b d e := by
    rw [← zmod2Sign_add, ← zmod2Sign_add, ← zmod2Sign_add]
    congr 1
    simp only [typeIIIPhase, Pi.add_apply]
    ring
  norm_left b d := by simp [typeIIIPhase]
  norm_mid a d := by simp [typeIIIPhase]
  norm_right a b := by simp [typeIIIPhase]

/-- Closed-form transgressed alternating bilinear sign `B` of `typeIIICocycle3`. -/
theorem typeIIICocycle3_B_eq (g x y : ElemAb2 3) :
    B typeIIICocycle3 g x y =
      zmod2Sign (g 0 * (x 1 * y 2 + y 1 * x 2) +
                 g 1 * (x 0 * y 2 + y 0 * x 2) +
                 g 2 * (x 0 * y 1 + y 0 * x 1)) := by
  have hneg : ∀ t : ZMod 2, -t = t := fun t => CharTwo.neg_eq t
  unfold B alpha typeIIICocycle3
  simp only [zmod2Sign_inv, ← zmod2Sign_add]
  congr 1
  simp only [typeIIIPhase]
  calc ((g 0 * x 1 * y 2 + x 0 * y 1 * g 2) + x 0 * g 1 * y 2) +
        (((g 0 * y 1 * x 2 + y 0 * x 1 * g 2) + y 0 * g 1 * x 2))
      = g 0 * (x 1 * y 2 + y 1 * x 2) +
        g 1 * (x 0 * y 2 + y 0 * x 2) +
        g 2 * (x 0 * y 1 + y 0 * x 1) := by ring

/-- **Explicit Type-III `(ℤ/2)³` anomaly certificate:** at flux `g = e₀ = (1, 0, 0)`,
`typeIIICocycle3` transgresses to `B_g(e₁, e₂) = -1` with commutator radical
`rad typeIIICocycle3 e₀ = span {e₀}` of `ℤ/2`-dimension `1` and exact operational complete index
`fluxCompleteIndex typeIIICocycle3 e₀ = 4` (versus `1` for `trivialCocycle3 3`). -/
theorem typeIIICocycle3_anomalous_flux_index_eq_four :
    let e₀ : ElemAb2 3 := Pi.single 0 1
    let e₁ : ElemAb2 3 := Pi.single 1 1
    let e₂ : ElemAb2 3 := Pi.single 2 1
    B typeIIICocycle3 e₀ e₁ e₂ = -1 ∧
    rad typeIIICocycle3 e₀ = Submodule.span (ZMod 2) ({e₀} : Set (ElemAb2 3)) ∧
    Module.finrank (ZMod 2) ↥(rad typeIIICocycle3 e₀) = 1 ∧
    fluxCompleteIndex typeIIICocycle3 e₀ = 4 ∧
    fluxCompleteIndex (trivialCocycle3 3) e₀ = 1 := by
  intro e₀ e₁ e₂
  have hBe12 : B typeIIICocycle3 e₀ e₁ e₂ = -1 := by
    rw [typeIIICocycle3_B_eq]
    have hexp :
        e₀ 0 * (e₁ 1 * e₂ 2 + e₂ 1 * e₁ 2) +
        e₀ 1 * (e₁ 0 * e₂ 2 + e₂ 0 * e₁ 2) +
        e₀ 2 * (e₁ 0 * e₂ 1 + e₂ 0 * e₁ 1) = 1 := by
      dsimp [e₀, e₁, e₂]
      decide
    rw [hexp, zmod2Sign_one]
  have hrad : rad typeIIICocycle3 e₀ = Submodule.span (ZMod 2) ({e₀} : Set (ElemAb2 3)) := by
    apply le_antisymm
    · intro z hz
      rw [Submodule.mem_span_singleton]
      have hz1 : B typeIIICocycle3 e₀ z e₂ = 1 := hz e₂
      have hz2 : B typeIIICocycle3 e₀ z e₁ = 1 := hz e₁
      rw [typeIIICocycle3_B_eq] at hz1 hz2
      have h10 : z 1 = 0 := by
        have h : zmod2Sign (1 * (z 1 * 1 + 0 * z 2) + 0 + 0) = 1 := by
          simpa [e₀, e₂] using hz1
        have h' : zmod2Sign (z 1) = 1 := by simpa using h
        rcases zmod2_eq_zero_or_one (z 1) with h0 | h1
        · exact h0
        · rw [h1, zmod2Sign_one] at h'; norm_num at h'
      have h20 : z 2 = 0 := by
        have h : zmod2Sign (1 * (z 1 * 0 + 1 * z 2) + 0 + 0) = 1 := by
          simpa [e₀, e₁] using hz2
        have h' : zmod2Sign (z 2) = 1 := by simpa using h
        rcases zmod2_eq_zero_or_one (z 2) with h0 | h1
        · exact h0
        · rw [h1, zmod2Sign_one] at h'; norm_num at h'
      refine ⟨z 0, ?_⟩
      ext i
      fin_cases i
      · simp [e₀]
      · simp [e₀, h10]
      · simp [e₀, h20]
    · rw [Submodule.span_singleton_le_iff_mem, mem_rad_iff]
      exact B_self_flux typeIIICocycle3 e₀
  have he0_ne : e₀ ≠ 0 := by
    intro h
    have h0 := congrFun h 0
    simp [e₀] at h0
  have hdim : Module.finrank (ZMod 2) ↥(rad typeIIICocycle3 e₀) = 1 := by
    rw [hrad]
    exact finrank_span_singleton he0_ne
  have hidx : fluxCompleteIndex typeIIICocycle3 e₀ = 4 := by
    unfold fluxCompleteIndex
    rw [hdim]
    norm_num
  exact ⟨hBe12, hrad, hdim, hidx, trivialCocycle3_fluxCompleteIndex_eq_one 3 e₀⟩

end

end Obelisk.Substrate.OperationalAnomalyDetection
