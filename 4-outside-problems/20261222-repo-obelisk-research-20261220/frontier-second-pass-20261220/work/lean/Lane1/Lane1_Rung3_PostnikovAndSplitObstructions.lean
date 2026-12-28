import Lane1_Rung2_HigherObstructions

/-!
# Breakthrough Lane 1 · Rung-3 Obelisk Push: All-`N` Non-Clifford Scaling, Split-Bulk Impossibility & Postnikov 5-Cocycles

Executes a third full pass (**Rung 3**) of the four-question Obelisk Assumption-Stripping &
Collision-Repair Algorithm across every surviving Rung-2 `Q4` frontier:

1. **All-`N` Degree-`N` Chiral Hypergraph Exponential Law & Bipodal Single-Site Tomographic Blindness
   (`chiralProjN_y0_trace_and_not_stabiliser`, `bipodalProjN_single_cell_and_evenY_collision`,
   `bipodalProjN_yz_trace_and_not_stabiliser`):**
   - Strips `n = 3` to **every `n ≥ 2`**: the `n`-cell chiral hypergraph states `chiralProjN n s`
     (`(±i)^(x₀ ∧ ⋯ ∧ x_{n-1})`) are pure Hermitian rank-1 projectors colliding across all
     `(4^n + 2^n)/2` even-`Y` Pauli words, with exact single-cell expectation
     `tr(ρ_s * (Y₀ ⊗ I^{⊗(n-1)})) = ± (1 / 2^(n-1)) ∉ {0, 1, -1}`, escaping **every**
     `SignedStabiliser n L` on **every** `L ≤ V n`.
   - For **every `n ≥ 3`**, the bipodal chiral states `bipodalProjN n s` (`±i` on both `0^n` and
     `1^n`) have **identical single-cell reduced density matrices `Tr_{{j}ᶜ}(σ_s)` on every site
     `j ∈ Fin n` simultaneously** (defeating all `n` local full quantum tomographies AND all even-`Y`
     global Pauli measurements), while `tr(σ_s * (Y₀ ⊗ Z₁ ⊗ I^{⊗(n-2)})) = ∓ (1 / 2^(n-2))` proves
     non-stabiliserness for all `n ≥ 3` and provides an exact 1-bit 2-body chiral repair.
2. **Universal Split-Bulk Impossibility Theorem (`split_bulk_braids_iff`, `split_bulk_trivial_iff`,
   `nonsplit_carry_probe_invariant`):**
   - Strips the non-split cyclic bulk `ℤ/(m·n)` to **arbitrary split direct products `ℤ/n × M`**
     (for **any** `AddCommMonoid M`, finite or infinite!): pulling back `w_k` along
     `π₁ : ℤ/n × M ↠ ℤ/n` braids iff `Braids n k` (`n ∣ 2k`) and trivializes iff `n ∣ k`.
   - Thus for `n ≥ 3, k = 1`, **no split bulk `ℤ/n × M` ever cures the braiding or cohomology
     obstruction** (e.g. `ℤ/3 × ℤ/3` fails while `ℤ/9` succeeds), forcing a non-split `H²` extension
     carry separated by the section-gauge-invariant 1-bit probe `decide (n • g_lift ≠ 0)`.
3. **Universal 5-Cocycle & Künneth Slant-Shuffle Postnikov Lift (`universal_cup5_six_coboundary_eq_false`,
   `slant_five_cocycle_not_coboundary`, `q8xC2xC2_five_cocycle_not_coboundary`):**
   - Any four `𝔽₂`-homomorphisms `X, Y, E₁, E₂ : G → Bool` define a 5-cocycle
     `Φ₅ = X ⌣ X ⌣ Y ⌣ E₁ ⌣ E₂` with identically vanishing 6-coboundary (**zero Lean axioms**).
   - Symbolic 30-term telescoping slant cancellation proves that for **any** group `(G, ·, 1)` and
     **any** non-coboundary 4-cocycle `φ` on `G`, `φ ⌣ E₂` on `G × Bool` is **never** a 4-cochain
     coboundary (`2^1048576` 4-cochains ruled out on `Q₈ × C₂ × C₂` without tables), paired with a
     240-simplex (`48 × 5`) gauge-invariant 5-cycle holonomy sensor.
-/

set_option autoImplicit false

namespace Lane1.Rung3

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open Lane1.Forcing
open Lane1.Rung2

noncomputable section

/-! ## 1. All-`N` Degree-`N` Chiral Hypergraph Law & Bipodal Single-Site Tomographic Blindness -/

def allTrueVec (n : ℕ) : Fin n → Bool := fun _ => true
def allFalseVec (n : ℕ) : Fin n → Bool := fun _ => false

def flipAt {n : ℕ} (j : Fin n) (x : Fin n → Bool) : Fin n → Bool :=
  fun i => if i = j then !(x j) else x i

lemma flipAt_invol {n : ℕ} (j : Fin n) (x : Fin n → Bool) :
    flipAt j (flipAt j x) = x := by
  funext i
  unfold flipAt
  by_cases hij : i = j
  · subst hij; simp
  · simp [hij]

lemma flipAt_self {n : ℕ} (j : Fin n) (x : Fin n → Bool) :
    flipAt j x j = !(x j) := by
  simp [flipAt]

lemma flipAt_of_ne {n : ℕ} (j i : Fin n) (hi : i ≠ j) (x : Fin n → Bool) :
    flipAt j x i = x i := by
  simp [flipAt, hi]

lemma flipAt_ne_self {n : ℕ} (j : Fin n) (x : Fin n → Bool) :
    flipAt j x ≠ x := by
  intro h
  have hj := congrFun h j
  rw [flipAt_self] at hj
  cases x j <;> simp at hj

/-- Characteristic-0 Finset involution cancellation: if `τ` preserves `T` and `f x + f (τ x) = 0`
on `T`, then `∑ x ∈ T, f x = 0`. -/
lemma complex_sum_eq_zero_of_involution {α : Type*} [DecidableEq α]
    (T : Finset α) (τ : α → α)
    (hmem : ∀ x ∈ T, τ x ∈ T) (hinv : ∀ x ∈ T, τ (τ x) = x)
    (f : α → ℂ) (hcancel : ∀ x ∈ T, f x + f (τ x) = 0) :
    (∑ x ∈ T, f x) = 0 := by
  have hbij : (∑ x ∈ T, f x) = ∑ x ∈ T, f (τ x) := by
    refine Finset.sum_bij (fun x _ => τ x) hmem ?_ ?_ (fun x hx => by rw [hinv x hx])
    · intro x₁ hx₁ x₂ hx₂ heq
      have := congrArg τ heq
      rwa [hinv x₁ hx₁, hinv x₂ hx₂] at this
    · intro y hy
      exact ⟨τ y, hmem y hy, hinv y hy⟩
  have h2 : (2 : ℂ) * (∑ x ∈ T, f x) = 0 := by
    rw [two_mul]
    nth_rw 2 [hbij]
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_eq_zero hcancel
  rcases mul_eq_zero.mp h2 with h2z | hs
  · norm_num at h2z
  · exact hs

/-- All-`n` degree-`n` chiral amplitude `(±i)` on `1^n` and `1` elsewhere. -/
def chiralVecN (n : ℕ) (s : Bool) (x : Fin n → Bool) : ℂ :=
  if x = allTrueVec n then (if s then Complex.I else -Complex.I) else 1

lemma star_mul_chiralVecN (n : ℕ) (s : Bool) (x : Fin n → Bool) :
    star (chiralVecN n s x) * chiralVecN n s x = 1 := by
  unfold chiralVecN
  by_cases hx : x = allTrueVec n <;> cases s <;> simp [hx]

lemma chiralVecN_false_eq_star_true (n : ℕ) (x : Fin n → Bool) :
    chiralVecN n false x = star (chiralVecN n true x) := by
  unfold chiralVecN
  by_cases hx : x = allTrueVec n <;> simp [hx]

/-- Rank-1 pure density matrix of the `n`-cell degree-`n` chiral hypergraph states. -/
def chiralProjN (n : ℕ) (s : Bool) : Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun x y => ((2 : ℂ) ^ n)⁻¹ * (chiralVecN n s x * star (chiralVecN n s y))

