import Lane1_ObeliskForcingAndRepairs

/-!
# Breakthrough Lane 1 · Rung-2 Obelisk Push: Higher-Rung Obstructions, Bulk Lifts & Non-Clifford Escape

Attacks all four surviving Rung-1 `Q4` higher-rung obstructions via a second full pass of the
four-question Obelisk Assumption-Stripping & Collision-Repair Algorithm:

1. **All-`N` Subsystem Purity, Multipartite `(N-1)`-Marginal GHZ Blindness & Stabiliser Pauli-Spectrum
   Rigidity (`lagrangian_cut_purity_eq`, `ghz_all_proper_marginals_collide`,
   `stabiliser_normProj_pauli_trace_trichotomy`):**
   - For every Lagrangian `L ≤ V n` and cut `A ⊆ Fin n` with cut rank `e = |A| - dim L_A`, the
     reduced states `ρ_A` and `ρ_{Aᶜ}` have exact purity `tr(ρ_A²) = tr(ρ_{Aᶜ}²) = (2 ^ e)⁻¹`.
   - For every `n ≥ 2`, the `n`-cell GHZ subspace `ghzSubmodule n` is `omega`-isotropic, and its
     global `X^⊗n` twist yields orthogonal states whose reduced density matrices **collide on all
     `2^n - 1` proper subsets `A ⊂neq Fin n` simultaneously**.
   - Every normalized stabiliser projector `normProj S` on any `L ≤ V n` has Pauli expectations
     `tr(normProj S * pauliWord n v) ∈ {0, 1, -1}`.
2. **Non-Clifford Chiral Hypergraph Escape (`chiralHypergraphProj`, `chiralHypergraph_pure`,
   `chiralHypergraph_not_stabiliser`, `chiralHypergraph_evenY_collision`):**
   - The conjugate 3-cell chiral hypergraph projectors `ρ_±` (`(±i)^(x₀ ∧ x₁ ∧ x₂)`) are pure
     Hermitian rank-1 projectors (`ρ² = ρ`, `tr ρ = 1`) with `tr(ρ_± * (Y ⊗ I ⊗ I)) = ±1/4`,
     escaping `{0, 1, -1}` and proving **no `SignedStabiliser 3 L` can realize `ρ_±`**, while
     colliding identically across all 36 even-`Y` (real / CSS) Pauli words.
3. **Complete `H³(ℤ/n, ℚ/ℤ) ≅ ℤ/n` Surjectivity & Cyclic Bulk-Extension Anomaly-Cancellation Iff
   (`three_cocycle_cohomologous_to_w`, `pullback_w_cohomologous_m_sq`, `pullback_w_trivial_iff`,
   `pullback_w_braids_iff`):**
   - Every 3-cocycle modulo `ℤ` on `ℤ/n` is cohomologous to some `w k`.
   - Pulling back `w k` along `π : ℤ/(m·n) ↠ ℤ/n` yields class `[w (m² · k)]` on `ℤ/(m·n)`:
     trivializing iff `n ∣ m · k` (minimum cyclic bulk `ℤ/(n²)` at `k = 1`, e.g. `ℤ/9` for `ℤ/3`),
     and possessing a braiding iff `n ∣ 2 · m · k` (`N = n²` for odd `n`, `N = n²/2` for even `n`).
4. **`D₈ × C₂` vs `Q₈ × C₂` `C₇₆` 4-Cohomology Dichotomy (`d8xC2_c76_is_coboundary`,
   `q8xC2_c76_not_coboundary`, `cycle48Holonomy_gauge_invariant`):**
   - Point evaluation `c76CocycleBit gi gi gj ge = true` and 5-cocycle validity hold on **both**
     `D₈ × C₂` and `Q₈ × C₂`, yet `c76CocycleBit` is an exact 3-cochain coboundary `δ(X ⌣ S ⌣ E)`
     on `D₈ × C₂` (`65,536` quadruples, zero Lean axioms) and **not** a 3-cochain coboundary on
     `Q₈ × C₂` across all `2^4096` unnormalized 3-cochains `ψ`, witnessed by a 48-simplex shuffle
     4-cycle whose 240 boundary triples cancel via an explicit fixed-point-free involution.
-/

set_option autoImplicit false

namespace Lane1.Rung2

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open Lane1.Forcing

noncomputable section

/-! ## 1. All-`N` Subsystem Purity, Multipartite Proper-Marginal GHZ Blindness & Pauli Rigidity -/

/-- **All-`N` Lagrangian Subsystem Purity Theorem:**
for any Lagrangian `L ≤ V n` (`dim L = n`), `S : SignedStabiliser n L`, and cut `A ⊆ Fin n`,
let `e = |A| - dim(L ⊓ U_A)`. Both reduced density matrices `ρ_A = Tr_{Aᶜ}(P_S)` and
`ρ_{Aᶜ} = Tr_A(P_S)` have exact purity `tr(ρ_A²) = tr(ρ_{Aᶜ}²) = ((2 : ℂ) ^ e)⁻¹`. -/
theorem lagrangian_cut_purity_eq {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : Module.finrank (ZMod 2) L = n)
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)] :
    let e := A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n))
    let ρA := partialTrace n A (proj S.rep)
    let ρAc := partialTrace n Aᶜ (proj S.rep)
    (ρA * ρA).trace = ((2 : ℂ) ^ e)⁻¹ ∧
      (ρAc * ρAc).trace = ((2 : ℂ) ^ e)⁻¹ := by
  intro e ρA ρAc
  have hcardL : (Fintype.card L : ℂ) = (2 : ℂ) ^ n := by
    rw [zmod2_card_pow_finrank (W := L), hdim, Nat.cast_pow, Nat.cast_ofNat]
  have hcut := stabiliser_cut_ranks_eq hiso hdim S A
  have hpurity : ∀ (B : Finset (Fin n)) [Fintype (subGroupOn L B)],
      (proj (subRepOn S B)).trace = (2 : ℂ) ^ e →
      (partialTrace n B (proj S.rep) * partialTrace n B (proj S.rep)).trace = ((2 : ℂ) ^ e)⁻¹ := by
    intro B _ htrB
    have hred := stabiliser_reduced_proj S B
    let c : ℂ := (((2 : ℂ) ^ (Bᶜ).card) * (Fintype.card (subGroupOn L B) : ℂ) /
      (Fintype.card L : ℂ))
    have hc_tr : c * (proj (subRepOn S B)).trace = 1 := by
      dsimp [c]
      rw [hred.2.2, hcardL]
      have hLA : (Fintype.card (subGroupOn L B) : ℂ) ≠ 0 :=
        Nat.cast_ne_zero.mpr Fintype.card_ne_zero
      have h2n : (2 : ℂ) ^ n ≠ 0 := pow_ne_zero n two_ne_zero
      have hsum : (Bᶜ).card + B.card = n := by
        rw [add_comm, Finset.card_add_card_compl B, Fintype.card_fin]
      field_simp [hLA, h2n]
      rw [← pow_add, hsum]
    have hce : (((2 : ℂ) ^ (Bᶜ).card) * (Fintype.card (subGroupOn L B) : ℂ) /
        (Fintype.card L : ℂ)) = ((2 : ℂ) ^ e)⁻¹ := by
      rw [htrB] at hc_tr
      exact eq_inv_of_mul_eq_one_left hc_tr
    change (partialTrace n B (proj S.rep) * partialTrace n B (proj S.rep)).trace = _
    rw [hred.1, Matrix.smul_mul, Matrix.mul_smul, smul_smul, hred.2.1, Matrix.trace_smul,
      smul_eq_mul, mul_assoc]
    change c * (c * (proj (subRepOn S B)).trace) = ((2 : ℂ) ^ e)⁻¹
    rw [hc_tr, mul_one]
    exact hce
  refine ⟨hpurity A hcut.2.2.2, ?_⟩
  have htrAc : (proj (subRepOn S Aᶜ)).trace = (2 : ℂ) ^ e :=
    hcut.2.2.1.symm.trans hcut.2.2.2
  exact hpurity Aᶜ htrAc

