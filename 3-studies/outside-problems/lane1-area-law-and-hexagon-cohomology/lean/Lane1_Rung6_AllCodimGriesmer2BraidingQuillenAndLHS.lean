import Lane1_Rung5_Griesmer2GroupsArfAndCentralPullbacks

/-!
# Breakthrough Lane 1 · Rung-6 Obelisk Push: All-Codimension Solomon–Stiffler/Griesmer & `∓2^(-(m-1))` Chiral Law, Drinfeld Conjugation 2-Braiding & Anomalous `n = 4` Global 1-Braiding Iff, Purely Cohomological All-`N` Arf 4-Cocycles & Steenrod `d₃` Central-Extension Transgression

Executes **Rung 6** of the four-question Obelisk Assumption-Stripping & Collision-Repair Algorithm,
resolving all four open `Q4` horizons left at the top of Rung 5:

1. **Universal All-Codimension Dual-Distance Iff, Recursive Solomon–Stiffler / Griesmer Bound,
   Strict Plotkin Gap (`n = 10 > 9` at `m = 3, k = 4`) & `∓2^(-m)` Chiral Signal Law
   (`allCodim_k_site_blind_iff_dual_distance`, `allCodim_griesmer_lower_bound`,
   `allCodim_chiral_signal_eq_and_not_stabiliser`, `codim3_plotkin_strict_gap_at_k4`):**
   - Strips Rung 5's codimension-2 assumption to **arbitrary codimension `m : ℕ`**: for **every**
     linearly independent parity matrix `c : Fin m → Fin n → ZMod 2`, conjugate chiral phase states
     `phaseProj (subspacePole c) false` and `true` have identical `A`-reduced density matrices across
     all `|A| ≤ k` **if and only if** all `2^m - 1` nonzero dual combinations `dualComb c u` (`u ≠ 0`)
     have Hamming weight `≥ k + 1`.
   - Proves by residual-code projection induction on `m` that **every** codimension-`m` `k`-site
     blind binary chiral pair satisfies the recursive **Solomon–Stiffler / Griesmer bound**
     `griesmerMin m (k + 1) ≤ n` (`griesmerMin (m+1) d = d + griesmerMin m ⌈d/2⌉ = ∑_{j<m+1} ⌈d/2^j⌉`).
   - Exhibits the **strict Griesmer-over-Plotkin gap** at `m = 3, k = 4` (`d = 5`): whereas Plotkin's
     weight-sum bound allows `n = 9`, `griesmerMin 3 5 = 10` rules out **every** 3-check code on
     `n = 9` qubits while `simplexPlusId10` (`[7, 3, 4] ⊕ I₃`) attains `n = 10`!
   - Proves the **Universal All-Codimension Chiral Pauli Signal Law**: for `1 + m` independent parity
     checks (`c₀ = griesmerC1 n k`, `c₁..c_m` vanishing at cell `0`),
     `tr(ρ_s (Y₀ Z₁ ⋯ Z_k)) = ∓ 2^(-m)` — unifying `m = 0` (`∓1`, stabiliser) with all `m ≥ 1`
     (`∓2^(-m) ∉ {-1, 0, 1}`, constant in `n` and `k`, escaping **every** `SignedStabiliser n L`).
2. **Non-Commuting Drinfeld Conjugation 2-Braiding & Conjecture-Shattering `n ∈ {1, 2, 4}` Global
   1-Braiding Parity Iff on `Π₁(n, 1)` (`drinfeldConj2Braiding_hexagon_mod_int`,
   `crossedModule_drinfeld_2braiding_w`, `crossedModule_global_1braiding_w1_iff`):**
   - Proves that for **any** group `(G, mul, one, inv)` and coboundary-trivialized 3-cochain `Ω ~ 0`
     via `B`, the **Drinfeld conjugation 2-braiding** `c_conj(x, y) = B(x y x⁻¹, x) - B(x, y)` paired
     with the conjugation-functoriality 2-cell `η_x(y, z) = B(y, z) - B(x y x⁻¹, x z x⁻¹)` satisfies
     the non-commuting hexagon identity mod `ℤ` across **all** (commuting or non-commuting!) triples.
   - Shatters the naive conjecture that global `CohomologousMagma 0 (π^* w₁)` implies global 1-group
     `GlobalBraidsMagma` on the MacLane–Whitehead Postnikov 2-group base `Π₁(n, 1)`:
     **`GlobalBraidsMagma (mulPi1 1) (π^* w₁) ↔ (n = 1 ∨ n = 2 ∨ n = 4)`!**
     At `n = 3` and every `n ≥ 5`, discrete quadratic commutators force `n ∣ 4`, obstructing global
     1-group braiding; at **`n = 4` (the unique anomalous cyclic order in `ℕ`)**, base `ℤ/4` is
     obstructed (`¬ Braids 4 1`) yet `Π₁(4, 1)` **globally 1-group braids `π^* w₁` across all
     `256³ = 16,777,216` non-commuting triples**!
3. **Purely Cohomological All-`N` Symplectic Arf 4-Cocycles Without `n = 2` Phase Transition
   (`involutionCycle4_coboundary_eq_zero`, `arfFourCocycle_plus_coboundary_vs_minus_nontrivial`):**
   - Constructs the universal 4-simplex bar 4-cycle `{(1,1,t,t), (t,1,1,t), (t,t,1,1), (t,t,t,t)}`
     canceling `δ₄ ψ` for **every** group, **every** involution `t² = 1`, and **every** 3-cochain `ψ`.
   - Proves that the symplectic-invariant multi-site **Arf 4-cocycle**
     `Ω_Arf^(n) = (∑_{r<n} X_r ⌣ Z_r) ⌣ E ⌣ E` is an **exact 3-cochain coboundary `δ₄(S ⌣ E ⌣ E)` on
     `ExtraspecialPlus n` (`D₈^{∘ n} × C₂`) for EVERY `n : ℕ`** (zero phase transition at `n = 2`!),
     while remaining **non-trivial in `H⁴(ExtraspecialMinus n, 𝔽₂)` for EVERY `n ≥ 1`** (detected in
     `O(1)` time by the 24-simplex Arf shuffle 4-cycle `arfQuad24` + `mate120`).
