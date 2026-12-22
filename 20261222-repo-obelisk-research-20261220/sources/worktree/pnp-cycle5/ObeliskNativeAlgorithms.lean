import ForceClosureMultiCut
import SinkRankTwo
import Width
import V8Core

/-!
# Cycle 5: Pure Obelisk Native Algorithms, Multi-Output `PanelCost.J_w` Width Curve,
# `V8` Congruence-Simplicity & Enlarged Shared-Lift Obstruction, `SinkTwo.Dag` Walsh Rigidity,
# and Dead-Route C3 Kernel Certification

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle5/`
Mandate: Strictly endogenous Obelisk algorithms and operators (`ForceDictionary`, `PanelCost`,
`SignCircuitCut`, `Width`, `SinkTwo`, `V8`, `MultiCutReuse`, `UnifiedComplexityDuality`,
`ObeliskFrontierDualityAndTransvection`), compiled under `-j1 -DwarningAsError=true` with
`set_option autoImplicit false` and standard foundational assumptions only.
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace ObeliskPvsNP.Cycle5

open Finset BigOperators Matrix
open ObeliskV6.Analysis.Information.SignCircuitCut
open ObeliskPvsNP.Cycle3
open ObeliskPvsNP.Cycle4

/-! ## 1. Choice-Free `ForceDictionary` Zero-`.change` Compiler, `evalForce`, & `evalCovers` -/

/-- Pure-`.other` (XOR) prefix formula on `s` primary reads (`treeChangeCost = 0`, zero `.change` gates). -/
def xorPrefixFormula (s : ℕ) : (len : ℕ) → len ≤ s → ObeliskDictionary.Formula s
  | 0, _ => .bit false
  | m + 1, h => .other (xorPrefixFormula s m (Nat.le_of_succ_le h)) (.read ⟨m, h⟩)

/-- `xorPrefixFormula` uses **zero** paid `.change` gates (`treeChangeCost = 0`), choice-free. -/
theorem xorPrefixFormula_treeChangeCost_zero (s : ℕ) :
    ∀ (len : ℕ) (hlen : len ≤ s), (xorPrefixFormula s len hlen).treeChangeCost = 0
  | 0, _ => rfl
  | m + 1, h => by
      dsimp only [xorPrefixFormula, ObeliskDictionary.Formula.treeChangeCost]
      rw [xorPrefixFormula_treeChangeCost_zero s m (Nat.le_of_succ_le h)]

/-- On the `s` primary reads of `oneHotChainAssign s i` (`3 ≤ s`), `xorPrefixFormula s len hlen`
    evaluates deterministically to `decide (i.val < len)` without `Classical.choice`. -/
theorem xorPrefixFormula_eval_oneHotChain {s : ℕ} (hs : 3 ≤ s) (i : Fin s) :
    ∀ (len : ℕ) (hlen : len ≤ s),
      (xorPrefixFormula s len hlen).eval
        (fun j : Fin s => oneHotChainAssign s i ⟨j.val, by omega⟩) = decide (i.val < len)
  | 0, _ => by
      simp [xorPrefixFormula, ObeliskDictionary.Formula.eval]
  | m + 1, h => by
      dsimp only [xorPrefixFormula, ObeliskDictionary.Formula.eval]
      rw [xorPrefixFormula_eval_oneHotChain hs i m (Nat.le_of_succ_le h)]
      have hmlt : m < s := by omega
      have hRead : oneHotChainAssign s i ⟨m, by omega⟩ = decide (m = i.val) := by
        dsimp only [oneHotChainAssign]
        rw [ite_eq_left hmlt]
      rw [hRead]
      by_cases hlt : i.val < m
      · have hne : ¬ (m = i.val) := by omega
        have hlt1 : i.val < m + 1 := by omega
        rw [decide_eq_true hlt, decide_eq_false hne, decide_eq_true hlt1]
        rfl
      · by_cases heq : m = i.val
        · have hlt1 : i.val < m + 1 := by omega
          rw [decide_eq_false hlt, decide_eq_true heq, decide_eq_true hlt1]
          rfl
        · have hnot1 : ¬ (i.val < m + 1) := by omega
          rw [decide_eq_false hlt, decide_eq_false heq, decide_eq_false hnot1]
          rfl

/-- **Choice-Free Zero-`.change` Force-Closure Formula Synthesis (`treeChangeCost = 0`)**:
    Every wire `idx : Fin (2 * s - 3)` of the 3-uniform Exact-One Force-Closure chain (`3 ≤ s`)
    is synthesized from the `s` primary reads by an explicit `ObeliskDictionary.Formula s` with
    **zero** `.change` gates (`f.treeChangeCost = 0`) and **zero** `Classical.choice`. -/
theorem exactOneChain_zeroChange_formula_choiceFree {s : ℕ} (hs : 3 ≤ s)
    (idx : Fin (2 * s - 3)) :
    ∃ f : ObeliskDictionary.Formula s,
      f.treeChangeCost = 0 ∧
      ∀ i : Fin s,
        f.eval (fun j : Fin s => oneHotChainAssign s i ⟨j.val, by omega⟩) =
          oneHotChainAssign s i idx := by
  by_cases hlt : idx.val < s
  · refine ⟨.read ⟨idx.val, hlt⟩, rfl, fun i => ?_⟩
    simp [ObeliskDictionary.Formula.eval, oneHotChainAssign, hlt]
  · let len : ℕ := idx.val - s + 2
    have hlen : len ≤ s := by dsimp [len]; omega
    refine ⟨xorPrefixFormula s len hlen, xorPrefixFormula_treeChangeCost_zero s len hlen, fun i => ?_⟩
    rw [xorPrefixFormula_eval_oneHotChain hs i len hlen]
    simp only [oneHotChainAssign, hlt, ↓reduceIte]
    exact decide_eq_decide.mpr ⟨fun h => by dsimp [len] at h; omega, fun h => by dsimp [len]; omega⟩

private theorem foldl_observe_skip {N : ℕ} (W : Fin N → Bool) (q : Fin N → Bool) :
    ∀ (xs : List (Fin N)) (acc : ObeliskDictionary.ForceVal),
      (∀ x ∈ xs, W x ≠ true) →
      xs.foldl (fun (a : ObeliskDictionary.ForceVal) idx =>
        if W idx = true then a.observe idx.val (q idx) else a) acc = acc
  | [], _, _ => rfl
  | x :: rest, acc, hNo => by
      have hx : W x ≠ true := hNo x (List.mem_cons_self ..)
      rw [List.foldl_cons, ite_eq_right hx]
      exact foldl_observe_skip W q rest acc (fun y hy => hNo y (List.mem_cons_of_mem _ hy))

private theorem foldl_observe_unique {N : ℕ} (W : Fin N → Bool) (q : Fin N → Bool) (i₀ : Fin N)
    (hW : ∀ x : Fin N, W x = true ↔ x = i₀) :
    ∀ (xs : List (Fin N)),
      xs.Nodup → i₀ ∈ xs →
      xs.foldl (fun (a : ObeliskDictionary.ForceVal) idx =>
        if W idx = true then a.observe idx.val (q idx) else a) .infeasible =
        (if q i₀ then .forcedTrue i₀.val else .forcedFalse i₀.val)
  | [], _, hMem => nomatch hMem
  | x :: rest, hNodup, hMem => by
      rcases List.nodup_cons.mp hNodup with ⟨hxNotMem, hRestNodup⟩
      by_cases hEq : x = i₀
      · subst hEq
        have hTrue : W x = true := (hW x).mpr rfl
        rw [List.foldl_cons, ite_eq_left hTrue]
        rw [foldl_observe_skip W q rest _]
        · cases q x <;> rfl
        · intro y hy hWy
          have hyEq : y = x := (hW y).mp hWy
          subst hyEq
          exact hxNotMem hy
      · have hInRest : i₀ ∈ rest := by
          rcases List.mem_cons.mp hMem with hhead | htail
          · exact False.elim (hEq hhead.symm)
          · exact htail
        have hNotTrue : W x ≠ true := fun hWx => hEq ((hW x).mp hWx)
        rw [List.foldl_cons, ite_eq_right hNotTrue]
        exact foldl_observe_unique W q i₀ hW rest hRestNodup hInRest

/-- **Choice-Free `ForceDictionary.evalForce` Single-Read Collapse Theorem**:
    Observing `true` on primary wire `i₀ : Fin s` collapses `ObeliskDictionary.evalForce` on every
    chain coordinate `idx : Fin (2 * s - 3)` deterministically to `.forcedTrue i₀.val` or
    `.forcedFalse i₀.val` (zero `.free` or `.infeasible` states, zero `Classical.choice`). -/
theorem exactOneChain_evalForce_pin_choiceFree {s : ℕ} (hs : 3 ≤ s)
    (i₀ : Fin s) (idx : Fin (2 * s - 3)) :
    let W : Fin s → Bool := fun i => oneHotChainAssign s i ⟨i₀.val, by omega⟩
    let q : Fin s → Bool := fun i => oneHotChainAssign s i idx
    ObeliskDictionary.evalForce W true q =
      (if oneHotChainAssign s i₀ idx then .forcedTrue i₀.val else .forcedFalse i₀.val) := by
  intro W q
  have hW : ∀ x : Fin s, W x = true ↔ x = i₀ := by
    intro x
    dsimp only [W, oneHotChainAssign]
    simp only [i₀.isLt, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun h => Fin.ext h.symm, fun h => congrArg Fin.val h.symm⟩
  unfold ObeliskDictionary.evalForce
  exact foldl_observe_unique W q i₀ hW (List.finRange s)
    (List.nodup_finRange s) (List.mem_finRange i₀)

/-- **Choice-Free `ForceDictionary.deriveFormula` & `evalCovers` Twin-Collision Minimality Theorem**:
    Dropping any two primary reads `j₁.val < j₂.val` from the `s`-wire Exact-One basis forces
    `ObeliskDictionary.deriveFormula` to return the exact twin collision `.inr (j₁, j₂)`, without
    `Classical.choice`. -/
theorem exactOneChain_dropTwo_evalCovers_collision_choiceFree {s : ℕ} (hs : 3 ≤ s)
    (j₁ j₂ : Fin s) (hlt : j₁.val < j₂.val)
    (kept : Fin (s - 2) → Fin s)
    (hOmit : ∀ r : Fin (s - 2), kept r ≠ j₁ ∧ kept r ≠ j₂)
    (hCover : ∀ x : Fin s, x ≠ j₁ → x ≠ j₂ → ∃ r : Fin (s - 2), kept r = x) :
    let reads : Fin s → Fin (s - 2) → Bool :=
      fun i r => oneHotChainAssign s i ⟨(kept r).val, by omega⟩
    let target : Fin s → Bool := fun i => decide (i = j₁)
    ObeliskDictionary.deriveFormula reads target = .inr (j₁, j₂) := by
  intro reads target
  have hReadsJ1 : ∀ r : Fin (s - 2), reads j₁ r = false := by
    intro r
    dsimp only [reads, oneHotChainAssign]
    simp only [(kept r).isLt, ↓reduceIte, decide_eq_false_iff_not]
    exact fun h => (hOmit r).1 (Fin.ext h)
  have hReadsJ2 : ∀ r : Fin (s - 2), reads j₂ r = false := by
    intro r
    dsimp only [reads, oneHotChainAssign]
    simp only [(kept r).isLt, ↓reduceIte, decide_eq_false_iff_not]
    exact fun h => (hOmit r).2 (Fin.ext h)
  have hSame12 : reads j₁ = reads j₂ := funext fun r => (hReadsJ1 r).trans (hReadsJ2 r).symm
  have hSpec := ObeliskDictionary.deriveFormula_sound_complete reads target
  cases hOut : ObeliskDictionary.deriveFormula reads target with
  | inl f =>
      rw [hOut] at hSpec
      have h1 := hSpec j₁
      have h2 := hSpec j₂
      rw [hSame12] at h1
      have hNe : j₂ ≠ j₁ := fun h => by subst h; exact Nat.lt_irrefl _ hlt
      dsimp only [target] at h1 h2
      simp only [decide_true] at h1
      simp only [decide_eq_false hNe] at h2
      rw [h1] at h2
      exact Bool.noConfusion h2
  | inr pair =>
      rw [hOut] at hSpec
      rcases pair with ⟨a, b⟩
      rcases hSpec with ⟨habLt, hAgree, hTargNe⟩
      have hOther : ∀ x : Fin s, x ≠ j₁ → (∀ r, reads x r = false) → x = j₂ := by
        intro x hx1 hAll0
        by_cases hx2 : x = j₂
        · exact hx2
        · obtain ⟨r, hr⟩ := hCover x hx1 hx2
          have hxr : oneHotChainAssign s x ⟨(kept r).val, by omega⟩ = false := hAll0 r
          have hFinEq : (⟨(kept r).val, by omega⟩ : Fin (2 * s - 3)) = ⟨x.val, by omega⟩ :=
            Fin.ext (congrArg (Fin.val : Fin s → ℕ) hr)
          rw [hFinEq] at hxr
          dsimp [oneHotChainAssign] at hxr
          simp [x.isLt] at hxr
      by_cases ha1 : a = j₁
      · subst ha1
        have hb1 : b ≠ a := fun h => by subst h; exact Nat.lt_irrefl _ habLt
        have hb2 : b = j₂ := hOther b hb1 (fun r => (hAgree r).symm.trans (hReadsJ1 r))
        subst hb2
        rfl
      · by_cases hb1 : b = j₁
        · subst hb1
          have ha2 : a = j₂ := hOther a ha1 (fun r => (hAgree r).trans (hReadsJ1 r))
          subst ha2
          exact False.elim (Nat.lt_asymm hlt habLt)
        · exfalso
          apply hTargNe
          dsimp only [target]
          rw [decide_eq_false ha1, decide_eq_false hb1]

/-! ## 2. Exact Multi-Output `PanelCost.J w` Width Curve (`J_w = 2D - min(w, 2D)`) -/

private lemma z2_eq_one_of_ne_zero {x : ZMod 2} (h : x ≠ 0) : x = 1 := by
  fin_cases x
  · exact False.elim (h rfl)
  · rfl

open Classical in
/-- **Multi-Output Affine Coset Pairing Theorem (`sum_decoder_affine_coset_eq_zero`)**:
    Whenever `w` Boolean output wires `q j` (`j : Fin w`) are affine on a coset `coset + S`
    of a `ZMod 2` subspace `S` with `w + 1 ≤ finrank S`, **every** unrestricted truth-table decoder
    `g : (Fin w → Bool) → Bool` sums to `0 ∈ ZMod 2` across `coset + S`. -/
theorem sum_decoder_affine_coset_eq_zero {d w : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (q : (Fin d → ZMod 2) → (Fin w → Bool))
    (hAff : ∀ j : Fin w, IsAffineOn S coset (fun z => b2z (q z j)))
    (hRank : w + 1 ≤ Module.finrank (ZMod 2) S)
    (g : (Fin w → Bool) → Bool) :
    (∑ u : S, b2z (g (q (coset + u.1)))) = 0 := by
  choose c₀ lin hEq using hAff
  let L : S →ₗ[ZMod 2] (Fin w → ZMod 2) :=
    LinearMap.pi (fun j : Fin w => (lin j).comp S.subtype)
  have hRangeLe : Module.finrank (ZMod 2) (LinearMap.range L) ≤ w := by
    have h1 := Submodule.finrank_le (LinearMap.range L)
    rw [Module.finrank_pi, Fintype.card_fin] at h1
    exact h1
  have hKerPos : 1 ≤ Module.finrank (ZMod 2) (LinearMap.ker L) := by
    have hRN := LinearMap.finrank_range_add_finrank_ker L
    omega
  have hCardKer : 2 ≤ Fintype.card ↥(LinearMap.ker L) := by
    rw [Module.card_eq_pow_finrank (K := ZMod 2) (V := ↥(LinearMap.ker L)), ZMod.card 2]
    exact le_trans (by decide : 2 ≤ 2 ^ 1) (Nat.pow_le_pow_right (by decide : 0 < 2) hKerPos)
  have hExKer : ∃ k : ↥(LinearMap.ker L), k.1 ≠ 0 := by
    by_contra hAll
    push Not at hAll
    have hLe1 : Fintype.card ↥(LinearMap.ker L) ≤ 1 :=
      Fintype.card_le_one_iff.mpr fun a b => Subtype.ext ((hAll a).trans (hAll b).symm)
    omega
  rcases hExKer with ⟨⟨k₀, hk₀Ker⟩, hk₀Ne⟩
  have hExCoord : ∃ i₀ : Fin d, k₀.1 i₀ ≠ 0 := by
    by_contra hAll0
    push Not at hAll0
    exact hk₀Ne (Subtype.ext (funext hAll0))
  rcases hExCoord with ⟨i₀, hi₀Ne⟩
  have hi₀1 : k₀.1 i₀ = 1 := z2_eq_one_of_ne_zero hi₀Ne
  have hCodeInv : ∀ u : S, q (coset + (u + k₀).1) = q (coset + u.1) := by
    intro u
    funext j
    have hLin0 : lin j k₀.1 = 0 := by
      have h0 := congrFun (LinearMap.mem_ker.mp hk₀Ker) j
      simpa [L] using h0
    have hB2z : b2z (q (coset + (u + k₀).1) j) = b2z (q (coset + u.1) j) := by
      have h1 : b2z (q (coset + (u + k₀).1) j) = c₀ j + lin j (u + k₀).1 :=
        hEq j (u + k₀).1 (u + k₀).2
      have h2 : b2z (q (coset + u.1) j) = c₀ j + lin j u.1 :=
        hEq j u.1 u.2
      rw [h1, h2]
      change c₀ j + lin j (u.1 + k₀.1) = c₀ j + lin j u.1
      rw [map_add, hLin0, add_zero]
    have hz := congrArg z2b hB2z
    simpa only [z2b_b2z] using hz
  let F₀ := (Finset.univ : Finset S).filter (fun u : S => u.1 i₀ = 0)
  let F₁ := (Finset.univ : Finset S).filter (fun u : S => ¬ (u.1 i₀ = 0))
  have hSplit := Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset S)) (p := fun u : S => u.1 i₀ = 0)
    (f := fun u : S => b2z (g (q (coset + u.1))))
  rw [← hSplit]
  have hBijEq :
      (∑ u ∈ F₀, b2z (g (q (coset + u.1)))) =
      (∑ v ∈ F₁, b2z (g (q (coset + v.1)))) := by
    refine Finset.sum_bij (fun u _ => u + k₀) ?_ ?_ ?_ ?_
    · intro u hu
      have hu0 : u.1 i₀ = 0 := (Finset.mem_filter.mp hu).2
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      change u.1 i₀ + k₀.1 i₀ ≠ 0
      rw [hu0, hi₀1, zero_add]
      exact one_ne_zero
    · intro u₁ _ u₂ _ hAdd
      exact add_right_cancel hAdd
    · intro v hv
      have hvNe : v.1 i₀ ≠ 0 := (Finset.mem_filter.mp hv).2
      have hv1 : v.1 i₀ = 1 := z2_eq_one_of_ne_zero hvNe
      refine ⟨v - k₀, ?_, sub_add_cancel v k₀⟩
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩
      change v.1 i₀ - k₀.1 i₀ = 0
      rw [hv1, hi₀1, sub_self]
    · intro u _
      rw [hCodeInv u]
  change (∑ u ∈ F₀, b2z (g (q (coset + u.1)))) + (∑ v ∈ F₁, b2z (g (q (coset + v.1)))) = 0
  rw [← hBijEq]
  exact CharTwo.add_self_eq_zero _

open Classical in
private theorem coset_hyperplane_split_c5 {d : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (lin : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (v0 : S) (hv0 : lin v0.1 = 1)
    (G : (Fin d → ZMod 2) → ZMod 2) :
    ∃ S' : Submodule (ZMod 2) (Fin d → ZMod 2),
      S' ≤ S ∧
      Module.finrank (ZMod 2) S' + 1 = Module.finrank (ZMod 2) S ∧
      (∀ u ∈ S', lin u = 0) ∧
      (∑ u : S, G (coset + u.1)) =
        (∑ w : S', G (coset + w.1)) + (∑ w : S', G ((coset + v0.1) + w.1)) := by
  let linS : S →ₗ[ZMod 2] ZMod 2 := lin.comp S.subtype
  let K : Submodule (ZMod 2) S := LinearMap.ker linS
  let S' : Submodule (ZMod 2) (Fin d → ZMod 2) := K.map S.subtype
  have hSub : S' ≤ S := by rintro _ ⟨k, _, rfl⟩; exact k.2
  have hRankEq : Module.finrank (ZMod 2) S' = Module.finrank (ZMod 2) K := by
    have hEqRange : S' = LinearMap.range (S.subtype.comp K.subtype) := by
      ext x; simp [S', K]
    rw [hEqRange]
    exact LinearMap.finrank_range_of_inj
      ((Submodule.subtype_injective S).comp (Submodule.subtype_injective K))
  have hRange : Module.finrank (ZMod 2) (LinearMap.range linS) = 1 := by
    have hTop : LinearMap.range linS = ⊤ := by
      rw [eq_top_iff]
      intro z _
      refine ⟨z • v0, ?_⟩
      rw [map_smul, smul_eq_mul]
      change z * lin v0.1 = z
      rw [hv0, mul_one]
    rw [hTop, finrank_top, Module.finrank_self]
  have hRN : Module.finrank (ZMod 2) S' + 1 = Module.finrank (ZMod 2) S := by
    have h := LinearMap.finrank_range_add_finrank_ker linS
    change Module.finrank (ZMod 2) (LinearMap.range linS) + Module.finrank (ZMod 2) K =
      Module.finrank (ZMod 2) S at h
    omega
  have hZeroOn : ∀ u ∈ S', lin u = 0 := by rintro _ ⟨k, hk, rfl⟩; exact hk
  refine ⟨S', hSub, hRN, hZeroOn, ?_⟩
  have hSplit := Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset S)) (p := fun u : S => u ∈ K)
    (f := fun u : S => G (coset + u.1))
  rw [← hSplit]
  congr 1
  · symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨w.1, hSub w.2⟩ : S)) ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      exact ⟨Finset.mem_univ _, hZeroOn w.1 w.2⟩
    · intro w1 _ w2 _ hEq
      exact Subtype.ext (congrArg (Subtype.val : S → _) hEq)
    · intro u hu
      have hk : u ∈ K := (Finset.mem_filter.mp hu).2
      exact ⟨⟨u.1, ⟨u, hk, rfl⟩⟩, Finset.mem_univ _, Subtype.ext rfl⟩
    · intro _ _; rfl
  · symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨v0.1 + w.1, S.add_mem v0.2 (hSub w.2)⟩ : S))
      ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, fun hk => ?_⟩
      have h0 : lin (v0.1 + w.1) = 0 := hk
      rw [map_add, hv0, hZeroOn w.1 w.2, add_zero] at h0
      exact one_ne_zero h0
    · intro w1 _ w2 _ hEq
      exact Subtype.ext (add_left_cancel (congrArg (Subtype.val : S → _) hEq))
    · intro u hu
      have hnk : lin u.1 ≠ 0 := (Finset.mem_filter.mp hu).2
      have hu1 : lin u.1 = 1 := z2_eq_one_of_ne_zero hnk
      have hDiffK : u - v0 ∈ K := by
        change lin (u.1 - v0.1) = 0
        rw [map_sub, hu1, hv0, sub_self]
      refine ⟨⟨u.1 - v0.1, ⟨u - v0, hDiffK, rfl⟩⟩, Finset.mem_univ _, ?_⟩
      ext; simp [add_sub_cancel]
    · intro _ _; rw [add_assoc]

private theorem isAffineOn_snocWire_c5 {d m : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (w : (Fin d → ZMod 2) → (Fin m → Bool))
    (val : (Fin d → ZMod 2) → Bool)
    (hW : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (w z i)))
    (hVal : IsAffineOn S coset (fun z => b2z (val z)))
    (i : Fin (m + 1)) :
    IsAffineOn S coset (fun z => b2z (snocWire (w z) (val z) i)) := by
  by_cases hi : i.val < m
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (w z ⟨i.val, hi⟩)) := by funext z; simp [snocWire, hi]
    rw [hEq]; exact hW ⟨i.val, hi⟩
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (val z)) := by funext z; simp [snocWire, hi]
    rw [hEq]; exact hVal

open Classical in
/-- **Multi-Output Shared-DAG Schnorr / Coset-Splitting Induction**:
    For any `P : Prog m M`, `w`-wire output selector `outs : Fin w → Bool ⊕ Fin M`, and
    **any** truth-table decoder `g : (Fin w → Bool) → Bool`, if `P.changeCount + w + 1 ≤ finrank S`,
    then `g` composed with `outs` sums to `0 ∈ ZMod 2` across `coset + S`. -/
theorem sum_prog_decoder_eq_zero_of_changeCount_add_width_lt :
    {m M : ℕ} → (P : Prog m M) → {d w : ℕ} →
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) →
    (coset : Fin d → ZMod 2) →
    (inp : (Fin d → ZMod 2) → (Fin m → Bool)) →
    (hAff : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (inp z i))) →
    (outs : Fin w → Bool ⊕ Fin M) →
    (g : (Fin w → Bool) → Bool) →
    (hRank : P.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S) →
    (∑ u : S, b2z (g (fun j : Fin w =>
      match outs j with
      | .inl b => b
      | .inr idx => evalProg P (inp (coset + u.1)) idx))) = 0
  | _, _, .nil _, _, _, S, coset, inp, hAff, outs, g, hRank => by
      apply sum_decoder_affine_coset_eq_zero S coset
        (fun z j => match outs j with | .inl b => b | .inr idx => inp z idx)
      · intro j
        cases outs j with
        | inl b => exact isAffineOn_const S coset (b2z b)
        | inr idx => exact hAff idx
      · simpa [Prog.changeCount] using hRank
  | m, _, .cons (.const b) rest, _, _, S, coset, inp, hAff, outs, g, hRank => by
      have hAff' := isAffineOn_snocWire_c5 S coset inp (fun _ => b) hAff
        (isAffineOn_const S coset (b2z b))
      exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset
        (fun z => snocWire (inp z) b) hAff' outs g (by simpa [Prog.changeCount] using hRank)
  | m, _, .cons (.other u v) rest, _, _, S, coset, inp, hAff, outs, g, hRank => by
      have hVal : IsAffineOn S coset (fun z => b2z (otherOp (inp z u) (inp z v))) := by
        have hEq : (fun z => b2z (otherOp (inp z u) (inp z v))) =
            (fun z => b2z (inp z u) + b2z (inp z v)) :=
          funext fun z => b2z_other (inp z u) (inp z v)
        rw [hEq]
        exact isAffineOn_add (hAff u) (hAff v)
      have hAff' := isAffineOn_snocWire_c5 S coset inp
        (fun z => otherOp (inp z u) (inp z v)) hAff hVal
      exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset
        (fun z => snocWire (inp z) (otherOp (inp z u) (inp z v))) hAff' outs g
        (by simpa [Prog.changeCount] using hRank)
  | m, _, .cons (.change u v) rest, _, w, S, coset, inp, hAff, outs, g, hRank => by
      let inp' := fun z => snocWire (inp z) (changeOp (inp z u) (inp z v))
      rcases hAff u with ⟨cu, linu, hUeq⟩
      dsimp only at hUeq
      by_cases hConst : ∀ z ∈ S, linu z = 0
      · have hVal : IsAffineOn S coset (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul cu (hAff v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change, hUeq z hz, hConst z hz, add_zero]
          exact hVeq z hz
        have hAff' := isAffineOn_snocWire_c5 S coset inp
          (fun z => changeOp (inp z u) (inp z v)) hAff hVal
        have hRank' : rest.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S := by
          simp only [Prog.changeCount] at hRank; omega
        exact sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S coset inp' hAff'
          outs g hRank'
      · push Not at hConst
        obtain ⟨z0, hz0S, hz0ne⟩ := hConst
        have hz01 : linu z0 = 1 := z2_eq_one_of_ne_zero hz0ne
        obtain ⟨S', hSub, hRN, hZeroOn, hSplitSum⟩ :=
          coset_hyperplane_split_c5 S coset linu ⟨z0, hz0S⟩ hz01
            (fun z => b2z (g (fun j =>
              match outs j with
              | .inl b => b
              | .inr idx => evalProg rest (inp' z) idx)))
        have hRank' : rest.changeCount + w + 1 ≤ Module.finrank (ZMod 2) S' := by
          simp only [Prog.changeCount] at hRank; omega
        have hW0 : ∀ j : Fin m, IsAffineOn S' coset (fun z => b2z (inp z j)) := by
          intro j
          have h0 := isAffineOn_mono hSub 0 S.zero_mem (hAff j)
          rw [add_zero] at h0; exact h0
        have hVal0 : IsAffineOn S' coset (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul cu (hW0 v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change, hUeq z (hSub hz), hZeroOn z hz, add_zero]
          exact hVeq z hz
        have hAff0 := isAffineOn_snocWire_c5 S' coset inp
          (fun z => changeOp (inp z u) (inp z v)) hW0 hVal0
        have hW1 : ∀ j : Fin m, IsAffineOn S' (coset + z0) (fun z => b2z (inp z j)) :=
          fun j => isAffineOn_mono hSub z0 hz0S (hAff j)
        have hVal1 : IsAffineOn S' (coset + z0) (fun z => b2z (changeOp (inp z u) (inp z v))) := by
          rcases isAffineOn_const_mul (cu + 1) (hW1 v) with ⟨cv, linv, hVeq⟩
          dsimp only at hVeq
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change]
          have hUz : b2z (inp ((coset + z0) + z) u) = cu + 1 := by
            have h0 := hUeq (z0 + z) (S.add_mem hz0S (hSub hz))
            rw [add_assoc, h0, map_add, hz01, hZeroOn z hz, add_zero]
          rw [hUz]
          exact hVeq z hz
        have hAff1 := isAffineOn_snocWire_c5 S' (coset + z0) inp
          (fun z => changeOp (inp z u) (inp z v)) hW1 hVal1
        have hSum0 := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S' coset inp'
          hAff0 outs g hRank'
        have hSum1 := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt rest S' (coset + z0)
          inp' hAff1 outs g hRank'
        change (∑ u : S, b2z (g (fun j =>
          match outs j with
          | .inl b => b
          | .inr idx => evalProg rest (inp' (coset + u.1)) idx))) = 0
        rw [hSplitSum, hSum0, hSum1, add_zero]

/-- **General Odd-Cube Linear-Width `PanelCost.J w` & `PanelCost.E = 1` Theorem**:
    Upgrades `panelCost_J_one_le_J_add_pow` from exponential `2^w` loss (`w = O(log d)`) to
    **exact linear `- w` subtraction (`d - w ≤ PanelCost.J w f`)** across **all** panel widths `w > 0`! -/
theorem odd_cube_panelCost_J_ge_sub_width {n d w : ℕ} (hw : 0 < w)
    (f : Perp.Question (PanelCost.Input n))
    (φ : (Fin d → ZMod 2) → PanelCost.Input n)
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)))
    (hOdd : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) = 1) :
    (∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f → d ≤ PanelCost.cost Q + w) ∧
    d - w ≤ PanelCost.J w f ∧
    (∀ budget : ℕ, budget + w < d → PanelCost.E budget w f = 1) := by
  have hEnc : ∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f → d ≤ PanelCost.cost Q + w := by
    intro Q ⟨g, hg⟩
    by_contra hlt
    have hRank : Q.prog.changeCount + w + 1 ≤
        Module.finrank (ZMod 2) (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) := by
      rw [finrank_top, Module.finrank_pi, Fintype.card_fin]
      change PanelCost.cost Q + w < d at *
      omega
    have hZeroSub := sum_prog_decoder_eq_zero_of_changeCount_add_width_lt Q.prog ⊤ 0 φ hAff
      Q.outs g hRank
    let eTop : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) ≃ (Fin d → ZMod 2) :=
      { toFun := Subtype.val
        invFun := fun u => ⟨u, Submodule.mem_top⟩
        left_inv := fun ⟨_, _⟩ => rfl
        right_inv := fun _ => rfl }
    have hZero' : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) = 0 := by
      classical
      have hStep : (∑ z : Fin d → ZMod 2, b2z (f (φ z))) =
          ∑ u : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)),
            b2z (g (fun j : Fin w =>
              match Q.outs j with
              | .inl b => b
              | .inr idx => evalProg Q.prog (φ (0 + u.1)) idx)) := by
        refine Fintype.sum_equiv eTop.symm _ _ fun z => ?_
        change b2z (f (φ z)) = b2z (g fun j =>
          match Q.outs j with
          | .inl b => b
          | .inr idx => evalProg Q.prog (φ (0 + z)) idx)
        rw [zero_add, ← hg (φ z)]
        congr 2
        funext j
        unfold PanelCost.read Decider.eval
        cases Q.outs j <;> rfl
      refine hStep.trans ?_
      rw [← hZeroSub]
      refine Finset.sum_congr (by ext x; simp) fun x _ => ?_
      congr 1
      apply congrArg g
      funext j
      cases Q.outs j with
      | inl _ => rfl
      | inr _ => rfl
    rw [hOdd] at hZero'
    exact one_ne_zero hZero'
  classical
  have hJ : d - w ≤ PanelCost.J w f := by
    obtain ⟨Q₀, hCost₀, hExact₀⟩ := (PanelCost.least hw f).1
    have hle := hEnc Q₀ hExact₀
    omega
  refine ⟨hEnc, hJ, fun budget hlt => ?_⟩
  rw [PanelCost.threshold budget hw f]
  omega

/-- `PanelCost.J w` is invariant under Boolean negation of the target question `f` (zero extra gates). -/
theorem panelCost_J_not_eq {n w : ℕ} (f : Perp.Question (PanelCost.Input n)) :
    PanelCost.J w (fun x => !f x) = PanelCost.J w f := by
  unfold PanelCost.J
  congr 1
  ext s
  change (∃ Q : PanelCost.Encoder n w, PanelCost.cost Q = s ∧ PanelCost.exactRead Q (fun x => !f x)) ↔
    (∃ Q : PanelCost.Encoder n w, PanelCost.cost Q = s ∧ PanelCost.exactRead Q f)
  constructor
  · rintro ⟨Q, hC, g, hg⟩
    refine ⟨Q, hC, fun y => !g y, fun x => ?_⟩
    dsimp only at hg ⊢
    rw [hg x, Bool.not_not]
  · rintro ⟨Q, hC, g, hg⟩
    refine ⟨Q, hC, fun y => !g y, fun x => ?_⟩
    dsimp only
    rw [hg x]

/-- Flat `2 * D`-wire wrapper for `subsetIncidence D` on `PanelCost.Input (2 * D)`. -/
def subsetIncidenceFlat (D : ℕ) (x : PanelCost.Input (2 * D)) : Bool :=
  subsetIncidence D (fun i => x ⟨i.val, by omega⟩) (fun i => x ⟨D + i.val, by omega⟩)

/-- Sequential conjunction chain folding `m` extra wires onto `base` with `m` `.change` gates. -/
private theorem andFoldProg : ∀ (m M : ℕ) (base : Fin M) (extra : Fin m → Fin M),
    ∃ (M' : ℕ) (P : Prog M M') (out : Fin M'),
      P.changeCount = m ∧
      ∀ x : Fin M → Bool,
        evalProg P x out = (x base && decide (∀ r : Fin m, x (extra r) = true))
  | 0, M, base, _ =>
      ⟨M, .nil M, base, rfl, fun x => by simp [evalProg]⟩
  | m + 1, M, base, extra => by
      obtain ⟨M₁, P₁, out₁, hcc₁, hev₁⟩ := andFoldProg m M base (fun r => extra r.castSucc)
      let nextW : Fin M₁ := ⟨(extra (Fin.last m)).val, lt_of_lt_of_le (extra (Fin.last m)).isLt P₁.le⟩
      let Pstep : Prog M₁ (M₁ + 1) := .cons (.change out₁ nextW) (.nil (M₁ + 1))
      refine ⟨M₁ + 1, P₁.trans Pstep, Fin.last M₁, ?_, fun x => ?_⟩
      · simp [Pstep, Prog.changeCount_trans, Prog.changeCount, hcc₁]
      · simp only [Pstep, evalProg_trans, evalProg, snocWire_last, evalGate, changeOp]
        rw [hev₁ x, evalProg_prefix P₁ x (extra (Fin.last m)), Bool.and_assoc]
        congr 1
        by_cases h1 : (∀ r : Fin m, x (extra r.castSucc) = true) ∧ x (extra (Fin.last m)) = true
        · have hAll : ∀ r : Fin (m + 1), x (extra r) = true := fun r =>
            Fin.lastCases h1.2 h1.1 r
          simp [h1.1, h1.2, hAll]
        · have hNotAll : ¬ ∀ r : Fin (m + 1), x (extra r) = true := fun hAll =>
            h1 ⟨fun r => hAll r.castSucc, hAll (Fin.last m)⟩
          rw [decide_eq_false hNotAll]
          by_cases hA : ∀ r : Fin m, x (extra r.castSucc) = true
          · have hB : ¬ (x (extra (Fin.last m)) = true) := fun hB => h1 ⟨hA, hB⟩
            simp [hA, hB]
          · simp [hA]

/-- **Exact All-Width Multi-Output `PanelCost.J w` Curve for Subset-Incidence (`2D - min(w, 2D)`)**:
    For every `D ≥ 1` and every positive panel width `w ≥ 1`, both `subsetIncidenceFlat D` and its
    negation `!subsetIncidenceFlat D` have **exact** shared-encoder multiplicative cost
    `PanelCost.J w = 2 * D - min w (2 * D) = 2 * D - w`. -/
theorem subsetIncidence_panelCost_J_exact_all_widths {D w : ℕ} (_hD : 1 ≤ D) (hw : 1 ≤ w) :
    PanelCost.J w (subsetIncidenceFlat D) = 2 * D - min w (2 * D) ∧
    PanelCost.J w (subsetIncidenceFlat D) = 2 * D - w ∧
    PanelCost.J w (fun x => !subsetIncidenceFlat D x) = 2 * D - min w (2 * D) := by
  have hMinEq : 2 * D - min w (2 * D) = 2 * D - w := by omega
  -- 1. Lower bound `2 * D - w ≤ PanelCost.J w (subsetIncidenceFlat D)`:
  let φ : (Fin (2 * D) → ZMod 2) → PanelCost.Input (2 * D) := fun z idx => z2b (z idx)
  have hAff : ∀ idx : Fin (2 * D), IsAffineOn ⊤ 0 (fun z => b2z (φ z idx)) :=
    fun idx => ⟨0, LinearMap.proj idx, fun u _ => by simp [φ]⟩
  have hOdd : (∑ z : Fin (2 * D) → ZMod 2, b2z (subsetIncidenceFlat D (φ z))) = 1 := by
    have hEq : (∑ z : Fin (2 * D) → ZMod 2, b2z (subsetIncidenceFlat D (φ z))) =
        ∑ p : (Fin D → Bool) × (Fin D → Bool), boolToZ2 (subsetIncidence D p.1 p.2) := by
      refine Fintype.sum_equiv (pairEquivZ2 D) _ _ fun z => ?_
      rw [b2z_eq_boolToZ2]
      rfl
    rw [hEq]
    exact sum_subsetIncidence_zmod2_eq_one D
  have hLower : 2 * D - w ≤ PanelCost.J w (subsetIncidenceFlat D) :=
    (odd_cube_panelCost_J_ge_sub_width hw (subsetIncidenceFlat D) φ hAff hOdd).2.1
  -- 2. Constructive matching upper bound `PanelCost.J w (subsetIncidenceFlat D) ≤ 2 * D - w`:
  have hApplySplit : ∀ x : PanelCost.Input (2 * D),
      applyWiring (splitWireMap D) (fun i => x ⟨i.val, by omega⟩)
        (fun i => x ⟨D + i.val, by omega⟩) = x := by
    intro x; funext idx
    unfold applyWiring splitWireMap
    by_cases hlt : idx.val < D
    · simp [hlt]
    · simp only [hlt, ↓reduceDIte]
      congr 1; ext; dsimp; omega
  have hUpper : PanelCost.J w (subsetIncidenceFlat D) ≤ 2 * D - w := by
    by_cases hw2D : 2 * D ≤ w
    · let Q : PanelCost.Encoder (2 * D) w :=
        ⟨2 * D, .nil (2 * D), fun j => if h : j.val < 2 * D then .inr ⟨j.val, h⟩ else .inl false⟩
      have hExact : PanelCost.exactRead Q (subsetIncidenceFlat D) := by
        refine ⟨fun y => subsetIncidence D (fun i => y ⟨i.val, by omega⟩)
          (fun i => y ⟨D + i.val, by omega⟩), fun x => ?_⟩
        dsimp only
        unfold subsetIncidenceFlat
        have hA : (fun i : Fin D => PanelCost.read Q x ⟨i.val, by omega⟩) =
            (fun i : Fin D => x ⟨i.val, by omega⟩) := by
          funext i
          have hi : i.val < 2 * D := by omega
          simp [PanelCost.read, Q, Decider.eval, evalProg, hi]
        have hU : (fun i : Fin D => PanelCost.read Q x ⟨D + i.val, by omega⟩) =
            (fun i : Fin D => x ⟨D + i.val, by omega⟩) := by
          funext i
          have hi : D + i.val < 2 * D := by omega
          simp [PanelCost.read, Q, Decider.eval, evalProg, hi]
        rw [hA, hU]
      have hLe := (PanelCost.least hw (subsetIncidenceFlat D)).2 ⟨Q, rfl, hExact⟩
      have hCost0 : PanelCost.cost Q = 0 := rfl
      omega
    · by_cases hwD : D ≤ w
      · let k := 2 * D - w
        have hkLe : k ≤ D := by dsimp [k]; omega
        obtain ⟨M₀, P₀, subW, hcc₀, _, _, heval₀⟩ := subsetBitsProg D k hkLe
        let outs : Fin w → Bool ⊕ Fin M₀ := fun j =>
          if h1 : j.val < k then
            .inr (subW ⟨j.val, h1⟩)
          else if h2 : j.val < k + (D - k) then
            .inr ⟨k + (j.val - k), lt_of_lt_of_le (by omega) P₀.le⟩
          else
            .inr ⟨D + k + (j.val - (k + (D - k))), lt_of_lt_of_le (by dsimp [k] at *; omega) P₀.le⟩
        let Q : PanelCost.Encoder (2 * D) w := ⟨M₀, P₀, outs⟩
        have hExact : PanelCost.exactRead Q (subsetIncidenceFlat D) := by
          let dec : PanelCost.Input w → Bool := fun y =>
            decide ((∀ r : Fin k, y ⟨r.val, by dsimp [k] at r; omega⟩ = true) ∧
              (∀ t : Fin (D - k),
                y ⟨k + t.val, by dsimp [k] at *; omega⟩ = true →
                y ⟨k + (D - k) + t.val, by dsimp [k] at *; omega⟩ = true))
          refine ⟨dec, fun x => ?_⟩
          have hSubR : ∀ r : Fin k, PanelCost.read Q x ⟨r.val, by dsimp [k] at r; omega⟩ =
              decide (x ⟨r.val, by omega⟩ = true → x ⟨D + r.val, by omega⟩ = true) := by
            intro r
            have hev := heval₀ (fun i => x ⟨i.val, by omega⟩) (fun i => x ⟨D + i.val, by omega⟩) r
            rw [hApplySplit x] at hev
            simp [PanelCost.read, Q, outs, r.isLt, Decider.eval, hev]
          have hRemA : ∀ t : Fin (D - k),
              PanelCost.read Q x ⟨k + t.val, by dsimp [k] at *; omega⟩ =
                x ⟨k + t.val, by omega⟩ := by
            intro t
            have hnot1 : ¬ (k + t.val < k) := by omega
            have h2 : k + t.val < k + (D - k) := by omega
            simp only [PanelCost.read, Q, outs, hnot1, h2, ↓reduceDIte, Decider.eval]
            have hPref := evalProg_prefix P₀ x ⟨k + t.val, by omega⟩
            convert hPref using 2
            ext; dsimp; omega
          have hRemU : ∀ t : Fin (D - k),
              PanelCost.read Q x ⟨k + (D - k) + t.val, by dsimp [k] at *; omega⟩ =
                x ⟨D + (k + t.val), by omega⟩ := by
            intro t
            have hnot1 : ¬ (k + (D - k) + t.val < k) := by omega
            have hnot2 : ¬ (k + (D - k) + t.val < k + (D - k)) := by omega
            simp only [PanelCost.read, Q, outs, hnot1, hnot2, ↓reduceDIte, Decider.eval]
            have hPref := evalProg_prefix P₀ x ⟨D + (k + t.val), by omega⟩
            convert hPref using 2
            ext; dsimp; omega
          dsimp only [dec, subsetIncidenceFlat, subsetIncidence]
          simp only [hSubR, hRemA, hRemU, decide_eq_true_eq]
          refine decide_eq_decide.mpr ⟨?_, ?_⟩
          · rintro ⟨hFirst, hSecond⟩ i hi
            by_cases hik : i.val < k
            · exact hFirst ⟨i.val, hik⟩ hi
            · have hiEq : (⟨k + (i.val - k), by omega⟩ : Fin (2 * D)) = ⟨i.val, by omega⟩ :=
                Fin.ext (by dsimp; omega)
              have huEq : (⟨D + (k + (i.val - k)), by omega⟩ : Fin (2 * D)) = ⟨D + i.val, by omega⟩ :=
                Fin.ext (by dsimp; omega)
              have ht := hSecond ⟨i.val - k, by omega⟩
              rw [hiEq, huEq] at ht
              exact ht hi
          · intro hAll
            refine ⟨fun r => hAll ⟨r.val, by omega⟩, fun t => hAll ⟨k + t.val, by omega⟩⟩
        have hLe := (PanelCost.least hw (subsetIncidenceFlat D)).2 ⟨Q, rfl, hExact⟩
        have hCostQ : PanelCost.cost Q = k := hcc₀
        omega
      · -- Case `1 ≤ w < D`: `D` clause gates + `(D - w)` chain conjunction gates = `2 * D - w`!
        obtain ⟨M₀, P₀, subW, hcc₀, _, _, heval₀⟩ := subsetBitsProg D D le_rfl
        obtain ⟨M₁, P₁, outLast, hcc₁, heval₁⟩ :=
          andFoldProg (D - w) M₀ (subW ⟨w - 1, by omega⟩)
            (fun r => subW ⟨w + r.val, by omega⟩)
        let Pfull := P₀.trans P₁
        let outs : Fin w → Bool ⊕ Fin M₁ := fun j =>
          if hj : j.val < w - 1 then
            .inr ⟨(subW ⟨j.val, by omega⟩).val, lt_of_lt_of_le (subW ⟨j.val, by omega⟩).isLt P₁.le⟩
          else
            .inr outLast
        let Q : PanelCost.Encoder (2 * D) w := ⟨M₁, Pfull, outs⟩
        have hExact : PanelCost.exactRead Q (subsetIncidenceFlat D) := by
          refine ⟨fun y => decide (∀ j : Fin w, y j = true), fun x => ?_⟩
          have hSubAll : ∀ i : Fin D, evalProg P₀ x (subW i) =
              decide (x ⟨i.val, by omega⟩ = true → x ⟨D + i.val, by omega⟩ = true) := by
            intro i
            have hev := heval₀ (fun r => x ⟨r.val, by omega⟩) (fun r => x ⟨D + r.val, by omega⟩) i
            rwa [hApplySplit x] at hev
          have hHead : ∀ (j : Fin w) (hj : j.val < w - 1),
              PanelCost.read Q x j = evalProg P₀ x (subW ⟨j.val, by omega⟩) := by
            intro j hj
            simp only [PanelCost.read, Q, Pfull, outs, hj, ↓reduceDIte, Decider.eval,
              evalProg_trans]
            exact evalProg_prefix P₁ (evalProg P₀ x) (subW ⟨j.val, by omega⟩)
          have hTail : PanelCost.read Q x ⟨w - 1, by omega⟩ =
              (evalProg P₀ x (subW ⟨w - 1, by omega⟩) &&
                decide (∀ r : Fin (D - w), evalProg P₀ x (subW ⟨w + r.val, by omega⟩) = true)) := by
            have hnot : ¬ (w - 1 < w - 1) := Nat.lt_irrefl _
            simp only [PanelCost.read, Q, Pfull, outs, hnot, ↓reduceDIte, Decider.eval,
              evalProg_trans]
            exact heval₁ (evalProg P₀ x)
          unfold subsetIncidenceFlat subsetIncidence
          refine decide_eq_decide.mpr ⟨?_, ?_⟩
          · intro hAllJ i
            by_cases hi1 : i.val < w - 1
            · have hj := hAllJ ⟨i.val, by omega⟩
              rw [hHead ⟨i.val, by omega⟩ hi1, hSubAll i] at hj
              exact of_decide_eq_true hj
            · have hLast := hAllJ ⟨w - 1, by omega⟩
              rw [hTail, Bool.and_eq_true, decide_eq_true_eq] at hLast
              by_cases hi2 : i.val = w - 1
              · have hEqI : i = ⟨w - 1, by omega⟩ := Fin.ext hi2
                have hDec : decide (x ⟨(⟨w - 1, by omega⟩ : Fin D).val, by omega⟩ = true →
                    x ⟨D + (⟨w - 1, by omega⟩ : Fin D).val, by omega⟩ = true) = true :=
                  (hSubAll ⟨w - 1, by omega⟩).symm.trans hLast.1
                rw [hEqI]; exact of_decide_eq_true hDec
              · have hEqI : i = ⟨w + (i.val - w), by omega⟩ := Fin.ext (by dsimp; omega)
                have hr := hLast.2 ⟨i.val - w, by omega⟩
                rw [hSubAll] at hr
                rw [hEqI]; exact of_decide_eq_true hr
          · intro hSub j
            by_cases hj : j.val < w - 1
            · rw [hHead j hj, hSubAll]
              exact decide_eq_true (hSub ⟨j.val, by omega⟩)
            · have hjEq : j = ⟨w - 1, by omega⟩ := Fin.ext (by have := j.isLt; dsimp; omega)
              rw [hjEq, hTail]
              simp only [hSubAll, Bool.and_eq_true, decide_eq_true_eq]
              exact ⟨hSub ⟨w - 1, by omega⟩, fun r => hSub ⟨w + r.val, by omega⟩⟩
        have hLe := (PanelCost.least hw (subsetIncidenceFlat D)).2 ⟨Q, rfl, hExact⟩
        have hCostQ : PanelCost.cost Q = 2 * D - w := by
          dsimp [Q, PanelCost.cost, Pfull]
          rw [Prog.changeCount_trans, hcc₀, hcc₁]
          omega
        omega
  have hExactJ : PanelCost.J w (subsetIncidenceFlat D) = 2 * D - w := le_antisymm hUpper hLower
  refine ⟨hExactJ.trans hMinEq.symm, hExactJ, ?_⟩
  rw [panelCost_J_not_eq, hExactJ, hMinEq]

/-- **Unrestricted-Depth (`δ = ∞`) Linear-Width `PanelCost.J w` & `PanelCost.E = 1` Theorem on `eval_S` and `eval_K`**:
    Upgrades Cycle 4's `budget + 2^w < 2 * s^3` bound (which collapsed at `w = ⌈log₂(2s^3)⌉`) to
    **all panel widths `0 < w` with `budget + w < 2 * s^3`**, proving `2 * s^3 - w ≤ PanelCost.J w`
    (so at linear panel width `w = s^3 = Θ(M)`, `PanelCost.J (s^3) ≥ s^3 = Ω(M)`!). -/
theorem unrestricted_depth_cubic_panelCost_all_widths {s : ℕ} (hs : 3 ≤ s) :
    let NW := 8 * Fintype.card (Triple (7 * s - 9))
    let fS : Perp.Question (PanelCost.Input NW) :=
      fun w => eval_S ((instanceWireEquiv (7 * s - 9)).symm w)
    (∀ w : ℕ, 0 < w → 2 * s ^ 3 - w ≤ PanelCost.J w fS) ∧
    (∀ budget w : ℕ, 0 < w → budget + w < 2 * s ^ 3 → PanelCost.E budget w fS = 1) ∧
    s ^ 3 ≤ PanelCost.J (s ^ 3) fS ∧
    (∀ k < 7 * s - 9,
      let fK : Perp.Question (PanelCost.Input NW) :=
        fun w => eval_K k ((instanceWireEquiv (7 * s - 9)).symm w)
      (∀ w : ℕ, 0 < w → 2 * s ^ 3 - w ≤ PanelCost.J w fK) ∧
      (∀ budget w : ℕ, 0 < w → budget + w < 2 * s ^ 3 → PanelCost.E budget w fK = 1) ∧
      s ^ 3 ≤ PanelCost.J (s ^ 3) fK) := by
  intro NW fS
  have hs3Pos : 0 < s ^ 3 := Nat.one_le_pow 3 s (by omega)
  have hS_J : ∀ w : ℕ, 0 < w → 2 * s ^ 3 - w ≤ PanelCost.J w fS := fun w hw =>
    (odd_cube_panelCost_J_ge_sub_width hw fS (cubicOddCubePhi hs)
      (cubicOddCubePhi_isAffine hs) (sum_eval_S_cubicOddCubePhi hs)).2.1
  have hS_E : ∀ budget w : ℕ, 0 < w → budget + w < 2 * s ^ 3 → PanelCost.E budget w fS = 1 :=
    fun budget w hw hlt =>
      (odd_cube_panelCost_J_ge_sub_width hw fS (cubicOddCubePhi hs)
        (cubicOddCubePhi_isAffine hs) (sum_eval_S_cubicOddCubePhi hs)).2.2 budget hlt
  have hS_lin : s ^ 3 ≤ PanelCost.J (s ^ 3) fS := by
    have h := hS_J (s ^ 3) hs3Pos; omega
  refine ⟨hS_J, hS_E, hS_lin, fun k hk => ?_⟩
  intro fK
  have hK_J : ∀ w : ℕ, 0 < w → 2 * s ^ 3 - w ≤ PanelCost.J w fK := fun w hw =>
    (odd_cube_panelCost_J_ge_sub_width hw fK (cubicOddCubePhi hs)
      (cubicOddCubePhi_isAffine hs) (sum_eval_K_cubicOddCubePhi hs hk)).2.1
  have hK_E : ∀ budget w : ℕ, 0 < w → budget + w < 2 * s ^ 3 → PanelCost.E budget w fK = 1 :=
    fun budget w hw hlt =>
      (odd_cube_panelCost_J_ge_sub_width hw fK (cubicOddCubePhi hs)
        (cubicOddCubePhi_isAffine hs) (sum_eval_K_cubicOddCubePhi hs hk)).2.2 budget hlt
  have hK_lin : s ^ 3 ≤ PanelCost.J (s ^ 3) fK := by
    have h := hK_J (s ^ 3) hs3Pos; omega
  exact ⟨hK_J, hK_E, hK_lin⟩

/-! ## 3. `Width.raw` Operand-Mask Kernel Bound & `V8` Congruence-Simplicity (`4^D` Classes) -/

private def eVec (n : ℕ) (i : Fin n) : Fin n → ZMod 2 :=
  fun j => if j = i then 1 else 0

@[simp] private lemma eVec_same (n : ℕ) (i : Fin n) : eVec n i i = 1 := by
  simp [eVec]

private lemma eVec_ne (n : ℕ) {i j : Fin n} (h : j ≠ i) : eVec n i j = 0 := by
  simp [eVec, h]

/-- `ZMod 2`-valued subset-incidence predicate on `Fin (2 * D) → ZMod 2`. -/
def subsetIncidenceZ2 (D : ℕ) (z : Fin (2 * D) → ZMod 2) : ZMod 2 :=
  b2z (subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2)

/-- **`Width.Aperiodic` Theorem for `subsetIncidenceZ2 D` (and its negation)**:
    For every `D : ℕ`, `subsetIncidenceZ2 D` has trivial translation-period subgroup `{0}`
    (`Width.Aperiodic (subsetIncidenceZ2 D)`). -/
theorem subsetIncidence_aperiodic (D : ℕ) :
    Width.Aperiodic (subsetIncidenceZ2 D) ∧
    Width.Aperiodic (fun z => 1 + subsetIncidenceZ2 D z) := by
  have hMain : Width.Aperiodic (subsetIncidenceZ2 D) := by
    intro d hPer
    by_contra hdNe
    have hEx : ∃ idx : Fin (2 * D), d idx ≠ 0 := by
      by_contra hAll0
      push Not at hAll0
      exact hdNe (funext hAll0)
    by_cases hAlpha : ∃ e : Fin D, d ⟨e.val, by omega⟩ ≠ 0
    · rcases hAlpha with ⟨e, hdeNe⟩
      have hde1 : d ⟨e.val, by omega⟩ = 1 := z2_eq_one_of_ne_zero hdeNe
      -- 1. Evaluate at `z = 0`: `subsetIncidenceZ2 D 0 = 1`, forcing `d ⟨D + e.val, _⟩ = 1`:
      have hAt0 : subsetIncidenceZ2 D 0 = 1 := by
        unfold subsetIncidenceZ2
        have hSub0 : subsetIncidence D (pairEquivZ2 D 0).1 (pairEquivZ2 D 0).2 = true := by
          unfold subsetIncidence
          refine decide_eq_true fun j hj => ?_
          dsimp [pairEquivZ2] at hj
          simp [z2b] at hj
        simp [hSub0, b2z]
      have hAtD : subsetIncidenceZ2 D d = 1 := by
        have h := hPer 0; rwa [zero_add, hAt0] at h
      have hSubD : subsetIncidence D (pairEquivZ2 D d).1 (pairEquivZ2 D d).2 = true := by
        unfold subsetIncidenceZ2 at hAtD
        cases hs : subsetIncidence D (pairEquivZ2 D d).1 (pairEquivZ2 D d).2 <;>
          simp [hs, b2z] at hAtD ⊢
      have hdu1 : d ⟨D + e.val, by omega⟩ = 1 := by
        have hae : (pairEquivZ2 D d).1 e = true := by simp [pairEquivZ2, z2b, hde1]
        have hue : (pairEquivZ2 D d).2 e = true := (of_decide_eq_true hSubD) e hae
        simpa [pairEquivZ2, z2b] using hue
      -- 2. Evaluate at `z₁ := eVec (2 * D) ⟨D + e.val, _⟩`:
      let uIdx : Fin (2 * D) := ⟨D + e.val, by omega⟩
      let z₁ : Fin (2 * D) → ZMod 2 := eVec (2 * D) uIdx
      have hZ1 : subsetIncidenceZ2 D z₁ = 1 := by
        unfold subsetIncidenceZ2
        have hSub1 : subsetIncidence D (pairEquivZ2 D z₁).1 (pairEquivZ2 D z₁).2 = true := by
          unfold subsetIncidence
          refine decide_eq_true fun j hj => ?_
          have hne : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ uIdx :=
            ne_of_apply_ne Fin.val (by dsimp [uIdx]; omega)
          change z2b (eVec (2 * D) uIdx ⟨j.val, by omega⟩) = true at hj
          rw [eVec_ne _ hne] at hj
          simp [z2b] at hj
        simp [hSub1, b2z]
      have hZ1d : subsetIncidenceZ2 D (z₁ + d) = 0 := by
        unfold subsetIncidenceZ2
        have hSub0 : subsetIncidence D (pairEquivZ2 D (z₁ + d)).1 (pairEquivZ2 D (z₁ + d)).2 = false := by
          unfold subsetIncidence
          refine decide_eq_false fun hall => ?_
          have hne : (⟨e.val, by omega⟩ : Fin (2 * D)) ≠ uIdx :=
            ne_of_apply_ne Fin.val (by dsimp [uIdx]; omega)
          have hae : (pairEquivZ2 D (z₁ + d)).1 e = true := by
            change z2b (eVec (2 * D) uIdx ⟨e.val, by omega⟩ + d ⟨e.val, by omega⟩) = true
            rw [eVec_ne _ hne, zero_add, hde1]
            decide
          have hue := hall e hae
          change z2b (eVec (2 * D) uIdx uIdx + d uIdx) = true at hue
          rw [eVec_same, hdu1] at hue
          simp [z2b] at hue
        simp [hSub0, b2z]
      have hEq := hPer z₁
      rw [hZ1d, hZ1] at hEq
      exact zero_ne_one hEq
    · push Not at hAlpha
      rcases hEx with ⟨idx, hidxNe⟩
      have hgeD : D ≤ idx.val := by
        by_contra hlt
        exact hidxNe (hAlpha ⟨idx.val, Nat.lt_of_not_le hlt⟩)
      let e : Fin D := ⟨idx.val - D, by omega⟩
      have hdu1 : d ⟨D + e.val, by omega⟩ = 1 := by
        have hEqIdx : (⟨D + e.val, by omega⟩ : Fin (2 * D)) = idx := Fin.ext (by dsimp [e]; omega)
        rw [hEqIdx]
        exact z2_eq_one_of_ne_zero hidxNe
      let zAll : Fin (2 * D) → ZMod 2 := fun _ => 1
      have hAll1 : subsetIncidenceZ2 D zAll = 1 := by
        unfold subsetIncidenceZ2
        have hSub : subsetIncidence D (pairEquivZ2 D zAll).1 (pairEquivZ2 D zAll).2 = true := by
          unfold subsetIncidence
          exact decide_eq_true fun _ _ => by simp [pairEquivZ2, zAll, z2b]
        simp [hSub, b2z]
      have hAlld0 : subsetIncidenceZ2 D (zAll + d) = 0 := by
        unfold subsetIncidenceZ2
        have hSub0 : subsetIncidence D (pairEquivZ2 D (zAll + d)).1 (pairEquivZ2 D (zAll + d)).2 = false := by
          unfold subsetIncidence
          refine decide_eq_false fun hall => ?_
          have hae : (pairEquivZ2 D (zAll + d)).1 e = true := by
            dsimp [pairEquivZ2, zAll]
            rw [hAlpha e, add_zero]
            decide
          have hue := hall e hae
          dsimp [pairEquivZ2, zAll] at hue
          rw [hdu1] at hue
          simp [z2b] at hue
        simp [hSub0, b2z]
      have hEq := hPer zAll
      rw [hAlld0, hAll1] at hEq
      exact zero_ne_one hEq
  refine ⟨hMain, fun d hPerNeg => hMain d fun z => add_left_cancel (hPerNeg z)⟩

open Classical in
private lemma finrank_inf_ker_ge_c5 {d : ℕ}
    (U : Submodule (ZMod 2) (Fin d → ZMod 2))
    (φ : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2) :
    Module.finrank (ZMod 2) U ≤
      Module.finrank (ZMod 2) ↥(U ⊓ LinearMap.ker φ : Submodule (ZMod 2) (Fin d → ZMod 2)) + 1 := by
  let φU : U →ₗ[ZMod 2] ZMod 2 := φ.comp U.subtype
  let K : Submodule (ZMod 2) U := LinearMap.ker φU
  have hMapEq : (U ⊓ LinearMap.ker φ : Submodule (ZMod 2) (Fin d → ZMod 2)) =
      LinearMap.range (U.subtype.comp K.subtype) := by
    ext x
    simp only [Submodule.mem_inf, LinearMap.mem_ker, LinearMap.mem_range, LinearMap.comp_apply,
      Submodule.coe_subtype]
    constructor
    · rintro ⟨hxU, hx0⟩
      exact ⟨⟨⟨x, hxU⟩, hx0⟩, rfl⟩
    · rintro ⟨⟨⟨u, huU⟩, huK⟩, rfl⟩
      exact ⟨huU, huK⟩
  have hRankEq : Module.finrank (ZMod 2) ↥(U ⊓ LinearMap.ker φ : Submodule (ZMod 2) (Fin d → ZMod 2)) =
      Module.finrank (ZMod 2) K := by
    rw [hMapEq]
    exact LinearMap.finrank_range_of_inj
      ((Submodule.subtype_injective U).comp (Submodule.subtype_injective K))
  have hRangeLe : Module.finrank (ZMod 2) (LinearMap.range φU) ≤ 1 := by
    have h1 := Submodule.finrank_le (LinearMap.range φU)
    rw [Module.finrank_self] at h1
    exact h1
  have hRN := LinearMap.finrank_range_add_finrank_ker φU
  change Module.finrank (ZMod 2) (LinearMap.range φU) + Module.finrank (ZMod 2) K =
    Module.finrank (ZMod 2) U at hRN
  omega

open Classical in
private theorem prog_raw_operand_kernel :
    {m M : ℕ} → (P : Prog m M) → {d : ℕ} →
    (U : Submodule (ZMod 2) (Fin d → ZMod 2)) →
    (inp : (Fin d → ZMod 2) → (Fin m → Bool)) →
    (linIn : Fin m → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)) →
    (hShift : ∀ (i : Fin m) (z : Fin d → ZMod 2), ∀ u ∈ U,
      b2z (inp (z + u) i) = b2z (inp z i) + linIn i u) →
    ∃ (U' : Submodule (ZMod 2) (Fin d → ZMod 2))
      (linOut : Fin M → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)),
      U' ≤ U ∧
      Module.finrank (ZMod 2) U ≤ Module.finrank (ZMod 2) U' + 2 * P.changeCount ∧
      ∀ (idx : Fin M) (z : Fin d → ZMod 2), ∀ u ∈ U',
        b2z (evalProg P (inp (z + u)) idx) = b2z (evalProg P (inp z) idx) + linOut idx u
  | _, _, .nil _, _, U, _, linIn, hShift =>
      ⟨U, linIn, le_rfl, by simp [Prog.changeCount], hShift⟩
  | m, _, .cons (.const b) rest, d, U, inp, linIn, hShift => by
      let lin1 : Fin (m + 1) → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2) :=
        fun i => if h : i.val < m then linIn ⟨i.val, h⟩ else 0
      obtain ⟨U', linOut, hSub, hRk, hSh'⟩ :=
        prog_raw_operand_kernel rest U (fun z => snocWire (inp z) b) lin1 fun i z u hu => by
          dsimp only [snocWire, lin1]
          by_cases hi : i.val < m
          · simp only [hi, ↓reduceDIte]
            exact hShift ⟨i.val, hi⟩ z u hu
          · simp [hi]
      exact ⟨U', linOut, hSub, by simpa [Prog.changeCount] using hRk, hSh'⟩
  | m, _, .cons (.other i₁ i₂) rest, d, U, inp, linIn, hShift => by
      let lin1 : Fin (m + 1) → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2) :=
        fun i => if h : i.val < m then linIn ⟨i.val, h⟩ else linIn i₁ + linIn i₂
      obtain ⟨U', linOut, hSub, hRk, hSh'⟩ :=
        prog_raw_operand_kernel rest U
          (fun z => snocWire (inp z) (otherOp (inp z i₁) (inp z i₂))) lin1 fun i z u hu => by
          dsimp only [snocWire, lin1]
          by_cases hi : i.val < m
          · simp only [hi, ↓reduceDIte]
            exact hShift ⟨i.val, hi⟩ z u hu
          · simp only [hi, ↓reduceDIte, b2z_other, LinearMap.add_apply]
            rw [hShift i₁ z u hu, hShift i₂ z u hu]
            ring
      exact ⟨U', linOut, hSub, by simpa [Prog.changeCount] using hRk, hSh'⟩
  | m, _, .cons (.change i₁ i₂) rest, d, U, inp, linIn, hShift => by
      let U₁ := (U ⊓ LinearMap.ker (linIn i₁) : Submodule (ZMod 2) (Fin d → ZMod 2))
      let U₂ := (U₁ ⊓ LinearMap.ker (linIn i₂) : Submodule (ZMod 2) (Fin d → ZMod 2))
      have hRk1 : Module.finrank (ZMod 2) U ≤ Module.finrank (ZMod 2) U₁ + 1 :=
        finrank_inf_ker_ge_c5 U (linIn i₁)
      have hRk2 : Module.finrank (ZMod 2) U₁ ≤ Module.finrank (ZMod 2) U₂ + 1 :=
        finrank_inf_ker_ge_c5 U₁ (linIn i₂)
      let lin1 : Fin (m + 1) → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2) :=
        fun i => if h : i.val < m then linIn ⟨i.val, h⟩ else 0
      obtain ⟨U', linOut, hSub, hRk, hSh'⟩ :=
        prog_raw_operand_kernel rest U₂
          (fun z => snocWire (inp z) (changeOp (inp z i₁) (inp z i₂))) lin1 fun i z u hu => by
          have hu1 : u ∈ U₁ := hu.1
          have huU : u ∈ U := hu1.1
          have h01 : linIn i₁ u = 0 := LinearMap.mem_ker.mp hu1.2
          have h02 : linIn i₂ u = 0 := LinearMap.mem_ker.mp hu.2
          dsimp only [snocWire, lin1]
          by_cases hi : i.val < m
          · simp only [hi, ↓reduceDIte]
            exact hShift ⟨i.val, hi⟩ z u huU
          · simp only [hi, ↓reduceDIte, b2z_change, LinearMap.zero_apply, add_zero]
            rw [hShift i₁ z u huU, hShift i₂ z u huU, h01, h02, add_zero, add_zero]
      refine ⟨U', linOut, le_trans hSub (le_trans inf_le_left inf_le_left), ?_, hSh'⟩
      simp only [Prog.changeCount]
      omega

open Classical in
private lemma intersect_out_kernels_c5 {d : ℕ}
    (U : Submodule (ZMod 2) (Fin d → ZMod 2)) :
    ∀ (k : ℕ) (L : Fin k → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)),
      ∃ U' : Submodule (ZMod 2) (Fin d → ZMod 2),
        U' ≤ U ∧
        Module.finrank (ZMod 2) U ≤ Module.finrank (ZMod 2) U' + k ∧
        ∀ (j : Fin k), ∀ u ∈ U', L j u = 0
  | 0, _ => ⟨U, le_rfl, by simp, fun j => Fin.elim0 j⟩
  | k + 1, L => by
      obtain ⟨U₀, hSub₀, hRk₀, hZero₀⟩ := intersect_out_kernels_c5 U k (fun j => L j.castSucc)
      let U₁ := (U₀ ⊓ LinearMap.ker (L (Fin.last k)) : Submodule (ZMod 2) (Fin d → ZMod 2))
      have hRk₁ : Module.finrank (ZMod 2) U₀ ≤ Module.finrank (ZMod 2) U₁ + 1 :=
        finrank_inf_ker_ge_c5 U₀ (L (Fin.last k))
      refine ⟨U₁, le_trans inf_le_left hSub₀, by omega, fun j u hu => ?_⟩
      refine Fin.lastCases ?_ ?_ j
      · exact LinearMap.mem_ker.mp hu.2
      · intro r; exact hZero₀ r u hu.1

/-- **Obelisk `Width.raw` Operand-Mask Kernel Bound (`d ≤ 2 * PanelCost.J w f + w`, Even-Weight Resilient)**:
    For **any** target `f` whose affine `d`-cube pullback `z ↦ b2z (f (φ z))` satisfies
    `Width.Aperiodic` (even if `f ∘ φ` has **even** cube weight so mod-2 parity sums vanish!),
    every `w`-wire `PanelCost.Encoder` (`0 < w`) obeys `d ≤ 2 * PanelCost.cost Q + w`,
    `d ≤ 2 * PanelCost.J w f + w`, and `PanelCost.E budget w f = 1` whenever `2 * budget + w < d`. -/
theorem aperiodic_raw_kernel_panelCost_bound {n d w : ℕ} (hw : 0 < w)
    (f : Perp.Question (PanelCost.Input n))
    (φ : (Fin d → ZMod 2) → PanelCost.Input n)
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)))
    (hAper : Width.Aperiodic (fun z => b2z (f (φ z)))) :
    (∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f → d ≤ 2 * PanelCost.cost Q + w) ∧
    d ≤ 2 * PanelCost.J w f + w ∧
    (∀ budget : ℕ, 2 * budget + w < d → PanelCost.E budget w f = 1) := by
  classical
  choose c₀ linIn hInEq using hAff
  have hShift0 : ∀ (i : Fin n) (z : Fin d → ZMod 2), ∀ u ∈ (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)),
      b2z (φ (z + u) i) = b2z (φ z i) + linIn i u := by
    intro i z u _
    have h1 := hInEq i (z + u) Submodule.mem_top
    have h2 := hInEq i z Submodule.mem_top
    simp only [zero_add] at h1 h2
    rw [h1, h2, map_add]
    ring
  have hPerEnc : ∀ Q : PanelCost.Encoder n w, PanelCost.exactRead Q f →
      d ≤ 2 * PanelCost.cost Q + w := by
    intro Q ⟨g, hg⟩
    obtain ⟨U_raw, linOut, _, hRkRaw, hShOut⟩ :=
      prog_raw_operand_kernel Q.prog ⊤ φ linIn hShift0
    let L_outs : Fin w → ((Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2) := fun j =>
      match Q.outs j with
      | .inl _ => 0
      | .inr idx => linOut idx
    obtain ⟨U_ker, hSubKer, hRkKer, hZeroOuts⟩ := intersect_out_kernels_c5 U_raw w L_outs
    have hTopRk : Module.finrank (ZMod 2) (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) = d := by
      rw [finrank_top, Module.finrank_pi, Fintype.card_fin]
    rw [hTopRk] at hRkRaw
    by_contra hlt
    have hKerPos : 1 ≤ Module.finrank (ZMod 2) U_ker := by
      change ¬ (d ≤ 2 * Q.prog.changeCount + w) at hlt
      omega
    have hCardKer : 2 ≤ Fintype.card ↥U_ker := by
      rw [Module.card_eq_pow_finrank (K := ZMod 2) (V := ↥U_ker), ZMod.card 2]
      exact le_trans (by decide : 2 ≤ 2 ^ 1) (Nat.pow_le_pow_right (by decide : 0 < 2) hKerPos)
    have hExNonzero : ∃ u₀ : ↥U_ker, u₀.1 ≠ 0 := by
      by_contra hAll0
      push Not at hAll0
      have hLe1 : Fintype.card ↥U_ker ≤ 1 :=
        Fintype.card_le_one_iff.mpr fun a b => Subtype.ext ((hAll0 a).trans (hAll0 b).symm)
      omega
    rcases hExNonzero with ⟨⟨u₀, hu₀Ker⟩, hu₀Ne⟩
    have hReadPer : ∀ z : Fin d → ZMod 2, PanelCost.read Q (φ (z + u₀)) = PanelCost.read Q (φ z) := by
      intro z
      funext j
      unfold PanelCost.read Decider.eval
      cases hOutJ : Q.outs j with
      | inl b => rfl
      | inr idx =>
          have hB2z : b2z (evalProg Q.prog (φ (z + u₀)) idx) =
              b2z (evalProg Q.prog (φ z) idx) := by
            rw [hShOut idx z u₀ (hSubKer hu₀Ker)]
            have h0 := hZeroOuts j u₀ hu₀Ker
            dsimp [L_outs] at h0
            rw [hOutJ] at h0
            rw [h0, add_zero]
          have hz := congrArg z2b hB2z
          simpa only [z2b_b2z] using hz
    have hFPer : ∀ z : Fin d → ZMod 2, b2z (f (φ (z + u₀))) = b2z (f (φ z)) := by
      intro z
      rw [← hg (φ (z + u₀)), ← hg (φ z), hReadPer z]
    exact hu₀Ne (hAper u₀ hFPer)
  have hJ : d ≤ 2 * PanelCost.J w f + w := by
    obtain ⟨Q₀, hCost₀, hEx₀⟩ := (PanelCost.least hw f).1
    have h := hPerEnc Q₀ hEx₀
    omega
  refine ⟨hPerEnc, hJ, fun budget hlt => ?_⟩
  rw [PanelCost.threshold budget hw f]
  omega

/-- Deterministic `2D + 1`-port state-transition machine of `subsetIncidence D` on `Fin (2 * D) → ZMod 2`
    audited by `obelisk-cli quotient`: `some i` flips bit `i`, and `none` preserves satisfying states
    while resetting violating states to `0`. -/
def subStep (D : ℕ) (z : Fin (2 * D) → ZMod 2) :
    Option (Fin (2 * D)) → (Fin (2 * D) → ZMod 2)
  | some i => z + eVec (2 * D) i
  | none => if subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2 then z else 0

private theorem foldl_subStep_flips {D : ℕ} (d : Fin (2 * D) → ZMod 2) :
    ∀ (xs : List (Fin (2 * D))), xs.Nodup →
      ∀ (z : Fin (2 * D) → ZMod 2) (j : Fin (2 * D)),
        (((xs.filter (fun i => decide (d i = 1))).map Option.some).foldl (subStep D) z) j =
          z j + (if j ∈ xs ∧ d j = 1 then 1 else 0)
  | [], _, z, j => by simp
  | i :: rest, hNodup, z, j => by
      rcases List.nodup_cons.mp hNodup with ⟨hiNotMem, hRestNodup⟩
      by_cases hdi : d i = 1
      · have hdec : decide (d i = 1) = true := decide_eq_true hdi
        rw [List.filter_cons, hdec]
        simp only [↓reduceIte, List.map_cons, List.foldl_cons]
        rw [foldl_subStep_flips d rest hRestNodup (subStep D z (some i)) j]
        dsimp only [subStep, Pi.add_apply]
        by_cases hji : j = i
        · subst hji
          simp [eVec, hiNotMem, hdi]
        · simp [eVec, hji]
      · have hdec : decide (d i = 1) = false := decide_eq_false hdi
        rw [List.filter_cons, hdec]
        simp only [Bool.false_eq_true, ↓reduceIte]
        rw [foldl_subStep_flips d rest hRestNodup z j]
        by_cases hji : j = i
        · subst hji; simp [hdi]
        · simp [hji]

private lemma exists_flip_word_subStep {D : ℕ} (d : Fin (2 * D) → ZMod 2) :
    ∃ w : List (Option (Fin (2 * D))),
      ∀ z : Fin (2 * D) → ZMod 2, w.foldl (subStep D) z = z + d := by
  refine ⟨((List.finRange (2 * D)).filter (fun i => decide (d i = 1))).map Option.some, fun z => ?_⟩
  funext j
  rw [foldl_subStep_flips d (List.finRange (2 * D)) (List.nodup_finRange _) z j]
  simp only [List.mem_finRange, true_and, Pi.add_apply]
  congr 1
  rcases SinkTwo.bit (d j) with h0 | h1
  · simp [h0]
  · simp [h1]

private lemma sum_basis_zmod2 {n : ℕ} (z : Fin n → ZMod 2) :
    z = ∑ idx : Fin n, if z idx = 1 then eVec n idx else 0 := by
  funext j
  rw [Finset.sum_apply, Finset.sum_eq_single j]
  · rcases SinkTwo.bit (z j) with h0 | h1
    · simp [h0]
    · simp [h1]
  · intro b _ hbj
    by_cases hzb : z b = 1 <;> simp [hzb, eVec_ne n (Ne.symm hbj)]
  · intro hAbs; exact False.elim (hAbs (Finset.mem_univ j))

/-- **`V8` Congruence-Simplicity Theorem for `subStep D` (`2 ≤ D`, `4^D` Compulsory State Classes)**:
    For every `D ≥ 2` and every `V8.Stable (subStep D) r` and `V8.Live r` state reading
    `r : (Fin (2 * D) → ZMod 2) → C`, `r` is **injective** (`V8.Reads r id` and
    `2 ^ (2 * D) ≤ Fintype.card C`, matching `obelisk-cli quotient`!). -/
theorem v8_subsetIncidence_machine_congruence_simple {D : ℕ} (hD2 : 2 ≤ D)
    {C : Type} (r : (Fin (2 * D) → ZMod 2) → C)
    (hStab : V8.Stable (subStep D) r) (hLive : V8.Live r) :
    Function.Injective r ∧ V8.Reads r id := by
  let S := Fin (2 * D) → ZMod 2
  let subB : S → Bool := fun z => subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2
  have hShift : ∀ (u v t : S), r u = r v → r (u + t) = r (v + t) := by
    intro u v t huv
    obtain ⟨w, hw⟩ := exists_flip_word_subStep t
    have h := V8.along hStab w u v huv
    rwa [hw u, hw v] at h
  let K : Set S := { v : S | r v = r 0 }
  have hK0 : (0 : S) ∈ K := rfl
  have hKadd : ∀ {u v : S}, u ∈ K → v ∈ K → u + v ∈ K := by
    intro u v hu hv
    have h := hShift u 0 v hu
    rw [zero_add] at h
    exact h.trans hv
  have hRuleStar : ∀ {v z : S}, v ∈ K → subB z = true → subB (z + v) = false → z ∈ K := by
    intro v z hv hzT hzvF
    have h1 : r z = r (z + v) := by
      have h := hShift 0 v z hv.symm
      simpa only [zero_add, add_comm v z] using h
    have h2 := hStab z (z + v) h1 none
    dsimp only [subStep] at h2
    change r (if subB z then z else 0) = r (if subB (z + v) then z + v else 0) at h2
    rw [hzT, hzvF] at h2
    simp only [↓reduceIte, Bool.false_eq_true] at h2
    exact h2
  have hFromUCoord : ∀ (v : S) (e₀ : Fin D),
      v ∈ K → v ⟨D + e₀.val, by omega⟩ = 1 →
      ∀ (e : Fin D), e ≠ e₀ →
        eVec (2 * D) ⟨D + e.val, by omega⟩ ∈ K ∧
        eVec (2 * D) ⟨e.val, by omega⟩ ∈ K := by
    intro v e₀ hvK hve₀ e heNe
    let a₀ : ZMod 2 := v ⟨e₀.val, by omega⟩
    let iA₀ : Fin (2 * D) := ⟨e₀.val, by omega⟩
    let iU₀ : Fin (2 * D) := ⟨D + e₀.val, by omega⟩
    let iAe : Fin (2 * D) := ⟨e.val, by omega⟩
    let iUe : Fin (2 * D) := ⟨D + e.val, by omega⟩
    let z₀ : S := fun idx => if idx = iA₀ then 1 + a₀ else if idx = iU₀ then 1 else 0
    have hA0_ne_U0 : iA₀ ≠ iU₀ := ne_of_apply_ne Fin.val (by dsimp [iA₀, iU₀]; omega)
    have hSubZ0 : subB z₀ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje : j = e₀
      · rw [hje]
        change z2b (z₀ iU₀) = true
        dsimp only [z₀]
        rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]
        rfl
      · exfalso
        have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje (Fin.ext h))
        have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
        change z2b (z₀ ⟨j.val, by omega⟩) = true at hj
        dsimp only [z₀] at hj
        rw [ite_eq_right h1, ite_eq_right h2] at hj
        exact Bool.noConfusion hj
    have hFailAtE0 : ∀ (w : S), w iA₀ = z₀ iA₀ → w iU₀ = z₀ iU₀ → subB (w + v) = false := by
      intro w hwA hwU
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_false fun hall => ?_
      have haTrue : (pairEquivZ2 D (w + v)).1 e₀ = true := by
        change z2b (w iA₀ + a₀) = true
        rw [hwA]
        dsimp only [z₀]
        rw [ite_eq_left rfl]
        rcases SinkTwo.bit a₀ with h0 | h1
        · rw [h0]; rfl
        · rw [h1]; rfl
      have huTrue := hall e₀ haTrue
      change z2b (w iU₀ + v iU₀) = true at huTrue
      rw [hwU, hve₀] at huTrue
      dsimp only [z₀] at huTrue
      rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl] at huTrue
      exact Bool.noConfusion huTrue
    have hz₀K : z₀ ∈ K := hRuleStar hvK hSubZ0 (hFailAtE0 z₀ rfl rfl)
    let z₁ : S := z₀ + eVec (2 * D) iUe
    have hUe_ne_A0 : iUe ≠ iA₀ := ne_of_apply_ne Fin.val (by dsimp [iUe, iA₀]; omega)
    have hUe_ne_U0 : iUe ≠ iU₀ := ne_of_apply_ne Fin.val (by
      dsimp [iUe, iU₀]; intro h; exact heNe (Fin.ext (by omega)))
    have hAe_ne_A0 : iAe ≠ iA₀ := ne_of_apply_ne Fin.val (by
      dsimp [iAe, iA₀]; intro h; exact heNe (Fin.ext h))
    have hAe_ne_U0 : iAe ≠ iU₀ := ne_of_apply_ne Fin.val (by dsimp [iAe, iU₀]; omega)
    have hSubZ1 : subB z₁ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje0 : j = e₀
      · rw [hje0]
        change z2b (z₀ iU₀ + eVec (2 * D) iUe iU₀) = true
        rw [eVec_ne _ hUe_ne_U0.symm, add_zero]
        dsimp only [z₀]; rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]; rfl
      · exfalso
        have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje0 (Fin.ext h))
        have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
          ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
        have h3 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iUe :=
          ne_of_apply_ne Fin.val (by dsimp [iUe]; omega)
        change z2b (z₀ ⟨j.val, by omega⟩ + eVec (2 * D) iUe ⟨j.val, by omega⟩) = true at hj
        rw [eVec_ne _ h3, add_zero] at hj
        dsimp only [z₀] at hj
        rw [ite_eq_right h1, ite_eq_right h2] at hj
        exact Bool.noConfusion hj
    have hz₁K : z₁ ∈ K := hRuleStar hvK hSubZ1
      (hFailAtE0 z₁
        (by change z₀ iA₀ + eVec (2 * D) iUe iA₀ = z₀ iA₀; rw [eVec_ne _ hUe_ne_A0.symm, add_zero])
        (by change z₀ iU₀ + eVec (2 * D) iUe iU₀ = z₀ iU₀; rw [eVec_ne _ hUe_ne_U0.symm, add_zero]))
    have hSingleUe : eVec (2 * D) iUe ∈ K := by
      have hSum := hKadd hz₀K hz₁K
      have hCancel : z₀ + z₁ = eVec (2 * D) iUe := by
        funext idx
        change z₀ idx + (z₀ idx + eVec (2 * D) iUe idx) = _
        rw [← add_assoc, CharTwo.add_self_eq_zero, zero_add]
      rwa [hCancel] at hSum
    let z₂ : S := z₁ + eVec (2 * D) iAe
    have hAe_ne_Ue : iAe ≠ iUe := ne_of_apply_ne Fin.val (by dsimp [iAe, iUe]; omega)
    have hSubZ2 : subB z₂ = true := by
      dsimp only [subB]
      unfold subsetIncidence
      refine decide_eq_true fun j hj => ?_
      by_cases hje0 : j = e₀
      · rw [hje0]
        change z2b ((z₀ iU₀ + eVec (2 * D) iUe iU₀) + eVec (2 * D) iAe iU₀) = true
        rw [eVec_ne _ hUe_ne_U0.symm, eVec_ne _ hAe_ne_U0.symm, add_zero, add_zero]
        dsimp only [z₀]; rw [ite_eq_right hA0_ne_U0.symm, ite_eq_left rfl]; rfl
      · by_cases hje : j = e
        · rw [hje]
          change z2b ((z₀ iUe + eVec (2 * D) iUe iUe) + eVec (2 * D) iAe iUe) = true
          rw [eVec_same, eVec_ne _ hAe_ne_Ue.symm, add_zero]
          dsimp only [z₀]; rw [ite_eq_right hUe_ne_A0, ite_eq_right hUe_ne_U0, zero_add]; rfl
        · exfalso
          have h1 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iA₀ :=
            ne_of_apply_ne Fin.val (by dsimp [iA₀]; exact fun h => hje0 (Fin.ext h))
          have h2 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₀ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₀]; omega)
          have h3 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iUe :=
            ne_of_apply_ne Fin.val (by dsimp [iUe]; omega)
          have h4 : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iAe :=
            ne_of_apply_ne Fin.val (by dsimp [iAe]; exact fun h => hje (Fin.ext h))
          change z2b ((z₀ ⟨j.val, by omega⟩ + eVec (2 * D) iUe ⟨j.val, by omega⟩) +
            eVec (2 * D) iAe ⟨j.val, by omega⟩) = true at hj
          rw [eVec_ne _ h3, eVec_ne _ h4, add_zero, add_zero] at hj
          dsimp only [z₀] at hj
          rw [ite_eq_right h1, ite_eq_right h2] at hj
          exact Bool.noConfusion hj
    have hz₂K : z₂ ∈ K := hRuleStar hvK hSubZ2
      (hFailAtE0 z₂
        (by
          change (z₀ iA₀ + eVec (2 * D) iUe iA₀) + eVec (2 * D) iAe iA₀ = z₀ iA₀
          rw [eVec_ne _ hUe_ne_A0.symm, eVec_ne _ hAe_ne_A0.symm, add_zero, add_zero])
        (by
          change (z₀ iU₀ + eVec (2 * D) iUe iU₀) + eVec (2 * D) iAe iU₀ = z₀ iU₀
          rw [eVec_ne _ hUe_ne_U0.symm, eVec_ne _ hAe_ne_U0.symm, add_zero, add_zero]))
    have hSingleAe : eVec (2 * D) iAe ∈ K := by
      have hSum := hKadd hz₁K hz₂K
      have hCancel : z₁ + z₂ = eVec (2 * D) iAe := by
        funext idx
        change z₁ idx + (z₁ idx + eVec (2 * D) iAe idx) = _
        rw [← add_assoc, CharTwo.add_self_eq_zero, zero_add]
      rwa [hCancel] at hSum
    exact ⟨hSingleUe, hSingleAe⟩
  have hInj : Function.Injective r := by
    intro x₀ y₀ hEqXY
    by_contra hNeXY
    let d : S := x₀ + y₀
    have hdNe : d ≠ 0 := by
      intro hd0
      apply hNeXY
      funext idx
      have h0 : x₀ idx + y₀ idx = 0 := congrFun hd0 idx
      have hy := add_left_cancel (a := x₀ idx) (b := y₀ idx) (c := x₀ idx)
        (h0.trans (CharTwo.add_self_eq_zero (x₀ idx)).symm)
      exact hy.symm
    have hdK : d ∈ K := by
      have h := hShift x₀ y₀ x₀ hEqXY
      have hxx : x₀ + x₀ = 0 := funext fun idx => CharTwo.add_self_eq_zero _
      have hyx : y₀ + x₀ = d := add_comm y₀ x₀
      rw [hxx, hyx] at h
      exact h.symm
    have hExU : ∃ (vStar : S) (e₀ : Fin D), vStar ∈ K ∧ vStar ⟨D + e₀.val, by omega⟩ = 1 := by
      by_cases hHasU : ∃ e₀ : Fin D, d ⟨D + e₀.val, by omega⟩ ≠ 0
      · rcases hHasU with ⟨e₀, hne⟩
        exact ⟨d, e₀, hdK, z2_eq_one_of_ne_zero hne⟩
      · push Not at hHasU
        have hExIdx : ∃ idx : Fin (2 * D), d idx ≠ 0 := by
          by_contra hAll0; push Not at hAll0; exact hdNe (funext hAll0)
        rcases hExIdx with ⟨idx, hidxNe⟩
        have hltD : idx.val < D := by
          by_contra hge
          have hEqI : idx = ⟨D + (idx.val - D), by omega⟩ :=
            Fin.ext (by have := idx.isLt; dsimp; omega)
          rw [hEqI] at hidxNe
          exact hidxNe (hHasU ⟨idx.val - D, by have := idx.isLt; omega⟩)
        let e₀ : Fin D := ⟨idx.val, hltD⟩
        have hde₀ : d ⟨e₀.val, by omega⟩ = 1 := z2_eq_one_of_ne_zero hidxNe
        let e₁ : Fin D := if e₀.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
        have he₁Ne : e₁ ≠ e₀ := by
          by_cases h0 : e₀.val = 0
          · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this
          · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this; exact h0 this.symm
        let iU₁ : Fin (2 * D) := ⟨D + e₁.val, by omega⟩
        let zU : S := eVec (2 * D) iU₁
        have hSubZU : subB zU = true := by
          dsimp only [subB]; unfold subsetIncidence
          refine decide_eq_true fun j hj => ?_
          have hne : (⟨j.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₁]; omega)
          change z2b (eVec (2 * D) iU₁ ⟨j.val, by omega⟩) = true at hj
          rw [eVec_ne _ hne] at hj
          exact Bool.noConfusion hj
        have hSubZUd : subB (zU + d) = false := by
          dsimp only [subB]; unfold subsetIncidence
          refine decide_eq_false fun hall => ?_
          have hne1 : (⟨e₀.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by dsimp [iU₁]; omega)
          have hne2 : (⟨D + e₀.val, by omega⟩ : Fin (2 * D)) ≠ iU₁ :=
            ne_of_apply_ne Fin.val (by
              dsimp [iU₁]; intro h; exact he₁Ne (Fin.ext (by omega)))
          have haTrue : (pairEquivZ2 D (zU + d)).1 e₀ = true := by
            change z2b (eVec (2 * D) iU₁ ⟨e₀.val, by omega⟩ + d ⟨e₀.val, by omega⟩) = true
            rw [eVec_ne _ hne1, zero_add, hde₀]; rfl
          have huTrue := hall e₀ haTrue
          change z2b (eVec (2 * D) iU₁ ⟨D + e₀.val, by omega⟩ + d ⟨D + e₀.val, by omega⟩) = true at huTrue
          rw [eVec_ne _ hne2, hHasU e₀, add_zero] at huTrue
          exact Bool.noConfusion huTrue
        exact ⟨zU, e₁, hRuleStar hdK hSubZU hSubZUd, eVec_same _ iU₁⟩
    rcases hExU with ⟨vStar, e₀, hvStarK, hvStar1⟩
    let e₁ : Fin D := if e₀.val = 0 then ⟨1, by omega⟩ else ⟨0, by omega⟩
    have he₁Ne : e₁ ≠ e₀ := by
      by_cases h0 : e₀.val = 0
      · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this
      · intro h; have := congrArg Fin.val h; simp [e₁, h0] at this; exact h0 this.symm
    have hE1 := hFromUCoord vStar e₀ hvStarK hvStar1 e₁ he₁Ne
    have hAllBasis : ∀ idx : Fin (2 * D), eVec (2 * D) idx ∈ K := by
      intro idx
      by_cases hlt : idx.val < D
      · let e : Fin D := ⟨idx.val, hlt⟩
        have hEq : idx = ⟨e.val, by omega⟩ := Fin.ext rfl
        rw [hEq]
        by_cases hee₀ : e = e₀
        · subst hee₀
          exact (hFromUCoord _ e₁ hE1.1 (eVec_same _ _) e he₁Ne.symm).2
        · exact (hFromUCoord vStar e₀ hvStarK hvStar1 e hee₀).2
      · have hIdxLt : idx.val < 2 * D := idx.isLt
        let e : Fin D := ⟨idx.val - D, by omega⟩
        have hEq : idx = ⟨D + e.val, by omega⟩ := Fin.ext (by dsimp [e]; omega)
        rw [hEq]
        by_cases hee₀ : e = e₀
        · subst hee₀
          exact (hFromUCoord _ e₁ hE1.1 (eVec_same _ _) e he₁Ne.symm).1
        · exact (hFromUCoord vStar e₀ hvStarK hvStar1 e hee₀).1
    have hSumInK : ∀ (T : Finset (Fin (2 * D))) (z : S),
        (∑ idx ∈ T, if z idx = 1 then eVec (2 * D) idx else 0) ∈ K := by
      intro T z
      induction T using Finset.induction_on with
      | empty => simpa using hK0
      | @insert a T ha ih =>
          rw [Finset.sum_insert ha]
          by_cases hza : z a = 1
          · simp only [hza, ↓reduceIte]
            exact hKadd (hAllBasis a) ih
          · simp only [hza, ↓reduceIte]
            simpa only [zero_add] using ih
    have hAllInK : ∀ z : S, r z = r 0 := by
      intro z
      have hm := hSumInK Finset.univ z
      rwa [← sum_basis_zmod2 z] at hm
    rcases hLive with ⟨s₁, s₂, hNeR⟩
    exact hNeR ((hAllInK s₁).trans (hAllInK s₂).symm)
  exact ⟨hInj, (V8.fibre r id).mpr fun x y h => hInj h⟩

/-- **`V8` Port-Label Injectivity (`2D + 1` Necessary Ports, Matching `obelisk-cli quotient`)**:
    For `2 ≤ D`, every port labeling `label : Option (Fin (2 * D)) → L` compatible with any
    `V8.Stable (subStep D) r` and `V8.Live r` reading is **injective** (`2 * D + 1 ≤ Fintype.card L`). -/
theorem v8_subsetIncidence_port_labels_injective {D : ℕ} (hD2 : 2 ≤ D)
    {C L : Type} (r : (Fin (2 * D) → ZMod 2) → C)
    (hStab : V8.Stable (subStep D) r) (hLive : V8.Live r)
    (label : Option (Fin (2 * D)) → L)
    (hUpdate : ∀ s a b, label a = label b → r (subStep D s a) = r (subStep D s b)) :
    Function.Injective label := by
  have hInj := (v8_subsetIncidence_machine_congruence_simple hD2 r hStab hLive).1
  intro a b hEq
  have hStep0 : subStep D 0 a = subStep D 0 b := hInj (hUpdate 0 a b hEq)
  have hSub0 : subsetIncidence D (pairEquivZ2 D 0).1 (pairEquivZ2 D 0).2 = true := by
    unfold subsetIncidence
    refine decide_eq_true fun j hj => ?_
    dsimp [pairEquivZ2] at hj; simp [z2b] at hj
  cases a with
  | none =>
      cases b with
      | none => rfl
      | some j =>
          dsimp [subStep] at hStep0
          rw [hSub0] at hStep0
          simp only [↓reduceIte, zero_add] at hStep0
          have hAtJ := congrFun hStep0 j
          rw [eVec_same] at hAtJ
          exact False.elim (zero_ne_one hAtJ)
  | some i =>
      cases b with
      | none =>
          dsimp [subStep] at hStep0
          rw [hSub0] at hStep0
          simp only [↓reduceIte, zero_add] at hStep0
          have hAtI := congrFun hStep0 i
          rw [eVec_same] at hAtI
          exact False.elim (one_ne_zero hAtI)
      | some j =>
          by_contra hNe
          have hneIJ : i ≠ j := fun h => hNe (congrArg Option.some h)
          dsimp [subStep] at hStep0
          simp only [zero_add] at hStep0
          have hAtI := congrFun hStep0 i
          rw [eVec_same, eVec_ne _ hneIJ] at hAtI
          exact one_ne_zero hAtI

/-! ## 4. `SinkTwo.Dag` All-Frequency Walsh Transform & Optimal `(2D - 1)`-Gate Rigidity -/

/-- All-frequency Walsh transform of `subsetIncidenceZ2 D` over `SinkTwo.X (2 * D)`. -/
def walshSub (D : ℕ) (t : SinkTwo.X (2 * D)) : ℤ :=
  ∑ z : SinkTwo.X (2 * D), SinkTwo.sg (subsetIncidenceZ2 D z + SinkTwo.dot t z)

/-- Single-coordinate 2-bit Walsh factor of `subsetIncidence`:
    `(0, 0) ↦ 3`, `(0, 1) ↦ -1`, `(1, 0) ↦ 1`, `(1, 1) ↦ 1`. -/
def wFactor (ta tu : ZMod 2) : ℤ :=
  if ta = 0 then (if tu = 0 then 3 else -1) else 1

private lemma sg_eq_one_sub_two_ind (b : ZMod 2) :
    SinkTwo.sg b = 1 - 2 * (if b = 1 then (1 : ℤ) else 0) := by
  rcases SinkTwo.bit b with rfl | rfl <;> decide

private lemma subsetIncidenceZ2_eq_one_iff_clauses (D : ℕ) (z : SinkTwo.X (2 * D)) :
    subsetIncidenceZ2 D z = 1 ↔
      ∀ e : Fin D, ¬ (z ⟨e.val, by omega⟩ = 1 ∧ z ⟨D + e.val, by omega⟩ = 0) := by
  unfold subsetIncidenceZ2
  cases hs : subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2
  · simp only [b2z, Bool.false_eq_true, ↓reduceIte, zero_ne_one, false_iff]
    intro hAll
    have hTrue : subsetIncidence D (pairEquivZ2 D z).1 (pairEquivZ2 D z).2 = true := by
      unfold subsetIncidence
      refine decide_eq_true fun e ha => ?_
      dsimp [pairEquivZ2] at ha ⊢
      have ha1 : z ⟨e.val, by omega⟩ = 1 := of_decide_eq_true ha
      rcases SinkTwo.bit (z ⟨D + e.val, by omega⟩) with hu0 | hu1
      · exact False.elim (hAll e ⟨ha1, hu0⟩)
      · simp [z2b, hu1]
    rw [hs] at hTrue
    exact Bool.noConfusion hTrue
  · simp only [b2z, ↓reduceIte, true_iff]
    have hAll := of_decide_eq_true hs
    intro e ⟨ha1, hu0⟩
    have haT : (pairEquivZ2 D z).1 e = true := by simp [pairEquivZ2, z2b, ha1]
    have huT := hAll e haT
    dsimp [pairEquivZ2] at huT
    rw [hu0] at huT
    simp [z2b] at huT

private lemma ind_subsetIncidenceZ2_eq_prod (D : ℕ) (z : SinkTwo.X (2 * D)) :
    (if subsetIncidenceZ2 D z = 1 then (1 : ℤ) else 0) =
      ∏ e : Fin D, (if z ⟨e.val, by omega⟩ = 1 ∧ z ⟨D + e.val, by omega⟩ = 0 then (0 : ℤ) else 1) := by
  by_cases h1 : subsetIncidenceZ2 D z = 1
  · simp only [h1, ↓reduceIte]
    have hall := (subsetIncidenceZ2_eq_one_iff_clauses D z).mp h1
    symm
    exact Finset.prod_eq_one fun e _ => ite_eq_right (hall e)
  · simp only [h1, ↓reduceIte]
    have hnot := mt (subsetIncidenceZ2_eq_one_iff_clauses D z).mpr h1
    push Not at hnot
    rcases hnot with ⟨e₀, he₀⟩
    symm
    exact Finset.prod_eq_zero (Finset.mem_univ e₀) (ite_eq_left he₀)

private lemma dot_2D_eq_sum_pairs (D : ℕ) (t z : SinkTwo.X (2 * D)) :
    SinkTwo.dot t z =
      ∑ e : Fin D, (t ⟨e.val, by omega⟩ * z ⟨e.val, by omega⟩ +
        t ⟨D + e.val, by omega⟩ * z ⟨D + e.val, by omega⟩) := by
  unfold SinkTwo.dot
  let embL : Fin D ↪ Fin (2 * D) :=
    ⟨fun e => ⟨e.val, by omega⟩,
     fun (a b : Fin D) h => Fin.ext (by have := congrArg Fin.val h; simpa using this)⟩
  let embR : Fin D ↪ Fin (2 * D) :=
    ⟨fun e => ⟨D + e.val, by omega⟩,
     fun (a b : Fin D) h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; omega)⟩
  have hDisj : Disjoint (Finset.univ.map embL) (Finset.univ.map embR) := by
    rw [Finset.disjoint_left]
    intro idx hL hR
    rcases Finset.mem_map.mp hL with ⟨e₁, _, rfl⟩
    rcases Finset.mem_map.mp hR with ⟨e₂, _, hEq⟩
    have := congrArg Fin.val hEq
    change D + e₂.val = e₁.val at this
    omega
  have hUnion : (Finset.univ : Finset (Fin (2 * D))) =
      Finset.univ.map embL ∪ Finset.univ.map embR := by
    ext idx
    simp only [Finset.mem_univ, Finset.mem_union, Finset.mem_map, true_and, true_iff]
    by_cases hlt : idx.val < D
    · left
      exact ⟨⟨idx.val, hlt⟩, Fin.ext rfl⟩
    · right
      have hIdxLt : idx.val < 2 * D := idx.isLt
      refine ⟨⟨idx.val - D, by omega⟩, Fin.ext ?_⟩
      change D + (idx.val - D) = idx.val
      omega
  conv_lhs => rw [hUnion]
  rw [Finset.sum_union hDisj, Finset.sum_map, Finset.sum_map, ← Finset.sum_add_distrib]
  rfl

private lemma pair_sum_eq_wFactor (ta tu : ZMod 2) :
    (∑ p : ZMod 2 × ZMod 2,
      (if p.1 = 1 ∧ p.2 = 0 then (0 : ℤ) else 1) * SinkTwo.sg (ta * p.1 + tu * p.2)) =
    wFactor ta tu := by
  rw [Fintype.sum_prod_type]
  rcases SinkTwo.bit ta with rfl | rfl <;> rcases SinkTwo.bit tu with rfl | rfl <;> decide

/-- **Exact Closed-Form All-Frequency Walsh Transform of `subsetIncidenceZ2 D`**:
    `walshSub D t = (if t = 0 then 4^D else 0) - 2 * ∏_{e : Fin D} wFactor (t_e) (t_{D+e})`. -/
theorem subsetIncidence_walsh_closed_form (D : ℕ) (t : SinkTwo.X (2 * D)) :
    walshSub D t =
      (if t = 0 then (4 : ℤ) ^ D else 0) -
        2 * ∏ e : Fin D, wFactor (t ⟨e.val, by omega⟩) (t ⟨D + e.val, by omega⟩) := by
  unfold walshSub
  have hExpand : ∀ z : SinkTwo.X (2 * D),
      SinkTwo.sg (subsetIncidenceZ2 D z + SinkTwo.dot t z) =
        SinkTwo.sg (SinkTwo.dot t z) -
          2 * ((if subsetIncidenceZ2 D z = 1 then (1 : ℤ) else 0) * SinkTwo.sg (SinkTwo.dot t z)) := by
    intro z
    rw [SinkTwo.sgAdd, sg_eq_one_sub_two_ind (subsetIncidenceZ2 D z)]
    ring
  simp_rw [hExpand, Finset.sum_sub_distrib, ← Finset.mul_sum]
  congr 1
  · have hOrth := SinkTwo.orth (T := SinkTwo.X (2 * D)) (fun z => SinkTwo.dot t z)
      (fun x y => SinkTwo.dotRight t x y)
    have hZeroIff : (fun z : SinkTwo.X (2 * D) => SinkTwo.dot t z) = 0 ↔ t = 0 := by
      constructor
      · intro h0
        funext idx
        have hAt := congrFun h0 (eVec (2 * D) idx)
        dsimp [SinkTwo.dot] at hAt
        rw [Finset.sum_eq_single idx] at hAt
        · simpa [eVec] using hAt
        · intro b _ hb; rw [eVec_ne _ hb, mul_zero]
        · intro hAbs; exact False.elim (hAbs (Finset.mem_univ idx))
      · rintro rfl; funext z; simp [SinkTwo.dot]
    have hCard : (Fintype.card (SinkTwo.X (2 * D)) : ℤ) = (4 : ℤ) ^ D := by
      rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin, pow_mul]
      norm_num
    rw [hOrth, if_congr hZeroIff rfl rfl, hCard]
  · congr 1
    let eqv : SinkTwo.X (2 * D) ≃ (Fin D → ZMod 2 × ZMod 2) :=
      { toFun := fun z e => (z ⟨e.val, by omega⟩, z ⟨D + e.val, by omega⟩)
        invFun := fun p idx =>
          if h : idx.val < D then (p ⟨idx.val, h⟩).1 else (p ⟨idx.val - D, by omega⟩).2
        left_inv := fun z => by
          funext idx
          by_cases h : idx.val < D
          · simp [h]
          · simp only [h, ↓reduceDIte]; congr 1; ext; dsimp; omega
        right_inv := fun p => by
          funext e
          apply Prod.ext
          · simp [e.isLt]
          · have h : ¬ (D + e.val < D) := by omega
            simp only [h, ↓reduceDIte]
            have heq : (⟨D + e.val - D, by omega⟩ : Fin D) = e := Fin.ext (by dsimp; omega)
            rw [heq] }
    have hFact : ∀ z : SinkTwo.X (2 * D),
        (if subsetIncidenceZ2 D z = 1 then (1 : ℤ) else 0) * SinkTwo.sg (SinkTwo.dot t z) =
        ∏ e : Fin D,
          ((if (eqv z e).1 = 1 ∧ (eqv z e).2 = 0 then (0 : ℤ) else 1) *
            SinkTwo.sg (t ⟨e.val, by omega⟩ * (eqv z e).1 +
              t ⟨D + e.val, by omega⟩ * (eqv z e).2)) := by
      intro z
      rw [ind_subsetIncidenceZ2_eq_prod, dot_2D_eq_sum_pairs, SinkTwo.sgSum, ← Finset.prod_mul_distrib]
      rfl
    simp_rw [hFact]
    have hSumEqv := Fintype.sum_equiv eqv
      (fun z => ∏ e : Fin D,
        ((if (eqv z e).1 = 1 ∧ (eqv z e).2 = 0 then (0 : ℤ) else 1) *
          SinkTwo.sg (t ⟨e.val, by omega⟩ * (eqv z e).1 +
            t ⟨D + e.val, by omega⟩ * (eqv z e).2)))
      (fun p => ∏ e : Fin D,
        ((if (p e).1 = 1 ∧ (p e).2 = 0 then (0 : ℤ) else 1) *
          SinkTwo.sg (t ⟨e.val, by omega⟩ * (p e).1 +
            t ⟨D + e.val, by omega⟩ * (p e).2)))
      (fun _ => rfl)
    let fFactor : Fin D → ZMod 2 × ZMod 2 → ℤ := fun e p =>
      (if p.1 = 1 ∧ p.2 = 0 then (0 : ℤ) else 1) *
        SinkTwo.sg (t ⟨e.val, by omega⟩ * p.1 + t ⟨D + e.val, by omega⟩ * p.2)
    have hProdSum : (∑ p : Fin D → ZMod 2 × ZMod 2, ∏ e : Fin D, fFactor e (p e)) =
        ∏ e : Fin D, ∑ q : ZMod 2 × ZMod 2, fFactor e q :=
      (Fintype.prod_sum fFactor).symm
    rw [hSumEqv]
    exact hProdSum.trans (Finset.prod_congr rfl fun e _ => pair_sum_eq_wFactor _ _)

/-- Target parity phase `deltaSub D t = 1 + ∑_{e : Fin D} (1 + t_e)` governing the mod-8 Walsh residue. -/
def deltaSub (D : ℕ) (t : SinkTwo.X (2 * D)) : ZMod 2 :=
  1 + ∑ e : Fin D, (1 + t ⟨e.val, by omega⟩)

private lemma wFactor_mod4 (ta tu : ZMod 2) :
    ∃ k : ℤ, wFactor ta tu = SinkTwo.sg (1 + ta) + 4 * k := by
  rcases SinkTwo.bit ta with rfl | rfl
  · rcases SinkTwo.bit tu with rfl | rfl
    · exact ⟨1, by decide⟩
    · exact ⟨0, by decide⟩
  · rcases SinkTwo.bit tu with rfl | rfl
    · exact ⟨0, by decide⟩
    · exact ⟨0, by decide⟩

private lemma prod_wFactor_mod4 {D : ℕ} (t : SinkTwo.X (2 * D)) :
    ∀ S : Finset (Fin D),
      ∃ k : ℤ,
        (∏ j ∈ S, wFactor (t ⟨j.val, by omega⟩) (t ⟨D + j.val, by omega⟩)) =
          (∏ j ∈ S, SinkTwo.sg (1 + t ⟨j.val, by omega⟩)) + 4 * k := by
  intro S
  induction S using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | @insert e S he ih =>
      rw [Finset.prod_insert he, Finset.prod_insert he]
      obtain ⟨k₁, hk₁⟩ := wFactor_mod4 (t ⟨e.val, by omega⟩) (t ⟨D + e.val, by omega⟩)
      obtain ⟨k₂, hk₂⟩ := ih
      rw [hk₁]
      refine ⟨SinkTwo.sg (1 + t ⟨e.val, by omega⟩) * k₂ +
        k₁ * (∏ j ∈ S, SinkTwo.sg (1 + t ⟨j.val, by omega⟩)) + 4 * k₁ * k₂, ?_⟩
      calc (SinkTwo.sg (1 + t ⟨e.val, by omega⟩) + 4 * k₁) *
              (∏ x ∈ S, wFactor (t ⟨x.val, by omega⟩) (t ⟨D + x.val, by omega⟩))
          = (SinkTwo.sg (1 + t ⟨e.val, by omega⟩) + 4 * k₁) *
              ((∏ x ∈ S, SinkTwo.sg (1 + t ⟨x.val, by omega⟩)) + 4 * k₂) :=
            congrArg ((SinkTwo.sg (1 + t ⟨e.val, by omega⟩) + 4 * k₁) * ·) hk₂
        _ = SinkTwo.sg (1 + t ⟨e.val, by omega⟩) * (∏ x ∈ S, SinkTwo.sg (1 + t ⟨x.val, by omega⟩)) +
              4 * (SinkTwo.sg (1 + t ⟨e.val, by omega⟩) * k₂ +
                k₁ * (∏ j ∈ S, SinkTwo.sg (1 + t ⟨j.val, by omega⟩)) + 4 * k₁ * k₂) := by ring

/-- **All-Frequency Odd-Half & Mod-8 Walsh Congruence Theorem for `subsetIncidenceZ2 D`**:
    1. For every `1 ≤ D` and every frequency `t`, `walshSub D t` is twice an odd integer (`walshSub D t = 2 * (2k + 1)`).
    2. For every `2 ≤ D` and every frequency `t`, `∃ z : ℤ, walshSub D t = 2 * (SinkTwo.sg (deltaSub D t) + 4 * z)`,
       matching `SinkTwo.Dag.fromWalsh` at optimal gate count `s = 2 * D - 1` (`2^(2D - (2D - 1)) = 2`). -/
theorem subsetIncidence_walsh_half_odd_and_mod4 {D : ℕ} (hD1 : 1 ≤ D) (t : SinkTwo.X (2 * D)) :
    (∃ k : ℤ, walshSub D t = 2 * (2 * k + 1)) ∧
    (2 ≤ D → ∃ z : ℤ, walshSub D t = 2 * (SinkTwo.sg (deltaSub D t) + 4 * z)) := by
  rw [subsetIncidence_walsh_closed_form]
  obtain ⟨kProd, hkProd⟩ := prod_wFactor_mod4 t Finset.univ
  rw [← SinkTwo.sgSum] at hkProd
  have hNegSg : -SinkTwo.sg (∑ e : Fin D, (1 + t ⟨e.val, by omega⟩)) =
      SinkTwo.sg (deltaSub D t) := by
    unfold deltaSub
    rw [SinkTwo.sgAdd]
    have hsg1 : SinkTwo.sg 1 = -1 := by decide
    rw [hsg1]
    ring
  rw [hkProd]
  refine ⟨?_, ?_⟩
  · rcases SinkTwo.Dag.sgUnit (deltaSub D t) with hUnit | hUnit
    · by_cases ht0 : t = 0
      · rw [ite_eq_left ht0]
        obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hD1
        have hPow : (4 : ℤ) ^ (m + 1) = 4 * (4 : ℤ) ^ m := by ring
        rw [hPow]
        refine ⟨(4 : ℤ) ^ m - 2 * kProd, ?_⟩
        have h1 : -SinkTwo.sg (∑ e : Fin (m + 1), (1 + t ⟨e.val, by omega⟩)) = 1 :=
          hNegSg.trans hUnit
        linarith
      · rw [ite_eq_right ht0]
        refine ⟨-2 * kProd, ?_⟩
        have h1 : -SinkTwo.sg (∑ e : Fin D, (1 + t ⟨e.val, by omega⟩)) = 1 :=
          hNegSg.trans hUnit
        linarith
    · by_cases ht0 : t = 0
      · rw [ite_eq_left ht0]
        obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hD1
        have hPow : (4 : ℤ) ^ (m + 1) = 4 * (4 : ℤ) ^ m := by ring
        rw [hPow]
        refine ⟨(4 : ℤ) ^ m - 2 * kProd - 1, ?_⟩
        have h1 : -SinkTwo.sg (∑ e : Fin (m + 1), (1 + t ⟨e.val, by omega⟩)) = -1 :=
          hNegSg.trans hUnit
        linarith
      · rw [ite_eq_right ht0]
        refine ⟨-2 * kProd - 1, ?_⟩
        have h1 : -SinkTwo.sg (∑ e : Fin D, (1 + t ⟨e.val, by omega⟩)) = -1 :=
          hNegSg.trans hUnit
        linarith
  · intro hD2
    by_cases ht0 : t = 0
    · rw [ite_eq_left ht0]
      obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hD2
      have hPow : (4 : ℤ) ^ (m + 2) = 16 * (4 : ℤ) ^ m := by ring
      rw [hPow]
      refine ⟨2 * (4 : ℤ) ^ m - kProd, ?_⟩
      linarith
    · rw [ite_eq_right ht0]
      refine ⟨-kProd, ?_⟩
      linarith

/-- Top-wire `ZMod 2` evaluation of a `SinkTwo.Dag n s`. -/
def dagEval {n s : ℕ} (D_dag : SinkTwo.Dag n s) (x : SinkTwo.X n) : ZMod 2 :=
  D_dag.e + SinkTwo.dot D_dag.p x + SinkTwo.dot D_dag.b (D_dag.run x)

private lemma dag_walsh_eq_of_dagEval {n s : ℕ} (D_dag : SinkTwo.Dag n s)
    (f : SinkTwo.X n → ZMod 2) (hEval : ∀ x, dagEval D_dag x = f x)
    (t : SinkTwo.X n) :
    D_dag.walsh t = ∑ x : SinkTwo.X n, SinkTwo.sg (f x + SinkTwo.dot t x) := by
  unfold SinkTwo.Dag.walsh
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [← hEval x]
  unfold dagEval SinkTwo.Dag.base
  rw [SinkTwo.dotAdd]
  congr 1
  abel

private lemma zmod2_linear_dot_decomp {n : ℕ}
    (F : SinkTwo.X n → ZMod 2) (h0 : F 0 = 0)
    (hAdd : ∀ a b, F (a + b) = F a + F b) (x : SinkTwo.X n) :
    F x = SinkTwo.dot (fun i : Fin n => F (eVec n i)) x := by
  have hSumMap : ∀ S : Finset (Fin n),
      F (∑ i ∈ S, if x i = 1 then eVec n i else 0) =
        ∑ i ∈ S, F (eVec n i) * x i := by
    intro S
    induction S using Finset.induction_on with
    | empty => simpa using h0
    | @insert i S hi ih =>
        rw [Finset.sum_insert hi, Finset.sum_insert hi, hAdd, ih]
        congr 1
        rcases SinkTwo.bit (x i) with hx0 | hx1
        · simp [hx0, h0]
        · simp [hx1]
  have hMain := hSumMap Finset.univ
  rwa [← sum_basis_zmod2 x] at hMain

/-- **`SinkTwo.Dag` Optimal `(2D - 1)`-Gate Lower Bound & Internal Reuse-Space Rigidity Theorem**:
    For every `1 ≤ D`:
    1. **Walsh Gate Lower Bound**: No `SinkTwo.Dag (2 * D) s_gates` with `s_gates < 2 * D - 1`
       computes `subsetIncidenceZ2 D`.
    2. **Optimal `(2D - 1)`-Gate Character & Reuse Rigidity**: Every optimal
       `D_dag : SinkTwo.Dag (2 * D) (2 * D - 1)` computing `subsetIncidenceZ2 D` has:
       - **Injective** character map `Function.Injective D_dag.M`,
       - **Singleton** top fibres at all `4^D` frequencies (`∃ l, D_dag.Top l`), and
       - Internal reuse subspace `D_dag.W` of **exact cardinality `2 ^ (2 * D - 2)`**
         (`SinkTwo.Dag.spaceSize D_dag.W (2 * D - 2)`, i.e. `dim W_int = 2D - 2`). -/
theorem subsetIncidence_optimal_dag_walsh_rigidity {D : ℕ} (hD1 : 1 ≤ D) :
    (∀ {s_gates : ℕ} (D_dag : SinkTwo.Dag (2 * D) s_gates),
      (∀ x, dagEval D_dag x = subsetIncidenceZ2 D x) → 2 * D - 1 ≤ s_gates) ∧
    (∀ (D_dag : SinkTwo.Dag (2 * D) (2 * D - 1)),
      (∀ x, dagEval D_dag x = subsetIncidenceZ2 D x) →
      Function.Injective D_dag.M ∧
      (∃ l : SinkTwo.X (2 * D) → SinkTwo.L (2 * D - 1), D_dag.Top l) ∧
      SinkTwo.Dag.spaceSize D_dag.W (2 * D - 2)) := by
  refine ⟨?_, ?_⟩
  · intro s_gates D_dag hEval
    by_contra hlt
    have hsLe : s_gates ≤ 2 * D := by omega
    have hNorm := D_dag.normalized hsLe 0
    rw [dag_walsh_eq_of_dagEval D_dag (subsetIncidenceZ2 D) hEval 0] at hNorm
    change walshSub D 0 = (2 : ℤ) ^ (2 * D - s_gates) * D_dag.series 0 at hNorm
    obtain ⟨k, hk⟩ := (subsetIncidence_walsh_half_odd_and_mod4 hD1 0).1
    rw [hk] at hNorm
    have hExpGe2 : 2 ≤ 2 * D - s_gates := by omega
    obtain ⟨r, hr⟩ := Nat.exists_eq_add_of_le' hExpGe2
    rw [hr, add_comm r 2, pow_add] at hNorm
    have hPow2 : (2 : ℤ) ^ 2 = 4 := by decide
    rw [hPow2, mul_assoc] at hNorm
    let q : ℤ := (2 : ℤ) ^ r * D_dag.series 0
    have hLin : 2 * (2 * k + 1) = 4 * q := hNorm
    omega
  · intro D_dag hEval
    have hsLe : 2 * D - 1 ≤ 2 * D := by omega
    have hExp1 : 2 * D - (2 * D - 1) = 1 := by omega
    have hAllOdd : ∀ t : SinkTwo.X (2 * D), D_dag.series t % 2 = 1 := by
      intro t
      have hNorm := D_dag.normalized hsLe t
      rw [dag_walsh_eq_of_dagEval D_dag (subsetIncidenceZ2 D) hEval t, hExp1, pow_one] at hNorm
      change walshSub D t = 2 * D_dag.series t at hNorm
      obtain ⟨k, hk⟩ := (subsetIncidence_walsh_half_odd_and_mod4 hD1 t).1
      omega
    have hInj : Function.Injective D_dag.M := (D_dag.singleton 0 (hAllOdd 0)).1
    have hTopEx : ∃ l : SinkTwo.X (2 * D) → SinkTwo.L (2 * D - 1), D_dag.Top l := by
      classical
      choose l hl using fun t => (D_dag.singleton t (hAllOdd t)).2
      exact ⟨l, hl⟩
    refine ⟨hInj, hTopEx, ?_⟩
    classical
    rcases hTopEx with ⟨lTop, hTop⟩
    -- Construct exact bijection `Φ : SinkTwo.X (2 * D) × ↥D_dag.W ≃ SinkTwo.L (2 * D - 1)`:
    have hCenteredVal : ∀ (t : SinkTwo.X (2 * D)) (w : SinkTwo.V (2 * D) (2 * D - 1)),
        D_dag.M (lTop t + lTop 0) w = SinkTwo.dot t w.1 := by
      intro t w
      have h1 := congrFun (D_dag.MAdd (lTop t) (lTop 0)) w
      rw [h1]
      dsimp only [Pi.add_apply]
      rw [hTop t, hTop 0]
      simp only [SinkTwo.Dag.rhs, SinkTwo.Dag.base, zero_add, SinkTwo.dotAdd]
      ring_nf
      have htwo (a : ZMod 2) : a * 2 = 0 := by
        rcases SinkTwo.bit a with rfl | rfl <;> decide
      simp only [htwo, add_zero]
    have hMLinear : ∀ (l : SinkTwo.L (2 * D - 1)) (w : SinkTwo.V (2 * D) (2 * D - 1)),
        D_dag.M l w =
          SinkTwo.dot (fun i : Fin (2 * D) => D_dag.M l (eVec (2 * D) i, 0)) w.1 +
          SinkTwo.dot (fun j : Fin (2 * D - 1) => D_dag.M l (0, eVec (2 * D - 1) j)) w.2 := by
      intro l ⟨x, y⟩
      have hMAddW : ∀ w₁ w₂ : SinkTwo.V (2 * D) (2 * D - 1),
          D_dag.M l (w₁ + w₂) = D_dag.M l w₁ + D_dag.M l w₂ := by
        intro w₁ w₂
        simp only [SinkTwo.Dag.M, SinkTwo.inner, map_add, Prod.fst_add, Prod.snd_add,
          mul_add, Finset.sum_add_distrib]
        abel
      have hMZeroW : D_dag.M l 0 = 0 := by
        have h := hMAddW 0 0
        rw [zero_add] at h
        exact add_left_cancel (h.symm.trans (add_zero _).symm)
      have hSplitW : (x, y) = (x, (0 : SinkTwo.X (2 * D - 1))) + ((0 : SinkTwo.X (2 * D)), y) := by
        ext <;> simp
      conv_lhs => rw [hSplitW, hMAddW]
      dsimp only
      congr 1
      · exact zmod2_linear_dot_decomp (fun a => D_dag.M l (a, 0)) hMZeroW
          (fun a b => by
            have he : ((a + b, (0 : SinkTwo.X (2 * D - 1))) : SinkTwo.V (2 * D) (2 * D - 1)) =
              (a, 0) + (b, 0) := by ext <;> simp
            rw [he, hMAddW]) x
      · exact zmod2_linear_dot_decomp (fun b => D_dag.M l (0, b)) hMZeroW
          (fun a b => by
            have he : (((0 : SinkTwo.X (2 * D)), a + b) : SinkTwo.V (2 * D) (2 * D - 1)) =
              (0, a) + (0, b) := by ext <;> simp
            rw [he, hMAddW]) y
    choose kW hkW using fun (u : ↥D_dag.W) => (show ∃ k, D_dag.M k = SinkTwo.Dag.Y u.1 from u.2)
    let Φ : SinkTwo.X (2 * D) × ↥D_dag.W → SinkTwo.L (2 * D - 1) :=
      fun p => (lTop p.1 + lTop 0) + kW p.2
    have hΦM : ∀ (p : SinkTwo.X (2 * D) × ↥D_dag.W) (w : SinkTwo.V (2 * D) (2 * D - 1)),
        D_dag.M (Φ p) w = SinkTwo.dot p.1 w.1 + SinkTwo.dot p.2.1 w.2 := by
      intro p w
      have h1 := congrFun (D_dag.MAdd (lTop p.1 + lTop 0) (kW p.2)) w
      change D_dag.M (Φ p) w = D_dag.M (lTop p.1 + lTop 0) w + D_dag.M (kW p.2) w at h1
      rw [h1, hCenteredVal p.1 w, hkW p.2]
      rfl
    have hBij : Function.Bijective Φ := by
      constructor
      · rintro ⟨t₁, u₁⟩ ⟨t₂, u₂⟩ hEq
        have hMEq : ∀ w, D_dag.M (Φ (t₁, u₁)) w = D_dag.M (Φ (t₂, u₂)) w :=
          fun w => congrFun (congrArg D_dag.M hEq) w
        have htEq : t₁ = t₂ := by
          funext i
          have h := hMEq (eVec (2 * D) i, 0)
          rw [hΦM (t₁, u₁), hΦM (t₂, u₂)] at h
          dsimp only [SinkTwo.dot] at h
          simp only [Pi.zero_apply, mul_zero, Finset.sum_const_zero, add_zero] at h
          rw [Finset.sum_eq_single i (fun b _ hb => by rw [eVec_ne _ hb, mul_zero])
                (fun hAbs => False.elim (hAbs (Finset.mem_univ i))),
              Finset.sum_eq_single i (fun b _ hb => by rw [eVec_ne _ hb, mul_zero])
                (fun hAbs => False.elim (hAbs (Finset.mem_univ i)))] at h
          simpa [eVec] using h
        have huEq : u₁ = u₂ := by
          apply Subtype.ext
          funext j
          have h := hMEq (0, eVec (2 * D - 1) j)
          rw [hΦM (t₁, u₁), hΦM (t₂, u₂)] at h
          dsimp only [SinkTwo.dot] at h
          simp only [Pi.zero_apply, mul_zero, Finset.sum_const_zero, zero_add] at h
          rw [Finset.sum_eq_single j (fun b _ hb => by rw [eVec_ne _ hb, mul_zero])
                (fun hAbs => False.elim (hAbs (Finset.mem_univ j))),
              Finset.sum_eq_single j (fun b _ hb => by rw [eVec_ne _ hb, mul_zero])
                (fun hAbs => False.elim (hAbs (Finset.mem_univ j)))] at h
          simpa [eVec] using h
        exact Prod.ext htEq huEq
      · intro l
        let tL : SinkTwo.X (2 * D) := fun i => D_dag.M l (eVec (2 * D) i, 0)
        let uL : SinkTwo.X (2 * D - 1) := fun j => D_dag.M l (0, eVec (2 * D - 1) j)
        let kL : SinkTwo.L (2 * D - 1) := l + (lTop tL + lTop 0)
        have hkLM : D_dag.M kL = SinkTwo.Dag.Y uL := by
          funext w
          have h1 := congrFun (D_dag.MAdd l (lTop tL + lTop 0)) w
          change D_dag.M kL w = D_dag.M l w + D_dag.M (lTop tL + lTop 0) w at h1
          rw [h1, hMLinear l w, hCenteredVal tL w]
          change (SinkTwo.dot tL w.1 + SinkTwo.dot uL w.2) + SinkTwo.dot tL w.1 = SinkTwo.dot uL w.2
          rw [add_comm (SinkTwo.dot tL w.1) (SinkTwo.dot uL w.2), add_assoc,
            SinkTwo.two, add_zero]
        have huMem : uL ∈ D_dag.W := ⟨kL, hkLM⟩
        refine ⟨(tL, ⟨uL, huMem⟩), hInj ?_⟩
        funext w
        rw [hΦM (tL, ⟨uL, huMem⟩) w, hMLinear l w]
    have hCardProd := Fintype.card_of_bijective hBij
    rw [Fintype.card_prod] at hCardProd
    have hCardX : Fintype.card (SinkTwo.X (2 * D)) = 2 ^ (2 * D) := by
      rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    have hCardL : Fintype.card (SinkTwo.L (2 * D - 1)) = 2 ^ (2 * D) * 2 ^ (2 * D - 2) := by
      rw [Fintype.card_fun, Fintype.card_prod, ZMod.card 2, Fintype.card_fin]
      have h4 : (2 * 2) ^ (2 * D - 1) = 2 ^ (2 * (2 * D - 1)) := by
        rw [show 2 * 2 = 2 ^ 2 from rfl, ← pow_mul]
      rw [h4, ← pow_add]
      congr 1
      omega
    rw [hCardX, hCardL] at hCardProd
    unfold SinkTwo.Dag.spaceSize
    have hPos : 0 < 2 ^ (2 * D) :=
      Nat.pos_of_ne_zero (pow_ne_zero (2 * D) (by decide : (2 : ℕ) ≠ 0))
    exact Nat.mul_left_cancel hPos (by convert hCardProd)

/-! ## 5. `V8` Enlarged Shared-Lift Rank Obstruction (`shared_lift.rs`) & Anchor Rank `2D` -/

/-- Stacked `(m ⊕ n) × n` correction column block `[B; N]` corresponding to `shared_lift.rs`. -/
def corrBlock {m n : Type} (B : Matrix m n V8.Bit) (N : Matrix n n V8.Bit) :
    Matrix (m ⊕ n) n V8.Bit
  | Sum.inl i, j => B i j
  | Sum.inr k, j => N k j

private lemma corrBlock_mul_transpose {m n : Type} [Fintype n]
    (A₁ : Matrix m n V8.Bit) (A₂ : Matrix n n V8.Bit)
    (B₁ : Matrix m n V8.Bit) (B₂ : Matrix n n V8.Bit) :
    corrBlock A₁ A₂ * (corrBlock B₁ B₂)ᵀ =
      Matrix.fromBlocks (A₁ * B₁ᵀ) (A₁ * B₂ᵀ) (A₂ * B₁ᵀ) (A₂ * B₂ᵀ) := by
  ext (i | i) (j | j) <;> rfl

private lemma proj_mul_corrBlock {m n : Type} [Fintype m] [Fintype n] [DecidableEq m]
    (X B : Matrix m n V8.Bit) (N : Matrix n n V8.Bit) :
    Matrix.fromBlocks (1 : Matrix m m V8.Bit) X 0 0 * corrBlock B N =
      corrBlock (B + X * N) 0 := by
  ext (i | i) j
  · simp only [Matrix.mul_apply, Fintype.sum_sum_type, Matrix.fromBlocks_apply₁₁,
      Matrix.fromBlocks_apply₁₂, corrBlock, Matrix.add_apply]
    congr 1
    change ((1 : Matrix m m V8.Bit) * B) i j = B i j
    rw [Matrix.one_mul]
  · simp [Matrix.mul_apply, Fintype.sum_sum_type, corrBlock]

/-- **`V8` Enlarged Shared-Lift Rank Obstruction Theorem (`shared_lift.rs` `Test::blocks()`)**:
    Generalizes `V8.gram` from `N = 0` to **arbitrary symmetric `Nᵀ = N`**: whenever
    `D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ` over `ZMod 2`, the enlarged `(m ⊕ n) × (m ⊕ n)` test matrix
    `Matrix.fromBlocks D B (Bᵀ) N` obeys `(Matrix.fromBlocks D B (Bᵀ) N).rank ≤ 2 * (corrBlock B N).rank`. -/
theorem v8_enlarged_shared_lift_rank_le {m n : Type} [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n]
    (B X : Matrix m n V8.Bit) (D : Matrix m m V8.Bit) (N : Matrix n n V8.Bit)
    (hSym : Nᵀ = N)
    (hLift : D = B * Xᵀ + X * Bᵀ + X * N * Xᵀ) :
    (Matrix.fromBlocks D B (Bᵀ) N).rank ≤ 2 * (corrBlock B N).rank := by
  let C : Matrix (m ⊕ n) n V8.Bit := corrBlock B N
  let L₁ : Matrix (m ⊕ n) n V8.Bit := corrBlock X (1 : Matrix n n V8.Bit)
  let P : Matrix (m ⊕ n) (m ⊕ n) V8.Bit :=
    Matrix.fromBlocks (1 : Matrix m m V8.Bit) X 0 0
  have hDecomp : Matrix.fromBlocks D B (Bᵀ) N = L₁ * Cᵀ + (P * C) * L₁ᵀ := by
    have hTerm1 : L₁ * Cᵀ = Matrix.fromBlocks (X * Bᵀ) (X * N) (Bᵀ) N := by
      dsimp only [L₁, C]
      rw [corrBlock_mul_transpose, hSym, Matrix.one_mul, Matrix.one_mul]
    have hTerm2 : (P * C) * L₁ᵀ =
        Matrix.fromBlocks (B * Xᵀ + X * N * Xᵀ) (B + X * N) 0 0 := by
      dsimp only [P, C, L₁]
      rw [proj_mul_corrBlock, corrBlock_mul_transpose, Matrix.add_mul,
        Matrix.transpose_one, Matrix.mul_one, Matrix.zero_mul, Matrix.zero_mul]
    rw [hTerm1, hTerm2, Matrix.fromBlocks_add]
    have h11 : X * Bᵀ + (B * Xᵀ + X * N * Xᵀ) = D := by
      rw [hLift]; abel
    have h12 : X * N + (B + X * N) = B := by
      ext i j
      simp only [Matrix.add_apply]
      rw [add_comm (B i j) ((X * N) i j), ← add_assoc, CharTwo.add_self_eq_zero, zero_add]
    rw [h11, h12, add_zero, add_zero]
  rw [hDecomp, two_mul]
  have h1 : (L₁ * Cᵀ).rank ≤ C.rank :=
    (Matrix.rank_mul_le_right L₁ Cᵀ).trans (Matrix.rank_transpose C).le
  have h2 : ((P * C) * L₁ᵀ).rank ≤ C.rank :=
    (Matrix.rank_mul_le_left (P * C) L₁ᵀ).trans (Matrix.rank_mul_le_right P C)
  exact (V8.subadd _ _).trans (Nat.add_le_add h1 h2)

/-- **`V8` Multi-Test Subset-XOR Shared-Lift Obstruction (`shared_lift.rs` All-Masks Check)**:
    Across **any** family of tests `(D_t, B_t, N_t)` (`t : ι`) sharing a lift `X`, **every**
    subset `S : Finset ι` obeys the enlarged shared-lift rank bound on its XOR-summed blocks. -/
theorem v8_shared_lift_multi_test_xor_obstruction {ι m n : Type}
    [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
    (X : Matrix m n V8.Bit)
    (D : ι → Matrix m m V8.Bit) (B : ι → Matrix m n V8.Bit) (N : ι → Matrix n n V8.Bit)
    (hSym : ∀ t, (N t)ᵀ = N t)
    (hLift : ∀ t, D t = B t * Xᵀ + X * (B t)ᵀ + X * N t * Xᵀ)
    (S : Finset ι) :
    (∑ t ∈ S, Matrix.fromBlocks (D t) (B t) ((B t)ᵀ) (N t)).rank ≤
      2 * (∑ t ∈ S, corrBlock (B t) (N t)).rank := by
  have hFromBlocksSum :
      (∑ t ∈ S, Matrix.fromBlocks (D t) (B t) ((B t)ᵀ) (N t)) =
        Matrix.fromBlocks (∑ t ∈ S, D t) (∑ t ∈ S, B t) ((∑ t ∈ S, B t)ᵀ) (∑ t ∈ S, N t) := by
    classical
    induction S using Finset.induction_on with
    | empty =>
        ext (i | i) (j | j) <;> simp
    | @insert a S ha ih =>
        rw [Finset.sum_insert ha, Finset.sum_insert ha, Finset.sum_insert ha,
          Finset.sum_insert ha, ih, Matrix.transpose_add, Matrix.fromBlocks_add]
  have hCorrSum :
      (∑ t ∈ S, corrBlock (B t) (N t)) = corrBlock (∑ t ∈ S, B t) (∑ t ∈ S, N t) := by
    ext (i | i) j <;> simp [corrBlock, Matrix.sum_apply]
  have hNSym : (∑ t ∈ S, N t)ᵀ = ∑ t ∈ S, N t := by
    rw [Matrix.transpose_sum]
    exact Finset.sum_congr rfl fun t _ => hSym t
  have hSLift : (∑ t ∈ S, D t) =
      (∑ t ∈ S, B t) * Xᵀ + X * (∑ t ∈ S, B t)ᵀ + X * (∑ t ∈ S, N t) * Xᵀ := by
    have h1 : (∑ t ∈ S, B t * Xᵀ) = (∑ t ∈ S, B t) * Xᵀ := (Matrix.sum_mul S B Xᵀ).symm
    have h2 : (∑ t ∈ S, X * (B t)ᵀ) = X * (∑ t ∈ S, B t)ᵀ := by
      rw [Matrix.transpose_sum, ← Matrix.mul_sum]
    have h3 : (∑ t ∈ S, X * N t * Xᵀ) = X * (∑ t ∈ S, N t) * Xᵀ := by
      rw [← Matrix.sum_mul, ← Matrix.mul_sum]
    rw [Finset.sum_congr rfl (fun t _ => hLift t), Finset.sum_add_distrib, Finset.sum_add_distrib,
      h1, h2, h3]
  rw [hFromBlocksSum, hCorrSum]
  exact v8_enlarged_shared_lift_rank_le (∑ t ∈ S, B t) X (∑ t ∈ S, D t) (∑ t ∈ S, N t) hNSym hSLift

/-- Anchor-centered subset-incidence `∏_{e : Fin D} (1 + v_{L,e} * v_{R,e})` around `(α₀, u₀) = (0, 1)`. -/
def subAnchor (D : ℕ) (v : Fin D ⊕ Fin D → V8.Bit) : V8.Bit :=
  ∏ e : Fin D, (1 + v (Sum.inl e) * v (Sum.inr e))

/-- Local 2-point bilinear polarization matrix of `subAnchor D` on atomic port directions. -/
def polAnchorMat (D : ℕ) : Matrix (Fin D ⊕ Fin D) (Fin D ⊕ Fin D) V8.Bit :=
  Matrix.of fun p q =>
    subAnchor D (Pi.single p 1 + Pi.single q 1) +
    subAnchor D (Pi.single p 1) +
    subAnchor D (Pi.single q 1) +
    subAnchor D 0

/-- **Full Symplectic Rank `2 * D` of Anchor-Polarized Subset-Incidence (`D ≤ B.rank`)**:
    `polAnchorMat D` equals the standard off-diagonal symplectic block matrix
    `Matrix.fromBlocks 0 1 1 0` of exact rank `2 * D`, forcing `D ≤ B.rank` on every `N = 0`
    `V8.gram` shared lift (at `D = s^3`, `s^3 ≤ B.rank`). -/
theorem subsetIncidence_anchor_symplectic_rank_2D (D : ℕ) :
    polAnchorMat D = Matrix.fromBlocks (0 : Matrix (Fin D) (Fin D) V8.Bit) 1 1 0 ∧
    (polAnchorMat D).rank = 2 * D ∧
    (∀ {n : Type} [Fintype n] (B X : Matrix (Fin D ⊕ Fin D) n V8.Bit),
      polAnchorMat D = B * Xᵀ + X * Bᵀ → D ≤ B.rank) := by
  have hAt0 : subAnchor D 0 = 1 := by
    unfold subAnchor
    exact Finset.prod_eq_one fun e _ => by simp
  have hAtSingle : ∀ p : Fin D ⊕ Fin D, subAnchor D (Pi.single p 1) = 1 := by
    intro p
    unfold subAnchor
    refine Finset.prod_eq_one fun e _ => ?_
    cases p with
    | inl e₀ =>
        have hne : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inl e₀ := Sum.inr_ne_inl
        rw [Pi.single_eq_of_ne hne, mul_zero, add_zero]
    | inr e₀ =>
        have hne : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inr e₀ := Sum.inl_ne_inr
        rw [Pi.single_eq_of_ne hne, zero_mul, add_zero]
  have hMatEq : polAnchorMat D = Matrix.fromBlocks (0 : Matrix (Fin D) (Fin D) V8.Bit) 1 1 0 := by
    ext (i | i) (j | j)
    · -- `(inl i, inl j)`:
      dsimp only [polAnchorMat, Matrix.of_apply, Matrix.fromBlocks_apply₁₁, Matrix.zero_apply]
      rw [hAtSingle, hAtSingle, hAt0]
      have hPair : subAnchor D (Pi.single (Sum.inl i) 1 + Pi.single (Sum.inl j) 1) = 1 := by
        unfold subAnchor
        refine Finset.prod_eq_one fun e _ => ?_
        have h1 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inl i := Sum.inr_ne_inl
        have h2 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inl j := Sum.inr_ne_inl
        simp [h1, h2]
      rw [hPair]; decide
    · -- `(inl i, inr j)`:
      dsimp only [polAnchorMat, Matrix.of_apply, Matrix.fromBlocks_apply₁₂, Matrix.one_apply]
      rw [hAtSingle, hAtSingle, hAt0]
      by_cases hij : i = j
      · subst hij
        have hPair : subAnchor D (Pi.single (Sum.inl i) 1 + Pi.single (Sum.inr i) 1) = 0 := by
          unfold subAnchor
          refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
          have h1 : (Sum.inl i : Fin D ⊕ Fin D) ≠ Sum.inr i := Sum.inl_ne_inr
          simp [h1, h1.symm]
        rw [hPair]; simp
      · have hPair : subAnchor D (Pi.single (Sum.inl i) 1 + Pi.single (Sum.inr j) 1) = 1 := by
          unfold subAnchor
          refine Finset.prod_eq_one fun e _ => ?_
          by_cases hei : e = i
          · subst hei
            have h1 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inl e := Sum.inr_ne_inl
            have h2 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inr j := fun h => hij (Sum.inr.inj h)
            simp [h2]
          · have h1 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inl i := fun h => hei (Sum.inl.inj h)
            have h2 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inr j := Sum.inl_ne_inr
            simp [h1]
        rw [hPair]; simp [hij]
    · -- `(inr i, inl j)`:
      dsimp only [polAnchorMat, Matrix.of_apply, Matrix.fromBlocks_apply₂₁, Matrix.one_apply]
      rw [hAtSingle, hAtSingle, hAt0]
      by_cases hij : i = j
      · subst hij
        have hPair : subAnchor D (Pi.single (Sum.inr i) 1 + Pi.single (Sum.inl i) 1) = 0 := by
          unfold subAnchor
          refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
          have h1 : (Sum.inl i : Fin D ⊕ Fin D) ≠ Sum.inr i := Sum.inl_ne_inr
          simp [h1, h1.symm]
        rw [hPair]; simp
      · have hPair : subAnchor D (Pi.single (Sum.inr i) 1 + Pi.single (Sum.inl j) 1) = 1 := by
          unfold subAnchor
          refine Finset.prod_eq_one fun e _ => ?_
          by_cases hej : e = j
          · subst hej
            have h1 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inr i := fun h => hij (Sum.inr.inj h).symm
            have h2 : (Sum.inr e : Fin D ⊕ Fin D) ≠ Sum.inl e := Sum.inr_ne_inl
            simp [h1]
          · have h1 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inr i := Sum.inl_ne_inr
            have h2 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inl j := fun h => hej (Sum.inl.inj h)
            simp [h2]
        rw [hPair]; simp [hij]
    · -- `(inr i, inr j)`:
      dsimp only [polAnchorMat, Matrix.of_apply, Matrix.fromBlocks_apply₂₂, Matrix.zero_apply]
      rw [hAtSingle, hAtSingle, hAt0]
      have hPair : subAnchor D (Pi.single (Sum.inr i) 1 + Pi.single (Sum.inr j) 1) = 1 := by
        unfold subAnchor
        refine Finset.prod_eq_one fun e _ => ?_
        have h1 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inr i := Sum.inl_ne_inr
        have h2 : (Sum.inl e : Fin D ⊕ Fin D) ≠ Sum.inr j := Sum.inl_ne_inr
        simp [h1, h2]
      rw [hPair]; decide
  have hRankEq : (polAnchorMat D).rank = 2 * D := by
    rw [hMatEq]
    have hSwapEq :
        (Matrix.fromBlocks (0 : Matrix (Fin D) (Fin D) V8.Bit) 1 1 0).submatrix
          (Equiv.refl (Fin D ⊕ Fin D)) (Equiv.sumComm (Fin D) (Fin D)) =
        (1 : Matrix (Fin D ⊕ Fin D) (Fin D ⊕ Fin D) V8.Bit) := by
      ext (i | i) (j | j) <;> simp [Matrix.one_apply]
    have hSubRank := Matrix.rank_submatrix
      (Matrix.fromBlocks (0 : Matrix (Fin D) (Fin D) V8.Bit) 1 1 0)
      (Equiv.refl (Fin D ⊕ Fin D)) (Equiv.sumComm (Fin D) (Fin D))
    rw [hSwapEq, Matrix.rank_one, Fintype.card_sum, Fintype.card_fin] at hSubRank
    omega
  refine ⟨hMatEq, hRankEq, fun {n} _ B X hLift0 => ?_⟩
  have hGram := V8.gram B X (polAnchorMat D) 0 rfl (by simpa using hLift0)
  rw [hRankEq] at hGram
  omega

/-! ## 6. Dead-Route C3 Kernel Theorem (Global-Parity Broadcast Multi-Cut Saturation) & Master Synthesis -/

private lemma castCount_wEval_eq {n m c₁ c₂ : ℕ} {isA : Fin n → Bool} (h : c₁ = c₂)
    (S : ObeliskPvsNP.MultiCutReuse.CutState n m c₁ isA) :
    (S.castCount h).wEval = S.wEval := by
  subst h; rfl

/-- **General `mixedRect` → Positive Cross-`.change` Bridge (`ObeliskFrontier` × `MultiCutReuse`)**:
    Whenever a `Decider n` exhibits a mixed `2 × 2` rectangle (`Lane3.ObeliskFrontier.mixedRect = true`)
    across any wire partition `isA : Fin n → Bool`, it MUST contain at least one cut-crossing
    `.change` gate (`1 ≤ deciderCrossChangeCount D isA`). -/
theorem mixedRect_forces_pos_crossChangeCount {n : ℕ} (D : Decider n) (isA : Fin n → Bool)
    (a₀ a₁ b₀ b₁ : Fin n → Bool)
    (hMR : Lane3.ObeliskFrontier.mixedRect
      (fun xA xB => D.eval (ObeliskPvsNP.MultiCutReuse.mergeWires isA xA xB)) a₀ a₁ b₀ b₁ = true) :
    1 ≤ ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D isA := by
  by_contra hZero
  have hc0 : ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D isA = 0 := by omega
  let S₀ := ObeliskPvsNP.MultiCutReuse.initCutState isA
  let ⟨R, hR⟩ := ObeliskPvsNP.MultiCutReuse.runCutProg D.prog S₀
  have hCnt : 0 + ObeliskPvsNP.MultiCutReuse.progCrossChangeAux D.prog S₀.dep = 0 :=
    (Nat.zero_add _).trans hc0
  let R₀ : ObeliskPvsNP.MultiCutReuse.CutState n D.totalWires 0 isA := R.castCount hCnt
  have hREval : ∀ xA xB, R₀.wEval xA xB =
      evalProg D.prog (ObeliskPvsNP.MultiCutReuse.mergeWires isA xA xB) := by
    intro xA xB
    rw [castCount_wEval_eq hCnt R]
    exact hR xA xB
  have hXorSep : ∃ f g : (Fin n → Bool) → Bool,
      ∀ xA xB, D.eval (ObeliskPvsNP.MultiCutReuse.mergeWires isA xA xB) = xor (f xA) (g xB) := by
    cases hOut : D.out with
    | inl b =>
        refine ⟨fun _ => b, fun _ => false, fun xA xB => ?_⟩
        simp [Decider.eval, hOut]
    | inr idx =>
        refine ⟨fun xA => R₀.alpha xA idx, fun xB => R₀.beta xB idx, fun xA xB => ?_⟩
        simp only [Decider.eval, hOut, ← hREval xA xB]
        rw [R₀.hDecomp xA xB idx]
        simp [ObeliskPvsNP.MultiCutReuse.linComb]
  have hObs :=
    (Lane3.ObeliskFrontier.obelisk_mixed_rectangle_characterization_and_approval_obstruction).1
      (X := Fin n → Bool) (Y := Fin n → Bool) a₀ b₀
      (fun xA xB => D.eval (ObeliskPvsNP.MultiCutReuse.mergeWires isA xA xB))
  have hFalse := (hObs.1.mp hXorSep) a₀ a₁ b₀ b₁
  rw [hMR] at hFalse
  exact Bool.noConfusion hFalse

/-- Recursive Boolean parity of `len` consecutive coordinates starting at `offset`. -/
def xorSlice (N offset : ℕ) : (len : ℕ) → (offset + len ≤ N) → (Fin N → Bool) → Bool
  | 0, _, _ => false
  | m + 1, h, x => xor (xorSlice N offset m (Nat.le_of_succ_le h) x) (x ⟨offset + m, h⟩)

private lemma xorSlice_zero (N offset : ℕ) :
    ∀ (len : ℕ) (h : offset + len ≤ N), xorSlice N offset len h (fun _ => false) = false
  | 0, _ => rfl
  | m + 1, h => by simp [xorSlice, xorSlice_zero N offset m (Nat.le_of_succ_le h)]

private lemma xorSlice_single (N offset : ℕ) (r : Fin N) :
    ∀ (len : ℕ) (h : offset + len ≤ N),
      xorSlice N offset len h (fun idx => decide (idx = r)) =
        decide (offset ≤ r.val ∧ r.val < offset + len)
  | 0, _ => by simp [xorSlice]
  | m + 1, h => by
      dsimp only [xorSlice]
      rw [xorSlice_single N offset r m (Nat.le_of_succ_le h)]
      have hEqFin : (⟨offset + m, h⟩ : Fin N) = r ↔ offset + m = r.val :=
        ⟨fun e => congrArg Fin.val e, fun e => Fin.ext e⟩
      by_cases h1 : offset ≤ r.val ∧ r.val < offset + m
      · have hne : ¬ (offset + m = r.val) := by omega
        have h2 : offset ≤ r.val ∧ r.val < offset + (m + 1) := by omega
        simp [h1, hEqFin, hne, h2]
      · by_cases heq : offset + m = r.val
        · have h2 : offset ≤ r.val ∧ r.val < offset + (m + 1) := by omega
          simp [heq, h2]
        · have hnot2 : ¬ (offset ≤ r.val ∧ r.val < offset + (m + 1)) := by omega
          simp [h1, hEqFin, heq, hnot2]

private lemma xorSlice_pair_one_in_one_out (N offset : ℕ) (r₁ r₂ : Fin N) :
    ∀ (len : ℕ) (h : offset + len ≤ N),
      offset ≤ r₁.val → r₁.val < offset + len →
      ¬ (offset ≤ r₂.val ∧ r₂.val < offset + len) →
      xorSlice N offset len h (fun idx => decide (idx = r₁ ∨ idx = r₂)) = true := by
  intro len
  induction len with
  | zero => intro _ hle hlt _; omega
  | succ m ih =>
      intro h hle1 hlt1 hOut2
      dsimp only [xorSlice]
      have hOut2m : ¬ (offset ≤ r₂.val ∧ r₂.val < offset + m) := by omega
      have hNe2Last : (⟨offset + m, h⟩ : Fin N) ≠ r₂ := by
        intro e; have := congrArg Fin.val e; dsimp at this; omega
      by_cases hlt1m : r₁.val < offset + m
      · rw [ih (Nat.le_of_succ_le h) hle1 hlt1m hOut2m]
        have hNe1Last : (⟨offset + m, h⟩ : Fin N) ≠ r₁ := by
          intro e; have := congrArg Fin.val e; dsimp at this; omega
        simp [hNe1Last, hNe2Last]
      · have hEq1 : (⟨offset + m, h⟩ : Fin N) = r₁ := Fin.ext (by dsimp; omega)
        have hZeroPre : xorSlice N offset m (Nat.le_of_succ_le h)
            (fun idx => decide (idx = r₁ ∨ idx = r₂)) = false := by
          suffices ∀ (t : ℕ) (ht : t ≤ m),
              xorSlice N offset t (by omega) (fun idx => decide (idx = r₁ ∨ idx = r₂)) = false from
            this m le_rfl
          intro t
          induction t with
          | zero => intro _; rfl
          | succ t iht =>
              intro ht
              dsimp only [xorSlice]
              rw [iht (Nat.le_of_succ_le ht)]
              have hn1 : (⟨offset + t, by omega⟩ : Fin N) ≠ r₁ := by
                intro e; have := congrArg Fin.val e; dsimp at this; omega
              have hn2 : (⟨offset + t, by omega⟩ : Fin N) ≠ r₂ := by
                intro e; have := congrArg Fin.val e; dsimp at this; omega
              simp [hn1, hn2]
        rw [hZeroPre, hEq1]
        simp

/-- Pure-`.other` straight-line program computing `xorSlice N offset len` with `changeCount = 0`. -/
private theorem xorSliceProg (N offset : ℕ) :
    ∀ (len : ℕ) (h : offset + len ≤ N),
      ∃ (M : ℕ) (P : Prog N M) (out : Fin M),
        P.changeCount = 0 ∧
        ∀ x : Fin N → Bool,
          evalProg P x out = xorSlice N offset len h x
  | 0, _ =>
      ⟨N + 1, .cons (.const false) (.nil (N + 1)), Fin.last N, rfl,
        fun _ => by simp [evalProg, evalGate, xorSlice]⟩
  | m + 1, h => by
      obtain ⟨M₀, P₀, w₀, hcc₀, hev₀⟩ := xorSliceProg N offset m (Nat.le_of_succ_le h)
      let nextW : Fin M₀ := ⟨offset + m, lt_of_lt_of_le h P₀.le⟩
      let Pstep : Prog M₀ (M₀ + 1) := .cons (.other w₀ nextW) (.nil (M₀ + 1))
      refine ⟨M₀ + 1, P₀.trans Pstep, Fin.last M₀, ?_, fun x => ?_⟩
      · simp [Pstep, Prog.changeCount_trans, Prog.changeCount, hcc₀]
      · simp only [Pstep, evalProg_trans, evalProg, snocWire_last, evalGate, otherOp, xorSlice]
        rw [hev₀ x, evalProg_prefix P₀ x ⟨offset + m, h⟩]

/-- Explicit `1`-`.change`-gate global-parity broadcast decider on `2 * k` primary wires:
    `bcastFunc k x = (⨁_{i < k} x_i) && (⨁_{k ≤ i < 2k} x_i)`. -/
def bcastFunc (k : ℕ) (x : Fin (2 * k) → Bool) : Bool :=
  xorSlice (2 * k) 0 k (by omega) x && xorSlice (2 * k) k k (by omega) x

/-- All balanced `k`-element subsets of `Fin (2 * k)`. -/
def balWireCuts (k : ℕ) : Finset (Finset (Fin (2 * k))) :=
  (Finset.univ : Finset (Fin (2 * k))).powersetCard k

def leftHalfCut (k : ℕ) : Finset (Fin (2 * k)) :=
  Finset.univ.filter (fun i : Fin (2 * k) => i.val < k)

def rightHalfCut (k : ℕ) : Finset (Fin (2 * k)) :=
  Finset.univ.filter (fun i : Fin (2 * k) => k ≤ i.val)

private lemma card_leftHalfCut (k : ℕ) : (leftHalfCut k).card = k := by
  let emb : Fin k ↪ Fin (2 * k) :=
    ⟨fun i => ⟨i.val, by omega⟩, fun a b h => Fin.ext (by exact congrArg (Fin.val : Fin (2 * k) → ℕ) h)⟩
  have hEq : leftHalfCut k = (Finset.univ : Finset (Fin k)).map emb := by
    ext v; simp only [leftHalfCut, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map]
    exact ⟨fun hv => ⟨⟨v.val, hv⟩, rfl⟩, fun ⟨i, hi⟩ => by subst hi; exact i.isLt⟩
  rw [hEq, Finset.card_map, Finset.card_univ, Fintype.card_fin]

private lemma card_rightHalfCut (k : ℕ) : (rightHalfCut k).card = k := by
  let emb : Fin k ↪ Fin (2 * k) := ⟨fun i => ⟨k + i.val, by omega⟩,
    fun a b h => Fin.ext (by have := congrArg Fin.val h; dsimp at this; omega)⟩
  have hEq : rightHalfCut k = (Finset.univ : Finset (Fin k)).map emb := by
    ext v; simp only [rightHalfCut, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map]
    exact ⟨fun hv => ⟨⟨v.val - k, by omega⟩, Fin.ext (by change k + (v.val - k) = v.val; omega)⟩,
      fun ⟨i, hi⟩ => by subst hi; change k ≤ k + i.val; omega⟩
  rw [hEq, Finset.card_map, Finset.card_univ, Fintype.card_fin]

/-- **Dead-Route C3 Kernel Theorem (`dead_route_C3_broadcast_single_change_cut_reuse`)**:
    For every `k ≥ 2`, there exists an explicit `D_bcast : Decider (2 * k)` computing `bcastFunc k`
    with **`D_bcast.changeCount = 1`** (a **single** `.change` gate!), yet across **every** balanced
    cut `S ∈ balWireCuts k` other than `leftHalfCut k` and `rightHalfCut k` (`C(2k, k) - 2` cuts!):
    1. `D_bcast` triggers `Lane3.ObeliskFrontier.mixedRect = true`;
    2. `1 ≤ deciderCrossChangeCount D_bcast (fun i => decide (i ∈ S))`;
    3. `Nat.choose (2 * k) k - 2 ≤ ∑ S ∈ balWireCuts k, deciderCrossChangeCount D_bcast (...)`.
    This certifies **Dead-Route C3**: naive gate-by-gate cut-incidence summation without joint
    multi-cut shared-lift (`V8`) or Walsh-carry (`SinkTwo.Dag`) coupling cannot bound `κ_eff ≪ L`. -/
theorem dead_route_C3_broadcast_single_change_cut_reuse {k : ℕ} (hk : 2 ≤ k) :
    ∃ D_bcast : Decider (2 * k),
      D_bcast.changeCount = 1 ∧
      (∀ x : Fin (2 * k) → Bool, D_bcast.eval x = bcastFunc k x) ∧
      (∀ S ∈ balWireCuts k, S ≠ leftHalfCut k → S ≠ rightHalfCut k →
        (∃ a₀ a₁ b₀ b₁ : Fin (2 * k) → Bool,
          Lane3.ObeliskFrontier.mixedRect
            (fun xA xB => D_bcast.eval (ObeliskPvsNP.MultiCutReuse.mergeWires
              (fun i => decide (i ∈ S)) xA xB)) a₀ a₁ b₀ b₁ = true) ∧
        1 ≤ ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast
          (fun i => decide (i ∈ S))) ∧
      Nat.choose (2 * k) k - 2 ≤
        ∑ S ∈ balWireCuts k,
          ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast (fun i => decide (i ∈ S)) := by
  obtain ⟨M₁, P₁, wL, hcc₁, hev₁⟩ := xorSliceProg (2 * k) 0 k (by omega)
  obtain ⟨M₂, P₂, wR, hcc₂, hev₂⟩ := xorSliceProg M₁ k k (by have := P₁.le; omega)
  let wL' : Fin M₂ := ⟨wL.val, lt_of_lt_of_le wL.isLt P₂.le⟩
  let P_and : Prog M₂ (M₂ + 1) := .cons (.change wL' wR) (.nil (M₂ + 1))
  let D_bcast : Decider (2 * k) := ⟨M₂ + 1, (P₁.trans P₂).trans P_and, .inr (Fin.last M₂)⟩
  have hCC : D_bcast.changeCount = 1 := by
    simp [D_bcast, Decider.changeCount, P_and, Prog.changeCount_trans, Prog.changeCount, hcc₁, hcc₂]
  have hRightSlice : ∀ (t : ℕ) (ht : t ≤ k) (x : Fin (2 * k) → Bool),
      xorSlice M₁ k t (by have := P₁.le; omega) (evalProg P₁ x) =
        xorSlice (2 * k) k t (by omega) x := by
    intro t
    induction t with
    | zero => intro _ _; rfl
    | succ t ih =>
        intro ht x
        dsimp only [xorSlice]
        rw [ih (Nat.le_of_succ_le ht) x, evalProg_prefix P₁ x ⟨k + t, by omega⟩]
  have hEval : ∀ x : Fin (2 * k) → Bool, D_bcast.eval x = bcastFunc k x := by
    intro x
    simp only [D_bcast, Decider.eval, P_and, evalProg_trans, evalProg, snocWire_last, evalGate,
      changeOp, bcastFunc]
    rw [evalProg_prefix P₂ (evalProg P₁ x) wL, hev₁ x, hev₂ (evalProg P₁ x), hRightSlice k le_rfl x]
  have hPerCut : ∀ S ∈ balWireCuts k, S ≠ leftHalfCut k → S ≠ rightHalfCut k →
      (∃ a₀ a₁ b₀ b₁ : Fin (2 * k) → Bool,
        Lane3.ObeliskFrontier.mixedRect
          (fun xA xB => D_bcast.eval (ObeliskPvsNP.MultiCutReuse.mergeWires
            (fun i => decide (i ∈ S)) xA xB)) a₀ a₁ b₀ b₁ = true) ∧
      1 ≤ ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast
        (fun i => decide (i ∈ S)) := by
    intro S hS _hNeL hNeR
    have hScard : S.card = k := (Finset.mem_powersetCard.mp hS).2
    have hExL : ∃ iL ∈ S, iL.val < k := by
      by_contra hNo
      push Not at hNo
      have hSubR : S ⊆ rightHalfCut k := fun i hi =>
        Finset.mem_filter.mpr ⟨Finset.mem_univ _, hNo i hi⟩
      exact hNeR (Finset.eq_of_subset_of_card_le hSubR (by rw [card_rightHalfCut, hScard]))
    have hExR : ∃ jR : Fin (2 * k), jR ∉ S ∧ k ≤ jR.val := by
      by_contra hNo
      push Not at hNo
      have hSubS : rightHalfCut k ⊆ S := by
        intro j hj
        have hge : k ≤ j.val := (Finset.mem_filter.mp hj).2
        by_contra hjNotS
        have hlt : j.val < k := hNo j hjNotS
        omega
      exact hNeR (Finset.eq_of_subset_of_card_le hSubS (by rw [hScard, card_rightHalfCut])).symm
    rcases hExL with ⟨iL, hiLS, hiLLt⟩
    rcases hExR with ⟨jR, hjRNotS, hjRGe⟩
    let z0 : Fin (2 * k) → Bool := fun _ => false
    let a₁ : Fin (2 * k) → Bool := fun i => decide (i = iL)
    let b₁ : Fin (2 * k) → Bool := fun i => decide (i = jR)
    let isS : Fin (2 * k) → Bool := fun i => decide (i ∈ S)
    have hM00 : ObeliskPvsNP.MultiCutReuse.mergeWires isS z0 z0 = z0 := by
      funext i; simp [ObeliskPvsNP.MultiCutReuse.mergeWires, z0]
    have hM10 : ObeliskPvsNP.MultiCutReuse.mergeWires isS a₁ z0 = a₁ := by
      funext i
      dsimp [ObeliskPvsNP.MultiCutReuse.mergeWires, isS, a₁, z0]
      by_cases hi : i ∈ S
      · simp [hi]
      · have hne : i ≠ iL := fun e => hi (e ▸ hiLS)
        simp [hi, hne]
    have hM01 : ObeliskPvsNP.MultiCutReuse.mergeWires isS z0 b₁ = b₁ := by
      funext i
      dsimp [ObeliskPvsNP.MultiCutReuse.mergeWires, isS, b₁, z0]
      by_cases hi : i ∈ S
      · have hne : i ≠ jR := fun e => hjRNotS (e ▸ hi)
        simp [hi, hne]
      · simp [hi]
    have hM11 : ObeliskPvsNP.MultiCutReuse.mergeWires isS a₁ b₁ =
        (fun i => decide (i = iL ∨ i = jR)) := by
      funext i
      dsimp [ObeliskPvsNP.MultiCutReuse.mergeWires, isS, a₁, b₁]
      by_cases hi : i ∈ S
      · have hne : i ≠ jR := fun e => hjRNotS (e ▸ hi)
        simp [hi, hne]
      · have hne : i ≠ iL := fun e => hi (e ▸ hiLS)
        simp [hi, hne]
    have hE00 : bcastFunc k z0 = false := by
      unfold bcastFunc
      rw [xorSlice_zero, xorSlice_zero]
      rfl
    have hE10 : bcastFunc k a₁ = false := by
      unfold bcastFunc
      have hR0 : xorSlice (2 * k) k k (by omega) a₁ = false := by
        rw [xorSlice_single]
        exact decide_eq_false (by omega)
      rw [hR0, Bool.and_false]
    have hE01 : bcastFunc k b₁ = false := by
      unfold bcastFunc
      have hL0 : xorSlice (2 * k) 0 k (by omega) b₁ = false := by
        rw [xorSlice_single]
        exact decide_eq_false (by omega)
      rw [hL0, Bool.false_and]
    have hE11 : bcastFunc k (fun i => decide (i = iL ∨ i = jR)) = true := by
      unfold bcastFunc
      have hL1 : xorSlice (2 * k) 0 k (by omega) (fun i => decide (i = iL ∨ i = jR)) = true :=
        xorSlice_pair_one_in_one_out (2 * k) 0 iL jR k (by omega) (Nat.zero_le _)
          (by omega) (by omega)
      have hComm : (fun i => decide (i = iL ∨ i = jR)) = (fun i => decide (i = jR ∨ i = iL)) := by
        funext i; exact decide_eq_decide.mpr or_comm
      have hR1 : xorSlice (2 * k) k k (by omega) (fun i => decide (i = iL ∨ i = jR)) = true := by
        rw [hComm]
        exact xorSlice_pair_one_in_one_out (2 * k) k jR iL k (by omega) hjRGe (by have := jR.isLt; omega) (by omega)
      rw [hL1, hR1]; rfl
    have hMR : Lane3.ObeliskFrontier.mixedRect
        (fun xA xB => D_bcast.eval (ObeliskPvsNP.MultiCutReuse.mergeWires isS xA xB))
        z0 a₁ z0 b₁ = true := by
      simp only [Lane3.ObeliskFrontier.mixedRect, hEval, hM00, hM10, hM01, hM11,
        hE00, hE10, hE01, hE11]
      rfl
    exact ⟨⟨z0, a₁, z0, b₁, hMR⟩, mixedRect_forces_pos_crossChangeCount D_bcast isS z0 a₁ z0 b₁ hMR⟩
  refine ⟨D_bcast, hCC, hEval, hPerCut, ?_⟩
  classical
  let activeCuts := (balWireCuts k).filter (fun S => S ≠ leftHalfCut k ∧ S ≠ rightHalfCut k)
  have hLMem : leftHalfCut k ∈ balWireCuts k :=
    Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, card_leftHalfCut k⟩
  have hRMem : rightHalfCut k ∈ balWireCuts k :=
    Finset.mem_powersetCard.mpr ⟨Finset.subset_univ _, card_rightHalfCut k⟩
  have hLRNe : leftHalfCut k ≠ rightHalfCut k := by
    intro hEq
    have h0 : (⟨0, by omega⟩ : Fin (2 * k)) ∈ leftHalfCut k := by
      simp [leftHalfCut]; omega
    rw [hEq] at h0
    simp [rightHalfCut] at h0; omega
  have hActiveEq : activeCuts = (balWireCuts k \ {leftHalfCut k, rightHalfCut k}) := by
    ext S
    simp [activeCuts, Finset.mem_sdiff, not_or]
  have hPairSub : ({leftHalfCut k, rightHalfCut k} : Finset (Finset (Fin (2 * k)))) ⊆ balWireCuts k := by
    intro S hS
    simp only [Finset.mem_insert, Finset.mem_singleton] at hS
    rcases hS with rfl | rfl
    · exact hLMem
    · exact hRMem
  have hBalCard : (balWireCuts k).card = Nat.choose (2 * k) k := by
    simp [balWireCuts, Finset.card_powersetCard, Finset.card_univ, Fintype.card_fin]
  have hActiveCard : activeCuts.card = Nat.choose (2 * k) k - 2 := by
    rw [hActiveEq, Finset.card_sdiff_of_subset hPairSub, hBalCard, Finset.card_pair hLRNe]
  calc Nat.choose (2 * k) k - 2
      = activeCuts.card := hActiveCard.symm
    _ = ∑ _S ∈ activeCuts, 1 := by rw [Finset.sum_const, smul_eq_mul, mul_one]
    _ ≤ ∑ S ∈ activeCuts,
          ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast (fun i => decide (i ∈ S)) := by
        refine Finset.sum_le_sum fun S hS => ?_
        rcases Finset.mem_filter.mp hS with ⟨hSBal, hNeL, hNeR⟩
        exact (hPerCut S hSBal hNeL hNeR).2
    _ ≤ ∑ S ∈ balWireCuts k,
          ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast (fun i => decide (i ∈ S)) :=
        Finset.sum_le_sum_of_subset (Finset.filter_subset _ _)

/-- **Cycle-5 Pure-Obelisk-Algorithm Master Synthesis Theorem (`cycle5_obelisk_native_master_synthesis`)**:
    Joins all six Cycle-5 native Obelisk pillars with `UnifiedComplexityDuality`:
    1. Choice-free zero-`.change` (`treeChangeCost = 0`) `ForceDictionary` formula synthesis & `evalForce` collapse.
    2. Exact multi-output `PanelCost.J w = 2D - min(w, 2D)` width curve & unrestricted-depth linear-width
       `2 * s^3 - w ≤ PanelCost.J w` (`PanelCost.J (s^3) ≥ s^3 = Ω(M)` on `eval_S` and `eval_K`).
    3. `Width.Aperiodic` raw operand-mask kernel bound & `V8` congruence-simplicity (`4^D` compulsory state
       classes and `2D + 1` necessary ports for `2 ≤ D`).
    4. `SinkTwo.Dag` all-frequency Walsh closed form & optimal `(2D - 1)`-gate reuse-space rigidity
       (`Injective M`, `Top`, `spaceSize W (2D - 2)`).
    5. `V8` enlarged shared-lift rank obstruction `(fromBlocks D B Bᵀ N).rank ≤ 2 * (corrBlock B N).rank`
       and anchor symplectic rank `2 * D`.
    6. Dead-Route C3 kernel certification (`1` `.change` gate crosses `C(2k, k) - 2` balanced cuts) +
       `ClassP ≠ ClassNP` complexity duality bridge. -/
theorem cycle5_obelisk_native_master_synthesis :
    -- (1) Choice-free zero-`.change` `ForceDictionary` synthesis
    (∀ {s : ℕ} (hs : 3 ≤ s) (idx : Fin (2 * s - 3)),
      ∃ f : ObeliskDictionary.Formula s,
        f.treeChangeCost = 0 ∧
        ∀ i : Fin s,
          f.eval (fun j : Fin s => oneHotChainAssign s i ⟨j.val, by omega⟩) =
            oneHotChainAssign s i idx) ∧
    -- (2) Exact `PanelCost.J w` curve & unrestricted-depth linear-width `PanelCost.J (s^3) ≥ s^3`
    (∀ {D w : ℕ}, 1 ≤ D → 1 ≤ w →
      PanelCost.J w (subsetIncidenceFlat D) = 2 * D - min w (2 * D)) ∧
    (∀ {s : ℕ} (_hs : 3 ≤ s),
      s ^ 3 ≤ PanelCost.J (s ^ 3)
        (fun w => eval_S ((instanceWireEquiv (7 * s - 9)).symm w))) ∧
    -- (3) `V8` congruence-simplicity (`4^D` compulsory classes for `2 ≤ D`)
    (∀ {D : ℕ}, 2 ≤ D → ∀ {C : Type} (r : (Fin (2 * D) → ZMod 2) → C),
      V8.Stable (subStep D) r → V8.Live r → Function.Injective r) ∧
    -- (4) `SinkTwo.Dag` optimal `(2D - 1)`-gate character & internal reuse-space rigidity
    (∀ {D : ℕ}, 1 ≤ D → ∀ (D_dag : SinkTwo.Dag (2 * D) (2 * D - 1)),
      (∀ x, dagEval D_dag x = subsetIncidenceZ2 D x) →
      Function.Injective D_dag.M ∧ SinkTwo.Dag.spaceSize D_dag.W (2 * D - 2)) ∧
    -- (5) `V8` enlarged shared-lift rank bound & Dead-Route C3 broadcast witness
    (∀ {m n : Type} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n]
      (B X : Matrix m n V8.Bit) (D_mat : Matrix m m V8.Bit) (N : Matrix n n V8.Bit),
      Nᵀ = N → D_mat = B * Xᵀ + X * Bᵀ + X * N * Xᵀ →
      (Matrix.fromBlocks D_mat B (Bᵀ) N).rank ≤ 2 * (corrBlock B N).rank) ∧
    (∀ {k : ℕ}, 2 ≤ k → ∃ D_bcast : Decider (2 * k),
      D_bcast.changeCount = 1 ∧
      Nat.choose (2 * k) k - 2 ≤
        ∑ S ∈ balWireCuts k,
          ObeliskPvsNP.MultiCutReuse.deciderCrossChangeCount D_bcast (fun i => decide (i ∈ S))) ∧
    -- (6) Standard complexity `PanelCost.J 1` → `ClassP ≠ ClassNP` bridge
    (∀ {L : Perp.Question ObeliskStandardComplexity.BitString},
      L ∈ ObeliskStandardComplexity.ClassNP →
      ((∀ k C₀ : ℕ, ∃ N : ℕ,
          C₀ * (N + 1) ^ k < PanelCost.J 1 (ObeliskUnifiedComplexityDuality.sliceAt L N)) ∨
        ObeliskUnifiedComplexityDuality.toCoded L ∉ PolySignClass) →
      L ∉ ObeliskStandardComplexity.ClassPpoly ∧
      ObeliskStandardComplexity.ClassP ≠ ObeliskStandardComplexity.ClassNP) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro _ hs idx
    exact exactOneChain_zeroChange_formula_choiceFree hs idx
  · intro _ _ hD hw
    exact (subsetIncidence_panelCost_J_exact_all_widths hD hw).1
  · intro _ hs
    exact (unrestricted_depth_cubic_panelCost_all_widths hs).2.2.1
  · intro _ hD2 _ r hStab hLive
    exact (v8_subsetIncidence_machine_congruence_simple hD2 r hStab hLive).1
  · intro _ hD1 D_dag hEv
    have h := (subsetIncidence_optimal_dag_walsh_rigidity hD1).2 D_dag hEv
    exact ⟨h.1, h.2.2⟩
  · intro _ _ _ _ _ _ B X D_mat N hSym hLift
    exact v8_enlarged_shared_lift_rank_le B X D_mat N hSym hLift
  · intro _ hk
    obtain ⟨D_bcast, hCC, _, _, hSum⟩ := dead_route_C3_broadcast_single_change_cut_reuse hk
    exact ⟨D_bcast, hCC, hSum⟩
  · intro _ hLNP hHard
    have hB := ObeliskUnifiedComplexityDuality.bridge1a_superpoly_panelCost_separates_ClassP_ClassNP.2.2 hLNP hHard
    exact ⟨hB.1, hB.2.1⟩

end ObeliskPvsNP.Cycle5

/-! ## Complete `#print axioms` Kernel Audit (Standard Axioms Only) -/