/-- The `n`-cell GHZ stabiliser subspace `{v ∈ V n | (∀ i j, (v i).1 = (v j).1) ∧ ∑ i, (v i).2 = 0}`. -/
def ghzSubmodule (n : ℕ) : Submodule (ZMod 2) (V n) where
  carrier := {v : V n | (∀ i j : Fin n, (v i).1 = (v j).1) ∧ (∑ i : Fin n, (v i).2) = 0}
  add_mem' {v w} hv hw := by
    refine ⟨fun i j => ?_, ?_⟩
    · change (v i).1 + (w i).1 = (v j).1 + (w j).1
      rw [hv.1 i j, hw.1 i j]
    · change (∑ i : Fin n, ((v i).2 + (w i).2)) = 0
      rw [Finset.sum_add_distrib, hv.2, hw.2, add_zero]
  zero_mem' := ⟨fun _ _ => rfl, by simp⟩
  smul_mem' c {v} hv := by
    refine ⟨fun i j => ?_, ?_⟩
    · change c • (v i).1 = c • (v j).1
      rw [hv.1 i j]
    · change (∑ i : Fin n, c • (v i).2) = 0
      rw [← Finset.smul_sum, hv.2, smul_zero]

instance ghzSubmoduleDecidable (n : ℕ) : DecidablePred (· ∈ ghzSubmodule n) :=
  fun v => inferInstanceAs
    (Decidable ((∀ i j : Fin n, (v i).1 = (v j).1) ∧ (∑ i : Fin n, (v i).2) = 0))

theorem ghzSubmodule_isotropic (n : ℕ) :
    ∀ v ∈ ghzSubmodule n, ∀ w ∈ ghzSubmodule n, omega n v w = 0 := by
  intro v hv w hw
  by_cases hn0 : n = 0
  · subst hn0
    rw [omega_apply]
    simp
  · let i₀ : Fin n := ⟨0, Nat.pos_of_ne_zero hn0⟩
    rw [omega_apply]
    have hrew : ∀ i : Fin n,
        (v i).1 * (w i).2 + (v i).2 * (w i).1 =
          (v i₀).1 * (w i).2 + (v i).2 * (w i₀).1 := fun i => by
      rw [hv.1 i i₀, hw.1 i i₀]
    simp_rw [hrew, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul, hw.2, hv.2,
      mul_zero, zero_mul, add_zero]

/-- Global `X^⊗n` parity character on `ghzSubmodule n` (`n ≥ 2`). -/
def ghzXChar {n : ℕ} (hn : 2 ≤ n) : ghzSubmodule n →ₗ[ZMod 2] ZMod 2 where
  toFun x := (x.1 ⟨0, by omega⟩).1
  map_add' _ _ := rfl
  map_smul' c x := by simp

/-- Global `X^⊗n` generator in `ghzSubmodule n`. -/
def ghzAllX (n : ℕ) : ghzSubmodule n :=
  ⟨fun _ => (1, 0), ⟨fun _ _ => rfl, by simp⟩⟩

/-- **All-`N` Multipartite `(N-1)`-Marginal GHZ Collision Theorem (`n ≥ 2`):**
the untwisted and `ghzXChar`-twisted GHZ projectors are mutually orthogonal global states, yet
their reduced density matrices **coincide on every proper subset `A ≠ Finset.univ`** (`2^n - 1`
proper marginals, including all `(n-1)`-cell reduced states). -/
theorem ghz_all_proper_marginals_collide {n : ℕ} (hn : 2 ≤ n) :
    ∃ S₀ : SignedStabiliser n (ghzSubmodule n),
      proj S₀.rep * proj (twistSignedStabiliser S₀ (ghzXChar hn)).rep = 0 ∧
      ∀ (A : Finset (Fin n)), A ≠ Finset.univ →
        partialTrace n A (proj S₀.rep) =
          partialTrace n A (proj (twistSignedStabiliser S₀ (ghzXChar hn)).rep) := by
  classical
  obtain ⟨S₀⟩ := isotropic_nonempty_signedStabiliser (ghzSubmodule_isotropic n)
  refine ⟨S₀, ?_, ?_⟩
  · apply proj_mul_proj_eq_zero_of_sign_ne
    intro hsign
    have heq : (0 : ghzSubmodule n →ₗ[ZMod 2] ZMod 2) = ghzXChar hn := by
      have hs0 : (twistSignedStabiliser S₀ 0).sign = S₀.sign := by
        funext x
        simp [twistSignedStabiliser]
      rw [← hs0] at hsign
      exact (twistSignedStabiliser_sign_eq_iff S₀ 0 (ghzXChar hn)).mp hsign
    have hval := congrArg (fun φ : ghzSubmodule n →ₗ[ZMod 2] ZMod 2 => φ (ghzAllX n)) heq
    simp [ghzXChar, ghzAllX] at hval
  · intro A hA
    have hS0 : proj S₀.rep = proj (twistSignedStabiliser S₀ 0).rep := by
      have hrep : (twistSignedStabiliser S₀ 0).rep = S₀.rep := by
        ext g
        simp [twistSignedStabiliser]
      rw [hrep]
    rw [hS0, partialTrace_twist_eq_iff]
    have hex : ∃ j₀ : Fin n, j₀ ∉ A := by
      by_contra hall
      apply hA
      ext j
      simp only [Finset.mem_univ, iff_true]
      by_contra hj
      exact hall ⟨j, hj⟩
    obtain ⟨j₀, hj₀⟩ := hex
    intro x hxA
    have hxj : x.1 j₀ = 0 := hxA j₀ hj₀
    have hx0 : (x.1 ⟨0, by omega⟩).1 = 0 := by
      rw [x.2.1 ⟨0, by omega⟩ j₀, hxj]
      rfl
    change (0 : ZMod 2) = (x.1 ⟨0, by omega⟩).1
    exact hx0.symm

/-- Trace-1 normalized stabiliser state `(|L| / 2^n) • proj S.rep`. -/
def normProj {n : ℕ} {L : Submodule (ZMod 2) (V n)} [Fintype L]
    (S : SignedStabiliser n L) : Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  (((Fintype.card L : ℂ) / ((2 : ℂ) ^ n))) • proj S.rep

lemma pair_zmod2_add_eq_zero_iff (p q : ZMod 2 × ZMod 2) : p + q = 0 ↔ p = q := by
  revert p q; decide

lemma v_add_eq_zero_iff {n : ℕ} (u v : V n) : u + v = 0 ↔ u = v :=
  ⟨fun h => funext fun i => (pair_zmod2_add_eq_zero_iff (u i) (v i)).mp (congrFun h i),
   fun h => by subst h; funext i; exact (pair_zmod2_add_eq_zero_iff (u i) (u i)).mpr rfl⟩

/-- **Universal Stabiliser Pauli-Spectrum Rigidity (all `n : ℕ`, all `L ≤ V n`):**
for every signed stabiliser `S` and every Pauli word `v ∈ V n`, the Pauli expectation
`tr(normProj S * pauliWord n v)` takes values exclusively in `{0, 1, -1}`. -/
theorem stabiliser_normProj_pauli_trace_trichotomy {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) (v : V n) :
    let t := (normProj S * pauliWord n v).trace
    t = 0 ∨ t = 1 ∨ t = -1 := by
  classical
  intro t
  have hcardL : (Fintype.card (Multiplicative L) : ℂ) = (Fintype.card L : ℂ) := by
    exact_mod_cast Fintype.card_congr Multiplicative.toAdd
  have hL_ne : (Fintype.card L : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  have h2n_ne : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
  have ht_sum : t = ((2 : ℂ) ^ n)⁻¹ *
      ∑ g : Multiplicative L, (S.rep g * pauliWord n v).trace := by
    dsimp [t, normProj, proj]
    rw [smul_smul, hcardL]
    have hscale : ((Fintype.card L : ℂ) / (2 : ℂ) ^ n) * ((Fintype.card L : ℂ))⁻¹ =
        ((2 : ℂ) ^ n)⁻¹ := by
      field_simp [hL_ne, h2n_ne]
    rw [hscale, Matrix.smul_mul, Matrix.trace_smul, Matrix.sum_mul, trace_sum, smul_eq_mul]
  have hterm : ∀ g : Multiplicative L,
      (S.rep g * pauliWord n v).trace =
        if (Multiplicative.toAdd g).1 = v then S.sign (Multiplicative.toAdd g) * (2 : ℂ) ^ n
        else 0 := by
    intro g
    rw [S.rep_eq, Matrix.smul_mul, Matrix.trace_smul, smul_eq_mul]
    by_cases hgv : (Multiplicative.toAdd g).1 = v
    · simp only [hgv, ↓reduceIte]
      rw [pauliWord_sq]
      simp [Matrix.trace_one, Fintype.card_pi]
    · simp only [hgv, ↓reduceIte]
      rw [pauliWord_mul, Matrix.trace_smul,
        pauliWord_trace_eq_zero (fun h0 => hgv ((v_add_eq_zero_iff _ _).mp h0)),
        smul_zero, mul_zero]
  by_cases hv : v ∈ L
  · right
    let g₀ : Multiplicative L := Multiplicative.ofAdd ⟨v, hv⟩
    have hsingle : (∑ g : Multiplicative L, (S.rep g * pauliWord n v).trace) =
        S.sign ⟨v, hv⟩ * (2 : ℂ) ^ n := by
      rw [Finset.sum_eq_single g₀]
      · rw [hterm g₀]
        simp [g₀]
      · intro g _ hne
        rw [hterm g]
        have hval_ne : (Multiplicative.toAdd g).1 ≠ v := by
          intro heq
          apply hne
          exact Multiplicative.toAdd.injective (Subtype.ext heq)
        simp [hval_ne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ g₀))
    have ht_eq : t = S.sign ⟨v, hv⟩ := by
      rw [ht_sum, hsingle]
      field_simp [h2n_ne]
    rw [ht_eq]
    exact SignedStabiliser.sign_eq_one_or_neg_one S ⟨v, hv⟩
  · left
    have hzero : (∑ g : Multiplicative L, (S.rep g * pauliWord n v).trace) = 0 := by
      refine Finset.sum_eq_zero fun g _ => ?_
      rw [hterm g]
      have hne : (Multiplicative.toAdd g).1 ≠ v := fun heq =>
        hv (heq ▸ (Multiplicative.toAdd g).2)
      simp [hne]
    rw [ht_sum, hzero, mul_zero]

