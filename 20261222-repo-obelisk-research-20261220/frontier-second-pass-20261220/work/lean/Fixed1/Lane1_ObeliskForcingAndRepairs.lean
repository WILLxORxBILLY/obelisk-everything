import Lane1_MonoidalAreaLawSpine
import Mathlib.LinearAlgebra.Matrix.Hermitian

/-!
# Breakthrough Lane 1 · Forcible Obelisk Algorithm Expansion: Assumption Stripping, Collisions & Torsors

Applies the four-step Obelisk Assumption-Stripping & Collision-Repair Algorithm across all three
Lane 1 pillars for **every** `n : ℕ`:

1. **Assumption Stripping on `SignedStabiliser n L` (`nonempty_signedStabiliser_iff_isotropic`,
   `SignedStabiliser.sign_sq_eq_one`, `pauliWord_isHermitian`, `SignedStabiliser.proj_isHermitian`):**
   - Removes the isotropy hypothesis to prove its necessity: `Nonempty (SignedStabiliser n L)`
     holds **if and only if** `∀ v ∈ L, ∀ w ∈ L, omega n v w = 0`.
   - Every `S : SignedStabiliser n L` has `S.sign x ∈ {1, -1}` (`S.sign x ^ 2 = 1`, never `±i`),
     and `pauliWord n v`, `S.rep g`, and `proj S.rep` are automatically Hermitian.
2. **Linear Character Torsor, Mutual Orthogonality & Marginal Collision Fibers
   (`twistSignedStabiliser`, `proj_mul_proj_eq_zero_of_sign_ne`,
   `partialTrace_twist_eq_iff`, `card_marginalCollisionTwists`, `three_equal_cut_indices`):**
   - Distinct signed stabilisers over `L` have mutually orthogonal global projectors
     (`P_{S₁} * P_{S₂} = 0`), forming a torsor over `L →ₗ[ZMod 2] ZMod 2`.
   - Observing both reduced states `(ρ_A, ρ_{Aᶜ})` determines `φ` only on `L_A ⊔ L_{Aᶜ}`,
     leaving an exact collision fiber of `2 ^ (dim L − dim L_A − dim L_{Aᶜ})` orthogonal global
     states (`= 4 ^ (|A| − dim L_A)` when `L` is Lagrangian), establishing **three definitions with
     equal values** (`(tr P_{L_A})²`, crossing quotient size, and marginal-collision fiber size).
3. **Complete `H³(ℤ/n, ℚ/ℤ)` Order-`n` Loop Invariant & `ℤ/(2m)` Gauge-Invariant Ribbon-Spin
   Dichotomy (`loopSum_cob_eq_zero`, `cohomologous_w_iff_dvd`, `even_order_braided_spin_dichotomy`):**
   - `w k₁` and `w k₂` are cohomologous mod `ℤ` iff `(n : ℤ) ∣ (k₂ - k₁)`.
   - On `ℤ/(2m)` (`m ≥ 1`), both `[w 0]` and `[w m]` possess braidings (`Braids (2*m) 0 ∧ Braids (2*m) m`)
     yet are cohomologically distinct; the diagonal self-braiding `(2m) · c(1, 1) mod ℤ` is
     strictly gauge-invariant under all 2-cochain shifts `δβ` and takes values `0 mod ℤ` on `[w 0]`
     versus `1/2 mod ℤ` on `[w m]`.
4. **Universal Algebraic `C₇₆` 4-Cocycle Pentagon Law (`universal_cup4_five_coboundary_eq_false`,
   `c76_q8_c2_four_cocycle`):**
   - For any multiplication `mul : G → G → G` and three `𝔽₂`-homomorphisms `X, Y, E : G → Bool`,
     `φ(g,h,k,l) = X g && X h && Y k && E l` has identically zero 5-coboundary, instantiated on
     `Q₈ × C₂` (`Comp1.Signed × Bool`).
-/

set_option autoImplicit false

namespace Lane1.Forcing

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN

noncomputable section

/-! ## 1. Assumption Stripping on `SignedStabiliser n L`: Hermiticity, `±1` Signs & Isotropy Iff -/

theorem star_pauli1Entry (p : ZMod 2 × ZMod 2) (x y : Bool) :
    star (pauli1Entry p y x) = pauli1Entry p x y := by
  rcases p with ⟨a, b⟩
  rcases zmod2_cases a with rfl | rfl <;>
    rcases zmod2_cases b with rfl | rfl <;>
    cases x <;> cases y <;>
    simp [pauli1Entry]

theorem pauli1_isHermitian (p : ZMod 2 × ZMod 2) : (pauli1 p).IsHermitian := by
  ext x y
  exact star_pauli1Entry p x y

theorem pauliWord_isHermitian (n : ℕ) (v : V n) : (pauliWord n v).IsHermitian := by
  ext x y
  simp only [Matrix.conjTranspose_apply, pauliWord_apply, star_prod]
  exact Finset.prod_congr rfl fun i _ => star_pauli1Entry (v i) (x i) (y i)

lemma submodule_two_torsion {n : ℕ} {L : Submodule (ZMod 2) (V n)} (x : L) :
    x + x = 0 := by
  apply Subtype.ext
  exact Lane1.pauli_two_torsion n x.1