4. **Lyndon–Hochschild–Serre Basis Killing & Conjecture-Overturning Steenrod `d₃` Transgression
   (`fourBasisCentralExtensions_kill_c76_zero_axioms`, `tildeSteenrod_c4_carry_yet_kills_c76`):**
   - Proves with **zero Lean axioms (`[]`)** that all four non-`E²` basis extensions of
     `H²(Q₈ × C₂, 𝔽₂)` (`Ẽ_{X⌣X}`, `Ẽ_{X⌣Y}`, `Ẽ_{X⌣E}`, `Ẽ_{Y⌣E}`) kill `π^* C₇₆` identically.
   - Overturns the naive Künneth extrapolation from Rung 5's `Ẽ_{E⌣E} ≅ Q₈ × C₄`: on the non-split
     order-32 central extension `Ẽ_{(1,0,0,1,1)}` (`ω = X² ⊕ YE ⊕ E²`), **every** lift of `e₀` has
     **order 4** (colliding identically with `Ẽ_{E⌣E}` on Rung 5's `nonsplitCentralLiftESqBit`!),
     **yet Steenrod `Sq¹` / LHS `d₃` transgression kills `π^* C₇₆ = δ₄(Ψ_Steenrod)` identically
     across all `32⁴ = 1,048,576` quadruples**!
-/

set_option autoImplicit false

namespace Lane1.Rung6

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction
open ObeliskV6.Analysis.Information.PauliAreaLawN
open HexagonCohomology
open Lane1.Forcing
open Lane1.Rung2
open Lane1.Rung3
open Lane1.Rung4
open Lane1.Rung5

/-! ## 1. Universal All-Codimension Dual-Distance Iff, Recursive Griesmer Bound & `∓2^(-m)` Chiral Law -/

section AllCodimGriesmerAndChiralSignal

/-- Linear combination `c_u(i) = ∑_{j<m} u_j c_j(i) ∈ ZMod 2` of `m` binary parity checks. -/
def dualComb {n m : ℕ} (c : Fin m → Fin n → ZMod 2) (u : Fin m → ZMod 2) : Fin n → ZMod 2 :=
  fun i => ∑ j : Fin m, u j * c j i

/-- Simultaneous parity-check subspace indicator `{x ∈ {0,1}^n | ∀ j : Fin m, c_j · x = 0}`. -/
def subspacePole {n m : ℕ} (c : Fin m → Fin n → ZMod 2) (x : Fin n → Bool) : Bool :=
  decide (∀ j : Fin m, parityDot (c j) x = 0)

lemma parityDot_dualComb {n m : ℕ} (c : Fin m → Fin n → ZMod 2)
    (u : Fin m → ZMod 2) (x : Fin n → Bool) :
    parityDot (dualComb c u) x = ∑ j : Fin m, u j * parityDot (c j) x := by
  unfold parityDot dualComb
  simp_rw [Finset.sum_mul, Finset.mul_sum, mul_assoc]
  exact Finset.sum_comm

/-- Constructive `𝔽₂` Gaussian-elimination surjectivity: if every nonzero row combination of
`M : Fin m → W → ZMod 2` is nonzero on `W`, then `z ↦ (∑_w M j w * z w)` is surjective onto
`Fin m → ZMod 2`. -/
lemma exists_preimage_of_all_comb_nonzero :
    ∀ (m : ℕ) {W : Type*} [Fintype W] [DecidableEq W] (M : Fin m → W → ZMod 2),
      (∀ u : Fin m → ZMod 2, u ≠ 0 → ∃ w : W, ∑ j : Fin m, u j * M j w ≠ 0) →
      ∀ δ : Fin m → ZMod 2, ∃ z : W → ZMod 2, ∀ j : Fin m, ∑ w : W, M j w * z w = δ j
  | 0, _, _, _, _, _, _ => ⟨fun _ => 0, fun j => Fin.elim0 j⟩
  | m + 1, W, _, _, M, hM, δ => by
    let u₀ : Fin (m + 1) → ZMod 2 := Fin.cases 1 (fun _ => 0)
    have hu₀ : u₀ ≠ 0 := by
      intro h
      have h10 : (1 : ZMod 2) = 0 := by simpa [u₀] using congrFun h (0 : Fin (m + 1))
      exact absurd h10 (by decide)
    obtain ⟨w₀, hw₀⟩ := hM u₀ hu₀
    have hM0_sum : (∑ j : Fin (m + 1), u₀ j * M j w₀) = M 0 w₀ := by
      rw [Fin.sum_univ_succ]
      simp [u₀]
    rw [hM0_sum] at hw₀
    have hw₀1 : M 0 w₀ = 1 := (zmod2_ne_zero_iff (M 0 w₀)).mp hw₀
    let M' : Fin m → W → ZMod 2 := fun j w => M j.succ w - M j.succ w₀ * M 0 w
    have hM' : ∀ v : Fin m → ZMod 2, v ≠ 0 → ∃ w : W, ∑ j : Fin m, v j * M' j w ≠ 0 := by
      intro v hv
      let α : ZMod 2 := -∑ j : Fin m, v j * M j.succ w₀
      let u : Fin (m + 1) → ZMod 2 := Fin.cases α v
      have hu : u ≠ 0 := by
        intro h
        apply hv
        funext j
        simpa [u] using congrFun h j.succ
      obtain ⟨w, hw⟩ := hM u hu
      refine ⟨w, ?_⟩
      have heq : (∑ j : Fin m, v j * M' j w) = ∑ r : Fin (m + 1), u r * M r w := by
        rw [Fin.sum_univ_succ]
        dsimp [u, M', α]
        simp only [mul_sub, Finset.sum_sub_distrib, ← mul_assoc, ← Finset.sum_mul]
        ring
      rwa [heq]
    obtain ⟨z₁, hz₁⟩ := exists_preimage_of_all_comb_nonzero m M' hM'
      (fun j => δ j.succ - M j.succ w₀ * δ 0)
    let d₀ : ZMod 2 := δ 0 - ∑ x : W, M 0 x * z₁ x
    let z : W → ZMod 2 := fun w => z₁ w + (if w = w₀ then d₀ else 0)
    have hshift_row : ∀ f : W → ZMod 2,
        (∑ w : W, f w * z w) = (∑ w : W, f w * z₁ w) + f w₀ * d₀ := by
      intro f
      dsimp [z]
      simp only [mul_add, Finset.sum_add_distrib]
      congr 1
      rw [Finset.sum_eq_single w₀]
      · simp
      · intro w _ hne; simp [hne]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ w₀))
    have hrow0 : (∑ w : W, M 0 w * z w) = δ 0 := by
      rw [hshift_row (M 0), hw₀1]
      dsimp [d₀]
      ring
    refine ⟨z, Fin.cases hrow0 (fun j => ?_)⟩
    have hM'w0 : M' j w₀ = 0 := by
      dsimp [M']
      rw [hw₀1]
      ring
    have hrow_j : (∑ w : W, M' j w * z w) = δ j.succ - M j.succ w₀ * δ 0 := by
      rw [hshift_row (M' j), hM'w0, zero_mul, add_zero, hz₁ j]
    have hexpand : (∑ w : W, M' j w * z w) =
        (∑ w : W, M j.succ w * z w) - M j.succ w₀ * (∑ w : W, M 0 w * z w) := by
      dsimp [M']
      simp only [sub_mul, Finset.sum_sub_distrib, mul_assoc, ← Finset.mul_sum]
    rw [hexpand, hrow0] at hrow_j
    linear_combination hrow_j

/-- **All-Codimension Tomographic Blindness ↔ Dual-Distance `≥ k + 1` Iff Theorem (`∀ n k m : ℕ`):**
for **every** linearly independent parity matrix `c : Fin m → Fin n → ZMod 2`
(`∀ u ≠ 0, dualComb c u ≠ 0`), `phaseProj (subspacePole c) false` and `true` have identical
`A`-reduced density matrices across all `|A| ≤ k` **if and only if** every one of the `2^m - 1`
nonzero dual codewords `dualComb c u` (`u ≠ 0`) has Hamming weight `≥ k + 1`. -/
theorem allCodim_k_site_blind_iff_dual_distance {n k m : ℕ}
    (c : Fin m → Fin n → ZMod 2)
    (hindep : ∀ u : Fin m → ZMod 2, u ≠ 0 → dualComb c u ≠ 0) :
    (∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (phaseProj (subspacePole c) false) =
        partialTrace n A (phaseProj (subspacePole c) true)) ↔
    (∀ u : Fin m → ZMod 2, u ≠ 0 → k + 1 ≤ hammingWt (dualComb c u)) := by
  have htwo_z2 : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  constructor
  · intro hblind u hu
    let cu := dualComb c u
    have hcu_ne : cu ≠ 0 := hindep u hu
    by_contra hlt
    have hle : (suppSet cu).card ≤ k := by dsimp [cu]; unfold hammingWt at hlt; omega
    have hex_i : ∃ i₀ : Fin n, cu i₀ ≠ 0 := by
      by_contra hall
      apply hcu_ne
      funext i
      by_contra hni
      exact hall ⟨i, hni⟩
    obtain ⟨i₀, hi₀_ne⟩ := hex_i
    have hi₀_eq1 : cu i₀ = 1 := (zmod2_ne_zero_iff (cu i₀)).mp hi₀_ne
    let A := suppSet cu
    have hi₀_A : i₀ ∈ A := Finset.mem_filter.mpr ⟨Finset.mem_univ i₀, hi₀_ne⟩
    have hfib := (phaseProj_partialTrace_eq_iff_constantFiber (subspacePole c) A).mp
      (hblind A hle) (fun _ => false) (fun j => decide (j.1 = i₀))
    have hpos : 0 < fiberCount (subspacePole c) A (fun _ => false) := by
      unfold fiberCount
      refine Finset.card_pos.mpr ⟨fun _ => false, ?_⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      have hm0 : merge A (fun _ => false) (fun _ => false) = fun _ => false := by
        funext i; dsimp [merge]; by_cases hi : i ∈ A <;> simp [hi]
      rw [hm0]
      unfold subspacePole
      simp [parityDot_zero_vec]
    have hzero : fiberCount (subspacePole c) A (fun j => decide (j.1 = i₀)) = 0 := by
      unfold fiberCount
      rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
      intro xB _ hmem
      have hall0 : ∀ j : Fin m, parityDot (c j) (merge A (fun j => decide (j.1 = i₀)) xB) = 0 :=
        of_decide_eq_true hmem
      have hp0 : parityDot cu (merge A (fun j => decide (j.1 = i₀)) xB) = 0 := by
        dsimp [cu]
        rw [parityDot_dualComb]
        refine Finset.sum_eq_zero fun j _ => ?_
        rw [hall0 j, mul_zero]
      have hp1 : parityDot cu (merge A (fun j => decide (j.1 = i₀)) xB) = 1 := by
        unfold parityDot
        rw [Finset.sum_eq_single i₀]
        · dsimp [merge]
          simp [hi₀_A, hi₀_eq1, b2z]
        · intro i _ hne
          by_cases hi : i ∈ A
          · dsimp [merge]; simp [hi, hne, b2z]
          · have hci0 : cu i = 0 := by
              by_contra hci
              exact hi (Finset.mem_filter.mpr ⟨Finset.mem_univ i, hci⟩)
            rw [hci0, zero_mul]
        · intro hnot
          exact False.elim (hnot (Finset.mem_univ i₀))
      rw [hp1] at hp0
      exact one_ne_zero hp0
    omega
  · intro hwt A hA
    rw [phaseProj_partialTrace_eq_iff_constantFiber]
    let M : Fin m → (Aᶜ : Finset (Fin n)) → ZMod 2 := fun j v => c j v.1
    have hM_nz : ∀ u : Fin m → ZMod 2, u ≠ 0 →
        ∃ v : (Aᶜ : Finset (Fin n)), ∑ j : Fin m, u j * M j v ≠ 0 := by
      intro u hu
      obtain ⟨w, hw_supp, hwA⟩ :=
        exists_mem_not_mem_of_card_lt (lt_of_le_of_lt hA (hwt u hu))
      exact ⟨⟨w, Finset.mem_compl.mpr hwA⟩, (Finset.mem_filter.mp hw_supp).2⟩
    intro xA yA
    let δ : Fin m → ZMod 2 := fun j =>
      parityDot (c j) (merge A yA (fun _ => false)) -
        parityDot (c j) (merge A xA (fun _ => false))
    obtain ⟨z₀, hz₀⟩ := exists_preimage_of_all_comb_nonzero m M hM_nz δ
    let τ : ((Aᶜ : Finset (Fin n)) → Bool) ≃ ((Aᶜ : Finset (Fin n)) → Bool) :=
      { toFun := fun xB v => xor (xB v) (decide (z₀ v = 1))
        invFun := fun yB v => xor (yB v) (decide (z₀ v = 1))
        left_inv := fun xB => by funext v; dsimp; cases xB v <;> cases decide (z₀ v = 1) <;> rfl
        right_inv := fun yB => by funext v; dsimp; cases yB v <;> cases decide (z₀ v = 1) <;> rfl }
    have hdot_τ : ∀ (j : Fin m) (xB : (Aᶜ : Finset (Fin n)) → Bool),
        parityDot (c j) (merge A yA (τ xB)) = parityDot (c j) (merge A xA xB) := by
      intro j xB
      have hmerge_diff : parityDot (c j) (merge A yA (τ xB)) =
          parityDot (c j) (merge A yA xB) +
            ∑ v : (Aᶜ : Finset (Fin n)), c j v.1 * z₀ v := by
        have hpt : ∀ i : Fin n,
            c j i * b2z (merge A yA (τ xB) i) =
              c j i * b2z (merge A yA xB i) +
                c j i * (if hi : i ∈ Aᶜ then z₀ ⟨i, hi⟩ else 0) := by
          intro i
          by_cases hiA : i ∈ A
          · simp [merge, hiA]
          · have hiAc : i ∈ Aᶜ := Finset.mem_compl.mpr hiA
            dsimp [merge, τ]
            simp only [hiA, hiAc, ↓reduceDIte, b2z_xor, b2z_decide_eq_one]
            ring
        have hsum_compl :
            (∑ i : Fin n, c j i * (if hi : i ∈ Aᶜ then z₀ ⟨i, hi⟩ else 0)) =
              ∑ v : (Aᶜ : Finset (Fin n)), c j v.1 * z₀ v := by
          rw [← Finset.sum_subset (Finset.subset_univ (Aᶜ : Finset (Fin n)))]
          · refine Finset.sum_bij
              (fun (i : Fin n) (hi : i ∈ Aᶜ) => (⟨i, hi⟩ : (Aᶜ : Finset (Fin n))))
              (fun _ _ => Finset.mem_univ _)
              (fun a₁ _ a₂ _ h => congrArg Subtype.val h)
              (fun b _ => ⟨b.1, b.2, rfl⟩)
              (fun i hi => by simp [hi])
          · intro i _ hnot
            simp [hnot]
        unfold parityDot
        simp_rw [hpt, Finset.sum_add_distrib, hsum_compl]
      rw [hmerge_diff, hz₀ j, parityDot_merge_shift (c j) A xA yA xB]
      dsimp [δ]
      have hc2 := htwo_z2 (parityDot (c j) (merge A yA (fun _ => false)) -
        parityDot (c j) (merge A xA (fun _ => false)))
      linear_combination hc2
    have hpole_τ : ∀ xB : (Aᶜ : Finset (Fin n)) → Bool,
        subspacePole c (merge A yA (τ xB)) = subspacePole c (merge A xA xB) := by
      intro xB
      unfold subspacePole
      simp_rw [hdot_τ]
    unfold fiberCount
    refine Finset.card_bij (fun xB _ => τ xB) ?_ ?_ ?_
    · intro xB hxB
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hxB ⊢
      rw [hpole_τ xB, hxB]
    · intro xB₁ _ xB₂ _ heq
      exact τ.injective heq
    · intro yB hyB
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hyB
      refine ⟨τ.symm yB, ?_, τ.apply_symm_apply yB⟩
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rw [← hpole_τ (τ.symm yB), τ.apply_symm_apply, hyB]

/-- Recursive Solomon–Stiffler / Griesmer minimum length `g(m, d) = ∑_{j=0}^{m-1} ⌈d / 2^j⌉`. -/
def griesmerMin : ℕ → ℕ → ℕ
  | 0, _ => 0
  | m + 1, d => d + griesmerMin m ((d + 1) / 2)

/-- Hamming weight of `f : α → ZMod 2` restricted to an arbitrary coordinate finset `S`. -/
def wtOn {α : Type*} (S : Finset α) (f : α → ZMod 2) : ℕ :=
  (S.filter (fun i => f i ≠ 0)).card

lemma exists_min_nat_on_finset {α : Type*} (s : Finset α) (f : α → ℕ) (hs : s.Nonempty) :
    ∃ x ∈ s, ∀ y ∈ s, f x ≤ f y := by
  classical
  induction s using Finset.induction_on with
  | empty => exact False.elim (Finset.not_nonempty_empty hs)
  | @insert a t _ ih =>
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨a, Finset.mem_singleton_self a, fun y hy => by rw [Finset.mem_singleton.mp hy]⟩
    · obtain ⟨x, hxt, hmin⟩ := ih hne
      by_cases hle : f a ≤ f x
      · refine ⟨a, Finset.mem_insert_self a t, fun y hy => ?_⟩
        rcases Finset.mem_insert.mp hy with rfl | hyt
        · exact le_rfl
        · exact le_trans hle (hmin y hyt)
      · refine ⟨x, Finset.mem_insert_of_mem hxt, fun y hy => ?_⟩
        rcases Finset.mem_insert.mp hy with rfl | hyt
        · omega
        · exact hmin y hyt

lemma griesmer_lower_on_finset :
    ∀ (m : ℕ) {α : Type*} [DecidableEq α] (S : Finset α) {d : ℕ} (_hd : 1 ≤ d)
      (c : Fin m → α → ZMod 2),
      (∀ u : Fin m → ZMod 2, u ≠ 0 → d ≤ wtOn S (fun i => ∑ j : Fin m, u j * c j i)) →
      griesmerMin m d ≤ S.card
  | 0, _, _, S, _, _, _, _ => Nat.zero_le S.card
  | m + 1, α, _, S, d, hd, c, hwt => by
    let comb : (Fin (m + 1) → ZMod 2) → α → ZMod 2 :=
      fun u i => ∑ j : Fin (m + 1), u j * c j i
    let U_nz : Finset (Fin (m + 1) → ZMod 2) := Finset.univ.filter (fun u => u ≠ 0)
    have hne_U : U_nz.Nonempty := by
      refine ⟨fun _ => 1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩⟩
      intro h0
      exact one_ne_zero (congrFun h0 0)
    obtain ⟨uStar, huStar_mem, huStar_min⟩ :=
      exists_min_nat_on_finset U_nz (fun u => wtOn S (comb u)) hne_U
    have huStar_ne : uStar ≠ 0 := (Finset.mem_filter.mp huStar_mem).2
    let fStar := comb uStar
    let wStar := wtOn S fStar
    have hdw : d ≤ wStar := hwt uStar huStar_ne
    have hex_r : ∃ r₀ : Fin (m + 1), uStar r₀ ≠ 0 := by
      by_contra hall
      apply huStar_ne
      funext r
      by_contra hnr
      exact hall ⟨r, hnr⟩
    obtain ⟨r₀, hr₀_ne⟩ := hex_r
    have hr₀1 : uStar r₀ = 1 := (zmod2_ne_zero_iff (uStar r₀)).mp hr₀_ne
    let σ : Equiv.Perm (Fin (m + 1)) := Equiv.swap 0 r₀
    let c' : Fin m → α → ZMod 2 := fun j i => c (σ j.succ) i
    let S' : Finset α := S.filter (fun i => fStar i = 0)
    have hcard_split : S'.card + wStar = S.card := by
      dsimp [S', wStar, wtOn]
      exact Finset.card_filter_add_card_filter_not (fun i => fStar i = 0)
    have hc'_wt : ∀ v : Fin m → ZMod 2, v ≠ 0 →
        (d + 1) / 2 ≤ wtOn S' (fun i => ∑ j : Fin m, v j * c' j i) := by
      intro v hv
      let w₀ : Fin (m + 1) → ZMod 2 := Fin.cases 0 v
      let u₀ : Fin (m + 1) → ZMod 2 := fun r => w₀ (σ.symm r)
      have hu₀_ne : u₀ ≠ 0 := by
        intro h0
        apply hv
        funext j
        have hj := congrFun h0 (σ j.succ)
        dsimp [u₀, w₀] at hj
        rw [σ.symm_apply_apply] at hj
        exact hj
      have hu₀_add_ne : u₀ + uStar ≠ 0 := by
        intro h0
        have hr := congrFun h0 r₀
        have hu₀_r₀ : u₀ r₀ = 0 := by
          dsimp [u₀, σ]
          rw [Equiv.swap_apply_right]
          rfl
        simp only [Pi.add_apply, hu₀_r₀, hr₀1, zero_add, Pi.zero_apply] at hr
        exact one_ne_zero hr
      let h : α → ZMod 2 := fun i => ∑ j : Fin m, v j * c' j i
      have h_eq : comb u₀ = h := by
        funext i
        dsimp [comb, u₀, h, c']
        rw [← Equiv.sum_comp σ (fun r => w₀ (σ.symm r) * c r i)]
        simp_rw [σ.symm_apply_apply]
        rw [Fin.sum_univ_succ]
        simp [w₀]
      have h_add_eq : comb (u₀ + uStar) = fun i => h i + fStar i := by
        funext i
        have hlin : comb (u₀ + uStar) i = comb u₀ i + comb uStar i := by
          dsimp [comb]
          simp only [add_mul, Finset.sum_add_distrib]
        rw [hlin, h_eq]
      have hmin1 : wStar ≤ wtOn S h := by
        rw [← h_eq]
        exact huStar_min u₀ (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu₀_ne⟩)
      have hmin2 : wStar ≤ wtOn S (fun i => h i + fStar i) := by
        rw [← h_add_eq]
        exact huStar_min (u₀ + uStar)
          (Finset.mem_filter.mpr ⟨Finset.mem_univ _, hu₀_add_ne⟩)
      have hwt_id : wtOn S h + wtOn S (fun i => h i + fStar i) =
          2 * wtOn S' h + wStar := by
        have hrew : ∀ g : α → ZMod 2, wtOn S g = ∑ i ∈ S, if g i ≠ 0 then 1 else 0 := by
          intro g; unfold wtOn; rw [Finset.card_filter]
        have hrew' : wtOn S' h = ∑ i ∈ S, if fStar i = 0 ∧ h i ≠ 0 then 1 else 0 := by
          dsimp [S']; unfold wtOn; rw [Finset.filter_filter, Finset.card_filter]
        rw [hrew h, hrew (fun i => h i + fStar i), hrew',
            show wStar = wtOn S fStar from rfl, hrew fStar]
        rw [Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        have hpt_z2 : ∀ a b : ZMod 2,
            (if a ≠ 0 then 1 else 0) + (if a + b ≠ 0 then 1 else 0) =
              2 * (if b = 0 ∧ a ≠ 0 then 1 else 0) + (if b ≠ 0 then 1 else 0) := by
          decide
        exact hpt_z2 (h i) (fStar i)
      change (d + 1) / 2 ≤ wtOn S' h
      omega
    have hrec := griesmer_lower_on_finset m S' (by omega : 1 ≤ (d + 1) / 2) c' hc'_wt
    dsimp [griesmerMin]
    omega

/-- **All-Codimension Recursive Solomon–Stiffler / Griesmer Lower Bound (`∀ m k n : ℕ`):**
every linearly independent codimension-`m` binary parity system `c : Fin m → Fin n → ZMod 2` whose
`phaseProj (subspacePole c) s` pair is `k`-site tomographically blind satisfies
`griesmerMin m (k + 1) ≤ n` (`= ∑_{j=0}^{m-1} ⌈(k+1)/2^j⌉`). -/
theorem allCodim_griesmer_lower_bound {n k m : ℕ}
    (c : Fin m → Fin n → ZMod 2)
    (hindep : ∀ u : Fin m → ZMod 2, u ≠ 0 → dualComb c u ≠ 0)
    (hblind : ∀ (A : Finset (Fin n)), A.card ≤ k →
      partialTrace n A (phaseProj (subspacePole c) false) =
        partialTrace n A (phaseProj (subspacePole c) true)) :
    griesmerMin m (k + 1) ≤ n := by
  have hwt := (allCodim_k_site_blind_iff_dual_distance c hindep).mp hblind
  have hS := griesmer_lower_on_finset m (Finset.univ : Finset (Fin n))
    (by omega : 1 ≤ k + 1) c (fun u hu => hwt u hu)
  simpa using hS

/-- Equipartition cardinality of the kernel of any surjective `𝔽₂`-parity map `cRest` on `{0,1}^n`:
`2^m · |{x | ∀ j < m, cRest_j · x = 0}| = 2^n`. -/
lemma card_zero_fiber_mul_pow {n m : ℕ} (cRest : Fin m → Fin n → ZMod 2)
    (hindep : ∀ u : Fin m → ZMod 2, u ≠ 0 → dualComb cRest u ≠ 0) :
    (Finset.univ.filter (fun x : Fin n → Bool =>
      ∀ j : Fin m, parityDot (cRest j) x = 0)).card * 2 ^ m = 2 ^ n := by
  have htwo_z2 : ∀ a : ZMod 2, a + a = 0 := by intro a; revert a; decide
  let P : (Fin n → Bool) → (Fin m → ZMod 2) := fun x j => parityDot (cRest j) x
  have hM_nz : ∀ u : Fin m → ZMod 2, u ≠ 0 →
      ∃ i : Fin n, ∑ j : Fin m, u j * cRest j i ≠ 0 := by
    intro u hu
    by_contra hall
    apply hindep u hu
    funext i
    by_contra hni
    exact hall ⟨i, hni⟩
  let F : (Fin m → ZMod 2) → Finset (Fin n → Bool) :=
    fun s => Finset.univ.filter (fun x => P x = s)
  have hcard_eq : ∀ s : Fin m → ZMod 2, (F s).card = (F 0).card := by
    intro s
    obtain ⟨z₀, hz₀⟩ := exists_preimage_of_all_comb_nonzero m cRest hM_nz s
    let τ : (Fin n → Bool) ≃ (Fin n → Bool) :=
      { toFun := fun x i => xor (x i) (decide (z₀ i = 1))
        invFun := fun y i => xor (y i) (decide (z₀ i = 1))
        left_inv := fun x => by funext i; dsimp; cases x i <;> cases decide (z₀ i = 1) <;> rfl
        right_inv := fun y => by funext i; dsimp; cases y i <;> cases decide (z₀ i = 1) <;> rfl }
    have hP_τ : ∀ x : Fin n → Bool, P (τ x) = P x + s := by
      intro x
      funext j
      dsimp [P, τ]
      unfold parityDot
      simp_rw [b2z_xor, b2z_decide_eq_one, mul_add, Finset.sum_add_distrib]
      rw [hz₀ j]
    refine Finset.card_bij (fun y _ => τ y) ?_ ?_ ?_
    · intro y hy
      simp only [F, Finset.mem_filter, Finset.mem_univ, true_and] at hy ⊢
      rw [hP_τ y, hy]
      funext j
      dsimp
      exact htwo_z2 (s j)
    · intro y₁ _ y₂ _ heq
      exact τ.injective heq
    · intro x hx
      simp only [F, Finset.mem_filter, Finset.mem_univ, true_and] at hx
      refine ⟨τ.symm x, ?_, τ.apply_symm_apply x⟩
      simp only [F, Finset.mem_filter, Finset.mem_univ, true_and]
      change P (τ x) = s
      rw [hP_τ x, hx, zero_add]
  have hunion : (Finset.univ : Finset (Fin n → Bool)) =
      Finset.univ.biUnion F := by
    ext x
    simp [F]
  have hdisj : ∀ s₁ ∈ (Finset.univ : Finset (Fin m → ZMod 2)),
      ∀ s₂ ∈ (Finset.univ : Finset (Fin m → ZMod 2)), s₁ ≠ s₂ → Disjoint (F s₁) (F s₂) := by
    intro s₁ _ s₂ _ hne
    rw [Finset.disjoint_left]
    intro x hx₁ hx₂
    have h1 := (Finset.mem_filter.mp hx₁).2
    have h2 := (Finset.mem_filter.mp hx₂).2
    exact hne (h1.symm.trans h2)
  have htot : (Finset.univ : Finset (Fin n → Bool)).card =
      ∑ s : Fin m → ZMod 2, (F s).card := by
    rw [hunion, Finset.card_biUnion hdisj]
  simp_rw [hcard_eq] at htot
  rw [Finset.sum_const, smul_eq_mul, mul_comm] at htot
  have hcard_n : (Finset.univ : Finset (Fin n → Bool)).card = 2 ^ n := by
    simp [Fintype.card_pi]
  have hcard_m : (Finset.univ : Finset (Fin m → ZMod 2)).card = 2 ^ m := by
    simp [Fintype.card_pi]
  have hF0 : F 0 = Finset.univ.filter (fun x : Fin n → Bool =>
      ∀ j : Fin m, parityDot (cRest j) x = 0) := by
    ext x
    simp only [F, P, Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h j => congrFun h j, fun h => funext h⟩
  rw [hcard_n, hcard_m, hF0] at htot
  exact htot.symm

/-- **Universal All-Codimension `(1 + m)` Chiral Pauli Signal Law (`∓ 2^(-m)`, `∀ m, k, n`):**
for **any** `(1 + m)` parity system `c = Fin.cases (griesmerC1 n k) cRest` (`n ≥ k + 1`) where
`cRest : Fin m → Fin n → ZMod 2` vanishes at cell `0` and is linearly independent:
1. `tr(phaseProj (subspacePole c) false * W_n(Y₀ Z₁ ⋯ Z_k)) = +1 / 2^m`,
2. `tr(phaseProj (subspacePole c) true  * W_n(Y₀ Z₁ ⋯ Z_k)) = -1 / 2^m`, and
3. whenever `1 ≤ m` (total codimension `≥ 2`), `phaseProj (subspacePole c) s` escapes **every**
   `SignedStabiliser n L`! -/
theorem allCodim_chiral_signal_eq_and_not_stabiliser {n k m : ℕ}
    (hn : k + 1 ≤ n) (cRest : Fin m → Fin n → ZMod 2)
    (hc0_zero : ∀ j : Fin m, cRest j ⟨0, by omega⟩ = 0)
    (hindep : ∀ u : Fin m → ZMod 2, u ≠ 0 → dualComb cRest u ≠ 0) :
    let c : Fin (m + 1) → Fin n → ZMod 2 := Fin.cases (griesmerC1 n k) cRest
    (phaseProj (subspacePole c) false * pauliWord n (vY0Zk n k)).trace =
      (1 : ℂ) / (2 : ℂ) ^ m ∧
    (phaseProj (subspacePole c) true * pauliWord n (vY0Zk n k)).trace =
      -((1 : ℂ) / (2 : ℂ) ^ m) ∧
    (1 ≤ m → ∀ (s : Bool) (L : Submodule (ZMod 2) (V n)) [Fintype L] (S : SignedStabiliser n L),
      phaseProj (subspacePole c) s ≠ normProj S) := by
  intro c
  have hn1 : 1 ≤ n := by omega
  let i₀ : Fin n := ⟨0, hn1⟩
  let pole := subspacePole c
  have hc1_eq_par1 : ∀ x : Fin n → Bool, parityDot (griesmerC1 n k) x = par1Z2 k x := by
    intro x
    unfold parityDot par1Z2 griesmerC1 S1Set
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl fun i _ => ?_
    by_cases hi : i.val ≤ k <;> simp [hi]
  have hc1_i0 : griesmerC1 n k i₀ = 1 := by simp [griesmerC1, i₀]
  have hpole_iff : ∀ x : Fin n → Bool,
      pole x = true ↔
        (parityDot (griesmerC1 n k) x = 0 ∧ ∀ j : Fin m, parityDot (cRest j) x = 0) := by
    intro x
    dsimp [pole, subspacePole]
    rw [decide_eq_true_eq]
    exact ⟨fun h => ⟨h 0, fun j => h j.succ⟩, fun ⟨h0, hs⟩ => Fin.cases h0 hs⟩
  have eval_s : ∀ s : Bool,
      (phaseProj pole s * pauliWord n (vY0Zk n k)).trace =
        if s then -((1 : ℂ) / (2 : ℂ) ^ m) else (1 : ℂ) / (2 : ℂ) ^ m := by
    intro s
    let f : (Fin n → Bool) → ℂ := fun x =>
      (phaseVec pole s x * star (phaseVec pole s (flipAt i₀ x))) *
        (Complex.I * signOfZ2 (par1Z2 k x))
    have htrace : (phaseProj pole s * pauliWord n (vY0Zk n k)).trace =
        ((2 : ℂ) ^ n)⁻¹ * ∑ x : Fin n → Bool, f x := by
      simp only [Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, phaseProj, of_apply]
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_eq_single (flipAt i₀ x)]
      · rw [pauliWord_vY0Zk_entry hn1]
        dsimp [f, i₀]
        simp only [↓reduceIte]
        ring
      · intro y _ hne
        rw [pauliWord_vY0Zk_entry hn1]
        dsimp [i₀] at hne
        simp [hne]
      · intro hnot
        exact False.elim (hnot (Finset.mem_univ _))
    let T_z := Finset.univ.filter (fun x : Fin n → Bool =>
      ∀ j : Fin m, parityDot (cRest j) x = 0)
    let T_nz := Finset.univ.filter (fun x : Fin n → Bool =>
      ¬ (∀ j : Fin m, parityDot (cRest j) x = 0))
    have hsplit : (∑ x : Fin n → Bool, f x) = (∑ x ∈ T_z, f x) + (∑ x ∈ T_nz, f x) := by
      dsimp [T_z, T_nz]
      exact (Finset.sum_filter_add_sum_filter_not Finset.univ
        (fun x => ∀ j : Fin m, parityDot (cRest j) x = 0) f).symm
    have hrest_flip : ∀ (j : Fin m) (x : Fin n → Bool),
        parityDot (cRest j) (flipAt i₀ x) = parityDot (cRest j) x := by
      intro j x
      rw [parityDot_flipAt, hc0_zero j, add_zero]
    have hnz_zero : (∑ x ∈ T_nz, f x) = 0 := by
      refine complex_sum_eq_zero_of_involution T_nz (flipAt i₀) ?_ ?_ f ?_
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
        intro hall
        exact hx fun j => (hrest_flip j x).symm.trans (hall j)
      · intro x _; exact flipAt_invol i₀ x
      · intro x hx
        simp only [T_nz, Finset.mem_filter, Finset.mem_univ, true_and] at hx
        have hpole1 : pole x = false :=
          Bool.eq_false_iff.mpr fun h => hx ((hpole_iff x).mp h).2
        have hpole2 : pole (flipAt i₀ x) = false :=
          Bool.eq_false_iff.mpr fun h =>
            hx fun j => (hrest_flip j x).symm.trans (((hpole_iff _).mp h).2 j)
        dsimp [f]
        rw [flipAt_invol]
        unfold phaseVec
        have hi0_in1 : i₀ ∈ S1Set n k := by simp [S1Set, i₀]
        simp only [hpole1, hpole2, Bool.false_eq_true, ↓reduceIte, par1Z2_flipAt, hi0_in1,
          one_mul]
        rcases zmod2_cases (par1Z2 k x) with h1 | h1
        · rw [h1]; norm_num [signOfZ2]
        · rw [h1]; have h11 : (1 + 1 : ZMod 2) = 0 := by decide
          rw [h11]; norm_num [signOfZ2]
    have hz_const : ∀ x ∈ T_z, f x = if s then (-1 : ℂ) else 1 := by
      intro x hx
      simp only [T_z, Finset.mem_filter, Finset.mem_univ, true_and] at hx
      have hx_flip : ∀ j : Fin m, parityDot (cRest j) (flipAt i₀ x) = 0 :=
        fun j => (hrest_flip j x).trans (hx j)
      dsimp [f]
      rcases zmod2_cases (par1Z2 k x) with h1 | h1
      · have hc1_x : parityDot (griesmerC1 n k) x = 0 := (hc1_eq_par1 x).trans h1
        have hc1_flip : parityDot (griesmerC1 n k) (flipAt i₀ x) = 1 := by
          rw [parityDot_flipAt, hc1_x, hc1_i0, zero_add]
        have hpole1 : pole x = true := (hpole_iff x).mpr ⟨hc1_x, hx⟩
        have hpole2 : pole (flipAt i₀ x) = false :=
          Bool.eq_false_iff.mpr fun h => one_ne_zero (hc1_flip.symm.trans ((hpole_iff _).mp h).1)
        unfold phaseVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
      · have hc1_x : parityDot (griesmerC1 n k) x = 1 := (hc1_eq_par1 x).trans h1
        have hc1_flip : parityDot (griesmerC1 n k) (flipAt i₀ x) = 0 := by
          rw [parityDot_flipAt, hc1_x, hc1_i0]; decide
        have hpole1 : pole x = false :=
          Bool.eq_false_iff.mpr fun h => one_ne_zero (hc1_x.symm.trans ((hpole_iff _).mp h).1)
        have hpole2 : pole (flipAt i₀ x) = true := (hpole_iff _).mpr ⟨hc1_flip, hx_flip⟩
        unfold phaseVec
        rw [hpole1, hpole2, h1]
        cases s <;> simp [signOfZ2]
    have hcard_z : (T_z.card : ℂ) * (2 : ℂ) ^ m = (2 : ℂ) ^ n := by
      exact_mod_cast card_zero_fiber_mul_pow cRest hindep
    have hsum_z : (∑ x ∈ T_z, f x) = (T_z.card : ℂ) * (if s then (-1 : ℂ) else 1) := by
      rw [Finset.sum_congr rfl hz_const, Finset.sum_const, nsmul_eq_mul]
    rw [htrace, hsplit, hnz_zero, add_zero, hsum_z]
    have h2n_ne : ((2 : ℂ) ^ n) ≠ 0 := pow_ne_zero n two_ne_zero
    rw [← hcard_z] at h2n_ne ⊢
    have hTz_ne : (T_z.card : ℂ) ≠ 0 := fun h => h2n_ne (by rw [h, zero_mul])
    have h2m_ne : ((2 : ℂ) ^ m) ≠ 0 := pow_ne_zero m two_ne_zero
    have hinv : ((T_z.card : ℂ) * (2 : ℂ) ^ m)⁻¹ * (T_z.card : ℂ) = (1 : ℂ) / (2 : ℂ) ^ m := by
      have hne_prod : ((T_z.card : ℂ) * (2 : ℂ) ^ m) ≠ 0 := mul_ne_zero hTz_ne h2m_ne
      refine mul_left_cancel₀ hne_prod ?_
      calc ((T_z.card : ℂ) * (2 : ℂ) ^ m) * (((T_z.card : ℂ) * (2 : ℂ) ^ m)⁻¹ * (T_z.card : ℂ))
          = (((T_z.card : ℂ) * (2 : ℂ) ^ m) * ((T_z.card : ℂ) * (2 : ℂ) ^ m)⁻¹) *
              (T_z.card : ℂ) := (mul_assoc _ _ _).symm
        _ = 1 * (T_z.card : ℂ) := by rw [mul_inv_cancel₀ hne_prod]
        _ = (T_z.card : ℂ) * (((2 : ℂ) ^ m) * ((1 : ℂ) / (2 : ℂ) ^ m)) := by
              rw [one_div, mul_inv_cancel₀ h2m_ne]; ring
        _ = ((T_z.card : ℂ) * (2 : ℂ) ^ m) * ((1 : ℂ) / (2 : ℂ) ^ m) := (mul_assoc _ _ _).symm
    cases s
    · simp only [Bool.false_eq_true, ↓reduceIte, mul_one, hinv]
    · simp only [↓reduceIte, mul_neg, mul_one, hinv]
  have hf := eval_s false
  have ht := eval_s true
  simp only [Bool.false_eq_true, ↓reduceIte] at hf ht
  refine ⟨hf, ht, ?_⟩
  intro hm1 s L _ S heq
  have htri := stabiliser_normProj_pauli_trace_trichotomy S (vY0Zk n k)
  rw [← heq] at htri
  have hgt1_nat : 1 < (2 : ℕ) ^ m :=
    Nat.pow_lt_pow_right (by decide : 1 < 2) (by omega : 0 < m)
  have h2m_ne : ((2 : ℂ) ^ m) ≠ 0 := pow_ne_zero m two_ne_zero
  have h2m_ne_one : ((2 : ℂ) ^ m) ≠ 1 := by
    intro h1
    have hnat : (2 : ℕ) ^ m = 1 := by exact_mod_cast h1
    omega
  have h2m_ne_neg_one : ((2 : ℂ) ^ m) ≠ -1 := by
    intro hm
    have hcast2 : ((2 : ℂ) ^ m) = (((2 : ℕ) ^ m : ℕ) : ℂ) := (Nat.cast_pow 2 m).symm
    rw [hcast2] at hm
    have h1 : (((2 : ℕ) ^ m + 1 : ℕ) : ℂ) = 0 := by
      rw [Nat.cast_add, Nat.cast_one, hm]
      ring
    have hnat : (2 : ℕ) ^ m + 1 = 0 := by exact_mod_cast h1
    omega
  cases s
  · rw [hf] at htri
    rcases htri with h0 | h1 | hm1'
    · exact (div_ne_zero one_ne_zero h2m_ne) h0
    · exact h2m_ne_one ((div_eq_one_iff_eq h2m_ne).mp h1).symm
    · have hmul : ((1 : ℂ) / (2 : ℂ) ^ m) * (2 : ℂ) ^ m = (-1 : ℂ) * (2 : ℂ) ^ m :=
        congrArg (fun z : ℂ => z * (2 : ℂ) ^ m) hm1'
      rw [div_mul_cancel₀ _ h2m_ne, neg_one_mul] at hmul
      exact h2m_ne_neg_one (neg_eq_iff_eq_neg.mp hmul.symm)
  · rw [ht] at htri
    rcases htri with h0 | h1 | hm1'
    · exact (neg_ne_zero.mpr (div_ne_zero one_ne_zero h2m_ne)) h0
    · have hmul : (- -((1 : ℂ) / (2 : ℂ) ^ m)) * (2 : ℂ) ^ m = (-1 : ℂ) * (2 : ℂ) ^ m :=
        congrArg (fun z : ℂ => (-z) * (2 : ℂ) ^ m) h1
      rw [neg_neg, div_mul_cancel₀ _ h2m_ne, neg_one_mul] at hmul
      exact h2m_ne_neg_one (neg_eq_iff_eq_neg.mp hmul.symm)
    · have hpos := neg_inj.mp hm1'
      exact h2m_ne_one ((div_eq_one_iff_eq h2m_ne).mp hpos).symm

/-- Griesmer-optimal 10-qubit `[7, 3, 4] ⊕ I₃` codimension-3 parity matrix achieving `k = 4`
(`d = 5`) tomographic blindness (strictly beating Plotkin's `n = 9`, which Griesmer proves impossible!):
- Row `0`: `[1, 1, 1, 1, 1, 0, 0, 0, 0, 0]` (`= griesmerC1 10 4`),
- Row `1`: `[0, 0, 1, 0, 1, 1, 0, 1, 1, 0]` (vanishes at cell `0`),
- Row `2`: `[0, 0, 0, 1, 1, 0, 1, 1, 0, 1]` (vanishes at cell `0`). -/
def simplexPlusId10Rest : Fin 2 → Fin 10 → ZMod 2
  | 0 => ![0, 0, 1, 0, 1, 1, 0, 1, 1, 0]
  | 1 => ![0, 0, 0, 1, 1, 0, 1, 1, 0, 1]

def simplexPlusId10 : Fin 3 → Fin 10 → ZMod 2 :=
  Fin.cases (griesmerC1 10 4) simplexPlusId10Rest

/-- **Strict Griesmer-over-Plotkin Threshold Theorem at Codimension `m = 3, k = 4` (`n = 10 > 9`):**
1. Plotkin's weight-sum bound `(7 * 5 + 3) / 4 = 9` permits `n = 9`, yet `griesmerMin 3 5 = 10`
   proves **no** 3-check binary chiral code on `n = 9` qubits can be 4-site tomographically blind!
2. On `n = 10` qubits, `simplexPlusId10` (`[7, 3, 4] ⊕ I₃`) **attains** 4-site tomographic blindness
   across all `∑_{j=0}^4 C(10, j) = 386` reduced density matrices, achieves exact chiral expectation
   `± 1/4` on 5-body `Y₀ Z₁ Z₂ Z₃ Z₄`, and escapes **every** `SignedStabiliser 10 L`! -/
theorem codim3_plotkin_strict_gap_at_k4 :
    (7 * 5 + 3) / 4 = 9 ∧
    griesmerMin 3 5 = 10 ∧
    (¬ ∃ c : Fin 3 → Fin 9 → ZMod 2,
      (∀ u : Fin 3 → ZMod 2, u ≠ 0 → dualComb c u ≠ 0) ∧
      ∀ (A : Finset (Fin 9)), A.card ≤ 4 →
        partialTrace 9 A (phaseProj (subspacePole c) false) =
          partialTrace 9 A (phaseProj (subspacePole c) true)) ∧
    ((∀ (A : Finset (Fin 10)), A.card ≤ 4 →
        partialTrace 10 A (phaseProj (subspacePole simplexPlusId10) false) =
          partialTrace 10 A (phaseProj (subspacePole simplexPlusId10) true)) ∧
      (phaseProj (subspacePole simplexPlusId10) false * pauliWord 10 (vY0Zk 10 4)).trace =
        (1 : ℂ) / 4 ∧
      (phaseProj (subspacePole simplexPlusId10) true * pauliWord 10 (vY0Zk 10 4)).trace =
        -((1 : ℂ) / 4) ∧
      (∀ (s : Bool) (L : Submodule (ZMod 2) (V 10)) [Fintype L] (S : SignedStabiliser 10 L),
        phaseProj (subspacePole simplexPlusId10) s ≠ normProj S)) := by
  refine ⟨by decide, rfl, ?_, ?_⟩
  · rintro ⟨c, hindep, hblind⟩
    have hle := allCodim_griesmer_lower_bound (k := 4) c hindep hblind
    change 10 ≤ 9 at hle
    omega
  · have hwt10 : ∀ u : Fin 3 → ZMod 2, u ≠ 0 → 5 ≤ hammingWt (dualComb simplexPlusId10 u) := by
      decide
    have hindep10 : ∀ u : Fin 3 → ZMod 2, u ≠ 0 → dualComb simplexPlusId10 u ≠ 0 := by
      intro u hu hc0
      have hw := hwt10 u hu
      rw [hc0] at hw
      have hz : hammingWt (0 : Fin 10 → ZMod 2) = 0 := by unfold hammingWt suppSet; simp
      omega
    have hblind10 := (allCodim_k_site_blind_iff_dual_distance (k := 4) simplexPlusId10 hindep10).mpr
      hwt10
    have hc0_rest : ∀ j : Fin 2, simplexPlusId10Rest j ⟨0, by decide⟩ = 0 := by
      decide
    have hindep_rest : ∀ u : Fin 2 → ZMod 2, u ≠ 0 → dualComb simplexPlusId10Rest u ≠ 0 := by
      intro u hu h0
      have hb : ∀ v : Fin 2 → ZMod 2,
          v = 0 ∨ ∃ i : Fin 10, dualComb simplexPlusId10Rest v i ≠ 0 := by
        decide
      rcases hb u with rfl | ⟨i, hi⟩
      · exact hu rfl
      · exact hi (congrFun h0 i)
    have hsig := allCodim_chiral_signal_eq_and_not_stabiliser (n := 10) (k := 4) (m := 2)
      (by decide) simplexPlusId10Rest hc0_rest hindep_rest
    dsimp only at hsig
    have hpow4 : ((2 : ℂ) ^ 2) = 4 := by norm_num
    rw [hpow4] at hsig
    exact ⟨hblind10, hsig.1, hsig.2.1, hsig.2.2 (by decide)⟩

end AllCodimGriesmerAndChiralSignal

/-! ## 2. Drinfeld Conjugation 2-Braiding & Anomalous `n ∈ {1, 2, 4}` Global 1-Braiding Parity Iff -/

section Drinfeld2BraidingAndAnomalousOrder4

/-- Group conjugation `x ⊳ y = (x · y) · x⁻¹`. -/
def conjGroup {G : Type*} (mul : G → G → G) (inv : G → G) (x y : G) : G :=
  mul (mul x y) (inv x)

/-- Non-commuting Drinfeld / crossed-module conjugation 2-braiding phase
`c_conj(x, y) = B(x y x⁻¹, x) - B(x, y)` (reduces to `B(y, x) - B(x, y)` whenever `xy = yx`). -/
def drinfeldConjBraiding {G : Type*} (mul : G → G → G) (inv : G → G)
    (B : G → G → ℚ) (x y : G) : ℚ :=
  B (conjGroup mul inv x y) x - B x y

/-- Conjugation-functoriality 2-cell `η_x(y, z) = B(y, z) - B(x y x⁻¹, x z x⁻¹)`. -/
def drinfeldConj2Cell {G : Type*} (mul : G → G → G) (inv : G → G)
    (B : G → G → ℚ) (x y z : G) : ℚ :=
  B y z - B (conjGroup mul inv x y) (conjGroup mul inv x z)

/-- **Universal Non-Commuting Drinfeld Conjugation 2-Braiding Hexagon Theorem:**
on **any** group `(G, mul, one, inv)` where `B : G → G → ℚ` trivializes `Ω` mod `ℤ`
(`Ω - δB ∈ ℤ`), the 3-prism decomposition `(x y x⁻¹, x z x⁻¹, x) - (x y x⁻¹, x, z) + (x, y, z)`
proves that `(drinfeldConjBraiding, drinfeldConj2Cell)` satisfies the **non-commuting Drinfeld
hexagon identity mod `ℤ` across ALL triples `(x, y, z) ∈ G³`** (commuting or non-commuting!),
and `drinfeldConj2Cell` vanishes identically whenever `x` commutes with `y` and `z`. -/
theorem drinfeldConj2Braiding_hexagon_mod_int {G : Type*}
    (mul : G → G → G) (one : G) (inv : G → G)
    (hassoc : ∀ a b c, mul (mul a b) c = mul a (mul b c))
    (hone_r : ∀ a, mul a one = a)
    (hinv_l : ∀ a, mul (inv a) a = one)
    (hinv_r : ∀ a, mul a (inv a) = one)
    (Ω : G → G → G → ℚ) (B : G → G → ℚ)
    (hB : ∀ a b c : G, ∃ m : ℤ, Ω a b c - cobMagma mul B a b c = m) :
    (∀ x y z : G, ∃ m : ℤ,
      Ω (conjGroup mul inv x y) (conjGroup mul inv x z) x +
        drinfeldConjBraiding mul inv B x (mul y z) + Ω x y z -
        drinfeldConjBraiding mul inv B x y -
        Ω (conjGroup mul inv x y) x z -
        drinfeldConjBraiding mul inv B x z -
        drinfeldConj2Cell mul inv B x y z = m) ∧
    (∀ x y z : G, mul x y = mul y x → mul x z = mul z x →
      drinfeldConj2Cell mul inv B x y z = 0) := by
  have hconj_cancel : ∀ x u : G, mul (conjGroup mul inv x u) x = mul x u := by
    intro x u
    unfold conjGroup
    rw [hassoc (mul x u) (inv x) x, hinv_l x, hone_r]
  have hconj_mul : ∀ x y z : G,
      mul (conjGroup mul inv x y) (conjGroup mul inv x z) = conjGroup mul inv x (mul y z) := by
    intro x y z
    unfold conjGroup
    calc mul (mul (mul x y) (inv x)) (mul (mul x z) (inv x))
        = mul (mul x y) (mul (inv x) (mul (mul x z) (inv x))) := hassoc _ _ _
      _ = mul (mul x y) (mul (mul (inv x) (mul x z)) (inv x)) := by rw [← hassoc (inv x)]
      _ = mul (mul x y) (mul (mul (mul (inv x) x) z) (inv x)) := by rw [← hassoc (inv x) x z]
      _ = mul (mul x y) (mul (mul one z) (inv x)) := by rw [hinv_l x]
      _ = mul (mul x y) (mul z (inv x)) := by
            have hone_l : mul one z = z := by
              calc mul one z = mul (mul z (inv z)) z := by rw [hinv_r z]
                _ = mul z (mul (inv z) z) := hassoc _ _ _
                _ = z := by rw [hinv_l z, hone_r z]
            rw [hone_l]
      _ = mul (mul (mul x y) z) (inv x) := (hassoc _ _ _).symm
      _ = mul (mul x (mul y z)) (inv x) := by rw [hassoc x y z]
  refine ⟨?_, ?_⟩
  · intro x y z
    obtain ⟨m₁, hm₁⟩ := hB x y z
    obtain ⟨m₂, hm₂⟩ := hB (conjGroup mul inv x y) x z
    obtain ⟨m₃, hm₃⟩ := hB (conjGroup mul inv x y) (conjGroup mul inv x z) x
    unfold cobMagma at hm₁ hm₂ hm₃
    rw [hconj_cancel x y] at hm₂
    rw [hconj_mul x y z, hconj_cancel x z] at hm₃
    refine ⟨m₃ - m₂ + m₁, ?_⟩
    unfold drinfeldConjBraiding drinfeldConj2Cell
    push_cast
    linear_combination hm₃ - hm₂ + hm₁
  · intro x y z hxy hxz
    have hcy : conjGroup mul inv x y = y := by
      unfold conjGroup
      rw [hxy, hassoc y x (inv x), hinv_r x, hone_r y]
    have hcz : conjGroup mul inv x z = z := by
      unfold conjGroup
      rw [hxz, hassoc z x (inv x), hinv_r x, hone_r z]
    unfold drinfeldConj2Cell
    rw [hcy, hcz, sub_self]

/-- Instantiation on the MacLane–Whitehead crossed-module 2-group `Π₁(n, k)` (`∀ n > 0, ∀ k : ℤ`):
`transgression2Cochain` yields an explicit non-commuting Drinfeld conjugation 2-braiding across
**all** triples `(g₁, g₂, g₃) ∈ Π₁(n, k)³`. -/
theorem crossedModule_drinfeld_2braiding_w {n : ℕ} (hn : 0 < n) (k : ℤ) :
    letI : NeZero n := ⟨by omega⟩
    let Ω := fun g₁ g₂ g₃ : CrossedPi1 n => w (n := n) k (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)
    ∀ g₁ g₂ g₃ : CrossedPi1 n, ∃ m : ℤ,
      Ω (conjGroup (mulPi1 k) (invPi1 k) g₁ g₂) (conjGroup (mulPi1 k) (invPi1 k) g₁ g₃) g₁ +
        drinfeldConjBraiding (mulPi1 k) (invPi1 k) transgression2Cochain g₁ (mulPi1 k g₂ g₃) +
        Ω g₁ g₂ g₃ -
        drinfeldConjBraiding (mulPi1 k) (invPi1 k) transgression2Cochain g₁ g₂ -
        Ω (conjGroup (mulPi1 k) (invPi1 k) g₁ g₂) g₁ g₃ -
        drinfeldConjBraiding (mulPi1 k) (invPi1 k) transgression2Cochain g₁ g₃ -
        drinfeldConj2Cell (mulPi1 k) (invPi1 k) transgression2Cochain g₁ g₂ g₃ = m := by
  have : NeZero n := ⟨by omega⟩
  have hgrp := crossedModule_equivariant_and_peiffer hn k
  have hB : ∀ a b c : CrossedPi1 n, ∃ m : ℤ,
      w (n := n) k (projPi1 a) (projPi1 b) (projPi1 c) -
        cobMagma (mulPi1 k) transgression2Cochain a b c = m := by
    intro ⟨m₁, x⟩ ⟨m₂, y⟩ ⟨m₃, z⟩
    let u₁ : ZMod n := m₃.1 (-(y.val : ZMod n))
    let u₂ : ZMod n := m₃.1 (-((x + y).val : ZMod n))
    let u₃ : ZMod n := (mulPi1 k (m₂, y) (m₃, z)).1.1 (-(x.val : ZMod n))
    let u₄ : ZMod n := m₂.1 (-(x.val : ZMod n))
    have hsum_zmod : u₁ - u₂ + u₃ - u₄ =
        ((k * -((x.val : ℤ) * ((Q n y.val z.val : ℕ) : ℤ)) : ℤ) : ZMod n) := by
      dsimp [u₁, u₂, u₃, u₄, mulPi1, addM, actM, bdryToM, actPi2, rampM]
      rw [fin_add_val_cast_zmod x y]
      push_cast; ring
    obtain ⟨a₁, ha₁⟩ := zmodValRat_neg hn u₂
    obtain ⟨a₂, ha₂⟩ := zmodValRat_add hn u₁ (-u₂)
    obtain ⟨a₃, ha₃⟩ := zmodValRat_add hn (u₁ - u₂) u₃
    obtain ⟨a₄, ha₄⟩ := zmodValRat_neg hn u₄
    obtain ⟨a₅, ha₅⟩ := zmodValRat_add hn (u₁ - u₂ + u₃) (-u₄)
    obtain ⟨a₆, ha₆⟩ := zmodValRat_intCast hn (k * -((x.val : ℤ) * ((Q n y.val z.val : ℕ) : ℤ)))
    have hsub1 : u₁ + -u₂ = u₁ - u₂ := (sub_eq_add_neg u₁ u₂).symm
    have hsub2 : (u₁ - u₂ + u₃) + -u₄ = u₁ - u₂ + u₃ - u₄ := (sub_eq_add_neg _ u₄).symm
    rw [hsub1] at ha₂
    rw [hsub2, hsum_zmod, ha₆] at ha₅
    refine ⟨a₁ + a₂ + a₃ + a₄ + a₅ - a₆, ?_⟩
    have hproj12 : (mulPi1 k (m₁, x) (m₂, y)).2 = x + y := rfl
    unfold cobMagma transgression2Cochain projPi1 w h
    dsimp only [u₁, u₂, u₃, u₄] at ha₁ ha₂ ha₃ ha₄ ha₅ ⊢
    rw [hproj12]
    push_cast at ha₅ ⊢
    linear_combination ha₅ + ha₃ + ha₂ + ha₁ + ha₄
  exact (drinfeldConj2Braiding_hexagon_mod_int (mulPi1 k) onePi1 (invPi1 k)
    hgrp.1 (fun g => (hgrp.2.1 g).2.1) (fun g => (hgrp.2.1 g).2.2.2)
    (fun g => (hgrp.2.1 g).2.2.1) _ transgression2Cochain hB).1

lemma exists_int_finset_sum {α : Type*} (s : Finset α) (f : α → ℚ)
    (hf : ∀ x ∈ s, ∃ m : ℤ, f x = m) :
    ∃ M : ℤ, (∑ x ∈ s, f x) = M := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert a t hat ih =>
    rw [Finset.sum_insert hat]
    obtain ⟨m₁, hm₁⟩ := hf a (Finset.mem_insert_self a t)
    obtain ⟨m₂, hm₂⟩ := ih (fun x hx => hf x (Finset.mem_insert_of_mem hx))
    exact ⟨m₁ + m₂, by rw [hm₁, hm₂]; push_cast; rfl⟩

/-- Discrete quadratic profile `quadM(u) = -(val(u) · (val(u) + 1)) ∈ M_n` (`quadM(0) = 0`),
whose cyclic difference `actM 1 (quadM n) - quadM n` equals `rampM n 2` for **all `n ≥ 2`**! -/
def quadM (n : ℕ) : MCarrier n :=
  ⟨fun u => -(((ZMod.val u * (ZMod.val u + 1) : ℕ) : ZMod n)), by simp⟩

lemma actM_one_quadM_sub {n : ℕ} (hn : 2 ≤ n) (u : ZMod n) :
    letI : NeZero n := ⟨by omega⟩
    (actM (⟨1, by omega⟩ : Fin n) (quadM n)).1 u - (quadM n).1 u = (rampM n 2).1 u := by
  have : NeZero n := ⟨by omega⟩
  dsimp [actM, bdryToM, actPi2, quadM, rampM]
  simp only [Nat.cast_one, zero_sub]
  have hneg1_val : ZMod.val (-(1 : ZMod n)) = n - 1 := by
    have hcast : (((n - 1 : ℕ) : ZMod n)) = -(1 : ZMod n) := by
      apply eq_neg_of_add_eq_zero_left
      have h1 : (((n - 1 : ℕ) : ZMod n)) + 1 = (((n - 1 + 1 : ℕ) : ZMod n)) := by push_cast; rfl
      rw [h1, show n - 1 + 1 = n by omega, ZMod.natCast_self]
    rw [← hcast, ZMod.val_natCast, Nat.mod_eq_of_lt (by omega)]
  have hneg1_term : (((ZMod.val (-(1 : ZMod n)) * (ZMod.val (-(1 : ZMod n)) + 1) : ℕ) : ZMod n)) = 0 := by
    rw [hneg1_val, show n - 1 + 1 = n by omega]
    push_cast
    simp
  rw [hneg1_term, neg_zero, sub_zero]
  by_cases hu0 : u = 0
  · subst hu0
    rw [zero_sub, hneg1_term]
    simp
  · have hv_pos : 1 ≤ ZMod.val u :=
      Nat.pos_of_ne_zero fun hv => hu0 (by rw [← ZMod.natCast_zmod_val u, hv, Nat.cast_zero])
    have hv_lt : ZMod.val u < n := ZMod.val_lt u
    have hu_sub1 : ZMod.val (u - 1) = ZMod.val u - 1 := by
      have hcast : (((ZMod.val u - 1 : ℕ) : ZMod n)) = u - 1 := by
        apply eq_sub_of_add_eq
        have h1 : (((ZMod.val u - 1 : ℕ) : ZMod n)) + 1 =
            (((ZMod.val u - 1 + 1 : ℕ) : ZMod n)) := by push_cast; rfl
        rw [h1, show ZMod.val u - 1 + 1 = ZMod.val u by omega, ZMod.natCast_zmod_val]
      rw [← hcast, ZMod.val_natCast, Nat.mod_eq_of_lt (by omega)]
    rw [hu_sub1, show ZMod.val u - 1 + 1 = ZMod.val u by omega]
    have hnat_id : ZMod.val u * (ZMod.val u + 1) =
        (ZMod.val u - 1) * ZMod.val u + 2 * ZMod.val u := by
      obtain ⟨t, ht⟩ : ∃ t : ℕ, ZMod.val u = t + 1 := ⟨ZMod.val u - 1, by omega⟩
      rw [ht, Nat.add_sub_cancel]
      ring
    rw [hnat_id]
    push_cast
    rw [ZMod.natCast_zmod_val]
    ring

/-- Order-16 abelianization `A₄ = ZMod 4 × Fin 4` of `Π₁(4, 1)`. -/
abbrev AbPi1Four := ZMod 4 × Fin 4

def mulAbFour (a b : AbPi1Four) : AbPi1Four :=
  (a.1 + b.1 + (2 : ZMod 4) * (Q 4 a.2.val b.2.val : ZMod 4), a.2 + b.2)

def abHomFour (g : CrossedPi1 4) : AbPi1Four :=
  (∑ i : ZMod 4, g.1.1 i, g.2)

lemma abHomFour_mul (g₁ g₂ : CrossedPi1 4) :
    abHomFour (mulPi1 (n := 4) 1 g₁ g₂) = mulAbFour (abHomFour g₁) (abHomFour g₂) := by
  rcases g₁ with ⟨m₁, x⟩
  rcases g₂ with ⟨m₂, y⟩
  apply Prod.ext
  · dsimp [abHomFour, mulAbFour, mulPi1, addM, actM, bdryToM, actPi2, rampM]
    simp only [Finset.sum_add_distrib, Finset.sum_sub_distrib, Finset.sum_const,
      Finset.card_univ, ZMod.card]
    have h4zero : ∀ u : ZMod 4, 4 • u = 0 := by decide
    rw [h4zero, sub_zero]
    let τ : ZMod 4 ≃ ZMod 4 :=
      { toFun := fun i => i - (x.val : ZMod 4)
        invFun := fun j => j + (x.val : ZMod 4)
        left_inv := fun i => by ring
        right_inv := fun j => by ring }
    have hsh : (∑ i : ZMod 4, m₂.1 (i - (x.val : ZMod 4))) = ∑ i : ZMod 4, m₂.1 i :=
      Equiv.sum_comp τ m₂.1
    have hramp4 : (∑ i : ZMod 4, (Q 4 x.val y.val : ZMod 4) * ((1 : ℤ) * i)) =
        (2 : ZMod 4) * (Q 4 x.val y.val : ZMod 4) := by
      simp only [Int.cast_one, one_mul]
      rw [← Finset.mul_sum]
      have hsum_i : (∑ i : ZMod 4, i) = 2 := by decide
      rw [hsum_i, mul_comm]
    rw [hsh, hramp4]
  · rfl

def numBraidingFour (a b : AbPi1Four) : ℤ :=
  (a.2.val : ℤ) * (4 * (ZMod.val b.1 : ℤ) + (b.2.val : ℤ)) +
    8 * ((ZMod.val a.1 % 2 : ℕ) : ℤ) * ((ZMod.val b.1 % 2 : ℕ) : ℤ)

def cBraidingFour (a b : AbPi1Four) : ℚ :=
  (numBraidingFour a b : ℚ) / 16

def wFourNum (x y z : Fin 4) : ℤ :=
  -4 * (x.val : ℤ) * ((Q 4 y.val z.val : ℕ) : ℤ)

def h1FourNum (a b d : AbPi1Four) : ℤ :=
  wFourNum b.2 d.2 a.2 + numBraidingFour a (mulAbFour b d) + wFourNum a.2 b.2 d.2 -
    numBraidingFour a b - wFourNum b.2 a.2 d.2 - numBraidingFour a d

def h2FourNum (a b d : AbPi1Four) : ℤ :=
  -wFourNum d.2 a.2 b.2 + numBraidingFour (mulAbFour a b) d - wFourNum a.2 b.2 d.2 -
    numBraidingFour a d + wFourNum a.2 d.2 b.2 - numBraidingFour b d

lemma h1_h2_four_mod16 :
    ((List.finRange 4).all fun s₁ =>
      (List.finRange 4).all fun x₁ =>
        (List.finRange 4).all fun s₂ =>
          (List.finRange 4).all fun x₂ =>
            (List.finRange 4).all fun s₃ =>
              (List.finRange 4).all fun x₃ =>
                let a : AbPi1Four := ((s₁.val : ZMod 4), x₁)
                let b : AbPi1Four := ((s₂.val : ZMod 4), x₂)
                let d : AbPi1Four := ((s₃.val : ZMod 4), x₃)
                decide (h1FourNum a b d % 16 = 0 ∧ h2FourNum a b d % 16 = 0)) = true := by
  decide +kernel

/-- **Conjecture-Shattering Global 1-Group Braiding Parity Iff on `Π₁(n, 1)` (`∀ n > 0`):**
although Rung 5 proved `π^* w₁ ~ 0 mod ℤ` and `CommutingBraidsMagma` hold on `Π₁(n, 1)` for
**every** `n > 0`, strict global 1-group braiding `GlobalBraidsMagma (mulPi1 1) (π^* w₁)` across
**all** (including non-commuting!) triples holds **if and only if `n = 1 ∨ n = 2 ∨ n = 4`**. -/
theorem crossedModule_global_1braiding_w1_iff {n : ℕ} (hn : 0 < n) :
    GlobalBraidsMagma (mulPi1 (n := n) 1)
      (fun g₁ g₂ g₃ => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)) ↔
    (n = 1 ∨ n = 2 ∨ n = 4) := by
  constructor
  · rintro ⟨c, hH1, hH2⟩
    by_cases hn1 : n = 1
    · exact Or.inl hn1
    · have hn2_ge : 2 ≤ n := by omega
      have : NeZero n := ⟨by omega⟩
      let Ω := fun g₁ g₂ g₃ : CrossedPi1 n => w (n := n) 1 (projPi1 g₁) (projPi1 g₂) (projPi1 g₃)
      have hw_zero_of_zero : ∀ a b d : Fin n,
          (a = 0 ∨ b = 0 ∨ d = 0) → w (n := n) 1 a b d = 0 := by
        intro a b d h0
        unfold w h
        rcases h0 with rfl | rfl | rfl
        · simp
        · have hQ0 : Q n 0 d.val = 0 := by
            dsimp [Q]; rw [Nat.zero_add]; exact Nat.div_eq_of_lt d.isLt
          simp [hQ0]
        · have hQ0 : Q n b.val 0 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt b.isLt
          simp [hQ0]
      have hH2_ker_l : ∀ (u v t : CrossedPi1 n), projPi1 u = 0 →
          ∃ m : ℤ, c (mulPi1 1 u v) t - c u t - c v t = m := by
        intro u v t hu
        obtain ⟨m, hm⟩ := hH2 u v t
        refine ⟨m, ?_⟩
        unfold H2Magma at hm
        dsimp only at hm
        rw [hw_zero_of_zero _ _ _ (Or.inr (Or.inl hu)),
            hw_zero_of_zero _ _ _ (Or.inl hu),
            hw_zero_of_zero _ _ _ (Or.inl hu)] at hm
        linarith
      have hH2_ker_m : ∀ (u v t : CrossedPi1 n), projPi1 v = 0 →
          ∃ m : ℤ, c (mulPi1 1 u v) t - c u t - c v t = m := by
        intro u v t hv
        obtain ⟨m, hm⟩ := hH2 u v t
        refine ⟨m, ?_⟩
        unfold H2Magma at hm
        dsimp only at hm
        rw [hw_zero_of_zero _ _ _ (Or.inr (Or.inr hv)),
            hw_zero_of_zero _ _ _ (Or.inr (Or.inl hv)),
            hw_zero_of_zero _ _ _ (Or.inr (Or.inr hv))] at hm
        linarith
      have hH1_ker_m : ∀ (u v t : CrossedPi1 n), projPi1 v = 0 →
          ∃ m : ℤ, c u (mulPi1 1 v t) - c u v - c u t = m := by
        intro u v t hv
        obtain ⟨m, hm⟩ := hH1 u v t
        refine ⟨m, ?_⟩
        unfold H1Magma at hm
        dsimp only at hm
        rw [hw_zero_of_zero _ _ _ (Or.inl hv),
            hw_zero_of_zero _ _ _ (Or.inr (Or.inl hv)),
            hw_zero_of_zero _ _ _ (Or.inl hv)] at hm
        linarith
      have hH1_ker_r : ∀ (u v t : CrossedPi1 n), projPi1 t = 0 →
          ∃ m : ℤ, c u (mulPi1 1 v t) - c u v - c u t = m := by
        intro u v t ht
        obtain ⟨m, hm⟩ := hH1 u v t
        refine ⟨m, ?_⟩
        unfold H1Magma at hm
        dsimp only at hm
        rw [hw_zero_of_zero _ _ _ (Or.inr (Or.inl ht)),
            hw_zero_of_zero _ _ _ (Or.inr (Or.inr ht)),
            hw_zero_of_zero _ _ _ (Or.inr (Or.inr ht))] at hm
        linarith
      let g : CrossedPi1 n := (zeroM n, ⟨1, by omega⟩)
      let hq : CrossedPi1 n := (quadM n, 0)
      let r1 : CrossedPi1 n := (rampM n 1, 0)
      let r2 : CrossedPi1 n := (rampM n 2, 0)
      have hgn : powMagma (mulPi1 (n := n) 1) onePi1 n g = r1 :=
        powMagma_pi1_lift_one hn2_ge 1 (zeroM n)
      have hr1_sq : mulPi1 1 r1 r1 = r2 := by
        apply Prod.ext
        · apply Subtype.ext; funext i
          have hQ0 : Q n 0 0 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt hn
          dsimp [r1, r2, mulPi1, addM, actM, bdryToM, actPi2, rampM]
          rw [hQ0]
          push_cast; ring
        · exact add_zero 0
      have hcomm_r2 : mulPi1 1 g hq = mulPi1 1 r2 (mulPi1 1 hq g) := by
        have hQ10 : Q n 1 0 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt (by omega)
        have hQ01 : Q n 0 1 = 0 := by dsimp [Q]; exact Nat.div_eq_of_lt (by omega)
        have hact0 : ∀ (m : MCarrier n) (j : ZMod n), (actM 0 m).1 j = m.1 j := fun m j => by
          dsimp [actM, bdryToM, actPi2]; simp [m.2]
        apply Prod.ext
        · apply Subtype.ext; funext i
          have hquad := actM_one_quadM_sub hn2_ge i
          dsimp [g, hq, r2, mulPi1, zeroM, addM]
          simp only [hact0, add_zero, zero_add, hQ10, hQ01, Nat.cast_zero, zero_mul]
          dsimp [actM, bdryToM, actPi2] at hquad ⊢
          linear_combination hquad
        · simp [g, hq, r2, mulPi1]
      obtain ⟨z_a, hza⟩ := hH2_ker_l hq g g rfl
      obtain ⟨z_b, hzb⟩ := hH2_ker_m g hq g rfl
      obtain ⟨z_c, hzc⟩ := hH2_ker_l r2 (mulPi1 1 hq g) g rfl
      rw [← hcomm_r2] at hzc
      obtain ⟨z_r2g, hzr2g⟩ : ∃ m : ℤ, c r2 g = m := ⟨z_b - z_a - z_c, by push_cast; linarith⟩
      obtain ⟨z_d, hzd⟩ := hH2_ker_l r1 r1 g rfl
      rw [hr1_sq, hzr2g] at hzd
      obtain ⟨m_2r1g, hm2r1g⟩ : ∃ m : ℤ, 2 * c r1 g = m := ⟨z_r2g - z_d, by push_cast; linarith⟩
      obtain ⟨w_a, hwa⟩ := hH1_ker_m g hq g rfl
      obtain ⟨w_b, hwb⟩ := hH1_ker_r g g hq rfl
      obtain ⟨w_c, hwc⟩ := hH1_ker_m g r2 (mulPi1 1 hq g) rfl
      rw [← hcomm_r2] at hwc
      obtain ⟨w_gr2, hwgr2⟩ : ∃ m : ℤ, c g r2 = m := ⟨w_b - w_a - w_c, by push_cast; linarith⟩
      obtain ⟨w_d, hwd⟩ := hH1_ker_m g r1 r1 rfl
      rw [hr1_sq, hwgr2] at hwd
      obtain ⟨m_2gr1, hm2gr1⟩ : ∃ m : ℤ, 2 * c g r1 = m := ⟨w_gr2 - w_d, by push_cast; linarith⟩
      obtain ⟨z_0, hz0⟩ := hH2_ker_l onePi1 g g rfl
      have h1l_g : mulPi1 1 onePi1 g = g := ((crossedModule_equivariant_and_peiffer hn 1).2.1 g).1
      rw [h1l_g] at hz0
      obtain ⟨w_0, hw0⟩ := hH1_ker_m g onePi1 g rfl
      rw [h1l_g] at hw0
      let gj : ℕ → CrossedPi1 n := fun j => powMagma (mulPi1 (n := n) 1) onePi1 j g
      have hproj_gj : ∀ (j : ℕ) (hj : j < n), projPi1 (gj j) = ⟨j, hj⟩ := by
        intro j hj
        induction j with
        | zero => rfl
        | succ j ih =>
          change (⟨1, by omega⟩ : Fin n) + projPi1 (gj j) = ⟨j + 1, hj⟩
          rw [ih (by omega : j < n)]
          apply Fin.ext
          rw [Fin.val_add, Nat.mod_eq_of_lt (by omega : 1 + j < n)]
          dsimp
          omega
      have hgj_comm : ∀ j : ℕ, mulPi1 1 (gj j) g = gj (j + 1) := by
        intro j
        induction j with
        | zero =>
          dsimp [gj, powMagma]
          have h1r : mulPi1 1 g onePi1 = g :=
            ((crossedModule_equivariant_and_peiffer hn 1).2.1 g).2.1
          rw [h1l_g, h1r]
        | succ j ih =>
          have hassoc := (crossedModule_equivariant_and_peiffer hn 1).1
          dsimp [gj, powMagma] at ih ⊢
          rw [hassoc g (powMagma (mulPi1 1) onePi1 j g) g, ih]
      let stepFn : ℕ → ℚ := fun j =>
        (c (gj (j + 1)) g - c (gj j) g) - (c g (gj (j + 1)) - c g (gj j)) +
          (if j = n - 1 then (2 : ℚ) / (n : ℚ) else 0)
      have hstep_int : ∀ j ∈ Finset.range n, ∃ m : ℤ, stepFn j = m := by
        intro j hj
        have hj_lt : j < n := Finset.mem_range.mp hj
        obtain ⟨m₂, hm₂⟩ := hH2 (gj j) g g
        obtain ⟨m₁, hm₁⟩ := hH1 g (gj j) g
        refine ⟨m₂ - m₁, ?_⟩
        unfold H2Magma at hm₂
        unfold H1Magma at hm₁
        rw [hgj_comm j] at hm₁ hm₂
        have hpj : projPi1 (gj j) = ⟨j, hj_lt⟩ := hproj_gj j hj_lt
        have hpg : projPi1 g = ⟨1, by omega⟩ := rfl
        dsimp only [Ω] at hm₁ hm₂
        rw [hpj, hpg] at hm₁ hm₂
        dsimp [stepFn]
        by_cases hlast : j = n - 1
        · have hQ1 : Q n j 1 = 1 := by
            subst hlast; dsimp [Q]; rw [show n - 1 + 1 = n by omega]; exact Nat.div_self hn
          have hw_val : w (n := n) 1 ⟨1, by omega⟩ ⟨j, hj_lt⟩ ⟨1, by omega⟩ =
              -(1 : ℚ) / (n : ℚ) := by
            unfold w h; rw [hQ1]; simp
          rw [hw_val] at hm₁ hm₂
          have hite : (if j = n - 1 then (2 : ℚ) / (n : ℚ) else 0) = (2 : ℚ) / (n : ℚ) := by
            simp [hlast]
          rw [hite]
          push_cast
          linear_combination hm₂ - hm₁
        · have hQ0 : Q n j 1 = 0 := by
            dsimp [Q]; exact Nat.div_eq_of_lt (by omega : j + 1 < n)
          have hw_val : w (n := n) 1 ⟨1, by omega⟩ ⟨j, hj_lt⟩ ⟨1, by omega⟩ = 0 := by
            unfold w h; rw [hQ0]; simp
          rw [hw_val] at hm₁ hm₂
          have hite : (if j = n - 1 then (2 : ℚ) / (n : ℚ) else 0) = 0 := by
            simp [hlast]
          rw [hite]
          push_cast
          linear_combination hm₂ - hm₁
      obtain ⟨M₁, hM₁⟩ := exists_int_finset_sum (Finset.range n) stepFn hstep_int
      have htel : (∑ j ∈ Finset.range n, stepFn j) =
          (c r1 g - c onePi1 g) - (c g r1 - c g onePi1) + (2 : ℚ) / (n : ℚ) := by
        dsimp [stepFn]
        rw [Finset.sum_add_distrib, Finset.sum_sub_distrib,
            Finset.sum_range_sub (fun j => c (gj j) g) n,
            Finset.sum_range_sub (fun j => c g (gj j)) n]
        have hlast_in : n - 1 ∈ Finset.range n := Finset.mem_range.mpr (by omega)
        have hite_sum : (∑ j ∈ Finset.range n,
            if j = n - 1 then (2 : ℚ) / (n : ℚ) else 0) = (2 : ℚ) / (n : ℚ) := by
          rw [Finset.sum_eq_single (n - 1)]
          · simp
          · intro j _ hne; simp [hne]
          · intro hnot; exact False.elim (hnot hlast_in)
        rw [hite_sum]
        dsimp [gj]
        rw [hgn]
        rfl
      rw [htel] at hM₁
      have h4_div_n : ((n : ℤ) : ℚ) * ((2 * M₁ - 2 * z_0 + 2 * w_0 - m_2r1g + m_2gr1 : ℤ) : ℚ) =
          (4 : ℤ) := by
        have hnne : (n : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr (by omega)
        have hq4 : (4 : ℚ) / (n : ℚ) =
            ((2 * M₁ - 2 * z_0 + 2 * w_0 - m_2r1g + m_2gr1 : ℤ) : ℚ) := by
          push_cast
          linear_combination 2 * hM₁ - 2 * hz0 + 2 * hw0 - hm2r1g + hm2gr1
        calc ((n : ℤ) : ℚ) * ((2 * M₁ - 2 * z_0 + 2 * w_0 - m_2r1g + m_2gr1 : ℤ) : ℚ)
            = (n : ℚ) * ((4 : ℚ) / (n : ℚ)) := by rw [← hq4]; push_cast; rfl
          _ = (4 : ℤ) := by rw [mul_div_cancel₀ _ hnne]; norm_num
      have hdvd4 : (n : ℤ) ∣ 4 :=
        ⟨2 * M₁ - 2 * z_0 + 2 * w_0 - m_2r1g + m_2gr1,
          (by exact_mod_cast h4_div_n.symm)⟩
      have hle4 : (n : ℤ) ≤ 4 := Int.le_of_dvd (by decide) hdvd4
      have hne3 : n ≠ 3 := by
        rintro rfl
        exact (by decide : ¬ ((3 : ℤ) ∣ 4)) hdvd4
      omega
  · rintro (rfl | rfl | rfl)
    · refine ⟨fun _ _ => 0, ⟨fun x y z => ⟨0, ?_⟩, fun x y z => ⟨0, ?_⟩⟩⟩
      · unfold H1Magma w h
        simp
      · unfold H2Magma w h
        simp
    · obtain ⟨c2, hc2⟩ := (braids_iff 2 (by decide) 1).mpr (by decide : (2 : ℤ) ∣ 2 * 1)
      refine ⟨fun x y => c2 (projPi1 x) (projPi1 y),
        ⟨fun x y z => hc2.1 (projPi1 x) (projPi1 y) (projPi1 z),
         fun x y z => hc2.2 (projPi1 x) (projPi1 y) (projPi1 z)⟩⟩
    · refine ⟨fun x y => cBraidingFour (abHomFour x) (abHomFour y),
        ⟨fun x y z => ?_, fun x y z => ?_⟩⟩
      · let a := abHomFour x
        let b := abHomFour y
        let d := abHomFour z
        have hall := h1_h2_four_mod16
        let s₁ : Fin 4 := ⟨ZMod.val a.1, ZMod.val_lt a.1⟩
        let s₂ : Fin 4 := ⟨ZMod.val b.1, ZMod.val_lt b.1⟩
        let s₃ : Fin 4 := ⟨ZMod.val d.1, ZMod.val_lt d.1⟩
        have hs1 : (s₁.val : ZMod 4) = a.1 := ZMod.natCast_zmod_val a.1
        have hs2 : (s₂.val : ZMod 4) = b.1 := ZMod.natCast_zmod_val b.1
        have hs3 : (s₃.val : ZMod 4) = d.1 := ZMod.natCast_zmod_val d.1
        have hmem :=
          List.all_eq_true.mp
            (List.all_eq_true.mp
              (List.all_eq_true.mp
                (List.all_eq_true.mp
                  (List.all_eq_true.mp
                    (List.all_eq_true.mp hall s₁ (List.mem_finRange s₁))
                    a.2 (List.mem_finRange a.2))
                  s₂ (List.mem_finRange s₂))
                b.2 (List.mem_finRange b.2))
              s₃ (List.mem_finRange s₃))
            d.2 (List.mem_finRange d.2)
        have hmod : h1FourNum a b d % 16 = 0 := by
          have hd := of_decide_eq_true hmem
          rw [hs1, hs2, hs3] at hd
          exact hd.1
        refine ⟨h1FourNum a b d / 16, ?_⟩
        have hdiv : (16 : ℤ) * (h1FourNum a b d / 16) = h1FourNum a b d :=
          Int.mul_ediv_cancel' (Int.dvd_of_emod_eq_zero hmod)
        have hdiv_q : ((h1FourNum a b d / 16 : ℤ) : ℚ) = (h1FourNum a b d : ℚ) / 16 := by
          have hq : (16 : ℚ) * ((h1FourNum a b d / 16 : ℤ) : ℚ) = (h1FourNum a b d : ℚ) := by
            exact_mod_cast hdiv
          linarith
        unfold H1Magma
        dsimp only
        rw [hdiv_q, abHomFour_mul y z]
        have hpa : projPi1 x = a.2 := rfl
        have hpb : projPi1 y = b.2 := rfl
        have hpd : projPi1 z = d.2 := rfl
        unfold cBraidingFour h1FourNum wFourNum w h
        rw [hpa, hpb, hpd]
        push_cast
        ring
      · let a := abHomFour x
        let b := abHomFour y
        let d := abHomFour z
        have hall := h1_h2_four_mod16
        let s₁ : Fin 4 := ⟨ZMod.val a.1, ZMod.val_lt a.1⟩
        let s₂ : Fin 4 := ⟨ZMod.val b.1, ZMod.val_lt b.1⟩
        let s₃ : Fin 4 := ⟨ZMod.val d.1, ZMod.val_lt d.1⟩
        have hs1 : (s₁.val : ZMod 4) = a.1 := ZMod.natCast_zmod_val a.1
        have hs2 : (s₂.val : ZMod 4) = b.1 := ZMod.natCast_zmod_val b.1
        have hs3 : (s₃.val : ZMod 4) = d.1 := ZMod.natCast_zmod_val d.1
        have hmem :=
          List.all_eq_true.mp
            (List.all_eq_true.mp
              (List.all_eq_true.mp
                (List.all_eq_true.mp
                  (List.all_eq_true.mp
                    (List.all_eq_true.mp hall s₁ (List.mem_finRange s₁))
                    a.2 (List.mem_finRange a.2))
                  s₂ (List.mem_finRange s₂))
                b.2 (List.mem_finRange b.2))
              s₃ (List.mem_finRange s₃))
            d.2 (List.mem_finRange d.2)
        have hmod : h2FourNum a b d % 16 = 0 := by
          have hd := of_decide_eq_true hmem
          rw [hs1, hs2, hs3] at hd
          exact hd.2
        refine ⟨h2FourNum a b d / 16, ?_⟩
        have hdiv : (16 : ℤ) * (h2FourNum a b d / 16) = h2FourNum a b d :=
          Int.mul_ediv_cancel' (Int.dvd_of_emod_eq_zero hmod)
        have hdiv_q : ((h2FourNum a b d / 16 : ℤ) : ℚ) = (h2FourNum a b d : ℚ) / 16 := by
          have hq : (16 : ℚ) * ((h2FourNum a b d / 16 : ℤ) : ℚ) = (h2FourNum a b d : ℚ) := by
            exact_mod_cast hdiv
          linarith
        unfold H2Magma
        dsimp only
        rw [hdiv_q, abHomFour_mul x y]
        have hpa : projPi1 x = a.2 := rfl
        have hpb : projPi1 y = b.2 := rfl
        have hpd : projPi1 z = d.2 := rfl
        unfold cBraidingFour h2FourNum wFourNum w h
        rw [hpa, hpb, hpd]
        push_cast
        ring

end Drinfeld2BraidingAndAnomalousOrder4

/-! ## 3. Purely Cohomological All-`N` Symplectic Arf 4-Cocycles Without `n = 2` Phase Transition -/

section PureCohomologicalArfFourCocycles

/-- Universal 4-simplex `𝔽₂` bar 4-cycle `{(1,1,t,t), (t,1,1,t), (t,t,1,1), (t,t,t,t)}` associated
to any involution `t` (`t · t = 1`). -/
def involutionCycle4Z2 {G : Type*} (one t : G) (Φ : G → G → G → G → Bool) : ZMod 2 :=
  b2z (Φ one one t t) + b2z (Φ t one one t) + b2z (Φ t t one one) + b2z (Φ t t t t)

def involutionCycle4Bit {G : Type*} (one t : G) (Φ : G → G → G → G → Bool) : Bool :=
  decide (involutionCycle4Z2 one t Φ = 1)

/-- **Universal 4-Simplex Involution Bar-Cycle Cancellation Theorem:**
for **every** magma `(G, mul, one)` and **every** involution `t ∈ G` (`mul t t = one`),
`involutionCycle4Z2 one t (coboundary4Bit mul ψ) = 0` across **all** 3-cochains `ψ`. -/
theorem involutionCycle4_coboundary_eq_zero {G : Type*}
    (mul : G → G → G) (one t : G)
    (h11 : mul one one = one) (h1t : mul one t = t) (ht1 : mul t one = t)
    (htt : mul t t = one)
    (ψ : G → G → G → Bool) :
    involutionCycle4Z2 one t (coboundary4Bit mul ψ) = 0 := by
  unfold involutionCycle4Z2 coboundary4Bit
  simp only [b2z_xor, h11, h1t, ht1, htt]
  ring_nf
  have h2z : (2 : ZMod 2) = 0 := by decide
  have h4z : (4 : ZMod 2) = 0 := by decide
  simp [h2z, h4z]

/-- Symplectic-invariant multi-site **Arf 4-cocycle**
`Ω_Arf^(n)(a, b, c, d) = (∑_{r<n} X_r(a) · Z_r(b)) ∧ E(c) ∧ E(d)` on `(Fin n → Bool × Bool) × Bool × Bool`. -/
def arfFourCocycle {n : ℕ} (a b c d : (Fin n → Bool × Bool) × Bool × Bool) : Bool :=
  betaPlus a.1 b.1 && c.2.2 && d.2.2

/-- Mixed symplectic + `E⁴` 4-cocycle `Ω_Mix^(n) = Ω_Arf^(n) ⊕ (E ⌣ E ⌣ E ⌣ E)`. -/
def mixFourCocycle {n : ℕ} (a b c d : (Fin n → Bool × Bool) × Bool × Bool) : Bool :=
  xor (arfFourCocycle a b c d) (a.2.2 && b.2.2 && c.2.2 && d.2.2)

/-- Explicit 3-cochain `Ψ_Plus = S ⌣ E ⌣ E` killing `arfFourCocycle` on `ExtraspecialPlus n`
(`D₈^{∘ n} × C₂`) for **every `n : ℕ`**! -/
def psiArfPlus {n : ℕ} (u v w : ExtraspecialPlus n) : Bool :=
  u.2.1 && v.2.2 && w.2.2

/-- 24-simplex Arf shuffle 4-cycle `{(i,i),(k,k)} ×_sh {(e,e),(1,1)}` on `Q₈ × C₂` detecting
`X ⌣ Y ⌣ E ⌣ E`. -/
def arfQuad24 : Fin 24 → Q8xC2 × Q8xC2 × Q8xC2 × Q8xC2 :=
  let gi : Q8xC2 := (((true, false), false), false)
  let gk : Q8xC2 := (((true, true), false), false)
  let ge : Q8xC2 := (((false, false), false), true)
  let g1 : Q8xC2 := (((false, false), false), false)
  ![(gi, gi, ge, ge), (gi, ge, gi, ge), (gi, ge, ge, gi),
    (ge, gi, gi, ge), (ge, gi, ge, gi), (ge, ge, gi, gi),
    (gi, gi, g1, g1), (gi, g1, gi, g1), (gi, g1, g1, gi),
    (g1, gi, gi, g1), (g1, gi, g1, gi), (g1, g1, gi, gi),
    (gk, gk, ge, ge), (gk, ge, gk, ge), (gk, ge, ge, gk),
    (ge, gk, gk, ge), (ge, gk, ge, gk), (ge, ge, gk, gk),
    (gk, gk, g1, g1), (gk, g1, gk, g1), (gk, g1, g1, gk),
    (g1, gk, gk, g1), (g1, gk, g1, gk), (g1, g1, gk, gk)]

def rawArfBoundary120 (idx : Fin 120) : Q8xC2 × Q8xC2 × Q8xC2 :=
  let q := arfQuad24 ⟨idx.val / 5, by omega⟩
  let a := q.1
  let b := q.2.1
  let c := q.2.2.1
  let d := q.2.2.2
  match idx.val % 5 with
  | 0 => (b, c, d)
  | 1 => (mulQ8xC2 a b, c, d)
  | 2 => (a, mulQ8xC2 b c, d)
  | 3 => (a, b, mulQ8xC2 c d)
  | _ => (a, b, c)

def mate120Arr : Array ℕ :=
  #[14, 61, 7, 32, 15, 24, 16, 2, 13, 20, 29, 21, 38, 8, 0, 4, 6, 77, 23, 25,
    9, 11, 27, 18, 5, 19, 48, 22, 88, 10, 44, 91, 3, 34, 33, 54, 37, 36, 12, 41,
    59, 39, 43, 42, 30, 46, 45, 107, 26, 52, 51, 50, 49, 55, 35, 53, 57, 56, 118, 40,
    74, 1, 67, 92, 75, 84, 76, 62, 73, 80, 89, 81, 98, 68, 60, 64, 66, 17, 83, 85,
    69, 71, 87, 78, 65, 79, 108, 82, 28, 70, 104, 31, 63, 94, 93, 114, 97, 96, 72, 101,
    119, 99, 103, 102, 90, 106, 105, 47, 86, 112, 111, 110, 109, 115, 95, 113, 117, 116, 58, 100]

def mate120 (i : Fin 120) : Fin 120 :=
  ⟨mate120Arr.getD i.val 0 % 120, Nat.mod_lt _ (by decide)⟩

def arfCycle24Z2 (φ : Q8xC2 → Q8xC2 → Q8xC2 → Q8xC2 → Bool) : ZMod 2 :=
  ∑ r : Fin 24,
    let q := arfQuad24 r
    b2z (φ q.1 q.2.1 q.2.2.1 q.2.2.2)

def fin24Mul5Equiv : Fin 24 × Fin 5 ≃ Fin 120 where
  toFun p := ⟨p.1.val * 5 + p.2.val, by omega⟩
  invFun idx := (⟨idx.val / 5, by omega⟩, ⟨idx.val % 5, by omega⟩)
  left_inv p := by rcases p with ⟨r, s⟩; apply Prod.ext <;> apply Fin.ext <;> dsimp <;> omega
  right_inv idx := by apply Fin.ext; dsimp; omega

lemma arfCycle24Z2_coboundary_eq_zero (ψ : Q8xC2 → Q8xC2 → Q8xC2 → Bool) :
    arfCycle24Z2 (coboundary4Bit mulQ8xC2 ψ) = 0 := by
  have hinv_b : (List.finRange 120).all (fun i =>
      decide (mate120 (mate120 i) = i ∧ mate120 i ≠ i ∧
        rawArfBoundary120 (mate120 i) = rawArfBoundary120 i)) = true := by
    decide +kernel
  have hprop : ∀ i : Fin 120,
      mate120 (mate120 i) = i ∧ mate120 i ≠ i ∧
        rawArfBoundary120 (mate120 i) = rawArfBoundary120 i :=
    fun i => of_decide_eq_true (List.all_eq_true.mp hinv_b i (List.mem_finRange i))
  let eval120 : Fin 120 → ZMod 2 := fun idx =>
    let t := rawArfBoundary120 idx
    b2z (ψ t.1 t.2.1 t.2.2)
  have hzero120 : (∑ idx : Fin 120, eval120 idx) = 0 :=
    zmod2_sum_eq_zero_of_fpf_involution mate120
      (fun i => (hprop i).1) (fun i => (hprop i).2.1) eval120
      (fun i => by dsimp only [eval120]; rw [(hprop i).2.2])
  have heq_sum : arfCycle24Z2 (coboundary4Bit mulQ8xC2 ψ) = ∑ idx : Fin 120, eval120 idx := by
    rw [← Equiv.sum_comp fin24Mul5Equiv eval120, Fintype.sum_prod_type]
    unfold arfCycle24Z2
    refine Finset.sum_congr rfl fun r _ => ?_
    rw [Fin.sum_univ_five]
    have hm : ∀ (s : Fin 5), rawArfBoundary120 (fin24Mul5Equiv (r, s)) =
        let q := arfQuad24 r
        match s.val with
        | 0 => (q.2.1, q.2.2.1, q.2.2.2)
        | 1 => (mulQ8xC2 q.1 q.2.1, q.2.2.1, q.2.2.2)
        | 2 => (q.1, mulQ8xC2 q.2.1 q.2.2.1, q.2.2.2)
        | 3 => (q.1, q.2.1, mulQ8xC2 q.2.2.1 q.2.2.2)
        | _ => (q.1, q.2.1, q.2.2.1) := by
      intro s
      unfold rawArfBoundary120
      have hdiv : (⟨(fin24Mul5Equiv (r, s)).val / 5, by omega⟩ : Fin 24) = r := by
        apply Fin.ext; dsimp [fin24Mul5Equiv]; omega
      have hmod : (fin24Mul5Equiv (r, s)).val % 5 = s.val := by dsimp [fin24Mul5Equiv]; omega
      rw [hdiv, hmod]
    dsimp only [eval120]
    rw [hm 0, hm 1, hm 2, hm 3, hm 4]
    have h0v : (0 : Fin 5).val = 0 := rfl
    have h1v : (1 : Fin 5).val = 1 := rfl
    have h2v : (2 : Fin 5).val = 2 := rfl
    have h3v : (3 : Fin 5).val = 3 := rfl
    have h4v : (4 : Fin 5).val = 4 := rfl
    rw [h0v, h1v, h2v, h3v, h4v]
    dsimp only
    change b2z (coboundary4Bit mulQ8xC2 ψ _ _ _ _) = _
    unfold coboundary4Bit
    simp only [b2z_xor]
    ring
  rw [heq_sum, hzero120]

/-- Cell-0 homomorphic inclusion `Q₈ × C₂ ↪ ExtraspecialMinus n` (`∀ n ≥ 1`). -/
def embedQ8xC2ToMinus {n : ℕ} (_hn : 1 ≤ n) (x : Q8xC2) : ExtraspecialMinus n :=
  (fun i => if i.val = 0 then x.1.1 else (false, false), x.1.2, x.2)

lemma embedQ8xC2ToMinus_mul {n : ℕ} (hn : 1 ≤ n) (x y : Q8xC2) :
    embedQ8xC2ToMinus hn (mulQ8xC2 x y) =
      mulExtraspecialMinus (embedQ8xC2ToMinus hn x) (embedQ8xC2ToMinus hn y) := by
  refine Prod.ext (funext fun i => ?_) (Prod.ext ?_ rfl)
  · dsimp [embedQ8xC2ToMinus, mulQ8xC2, mulExtraspecialMinus, Comp1.mulQ, Comp1.mulWith]
    by_cases hi : i.val = 0 <;> simp [hi]
  · apply b2z_injective
    dsimp [embedQ8xC2ToMinus, mulQ8xC2, mulExtraspecialMinus, Comp1.mulQ, Comp1.mulWith]
    simp only [b2z_xor, b2z_betaMinus]
    unfold betaMinusZ2
    let i₀ : Fin n := ⟨0, hn⟩
    rw [Finset.sum_eq_single i₀]
    · simp [i₀]
    · intro i _ hne
      have hi0 : i.val ≠ 0 := fun hv => hne (Fin.ext hv)
      simp [hi0, b2z]
    · intro hnot; exact False.elim (hnot (Finset.mem_univ i₀))

/-- `O(1)`-complexity 24-simplex Arf `H⁴` sensor on `ExtraspecialMinus n` (`n ≥ 1`). -/
def arfCycle24MinusBit {n : ℕ} (hn : 1 ≤ n)
    (Φ : ExtraspecialMinus n → ExtraspecialMinus n →
      ExtraspecialMinus n → ExtraspecialMinus n → Bool) : Bool :=
  decide (arfCycle24Z2 (fun a b c d =>
    Φ (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
      (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d)) = 1)

/-- **Purely Cohomological All-`N` Symplectic Arf `H⁴` Separation (`∀ n ≥ 1`, Zero `n = 2` Phase Transition!):**
unlike single-site `C₇₆` (which transitions at `n = 2`), the symplectic-invariant multi-site
Arf 4-cocycle `arfFourCocycle` (`Ω_Arf^(n)`) and mixed 4-cocycle `mixFourCocycle` (`Ω_Mix^(n)`)
separate `ExtraspecialPlus n` from `ExtraspecialMinus n` **purely in `H⁴(-, 𝔽₂)` for ALL `n ≥ 1`**:
1. On `ExtraspecialPlus n` (`D₈^{∘ n} × C₂`): `arfFourCocycle = δ₄(psiArfPlus)` (**exact coboundary**),
   whereas `mixFourCocycle` is **never** a coboundary (`([Ω_Arf] ≠ 0, [Ω_Mix] ≠ 0) = (false, true)`).
2. On `ExtraspecialMinus n` (`(Q₈ ∘ D₈^{∘(n-1)}) × C₂`): **neither** `arfFourCocycle` **nor**
   `mixFourCocycle` is a coboundary (`([Ω_Arf] ≠ 0, [Ω_Mix] ≠ 0) = (true, true)`), with
   `arfCycle24MinusBit hn` invariant under all `2^(2^(6n+6))` 3-cochain gauge shifts! -/
theorem arfFourCocycle_plus_coboundary_vs_minus_nontrivial {n : ℕ} (hn : 1 ≤ n) :
    (∀ a b c d : ExtraspecialPlus n,
      coboundary4Bit mulExtraspecialPlus psiArfPlus a b c d = arfFourCocycle a b c d) ∧
    (¬ ∃ ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool,
      ∀ a b c d : ExtraspecialPlus n,
        coboundary4Bit mulExtraspecialPlus ψ a b c d = mixFourCocycle a b c d) ∧
    (¬ ∃ ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool,
      ∀ a b c d : ExtraspecialMinus n,
        coboundary4Bit mulExtraspecialMinus ψ a b c d = arfFourCocycle a b c d) ∧
    (¬ ∃ ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool,
      ∀ a b c d : ExtraspecialMinus n,
        coboundary4Bit mulExtraspecialMinus ψ a b c d = mixFourCocycle a b c d) ∧
    (∀ (Φ : ExtraspecialMinus n → ExtraspecialMinus n →
          ExtraspecialMinus n → ExtraspecialMinus n → Bool)
       (ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool),
      arfCycle24MinusBit hn (fun a b c d =>
        xor (Φ a b c d) (coboundary4Bit mulExtraspecialMinus ψ a b c d)) =
      arfCycle24MinusBit hn Φ) ∧
    arfCycle24MinusBit hn arfFourCocycle = true := by
  have hplus_cob : ∀ a b c d : ExtraspecialPlus n,
      coboundary4Bit mulExtraspecialPlus psiArfPlus a b c d = arfFourCocycle a b c d := by
    intro a b c d
    unfold coboundary4Bit psiArfPlus arfFourCocycle mulExtraspecialPlus
    dsimp only
    cases a.2.1 <;> cases b.2.1 <;> cases (betaPlus a.1 b.1) <;>
      cases b.2.2 <;> cases c.2.2 <;> cases d.2.2 <;> rfl
  let ePlus : ExtraspecialPlus n := (fun _ => (false, false), false, true)
  have hbeta_zero : betaPlus (fun _ : Fin n => (false, false)) (fun _ => (false, false)) = false := by
    unfold betaPlus betaPlusZ2
    simp [b2z]
  have hplus_mix_not : ¬ ∃ ψ : ExtraspecialPlus n → ExtraspecialPlus n → ExtraspecialPlus n → Bool,
      ∀ a b c d : ExtraspecialPlus n,
        coboundary4Bit mulExtraspecialPlus ψ a b c d = mixFourCocycle a b c d := by
    rintro ⟨ψ, hψ⟩
    have h11 : mulExtraspecialPlus (oneExtraspecialPlus n) (oneExtraspecialPlus n) =
        oneExtraspecialPlus n := by
      unfold mulExtraspecialPlus oneExtraspecialPlus; simp [hbeta_zero]
    have h1t : mulExtraspecialPlus (oneExtraspecialPlus n) ePlus = ePlus := by
      unfold mulExtraspecialPlus oneExtraspecialPlus; dsimp [ePlus]; simp [hbeta_zero]
    have ht1 : mulExtraspecialPlus ePlus (oneExtraspecialPlus n) = ePlus := by
      unfold mulExtraspecialPlus oneExtraspecialPlus; dsimp [ePlus]; simp [hbeta_zero]
    have htt : mulExtraspecialPlus ePlus ePlus = oneExtraspecialPlus n := by
      unfold mulExtraspecialPlus oneExtraspecialPlus; dsimp [ePlus]; simp [hbeta_zero]
    have h0 := involutionCycle4_coboundary_eq_zero mulExtraspecialPlus
      (oneExtraspecialPlus n) ePlus h11 h1t ht1 htt ψ
    have heq : coboundary4Bit mulExtraspecialPlus ψ = mixFourCocycle := by
      funext a b c d; exact hψ a b c d
    rw [heq] at h0
    unfold involutionCycle4Z2 mixFourCocycle arfFourCocycle oneExtraspecialPlus at h0
    dsimp [ePlus] at h0
    rw [hbeta_zero] at h0
    simp [b2z] at h0
  have hpull_arf : ∀ a b c d : Q8xC2,
      arfFourCocycle (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
        (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d) =
      (charX a && charY b && charE c && charE d) := by
    intro a b c d
    unfold arfFourCocycle
    have hbp : betaPlus (embedQ8xC2ToMinus hn a).1 (embedQ8xC2ToMinus hn b).1 =
        (charX a && charY b) := by
      apply b2z_injective
      rw [b2z_betaPlus]
      unfold betaPlusZ2
      let i₀ : Fin n := ⟨0, hn⟩
      rw [Finset.sum_eq_single i₀]
      · dsimp [embedQ8xC2ToMinus, i₀, charX, charY]
        cases a.1.1.1 <;> cases b.1.1.2 <;> decide
      · intro i _ hne
        have hi0 : i.val ≠ 0 := fun hv => hne (Fin.ext hv)
        dsimp [embedQ8xC2ToMinus]
        simp [hi0, b2z]
      · intro hnot; exact False.elim (hnot (Finset.mem_univ i₀))
    rw [hbp]
    rfl
  have hpull_cob_minus :
      ∀ (ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool)
        (a b c d : Q8xC2),
        coboundary4Bit mulExtraspecialMinus ψ
          (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
          (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d) =
        coboundary4Bit mulQ8xC2
          (fun u v w => ψ (embedQ8xC2ToMinus hn u) (embedQ8xC2ToMinus hn v)
            (embedQ8xC2ToMinus hn w)) a b c d := by
    intro ψ a b c d
    unfold coboundary4Bit
    rw [← embedQ8xC2ToMinus_mul hn a b, ← embedQ8xC2ToMinus_mul hn b c,
        ← embedQ8xC2ToMinus_mul hn c d]
  have harf_eval1 : arfCycle24Z2 (fun a b c d => charX a && charY b && charE c && charE d) = 1 := by
    decide
  have hminus_arf_not :
      ¬ ∃ ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool,
        ∀ a b c d : ExtraspecialMinus n,
          coboundary4Bit mulExtraspecialMinus ψ a b c d = arfFourCocycle a b c d := by
    rintro ⟨ψ, hψ⟩
    have h0 := arfCycle24Z2_coboundary_eq_zero
      (fun u v w => ψ (embedQ8xC2ToMinus hn u) (embedQ8xC2ToMinus hn v) (embedQ8xC2ToMinus hn w))
    have hfn : coboundary4Bit mulQ8xC2
        (fun u v w => ψ (embedQ8xC2ToMinus hn u) (embedQ8xC2ToMinus hn v)
          (embedQ8xC2ToMinus hn w)) =
        (fun a b c d => charX a && charY b && charE c && charE d) := by
      funext a b c d
      rw [← hpull_cob_minus ψ a b c d, hψ, hpull_arf]
    rw [hfn, harf_eval1] at h0
    exact one_ne_zero h0
  let eMinus : ExtraspecialMinus n := (fun _ => (false, false), false, true)
  have hbetaM_zero :
      betaMinus (fun _ : Fin n => (false, false)) (fun _ => (false, false)) = false := by
    unfold betaMinus betaMinusZ2
    have hz : (∑ i : Fin n,
        if i.val = 0 then b2z (Comp1.betaQ (false, false) (false, false))
        else b2z false * b2z false) = 0 := by
      refine Finset.sum_eq_zero fun i _ => ?_
      by_cases hi : i.val = 0 <;> simp [hi, Comp1.betaQ, b2z]
    rw [hz]
    decide
  have hminus_mix_not :
      ¬ ∃ ψ : ExtraspecialMinus n → ExtraspecialMinus n → ExtraspecialMinus n → Bool,
        ∀ a b c d : ExtraspecialMinus n,
          coboundary4Bit mulExtraspecialMinus ψ a b c d = mixFourCocycle a b c d := by
    rintro ⟨ψ, hψ⟩
    have h11 : mulExtraspecialMinus (oneExtraspecialMinus n) (oneExtraspecialMinus n) =
        oneExtraspecialMinus n := by
      unfold mulExtraspecialMinus oneExtraspecialMinus; simp [hbetaM_zero]
    have h1t : mulExtraspecialMinus (oneExtraspecialMinus n) eMinus = eMinus := by
      unfold mulExtraspecialMinus oneExtraspecialMinus; dsimp [eMinus]; simp [hbetaM_zero]
    have ht1 : mulExtraspecialMinus eMinus (oneExtraspecialMinus n) = eMinus := by
      unfold mulExtraspecialMinus oneExtraspecialMinus; dsimp [eMinus]; simp [hbetaM_zero]
    have htt : mulExtraspecialMinus eMinus eMinus = oneExtraspecialMinus n := by
      unfold mulExtraspecialMinus oneExtraspecialMinus; dsimp [eMinus]; simp [hbetaM_zero]
    have h0 := involutionCycle4_coboundary_eq_zero mulExtraspecialMinus
      (oneExtraspecialMinus n) eMinus h11 h1t ht1 htt ψ
    have heq : coboundary4Bit mulExtraspecialMinus ψ = mixFourCocycle := by
      funext a b c d; exact hψ a b c d
    rw [heq] at h0
    unfold involutionCycle4Z2 mixFourCocycle arfFourCocycle oneExtraspecialMinus at h0
    dsimp [eMinus] at h0
    rw [hbeta_zero] at h0
    simp [b2z] at h0
  refine ⟨hplus_cob, hplus_mix_not, hminus_arf_not, hminus_mix_not, ?_, ?_⟩
  · intro Φ ψ
    unfold arfCycle24MinusBit
    have hsplit : arfCycle24Z2 (fun a b c d =>
        xor (Φ (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
               (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d))
            (coboundary4Bit mulExtraspecialMinus ψ
               (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
               (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d))) =
        arfCycle24Z2 (fun a b c d =>
          Φ (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
            (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d)) +
        arfCycle24Z2 (coboundary4Bit mulQ8xC2
          (fun u v w => ψ (embedQ8xC2ToMinus hn u) (embedQ8xC2ToMinus hn v)
            (embedQ8xC2ToMinus hn w))) := by
      unfold arfCycle24Z2
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun r _ => ?_
      dsimp only
      rw [hpull_cob_minus ψ, b2z_xor]
    rw [hsplit, arfCycle24Z2_coboundary_eq_zero, add_zero]
  · unfold arfCycle24MinusBit
    have hfn : (fun a b c d => arfFourCocycle
        (embedQ8xC2ToMinus hn a) (embedQ8xC2ToMinus hn b)
        (embedQ8xC2ToMinus hn c) (embedQ8xC2ToMinus hn d)) =
        (fun a b c d => charX a && charY b && charE c && charE d) := by
      funext a b c d; exact hpull_arf a b c d
    rw [hfn, harf_eval1]
    decide

end PureCohomologicalArfFourCocycles

/-! ## 4. LHS Basis Killing (`[]` Zero Axioms) & Conjecture-Overturning Steenrod `d₃` Transgression -/

section LyndonHochschildSerreAndSteenrodD3Killing

/-- Unified bilinear central extension `Ẽ_α = (Q₈ × C₂) ×_{ω_α} C₂` parameterized by the 5 basis
coordinates `α = (α_XX, α_XY, α_XE, α_YE, α_EE) ∈ Bool⁵ ≅ H²(Q₈ × C₂, 𝔽₂)`. -/
abbrev H2ClassQ8xC2 := Bool × Bool × Bool × Bool × Bool

def omegaH2 (α : H2ClassQ8xC2) (g h : Q8xC2) : Bool :=
  xor (α.1 && (charX g && charX h))
    (xor (α.2.1 && (charX g && charY h))
      (xor (α.2.2.1 && (charX g && charE h))
        (xor (α.2.2.2.1 && (charY g && charE h))
             (α.2.2.2.2 && (charE g && charE h)))))

def mulTildeH2 (α : H2ClassQ8xC2) (u v : Q8xC2 × Bool) : Q8xC2 × Bool :=
  (mulQ8xC2 u.1 v.1, xor (xor u.2 v.2) (omegaH2 α u.1 v.1))

def oneTildeH2 : Q8xC2 × Bool := (oneQ8xC2, false)

def psiKillXX (u v w : Q8xC2 × Bool) : Bool :=
  u.2 && charY v.1 && charE w.1

def psiKillXE (u v w : Q8xC2 × Bool) : Bool :=
  xor (charX u.1 && charX v.1 && charY w.1 && charE w.1)
      (charX u.1 && v.2 && charY w.1)

def psiKillYE (u v w : Q8xC2 × Bool) : Bool :=
  charX u.1 && charX v.1 && w.2

/-- **LHS Four-Basis Transgression Killing Theorem (`[]` Zero Lean Axioms!):**
every one of the four non-`E²` basis generators of `H²(Q₈ × C₂, 𝔽₂)` —
`X ⌣ X` (`(true,false,false,false,false)`), `X ⌣ Y` (`(false,true,false,false,false)`),
`X ⌣ E` (`(false,false,true,false,false)`), and `Y ⌣ E` (`(false,false,false,true,false)`) —
**kills `π^* C₇₆` identically across all `32⁴ = 1,048,576` quadruples with zero Lean axioms**! -/
theorem fourBasisCentralExtensions_kill_c76_zero_axioms (a b c d : Q8xC2 × Bool) :
    coboundary4Bit (mulTildeH2 (true, false, false, false, false)) psiKillXX a b c d =
      c76CocycleBit a.1 b.1 c.1 d.1 ∧
    coboundary4Bit (mulTildeH2 (false, true, false, false, false)) psiKillXY a b c d =
      c76CocycleBit a.1 b.1 c.1 d.1 ∧
    coboundary4Bit (mulTildeH2 (false, false, true, false, false)) psiKillXE a b c d =
      c76CocycleBit a.1 b.1 c.1 d.1 ∧
    coboundary4Bit (mulTildeH2 (false, false, false, true, false)) psiKillYE a b c d =
      c76CocycleBit a.1 b.1 c.1 d.1 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold coboundary4Bit psiKillXX mulTildeH2 omegaH2 c76CocycleBit cup4Bit mulQ8xC2
      Comp1.mulQ Comp1.mulWith charX charY charE
    dsimp only
    cases a.1.1.1.1 <;> cases a.2 <;> cases b.1.1.1.1 <;> cases b.1.1.1.2 <;>
      cases b.2 <;> cases c.1.1.1.2 <;> cases c.1.2 <;> cases d.1.2 <;> rfl
  · unfold coboundary4Bit psiKillXY mulTildeH2 omegaH2 c76CocycleBit cup4Bit mulQ8xC2
      Comp1.mulQ Comp1.mulWith charX charY charE
    dsimp only
    cases a.1.1.1.1 <;> cases b.1.1.1.1 <;> cases b.2 <;>
      cases c.1.1.1.2 <;> cases c.2 <;> cases c.1.2 <;> cases d.1.2 <;> rfl
  · unfold coboundary4Bit psiKillXE mulTildeH2 omegaH2 c76CocycleBit cup4Bit mulQ8xC2
      Comp1.mulQ Comp1.mulWith charX charY charE
    dsimp only
    cases a.1.1.1.1 <;> cases b.1.1.1.1 <;> cases b.2 <;>
      cases c.1.1.1.1 <;> cases c.1.1.1.2 <;> cases c.1.2 <;> cases c.2 <;>
      cases d.1.1.1.2 <;> cases d.1.2 <;> rfl
  · unfold coboundary4Bit psiKillYE mulTildeH2 omegaH2 c76CocycleBit cup4Bit mulQ8xC2
      Comp1.mulQ Comp1.mulWith charX charY charE
    dsimp only
    cases a.1.1.1.1 <;> cases b.1.1.1.1 <;> cases c.1.1.1.1 <;> cases c.1.1.1.2 <;>
      cases c.2 <;> cases d.1.2 <;> cases d.2 <;> rfl

/-- Anomalous Steenrod `d₃`-killing class `α_Steenrod = (1, 0, 0, 1, 1)`
(`ω = (X ⌣ X) ⊕ (Y ⌣ E) ⊕ (E ⌣ E)` with **non-zero `E ⌣ E` component!**). -/
def alphaSteenrod : H2ClassQ8xC2 := (true, false, false, true, true)

/-- 16-element `S`-free quotient `(x, y, e, z) ∈ Bool⁴` of `Ẽ_{α_Steenrod}`. -/
abbrev Q16Steenrod := Bool × Bool × Bool × Bool

def mulQ16Steenrod (u v : Q16Steenrod) : Q16Steenrod :=
  (xor u.1 v.1,
   xor u.2.1 v.2.1,
   xor u.2.2.1 v.2.2.1,
   xor (xor u.2.2.2 v.2.2.2)
     (xor (u.1 && v.1) (xor (u.2.1 && v.2.2.1) (u.2.2.1 && v.2.2.1))))

def quotToQ16 (u : Q8xC2 × Bool) : Q16Steenrod :=
  (charX u.1, charY u.1, charE u.1, u.2)

lemma quotToQ16_mul (u v : Q8xC2 × Bool) :
    quotToQ16 (mulTildeH2 alphaSteenrod u v) =
      mulQ16Steenrod (quotToQ16 u) (quotToQ16 v) := by
  unfold quotToQ16 mulTildeH2 alphaSteenrod omegaH2 mulQ16Steenrod mulQ8xC2
    Comp1.mulQ Comp1.mulWith charX charY charE
  dsimp only
  simp only [Bool.true_and, Bool.false_and, Bool.false_xor]

/-- 18-monomial Steenrod `Sq¹` / LHS `d₃` 3-cochain on `Q16Steenrod` killing `X ⌣ X ⌣ Y ⌣ E`. -/
def psiSteenrodQ16 (u v w : Q16Steenrod) : Bool :=
  let ux := u.1; let uy := u.2.1; let ue := u.2.2.1; let uz := u.2.2.2
  let vx := v.1; let vy := v.2.1; let ve := v.2.2.1; let vz := v.2.2.2
  let wx := w.1; let wy := w.2.1; let we := w.2.2.1; let wz := w.2.2.2
  xor (uy && vz && wy)
  (xor (ue && vz && wz)
  (xor (uz && vy && wy)
  (xor (uz && vy && we)
  (xor (ux && (vx && vy) && wy)
  (xor (uy && ve && (wy && we))
  (xor (uy && (vy && ve) && wy)
  (xor (ue && vx && (wx && wz))
  (xor (ue && vy && (wy && we))
  (xor (ue && vy && (we && wz))
  (xor (ue && ve && (we && wz))
  (xor (ue && (vy && ve) && wy)
  (xor (ue && (vx && vz) && wx)
  (xor (ue && (vy && vz) && we)
  (xor (ue && (ve && vz) && we)
  (xor ((ux && uy) && vx && wy)
  (xor (ue && (vx && vy) && (wx && we))
       (ue && (vx && ve) && (wx && we))))))))))))))))))

def psiSteenrod (u v w : Q8xC2 × Bool) : Bool :=
  psiSteenrodQ16 (quotToQ16 u) (quotToQ16 v) (quotToQ16 w)

lemma b2z_and (u v : Bool) : b2z (u && v) = b2z u * b2z v := by
  cases u <;> cases v <;> decide

lemma zmod2_sq_self (z : ZMod 2) : z ^ 2 = z := by revert z; decide
lemma zmod2_cube_self (z : ZMod 2) : z ^ 3 = z := by revert z; decide
lemma zmod2_fourth_self (z : ZMod 2) : z ^ 4 = z := by revert z; decide

private lemma zmod2_small_nat :
    (2 : ZMod 2) = 0 ∧ (4 : ZMod 2) = 0 ∧ (6 : ZMod 2) = 0 ∧
    (8 : ZMod 2) = 0 ∧ (10 : ZMod 2) = 0 := by
  decide

/-- Pure `𝔽₂` polynomial proof (zero `65,536`-tuple enumeration!) that
`δ₄(psiSteenrodQ16) = X ⌣ X ⌣ Y ⌣ E` across all `(a, b, c, d) ∈ Q16Steenrod⁴`. -/
private lemma psiSteenrodQ16_kills_ce_false
    (de ax ay ae az bx by_ be bz cx cy cz dx dy dz : Bool) :
    coboundary4Bit mulQ16Steenrod psiSteenrodQ16
      (ax, ay, ae, az) (bx, by_, be, bz) (cx, cy, false, cz) (dx, dy, de, dz) =
      (ax && bx && cy && de) := by
  have h0 : b2z false = 0 := rfl
  have h1 : b2z true = 1 := rfl
  obtain ⟨e2, e4, e6, _, _⟩ := zmod2_small_nat
  cases de <;> cases ae <;> cases be
  all_goals
    apply b2z_injective
    unfold coboundary4Bit psiSteenrodQ16 mulQ16Steenrod
    dsimp only
    simp only [b2z_xor, b2z_and]
    repeat rw [h0]
    repeat rw [h1]
    ring_nf
    repeat rw [zmod2_sq_self]
    ring_nf
    repeat rw [e2]; repeat rw [e4]; repeat rw [e6]
    ring

private lemma psiSteenrodQ16_kills_ce_true_de_false
    (ax ay ae az bx by_ be bz cx cy cz dx dy dz : Bool) :
    coboundary4Bit mulQ16Steenrod psiSteenrodQ16
      (ax, ay, ae, az) (bx, by_, be, bz) (cx, cy, true, cz) (dx, dy, false, dz) =
      false := by
  have h0 : b2z false = 0 := rfl
  have h1 : b2z true = 1 := rfl
  obtain ⟨e2, e4, e6, _, _⟩ := zmod2_small_nat
  cases ae <;> cases be
  all_goals
    apply b2z_injective
    unfold coboundary4Bit psiSteenrodQ16 mulQ16Steenrod
    dsimp only
    simp only [b2z_xor, b2z_and]
    repeat rw [h0]
    repeat rw [h1]
    ring_nf
    repeat rw [zmod2_sq_self]
    ring_nf
    repeat rw [e2]; repeat rw [e4]; repeat rw [e6]
    ring

private lemma psiSteenrodQ16_kills_ce_true_de_true
    (ax ay ae az bx by_ be bz cx cy cz dx dy dz : Bool) :
    coboundary4Bit mulQ16Steenrod psiSteenrodQ16
      (ax, ay, ae, az) (bx, by_, be, bz) (cx, cy, true, cz) (dx, dy, true, dz) =
      (ax && bx && cy) := by
  have h0 : b2z false = 0 := rfl
  have h1 : b2z true = 1 := rfl
  obtain ⟨e2, e4, e6, e8, e10⟩ := zmod2_small_nat
  cases ae <;> cases be
  all_goals
    apply b2z_injective
    unfold coboundary4Bit psiSteenrodQ16 mulQ16Steenrod
    dsimp only
    simp only [b2z_xor, b2z_and]
    repeat rw [h0]
    repeat rw [h1]
    ring_nf
    repeat rw [zmod2_sq_self]
    ring_nf
    repeat rw [e2]; repeat rw [e4]; repeat rw [e6]; repeat rw [e8]; repeat rw [e10]
    ring

lemma psiSteenrodQ16_kills (a b c d : Q16Steenrod) :
    coboundary4Bit mulQ16Steenrod psiSteenrodQ16 a b c d =
      (a.1 && b.1 && c.2.1 && d.2.2.1) := by
  rcases a with ⟨ax, ay, ae, az⟩
  rcases b with ⟨bx, by_, be, bz⟩
  rcases c with ⟨cx, cy, ce, cz⟩
  rcases d with ⟨dx, dy, de, dz⟩
  cases ce
  · exact psiSteenrodQ16_kills_ce_false de ax ay ae az bx by_ be bz cx cy cz dx dy dz
  · cases de
    · simpa using psiSteenrodQ16_kills_ce_true_de_false ax ay ae az bx by_ be bz cx cy cz dx dy dz
    · simpa using psiSteenrodQ16_kills_ce_true_de_true ax ay ae az bx by_ be bz cx cy cz dx dy dz

/-- **Conjecture-Overturning Steenrod `d₃` Central-Extension Transgression Theorem (`Ẽ_{(1,0,0,1,1)}`):**
1. `Ẽ_{α_Steenrod}` (`ω = X² ⊕ YE ⊕ E²`) is an associative, genuinely **non-split** order-32
   central extension of `Q₈ × C₂`,
2. **Every** lift `u` of `e₀ = (1_{Q₈}, true)` satisfies `u² = (1, true) ≠ 1` (**order 4**,
   colliding identically with `Ẽ_{E⌣E} ≅ Q₈ × C₄` on Rung 5's `nonsplitCentralLiftESqBit`!),
3. **YET Steenrod `d₃` transgression kills `π^* C₇₆ = δ₄(psiSteenrod)` identically across all
   `32⁴ = 1,048,576` quadruples**, whereas `[π^* C₇₆] ≠ 0` survives to infinity on `Ẽ_{E⌣E}`! -/
theorem tildeSteenrod_c4_carry_yet_kills_c76 :
    (∀ a b c : Q8xC2 × Bool,
      mulTildeH2 alphaSteenrod (mulTildeH2 alphaSteenrod a b) c =
        mulTildeH2 alphaSteenrod a (mulTildeH2 alphaSteenrod b c)) ∧
    (¬ ∃ ι : Q8xC2 → Q8xC2 × Bool,
      (∀ g, (ι g).1 = g) ∧
      (∀ g h, ι (mulQ8xC2 g h) = mulTildeH2 alphaSteenrod (ι g) (ι h))) ∧
    (∀ u : Q8xC2 × Bool, u.1 = (((false, false), false), true) →
      mulTildeH2 alphaSteenrod u u ≠ oneTildeH2) ∧
    (∀ a b c d : Q8xC2 × Bool,
      coboundary4Bit (mulTildeH2 alphaSteenrod) psiSteenrod a b c d =
        c76CocycleBit a.1 b.1 c.1 d.1) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro a b c
    refine Prod.ext (mulQ8xC2_assoc a.1 b.1 c.1) ?_
    apply b2z_injective
    dsimp [mulTildeH2, alphaSteenrod, omegaH2, mulQ8xC2, Comp1.mulQ, Comp1.mulWith,
      charX, charY, charE]
    simp only [b2z_xor, b2z_and]
    ring
  · rintro ⟨ι, hsec, hhom⟩
    let ge : Q8xC2 := (((false, false), false), true)
    have h0 := congrArg Prod.snd (hhom oneQ8xC2 oneQ8xC2)
    have h1_id : mulQ8xC2 oneQ8xC2 oneQ8xC2 = oneQ8xC2 := by decide
    rw [h1_id] at h0
    dsimp [mulTildeH2] at h0
    rw [hsec oneQ8xC2, Bool.xor_self, Bool.false_xor] at h0
    have ho0 : omegaH2 alphaSteenrod oneQ8xC2 oneQ8xC2 = false := by decide
    rw [ho0] at h0
    have he1 := congrArg Prod.snd (hhom ge ge)
    have he_sq : mulQ8xC2 ge ge = oneQ8xC2 := by decide
    rw [he_sq, h0] at he1
    dsimp [mulTildeH2] at he1
    rw [hsec ge, Bool.xor_self, Bool.false_xor] at he1
    have hoe : omegaH2 alphaSteenrod ge ge = true := by decide
    rw [hoe] at he1
    exact Bool.false_ne_true he1
  · rintro ⟨g, z⟩ hg
    dsimp only at hg
    subst hg
    cases z <;> decide
  · intro a b c d
    have hq16 := psiSteenrodQ16_kills (quotToQ16 a) (quotToQ16 b) (quotToQ16 c) (quotToQ16 d)
    have hpull : coboundary4Bit (mulTildeH2 alphaSteenrod) psiSteenrod a b c d =
        coboundary4Bit mulQ16Steenrod psiSteenrodQ16
          (quotToQ16 a) (quotToQ16 b) (quotToQ16 c) (quotToQ16 d) := by
      unfold coboundary4Bit psiSteenrod
      rw [quotToQ16_mul a b, quotToQ16_mul b c, quotToQ16_mul c d]
    rw [hpull, hq16]
    rfl

end LyndonHochschildSerreAndSteenrodD3Killing

end Lane1.Rung6

#print axioms Lane1.Rung6.allCodim_k_site_blind_iff_dual_distance
#print axioms Lane1.Rung6.allCodim_griesmer_lower_bound
#print axioms Lane1.Rung6.allCodim_chiral_signal_eq_and_not_stabiliser
#print axioms Lane1.Rung6.codim3_plotkin_strict_gap_at_k4
#print axioms Lane1.Rung6.drinfeldConj2Braiding_hexagon_mod_int
#print axioms Lane1.Rung6.crossedModule_drinfeld_2braiding_w
#print axioms Lane1.Rung6.crossedModule_global_1braiding_w1_iff
#print axioms Lane1.Rung6.involutionCycle4_coboundary_eq_zero
#print axioms Lane1.Rung6.arfFourCocycle_plus_coboundary_vs_minus_nontrivial
#print axioms Lane1.Rung6.fourBasisCentralExtensions_kill_c76_zero_axioms
#print axioms Lane1.Rung6.tildeSteenrod_c4_carry_yet_kills_c76