/-! ## 2. Non-Clifford Chiral Hypergraph Escape, 36-Word CSS Collision & Chiral `Y` Witness -/

def cubicBit (x : Fin 3 → Bool) : Bool :=
  x 0 && x 1 && x 2

def chiralVec (s : Bool) (x : Fin 3 → Bool) : ℂ :=
  if cubicBit x then (if s then Complex.I else -Complex.I) else 1

lemma star_mul_chiralVec (s : Bool) (x : Fin 3 → Bool) :
    star (chiralVec s x) * chiralVec s x = 1 := by
  unfold chiralVec
  cases cubicBit x <;> cases s <;> simp

lemma mul_star_chiralVec (s : Bool) (x : Fin 3 → Bool) :
    chiralVec s x * star (chiralVec s x) = 1 := by
  rw [mul_comm]
  exact star_mul_chiralVec s x

lemma chiralVec_false_eq_star_true (x : Fin 3 → Bool) :
    chiralVec false x = star (chiralVec true x) := by
  unfold chiralVec
  cases cubicBit x <;> simp

/-- Rank-1 pure density matrix of the conjugate 3-cell chiral hypergraph states `s ∈ {false, true}`. -/
def chiralHypergraphProj (s : Bool) : Matrix (Fin 3 → Bool) (Fin 3 → Bool) ℂ :=
  Matrix.of fun x y => ((1 : ℂ) / 8) * (chiralVec s x * star (chiralVec s y))

theorem chiralHypergraph_pure (s : Bool) :
    (chiralHypergraphProj s).IsHermitian ∧
    chiralHypergraphProj s * chiralHypergraphProj s = chiralHypergraphProj s ∧
    (chiralHypergraphProj s).trace = 1 := by
  have hcard8 : (Fintype.card (Fin 3 → Bool) : ℂ) = 8 := by
    simp [Fintype.card_pi]
  refine ⟨?_, ?_, ?_⟩
  · ext x y
    simp only [conjTranspose_apply, chiralHypergraphProj, of_apply, star_mul', star_div₀,
      star_one, star_ofNat, star_star]
    ring
  · ext x y
    simp only [Matrix.mul_apply, chiralHypergraphProj, of_apply]
    calc ∑ z : Fin 3 → Bool,
          ((1 : ℂ) / 8 * (chiralVec s x * star (chiralVec s z))) *
            ((1 : ℂ) / 8 * (chiralVec s z * star (chiralVec s y)))
        = ∑ z : Fin 3 → Bool,
            (((1 : ℂ) / 64) * (chiralVec s x * star (chiralVec s y))) *
              (star (chiralVec s z) * chiralVec s z) := by
            refine Finset.sum_congr rfl fun z _ => by ring
      _ = ∑ _z : Fin 3 → Bool, (((1 : ℂ) / 64) * (chiralVec s x * star (chiralVec s y))) := by
            refine Finset.sum_congr rfl fun z _ => by rw [star_mul_chiralVec, mul_one]
      _ = ((1 : ℂ) / 8) * (chiralVec s x * star (chiralVec s y)) := by
            rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard8]
            ring
  · simp only [Matrix.trace, Matrix.diag_apply, chiralHypergraphProj, of_apply,
      mul_star_chiralVec, mul_one, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, hcard8]
    norm_num

/-- Number of `Y = (1, 1)` tensor factors in `v ∈ V n`. -/
def yCount {n : ℕ} (v : V n) : ℕ :=
  (Finset.univ.filter (fun i : Fin n => v i = (1, 1))).card

lemma star_pauli1Entry_eq_sign (p : ZMod 2 × ZMod 2) (b1 b2 : Bool) :
    star (pauli1Entry p b1 b2) = (if p = (1, 1) then (-1 : ℂ) else 1) * pauli1Entry p b1 b2 := by
  rcases p with ⟨a, b⟩
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    cases b1 <;> cases b2 <;> simp [pauli1Entry]

lemma star_pauliWord_entry {n : ℕ} (v : V n) (x y : Fin n → Bool) :
    star (pauliWord n v x y) = ((-1 : ℂ) ^ yCount v) * pauliWord n v x y := by
  change (starRingEnd ℂ) (pauliWord n v x y) = _
  rw [pauliWord_apply, map_prod]
  have hterm : ∀ i : Fin n,
      (starRingEnd ℂ) (pauli1Entry (v i) (x i) (y i)) =
        (if v i = (1, 1) then (-1 : ℂ) else 1) * pauli1Entry (v i) (x i) (y i) :=
    fun i => star_pauli1Entry_eq_sign (v i) (x i) (y i)
  simp_rw [hterm]
  rw [Finset.prod_mul_distrib]
  congr 1
  rw [Finset.prod_ite, Finset.prod_const, Finset.prod_const_one, mul_one]
  rfl

/-- **All-Even-`Y` (36-Word CSS / Real Pauli) Collision Theorem:**
for every 3-cell Pauli word `v ∈ V 3` with `yCount v % 2 = 0` (all 36 real / CSS Pauli words),
`chiralHypergraphProj false` and `chiralHypergraphProj true` have identical Pauli expectation. -/
theorem chiralHypergraph_evenY_collision (v : V 3) (heven : yCount v % 2 = 0) :
    (chiralHypergraphProj false * pauliWord 3 v).trace =
      (chiralHypergraphProj true * pauliWord 3 v).trace := by
  have hpow : ((-1 : ℂ) ^ yCount v) = 1 := by
    have hsplit : yCount v = 2 * (yCount v / 2) := by omega
    rw [hsplit, pow_mul, neg_one_sq, one_pow]
  have hreal : ∀ x y : Fin 3 → Bool, star (pauliWord 3 v x y) = pauliWord 3 v x y := by
    intro x y
    rw [star_pauliWord_entry, hpow, one_mul]
  have hsym : ∀ x y : Fin 3 → Bool, pauliWord 3 v y x = pauliWord 3 v x y := by
    intro x y
    have hherm := congrFun (congrFun (pauliWord_isHermitian 3 v).eq x) y
    simp only [conjTranspose_apply] at hherm
    rw [← hherm, hreal y x]
  have hconj_rho : ∀ x y : Fin 3 → Bool,
      chiralHypergraphProj false x y = chiralHypergraphProj true y x := by
    intro x y
    simp only [chiralHypergraphProj, of_apply, chiralVec_false_eq_star_true, star_star]
    ring
  simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun y _ => Finset.sum_congr rfl fun x _ => ?_
  rw [hconj_rho x y, hsym x y]

/-- Single-cell chiral probe `Y ⊗ I ⊗ I` on 3 cells. -/
def vY0 : V 3 := ![(1, 1), (0, 0), (0, 0)]