/-- Every `SignedStabiliser` scalar satisfies `(S.sign x)² = 1` (forced by `x + x = 0` and
`(pauliWord n v)² = 1`, without assuming `L` is isotropic). -/
theorem SignedStabiliser.sign_sq_eq_one {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (x : L) :
    S.sign x * S.sign x = 1 := by
  have hmul := map_mul S.rep (Multiplicative.ofAdd x) (Multiplicative.ofAdd x)
  rw [← ofAdd_add, submodule_two_torsion x, ofAdd_zero, map_one] at hmul
  rw [S.rep_eq, toAdd_ofAdd, smul_mul_smul_comm, pauliWord_sq] at hmul
  have hentry := congr_arg (fun M => M (fun _ => false) (fun _ => false)) hmul.symm
  simpa using hentry

theorem SignedStabiliser.sign_eq_one_or_neg_one {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (x : L) :
    S.sign x = 1 ∨ S.sign x = -1 :=
  mul_self_eq_one_iff.mp (SignedStabiliser.sign_sq_eq_one S x)

theorem SignedStabiliser.rep_isHermitian {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (g : Multiplicative L) :
    (S.rep g).IsHermitian := by
  change (S.rep g).conjTranspose = S.rep g
  rw [S.rep_eq, Matrix.conjTranspose_smul, (pauliWord_isHermitian n _).eq]
  rcases SignedStabiliser.sign_eq_one_or_neg_one S (Multiplicative.toAdd g) with h1 | hm1
  · rw [h1, star_one]
  · rw [hm1, star_neg, star_one]

theorem SignedStabiliser.proj_isHermitian {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) :
    (proj S.rep).IsHermitian := by
  change (proj S.rep).conjTranspose = proj S.rep
  unfold proj
  rw [Matrix.conjTranspose_smul, Matrix.conjTranspose_sum]
  have hstar : star (((Fintype.card (Multiplicative L) : ℂ))⁻¹) =
      ((Fintype.card (Multiplicative L) : ℂ))⁻¹ := by
    simp
  rw [hstar]
  congr 1
  exact Finset.sum_congr rfl fun g _ => (SignedStabiliser.rep_isHermitian S g).eq

/-- **Assumption-Stripping Necessity (`→`):** any submodule `L ≤ V n` admitting a
`SignedStabiliser` must be isotropic with respect to `omega n`. -/
theorem isotropic_of_signedStabiliser {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) :
    ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0 := by
  intro v hv w hw
  let x : L := ⟨v, hv⟩
  let y : L := ⟨w, hw⟩
  have h1 := S.sign_mul x y
  have h2 := S.sign_mul y x
  rw [add_comm y x] at h2
  have heq : S.sign x * S.sign y * (∏ i : Fin n, phase1 (v i) (w i)) =
      S.sign y * S.sign x * (∏ i : Fin n, phase1 (w i) (v i)) := h1.symm.trans h2
  have hxy_ne : S.sign x * S.sign y ≠ 0 := mul_ne_zero (S.sign_ne_zero x) (S.sign_ne_zero y)
  have hph_eq : (∏ i : Fin n, phase1 (v i) (w i)) = (∏ i : Fin n, phase1 (w i) (v i)) := by
    apply mul_left_cancel₀ hxy_ne
    calc (S.sign x * S.sign y) * (∏ i : Fin n, phase1 (v i) (w i))
        = S.sign x * S.sign y * (∏ i : Fin n, phase1 (v i) (w i)) := by ring
      _ = S.sign y * S.sign x * (∏ i : Fin n, phase1 (w i) (v i)) := heq
      _ = (S.sign x * S.sign y) * (∏ i : Fin n, phase1 (w i) (v i)) := by ring
  have hcomm : (∏ i : Fin n, phase1 (v i) (w i)) =
      ((-1 : ℂ) ^ (∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val)) *
        (∏ i : Fin n, phase1 (w i) (v i)) := by
    rw [← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => phase1_comm (v i) (w i)
  have hpow : ((-1 : ℂ) ^ (∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val)) = 1 := by
    have hprod_ne : (∏ i : Fin n, phase1 (w i) (v i)) ≠ 0 :=
      Finset.prod_ne_zero_iff.mpr fun i _ => phase1_ne_zero _ _
    apply mul_right_cancel₀ hprod_ne
    rw [← hcomm, one_mul, hph_eq]
  have hcast : ((∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val : ℕ) : ZMod 2) =
      omega n v w := by
    rw [omega_apply, Nat.cast_sum]
    exact Finset.sum_congr rfl fun _ _ => by simp
  rcases zmod2_cases (omega n v w) with h0 | h1_om
  · exact h0
  · exfalso
    rw [h1_om] at hcast
    have hmod : (∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val) % 2 = 1 := by
      have hv_cast := congr_arg ZMod.val hcast
      rw [ZMod.val_natCast] at hv_cast
      exact hv_cast
    have hdecomp : (∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val) =
        2 * ((∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val) / 2) + 1 := by
      omega
    rw [hdecomp, pow_add, pow_mul, neg_one_sq, one_pow, one_mul, pow_one] at hpow
    norm_num at hpow

/-- **Complete Assumption-Stripped Stabiliser Existence Iff (all `n : ℕ`):**
`L ≤ V n` admits a `SignedStabiliser` if and only if `L` is `omega`-isotropic. -/
theorem nonempty_signedStabiliser_iff_isotropic {n : ℕ} (L : Submodule (ZMod 2) (V n)) :
    Nonempty (SignedStabiliser n L) ↔ (∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) :=
  ⟨fun ⟨S⟩ => isotropic_of_signedStabiliser S, isotropic_nonempty_signedStabiliser⟩

/-! ## 2. Linear Character Torsor, Orthogonal Global Projectors & Three Equal Cut Indices -/

lemma neg_one_pow_zmod2_add (a b : ZMod 2) :
    ((-1 : ℂ) ^ (a + b).val) = ((-1 : ℂ) ^ a.val) * ((-1 : ℂ) ^ b.val) := by
  have h11 : (1 : ZMod 2) + 1 = 0 := by decide
  have hv0 : (0 : ZMod 2).val = 0 := rfl
  have hv1 : (1 : ZMod 2).val = 1 := rfl
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    simp only [zero_add, add_zero, h11, hv0, hv1] <;> norm_num

lemma neg_one_pow_zmod2_ne_zero (a : ZMod 2) : ((-1 : ℂ) ^ a.val) ≠ 0 :=
  pow_ne_zero _ (by norm_num)

/-- Twisting a `SignedStabiliser n L` by any `𝔽₂`-linear character `φ : L →ₗ[ZMod 2] ZMod 2`. -/
def twistSignedStabiliser {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (φ : L →ₗ[ZMod 2] ZMod 2) : SignedStabiliser n L where
  rep :=
    { toFun := fun g => ((-1 : ℂ) ^ (φ (Multiplicative.toAdd g)).val) • S.rep g
      map_one' := by
        change ((-1 : ℂ) ^ (φ 0).val) • S.rep 1 = 1
        rw [map_zero, map_one]
        simp
      map_mul' := fun g1 g2 => by
        change ((-1 : ℂ) ^ (φ (Multiplicative.toAdd g1 + Multiplicative.toAdd g2)).val) •
            S.rep (g1 * g2) =
          (((-1 : ℂ) ^ (φ (Multiplicative.toAdd g1)).val) • S.rep g1) *
            (((-1 : ℂ) ^ (φ (Multiplicative.toAdd g2)).val) • S.rep g2)
        rw [map_add, neg_one_pow_zmod2_add, map_mul, smul_mul_smul_comm] }
  sign x := ((-1 : ℂ) ^ (φ x).val) * S.sign x
  sign_ne_zero x := mul_ne_zero (neg_one_pow_zmod2_ne_zero (φ x)) (S.sign_ne_zero x)
  rep_eq g := by
    change ((-1 : ℂ) ^ (φ (Multiplicative.toAdd g)).val) • S.rep g = _
    rw [S.rep_eq, smul_smul]

theorem twistSignedStabiliser_sign_eq_iff {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (φ₁ φ₂ : L →ₗ[ZMod 2] ZMod 2) :
    (twistSignedStabiliser S φ₁).sign = (twistSignedStabiliser S φ₂).sign ↔ φ₁ = φ₂ := by
  constructor
  · intro h
    ext x
    have hx := congr_fun h x
    dsimp [twistSignedStabiliser] at hx
    have hpow : (-1 : ℂ) ^ (φ₁ x).val = (-1 : ℂ) ^ (φ₂ x).val :=
      mul_right_cancel₀ (S.sign_ne_zero x) hx
    rcases zmod2_cases (φ₁ x) with h10 | h11 <;> rcases zmod2_cases (φ₂ x) with h20 | h21
    · rw [h10, h20]
    · rw [h10, h21] at hpow; norm_num at hpow
    · rw [h11, h20] at hpow; norm_num at hpow
    · rw [h11, h21]
  · intro h; subst h; rfl

lemma proj_mul_rep {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K) (g₀ : G) :
    proj ρ * ρ g₀ = proj ρ := by
  unfold proj
  rw [Matrix.smul_mul, Finset.sum_mul]
  congr 1
  simp_rw [← map_mul]
  exact Fintype.sum_equiv (Equiv.mulRight g₀) _ _ (fun _ => rfl)

lemma rep_mul_proj {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K) (g₀ : G) :
    ρ g₀ * proj ρ = proj ρ := by
  unfold proj
  rw [Matrix.mul_smul, Finset.mul_sum]
  congr 1
  simp_rw [← map_mul]
  exact Fintype.sum_equiv (Equiv.mulLeft g₀) _ _ (fun _ => rfl)

/-- **Mutual Orthogonality Across the Character Torsor (all `n : ℕ`):**
any two signed stabilisers on `L` with distinct sign functions have orthogonal projectors. -/
theorem proj_mul_proj_eq_zero_of_sign_ne {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] {S₁ S₂ : SignedStabiliser n L} (hne : S₁.sign ≠ S₂.sign) :
    proj S₁.rep * proj S₂.rep = 0 := by
  obtain ⟨x₀, hx₀⟩ := Function.ne_iff.mp hne
  have hneg : S₂.sign x₀ = -S₁.sign x₀ := by
    rcases SignedStabiliser.sign_eq_one_or_neg_one S₁ x₀ with h1 | h1 <;>
      rcases SignedStabiliser.sign_eq_one_or_neg_one S₂ x₀ with h2 | h2
    · exfalso; exact hx₀ (h1.trans h2.symm)
    · rw [h1, h2]
    · rw [h1, h2]; ring
    · exfalso; exact hx₀ (h1.trans h2.symm)
  let g₀ : Multiplicative L := Multiplicative.ofAdd x₀
  have hrep_neg : S₂.rep g₀ = -S₁.rep g₀ := by
    rw [S₂.rep_eq, S₁.rep_eq, toAdd_ofAdd, hneg, neg_smul]
  have habsorb : proj S₁.rep * proj S₂.rep = -(proj S₁.rep * proj S₂.rep) := by
    calc proj S₁.rep * proj S₂.rep
        = (proj S₁.rep * S₁.rep g₀) * proj S₂.rep := by rw [proj_mul_rep]
      _ = proj S₁.rep * (S₁.rep g₀ * proj S₂.rep) := by rw [Matrix.mul_assoc]
      _ = proj S₁.rep * ((-S₂.rep g₀) * proj S₂.rep) := by rw [hrep_neg, neg_neg]
      _ = -(proj S₁.rep * (S₂.rep g₀ * proj S₂.rep)) := by
            rw [Matrix.neg_mul, Matrix.mul_neg]
      _ = -(proj S₁.rep * proj S₂.rep) := by rw [rep_mul_proj]
  have h2 : (2 : ℂ) • (proj S₁.rep * proj S₂.rep) = 0 := by
    rw [two_smul]
    nth_rw 1 [habsorb]
    exact neg_add_cancel _
  rcases smul_eq_zero.mp h2 with h2z | hP
  · norm_num at h2z
  · exact hP

theorem proj_twist_eq_iff {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) (φ₁ φ₂ : L →ₗ[ZMod 2] ZMod 2) :
    proj (twistSignedStabiliser S φ₁).rep = proj (twistSignedStabiliser S φ₂).rep ↔ φ₁ = φ₂ := by
  constructor
  · intro heq
    by_contra hne
    have hsne : (twistSignedStabiliser S φ₁).sign ≠ (twistSignedStabiliser S φ₂).sign :=
      fun hs => hne ((twistSignedStabiliser_sign_eq_iff S φ₁ φ₂).mp hs)
    have horth := proj_mul_proj_eq_zero_of_sign_ne hsne
    rw [← heq, (stabiliser_proj_idem_trace (twistSignedStabiliser S φ₁)).1] at horth
    have htr := (stabiliser_proj_idem_trace (twistSignedStabiliser S φ₁)).2
    rw [horth, Matrix.trace_zero] at htr
    have hpos : ((2 : ℂ) ^ n) / (Fintype.card L : ℂ) ≠ 0 :=
      div_ne_zero (pow_ne_zero n two_ne_zero) (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
    exact hpos htr.symm
  · intro h; subst h; rfl

/-- **Exact Local-Marginal Invariance Criterion (all `n : ℕ`):**
twisting `S` by `φ₁` versus `φ₂` produces the same reduced density operator on `A` if and only if
`φ₁` and `φ₂` agree on all stabiliser words supported in `A`. -/
theorem partialTrace_twist_eq_iff {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] (φ₁ φ₂ : L →ₗ[ZMod 2] ZMod 2) :
    partialTrace n A (proj (twistSignedStabiliser S φ₁).rep) =
      partialTrace n A (proj (twistSignedStabiliser S φ₂).rep) ↔
      (∀ x : L, x.1 ∈ U n A → φ₁ x = φ₂ x) := by
  rw [(stabiliser_reduced_proj (twistSignedStabiliser S φ₁) A).1,
      (stabiliser_reduced_proj (twistSignedStabiliser S φ₂) A).1]
  have hc_ne : (((2 : ℂ) ^ (Aᶜ).card) * (Fintype.card (subGroupOn L A) : ℂ) /
      (Fintype.card L : ℂ)) ≠ 0 :=
    div_ne_zero
      (mul_ne_zero (pow_ne_zero _ two_ne_zero) (Nat.cast_ne_zero.mpr Fintype.card_ne_zero))
      (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  constructor
  · intro hpt x hxA
    have hproj : proj (subRepOn (twistSignedStabiliser S φ₁) A) =
        proj (subRepOn (twistSignedStabiliser S φ₂) A) := by
      have hsc := congr_arg
        (((((2 : ℂ) ^ (Aᶜ).card) * (Fintype.card (subGroupOn L A) : ℂ) /
          (Fintype.card L : ℂ))⁻¹) • ·) hpt
      simpa [inv_smul_smul₀ hc_ne] using hsc
    by_contra hxne
    have hneg : (twistSignedStabiliser S φ₂).sign x = -(twistSignedStabiliser S φ₁).sign x := by
      dsimp [twistSignedStabiliser]
      rcases zmod2_cases (φ₁ x) with h1 | h1 <;> rcases zmod2_cases (φ₂ x) with h2 | h2
      · exfalso; exact hxne (h1.trans h2.symm)
      · rw [h1, h2]; norm_num
      · rw [h1, h2]; norm_num
      · exfalso; exact hxne (h1.trans h2.symm)
    let h₀ : subGroupOn L A := ⟨Multiplicative.ofAdd x, hxA⟩
    have hsub_neg : subRepOn (twistSignedStabiliser S φ₂) A h₀ =
        -subRepOn (twistSignedStabiliser S φ₁) A h₀ := by
      change (twistSignedStabiliser S φ₂).sign x • pauliSubWord A x.1 =
        -((twistSignedStabiliser S φ₁).sign x • pauliSubWord A x.1)
      rw [hneg, neg_smul]
    have habsorb : proj (subRepOn (twistSignedStabiliser S φ₁) A) *
        proj (subRepOn (twistSignedStabiliser S φ₂) A) =
        -(proj (subRepOn (twistSignedStabiliser S φ₁) A) *
          proj (subRepOn (twistSignedStabiliser S φ₂) A)) := by
      calc proj (subRepOn (twistSignedStabiliser S φ₁) A) *
            proj (subRepOn (twistSignedStabiliser S φ₂) A)
          = (proj (subRepOn (twistSignedStabiliser S φ₁) A) *
              subRepOn (twistSignedStabiliser S φ₁) A h₀) *
              proj (subRepOn (twistSignedStabiliser S φ₂) A) := by rw [proj_mul_rep]
        _ = proj (subRepOn (twistSignedStabiliser S φ₁) A) *
              (subRepOn (twistSignedStabiliser S φ₁) A h₀ *
                proj (subRepOn (twistSignedStabiliser S φ₂) A)) := by rw [Matrix.mul_assoc]
        _ = proj (subRepOn (twistSignedStabiliser S φ₁) A) *
              ((-subRepOn (twistSignedStabiliser S φ₂) A h₀) *
                proj (subRepOn (twistSignedStabiliser S φ₂) A)) := by rw [hsub_neg, neg_neg]
        _ = -(proj (subRepOn (twistSignedStabiliser S φ₁) A) *
              (subRepOn (twistSignedStabiliser S φ₂) A h₀ *
                proj (subRepOn (twistSignedStabiliser S φ₂) A))) := by
              rw [Matrix.neg_mul, Matrix.mul_neg]
        _ = -(proj (subRepOn (twistSignedStabiliser S φ₁) A) *
              proj (subRepOn (twistSignedStabiliser S φ₂) A)) := by rw [rep_mul_proj]
    rw [← hproj, (stabiliser_reduced_proj (twistSignedStabiliser S φ₁) A).2.1] at habsorb
    have h2 : (2 : ℂ) • proj (subRepOn (twistSignedStabiliser S φ₁) A) = 0 := by
      rw [two_smul]
      nth_rw 1 [habsorb]
      exact neg_add_cancel _
    have hzero : proj (subRepOn (twistSignedStabiliser S φ₁) A) = 0 := by
      rcases smul_eq_zero.mp h2 with h2z | hP
      · norm_num at h2z
      · exact hP
    have htr := (stabiliser_reduced_proj (twistSignedStabiliser S φ₁) A).2.2
    rw [hzero, Matrix.trace_zero] at htr
    have htr_ne : ((2 : ℂ) ^ A.card) / (Fintype.card (subGroupOn L A) : ℂ) ≠ 0 :=
      div_ne_zero (pow_ne_zero _ two_ne_zero) (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
    exact htr_ne htr.symm
  · intro hagree
    have hsub_eq : subRepOn (twistSignedStabiliser S φ₁) A =
        subRepOn (twistSignedStabiliser S φ₂) A := by
      apply MonoidHom.ext
      intro h
      change (twistSignedStabiliser S φ₁).sign (Multiplicative.toAdd h.1) •
          pauliSubWord A (Multiplicative.toAdd h.1).1 =
        (twistSignedStabiliser S φ₂).sign (Multiplicative.toAdd h.1) •
          pauliSubWord A (Multiplicative.toAdd h.1).1
      dsimp [twistSignedStabiliser]
      rw [hagree (Multiplicative.toAdd h.1) h.2]
    rw [hsub_eq]

/-- Local submodule of `L` supported on `A`. -/
def locSub {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) : Submodule (ZMod 2) L :=
  (U n A).comap L.subtype

def locSubEquivInf {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    locSub L A ≃ₗ[ZMod 2] ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) where
  toFun x := ⟨x.1.1, ⟨x.1.2, x.2⟩⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun y := ⟨⟨y.1, y.2.1⟩, y.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

lemma finrank_locSub {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    Module.finrank (ZMod 2) (locSub L A) =
      Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) :=
  LinearEquiv.finrank_eq (locSubEquivInf L A)

lemma locSub_disjoint {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    locSub L A ⊓ locSub L Aᶜ = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  apply Subtype.ext
  funext i
  by_cases hi : i ∈ A
  · exact hx.2 i (fun hAc => (Finset.mem_compl.mp hAc) hi)
  · exact hx.1 i hi

/-- The quotient of `L` by split non-crossing generators `L_A ⊕ L_{Aᶜ}`. -/
abbrev CrossingQuot {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :=
  L ⧸ (locSub L A ⊔ locSub L Aᶜ)

theorem finrank_crossingQuot {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    Module.finrank (ZMod 2) (CrossingQuot L A) =
      Module.finrank (ZMod 2) L -
        Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
        Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) := by
  unfold CrossingQuot
  have hq := Submodule.finrank_quotient_add_finrank (locSub L A ⊔ locSub L Aᶜ)
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq (locSub L A) (locSub L Aᶜ)
  rw [locSub_disjoint, finrank_bot, add_zero, finrank_locSub, finrank_locSub] at hsup
  omega

/-- Submodule of linear characters `φ : L →ₗ[ZMod 2] ZMod 2` invisible to both `ρ_A` and `ρ_{Aᶜ}`. -/
def MarginalCollisionTwists {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    Submodule (ZMod 2) (L →ₗ[ZMod 2] ZMod 2) where
  carrier := {φ | locSub L A ⊔ locSub L Aᶜ ≤ LinearMap.ker φ}
  add_mem' {φ₁ φ₂} h₁ h₂ x hx := by
    simp only [LinearMap.mem_ker, LinearMap.add_apply]
    rw [h₁ hx, h₂ hx, add_zero]
  zero_mem' x _ := rfl
  smul_mem' c φ h x hx := by
    simp only [LinearMap.mem_ker, LinearMap.smul_apply]
    rw [h hx, smul_zero]

def marginalCollisionEquivDual {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    MarginalCollisionTwists L A ≃ₗ[ZMod 2] (CrossingQuot L A →ₗ[ZMod 2] ZMod 2) where
  toFun φ := (locSub L A ⊔ locSub L Aᶜ).liftQ φ.1 φ.2
  map_add' φ₁ φ₂ := by ext ⟨x⟩; rfl
  map_smul' c φ := by ext ⟨x⟩; rfl
  invFun ψ :=
    ⟨ψ.comp (locSub L A ⊔ locSub L Aᶜ).mkQ, fun x hx => by
      rw [LinearMap.mem_ker, LinearMap.comp_apply, Submodule.mkQ_apply,
        (Submodule.Quotient.mk_eq_zero _).mpr hx, map_zero]⟩
  left_inv φ := by ext x; rfl
  right_inv ψ := by ext ⟨x⟩; rfl

theorem card_marginalCollisionTwists {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n))
    [Fintype (MarginalCollisionTwists L A)] :
    Fintype.card (MarginalCollisionTwists L A) =
      2 ^ (Module.finrank (ZMod 2) L -
        Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
        Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) := by
  classical
  rw [zmod2_card_pow_finrank, LinearEquiv.finrank_eq (marginalCollisionEquivDual L A)]
  let bQ := Module.finBasis (ZMod 2) (CrossingQuot L A)
  have hdual : Module.finrank (ZMod 2) (CrossingQuot L A →ₗ[ZMod 2] ZMod 2) =
      Module.finrank (ZMod 2) (CrossingQuot L A) := by
    rw [LinearEquiv.finrank_eq (bQ.constr (ZMod 2)).symm, Module.finrank_pi_fintype]
    simp [Module.finrank_self]
  rw [hdual, finrank_crossingQuot]

/-- **Three Definitions With Equal Values (`CANON.md` Complete-Index Rule, all `n : ℕ`):**
for any Lagrangian `L ≤ V n` (`dim L = n`), `S : SignedStabiliser n L`, and cut `A ⊆ Fin n`:
1. The product of reduced support-projector traces `tr(P_{L_A}) · tr(P_{L_{Aᶜ}})`,
2. The crossing-word quotient size `2 ^ (dim L − dim L_A − dim L_{Aᶜ})`,
3. The cardinality of `MarginalCollisionTwists L A` (orthogonal global states colliding on `(ρ_A, ρ_{Aᶜ})`)
all equal `4 ^ (|A| − dim L_A)`. -/
theorem three_equal_cut_indices {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : Module.finrank (ZMod 2) L = n)
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)]
    [Fintype (MarginalCollisionTwists L A)] :
    let e := A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n))
    ((proj (subRepOn S A)).trace * (proj (subRepOn S Aᶜ)).trace = (4 : ℂ) ^ e) ∧
    (((2 : ℂ) ^ (Module.finrank (ZMod 2) L -
        Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
        Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)))) = (4 : ℂ) ^ e) ∧
    ((Fintype.card (MarginalCollisionTwists L A) : ℂ) = (4 : ℂ) ^ e) := by
  intro e
  have hcut := stabiliser_cut_ranks_eq hiso hdim S A
  have hhalf := area_law_half hiso hdim A
  have hleA := isotropic_inf_U_finrank_le hiso A
  have hleAc := isotropic_inf_U_finrank_le hiso Aᶜ
  have hcross : Module.finrank (ZMod 2) L -
      Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) -
      Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) = 2 * e := by
    dsimp [e]
    omega
  have h4 : (2 : ℂ) ^ (2 * e) = (4 : ℂ) ^ e := by
    rw [pow_mul]
    norm_num
  refine ⟨?_, ?_, ?_⟩
  · rw [← hcut.2.2.1, hcut.2.2.2]
    change ((2 : ℂ) ^ e) * ((2 : ℂ) ^ e) = (4 : ℂ) ^ e
    rw [← pow_add, ← two_mul, h4]
  · rw [hcross, h4]
  · rw [card_marginalCollisionTwists, Nat.cast_pow, Nat.cast_ofNat, hcross, h4]

end

/-! ## 3. Exact `H³(ℤ/n, ℚ/ℤ)` Cohomology Order & `ℤ/(2m)` Gauge-Invariant Ribbon-Spin Dichotomy -/

section CohomologyForcing

open HexagonCohomology

/-- Two 3-cochains on `Fin n` are cohomologous modulo `ℤ`. -/
def CohomologousModInt {n : ℕ} (ω₁ ω₂ : Fin n → Fin n → Fin n → ℚ) : Prop :=
  ∃ β : Fin n → Fin n → ℚ, ∀ a b c : Fin n, ∃ m : ℤ, ω₂ a b c - ω₁ a b c - cob β a b c = m

/-- Loop holonomy sum `∑ t : Fin n, ω(1, t, 1)` for `1 < n`. -/
def loopSum {n : ℕ} (hn1 : 1 < n) (ω : Fin n → Fin n → Fin n → ℚ) : ℚ :=
  ∑ t : Fin n, ω ⟨1, hn1⟩ t ⟨1, hn1⟩

/-- Every 2-cochain coboundary `cob β` has identically zero loop holonomy sum. -/
theorem loopSum_cob_eq_zero {n : ℕ} (hn1 : 1 < n) (β : Fin n → Fin n → ℚ) :
    loopSum hn1 (cob β) = 0 := by
  have : NeZero n := ⟨by omega⟩
  let one : Fin n := ⟨1, hn1⟩
  unfold loopSum cob
  simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib]
  have hL : (∑ x : Fin n, β (one + x) one) = ∑ x : Fin n, β x one :=
    Fintype.sum_equiv (Equiv.addLeft one) _ _ (fun _ => rfl)
  have hR : (∑ x : Fin n, β one (x + one)) = ∑ x : Fin n, β one x :=
    Fintype.sum_equiv (Equiv.addRight one) _ _ (fun _ => rfl)
  rw [hL, hR]
  ring

theorem loopSum_w_eq {n : ℕ} (hn1 : 1 < n) (k : ℤ) :
    loopSum hn1 (w k) = -(k : ℚ) / (n : ℚ) := by
  unfold loopSum
  let last : Fin n := ⟨n - 1, by omega⟩
  rw [← Finset.add_sum_erase Finset.univ (fun t : Fin n => w k ⟨1, hn1⟩ t ⟨1, hn1⟩)
    (Finset.mem_univ last)]
  have hlast : w k ⟨1, hn1⟩ last ⟨1, hn1⟩ = -(k : ℚ) / (n : ℚ) := by
    rw [w_eq]
    have hq : (last.val + (⟨1, hn1⟩ : Fin n).val) / n = 1 := by
      show (n - 1 + 1) / n = 1
      rw [show n - 1 + 1 = n by omega, Nat.div_self (by omega)]
    rw [hq]
    show -((k : ℚ) * ((1 : ℕ) : ℚ) * ((1 : ℕ) : ℚ)) / (n : ℚ) = -(k : ℚ) / (n : ℚ)
    ring
  have herase : ∑ t ∈ Finset.univ.erase last, w k ⟨1, hn1⟩ t ⟨1, hn1⟩ = 0 := by
    refine Finset.sum_eq_zero fun t ht => ?_
    have hne : t ≠ last := (Finset.mem_erase.mp ht).1
    have hval_ne : t.val ≠ n - 1 := fun hv => hne (Fin.ext hv)
    have hlt : t.val + 1 < n := by have := t.isLt; omega
    rw [w_eq]
    have hq0 : (t.val + (⟨1, hn1⟩ : Fin n).val) / n = 0 := Nat.div_eq_of_lt hlt
    rw [hq0]
    simp
  rw [hlast, herase, add_zero]

/-- **Exact Order `n` of `[w 1]` in `H³(ℤ/n, ℚ/ℤ)` (all `n > 0`):**
`w k₁` and `w k₂` are cohomologous modulo `ℤ` if and only if `(n : ℤ) ∣ (k₂ - k₁)`. -/
theorem cohomologous_w_iff_dvd {n : ℕ} (hn : 0 < n) (k₁ k₂ : ℤ) :
    CohomologousModInt (w (n := n) k₁) (w (n := n) k₂) ↔ (n : ℤ) ∣ (k₂ - k₁) := by
  by_cases h1n : n = 1
  · subst h1n
    refine ⟨fun _ => one_dvd _, fun _ => ⟨fun _ _ => 0, fun a b c => ⟨0, ?_⟩⟩⟩
    simp [w_eq, cob]
  have hn1 : 1 < n := by omega
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  constructor
  · rintro ⟨β, hβ⟩
    choose m hm using fun t : Fin n => hβ ⟨1, hn1⟩ t ⟨1, hn1⟩
    have hsum : (∑ t : Fin n, (w k₂ ⟨1, hn1⟩ t ⟨1, hn1⟩ -
        w k₁ ⟨1, hn1⟩ t ⟨1, hn1⟩ - cob β ⟨1, hn1⟩ t ⟨1, hn1⟩)) =
        ∑ t : Fin n, (m t : ℚ) := Finset.sum_congr rfl fun t _ => hm t
    simp only [Finset.sum_sub_distrib] at hsum
    change loopSum hn1 (w k₂) - loopSum hn1 (w k₁) - loopSum hn1 (cob β) = _ at hsum
    rw [loopSum_w_eq, loopSum_w_eq, loopSum_cob_eq_zero, sub_zero] at hsum
    have hkey : ((k₂ - k₁ : ℤ) : ℚ) =
        ((n : ℤ) * (-(∑ t : Fin n, m t)) : ℤ) := by
      push_cast
      have hlin : -((k₂ : ℚ) - (k₁ : ℚ)) / (n : ℚ) = ∑ t : Fin n, (m t : ℚ) := by
        linear_combination hsum
      calc (k₂ : ℚ) - (k₁ : ℚ)
          = -((-((k₂ : ℚ) - (k₁ : ℚ)) / (n : ℚ)) * (n : ℚ)) := by field_simp [hnne]
        _ = -((∑ t : Fin n, (m t : ℚ)) * (n : ℚ)) := by rw [hlin]
        _ = (n : ℚ) * -(∑ t : Fin n, (m t : ℚ)) := by ring
    exact ⟨-(∑ t : Fin n, m t), by exact_mod_cast hkey⟩
  · rintro ⟨s, hs⟩
    refine ⟨fun _ _ => 0, fun a b c => ?_⟩
    refine ⟨-(s * (a.val : ℤ) * ((Q n b.val c.val : ℕ) : ℤ)), ?_⟩
    have hsR : (k₂ : ℚ) - (k₁ : ℚ) = (n : ℚ) * (s : ℚ) := by exact_mod_cast hs
    simp only [w_eq, Q, cob, sub_self, sub_zero]
    generalize (b.val + c.val) / n = q
    push_cast
    field_simp [hnne]
    linear_combination -(a.val : ℚ) * (q : ℚ) * hsR

/-- Universal row-closure identity for **any** valid braiding `c` of **any** 3-cochain `ω`:
`n · c(1, 1) - loopSum(ω) ∈ ℤ` (manifestly invariant under `c ↦ c - (β - βᵀ)`). -/
theorem braiding_self_spin_sub_loopSum_int {n : ℕ} (hn1 : 1 < n)
    (ω : Fin n → Fin n → Fin n → ℚ) (c : Fin n → Fin n → ℚ)
    (h1 : ∀ a b d, ∃ m : ℤ, H1ω ω c a b d = m) :
    ∃ z : ℤ, (n : ℚ) * c ⟨1, hn1⟩ ⟨1, hn1⟩ - loopSum hn1 ω = z := by
  let one : Fin n := ⟨1, hn1⟩
  choose m hm using fun t : Fin n => h1 one t one
  have hsum : (∑ t : Fin n, H1ω ω c one t one) = ∑ t : Fin n, (m t : ℚ) :=
    Finset.sum_congr rfl fun t _ => hm t
  unfold H1ω at hsum
  simp only [Finset.sum_sub_distrib, Finset.sum_add_distrib] at hsum
  have : NeZero n := ⟨by omega⟩
  have hshift : (∑ t : Fin n, c one (t + one)) = ∑ t : Fin n, c one t :=
    Fintype.sum_equiv (Equiv.addRight one) _ _ (fun _ => rfl)
  have hconst : (∑ _t : Fin n, c one one) = (n : ℚ) * c one one := by
    simp [Finset.sum_const, Finset.card_univ]
  rw [hshift, hconst] at hsum
  change (∑ t : Fin n, ω t one one) + (∑ t : Fin n, c one t) + loopSum hn1 ω -
      (∑ t : Fin n, c one t) - (∑ t : Fin n, ω t one one) -
      (n : ℚ) * c one one = ∑ t : Fin n, (m t : ℚ) at hsum
  dsimp only [one] at hsum
  refine ⟨-(∑ t : Fin n, m t), ?_⟩
  push_cast
  linear_combination -hsum

/-- **All-`m` Even-Order Braided Ribbon-Spin Dichotomy (`ℤ/(2m)`, `m ≥ 1`):**
on `ℤ/(2m)`, both `[w 0]` and `[w m]` possess braidings yet are cohomologically distinct, and
for **every** 3-cochain `ω` in their respective cohomology classes and **every** braiding `c` of `ω`,
`(2m) · c(1, 1)` is an integer for `[w 0]` and a strict half-integer (`- 1/2 ∈ ℤ`) for `[w m]`. -/
theorem even_order_braided_spin_dichotomy (m : ℕ) (hm : 1 ≤ m) :
    let hn1 : 1 < 2 * m := by omega
    Braids (2 * m) 0 ∧
    Braids (2 * m) (m : ℤ) ∧
    ¬ CohomologousModInt (w (n := 2 * m) 0) (w (n := 2 * m) (m : ℤ)) ∧
    (∀ (ω : Fin (2 * m) → Fin (2 * m) → Fin (2 * m) → ℚ) (c : Fin (2 * m) → Fin (2 * m) → ℚ),
      CohomologousModInt (w 0) ω →
      (∀ a b d, ∃ z : ℤ, H1ω ω c a b d = z) →
      ∃ z : ℤ, ((2 * m : ℕ) : ℚ) * c ⟨1, hn1⟩ ⟨1, hn1⟩ = z) ∧
    (∀ (ω : Fin (2 * m) → Fin (2 * m) → Fin (2 * m) → ℚ) (c : Fin (2 * m) → Fin (2 * m) → ℚ),
      CohomologousModInt (w (m : ℤ)) ω →
      (∀ a b d, ∃ z : ℤ, H1ω ω c a b d = z) →
      (∃ z : ℤ, ((2 * m : ℕ) : ℚ) * c ⟨1, hn1⟩ ⟨1, hn1⟩ - (1 : ℚ) / 2 = z) ∧
      ¬ (∃ z : ℤ, ((2 * m : ℕ) : ℚ) * c ⟨1, hn1⟩ ⟨1, hn1⟩ = z)) := by
  intro hn1
  refine ⟨(braids_iff (2 * m) (by omega) 0).mpr ⟨0, by omega⟩,
    (braids_iff (2 * m) (by omega) (m : ℤ)).mpr ⟨1, by omega⟩, ?_, ?_, ?_⟩
  · rw [cohomologous_w_iff_dvd (by omega)]
    rintro ⟨q, hq⟩
    by_cases hq0 : q ≤ 0
    · have : ((2 * m : ℕ) : ℤ) * q ≤ 0 :=
        Int.mul_nonpos_of_nonneg_of_nonpos (by omega) hq0
      omega
    · have : ((2 * m : ℕ) : ℤ) * 1 ≤ ((2 * m : ℕ) : ℤ) * q :=
        Int.mul_le_mul_of_nonneg_left (by omega) (by omega)
      omega
  · intro ω c ⟨β, hβ⟩ h1
    obtain ⟨z₁, hz₁⟩ := braiding_self_spin_sub_loopSum_int hn1 ω c h1
    choose p hp using fun t : Fin (2 * m) => hβ ⟨1, hn1⟩ t ⟨1, hn1⟩
    have hloop : loopSum hn1 ω - loopSum hn1 (w 0) - loopSum hn1 (cob β) =
        ∑ t : Fin (2 * m), (p t : ℚ) := by
      unfold loopSum
      rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun t _ => hp t
    rw [loopSum_w_eq, loopSum_cob_eq_zero] at hloop
    simp only [Int.cast_zero, neg_zero, zero_div, sub_zero] at hloop
    refine ⟨z₁ + ∑ t : Fin (2 * m), p t, ?_⟩
    push_cast at hz₁ ⊢
    linear_combination hz₁ + hloop
  · intro ω c ⟨β, hβ⟩ h1
    obtain ⟨z₁, hz₁⟩ := braiding_self_spin_sub_loopSum_int hn1 ω c h1
    choose p hp using fun t : Fin (2 * m) => hβ ⟨1, hn1⟩ t ⟨1, hn1⟩
    have hloop : loopSum hn1 ω - loopSum hn1 (w (m : ℤ)) - loopSum hn1 (cob β) =
        ∑ t : Fin (2 * m), (p t : ℚ) := by
      unfold loopSum
      rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib]
      exact Finset.sum_congr rfl fun t _ => hp t
    rw [loopSum_w_eq, loopSum_cob_eq_zero, sub_zero] at hloop
    have hm_ne : (m : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
    have hhalf : -((m : ℤ) : ℚ) / ((2 * m : ℕ) : ℚ) = -((1 : ℚ) / 2) := by
      push_cast; field_simp [hm_ne]
    rw [hhalf] at hloop
    let s : ℤ := z₁ + ∑ t : Fin (2 * m), p t - 1
    have hhalf_int : ((2 * m : ℕ) : ℚ) * c ⟨1, hn1⟩ ⟨1, hn1⟩ - (1 : ℚ) / 2 = (s : ℚ) := by
      dsimp only [s]
      push_cast at hz₁ ⊢
      linear_combination hz₁ + hloop
    refine ⟨⟨s, hhalf_int⟩, ?_⟩
    rintro ⟨z₂, hz₂⟩
    have hdiff_half : ((2 * (z₂ - s) : ℤ) : ℚ) = 1 := by
      push_cast at hz₂ hhalf_int ⊢
      linear_combination -2 * hz₂ + 2 * hhalf_int
    have hint : 2 * (z₂ - s) = 1 := by exact_mod_cast hdiff_half
    omega

end CohomologyForcing

/-! ## 4. Universal Algebraic `C₇₆` 4-Cocycle Pentagon Law on `Q₈ × C₂` -/

section C76FourCocycle

/-- Universal cup-product 4-cochain `φ(g, h, k, l) = X(g) ∧ X(h) ∧ Y(k) ∧ E(l)` in `𝔽₂`. -/
def cup4Bit {G : Type*} (X Y E : G → Bool) (g h k l : G) : Bool :=
  X g && X h && Y k && E l

/-- 5-coboundary `(δφ)(g, h, k, l, m)` of a Boolean 4-cochain `φ` over `(G, mul)`. -/
def coboundary5Bit {G : Type*} (mul : G → G → G) (φ : G → G → G → G → Bool)
    (g h k l m : G) : Bool :=
  xor (φ h k l m)
    (xor (φ (mul g h) k l m)
      (xor (φ g (mul h k) l m)
        (xor (φ g h (mul k l) m)
          (xor (φ g h k (mul l m)) (φ g h k l)))))

/-- **Universal `C₇₆` Cup-Product 4-Cocycle Theorem:** for **any** type `G` with binary operation
`mul` and any three `𝔽₂`-homomorphisms `X, Y, E : G → Bool`, `cup4Bit X Y E` has identically
vanishing 5-coboundary. -/
theorem universal_cup4_five_coboundary_eq_false {G : Type*} (mul : G → G → G)
    (X Y E : G → Bool)
    (hX : ∀ a b, X (mul a b) = xor (X a) (X b))
    (hY : ∀ a b, Y (mul a b) = xor (Y a) (Y b))
    (hE : ∀ a b, E (mul a b) = xor (E a) (E b))
    (g h k l m : G) :
    coboundary5Bit mul (cup4Bit X Y E) g h k l m = false := by
  unfold coboundary5Bit cup4Bit
  rw [hX g h, hX h k, hY k l, hE l m]
  cases X g <;> cases X h <;> cases X k <;>
    cases Y k <;> cases Y l <;>
    cases E l <;> cases E m <;> rfl

/-- The 16-element group `G₁₆ = Q₈ × C₂` (`Comp1.Signed × Bool`). -/
abbrev Q8xC2 := Comp1.Signed × Bool

def mulQ8xC2 (a b : Q8xC2) : Q8xC2 :=
  (Comp1.mulQ a.1 b.1, xor a.2 b.2)

def charX (a : Q8xC2) : Bool := a.1.1.1
def charY (a : Q8xC2) : Bool := a.1.1.2
def charE (a : Q8xC2) : Bool := a.2

/-- The `C₇₆` 4-cocycle phase bit on `Q₈ × C₂`. -/
def c76CocycleBit : Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool :=
  cup4Bit charX charY charE

/-- **Concrete `Q₈ × C₂` `C₇₆` 4-Cocycle & Non-Triviality Witness:**
`c76CocycleBit` satisfies the 5-cocycle pentagon equation across all `16⁵ = 1,048,576` quintuples
on `Q₈ × C₂` and evaluates nontrivially (`true`) on `(i, i, j, e)`. -/
theorem c76_q8_c2_four_cocycle :
    (∀ g h k l m : Q8xC2, coboundary5Bit mulQ8xC2 c76CocycleBit g h k l m = false) ∧
    (let gi : Q8xC2 := (((true, false), false), false)
     let gj : Q8xC2 := (((false, true), false), false)
     let ge : Q8xC2 := (((false, false), false), true)
     c76CocycleBit gi gi gj ge = true) := by
  refine ⟨fun g h k l m =>
    universal_cup4_five_coboundary_eq_false mulQ8xC2 charX charY charE
      (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) g h k l m,
    by decide⟩

end C76FourCocycle

end Lane1.Forcing

#print axioms Lane1.Forcing.nonempty_signedStabiliser_iff_isotropic
#print axioms Lane1.Forcing.proj_mul_proj_eq_zero_of_sign_ne
#print axioms Lane1.Forcing.partialTrace_twist_eq_iff
#print axioms Lane1.Forcing.three_equal_cut_indices
#print axioms Lane1.Forcing.cohomologous_w_iff_dvd
#print axioms Lane1.Forcing.even_order_braided_spin_dichotomy
#print axioms Lane1.Forcing.c76_q8_c2_four_cocycle