theorem chiralProjN_pure (n : ℕ) (s : Bool) :
    (chiralProjN n s).IsHermitian ∧
    chiralProjN n s * chiralProjN n s = chiralProjN n s ∧
    (chiralProjN n s).trace = 1 := by
  have hcard : (Fintype.card (Fin n → Bool) : ℂ) = (2 : ℂ) ^ n := by
    simp [Fintype.card_pi]
  have h2n : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
  refine ⟨?_, ?_, ?_⟩
  · ext x y
    simp only [conjTranspose_apply, chiralProjN, of_apply, star_mul', star_inv₀, star_pow,
      star_ofNat, star_star]
    ring
  · ext x y
    simp only [Matrix.mul_apply, chiralProjN, of_apply]
    calc ∑ z : Fin n → Bool,
          (((2 : ℂ) ^ n)⁻¹ * (chiralVecN n s x * star (chiralVecN n s z))) *
            (((2 : ℂ) ^ n)⁻¹ * (chiralVecN n s z * star (chiralVecN n s y)))
        = ∑ z : Fin n → Bool,
            ((((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
              (chiralVecN n s x * star (chiralVecN n s y))) *
              (star (chiralVecN n s z) * chiralVecN n s z) := by
            refine Finset.sum_congr rfl fun z _ => by ring
      _ = ∑ _z : Fin n → Bool,
            ((((2 : ℂ) ^ n)⁻¹ * ((2 : ℂ) ^ n)⁻¹) *
              (chiralVecN n s x * star (chiralVecN n s y))) := by
            refine Finset.sum_congr rfl fun z _ => by rw [star_mul_chiralVecN, mul_one]
      _ = ((2 : ℂ) ^ n)⁻¹ * (chiralVecN n s x * star (chiralVecN n s y)) := by
            rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard]
            field_simp [h2n]
  · simp only [Matrix.trace, Matrix.diag_apply, chiralProjN, of_apply]
    have h1 : ∀ x : Fin n → Bool, chiralVecN n s x * star (chiralVecN n s x) = 1 := fun x => by
      rw [mul_comm]; exact star_mul_chiralVecN n s x
    simp_rw [h1, mul_one]
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard]
    field_simp [h2n]

/-- **All-`N` Even-`Y` Pauli Collision (`(4^n + 2^n)/2` Observables):**
for every `n : ℕ` and every `v ∈ V n` with `yCount v % 2 = 0`, `chiralProjN n false` and
`chiralProjN n true` have identical Pauli expectation. -/
theorem chiralProjN_evenY_collision {n : ℕ} (v : V n) (heven : yCount v % 2 = 0) :
    (chiralProjN n false * pauliWord n v).trace =
      (chiralProjN n true * pauliWord n v).trace := by
  have hpow : ((-1 : ℂ) ^ yCount v) = 1 := by
    have hsplit : yCount v = 2 * (yCount v / 2) := by omega
    rw [hsplit, pow_mul, neg_one_sq, one_pow]
  have hreal : ∀ x y : Fin n → Bool, star (pauliWord n v x y) = pauliWord n v x y := by
    intro x y
    rw [star_pauliWord_entry, hpow, one_mul]
  have hsym : ∀ x y : Fin n → Bool, pauliWord n v y x = pauliWord n v x y := by
    intro x y
    have hherm := congrFun (congrFun (pauliWord_isHermitian n v).eq x) y
    simp only [conjTranspose_apply] at hherm
    rw [← hherm, hreal y x]
  have hconj_rho : ∀ x y : Fin n → Bool,
      chiralProjN n false x y = chiralProjN n true y x := by
    intro x y
    simp only [chiralProjN, of_apply, chiralVecN_false_eq_star_true, star_star]
    ring
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
  rw [hconj_rho x y, hsym x y]

/-- Single-cell chiral probe `Y₀ ⊗ I^{⊗(n-1)}` for `n ≥ 1`. -/
def vY0N {n : ℕ} (hn : 1 ≤ n) : V n :=
  fun i => if i = ⟨0, hn⟩ then (1, 1) else (0, 0)

lemma pauliWord_vY0N_entry {n : ℕ} (hn : 1 ≤ n) (y x : Fin n → Bool) :
    pauliWord n (vY0N hn) y x =
      if y = flipAt ⟨0, hn⟩ x then (if x ⟨0, hn⟩ then -Complex.I else Complex.I) else 0 := by
  by_cases hy : y = flipAt ⟨0, hn⟩ x
  · subst hy
    simp only [↓reduceIte, pauliWord_apply]
    rw [Finset.prod_eq_single (⟨0, hn⟩ : Fin n)]
    · simp only [vY0N, ↓reduceIte, flipAt_self]
      cases x ⟨0, hn⟩ <;> simp [pauli1Entry]
    · intro i _ hne
      simp only [vY0N, hne, ↓reduceIte, flipAt_of_ne ⟨0, hn⟩ i hne]
      cases x i <;> simp [pauli1Entry]
    · intro hnot
      exact False.elim (hnot (Finset.mem_univ _))
  · simp only [hy, ↓reduceIte, pauliWord_apply]
    have hex : ∃ i : Fin n, pauli1Entry (vY0N hn i) (y i) (x i) = 0 := by
      by_cases h0 : y ⟨0, hn⟩ = !(x ⟨0, hn⟩)
      · have hdiff : ∃ i : Fin n, i ≠ ⟨0, hn⟩ ∧ y i ≠ x i := by
          by_contra hall
          apply hy
          funext i
          by_cases hi : i = ⟨0, hn⟩
          · subst hi; simpa [flipAt] using h0
          · simp only [flipAt, hi, ↓reduceIte]
            by_contra hne_i
            exact hall ⟨i, hi, hne_i⟩
        obtain ⟨i, hi0, hyx⟩ := hdiff
        refine ⟨i, ?_⟩
        simp only [vY0N, hi0, ↓reduceIte]
        cases h1 : y i <;> cases h2 : x i
        · exact False.elim (hyx (h1.trans h2.symm))
        · simp [pauli1Entry]
        · simp [pauli1Entry]
        · exact False.elim (hyx (h1.trans h2.symm))
      · refine ⟨⟨0, hn⟩, ?_⟩
        simp only [vY0N, ↓reduceIte]
        cases h1 : y ⟨0, hn⟩ <;> cases h2 : x ⟨0, hn⟩
        · simp [pauli1Entry]
        · exfalso; apply h0; rw [h1, h2]; rfl
        · exfalso; apply h0; rw [h1, h2]; rfl
        · simp [pauli1Entry]
    obtain ⟨i, hi⟩ := hex
    exact Finset.prod_eq_zero (f := fun j => pauli1Entry (vY0N hn j) (y j) (x j))
      (Finset.mem_univ i) hi

/-- **All-`N` Chiral Hypergraph Exponential Expectation (`±2^{-(n-1)}`) & Non-Stabiliser Escape:**
for **every `n ≥ 2`**, `tr(chiralProjN n s * W_n(Y₀ ⊗ I^{⊗(n-1)})) = ± (1 / 2^(n-1))`, escaping
`{0, 1, -1}` and proving that **no `SignedStabiliser n L` on any `L ≤ V n` can equal `chiralProjN n s`**. -/
theorem chiralProjN_y0_trace_and_not_stabiliser {n : ℕ} (hn : 2 ≤ n) :
    (chiralProjN n false * pauliWord n (vY0N (by omega : 1 ≤ n))).trace =
      -((1 : ℂ) / (2 : ℂ) ^ (n - 1)) ∧
    (chiralProjN n true * pauliWord n (vY0N (by omega : 1 ≤ n))).trace =
      (1 : ℂ) / (2 : ℂ) ^ (n - 1) ∧
    ∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      chiralProjN n s ≠ normProj S := by
  let i₀ : Fin n := ⟨0, by omega⟩
  have eval_s : ∀ s : Bool,
      (chiralProjN n s * pauliWord n (vY0N (by omega : 1 ≤ n))).trace =
        if s then (1 : ℂ) / (2 : ℂ) ^ (n - 1) else -((1 : ℂ) / (2 : ℂ) ^ (n - 1)) := by
    intro s
    let f : (Fin n → Bool) → ℂ := fun x =>
      (chiralVecN n s x * star (chiralVecN n s (flipAt i₀ x))) *
        (if x i₀ then -Complex.I else Complex.I)
    have htrace : (chiralProjN n s * pauliWord n (vY0N (by omega : 1 ≤ n))).trace =
        ((2 : ℂ) ^ n)⁻¹ * ∑ x : Fin n → Bool, f x := by
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, chiralProjN, of_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_eq_single (flipAt i₀ x)]
      · rw [pauliWord_vY0N_entry]
        dsimp [f, i₀]
        simp only [↓reduceIte]
        ring
      · intro y _ hne
        rw [pauliWord_vY0N_entry]
        dsimp [i₀] at hne
        simp [hne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ _))
    let t₁ : Fin n → Bool := allTrueVec n
    let t₀ : Fin n → Bool := flipAt i₀ t₁
    have ht_ne : t₁ ≠ t₀ := (flipAt_ne_self i₀ t₁).symm
    let S₂ : Finset (Fin n → Bool) := {t₁, t₀}
    have hsplit : (∑ x : Fin n → Bool, f x) =
        (∑ x ∈ S₂, f x) + (∑ x ∈ S₂ᶜ, f x) :=
      (Finset.sum_add_sum_compl S₂ f).symm
    have hcompl_zero : (∑ x ∈ S₂ᶜ, f x) = 0 := by
      refine complex_sum_eq_zero_of_involution (S₂ᶜ) (flipAt i₀) ?_ ?_ f ?_
      · intro x hx
        simp only [S₂, Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton, not_or] at hx ⊢
        refine ⟨fun h1 => hx.2 ?_, fun h0 => hx.1 ?_⟩
        · have := congrArg (flipAt i₀) h1
          simpa [t₀, flipAt_invol] using this
        · have := congrArg (flipAt i₀) h0
          simpa [t₀, flipAt_invol] using this
      · intro x _; exact flipAt_invol i₀ x
      · intro x hx
        simp only [S₂, Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton] at hx
        have hx1 : x ≠ allTrueVec n := fun h => hx (Or.inl h)
        have hfx1 : flipAt i₀ x ≠ allTrueVec n := by
          intro h
          apply hx
          right
          have := congrArg (flipAt i₀) h
          simpa [t₀, t₁, flipAt_invol] using this
        dsimp [f]
        rw [flipAt_invol, flipAt_self]
        unfold chiralVecN
        simp only [hx1, hfx1, ↓reduceIte]
        cases x i₀ <;> simp
    have hS2 : (∑ x ∈ S₂, f x) = if s then (2 : ℂ) else -2 := by
      dsimp [S₂]
      rw [Finset.sum_pair ht_ne]
      dsimp [f, t₀, t₁]
      rw [flipAt_invol, flipAt_self]
      have h0_ne : flipAt i₀ (allTrueVec n) ≠ allTrueVec n := flipAt_ne_self i₀ (allTrueVec n)
      have h1_i0 : allTrueVec n i₀ = true := rfl
      unfold chiralVecN
      simp only [h0_ne, h1_i0, ↓reduceIte, Bool.not_true, Bool.false_eq_true, one_mul]
      cases s <;> simp <;> ring_nf
    rw [htrace, hsplit, hcompl_zero, add_zero, hS2]
    have hn_split : n = (n - 1) + 1 := by omega
    have h2pow : ((2 : ℂ) ^ n) = (2 : ℂ) ^ (n - 1) * 2 := by
      nth_rw 1 [hn_split]
      rw [pow_succ]
    have h2n1_ne : (2 : ℂ) ^ (n - 1) ≠ 0 := pow_ne_zero _ two_ne_zero
    cases s <;> simp only [Bool.false_eq_true, ↓reduceIte, h2pow] <;> field_simp [h2n1_ne]
  have hf := eval_s false
  have ht := eval_s true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hf, ht, ?_⟩
  intro s L _ S heq
  have htri := stabiliser_normProj_pauli_trace_trichotomy S (vY0N (by omega : 1 ≤ n))
  dsimp only at htri
  rw [← heq] at htri
  have hpow_ge2 : (2 : ℝ) ≤ (2 : ℝ) ^ (n - 1) := by
    obtain ⟨k, hk⟩ : ∃ k : ℕ, n - 1 = k + 1 := ⟨n - 2, by omega⟩
    rw [hk, pow_succ]
    clear hk
    have hk1 : (1 : ℝ) ≤ (2 : ℝ) ^ k := by
      induction k with
      | zero => norm_num
      | succ m ih => rw [pow_succ]; linarith
    linarith
  have hpow_ne_zero : ((2 : ℂ) ^ (n - 1)) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hpow_ne_one : ((2 : ℂ) ^ (n - 1)) ≠ 1 := by
    intro h1
    have hre := congrArg Complex.re h1
    simp only [Complex.one_re] at hre
    have hcast : ((2 : ℂ) ^ (n - 1)).re = (2 : ℝ) ^ (n - 1) := by
      have : ((2 : ℂ) ^ (n - 1)) = (((2 : ℝ) ^ (n - 1) : ℝ) : ℂ) := by push_cast; rfl
      rw [this, Complex.ofReal_re]
    linarith
  have hpow_ne_neg_one : ((2 : ℂ) ^ (n - 1)) ≠ -1 := by
    intro hm1
    have hre := congrArg Complex.re hm1
    simp only [Complex.neg_re, Complex.one_re] at hre
    have hcast : ((2 : ℂ) ^ (n - 1)).re = (2 : ℝ) ^ (n - 1) := by
      have : ((2 : ℂ) ^ (n - 1)) = (((2 : ℝ) ^ (n - 1) : ℝ) : ℂ) := by push_cast; rfl
      rw [this, Complex.ofReal_re]
    linarith
  cases s
  · rw [hf] at htri
    rcases htri with h | h | h
    · exact div_ne_zero one_ne_zero hpow_ne_zero (neg_eq_zero.mp h)
    · apply hpow_ne_neg_one
      field_simp [hpow_ne_zero] at h
      linear_combination -h
    · apply hpow_ne_one
      have h' : (1 : ℂ) / (2 : ℂ) ^ (n - 1) = 1 := neg_inj.mp h
      exact ((div_eq_one_iff_eq hpow_ne_zero).mp h').symm
  · rw [ht] at htri
    rcases htri with h | h | h
    · exact div_ne_zero one_ne_zero hpow_ne_zero h
    · exact hpow_ne_one ((div_eq_one_iff_eq hpow_ne_zero).mp h).symm
    · apply hpow_ne_neg_one
      field_simp [hpow_ne_zero] at h
      linear_combination h

/-! ### All-`N` Bipodal Chiral States (`±i` on Both `0^n` and `1^n`, `n ≥ 3`) -/

def negVec {n : ℕ} (x : Fin n → Bool) : Fin n → Bool :=
  fun i => !(x i)

def bipodalVecN (n : ℕ) (s : Bool) (x : Fin n → Bool) : ℂ :=
  if x = allFalseVec n ∨ x = allTrueVec n then (if s then Complex.I else -Complex.I) else 1

lemma bipodalVecN_negVec (n : ℕ) (s : Bool) (x : Fin n → Bool) :
    bipodalVecN n s (negVec x) = bipodalVecN n s x := by
  have h1 : negVec x = allFalseVec n ↔ x = allTrueVec n := by
    constructor
    · intro h; funext i; have hi := congrFun h i; dsimp [negVec, allFalseVec, allTrueVec] at hi ⊢
      cases hxi : x i <;> simp [hxi] at hi ⊢
    · rintro rfl; rfl
  have h2 : negVec x = allTrueVec n ↔ x = allFalseVec n := by
    constructor
    · intro h; funext i; have hi := congrFun h i; dsimp [negVec, allFalseVec, allTrueVec] at hi ⊢
      cases hxi : x i <;> simp [hxi] at hi ⊢
    · rintro rfl; rfl
  simp only [bipodalVecN, h1, h2, or_comm]

lemma star_mul_bipodalVecN (n : ℕ) (s : Bool) (x : Fin n → Bool) :
    star (bipodalVecN n s x) * bipodalVecN n s x = 1 := by
  unfold bipodalVecN
  by_cases hx : x = allFalseVec n ∨ x = allTrueVec n <;> cases s <;> simp [hx]

lemma bipodalVecN_false_eq_star_true (n : ℕ) (x : Fin n → Bool) :
    bipodalVecN n false x = star (bipodalVecN n true x) := by
  unfold bipodalVecN
  by_cases hx : x = allFalseVec n ∨ x = allTrueVec n <;> simp [hx]

/-- Rank-1 pure density matrix of the `n`-cell bipodal chiral states. -/
def bipodalProjN (n : ℕ) (s : Bool) : Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun x y => ((2 : ℂ) ^ n)⁻¹ * (bipodalVecN n s x * star (bipodalVecN n s y))

/-- **All-`N` Simultaneous Single-Site Tomographic & Global Even-`Y` Blindness:**
for **every `n : ℕ`**, `bipodalProjN n false` and `bipodalProjN n true` have:
1. **Identical reduced density matrices on every single site `{j}` (`j ∈ Fin n`)**, and
2. **Identical expectations across every even-`Y` `n`-cell Pauli word `v ∈ V n`**. -/
theorem bipodalProjN_single_cell_and_evenY_collision (n : ℕ) :
    (∀ j : Fin n,
      partialTrace n ({j} : Finset (Fin n)) (bipodalProjN n false) =
        partialTrace n ({j} : Finset (Fin n)) (bipodalProjN n true)) ∧
    (∀ v : V n, yCount v % 2 = 0 →
      (bipodalProjN n false * pauliWord n v).trace =
        (bipodalProjN n true * pauliWord n v).trace) := by
  refine ⟨?_, ?_⟩
  · intro j
    ext xA yA
    simp only [partialTrace_apply, bipodalProjN, of_apply, ← Finset.mul_sum]
    congr 1
    by_cases hxy : xA = yA
    · subst hxy
      refine Finset.sum_congr rfl fun xB _ => ?_
      have hf : bipodalVecN n false (merge {j} xA xB) *
          star (bipodalVecN n false (merge {j} xA xB)) = 1 := by
        rw [mul_comm]; exact star_mul_bipodalVecN n false _
      have ht : bipodalVecN n true (merge {j} xA xB) *
          star (bipodalVecN n true (merge {j} xA xB)) = 1 := by
        rw [mul_comm]; exact star_mul_bipodalVecN n true _
      rw [hf, ht]
    · have hnot : yA ⟨j, Finset.mem_singleton_self j⟩ = !(xA ⟨j, Finset.mem_singleton_self j⟩) := by
        by_contra hsame
        apply hxy
        funext ⟨i, hi⟩
        have hij : i = j := Finset.mem_singleton.mp hi
        subst hij
        cases h1 : xA ⟨i, hi⟩ <;> cases h2 : yA ⟨i, hi⟩
        · rfl
        · exfalso; apply hsame; rw [h1, h2]; rfl
        · exfalso; apply hsame; rw [h1, h2]; rfl
        · rfl
      let negB : ((({j} : Finset (Fin n))ᶜ : Finset (Fin n)) → Bool) ≃
          ((({j} : Finset (Fin n))ᶜ : Finset (Fin n)) → Bool) :=
        { toFun := fun xB k => !(xB k)
          invFun := fun xB k => !(xB k)
          left_inv := fun xB => by funext k; simp
          right_inv := fun xB => by funext k; simp }
      rw [← Equiv.sum_comp negB]
      refine Finset.sum_congr rfl fun xB _ => ?_
      have hmerge1 : negVec (merge ({j} : Finset (Fin n)) xA (negB xB)) =
          merge ({j} : Finset (Fin n)) yA xB := by
        funext i
        dsimp [negVec, merge, negB]
        by_cases hi : i ∈ ({j} : Finset (Fin n))
        · have hij : i = j := Finset.mem_singleton.mp hi
          subst hij
          simp [hi, hnot]
        · simp [hi]
      have hmerge2 : negVec (merge ({j} : Finset (Fin n)) yA (negB xB)) =
          merge ({j} : Finset (Fin n)) xA xB := by
        funext i
        dsimp [negVec, merge, negB]
        by_cases hi : i ∈ ({j} : Finset (Fin n))
        · have hij : i = j := Finset.mem_singleton.mp hi
          subst hij
          simp [hi, hnot]
        · simp [hi]
      rw [← bipodalVecN_negVec n false (merge {j} xA (negB xB)),
          ← bipodalVecN_negVec n false (merge {j} yA (negB xB)),
          hmerge1, hmerge2,
          bipodalVecN_false_eq_star_true, bipodalVecN_false_eq_star_true,
          star_star, mul_comm]
  · intro v heven
    have hpow : ((-1 : ℂ) ^ yCount v) = 1 := by
      have hsplit : yCount v = 2 * (yCount v / 2) := by omega
      rw [hsplit, pow_mul, neg_one_sq, one_pow]
    have hreal : ∀ x y : Fin n → Bool, star (pauliWord n v x y) = pauliWord n v x y := by
      intro x y
      rw [star_pauliWord_entry, hpow, one_mul]
    have hsym : ∀ x y : Fin n → Bool, pauliWord n v y x = pauliWord n v x y := by
      intro x y
      have hherm := congrFun (congrFun (pauliWord_isHermitian n v).eq x) y
      simp only [conjTranspose_apply] at hherm
      rw [← hherm, hreal y x]
    have hconj_rho : ∀ x y : Fin n → Bool,
        bipodalProjN n false x y = bipodalProjN n true y x := by
      intro x y
      simp only [bipodalProjN, of_apply, bipodalVecN_false_eq_star_true, star_star]
      ring
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
    rw [hconj_rho x y, hsym x y]

/-- Two-body chiral correlator `Y₀ ⊗ Z₁ ⊗ I^{⊗(n-2)}` for `n ≥ 2`. -/
def vY0Z1N {n : ℕ} (hn : 2 ≤ n) : V n :=
  fun i =>
    if i = ⟨0, by omega⟩ then (1, 1)
    else if i = ⟨1, by omega⟩ then (0, 1)
    else (0, 0)

lemma pauliWord_vY0Z1N_entry {n : ℕ} (hn : 2 ≤ n) (y x : Fin n → Bool) :
    pauliWord n (vY0Z1N hn) y x =
      if y = flipAt ⟨0, by omega⟩ x then
        (if x ⟨0, by omega⟩ then -Complex.I else Complex.I) *
          (if x ⟨1, by omega⟩ then (-1 : ℂ) else 1)
      else 0 := by
  have h10 : (⟨1, by omega⟩ : Fin n) ≠ ⟨0, by omega⟩ := by
    intro h; have := congrArg Fin.val h; dsimp at this; omega
  by_cases hy : y = flipAt ⟨0, by omega⟩ x
  · subst hy
    simp only [↓reduceIte, pauliWord_apply]
    have hsub : ({(⟨0, by omega⟩ : Fin n), ⟨1, by omega⟩} : Finset (Fin n)) ⊆ Finset.univ :=
      Finset.subset_univ _
    rw [← Finset.prod_subset hsub]
    · rw [Finset.prod_pair h10.symm]
      have hf0 : vY0Z1N hn ⟨0, by omega⟩ = (1, 1) := by simp [vY0Z1N]
      have hf1 : vY0Z1N hn ⟨1, by omega⟩ = (0, 1) := by simp [vY0Z1N, h10]
      rw [hf0, hf1, flipAt_self, flipAt_of_ne ⟨0, by omega⟩ ⟨1, by omega⟩ h10]
      cases x ⟨0, by omega⟩ <;> cases x ⟨1, by omega⟩ <;> simp [pauli1Entry]
    · intro i _ hnot
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hnot
      have hfi : vY0Z1N hn i = (0, 0) := by simp [vY0Z1N, hnot.1, hnot.2]
      rw [hfi, flipAt_of_ne ⟨0, by omega⟩ i hnot.1]
      cases x i <;> simp [pauli1Entry]
  · simp only [hy, ↓reduceIte, pauliWord_apply]
    have hex : ∃ i : Fin n, pauli1Entry (vY0Z1N hn i) (y i) (x i) = 0 := by
      by_cases h0 : y ⟨0, by omega⟩ = !(x ⟨0, by omega⟩)
      · have hdiff : ∃ i : Fin n, i ≠ ⟨0, by omega⟩ ∧ y i ≠ x i := by
          by_contra hall
          apply hy
          funext i
          by_cases hi : i = ⟨0, by omega⟩
          · subst hi; simpa [flipAt] using h0
          · simp only [flipAt, hi, ↓reduceIte]
            by_contra hne_i
            exact hall ⟨i, hi, hne_i⟩
        obtain ⟨i, hi0, hyx⟩ := hdiff
        refine ⟨i, ?_⟩
        by_cases hi1 : i = ⟨1, by omega⟩
        · subst hi1
          have hf1 : vY0Z1N hn ⟨1, by omega⟩ = (0, 1) := by simp [vY0Z1N, h10]
          rw [hf1]
          cases h1 : y ⟨1, by omega⟩ <;> cases h2 : x ⟨1, by omega⟩
          · exact False.elim (hyx (h1.trans h2.symm))
          · simp [pauli1Entry]
          · simp [pauli1Entry]
          · exact False.elim (hyx (h1.trans h2.symm))
        · have hfi : vY0Z1N hn i = (0, 0) := by simp [vY0Z1N, hi0, hi1]
          rw [hfi]
          cases h1 : y i <;> cases h2 : x i
          · exact False.elim (hyx (h1.trans h2.symm))
          · simp [pauli1Entry]
          · simp [pauli1Entry]
          · exact False.elim (hyx (h1.trans h2.symm))
      · refine ⟨⟨0, by omega⟩, ?_⟩
        have hf0 : vY0Z1N hn ⟨0, by omega⟩ = (1, 1) := by simp [vY0Z1N]
        rw [hf0]
        cases h1 : y ⟨0, by omega⟩ <;> cases h2 : x ⟨0, by omega⟩
        · simp [pauli1Entry]
        · exfalso; apply h0; rw [h1, h2]; rfl
        · exfalso; apply h0; rw [h1, h2]; rfl
        · simp [pauli1Entry]
    obtain ⟨i, hi⟩ := hex
    exact Finset.prod_eq_zero (f := fun j => pauli1Entry (vY0Z1N hn j) (y j) (x j))
      (Finset.mem_univ i) hi

/-- **All-`N` Bipodal 2-Body Chiral Expectation (`∓2^{-(n-2)}`) & Non-Stabiliser Escape (`n ≥ 3`):**
`tr(bipodalProjN n false * W_n(Y₀ Z₁)) = +1 / 2^(n-2)` and
`tr(bipodalProjN n true * W_n(Y₀ Z₁)) = -1 / 2^(n-2)`, proving non-stabiliserness for every
`n ≥ 3` while separating states that collide on all `n` single-cell density matrices and all
even-`Y` global Pauli words. -/
theorem bipodalProjN_yz_trace_and_not_stabiliser {n : ℕ} (hn : 3 ≤ n) :
    (bipodalProjN n false * pauliWord n (vY0Z1N (by omega : 2 ≤ n))).trace =
      (1 : ℂ) / (2 : ℂ) ^ (n - 2) ∧
    (bipodalProjN n true * pauliWord n (vY0Z1N (by omega : 2 ≤ n))).trace =
      -((1 : ℂ) / (2 : ℂ) ^ (n - 2)) ∧
    ∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      bipodalProjN n s ≠ normProj S := by
  let i₀ : Fin n := ⟨0, by omega⟩
  let i₁ : Fin n := ⟨1, by omega⟩
  let i₂ : Fin n := ⟨2, by omega⟩
  have h10 : i₁ ≠ i₀ := fun h => by have := congrArg Fin.val h; dsimp [i₀, i₁] at this; omega
  have h20 : i₂ ≠ i₀ := fun h => by have := congrArg Fin.val h; dsimp [i₀, i₂] at this; omega
  have eval_s : ∀ s : Bool,
      (bipodalProjN n s * pauliWord n (vY0Z1N (by omega : 2 ≤ n))).trace =
        if s then -((1 : ℂ) / (2 : ℂ) ^ (n - 2)) else (1 : ℂ) / (2 : ℂ) ^ (n - 2) := by
    intro s
    let f : (Fin n → Bool) → ℂ := fun x =>
      (bipodalVecN n s x * star (bipodalVecN n s (flipAt i₀ x))) *
        ((if x i₀ then -Complex.I else Complex.I) * (if x i₁ then (-1 : ℂ) else 1))
    have htrace : (bipodalProjN n s * pauliWord n (vY0Z1N (by omega : 2 ≤ n))).trace =
        ((2 : ℂ) ^ n)⁻¹ * ∑ x : Fin n → Bool, f x := by
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, bipodalProjN, of_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_eq_single (flipAt i₀ x)]
      · rw [pauliWord_vY0Z1N_entry]
        dsimp [f, i₀, i₁]
        simp only [↓reduceIte]
        ring
      · intro y _ hne
        rw [pauliWord_vY0Z1N_entry]
        dsimp [i₀] at hne
        simp [hne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ _))
    let a₀ : Fin n → Bool := allFalseVec n
    let a₁ : Fin n → Bool := flipAt i₀ a₀
    let b₁ : Fin n → Bool := allTrueVec n
    let b₀ : Fin n → Bool := flipAt i₀ b₁
    have ha0_ne_a1 : a₀ ≠ a₁ := (flipAt_ne_self i₀ a₀).symm
    have ha0_ne_b1 : a₀ ≠ b₁ := fun h => by
      have := congrFun h i₂; dsimp [a₀, b₁, allFalseVec, allTrueVec] at this; simp at this
    have ha0_ne_b0 : a₀ ≠ b₀ := fun h => by
      have := congrFun h i₂; simp [a₀, b₀, b₁, allFalseVec, allTrueVec, flipAt, h20] at this
    have ha1_ne_b1 : a₁ ≠ b₁ := fun h => by
      have := congrFun h i₂; simp [a₁, a₀, b₁, allFalseVec, allTrueVec, flipAt, h20] at this
    have ha1_ne_b0 : a₁ ≠ b₀ := fun h => by
      have := congrFun h i₂; simp [a₁, a₀, b₀, b₁, allFalseVec, allTrueVec, flipAt, h20] at this
    have hb1_ne_b0 : b₁ ≠ b₀ := (flipAt_ne_self i₀ b₁).symm
    let S₄ : Finset (Fin n → Bool) := {a₀, a₁, b₁, b₀}
    have hsplit : (∑ x : Fin n → Bool, f x) =
        (∑ x ∈ S₄, f x) + (∑ x ∈ S₄ᶜ, f x) :=
      (Finset.sum_add_sum_compl S₄ f).symm
    have hcompl_zero : (∑ x ∈ S₄ᶜ, f x) = 0 := by
      refine complex_sum_eq_zero_of_involution (S₄ᶜ) (flipAt i₀) ?_ ?_ f ?_
      · intro x hx
        simp only [S₄, Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton] at hx ⊢
        intro hmem
        rcases hmem with h | h | h | h
        · apply hx; right; left
          have := congrArg (flipAt i₀) h; simpa [a₁, flipAt_invol] using this
        · apply hx; left
          have := congrArg (flipAt i₀) h; simpa [a₁, flipAt_invol] using this
        · apply hx; right; right; right
          have := congrArg (flipAt i₀) h; simpa [b₀, flipAt_invol] using this
        · apply hx; right; right; left
          have := congrArg (flipAt i₀) h; simpa [b₀, flipAt_invol] using this
      · intro x _; exact flipAt_invol i₀ x
      · intro x hx
        simp only [S₄, Finset.mem_compl, Finset.mem_insert, Finset.mem_singleton] at hx
        have hnot_x : ¬ (x = allFalseVec n ∨ x = allTrueVec n) := by
          rintro (rfl | rfl)
          · exact hx (Or.inl rfl)
          · exact hx (Or.inr (Or.inr (Or.inl rfl)))
        have hnot_fx : ¬ (flipAt i₀ x = allFalseVec n ∨ flipAt i₀ x = allTrueVec n) := by
          rintro (h | h)
          · apply hx; right; left
            have := congrArg (flipAt i₀) h; simpa [a₁, a₀, flipAt_invol] using this
          · apply hx; right; right; right
            have := congrArg (flipAt i₀) h; simpa [b₀, b₁, flipAt_invol] using this
        dsimp [f]
        rw [flipAt_invol, flipAt_self, flipAt_of_ne i₀ i₁ h10]
        unfold bipodalVecN
        simp only [hnot_x, hnot_fx, ↓reduceIte]
        cases x i₀ <;> cases x i₁ <;> simp
    have hS4 : (∑ x ∈ S₄, f x) = if s then (-4 : ℂ) else 4 := by
      dsimp [S₄]
      rw [Finset.sum_insert (by simp [ha0_ne_a1, ha0_ne_b1, ha0_ne_b0]),
          Finset.sum_insert (by simp [ha1_ne_b1, ha1_ne_b0]),
          Finset.sum_pair hb1_ne_b0]
      have h_a0 : a₀ = allFalseVec n ∨ a₀ = allTrueVec n := Or.inl rfl
      have h_b1 : b₁ = allFalseVec n ∨ b₁ = allTrueVec n := Or.inr rfl
      have h_a1 : ¬ (a₁ = allFalseVec n ∨ a₁ = allTrueVec n) := by
        rintro (h | h)
        · exact ha0_ne_a1.symm h
        · exact ha1_ne_b1 h
      have h_b0 : ¬ (b₀ = allFalseVec n ∨ b₀ = allTrueVec n) := by
        rintro (h | h)
        · exact ha0_ne_b0.symm h
        · exact hb1_ne_b0.symm h
      dsimp [f]
      have hfa0 : flipAt i₀ a₀ = a₁ := rfl
      have hfa1 : flipAt i₀ a₁ = a₀ := flipAt_invol i₀ a₀
      have hfb1 : flipAt i₀ b₁ = b₀ := rfl
      have hfb0 : flipAt i₀ b₀ = b₁ := flipAt_invol i₀ b₁
      rw [hfa0, hfa1, hfb1, hfb0]
      have ha0_0 : a₀ i₀ = false := rfl
      have ha0_1 : a₀ i₁ = false := rfl
      have ha1_0 : a₁ i₀ = true := by simp [a₁, a₀, allFalseVec, flipAt]
      have ha1_1 : a₁ i₁ = false := by simp [a₁, a₀, allFalseVec, flipAt, h10]
      have hb1_0 : b₁ i₀ = true := rfl
      have hb1_1 : b₁ i₁ = true := rfl
      have hb0_0 : b₀ i₀ = false := by simp [b₀, b₁, allTrueVec, flipAt]
      have hb0_1 : b₀ i₁ = true := by simp [b₀, b₁, allTrueVec, flipAt, h10]
      unfold bipodalVecN
      simp only [h_a0, h_a1, h_b1, h_b0, ha0_0, ha0_1, ha1_0, ha1_1, hb1_0, hb1_1, hb0_0, hb0_1,
        ↓reduceIte, Bool.false_eq_true, mul_one, one_mul]
      cases s <;> simp <;> ring_nf
    rw [htrace, hsplit, hcompl_zero, add_zero, hS4]
    have hn_split : n = (n - 2) + 2 := by omega
    have h2pow : ((2 : ℂ) ^ n) = (2 : ℂ) ^ (n - 2) * 4 := by
      nth_rw 1 [hn_split]
      rw [pow_add]
      norm_num
    have h2n2_ne : (2 : ℂ) ^ (n - 2) ≠ 0 := pow_ne_zero _ two_ne_zero
    cases s <;> simp only [Bool.false_eq_true, ↓reduceIte, h2pow] <;> field_simp [h2n2_ne]
  have hf := eval_s false
  have ht := eval_s true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hf, ht, ?_⟩
  intro s L _ S heq
  have htri := stabiliser_normProj_pauli_trace_trichotomy S (vY0Z1N (by omega : 2 ≤ n))
  dsimp only at htri
  rw [← heq] at htri
  have hpow_ge2 : (2 : ℝ) ≤ (2 : ℝ) ^ (n - 2) := by
    obtain ⟨k, hk⟩ : ∃ k : ℕ, n - 2 = k + 1 := ⟨n - 3, by omega⟩
    rw [hk, pow_succ]
    clear hk
    have hk1 : (1 : ℝ) ≤ (2 : ℝ) ^ k := by
      induction k with
      | zero => norm_num
      | succ m ih => rw [pow_succ]; linarith
    linarith
  have hpow_ne_zero : ((2 : ℂ) ^ (n - 2)) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hpow_ne_one : ((2 : ℂ) ^ (n - 2)) ≠ 1 := by
    intro h1
    have hre := congrArg Complex.re h1
    have hcast : ((2 : ℂ) ^ (n - 2)).re = (2 : ℝ) ^ (n - 2) := by
      have : ((2 : ℂ) ^ (n - 2)) = (((2 : ℝ) ^ (n - 2) : ℝ) : ℂ) := by push_cast; rfl
      rw [this, Complex.ofReal_re]
    simp only [Complex.one_re] at hre
    linarith
  have hpow_ne_neg_one : ((2 : ℂ) ^ (n - 2)) ≠ -1 := by
    intro hm1
    have hre := congrArg Complex.re hm1
    have hcast : ((2 : ℂ) ^ (n - 2)).re = (2 : ℝ) ^ (n - 2) := by
      have : ((2 : ℂ) ^ (n - 2)) = (((2 : ℝ) ^ (n - 2) : ℝ) : ℂ) := by push_cast; rfl
      rw [this, Complex.ofReal_re]
    simp only [Complex.neg_re, Complex.one_re] at hre
    linarith
  cases s
  · rw [hf] at htri
    rcases htri with h | h | h
    · exact div_ne_zero one_ne_zero hpow_ne_zero h
    · exact hpow_ne_one ((div_eq_one_iff_eq hpow_ne_zero).mp h).symm
    · apply hpow_ne_neg_one
      field_simp [hpow_ne_zero] at h
      linear_combination h
  · rw [ht] at htri
    rcases htri with h | h | h
    · exact div_ne_zero one_ne_zero hpow_ne_zero (neg_eq_zero.mp h)
    · apply hpow_ne_neg_one
      field_simp [hpow_ne_zero] at h
      linear_combination -h
    · apply hpow_ne_one
      have h' : (1 : ℂ) / (2 : ℂ) ^ (n - 2) = 1 := neg_inj.mp h
      exact ((div_eq_one_iff_eq hpow_ne_zero).mp h').symm

end

/-! ## 2. Universal Split-Bulk Impossibility Theorem (`ℤ/n × M` Never Repairs `ℤ/n`) -/

section SplitBulkImpossibility

open HexagonCohomology

/-- General monoidal hexagon defect `H₁` over any additive monoid `G`. -/
def H1Gen {G : Type*} [Add G] (ω : G → G → G → ℚ) (C : G → G → ℚ) (a b d : G) : ℚ :=
  ω b d a + C a (b + d) + ω a b d - C a b - ω b a d - C a d

/-- General monoidal hexagon defect `H₂` over any additive monoid `G`. -/
def H2Gen {G : Type*} [Add G] (ω : G → G → G → ℚ) (C : G → G → ℚ) (a b d : G) : ℚ :=
  -ω d a b + C (a + b) d - ω a b d - C a d + ω a d b - C b d

/-- Existence of a `ℚ mod ℤ` braiding on any additive monoid `G`. -/
def BraidsGen {G : Type*} [Add G] (ω : G → G → G → ℚ) : Prop :=
  ∃ C : G → G → ℚ,
    (∀ a b d, ∃ m : ℤ, H1Gen ω C a b d = m) ∧
    (∀ a b d, ∃ m : ℤ, H2Gen ω C a b d = m)

/-- 2-cochain coboundary over any additive monoid `G`. -/
def cobGen {G : Type*} [Add G] (B : G → G → ℚ) (a b d : G) : ℚ :=
  B b d - B (a + b) d + B a (b + d) - B a b

/-- Cohomologous modulo `ℤ` over any additive monoid `G`. -/
def CohomologousGen {G : Type*} [Add G] (ω₁ ω₂ : G → G → G → ℚ) : Prop :=
  ∃ B : G → G → ℚ, ∀ a b d : G, ∃ m : ℤ, ω₂ a b d - ω₁ a b d - cobGen B a b d = m

/-- Split direct-product pullback `(π₁^* w_k)((a, x), (b, y), (c, z)) = w_k(a, b, c)` on `Fin n × M`. -/
def splitPullback (n : ℕ) (M : Type*) (k : ℤ) (a b d : Fin n × M) : ℚ :=
  w k a.1 b.1 d.1

/-- **Universal Split-Bulk Braiding Impossibility & Equivalence (`∀ n > 0, ∀ AddZeroClass M`):**
for **any** type `M` with `0` and `+` satisfying `0 + 0 = 0` (including every finite or infinite
group `M`), `π₁^* w_k` possesses a braiding on `Fin n × M` **if and only if** `w_k` already
possesses a braiding on `Fin n` (`(n : ℤ) ∣ 2 * k`). -/
theorem split_bulk_braids_iff {n : ℕ} (hn : 0 < n) (M : Type*) [AddZeroClass M] (k : ℤ) :
    BraidsGen (splitPullback n M k) ↔ (n : ℤ) ∣ 2 * k := by
  rw [← braids_iff n hn k]
  constructor
  · rintro ⟨C, h1, h2⟩
    refine ⟨fun a b => C (a, 0) (b, 0), fun a b d => ?_, fun a b d => ?_⟩
    · obtain ⟨m, hm⟩ := h1 (a, 0) (b, 0) (d, 0)
      refine ⟨m, ?_⟩
      have hbd : ((b, (0 : M)) + (d, (0 : M))) = (b + d, 0) :=
        Prod.ext rfl (add_zero 0)
      unfold H1Gen splitPullback at hm
      rw [hbd] at hm
      exact hm
    · obtain ⟨m, hm⟩ := h2 (a, 0) (b, 0) (d, 0)
      refine ⟨m, ?_⟩
      have hab : ((a, (0 : M)) + (b, (0 : M))) = (a + b, 0) :=
        Prod.ext rfl (add_zero 0)
      unfold H2Gen splitPullback at hm
      rw [hab] at hm
      exact hm
  · rintro ⟨c, h1, h2⟩
    refine ⟨fun a b => c a.1 b.1, fun a b d => h1 a.1 b.1 d.1, fun a b d => h2 a.1 b.1 d.1⟩

/-- **Universal Split-Bulk Cohomology-Trivialization Equivalence (`∀ n > 0, ∀ AddZeroClass M`):**
`π₁^* w_k` trivializes modulo `ℤ` on `Fin n × M` **if and only if** `(n : ℤ) ∣ k`.
In particular, at `n ≥ 2, k = 1`, **no split direct product `ℤ/n × M` ever trivializes `w_1`**. -/
theorem split_bulk_trivial_iff {n : ℕ} (hn : 0 < n) (M : Type*) [AddZeroClass M] (k : ℤ) :
    CohomologousGen (fun _ _ _ => 0) (splitPullback n M k) ↔ (n : ℤ) ∣ k := by
  have hbase : CohomologousModInt (w (n := n) 0) (w (n := n) k) ↔ (n : ℤ) ∣ k := by
    simpa only [sub_zero] using cohomologous_w_iff_dvd hn 0 k
  rw [← hbase]
  have hw0 : (w (n := n) 0) = fun _ _ _ => 0 := by
    funext a b d; simp [w_eq]
  constructor
  · rintro ⟨B, hB⟩
    refine ⟨fun a b => B (a, 0) (b, 0), fun a b d => ?_⟩
    obtain ⟨m, hm⟩ := hB (a, 0) (b, 0) (d, 0)
    refine ⟨m, ?_⟩
    have hab : ((a, (0 : M)) + (b, (0 : M))) = (a + b, 0) := Prod.ext rfl (add_zero 0)
    have hbd : ((b, (0 : M)) + (d, (0 : M))) = (b + d, 0) := Prod.ext rfl (add_zero 0)
    unfold cobGen splitPullback at hm
    rw [hab, hbd] at hm
    rw [hw0]
    exact hm
  · rintro ⟨β, hβ⟩
    refine ⟨fun a b => β a.1 b.1, fun a b d => ?_⟩
    obtain ⟨m, hm⟩ := hβ a.1 b.1 d.1
    rw [hw0] at hm
    exact ⟨m, hm⟩

/-- Section-gauge-invariant 1-bit extension-carry probe separating split `ℤ/n × ℤ/n` (`false`)
from non-split cyclic `ℤ/(n²)` (`true`) for any chosen lift of `1 ∈ ℤ/n` (`n ≥ 2`). -/
theorem extension_carry_probe_gauge_invariant (n : ℕ) (hn : 2 ≤ n) :
    (∀ y : ZMod n, n • ((1 : ZMod n), y) = ((0 : ZMod n), (0 : ZMod n))) ∧
    (∀ x : ZMod (n * n), ZMod.val x % n = 1 →
      n • x ≠ (0 : ZMod (n * n))) := by
  have : NeZero n := ⟨by omega⟩
  have : NeZero (n * n) := ⟨Nat.mul_ne_zero (by omega) (by omega)⟩
  refine ⟨?_, ?_⟩
  · intro y
    have hfin : ∀ a : ZMod n, n • a = 0 := fun a => by
      rw [nsmul_eq_mul, CharP.cast_eq_zero, zero_mul]
    exact Prod.ext (hfin _) (hfin _)
  · intro x hx hzero
    have hval := congrArg ZMod.val hzero
    rw [nsmul_eq_mul, ZMod.val_mul, ZMod.val_natCast, ZMod.val_zero] at hval
    have hn_mod : n % (n * n) = n := Nat.mod_eq_of_lt (by nlinarith : n < n * n)
    rw [hn_mod] at hval
    let q : ℕ := ZMod.val x / n
    have hdiv : ZMod.val x = n * q + 1 := by
      have := Nat.mod_add_div (ZMod.val x) n
      dsimp [q]
      omega
    have hprod : n * ZMod.val x = (n * n) * q + n := by
      rw [hdiv]; ring
    rw [hprod, Nat.mul_add_mod, hn_mod] at hval
    omega

end SplitBulkImpossibility

/-! ## 3. Universal 5-Cocycle & Symbolic Künneth Slant-Shuffle Postnikov Lift (`Q₈ × C₂ × C₂`) -/

section PostnikovFiveCocycle

/-- Universal cup-product 5-cochain `Φ₅(g₁, g₂, g₃, g₄, g₅) = X g₁ ∧ X g₂ ∧ Y g₃ ∧ E₁ g₄ ∧ E₂ g₅`. -/
def cup5Bit {G : Type*} (X Y E₁ E₂ : G → Bool) (a b c d f : G) : Bool :=
  X a && X b && Y c && E₁ d && E₂ f

/-- 6-coboundary `(δ₆Φ)(a, b, c, d, f, m)` of a Boolean 5-cochain `Φ`. -/
def coboundary6Bit {G : Type*} (mul : G → G → G) (Φ : G → G → G → G → G → Bool)
    (a b c d f m : G) : Bool :=
  xor (Φ b c d f m)
    (xor (Φ (mul a b) c d f m)
      (xor (Φ a (mul b c) d f m)
        (xor (Φ a b (mul c d) f m)
          (xor (Φ a b c (mul d f) m)
            (xor (Φ a b c d (mul f m)) (Φ a b c d f))))))

/- 5-coboundary uses `Lane1.Forcing.coboundary5Bit`. -/

/-- **Universal 5-Cocycle Theorem (Zero Axioms):**
for **any** binary operation `mul : G → G → G` and four `𝔽₂`-homomorphisms `X, Y, E₁, E₂ : G → Bool`,
`cup5Bit X Y E₁ E₂` has identically zero 6-coboundary. -/
theorem universal_cup5_six_coboundary_eq_false {G : Type*} (mul : G → G → G)
    (X Y E₁ E₂ : G → Bool)
    (hX : ∀ a b, X (mul a b) = xor (X a) (X b))
    (hY : ∀ a b, Y (mul a b) = xor (Y a) (Y b))
    (hE₁ : ∀ a b, E₁ (mul a b) = xor (E₁ a) (E₁ b))
    (hE₂ : ∀ a b, E₂ (mul a b) = xor (E₂ a) (E₂ b))
    (a b c d f m : G) :
    coboundary6Bit mul (cup5Bit X Y E₁ E₂) a b c d f m = false := by
  unfold coboundary6Bit cup5Bit
  rw [hX a b, hX b c, hY c d, hE₁ d f, hE₂ f m]
  cases X a <;> cases X b <;> cases X c <;>
    cases Y c <;> cases Y d <;>
    cases E₁ d <;> cases E₁ f <;>
    cases E₂ f <;> cases E₂ m <;> rfl

/-- Product multiplication on `G × Bool`. -/
def mulProdBool {G : Type*} (mul : G → G → G) (x y : G × Bool) : G × Bool :=
  (mul x.1 y.1, xor x.2 y.2)

/-- Slant 3-cochain `(slant4to3 one Ψ)(a, b, c)` shuffling `e = (one, true)` across a 4-cochain `Ψ`. -/
def slant4to3 {G : Type*} (one : G) (Ψ : (G × Bool) → (G × Bool) → (G × Bool) → (G × Bool) → Bool)
    (a b c : G) : Bool :=
  let e : G × Bool := (one, true)
  xor (Ψ (a, false) (b, false) (c, false) e)
    (xor (Ψ (a, false) (b, false) e (c, false))
      (xor (Ψ (a, false) e (b, false) (c, false))
        (Ψ e (a, false) (b, false) (c, false))))

/-- 5-term Eilenberg–Zilber shuffle pairing of a 5-cochain `Φ` with `([g|h|k|l] ×_sh [e])`. -/
def shuffle5At {G : Type*} (one : G)
    (Φ : (G × Bool) → (G × Bool) → (G × Bool) → (G × Bool) → (G × Bool) → Bool)
    (g h k l : G) : Bool :=
  let e : G × Bool := (one, true)
  xor (Φ (g, false) (h, false) (k, false) (l, false) e)
    (xor (Φ (g, false) (h, false) (k, false) e (l, false))
      (xor (Φ (g, false) (h, false) e (k, false) (l, false))
        (xor (Φ (g, false) e (h, false) (k, false) (l, false))
          (Φ e (g, false) (h, false) (k, false) (l, false)))))

/-- **Symbolic 30-Term Eilenberg–Zilber Slant-Shuffle Identity:**
for **any** `(G, mul, one)` with `mul one x = x` and `mul x one = x` and **any** 4-cochain `Ψ`
on `G × Bool`, shuffling `e = (one, true)` across `δ₅ Ψ` equals `δ₄ (slant4to3 one Ψ)`. -/
theorem shuffle5At_coboundary5_eq_coboundary4_slant {G : Type*}
    (mul : G → G → G) (one : G)
    (hone_l : ∀ x : G, mul one x = x) (hone_r : ∀ x : G, mul x one = x)
    (Ψ : (G × Bool) → (G × Bool) → (G × Bool) → (G × Bool) → Bool)
    (g h k l : G) :
    shuffle5At one (coboundary5Bit (mulProdBool mul) Ψ) g h k l =
      coboundary4Bit mul (slant4to3 one Ψ) g h k l := by
  have hb2z_inj : ∀ u v : Bool, b2z u = b2z v → u = v := by
    intro u v; cases u <;> cases v <;> decide
  apply hb2z_inj
  unfold shuffle5At coboundary5Bit coboundary4Bit slant4to3 mulProdBool
  dsimp only
  simp only [hone_l, hone_r, Bool.xor_false, Bool.false_xor, b2z_xor]
  have h2 : (2 : ZMod 2) = 0 := by decide
  ring_nf
  simp [h2]

/-- **Universal Künneth Slant-Shuffle Non-Coboundary Lift (`H⁴(G, 𝔽₂) → H⁵(G × C₂, 𝔽₂)`):**
for **any** `(G, mul, one)` with `1 · x = x` and `x · 1 = x`, if a 4-cochain `φ` on `G` is **not**
a 3-cochain coboundary `δ₄ ψ`, then `(x₁, x₂, x₃, x₄, x₅) ↦ φ(x₁.1, x₂.1, x₃.1, x₄.1) && x₅.2`
is **not** a 4-cochain coboundary `δ₅ Ψ` on `G × Bool`. -/
theorem slant_five_cocycle_not_coboundary {G : Type*}
    (mul : G → G → G) (one : G)
    (hone_l : ∀ x : G, mul one x = x) (hone_r : ∀ x : G, mul x one = x)
    (φ : G → G → G → G → Bool)
    (hφ : ¬ ∃ ψ : G → G → G → Bool, ∀ g h k l : G, coboundary4Bit mul ψ g h k l = φ g h k l) :
    ¬ ∃ Ψ : (G × Bool) → (G × Bool) → (G × Bool) → (G × Bool) → Bool,
      ∀ a b c d f : G × Bool,
        coboundary5Bit (mulProdBool mul) Ψ a b c d f =
          (φ a.1 b.1 c.1 d.1 && f.2) := by
  rintro ⟨Ψ, hΨ⟩
  apply hφ
  refine ⟨slant4to3 one Ψ, fun g h k l => ?_⟩
  rw [← shuffle5At_coboundary5_eq_coboundary4_slant mul one hone_l hone_r Ψ g h k l]
  have heq : coboundary5Bit (mulProdBool mul) Ψ =
      fun a b c d f : G × Bool => (φ a.1 b.1 c.1 d.1 && f.2) := by
    funext a b c d f; exact hΨ a b c d f
  rw [heq]
  unfold shuffle5At
  dsimp only
  simp

/-- The 32-element Postnikov host group `G₃₂ = (Q₈ × C₂) × C₂`. -/
abbrev Q8xC2xC2 := Q8xC2 × Bool

def mulQ8xC2xC2 : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 :=
  mulProdBool mulQ8xC2

def oneQ8xC2 : Q8xC2 := (((false, false), false), false)

lemma mulQ8xC2_one_left (x : Q8xC2) : mulQ8xC2 oneQ8xC2 x = x := by
  revert x; decide

lemma mulQ8xC2_one_right (x : Q8xC2) : mulQ8xC2 x oneQ8xC2 = x := by
  revert x; decide

/-- The `C₇₆` Postnikov 5-cocycle `X ⌣ X ⌣ Y ⌣ E₁ ⌣ E₂` on `Q₈ × C₂ × C₂`. -/
def c76FiveCocycleBit (a b c d f : Q8xC2xC2) : Bool :=
  c76CocycleBit a.1 b.1 c.1 d.1 && f.2

/-- Computable 240-simplex (`48 × 5`) 5-cycle holonomy sensor on `Q₈ × C₂ × C₂`. -/
def cycle240FiveHolonomyZ2
    (Φ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool) : ZMod 2 :=
  ∑ r : Fin 48,
    let q := c76Quad48 r
    b2z (shuffle5At oneQ8xC2 Φ q.1 q.2.1 q.2.2.1 q.2.2.2)

def cycle240FiveHolonomyBit
    (Φ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool) : Bool :=
  decide (cycle240FiveHolonomyZ2 Φ = 1)

/-- **`Q₈ × C₂ × C₂` Postnikov 5-Cocycle Theorem (`2^1048576` 4-Cochains Ruled Out Without Tables):**
1. `c76FiveCocycleBit` satisfies the 6-cocycle identity across all `32⁶ = 1,073,741,824` 6-tuples,
2. `c76FiveCocycleBit` is **not** a 4-cochain coboundary `δ₅ Ψ` on `Q₈ × C₂ × C₂`,
3. `cycle240FiveHolonomyBit` vanishes on every 4-cochain coboundary `δ₅ Ψ`, evaluates to `true` on
   `c76FiveCocycleBit`, and is invariant under arbitrary `Φ ↦ Φ ⊕ δ₅ Ψ` gauge shifts. -/
theorem q8xC2xC2_five_cocycle_nontrivial :
    (∀ a b c d f m : Q8xC2xC2,
      coboundary6Bit mulQ8xC2xC2 c76FiveCocycleBit a b c d f m = false) ∧
    (¬ ∃ Ψ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool,
      ∀ a b c d f : Q8xC2xC2,
        coboundary5Bit mulQ8xC2xC2 Ψ a b c d f = c76FiveCocycleBit a b c d f) ∧
    (∀ Ψ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool,
      cycle240FiveHolonomyZ2 (coboundary5Bit mulQ8xC2xC2 Ψ) = 0) ∧
    cycle240FiveHolonomyBit c76FiveCocycleBit = true ∧
    (∀ (Φ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool)
       (Ψ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool),
      cycle240FiveHolonomyBit
        (fun a b c d f => xor (Φ a b c d f) (coboundary5Bit mulQ8xC2xC2 Ψ a b c d f)) =
        cycle240FiveHolonomyBit Φ) := by
  have hcob_zero : ∀ Ψ : Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Q8xC2xC2 → Bool,
      cycle240FiveHolonomyZ2 (coboundary5Bit mulQ8xC2xC2 Ψ) = 0 := by
    intro Ψ
    unfold cycle240FiveHolonomyZ2 mulQ8xC2xC2
    have hrew : ∀ r : Fin 48,
        let q := c76Quad48 r
        b2z (shuffle5At oneQ8xC2 (coboundary5Bit (mulProdBool mulQ8xC2) Ψ) q.1 q.2.1 q.2.2.1 q.2.2.2) =
          b2z (coboundary4Bit mulQ8xC2 (slant4to3 oneQ8xC2 Ψ) q.1 q.2.1 q.2.2.1 q.2.2.2) :=
      fun r => by
        dsimp only
        rw [shuffle5At_coboundary5_eq_coboundary4_slant mulQ8xC2 oneQ8xC2
          mulQ8xC2_one_left mulQ8xC2_one_right]
    simp_rw [hrew]
    exact cycle48HolonomyZ2_coboundary_eq_zero (slant4to3 oneQ8xC2 Ψ)
  have hc76_one : cycle240FiveHolonomyZ2 c76FiveCocycleBit = 1 := by
    unfold cycle240FiveHolonomyZ2 c76FiveCocycleBit shuffle5At
    dsimp only
    simp only [Bool.and_false, Bool.and_true, Bool.xor_false]
    exact cycle48HolonomyZ2_c76_eq_one
  refine ⟨?_, ?_, hcob_zero, ?_, ?_⟩
  · intro a b c d f m
    have hcup : c76FiveCocycleBit =
        cup5Bit (fun x : Q8xC2xC2 => charX x.1) (fun x => charY x.1)
          (fun x => charE x.1) (fun x => x.2) := by
      funext x1 x2 x3 x4 x5
      rfl
    rw [hcup]
    exact universal_cup5_six_coboundary_eq_false mulQ8xC2xC2
      (fun x => charX x.1) (fun x => charY x.1) (fun x => charE x.1) (fun x => x.2)
      (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl)
      a b c d f m
  · exact slant_five_cocycle_not_coboundary mulQ8xC2 oneQ8xC2
      mulQ8xC2_one_left mulQ8xC2_one_right c76CocycleBit q8xC2_c76_not_coboundary.1
  · unfold cycle240FiveHolonomyBit
    rw [hc76_one]
    rfl
  · intro Φ Ψ
    have hz : cycle240FiveHolonomyZ2
        (fun a b c d f => xor (Φ a b c d f) (coboundary5Bit mulQ8xC2xC2 Ψ a b c d f)) =
        cycle240FiveHolonomyZ2 Φ := by
      have hsplit : cycle240FiveHolonomyZ2
          (fun a b c d f => xor (Φ a b c d f) (coboundary5Bit mulQ8xC2xC2 Ψ a b c d f)) =
          cycle240FiveHolonomyZ2 Φ + cycle240FiveHolonomyZ2 (coboundary5Bit mulQ8xC2xC2 Ψ) := by
        unfold cycle240FiveHolonomyZ2 shuffle5At
        rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun r _ => ?_
        dsimp only
        simp only [b2z_xor]
        ring
      rw [hsplit, hcob_zero Ψ, add_zero]
    unfold cycle240FiveHolonomyBit
    rw [hz]

end PostnikovFiveCocycle

end Lane1.Rung3

#print axioms Lane1.Rung3.chiralProjN_evenY_collision
#print axioms Lane1.Rung3.chiralProjN_y0_trace_and_not_stabiliser
#print axioms Lane1.Rung3.bipodalProjN_single_cell_and_evenY_collision
#print axioms Lane1.Rung3.bipodalProjN_yz_trace_and_not_stabiliser
#print axioms Lane1.Rung3.split_bulk_braids_iff
#print axioms Lane1.Rung3.split_bulk_trivial_iff
#print axioms Lane1.Rung3.extension_carry_probe_gauge_invariant
#print axioms Lane1.Rung3.universal_cup5_six_coboundary_eq_false
#print axioms Lane1.Rung3.slant_five_cocycle_not_coboundary
#print axioms Lane1.Rung3.q8xC2xC2_five_cocycle_nontrivial