def boolTripleEquivFin3 : (Bool × Bool × Bool) ≃ (Fin 3 → Bool) where
  toFun t := ![t.1, t.2.1, t.2.2]
  invFun f := (f 0, f 1, f 2)
  left_inv t := by rcases t with ⟨a, b, c⟩; rfl
  right_inv f := by
    funext i
    fin_cases i <;> rfl

/-- **Exact Chiral `Y ⊗ I ⊗ I` Expectation (`±1/4`) & Provable Non-Stabiliser Escape:**
`tr(ρ_false * (Y ⊗ I ⊗ I)) = -1/4` and `tr(ρ_true * (Y ⊗ I ⊗ I)) = +1/4`, which escape
`{0, 1, -1}` and prove that **no `SignedStabiliser 3 L` on any `L ≤ V 3` can equal `ρ_s`**. -/
theorem chiralHypergraph_y0_trace_and_not_stabiliser :
    (chiralHypergraphProj false * pauliWord 3 vY0).trace = -((1 : ℂ) / 4) ∧
    (chiralHypergraphProj true * pauliWord 3 vY0).trace = (1 : ℂ) / 4 ∧
    ∀ (s : Bool) (L : Submodule (ZMod 2) (V 3)) [Fintype L] (S : SignedStabiliser 3 L),
      chiralHypergraphProj s ≠ normProj S := by
  have eval_trace : ∀ s : Bool,
      (chiralHypergraphProj s * pauliWord 3 vY0).trace =
        if s then (1 : ℂ) / 4 else -((1 : ℂ) / 4) := by
    intro s
    simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply]
    rw [← Equiv.sum_comp boolTripleEquivFin3]
    simp_rw [← Equiv.sum_comp boolTripleEquivFin3]
    simp only [Fintype.sum_prod_type, Fintype.sum_bool, boolTripleEquivFin3, Equiv.coe_fn_mk,
      chiralHypergraphProj, of_apply, chiralVec, cubicBit, pauliWord_apply, Fin.prod_univ_three,
      vY0, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons, Matrix.cons_val_two,
      Matrix.tail_cons, pauli1Entry]
    cases s <;> simp <;> ring_nf <;> simp [Complex.I_sq] <;> norm_num
  have hf := eval_trace false
  have ht := eval_trace true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hf, ht, ?_⟩
  intro s L _ S heq
  have htri := stabiliser_normProj_pauli_trace_trichotomy S vY0
  dsimp only at htri
  rw [← heq] at htri
  cases s
  · rw [hf] at htri
    rcases htri with h | h | h <;> norm_num at h
  · rw [ht] at htri
    rcases htri with h | h | h <;> norm_num at h

end

/-! ## 3. Complete `H³(ℤ/n, ℚ/ℤ) ≅ ℤ/n` Surjectivity & Cyclic Bulk-Lift Pullback Theorems -/

section CyclicBulkPullback

open HexagonCohomology

theorem cohomologousModInt_refl {n : ℕ} (ω : Fin n → Fin n → Fin n → ℚ) :
    CohomologousModInt ω ω :=
  ⟨fun _ _ => 0, fun _ _ _ => ⟨0, by simp [cob]⟩⟩

theorem cohomologousModInt_symm {n : ℕ} {ω₁ ω₂ : Fin n → Fin n → Fin n → ℚ}
    (h : CohomologousModInt ω₁ ω₂) : CohomologousModInt ω₂ ω₁ := by
  rcases h with ⟨β, hβ⟩
  refine ⟨fun a b => -β a b, fun a b c => ?_⟩
  obtain ⟨m, hm⟩ := hβ a b c
  refine ⟨-m, ?_⟩
  unfold cob at hm ⊢
  push_cast
  linear_combination -hm

theorem cohomologousModInt_trans {n : ℕ} {ω₁ ω₂ ω₃ : Fin n → Fin n → Fin n → ℚ}
    (h₁₂ : CohomologousModInt ω₁ ω₂) (h₂₃ : CohomologousModInt ω₂ ω₃) :
    CohomologousModInt ω₁ ω₃ := by
  rcases h₁₂ with ⟨β₁, hβ₁⟩
  rcases h₂₃ with ⟨β₂, hβ₂⟩
  refine ⟨fun a b => β₁ a b + β₂ a b, fun a b c => ?_⟩
  obtain ⟨m₁, hm₁⟩ := hβ₁ a b c
  obtain ⟨m₂, hm₂⟩ := hβ₂ a b c
  refine ⟨m₁ + m₂, ?_⟩
  unfold cob at hm₁ hm₂ ⊢
  push_cast
  linear_combination hm₁ + hm₂

/-- `x mod n` in `Fin n`. -/
def finMod (n : ℕ) (hn : 0 < n) (x : ℕ) : Fin n :=
  ⟨x % n, Nat.mod_lt _ hn⟩

lemma finMod_add {n : ℕ} (hn : 0 < n) (x y : ℕ) :
    finMod n hn x + finMod n hn y = finMod n hn (x + y) :=
  Fin.ext (by simp [finMod, Fin.val_add, Nat.add_mod])

lemma finMod_add_n {n : ℕ} (hn : 0 < n) (x : ℕ) :
    finMod n hn (x + n) = finMod n hn x :=
  Fin.ext (by simp [finMod])

lemma finMod_n {n : ℕ} (hn : 0 < n) :
    finMod n hn n = finMod n hn 0 :=
  Fin.ext (by simp [finMod])

lemma finMod_val {n : ℕ} (hn : 0 < n) (a : Fin n) :
    finMod n hn a.val = a :=
  Fin.ext (by simp [finMod, Nat.mod_eq_of_lt a.isLt])

lemma finMod_add_fin {n : ℕ} (hn : 0 < n) (x : ℕ) (b : Fin n) :
    finMod n hn x + b = finMod n hn (x + b.val) :=
  Fin.ext (by simp [finMod, Fin.val_add, Nat.mod_add_mod])

/-- Partial prefix sum `∑_{y < x} ω(1 mod n, y mod n, c)`. -/
def rowSum {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ) : ℕ → Fin n → ℚ
  | 0, _ => 0
  | x + 1, c => rowSum hn ω x c + ω (finMod n hn 1) (finMod n hn x) c