#print axioms ObeliskPvsNP.Cycle5.xorPrefixFormula_treeChangeCost_zero
#print axioms ObeliskPvsNP.Cycle5.xorPrefixFormula_eval_oneHotChain
#print axioms ObeliskPvsNP.Cycle5.exactOneChain_zeroChange_formula_choiceFree
#print axioms ObeliskPvsNP.Cycle5.exactOneChain_evalForce_pin_choiceFree
#print axioms ObeliskPvsNP.Cycle5.exactOneChain_dropTwo_evalCovers_collision_choiceFree
#print axioms ObeliskPvsNP.Cycle5.sum_decoder_affine_coset_eq_zero
#print axioms ObeliskPvsNP.Cycle5.sum_prog_decoder_eq_zero_of_changeCount_add_width_lt
#print axioms ObeliskPvsNP.Cycle5.odd_cube_panelCost_J_ge_sub_width
#print axioms ObeliskPvsNP.Cycle5.panelCost_J_not_eq
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_panelCost_J_exact_all_widths
#print axioms ObeliskPvsNP.Cycle5.unrestricted_depth_cubic_panelCost_all_widths
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_aperiodic
#print axioms ObeliskPvsNP.Cycle5.aperiodic_raw_kernel_panelCost_bound
#print axioms ObeliskPvsNP.Cycle5.v8_subsetIncidence_machine_congruence_simple
#print axioms ObeliskPvsNP.Cycle5.v8_subsetIncidence_port_labels_injective
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_walsh_closed_form
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_walsh_half_odd_and_mod4
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_optimal_dag_walsh_rigidity
#print axioms ObeliskPvsNP.Cycle5.v8_enlarged_shared_lift_rank_le
#print axioms ObeliskPvsNP.Cycle5.v8_shared_lift_multi_test_xor_obstruction
#print axioms ObeliskPvsNP.Cycle5.subsetIncidence_anchor_symplectic_rank_2D
#print axioms ObeliskPvsNP.Cycle5.mixedRect_forces_pos_crossChangeCount
#print axioms ObeliskPvsNP.Cycle5.dead_route_C3_broadcast_single_change_cut_reuse
#print axioms ObeliskPvsNP.Cycle5.cycle5_obelisk_native_master_synthesis