lemma rowSum_period {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (x : ℕ) (c : Fin n) :
    rowSum hn ω (x + n) c = rowSum hn ω x c + rowSum hn ω n c := by
  induction x with
  | zero => simp [rowSum]
  | succ x ih =>
    rw [show x + 1 + n = (x + n) + 1 by omega]
    simp only [rowSum, ih, finMod_add_n]
    ring

lemma rowSum_period_mul {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (x q : ℕ) (c : Fin n) :
    rowSum hn ω (x + n * q) c = rowSum hn ω x c + (q : ℚ) * rowSum hn ω n c := by
  induction q with
  | zero => simp
  | succ q ih =>
    rw [show x + n * (q + 1) = (x + n * q) + n by rw [Nat.mul_succ]; omega,
      rowSum_period, ih]
    push_cast
    ring

lemma cocycle_row_nat {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m)
    (a : ℕ) (b c : Fin n) : ∃ m : ℤ,
    ω (finMod n hn a) b c = ω (finMod n hn 0) b c + rowSum hn ω (a + b.val) c -
      rowSum hn ω b.val c - rowSum hn ω a (b + c) + rowSum hn ω a b + m := by
  induction a with
  | zero => exact ⟨0, by simp [rowSum]⟩
  | succ a ih =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨m', hm'⟩ := hω (finMod n hn 1) (finMod n hn a) b c
    rw [finMod_add, finMod_add_fin, Nat.add_comm 1 a] at hm'
    rw [show a + 1 + b.val = (a + b.val) + 1 by omega]
    simp only [rowSum]
    refine ⟨m - m', ?_⟩
    push_cast
    linear_combination hm - hm'

lemma cocycle_row_fin {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m)
    (a b c : Fin n) : ∃ m : ℤ,
    ω a b c = ω (finMod n hn 0) b c + rowSum hn ω (a + b).val c +
      (((a.val + b.val) / n : ℕ) : ℚ) * rowSum hn ω n c -
      rowSum hn ω b.val c - rowSum hn ω a.val (b + c) + rowSum hn ω a.val b + m := by
  obtain ⟨m, hm⟩ := cocycle_row_nat hn ω hω a.val b c
  rw [finMod_val] at hm
  have hs : rowSum hn ω (a.val + b.val) c =
      rowSum hn ω (a + b).val c + (((a.val + b.val) / n : ℕ) : ℚ) * rowSum hn ω n c := by
    rw [Fin.val_add, ← rowSum_period_mul, Nat.mod_add_div]
  refine ⟨m, ?_⟩
  rw [hm, hs]
  ring

lemma rowTotal_add {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m)
    (b c : Fin n) : ∃ m : ℤ,
    rowSum hn ω n (b + c) = rowSum hn ω n b + rowSum hn ω n c + m := by
  obtain ⟨m, hm⟩ := cocycle_row_nat hn ω hω n b c
  rw [finMod_n, Nat.add_comm n b.val, rowSum_period] at hm
  exact ⟨m, by linear_combination hm⟩

lemma rowTotal_mul {n : ℕ} (hn : 0 < n) (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m)
    (j : ℕ) : ∃ m : ℤ,
    rowSum hn ω n (finMod n hn j) = (j : ℚ) * rowSum hn ω n (finMod n hn 1) + m := by
  induction j with
  | zero =>
    obtain ⟨m, hm⟩ := rowTotal_add hn ω hω (finMod n hn 0) (finMod n hn 0)
    rw [finMod_add] at hm
    refine ⟨-m, ?_⟩
    push_cast
    linear_combination -hm
  | succ j ih =>
    obtain ⟨m, hm⟩ := ih
    obtain ⟨m', hm'⟩ := rowTotal_add hn ω hω (finMod n hn j) (finMod n hn 1)
    rw [finMod_add] at hm'
    refine ⟨m + m', ?_⟩
    push_cast
    linear_combination hm + hm'

/-- Explicit coboundary identification for any 3-cocycle `ω` whose row total `n · F(1) = M`. -/
theorem three_cocycle_cohomologous_of_rowTotal {n : ℕ} (hn : 0 < n)
    (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m)
    (M : ℤ) (hM : (n : ℚ) * rowSum hn ω n (finMod n hn 1) = M) :
    CohomologousModInt (w (-M)) ω := by
  have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
  refine ⟨fun a b => -rowSum hn ω a.val b + ω (finMod n hn 0) (finMod n hn 0) b +
    rowSum hn ω n (finMod n hn 1) * (a.val : ℚ) * (b.val : ℚ) / (n : ℚ), ?_⟩
  intro a b c
  obtain ⟨m1, h1⟩ := cocycle_row_fin hn ω hω a b c
  obtain ⟨m2, h2⟩ := hω (finMod n hn 0) (finMod n hn 0) b c
  have ez : finMod n hn 0 + finMod n hn 0 = finMod n hn 0 := finMod_add hn 0 0
  have eb : finMod n hn 0 + b = b := by rw [finMod_add_fin, Nat.zero_add, finMod_val]
  rw [ez, eb] at h2
  obtain ⟨m3, h3⟩ := rowTotal_mul hn ω hω c.val
  rw [finMod_val] at h3
  refine ⟨m1 + m2 + ((Q n a.val b.val : ℕ) : ℤ) * m3, ?_⟩
  have hab_nat : (a + b).val + n * Q n a.val b.val = a.val + b.val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div (a.val + b.val) n
  have hbc_nat : (b + c).val + n * Q n b.val c.val = b.val + c.val := by
    dsimp [Q]; rw [Fin.val_add]; exact Nat.mod_add_div (b.val + c.val) n
  have habR : ((a + b).val : ℚ) = (a.val : ℚ) + (b.val : ℚ) - (n : ℚ) * (Q n a.val b.val : ℚ) := by
    have : ((a + b).val : ℚ) + (n : ℚ) * (Q n a.val b.val : ℚ) = (a.val : ℚ) + (b.val : ℚ) := by
      exact_mod_cast hab_nat
    linarith
  have hbcR : ((b + c).val : ℚ) = (b.val : ℚ) + (c.val : ℚ) - (n : ℚ) * (Q n b.val c.val : ℚ) := by
    have : ((b + c).val : ℚ) + (n : ℚ) * (Q n b.val c.val : ℚ) = (b.val : ℚ) + (c.val : ℚ) := by
      exact_mod_cast hbc_nat
    linarith
  unfold cob
  dsimp only
  rw [w_eq, habR, hbcR]
  have hQab : (((a.val + b.val) / n : ℕ) : ℚ) = (Q n a.val b.val : ℚ) := rfl
  have hQbc : (((b.val + c.val) / n : ℕ) : ℚ) = (Q n b.val c.val : ℚ) := rfl
  rw [hQab] at h1
  rw [hQbc]
  push_cast
  generalize rowSum hn ω n (finMod n hn 1) = F1 at hM h3 ⊢
  generalize (Q n a.val b.val : ℚ) = q1 at h1 ⊢
  generalize (Q n b.val c.val : ℚ) = q2 at ⊢
  field_simp [hnne]
  linear_combination (n : ℚ) * h1 + (n : ℚ) * h2 + (n : ℚ) * q1 * h3 +
    (a.val : ℚ) * q2 * hM

/-- **Complete Surjectivity of `H³(ℤ/n, ℚ/ℤ) ≅ ℤ/n` (all `n > 0`):**
every 3-cocycle modulo `ℤ` on `Fin n` is cohomologous to some canonical cocycle `w k`. -/
theorem three_cocycle_cohomologous_to_w {n : ℕ} (hn : 0 < n)
    (ω : Fin n → Fin n → Fin n → ℚ)
    (hω : ∀ a b c d, ∃ m : ℤ,
      ω b c d - ω (a + b) c d + ω a (b + c) d - ω a b (c + d) + ω a b c = m) :
    ∃ k : ℤ, CohomologousModInt (w k) ω := by
  obtain ⟨m0, h0⟩ := rowTotal_mul hn ω hω 0
  obtain ⟨mn, hnn⟩ := rowTotal_mul hn ω hω n
  rw [finMod_n] at hnn
  have hM : (n : ℚ) * rowSum hn ω n (finMod n hn 1) = ((m0 - mn : ℤ) : ℚ) := by
    push_cast
    linear_combination h0 - hnn
  exact ⟨-(m0 - mn), three_cocycle_cohomologous_of_rowTotal hn ω hω (m0 - mn) hM⟩

/-- Quotient homomorphism `π_{m, n} : ℤ/(m·n) ↠ ℤ/n`, `x ↦ x mod n`. -/
def projMod (m n : ℕ) (hn : 0 < n) (x : Fin (m * n)) : Fin n :=
  ⟨x.val % n, Nat.mod_lt _ hn⟩

lemma projMod_add (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (x y : Fin (m * n)) :
    projMod m n hn (x + y) = projMod m n hn x + projMod m n hn y := by
  have : NeZero (m * n) := ⟨Nat.mul_ne_zero (by omega) (by omega)⟩
  apply Fin.ext
  dsimp [projMod]
  rw [Fin.val_add, Fin.val_add, Nat.mod_mul_left_mod, Nat.add_mod]

/-- Pulled-back 3-cocycle `(π_{m,n}^* w_k)(a, b, c) = w_k(a mod n, b mod n, c mod n)` on `ℤ/(m·n)`. -/
def pullbackCocycle (m n : ℕ) (hn : 0 < n) (k : ℤ)
    (a b c : Fin (m * n)) : ℚ :=
  w k (projMod m n hn a) (projMod m n hn b) (projMod m n hn c)

theorem pullbackCocycle_is_three_cocycle (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (k : ℤ)
    (a b c d : Fin (m * n)) :
    ∃ z : ℤ,
      pullbackCocycle m n hn k b c d - pullbackCocycle m n hn k (a + b) c d +
        pullbackCocycle m n hn k a (b + c) d - pullbackCocycle m n hn k a b (c + d) +
        pullbackCocycle m n hn k a b c = z := by
  unfold pullbackCocycle
  rw [projMod_add m n hm hn a b, projMod_add m n hm hn b c, projMod_add m n hm hn c d]
  exact w_three_cocycle_mod_int hn k _ _ _ _

lemma projMod_finMod_eq (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (x : ℕ) :
    projMod m n hn (finMod (m * n) (Nat.mul_pos hm hn) x) = finMod n hn x := by
  apply Fin.ext
  dsimp [projMod, finMod]
  exact Nat.mod_mul_left_mod x m n

lemma rowSum_pullback_eq (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (k : ℤ) (x : ℕ) (c : Fin (m * n)) :
    rowSum (Nat.mul_pos hm hn) (pullbackCocycle m n hn k) x c =
      rowSum hn (w k) x (projMod m n hn c) := by
  induction x with
  | zero => rfl
  | succ x ih =>
    simp only [rowSum, ih]
    congr 1
    unfold pullbackCocycle
    rw [projMod_finMod_eq m n hm hn 1, projMod_finMod_eq m n hm hn x]

lemma rowSum_w_full {n : ℕ} (hn1 : 1 < n) (k : ℤ) :
    rowSum (by omega : 0 < n) (w k) n (finMod n (by omega) 1) = -(k : ℚ) / (n : ℚ) := by
  have h1 : finMod n (by omega) 1 = ⟨1, hn1⟩ :=
    Fin.ext (by dsimp [finMod]; exact Nat.mod_eq_of_lt hn1)
  rw [h1]
  have hsum_eq : ∀ r : ℕ, r ≤ n →
      rowSum (by omega : 0 < n) (w k) r ⟨1, hn1⟩ =
        ∑ y ∈ Finset.range r, w k ⟨1, hn1⟩ (finMod n (by omega) y) ⟨1, hn1⟩ := by
    intro r hr
    induction r with
    | zero => simp [rowSum]
    | succ r ih =>
      rw [Finset.sum_range_succ, ← ih (by omega), rowSum, h1]
  rw [hsum_eq n le_rfl, ← Fin.sum_univ_eq_sum_range
    (fun y => w k ⟨1, hn1⟩ (finMod n (by omega) y) ⟨1, hn1⟩)]
  have hcongr : (∑ t : Fin n, w k ⟨1, hn1⟩ (finMod n (by omega) t.val) ⟨1, hn1⟩) =
      loopSum hn1 (w k) := by
    unfold loopSum
    refine Finset.sum_congr rfl fun t _ => by rw [finMod_val]
  rw [hcongr, loopSum_w_eq]

/-- **Exact Cyclic Pullback Class Theorem (all `m, n > 0`, `k : ℤ`):**
pulling back `w_k` on `ℤ/n` along `π : ℤ/(m·n) ↠ ℤ/n` produces the cohomology class
`[w_{m² · k}]` in `H³(ℤ/(m·n), ℚ/ℤ)`. -/
theorem pullback_w_cohomologous_m_sq (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (k : ℤ) :
    CohomologousModInt (w (n := m * n) ((m : ℤ) ^ 2 * k)) (pullbackCocycle m n hn k) := by
  have hmn : 0 < m * n := Nat.mul_pos hm hn
  by_cases hn1 : n = 1
  · subst hn1
    have hzero : pullbackCocycle m 1 (by decide) k = w (n := m * 1) 0 := by
      funext a b c
      unfold pullbackCocycle
      simp [w_eq]
    rw [hzero]
    exact cohomologousModInt_symm
      ((cohomologous_w_iff_dvd hmn 0 ((m : ℤ) ^ 2 * k)).mpr
        ⟨(m : ℤ) * k, by push_cast; ring⟩)
  · have hgt1 : 1 < n := by omega
    have hrow : rowSum hmn (pullbackCocycle m n hn k) (m * n) (finMod (m * n) hmn 1) =
        (m : ℚ) * (-(k : ℚ) / (n : ℚ)) := by
      rw [rowSum_pullback_eq m n hm hn k (m * n), projMod_finMod_eq m n hm hn 1]
      have hmul : m * n = 0 + n * m := by ring
      rw [hmul, rowSum_period_mul hn (w k) 0 m, rowSum, zero_add, rowSum_w_full hgt1 k]
    have hM : ((m * n : ℕ) : ℚ) *
        rowSum hmn (pullbackCocycle m n hn k) (m * n) (finMod (m * n) hmn 1) =
        ((-((m : ℤ) ^ 2 * k) : ℤ) : ℚ) := by
      rw [hrow]
      have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
      push_cast
      field_simp [hnne]
    have hcoh := three_cocycle_cohomologous_of_rowTotal hmn
      (pullbackCocycle m n hn k) (pullbackCocycle_is_three_cocycle m n hm hn k)
      (-((m : ℤ) ^ 2 * k)) hM
    simpa only [neg_neg] using hcoh

/-- **Exact Cyclic Bulk Anomaly-Trivialization Iff (all `m, n > 0`, `k : ℤ`):**
`π_{m,n}^* w_k` becomes a 2-cochain coboundary mod `ℤ` on `ℤ/(m·n)` iff `(n : ℤ) ∣ (m : ℤ) * k`.
At `k = 1`, the minimum cyclic bulk order trivializing `w_1` on `ℤ/n` is `m = n`, i.e. `ℤ/(n²)`
(closing the `ℤ/3 → ℤ/9` bulk-lift law for all `n`). -/
theorem pullback_w_trivial_iff (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (k : ℤ) :
    CohomologousModInt (w (n := m * n) 0) (pullbackCocycle m n hn k) ↔
      (n : ℤ) ∣ (m : ℤ) * k := by
  have hmn : 0 < m * n := Nat.mul_pos hm hn
  have hpull := pullback_w_cohomologous_m_sq m n hm hn k
  have hiff : CohomologousModInt (w (n := m * n) 0) (pullbackCocycle m n hn k) ↔
      CohomologousModInt (w (n := m * n) 0) (w (n := m * n) ((m : ℤ) ^ 2 * k)) :=
    ⟨fun h => cohomologousModInt_trans h (cohomologousModInt_symm hpull),
     fun h => cohomologousModInt_trans h hpull⟩
  rw [hiff, cohomologous_w_iff_dvd hmn, sub_zero]
  have hm_ne : (m : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr (by omega)
  have hrew1 : ((m * n : ℕ) : ℤ) = (m : ℤ) * (n : ℤ) := Nat.cast_mul m n
  have hrew2 : (m : ℤ) ^ 2 * k = (m : ℤ) * ((m : ℤ) * k) := by ring
  rw [hrew1, hrew2]
  exact mul_dvd_mul_iff_left hm_ne

/-- **Exact Cyclic Bulk Braiding-Lift Iff (all `m, n > 0`, `k : ℤ`):**
`π_{m,n}^* w_k` possesses a braiding on `ℤ/(m·n)` iff `(n : ℤ) ∣ 2 * (m : ℤ) * k`
(for odd `n` at `k = 1`, minimum braiding extension is `m = n`, `N = n²`; for even `n = 2r` at
`k = 1`, `m = r`, `N = n²/2` already repairs braiding into the half-integer-spin class!). -/
theorem pullback_w_braids_iff (m n : ℕ) (hm : 0 < m) (hn : 0 < n) (k : ℤ) :
    BraidsCocycle (pullbackCocycle m n hn k) ↔ (n : ℤ) ∣ 2 * (m : ℤ) * k := by
  have hmn : 0 < m * n := Nat.mul_pos hm hn
  obtain ⟨β, hβ⟩ := pullback_w_cohomologous_m_sq m n hm hn k
  rw [cohomologous_to_canonical_braids_iff hmn ((m : ℤ) ^ 2 * k)
    (pullbackCocycle m n hn k) β hβ]
  have hm_ne : (m : ℤ) ≠ 0 := Int.natCast_ne_zero.mpr (by omega)
  have hrew1 : ((m * n : ℕ) : ℤ) = (m : ℤ) * (n : ℤ) := Nat.cast_mul m n
  have hrew2 : 2 * ((m : ℤ) ^ 2 * k) = (m : ℤ) * (2 * (m : ℤ) * k) := by ring
  rw [hrew1, hrew2]
  exact mul_dvd_mul_iff_left hm_ne

end CyclicBulkPullback

/-! ## 4. `D₈ × C₂` vs `Q₈ × C₂` `C₇₆` 4-Cohomology Dichotomy & 48-Simplex Shuffle 4-Cycle -/

section C76CohomologyDichotomy

/-- 4-coboundary `(δψ)(g, h, k, l)` of a Boolean 3-cochain `ψ` over `(G, mul)`. -/
def coboundary4Bit {G : Type*} (mul : G → G → G) (ψ : G → G → G → Bool)
    (g h k l : G) : Bool :=
  xor (ψ h k l)
    (xor (ψ (mul g h) k l)
      (xor (ψ g (mul h k) l)
        (xor (ψ g h (mul k l)) (ψ g h k))))

def mulD8xC2 (a b : Q8xC2) : Q8xC2 :=
  (Comp1.mulD a.1 b.1, xor a.2 b.2)

def charS (a : Q8xC2) : Bool := a.1.2

def psiD8 (g h k : Q8xC2) : Bool :=
  charX g && charS h && charE k

/-- **Dihedral `D₈ × C₂` Trivialization Theorem (Zero Axioms):**
although `c76CocycleBit` is a 4-cocycle on `D₈ × C₂` with `c76CocycleBit gi gi gj ge = true`
(colliding with `Q₈ × C₂` on point evaluation), it is an **exact 3-cochain coboundary**
`δ(X ⌣ S ⌣ E)` across all `16⁴ = 65,536` quadruples on `D₈ × C₂`. -/
theorem d8xC2_c76_is_coboundary :
    (∀ g h k l m : Q8xC2, coboundary5Bit mulD8xC2 c76CocycleBit g h k l m = false) ∧
    (let gi : Q8xC2 := (((true, false), false), false)
     let gj : Q8xC2 := (((false, true), false), false)
     let ge : Q8xC2 := (((false, false), false), true)
     c76CocycleBit gi gi gj ge = true) ∧
    (∀ g h k l : Q8xC2, coboundary4Bit mulD8xC2 psiD8 g h k l = c76CocycleBit g h k l) := by
  refine ⟨fun g h k l m =>
    universal_cup4_five_coboundary_eq_false mulD8xC2 charX charY charE
      (fun _ _ => rfl) (fun _ _ => rfl) (fun _ _ => rfl) g h k l m,
    by decide,
    ?_⟩
  intro g h k l
  unfold coboundary4Bit psiD8 c76CocycleBit cup4Bit mulD8xC2 Comp1.mulD Comp1.mulWith
    Comp1.betaD charX charY charS charE
  dsimp only
  cases g.1.1.1 <;> cases h.1.1.1 <;> cases h.1.2 <;>
    cases k.1.1.2 <;> cases k.1.2 <;> cases k.2 <;> cases l.2 <;> rfl

/-- Bitwise decoding `Fin 16 → Q8xC2` matching `(8*a + 4*b + 2*s + e)`. -/
def elemQ8xC2 (i : Fin 16) : Q8xC2 :=
  ((((decide (i.val / 8 % 2 = 1), decide (i.val / 4 % 2 = 1)),
     decide (i.val / 2 % 2 = 1)),
    decide (i.val % 2 = 1)))

/-- Fundamental 12-simplex 3-cycle on `Q₈` pairing to `1` against `X ⌣ X ⌣ Y`. -/
def cyc3Q8 : Fin 12 → Fin 8 × Fin 8 × Fin 8 :=
  ![(1, 3, 6), (1, 4, 6), (1, 6, 2), (1, 6, 4),
    (2, 1, 6), (2, 2, 4), (2, 4, 2), (2, 4, 4),
    (4, 1, 6), (4, 2, 2), (4, 2, 4), (4, 4, 2)]

/-- 48-simplex Eilenberg–Zilber shuffle 4-cycle `cyc3Q8 ×_sh [e]` on `Q₈ × C₂`. -/
def c76Quad48 (r : Fin 48) : Q8xC2 × Q8xC2 × Q8xC2 × Q8xC2 :=
  let t := cyc3Q8 ⟨r.val / 4, by omega⟩
  let A := elemQ8xC2 ⟨2 * t.1.val, by omega⟩
  let B := elemQ8xC2 ⟨2 * t.2.1.val, by omega⟩
  let C := elemQ8xC2 ⟨2 * t.2.2.val, by omega⟩
  let E := elemQ8xC2 1
  match r.val % 4 with
  | 0 => (A, B, C, E)
  | 1 => (A, B, E, C)
  | 2 => (A, E, B, C)
  | _ => (E, A, B, C)

/-- All `48 × 5 = 240` unnormalized bar-boundary 3-simplices emitted by `c76Quad48`. -/
def rawBoundary240 (idx : Fin 240) : Q8xC2 × Q8xC2 × Q8xC2 :=
  let q := c76Quad48 ⟨idx.val / 5, by omega⟩
  let g := q.1
  let h := q.2.1
  let k := q.2.2.1
  let l := q.2.2.2
  match idx.val % 5 with
  | 0 => (h, k, l)
  | 1 => (mulQ8xC2 g h, k, l)
  | 2 => (g, mulQ8xC2 h k, l)
  | 3 => (g, h, mulQ8xC2 k l)
  | _ => (g, h, k)

/-- Flat `O(1)` array backing the fixed-point-free involution `mate240`. -/
def mate240Arr : Array ℕ :=
  #[81, 102, 29, 8, 15, 86, 113, 12, 3, 62, 97, 16, 7, 34, 73, 4, 11, 118, 39, 78,
    202, 161, 221, 28, 35, 213, 166, 32, 23, 2, 218, 36, 27, 226, 13, 24, 31, 177, 237, 18,
    121, 181, 101, 48, 55, 126, 186, 52, 43, 69, 137, 56, 47, 106, 74, 44, 51, 197, 117, 79,
    141, 201, 9, 68, 75, 146, 206, 72, 63, 49, 157, 76, 67, 14, 54, 64, 71, 217, 19, 59,
    160, 0, 122, 88, 95, 165, 5, 92, 83, 142, 170, 96, 87, 133, 153, 84, 91, 10, 138, 158,
    129, 42, 1, 108, 115, 134, 53, 112, 103, 180, 139, 116, 107, 6, 185, 104, 111, 58, 17, 190,
    189, 40, 82, 128, 135, 194, 45, 132, 123, 100, 199, 136, 127, 93, 105, 124, 131, 50, 98, 110,
    229, 60, 89, 148, 155, 234, 65, 152, 143, 200, 239, 156, 147, 94, 205, 144, 151, 70, 99, 210,
    80, 21, 222, 168, 175, 85, 26, 172, 163, 182, 90, 176, 167, 233, 193, 164, 171, 37, 238, 198,
    109, 41, 169, 188, 195, 114, 46, 192, 183, 120, 119, 196, 187, 174, 125, 184, 191, 57, 179, 130,
    149, 61, 20, 208, 215, 154, 66, 212, 203, 220, 159, 216, 207, 25, 225, 204, 211, 77, 30, 230,
    209, 22, 162, 228, 235, 214, 33, 232, 223, 140, 219, 236, 227, 173, 145, 224, 231, 38, 178, 150]

/-- Explicit fixed-point-free involution pairing the 240 boundary 3-simplices into 120 equal pairs. -/
def mate240 (i : Fin 240) : Fin 240 :=
  ⟨mate240Arr.getD i.val 0 % 240, Nat.mod_lt _ (by decide)⟩

def b2z (b : Bool) : ZMod 2 := if b then 1 else 0

lemma b2z_xor (a b : Bool) : b2z (xor a b) = b2z a + b2z b := by
  cases a <;> cases b <;> decide

/-- `𝔽₂` pairing of any 4-cochain `φ` on `Q₈ × C₂` against the 48-simplex 4-cycle `c76Quad48`. -/
def cycle48HolonomyZ2 (φ : Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool) : ZMod 2 :=
  ∑ r : Fin 48,
    let q := c76Quad48 r
    b2z (φ q.1 q.2.1 q.2.2.1 q.2.2.2)

/-- Boolean 1-bit holonomy sensor `⟨φ, c76Quad48⟩ = 1`. -/
def cycle48HolonomyBit (φ : Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool) : Bool :=
  decide (cycle48HolonomyZ2 φ = 1)

def fin48Mul5Equiv : Fin 48 × Fin 5 ≃ Fin 240 where
  toFun p := ⟨p.1.val * 5 + p.2.val, by omega⟩
  invFun idx := (⟨idx.val / 5, by omega⟩, ⟨idx.val % 5, by omega⟩)
  left_inv p := by
    rcases p with ⟨r, s⟩
    apply Prod.ext <;> apply Fin.ext <;> dsimp <;> omega
  right_inv idx := by
    apply Fin.ext
    dsimp
    omega

lemma zmod2_sum_eq_zero_of_fpf_involution {N : ℕ} (m : Fin N → Fin N)
    (hinv : ∀ i, m (m i) = i) (hne : ∀ i, m i ≠ i)
    (f : Fin N → ZMod 2) (hf : ∀ i, f (m i) = f i) :
    (∑ i : Fin N, f i) = 0 := by
  let S_lt := Finset.univ.filter (fun i : Fin N => i < m i)
  let S_gt := Finset.univ.filter (fun i : Fin N => ¬ (i < m i))
  have hsplit : (∑ i : Fin N, f i) = (∑ i ∈ S_lt, f i) + (∑ i ∈ S_gt, f i) := by
    dsimp [S_lt, S_gt]
    exact (Finset.sum_filter_add_sum_filter_not Finset.univ (fun i : Fin N => i < m i) f).symm
  have hbij : (∑ i ∈ S_lt, f i) = ∑ j ∈ S_gt, f j := by
    refine Finset.sum_bij (fun i _ => m i) ?_ ?_ ?_ ?_
    · intro i hi
      simp only [S_lt, S_gt, Finset.mem_filter, Finset.mem_univ, true_and] at hi ⊢
      rw [hinv i]
      exact not_lt_of_gt hi
    · intro i₁ _ i₂ _ hm_eq
      have := congrArg m hm_eq
      rwa [hinv, hinv] at this
    · intro j hj
      simp only [S_gt, Finset.mem_filter, Finset.mem_univ, true_and] at hj
      refine ⟨m j, ?_, hinv j⟩
      simp only [S_lt, Finset.mem_filter, Finset.mem_univ, true_and]
      rw [hinv j]
      rcases lt_trichotomy (m j) j with hlt | heq | hgt
      · exact hlt
      · exact False.elim (hne j heq)
      · exact False.elim (hj hgt)
    · intro i _
      exact (hf i).symm
  rw [hsplit, ← hbij]
  have htwo : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  exact htwo _

lemma rawBoundary240_equiv (r : Fin 48) (s : Fin 5) :
    rawBoundary240 (fin48Mul5Equiv (r, s)) =
      let q := c76Quad48 r
      match s.val with
      | 0 => (q.2.1, q.2.2.1, q.2.2.2)
      | 1 => (mulQ8xC2 q.1 q.2.1, q.2.2.1, q.2.2.2)
      | 2 => (q.1, mulQ8xC2 q.2.1 q.2.2.1, q.2.2.2)
      | 3 => (q.1, q.2.1, mulQ8xC2 q.2.2.1 q.2.2.2)
      | _ => (q.1, q.2.1, q.2.2.1) := by
  unfold rawBoundary240
  have hdiv : (⟨(fin48Mul5Equiv (r, s)).val / 5, by omega⟩ : Fin 48) = r := by
    apply Fin.ext; dsimp [fin48Mul5Equiv]; omega
  have hmod : (fin48Mul5Equiv (r, s)).val % 5 = s.val := by
    dsimp [fin48Mul5Equiv]; omega
  rw [hdiv, hmod]

/-- **Universal Unnormalized 4-Coboundary Cancellation on `c76Quad48`:**
for **every** 3-cochain `ψ : Q8xC2 → Q8xC2 → Q8xC2 → Bool` (`2^4096` functions),
`cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2 ψ) = 0`. -/
theorem cycle48HolonomyZ2_coboundary_eq_zero (ψ : Q8xC2 → Q8xC2 → Q8xC2 → Bool) :
    cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2 ψ) = 0 := by
  have hinv_b : (List.finRange 240).all (fun i => decide (mate240 (mate240 i) = i)) = true := by
    decide +kernel
  have hne_b : (List.finRange 240).all (fun i => decide (mate240 i ≠ i)) = true := by
    decide +kernel
  have hraw_b : (List.finRange 240).all
      (fun i => decide (rawBoundary240 (mate240 i) = rawBoundary240 i)) = true := by
    decide +kernel
  have hinv : ∀ i : Fin 240, mate240 (mate240 i) = i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hinv_b i (List.mem_finRange i))
  have hne : ∀ i : Fin 240, mate240 i ≠ i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hne_b i (List.mem_finRange i))
  have hraw : ∀ i : Fin 240, rawBoundary240 (mate240 i) = rawBoundary240 i := fun i =>
    of_decide_eq_true (List.all_eq_true.mp hraw_b i (List.mem_finRange i))
  let F : Fin 240 → ZMod 2 := fun idx =>
    let t := rawBoundary240 idx
    b2z (ψ t.1 t.2.1 t.2.2)
  have hF_sum : cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2 ψ) = ∑ idx : Fin 240, F idx := by
    rw [← Equiv.sum_comp fin48Mul5Equiv F, Fintype.sum_prod_type]
    unfold cycle48HolonomyZ2
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_five]
    dsimp only [F]
    rw [rawBoundary240_equiv r 0, rawBoundary240_equiv r 1, rawBoundary240_equiv r 2,
      rawBoundary240_equiv r 3, rawBoundary240_equiv r 4]
    have hv0 : (0 : Fin 5).val = 0 := rfl
    have hv1 : (1 : Fin 5).val = 1 := rfl
    have hv2 : (2 : Fin 5).val = 2 := rfl
    have hv3 : (3 : Fin 5).val = 3 := rfl
    have hv4 : (4 : Fin 5).val = 4 := rfl
    rw [hv0, hv1, hv2, hv3, hv4]
    dsimp only
    unfold coboundary4Bit
    simp only [b2z_xor]
    ring
  rw [hF_sum]
  exact zmod2_sum_eq_zero_of_fpf_involution mate240 hinv hne F
    (fun i => by dsimp only [F]; rw [hraw i])

theorem cycle48HolonomyZ2_c76_eq_one :
    cycle48HolonomyZ2 c76CocycleBit = 1 := by
  decide

/-- **`Q₈ × C₂` `C₇₆` Cohomological Non-Triviality & Gauge Invariance Theorem:**
1. `c76CocycleBit` is **not** a 3-cochain coboundary on `Q₈ × C₂` (`[c76CocycleBit] ≠ 0 ∈ H⁴(Q₈ × C₂, 𝔽₂)`),
2. `cycle48HolonomyBit` is invariant under arbitrary 3-cochain coboundary shifts `φ ↦ φ ⊕ δψ`. -/
theorem q8xC2_c76_not_coboundary :
    (¬ ∃ ψ : Q8xC2 → Q8xC2 → Q8xC2 → Bool,
      ∀ g h k l : Q8xC2, coboundary4Bit mulQ8xC2 ψ g h k l = c76CocycleBit g h k l) ∧
    (∀ (φ : Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool) (ψ : Q8xC2 → Q8xC2 → Q8xC2 → Bool),
      cycle48HolonomyBit (fun g h k l => xor (φ g h k l) (coboundary4Bit mulQ8xC2 ψ g h k l)) =
        cycle48HolonomyBit φ) := by
  refine ⟨?_, ?_⟩
  · rintro ⟨ψ, hψ⟩
    have heq : coboundary4Bit mulQ8xC2 ψ = c76CocycleBit := by
      funext g h k l; exact hψ g h k l
    have h0 := cycle48HolonomyZ2_coboundary_eq_zero ψ
    rw [heq, cycle48HolonomyZ2_c76_eq_one] at h0
    exact one_ne_zero h0
  · intro φ ψ
    have hz : cycle48HolonomyZ2
        (fun g h k l => xor (φ g h k l) (coboundary4Bit mulQ8xC2 ψ g h k l)) =
        cycle48HolonomyZ2 φ := by
      have hsplit : cycle48HolonomyZ2
          (fun g h k l => xor (φ g h k l) (coboundary4Bit mulQ8xC2 ψ g h k l)) =
          cycle48HolonomyZ2 φ + cycle48HolonomyZ2 (coboundary4Bit mulQ8xC2 ψ) := by
        unfold cycle48HolonomyZ2
        rw [← Finset.sum_add_distrib]
        exact Finset.sum_congr rfl fun r _ => b2z_xor _ _
      rw [hsplit, cycle48HolonomyZ2_coboundary_eq_zero, add_zero]
    unfold cycle48HolonomyBit
    rw [hz]

end C76CohomologyDichotomy

end Lane1.Rung2

#print axioms Lane1.Rung2.lagrangian_cut_purity_eq
#print axioms Lane1.Rung2.ghz_all_proper_marginals_collide
#print axioms Lane1.Rung2.stabiliser_normProj_pauli_trace_trichotomy
#print axioms Lane1.Rung2.chiralHypergraph_evenY_collision
#print axioms Lane1.Rung2.chiralHypergraph_y0_trace_and_not_stabiliser
#print axioms Lane1.Rung2.three_cocycle_cohomologous_to_w
#print axioms Lane1.Rung2.pullback_w_trivial_iff
#print axioms Lane1.Rung2.pullback_w_braids_iff
#print axioms Lane1.Rung2.d8xC2_c76_is_coboundary
#print axioms Lane1.Rung2.q8xC2_c76_not_coboundary
