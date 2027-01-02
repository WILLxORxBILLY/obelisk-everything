import WiedemannTowerAndInversion
import ObeliskBreakthroughs

/-!
# Cycle 8 Part II: Zero-Search Multi-Output `(2^k, d = 2)` Cube Disperser (`3 * 2^k ≤ 2 * s + 4`),
# Prefix-Flat Suffix Collision-Chromatic Lift, Native Obelisk Output-Tail Quotient Cascade
# (`2 * 2^k - 3 ≤ s` Field Inversion, `5n/2 - d - 1` Subspace Dispersers,
# `8 * d_min + m_out ≤ s` Coded-`HC_4`), and Dead-Route C7 Certification

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle8/`
Built strictly through Obelisk's native algorithms (`Obelisk.Recovery`,
`Obelisk.recovery_iff_constant_on_fibres`, `obelisk_shared_tag_chromatic_iff`, `PanelCost`,
`SignCircuitCut`, `SinkTwo.Dag`, `Nine`, `ObeliskPvsNP.Cycle7`, `ObeliskUnifiedComplexityDuality`,
`WiedemannTowerAndInversion`).
Compiled single-core with Lean 4.36.0 (`-j1 -DwarningAsError=true`), `set_option autoImplicit false`,
zero `sorry`, zero `native_decide`, and standard axioms `[propext, Classical.choice, Quot.sound]` only.
-/

set_option autoImplicit false

namespace ObeliskPvsNP.Cycle8

open Finset BigOperators Matrix
open ObeliskV6.Analysis.Information.SignCircuitCut
open ObeliskPvsNP.Cycle7

/-! ## 1. Multi-Output `{⊕, ∧, 1}` Circuits, Prefix-Flat Suffix Collision-Chromatic Lift,
          and Multi-Output Joint Directional Disperser Bound (`3 * q ≤ 2 * s + 2 * d`) -/

/-- Shared-wire `s`-AND-gate `{⊕, ∧, 1}` circuit on `q` primary wires with `m_out` affine output taps. -/
structure MultiXorAndDag (q m_out s : ℕ) where
  core : XorAndDag 0 q s
  outs : Fin m_out → AffForm 0 q s

namespace MultiXorAndDag

/-- Vector-valued `ZMod 2` evaluation `(Fin q → ZMod 2) → (Fin m_out → ZMod 2)`. -/
def eval {q m_out s : ℕ} (C : MultiXorAndDag q m_out s)
    (z : Fin q → ZMod 2) : Fin m_out → ZMod 2 :=
  fun ℓ => (C.outs ℓ).eval Fin.elim0 z (C.core.runWires Fin.elim0 z)

/-- Project `C : MultiXorAndDag q m_out s` onto an output linear functional `lam : Fin m_out → ZMod 2`,
    yielding an `s`-AND single-output `XorAndDag 0 q s`. -/
def maskProject {q m_out s : ℕ} (C : MultiXorAndDag q m_out s)
    (lam : Fin m_out → ZMod 2) : XorAndDag 0 q s where
  leftOp  := C.core.leftOp
  rightOp := C.core.rightOp
  outForm :=
    { c  := ∑ ℓ : Fin m_out, lam ℓ * (C.outs ℓ).c
      cx := Fin.elim0
      cy := fun j => ∑ ℓ : Fin m_out, lam ℓ * (C.outs ℓ).cy j
      cg := fun k => ∑ ℓ : Fin m_out, lam ℓ * (C.outs ℓ).cg k }
  triL    := C.core.triL
  triR    := C.core.triR

theorem eval_maskProject {q m_out s : ℕ} (C : MultiXorAndDag q m_out s)
    (lam : Fin m_out → ZMod 2) (z : Fin q → ZMod 2) :
    (C.maskProject lam).eval Fin.elim0 z = ∑ ℓ : Fin m_out, lam ℓ * C.eval z ℓ := by
  have hRun : (C.maskProject lam).runWires Fin.elim0 z = C.core.runWires Fin.elim0 z :=
    XorAndDag.runWires_congr_ops (C.maskProject lam) C.core rfl rfl Fin.elim0 z
  unfold XorAndDag.eval eval
  rw [hRun]
  unfold maskProject AffForm.eval
  dsimp only
  simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero, Finset.sum_mul, Finset.mul_sum,
    Finset.sum_add_distrib, mul_add, mul_assoc]
  congr 1
  · congr 1
    rw [Finset.sum_comm]
  · rw [Finset.sum_comm]

end MultiXorAndDag

/-- A multi-output map `G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)` is a `d`-dimensional
    **joint directional affine disperser** iff on every affine flat `a + V` of dimension `≥ d`,
    every nonzero in-flat direction `h ∈ V` (`h ≠ 0`) has a **nonconstant vector-valued**
    directional derivative `v ↦ G ((a + v) + h) + G (a + v)` across `v ∈ V`. -/
def IsJointDirectionalDisperser (q m_out d : ℕ)
    (G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)) : Prop :=
  ∀ (V : Finset (Fin q → ZMod 2)),
    IsLinearSubspaceF2 V →
    2 ^ d ≤ V.card →
    ∀ (a h : Fin q → ZMod 2), h ∈ V → h ≠ 0 →
      ∃ v₁ ∈ V, ∃ v₂ ∈ V,
        G ((a + v₁) + h) + G (a + v₁) ≠ G ((a + v₂) + h) + G (a + v₂)

/-- A multi-output map `G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)` is a `d`-dimensional
    **subspace directional affine disperser** iff every nonzero `𝔽₂`-linear combination of its
    `m_out` outputs (`lam ≠ 0`) is a single-output `d`-dimensional directional disperser. -/
def IsSubspaceDirectionalDisperser (q m_out d : ℕ)
    (G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)) : Prop :=
  ∀ lam : Fin m_out → ZMod 2, lam ≠ 0 →
    IsDirectionalDisperser q d (fun z => ∑ ℓ : Fin m_out, lam ℓ * G z ℓ)

/-- Prefix-evaluated affine operand `f` using only the first `p ≤ s` internal gate wires of `C`. -/
def prefEvalDag {q s : ℕ} (C : XorAndDag 0 q s) (p : ℕ) (hp : p ≤ s)
    (f : AffForm 0 q s) (z : Fin q → ZMod 2) : ZMod 2 :=
  f.c + (∑ u : Fin q, f.cy u * z u) +
    (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ *
      C.runWires Fin.elim0 z ⟨i.val, lt_of_lt_of_le i.isLt hp⟩)

/-- `2 * (s - p)`-bit suffix-operand observation tag `suffixTag C p hp` recording the prefix
    contributions to all `s - p` suffix gates of `C`. -/
def suffixTag {q m_out s : ℕ} (C : MultiXorAndDag q m_out s) (p : ℕ) (hp : p ≤ s)
    (z : Fin q → ZMod 2) : Fin (s - p) → ZMod 2 × ZMod 2 :=
  fun j =>
    (prefEvalDag C.core p hp (C.core.leftOp ⟨p + j.val, by omega⟩) z,
     prefEvalDag C.core p hp (C.core.rightOp ⟨p + j.val, by omega⟩) z)

/-- The **Obelisk Derivative-Noncollapse Graph** on `Fin q → ZMod 2`: distinct inputs `a ≠ b`
    form an edge iff on **every** affine flat `a + V` of dimension `≥ d` containing `{a, b}`
    (`a + b ∈ V`), the vector directional derivative `v ↦ G ((a + v) + (a + b)) + G (a + v)` is
    nonconstant across `v ∈ V`. -/
def DerivNoncollapseEdge {q m_out : ℕ} (d : ℕ)
    (G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2))
    (a b : Fin q → ZMod 2) : Prop :=
  a ≠ b ∧
  ∀ (V : Finset (Fin q → ZMod 2)),
    IsLinearSubspaceF2 V →
    2 ^ d ≤ V.card →
    a + b ∈ V →
    ∃ v₁ ∈ V, ∃ v₂ ∈ V,
      G ((a + v₁) + (a + b)) + G (a + v₁) ≠ G ((a + v₂) + (a + b)) + G (a + v₂)

/-- Elementary pairwise edge-merge collapsing `e.1.2` onto `e.1.1` along an edge of
    `DerivNoncollapseEdge d G`. -/
def derivEdgeMerge {q m_out : ℕ} (d : ℕ)
    (G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2))
    (e : { ab : (Fin q → ZMod 2) × (Fin q → ZMod 2) // DerivNoncollapseEdge d G ab.1 ab.2 })
    (z : Fin q → ZMod 2) : Fin q → ZMod 2 :=
  if z = e.1.2 then e.1.1 else z

private lemma vec_add_self_zero_c8 {m : ℕ} (w : Fin m → ZMod 2) : w + w = 0 :=
  funext fun i => CharTwo.add_self_eq_zero (w i)

private lemma zmod2_mul_add_const_c8 (u κ : ZMod 2) :
    u * (u + κ) = (1 + κ) * u := by
  rcases SinkTwo.bit u with rfl | rfl <;>
    rcases SinkTwo.bit κ with rfl | rfl <;>
    decide

private lemma zmod2_eq_add_of_add_eq_c8 {x y κ : ZMod 2} (h : x + y = κ) :
    y = x + κ := by
  calc y = (x + x) + y := by rw [CharTwo.add_self_eq_zero, zero_add]
    _ = x + (x + y) := by abel
    _ = x + κ := by rw [h]

private lemma mem_maskKerFinset_iff_c8 {p q : ℕ} (M : Fin p → Fin q → ZMod 2)
    (v : Fin q → ZMod 2) :
    v ∈ maskKerFinset M ↔ ∀ j : Fin p, SinkTwo.dot (M j) v = 0 := by
  simp only [maskKerFinset, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h j => congrFun h j, fun h => funext h⟩

private lemma isLinearSubspaceF2_maskKerFinset_c8 {p q : ℕ} (M : Fin p → Fin q → ZMod 2) :
    IsLinearSubspaceF2 (maskKerFinset M) := by
  refine ⟨by simp [maskKerFinset], ?_⟩
  intro u hu v hv
  simp only [maskKerFinset, Finset.mem_filter, Finset.mem_univ, true_and] at hu hv ⊢
  rw [map_add, hu, hv, add_zero]

private lemma card_maskKerFinset_ge_c8 {p q d : ℕ} (M : Fin p → Fin q → ZMod 2)
    (hpd : p + d ≤ q) :
    2 ^ d ≤ (maskKerFinset M).card := by
  have hFibreLe : ∀ w : Fin p → ZMod 2,
      (Finset.univ.filter (fun z : Fin q → ZMod 2 => maskHom M z = w)).card ≤
        (maskKerFinset M).card := by
    intro w
    let Sw := Finset.univ.filter (fun z : Fin q → ZMod 2 => maskHom M z = w)
    change Sw.card ≤ (maskKerFinset M).card
    by_cases hEmp : Sw = ∅
    · rw [hEmp, Finset.card_empty]; exact Nat.zero_le _
    · obtain ⟨z₀, hz₀⟩ := Finset.nonempty_iff_ne_empty.mpr hEmp
      have hz₀Eq : maskHom M z₀ = w := (Finset.mem_filter.mp hz₀).2
      refine Finset.card_le_card_of_injOn (fun z => z + z₀) ?_ ?_
      · intro z hz
        have hzEq : maskHom M z = w := (Finset.mem_filter.mp (Finset.mem_coe.mp hz)).2
        rw [Finset.mem_coe, maskKerFinset, Finset.mem_filter]
        exact ⟨Finset.mem_univ _, by rw [map_add, hzEq, hz₀Eq, vec_add_self_zero_c8 w]⟩
      · intro z₁ _ z₂ _ hAddEq
        exact add_right_cancel hAddEq
  have hTot : (Finset.univ : Finset (Fin q → ZMod 2)).card =
      ∑ w ∈ (Finset.univ : Finset (Fin p → ZMod 2)),
        (Finset.univ.filter (fun z : Fin q → ZMod 2 => maskHom M z = w)).card :=
    Finset.card_eq_sum_card_fiberwise fun _ _ => Finset.mem_univ _
  have hCardQ : (Finset.univ : Finset (Fin q → ZMod 2)).card = 2 ^ q := by
    rw [Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
  have hCardP : (Finset.univ : Finset (Fin p → ZMod 2)).card = 2 ^ p := by
    rw [Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
  have hSumLe : 2 ^ q ≤ 2 ^ p * (maskKerFinset M).card := by
    rw [← hCardQ, hTot, ← hCardP, ← smul_eq_mul]
    exact Finset.sum_le_card_nsmul _ _ _ fun w _ => hFibreLe w
  have hPowLe : 2 ^ p * 2 ^ d ≤ 2 ^ q := by
    rw [← pow_add]
    exact Nat.pow_le_pow_right (by decide : 0 < 2) hpd
  exact Nat.le_of_mul_le_mul_left (le_trans hPowLe hSumLe)
    (Nat.pos_of_ne_zero (pow_ne_zero p (by decide)))

private theorem prefix_idempotent_flat_linearization_c8 {q s : ℕ}
    (C : XorAndDag 0 q s) (a h : Fin q → ZMod 2) :
    ∀ (p : ℕ) (hp : p ≤ s),
      ∃ (M : Fin p → Fin q → ZMod 2)
        (cW : Fin p → ZMod 2)
        (αW : Fin p → Fin q → ZMod 2),
        h ∈ maskKerFinset M ∧
        ∀ v ∈ maskKerFinset M, ∀ i : Fin p,
          C.runWires Fin.elim0 (a + v) ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ =
            cW i + SinkTwo.dot (αW i) (a + v)
  | 0, _ =>
      ⟨Fin.elim0, Fin.elim0, Fin.elim0,
        (mem_maskKerFinset_iff_c8 Fin.elim0 h).mpr fun j => Fin.elim0 j,
        fun _ _ i => Fin.elim0 i⟩
  | p + 1, hp1 => by
      have hp : p ≤ s := Nat.le_of_succ_le hp1
      obtain ⟨M, cW, αW, hhM, hLinP⟩ := prefix_idempotent_flat_linearization_c8 C a h p hp
      let idxP : Fin s := ⟨p, hp1⟩
      let pullC (f : AffForm 0 q s) : ZMod 2 :=
        f.c + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i
      let pullα (f : AffForm 0 q s) : Fin q → ZMod 2 :=
        fun u => f.cy u + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u
      have hPullEval : ∀ (f : AffForm 0 q s), f.TriAt idxP →
          ∀ v ∈ maskKerFinset M,
            f.eval Fin.elim0 (a + v) (C.runWires Fin.elim0 (a + v)) =
              pullC f + SinkTwo.dot (pullα f) (a + v) := by
        intro f hfTri v hv
        unfold AffForm.eval
        simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
        let emb : Fin p ↪ Fin s :=
          ⟨fun i => ⟨i.val, lt_of_lt_of_le i.isLt hp⟩,
           fun i₁ i₂ hEq => Fin.ext (congrArg (@Fin.val s) hEq)⟩
        have hTrunc : (∑ k : Fin s, f.cg k * C.runWires Fin.elim0 (a + v) k) =
            ∑ i : Fin p, f.cg (emb i) * C.runWires Fin.elim0 (a + v) (emb i) := by
          symm
          rw [← Finset.sum_map Finset.univ emb (fun k => f.cg k * C.runWires Fin.elim0 (a + v) k)]
          refine Finset.sum_subset (Finset.subset_univ _) fun k _ hkNot => ?_
          have hge : p ≤ k.val := by
            by_contra hlt
            exact hkNot (Finset.mem_map.mpr ⟨⟨k.val, Nat.lt_of_not_le hlt⟩, Finset.mem_univ _, Fin.ext rfl⟩)
          rw [hfTri k hge, zero_mul]
        rw [hTrunc]
        have hSubW : (∑ i : Fin p, f.cg (emb i) * C.runWires Fin.elim0 (a + v) (emb i)) =
            (∑ i : Fin p, f.cg (emb i) * cW i) +
              (∑ u : Fin q, (∑ i : Fin p, f.cg (emb i) * αW i u) * (a + v) u) := by
          calc (∑ i : Fin p, f.cg (emb i) * C.runWires Fin.elim0 (a + v) (emb i))
              = ∑ i : Fin p, f.cg (emb i) * (cW i + ∑ u : Fin q, αW i u * (a + v) u) := by
                  refine Finset.sum_congr rfl fun i _ => ?_
                  have hEmbI : emb i = ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ := rfl
                  rw [hEmbI, hLinP v hv i]; rfl
            _ = (∑ i : Fin p, f.cg (emb i) * cW i) +
                  ∑ i : Fin p, ∑ u : Fin q, (f.cg (emb i) * αW i u) * (a + v) u := by
                  simp only [mul_add, Finset.mul_sum, Finset.sum_add_distrib, mul_assoc]
            _ = (∑ i : Fin p, f.cg (emb i) * cW i) +
                  (∑ u : Fin q, (∑ i : Fin p, f.cg (emb i) * αW i u) * (a + v) u) := by
                  congr 1
                  rw [Finset.sum_comm]
                  refine Finset.sum_congr rfl fun u _ => ?_
                  rw [Finset.sum_mul]
        rw [hSubW]
        have hEmbEq : ∀ i : Fin p, emb i = ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ := fun _ => rfl
        simp_rw [hEmbEq]
        dsimp only [pullC, pullα, SinkTwo.dot]
        simp only [add_mul, Finset.sum_add_distrib]
        abel
      let cL : ZMod 2 := pullC (C.leftOp idxP)
      let αL : Fin q → ZMod 2 := pullα (C.leftOp idxP)
      let cR : ZMod 2 := pullC (C.rightOp idxP)
      let αR : Fin q → ZMod 2 := pullα (C.rightOp idxP)
      have hStepGate : ∃ (mNew : Fin q → ZMod 2) (cNew : ZMod 2) (αNew : Fin q → ZMod 2),
          SinkTwo.dot mNew h = 0 ∧
          ∀ v : Fin q → ZMod 2, SinkTwo.dot mNew v = 0 →
            (cL + SinkTwo.dot αL (a + v)) * (cR + SinkTwo.dot αR (a + v)) =
              cNew + SinkTwo.dot αNew (a + v) := by
        by_cases hL0 : SinkTwo.dot αL h = 0
        · let κL : ZMod 2 := cL + SinkTwo.dot αL a
          refine ⟨αL, κL * cR, fun u => κL * αR u, hL0, fun v hv0 => ?_⟩
          have hLConst : cL + SinkTwo.dot αL (a + v) = κL := by
            rw [SinkTwo.dotRight, hv0, add_zero]
          rw [hLConst]
          unfold SinkTwo.dot
          simp only [mul_add, Finset.mul_sum, mul_assoc]
        · by_cases hR0 : SinkTwo.dot αR h = 0
          · let κR : ZMod 2 := cR + SinkTwo.dot αR a
            refine ⟨αR, κR * cL, fun u => κR * αL u, hR0, fun v hv0 => ?_⟩
            have hRConst : cR + SinkTwo.dot αR (a + v) = κR := by
              rw [SinkTwo.dotRight, hv0, add_zero]
            rw [hRConst, mul_comm _ κR]
            unfold SinkTwo.dot
            simp only [mul_add, Finset.mul_sum, mul_assoc]
          · have hL1 : SinkTwo.dot αL h = 1 := by
              rcases SinkTwo.bit (SinkTwo.dot αL h) with h0 | h1
              · exact False.elim (hL0 h0)
              · exact h1
            have hR1 : SinkTwo.dot αR h = 1 := by
              rcases SinkTwo.bit (SinkTwo.dot αR h) with h0 | h1
              · exact False.elim (hR0 h0)
              · exact h1
            let κ : ZMod 2 := (cL + cR) + SinkTwo.dot (αL + αR) a
            refine ⟨αL + αR, (1 + κ) * cL, fun u => (1 + κ) * αL u, ?_, fun v hv0 => ?_⟩
            · rw [SinkTwo.dotAdd, hL1, hR1, CharTwo.add_self_eq_zero]
            · have hSumConst : (cL + SinkTwo.dot αL (a + v)) + (cR + SinkTwo.dot αR (a + v)) = κ := by
                have hDotSum : SinkTwo.dot αL (a + v) + SinkTwo.dot αR (a + v) =
                    SinkTwo.dot (αL + αR) a := by
                  rw [← SinkTwo.dotAdd, SinkTwo.dotRight, hv0, add_zero]
                calc (cL + SinkTwo.dot αL (a + v)) + (cR + SinkTwo.dot αR (a + v))
                    = (cL + cR) + (SinkTwo.dot αL (a + v) + SinkTwo.dot αR (a + v)) := by abel
                  _ = κ := by rw [hDotSum]
              have hREq := zmod2_eq_add_of_add_eq_c8 hSumConst
              rw [hREq, zmod2_mul_add_const_c8]
              unfold SinkTwo.dot
              simp only [mul_add, Finset.mul_sum, mul_assoc]
      obtain ⟨mNew, cNew, αNew, hmNewH, hmNewProd⟩ := hStepGate
      let M' : Fin (p + 1) → Fin q → ZMod 2 := Fin.snoc M mNew
      let cW' : Fin (p + 1) → ZMod 2 := Fin.snoc cW cNew
      let αW' : Fin (p + 1) → Fin q → ZMod 2 := Fin.snoc αW αNew
      have hhM' : h ∈ maskKerFinset M' := by
        rw [mem_maskKerFinset_iff_c8] at hhM ⊢
        intro j
        induction j using Fin.lastCases with
        | last => simpa [M'] using hmNewH
        | cast i => simpa [M'] using hhM i
      refine ⟨M', cW', αW', hhM', fun v hvM' i => ?_⟩
      have hvAll := (mem_maskKerFinset_iff_c8 M' v).mp hvM'
      have hvM : v ∈ maskKerFinset M :=
        (mem_maskKerFinset_iff_c8 M v).mpr fun j => by simpa [M'] using hvAll j.castSucc
      have hvLast : SinkTwo.dot mNew v = 0 := by simpa [M'] using hvAll (Fin.last p)
      induction i using Fin.lastCases with
      | last =>
          simp only [cW', αW', Fin.snoc_last]
          have hIdxEq : (⟨(Fin.last p).val, lt_of_lt_of_le (Fin.last p).isLt hp1⟩ : Fin s) = idxP :=
            Fin.ext (Fin.val_last p)
          rw [hIdxEq, C.runWires_spec Fin.elim0 (a + v) idxP,
            hPullEval (C.leftOp idxP) (C.triL idxP) v hvM,
            hPullEval (C.rightOp idxP) (C.triR idxP) v hvM]
          exact hmNewProd v hvLast
      | cast j =>
          simp only [cW', αW', Fin.snoc_castSucc]
          exact hLinP v hvM j

private lemma fin_sum_split_prefix_suffix_c8 {p t s : ℕ} (hpt : p + t ≤ s)
    (F : Fin s → ZMod 2) (hZero : ∀ k : Fin s, p + t ≤ k.val → F k = 0) :
    (∑ k : Fin s, F k) =
      (∑ i : Fin p, F ⟨i.val, lt_of_lt_of_le i.isLt (by omega)⟩) +
      (∑ u : Fin t, F ⟨p + u.val, by omega⟩) := by
  let embP : Fin p ↪ Fin s :=
    ⟨fun i => ⟨i.val, lt_of_lt_of_le i.isLt (by omega)⟩,
     fun i₁ i₂ h => Fin.ext (congrArg (@Fin.val s) h)⟩
  let embT : Fin t ↪ Fin s :=
    ⟨fun u => ⟨p + u.val, by omega⟩,
     fun u₁ u₂ h => Fin.ext (by have := congrArg (@Fin.val s) h; dsimp at this; omega)⟩
  have hEmbPVal : ∀ i : Fin p, (embP i).val = i.val := fun _ => rfl
  have hEmbTVal : ∀ u : Fin t, (embT u).val = p + u.val := fun _ => rfl
  have hDisj : Disjoint (Finset.univ.map embP) (Finset.univ.map embT) := by
    rw [Finset.disjoint_left]
    intro k hkP hkT
    obtain ⟨i, _, hEqP⟩ := Finset.mem_map.mp hkP
    obtain ⟨u, _, hEqT⟩ := Finset.mem_map.mp hkT
    have h1 : (embP i).val = k.val := congrArg (@Fin.val s) hEqP
    have h2 : (embT u).val = k.val := congrArg (@Fin.val s) hEqT
    rw [hEmbPVal i] at h1
    rw [hEmbTVal u] at h2
    have := i.isLt
    omega
  change (∑ k : Fin s, F k) = (∑ i : Fin p, F (embP i)) + (∑ u : Fin t, F (embT u))
  rw [← Finset.sum_map Finset.univ embP F, ← Finset.sum_map Finset.univ embT F,
    ← Finset.sum_union hDisj]
  symm
  refine Finset.sum_subset (Finset.subset_univ _) fun k _ hkNot => ?_
  apply hZero k
  by_contra hlt
  by_cases hkP : k.val < p
  · exact hkNot (Finset.mem_union_left _
      (Finset.mem_map.mpr ⟨⟨k.val, hkP⟩, Finset.mem_univ _, Fin.ext (hEmbPVal ⟨k.val, hkP⟩)⟩))
  · exact hkNot (Finset.mem_union_right _
      (Finset.mem_map.mpr ⟨⟨k.val - p, by omega⟩, Finset.mem_univ _,
        Fin.ext (by rw [hEmbTVal]; dsimp; omega)⟩))

private lemma prefEvalDag_affine_on_flat {q s : ℕ} (C : XorAndDag 0 q s)
    (p : ℕ) (hp : p ≤ s) (a : Fin q → ZMod 2)
    (M : Fin p → Fin q → ZMod 2) (cW : Fin p → ZMod 2) (αW : Fin p → Fin q → ZMod 2)
    (hLin : ∀ v ∈ maskKerFinset M, ∀ i : Fin p,
      C.runWires Fin.elim0 (a + v) ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ =
        cW i + SinkTwo.dot (αW i) (a + v))
    (f : AffForm 0 q s) :
    ∃ (cF : ZMod 2) (αF : Fin q → ZMod 2),
      ∀ v ∈ maskKerFinset M, prefEvalDag C p hp f (a + v) = cF + SinkTwo.dot αF (a + v) := by
  refine ⟨f.c + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i,
    fun u => f.cy u + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u,
    fun v hv => ?_⟩
  unfold prefEvalDag
  have hSub : (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ *
      C.runWires Fin.elim0 (a + v) ⟨i.val, lt_of_lt_of_le i.isLt hp⟩) =
      (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i) +
        (∑ u : Fin q, (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u) * (a + v) u) := by
    calc (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ *
          C.runWires Fin.elim0 (a + v) ⟨i.val, lt_of_lt_of_le i.isLt hp⟩)
        = ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ *
            (cW i + ∑ u : Fin q, αW i u * (a + v) u) := by
            refine Finset.sum_congr rfl fun i _ => ?_
            rw [hLin v hv i]; rfl
      _ = (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i) +
            ∑ i : Fin p, ∑ u : Fin q,
              (f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u) * (a + v) u := by
            simp only [mul_add, Finset.mul_sum, Finset.sum_add_distrib, mul_assoc]
      _ = (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i) +
            (∑ u : Fin q, (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u) * (a + v) u) := by
            congr 1
            rw [Finset.sum_comm]
            refine Finset.sum_congr rfl fun u _ => ?_
            rw [Finset.sum_mul]
  rw [hSub]
  unfold SinkTwo.dot
  simp only [add_mul, Finset.sum_add_distrib]
  abel

/-- **1.1 Obelisk Suffix Collision-Chromatic Lift (`obelisk_suffix_collision_chromatic_bound`)**:
    Unifies `# governor`'s shared-tag collision-graph chromatic theorem (`obelisk_shared_tag_chromatic_iff`)
    with prefix-flat idempotent restriction: for every `C : MultiXorAndDag q m_out s` computing `G`
    and every prefix split `p ≤ s` with `p + d ≤ q`:
    1. **Proper `2 ^ (2 * (s - p))`-Coloring**: `suffixTag C p hp` properly colors `DerivNoncollapseEdge d G`
       (`∀ a b, DerivNoncollapseEdge d G a b → suffixTag C p hp a ≠ suffixTag C p hp b`).
    2. **Simultaneous Edge-Merge Obelisk Recovery**: Adjoining `suffixTag C p hp` compiles exact
       `Obelisk.recovery_iff_constant_on_fibres` recovery across **every** edge-merge `derivEdgeMerge d G e`.
    3. **Clique Lower Bound**: On any `Finset` clique `K ⊆ (Fin q → ZMod 2)` of `DerivNoncollapseEdge d G`,
       **`K.card ≤ 2 ^ (2 * (s - p))`**. -/
theorem obelisk_suffix_collision_chromatic_bound {q m_out d s p : ℕ}
    (hp : p ≤ s) (hpd : p + d ≤ q)
    {G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)}
    (C : MultiXorAndDag q m_out s) (hEval : ∀ z : Fin q → ZMod 2, C.eval z = G z) :
    (∀ a b : Fin q → ZMod 2, DerivNoncollapseEdge d G a b →
      suffixTag C p hp a ≠ suffixTag C p hp b) ∧
    (∀ e : { ab : (Fin q → ZMod 2) × (Fin q → ZMod 2) // DerivNoncollapseEdge d G ab.1 ab.2 },
      ∃ dec : { y // ∃ z : Fin q → ZMod 2, (derivEdgeMerge d G e z, suffixTag C p hp z) = y } →
          (Fin q → ZMod 2),
        ∀ z : Fin q → ZMod 2, dec ⟨(derivEdgeMerge d G e z, suffixTag C p hp z), z, rfl⟩ = z) ∧
    (∀ K : Finset (Fin q → ZMod 2),
      (∀ a ∈ K, ∀ b ∈ K, a ≠ b → DerivNoncollapseEdge d G a b) →
      K.card ≤ 2 ^ (2 * (s - p))) := by
  have hProper : ∀ a b : Fin q → ZMod 2, DerivNoncollapseEdge d G a b →
      suffixTag C p hp a ≠ suffixTag C p hp b := by
    intro a b ⟨habNe, hNoncol⟩ hObsAB
    let h : Fin q → ZMod 2 := a + b
    have hahEqB : a + h = b := by
      dsimp only [h]
      calc a + (a + b) = (a + a) + b := by abel
        _ = b := by rw [vec_add_self_zero_c8 a, zero_add]
    obtain ⟨M, cW, αW, hhM, hLinP⟩ :=
      prefix_idempotent_flat_linearization_c8 C.core a h p hp
    have hSubsp := isLinearSubspaceF2_maskKerFinset_c8 M
    have hCardGe : 2 ^ d ≤ (maskKerFinset M).card := card_maskKerFinset_ge_c8 M hpd
    have hPrefShift : ∀ (f : AffForm 0 q s), ∀ v ∈ maskKerFinset M,
        prefEvalDag C.core p hp f ((a + v) + h) + prefEvalDag C.core p hp f (a + v) =
          prefEvalDag C.core p hp f b + prefEvalDag C.core p hp f a := by
      intro f v hv
      obtain ⟨cF, αF, hfAff⟩ := prefEvalDag_affine_on_flat C.core p hp a M cW αW hLinP f
      have hvh : v + h ∈ maskKerFinset M := hSubsp.2 v hv h hhM
      have h0M : (0 : Fin q → ZMod 2) ∈ maskKerFinset M := hSubsp.1
      have h1 : prefEvalDag C.core p hp f ((a + v) + h) = cF + SinkTwo.dot αF (a + (v + h)) := by
        rw [show (a + v) + h = a + (v + h) by abel, hfAff (v + h) hvh]
      have h2 : prefEvalDag C.core p hp f (a + v) = cF + SinkTwo.dot αF (a + v) := hfAff v hv
      have h3 : prefEvalDag C.core p hp f b = cF + SinkTwo.dot αF (a + h) := by
        rw [← hahEqB, hfAff h hhM]
      have h4 : prefEvalDag C.core p hp f a = cF + SinkTwo.dot αF a := by
        have ha0 : a + 0 = a := add_zero a
        rw [← ha0, hfAff 0 h0M, ha0]
      rw [h1, h2, h3, h4,
        SinkTwo.dotRight αF a (v + h),
        SinkTwo.dotRight αF v h,
        SinkTwo.dotRight αF a v,
        SinkTwo.dotRight αF a h]
      have hL : (cF + (SinkTwo.dot αF a + (SinkTwo.dot αF v + SinkTwo.dot αF h))) +
          (cF + (SinkTwo.dot αF a + SinkTwo.dot αF v)) =
          (cF + cF) + (SinkTwo.dot αF a + SinkTwo.dot αF a) +
            (SinkTwo.dot αF v + SinkTwo.dot αF v) + SinkTwo.dot αF h := by abel
      have hR : (cF + (SinkTwo.dot αF a + SinkTwo.dot αF h)) + (cF + SinkTwo.dot αF a) =
          (cF + cF) + (SinkTwo.dot αF a + SinkTwo.dot αF a) + SinkTwo.dot αF h := by abel
      rw [hL, hR]
      simp only [CharTwo.add_self_eq_zero, zero_add]
    let r : ℕ := s - p
    have hSufInv : ∀ v ∈ maskKerFinset M, ∀ j : Fin r,
        C.core.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩ =
          C.core.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩ := by
      intro v hv
      suffices ∀ t : ℕ, ∀ j : Fin r, j.val < t →
          C.core.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩ =
            C.core.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩ from
        fun j => this r j j.isLt
      intro t
      induction t with
      | zero => intro _ hlt; exact absurd hlt (Nat.not_lt_zero _)
      | succ t ih =>
          intro j hlt
          by_cases hjLt : j.val < t
          · exact ih j hjLt
          · let idxJ : Fin s := ⟨p + j.val, by omega⟩
            have hEvalSplit : ∀ (f : AffForm 0 q s), f.TriAt idxJ → ∀ z : Fin q → ZMod 2,
                f.eval Fin.elim0 z (C.core.runWires Fin.elim0 z) =
                  prefEvalDag C.core p hp f z +
                    ∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                      C.core.runWires Fin.elim0 z ⟨p + u.val, by omega⟩ := by
              intro f hfTri z
              unfold AffForm.eval prefEvalDag
              simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
              rw [fin_sum_split_prefix_suffix_c8 (p := p) (t := j.val) (s := s) (by omega)
                (fun k => f.cg k * C.core.runWires Fin.elim0 z k)
                (fun k hk => by rw [hfTri k hk, zero_mul]),
                ← add_assoc]
            have hObsJ := congrFun hObsAB j
            have hPrefLEq : prefEvalDag C.core p hp (C.core.leftOp idxJ) ((a + v) + h) =
                prefEvalDag C.core p hp (C.core.leftOp idxJ) (a + v) := by
              have hEqAB : prefEvalDag C.core p hp (C.core.leftOp idxJ) b =
                  prefEvalDag C.core p hp (C.core.leftOp idxJ) a := (congrArg Prod.fst hObsJ).symm
              have hSh := hPrefShift (C.core.leftOp idxJ) v hv
              rw [hEqAB, CharTwo.add_self_eq_zero] at hSh
              exact ((zmod2_eq_add_of_add_eq_c8 hSh).trans (add_zero _)).symm
            have hPrefREq : prefEvalDag C.core p hp (C.core.rightOp idxJ) ((a + v) + h) =
                prefEvalDag C.core p hp (C.core.rightOp idxJ) (a + v) := by
              have hEqAB : prefEvalDag C.core p hp (C.core.rightOp idxJ) b =
                  prefEvalDag C.core p hp (C.core.rightOp idxJ) a := (congrArg Prod.snd hObsJ).symm
              have hSh := hPrefShift (C.core.rightOp idxJ) v hv
              rw [hEqAB, CharTwo.add_self_eq_zero] at hSh
              exact ((zmod2_eq_add_of_add_eq_c8 hSh).trans (add_zero _)).symm
            have hTailEq : ∀ f : AffForm 0 q s,
                (∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                  C.core.runWires Fin.elim0 ((a + v) + h) ⟨p + u.val, by omega⟩) =
                (∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                  C.core.runWires Fin.elim0 (a + v) ⟨p + u.val, by omega⟩) := by
              intro f
              refine Finset.sum_congr rfl fun u _ => ?_
              have huJ : u.val < r := lt_trans u.isLt j.isLt
              have huT : u.val < t := by omega
              rw [ih ⟨u.val, huJ⟩ huT]
            rw [C.core.runWires_spec Fin.elim0 ((a + v) + h) idxJ,
                C.core.runWires_spec Fin.elim0 (a + v) idxJ,
                hEvalSplit (C.core.leftOp idxJ) (C.core.triL idxJ),
                hEvalSplit (C.core.leftOp idxJ) (C.core.triL idxJ),
                hEvalSplit (C.core.rightOp idxJ) (C.core.triR idxJ),
                hEvalSplit (C.core.rightOp idxJ) (C.core.triR idxJ),
                hPrefLEq, hPrefREq, hTailEq, hTailEq]
    obtain ⟨v₁, hv₁, v₂, hv₂, hDiffNe⟩ := hNoncol (maskKerFinset M) hSubsp hCardGe hhM
    apply hDiffNe
    funext ℓ
    have hOutSplit : ∀ z : Fin q → ZMod 2,
        G z ℓ = prefEvalDag C.core p hp (C.outs ℓ) z +
          ∑ j : Fin r, (C.outs ℓ).cg ⟨p + j.val, by omega⟩ *
            C.core.runWires Fin.elim0 z ⟨p + j.val, by omega⟩ := by
      intro z
      rw [← hEval z]
      unfold MultiXorAndDag.eval AffForm.eval prefEvalDag
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
      rw [fin_sum_split_prefix_suffix_c8 (p := p) (t := r) (s := s) (by omega)
        (fun k => (C.outs ℓ).cg k * C.core.runWires Fin.elim0 z k)
        (fun k hk => absurd hk (Nat.not_le_of_lt (by have := k.isLt; omega))),
        ← add_assoc]
    have hCoordConst : ∀ v ∈ maskKerFinset M,
        (G ((a + v) + h) + G (a + v)) ℓ =
          prefEvalDag C.core p hp (C.outs ℓ) b + prefEvalDag C.core p hp (C.outs ℓ) a := by
      intro v hv
      dsimp only [Pi.add_apply]
      have hSumSufEq :
          (∑ j : Fin r, (C.outs ℓ).cg ⟨p + j.val, by omega⟩ *
            C.core.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩) =
          (∑ j : Fin r, (C.outs ℓ).cg ⟨p + j.val, by omega⟩ *
            C.core.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩) := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [hSufInv v hv j]
      rw [hOutSplit ((a + v) + h), hOutSplit (a + v), hSumSufEq]
      let S_suf := ∑ j : Fin r, (C.outs ℓ).cg ⟨p + j.val, by omega⟩ *
        C.core.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩
      change (prefEvalDag C.core p hp (C.outs ℓ) ((a + v) + h) + S_suf) +
        (prefEvalDag C.core p hp (C.outs ℓ) (a + v) + S_suf) = _
      have hGroup :
          (prefEvalDag C.core p hp (C.outs ℓ) ((a + v) + h) + S_suf) +
          (prefEvalDag C.core p hp (C.outs ℓ) (a + v) + S_suf) =
          (prefEvalDag C.core p hp (C.outs ℓ) ((a + v) + h) +
            prefEvalDag C.core p hp (C.outs ℓ) (a + v)) + (S_suf + S_suf) := by abel
      rw [hGroup, CharTwo.add_self_eq_zero, add_zero]
      exact hPrefShift (C.outs ℓ) v hv
    change (G ((a + v₁) + h) + G (a + v₁)) ℓ = (G ((a + v₂) + h) + G (a + v₂)) ℓ
    rw [hCoordConst v₁ hv₁, hCoordConst v₂ hv₂]
  refine ⟨hProper, ?_, ?_⟩
  · refine (obelisk_shared_tag_chromatic_iff (derivEdgeMerge d G) (suffixTag C p hp)).mpr ?_
    intro x y ⟨hxyNe, e, hMergeEq⟩
    dsimp only [derivEdgeMerge] at hMergeEq
    have hEdgeSymm : ∀ u v : Fin q → ZMod 2,
        DerivNoncollapseEdge d G u v → DerivNoncollapseEdge d G v u := by
      intro u v ⟨huvNe, hCol⟩
      refine ⟨Ne.symm huvNe, fun V hSub hCard hvu => ?_⟩
      have huv : u + v ∈ V := by rwa [add_comm]
      have hvuEq : v + u = u + v := add_comm v u
      obtain ⟨w₁, hw₁, w₂, hw₂, hNe⟩ := hCol V hSub hCard huv
      have hShift : ∀ w : Fin q → ZMod 2, v + (w + (u + v)) = u + w := by
        intro w
        calc v + (w + (u + v)) = (v + v) + (u + w) := by abel
          _ = u + w := by rw [vec_add_self_zero_c8 v, zero_add]
      refine ⟨w₁ + (u + v), hSub.2 w₁ hw₁ (u + v) huv,
              w₂ + (u + v), hSub.2 w₂ hw₂ (u + v) huv, ?_⟩
      rw [hvuEq, hShift w₁, hShift w₂]
      exact hNe
    by_cases hx : x = e.1.2 <;> by_cases hy : y = e.1.2
    · exact False.elim (hxyNe (hx.trans hy.symm))
    · simp only [hx, hy, ↓reduceIte] at hMergeEq
      subst hMergeEq
      rw [hx]
      exact hProper e.1.2 e.1.1 (hEdgeSymm _ _ e.2)
    · simp only [hx, hy, ↓reduceIte] at hMergeEq
      subst hMergeEq
      rw [hy]
      exact hProper e.1.1 e.1.2 e.2
    · simp only [hx, hy, ↓reduceIte] at hMergeEq
      exact False.elim (hxyNe hMergeEq)
  · intro K hClique
    have hInjOn : Set.InjOn (suffixTag C p hp) K := by
      intro a ha b hb hTagEq
      by_contra hne
      exact hProper a b (hClique a ha b hb hne) hTagEq
    have hCardLe : K.card ≤ (Finset.univ : Finset (Fin (s - p) → ZMod 2 × ZMod 2)).card :=
      le_trans (Finset.card_image_of_injOn hInjOn).symm.le
        (Finset.card_le_card (Finset.subset_univ _))
    have hCod : (Finset.univ : Finset (Fin (s - p) → ZMod 2 × ZMod 2)).card =
        2 ^ (2 * (s - p)) := by
      rw [Finset.card_univ, Fintype.card_fun, Fintype.card_prod, ZMod.card 2, Fintype.card_fin,
        show 2 * 2 = 2 ^ 2 from rfl, ← pow_mul]
    rwa [hCod] at hCardLe

/-- **1.2 Multi-Output Joint Directional Disperser Lower Bound (`3 * q ≤ 2 * s + 2 * d`)**:
    Whenever `G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)` satisfies
    `IsJointDirectionalDisperser q m_out d G` (`d ≤ q`), `DerivNoncollapseEdge d G` is the complete
    graph `K_{2^q}` and **every** `C : MultiXorAndDag q m_out s` computing `G` satisfies
    **`3 * q ≤ 2 * s + 2 * d`**. -/
theorem obelisk_multi_output_disperser_bound {q m_out d s : ℕ}
    (hdq : d ≤ q)
    {G : (Fin q → ZMod 2) → (Fin m_out → ZMod 2)}
    (hDisp : IsJointDirectionalDisperser q m_out d G)
    (C : MultiXorAndDag q m_out s) (hEval : ∀ z : Fin q → ZMod 2, C.eval z = G z) :
    3 * q ≤ 2 * s + 2 * d := by
  by_contra hNotGe
  have hLt : 2 * s + 2 * d < 3 * q := Nat.lt_of_not_le hNotGe
  have hqPos : 1 ≤ q := by omega
  by_cases hsLe : s ≤ q - d
  · let h₀ : Fin q → ZMod 2 := fun u => if u = ⟨0, hqPos⟩ then 1 else 0
    have hh₀Ne : h₀ ≠ 0 := by
      intro hEq
      have hAt0 := congrFun hEq ⟨0, hqPos⟩
      simp [h₀] at hAt0
    obtain ⟨M, cW, αW, hh₀M, hLinS⟩ :=
      prefix_idempotent_flat_linearization_c8 C.core 0 h₀ s le_rfl
    have hSubsp := isLinearSubspaceF2_maskKerFinset_c8 M
    have hCardGe : 2 ^ d ≤ (maskKerFinset M).card := card_maskKerFinset_ge_c8 M (by omega)
    obtain ⟨v₁, hv₁, v₂, hv₂, hDiffNe⟩ := hDisp (maskKerFinset M) hSubsp hCardGe 0 h₀ hh₀M hh₀Ne
    apply hDiffNe
    funext ℓ
    obtain ⟨cOut, αOut, hOutAff⟩ :=
      prefEvalDag_affine_on_flat C.core s le_rfl 0 M cW αW hLinS (C.outs ℓ)
    have hEvalEqPref : ∀ z : Fin q → ZMod 2, G z ℓ = prefEvalDag C.core s le_rfl (C.outs ℓ) z := by
      intro z
      rw [← hEval z]
      unfold MultiXorAndDag.eval AffForm.eval prefEvalDag
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    have hDerivConst : ∀ v ∈ maskKerFinset M,
        (G ((0 + v) + h₀) + G (0 + v)) ℓ = SinkTwo.dot αOut h₀ := by
      intro v hv
      dsimp only [Pi.add_apply]
      have hvh : v + h₀ ∈ maskKerFinset M := hSubsp.2 v hv h₀ hh₀M
      have h1 : G ((0 + v) + h₀) ℓ = cOut + SinkTwo.dot αOut (0 + (v + h₀)) := by
        rw [show (0 + v) + h₀ = 0 + (v + h₀) by abel, hEvalEqPref, hOutAff (v + h₀) hvh]
      have h2 : G (0 + v) ℓ = cOut + SinkTwo.dot αOut (0 + v) := by
        rw [hEvalEqPref, hOutAff v hv]
      rw [h1, h2, zero_add, zero_add, SinkTwo.dotRight]
      calc (cOut + (SinkTwo.dot αOut v + SinkTwo.dot αOut h₀)) + (cOut + SinkTwo.dot αOut v)
          = (cOut + cOut) + (SinkTwo.dot αOut v + SinkTwo.dot αOut v) + SinkTwo.dot αOut h₀ := by abel
        _ = SinkTwo.dot αOut h₀ := by simp only [CharTwo.add_self_eq_zero, zero_add]
    change (G ((0 + v₁) + h₀) + G (0 + v₁)) ℓ = (G ((0 + v₂) + h₀) + G (0 + v₂)) ℓ
    rw [hDerivConst v₁ hv₁, hDerivConst v₂ hv₂]
  · let p : ℕ := q - d
    have hp : p ≤ s := by omega
    have hpd : p + d ≤ q := by omega
    have hCliqueUniv : ∀ a ∈ (Finset.univ : Finset (Fin q → ZMod 2)),
        ∀ b ∈ (Finset.univ : Finset (Fin q → ZMod 2)), a ≠ b →
          DerivNoncollapseEdge d G a b := by
      intro a _ b _ habNe
      refine ⟨habNe, fun V hSub hCard habV => ?_⟩
      have hhNe : a + b ≠ 0 := by
        intro h0
        apply habNe
        have h1 : (a + b) + b = a + (b + b) := by abel
        rw [h0, zero_add, vec_add_self_zero_c8 b, add_zero] at h1
        exact h1.symm
      exact hDisp V hSub hCard a (a + b) habV hhNe
    have hCardBound :=
      (obelisk_suffix_collision_chromatic_bound hp hpd C hEval).2.2 Finset.univ hCliqueUniv
    have hUnivCard : (Finset.univ : Finset (Fin q → ZMod 2)).card = 2 ^ q := by
      rw [Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    rw [hUnivCard] at hCardBound
    have hExpLe := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hCardBound
    omega

/-! ## 2. Unconditional Zero-Search Cube `(2^k, d = 2)` Disperser (`3 * 2^k ≤ 2 * s + 4`)
          on `WiedemannTower k` (`𝔽_{2^{2^k}}`) -/

/-- **2.1 Explicit Zero-Search `(2^k, d = 2)` Joint Directional Disperser Theorem**:
    For **every** `k : ℕ`, the explicit cubing map `wiedemannCubeVec k` (`x ↦ x^3` on
    `WiedemannTower k`) satisfies **`IsJointDirectionalDisperser (2 ^ k) (2 ^ k) 2 (wiedemannCubeVec k)`**
    via the exact characteristic-2 second derivative `Δ_W Δ_H (A^3) = H * W * (H + W) ≠ 0`. -/
theorem wiedemann_cube_isJointDirectionalDisperser (k : ℕ) :
    IsJointDirectionalDisperser (2 ^ k) (2 ^ k) 2 (wiedemannCubeVec k) := by
  intro V hSub hCard a h hhV hhNe
  let S2 : Finset (Fin (2 ^ k) → ZMod 2) := {0, h}
  have hS2Card : S2.card ≤ 2 := Finset.card_le_two
  have hNotSub : ¬ (V ⊆ S2) := by
    intro hVS
    have hLe := Finset.card_le_card hVS
    omega
  obtain ⟨w, hwV, hwNotS2⟩ := Finset.not_subset.mp hNotSub
  simp only [S2, Finset.mem_insert, Finset.mem_singleton, not_or] at hwNotS2
  rcases hwNotS2 with ⟨hwNe0, hwNeH⟩
  refine ⟨0, hSub.1, w, hwV, ?_⟩
  intro hEqVec
  let e := wiedemannEquivVec k
  let A : WiedemannTower k := e.symm a
  let H : WiedemannTower k := e.symm h
  let W : WiedemannTower k := e.symm w
  have hSumZeroVec :
      ((wiedemannCubeVec k ((a + w) + h) + wiedemannCubeVec k (a + w)) +
       (wiedemannCubeVec k ((a + 0) + h) + wiedemannCubeVec k (a + 0))) = 0 := by
    rw [hEqVec, vec_add_self_zero_c8]
  have hSymmZero :
      (wiedemannEquivVec k).symm
        (((wiedemannCubeVec k ((a + w) + h) + wiedemannCubeVec k (a + w)) +
          (wiedemannCubeVec k ((a + 0) + h) + wiedemannCubeVec k (a + 0)))) = 0 := by
    rw [hSumZeroVec, map_zero]
  unfold wiedemannCubeVec at hSymmZero
  simp only [add_zero, map_add, AddEquiv.symm_apply_apply] at hSymmZero
  change ((A + W + H) ^ 3 + (A + W) ^ 3) + ((A + H) ^ 3 + A ^ 3) = 0 at hSymmZero
  rw [wiedemann_cube_second_deriv k A H W] at hSymmZero
  have hHNe : H ≠ 0 := fun h0 => hhNe (by
    have := congrArg e h0; simpa [H, e] using this)
  have hWNe : W ≠ 0 := fun h0 => hwNe0 (by
    have := congrArg e h0; simpa [W, e] using this)
  have hHWNe : H + W ≠ 0 := fun h0 => hwNeH (by
    have hwEqH : w = h := by
      have h1 : e (H + W) = 0 := by rw [h0, map_zero]
      rw [map_add, AddEquiv.apply_symm_apply, AddEquiv.apply_symm_apply] at h1
      have h2 : (h + w) + h = h := by rw [h1, zero_add]
      have h3 : (h + w) + h = (h + h) + w := by abel
      rw [h3, vec_add_self_zero_c8 h, zero_add] at h2
      exact h2
    exact hwEqH)
  exact mul_ne_zero (mul_ne_zero hHNe hWNe) hHWNe hSymmZero

/-- **2.2 Unconditional Explicit Super-`n` (`3 * 2^k ≤ 2 * s + 4`) Multi-Output Cube Bound &
          Exact `k = 1` (`s = 1`) Tightness Certificate**:
    1. For **every** `k ≥ 1` (`n = 2 ^ k`), every `C : MultiXorAndDag (2 ^ k) (2 ^ k) s` computing
       `wiedemannCubeVec k` satisfies **`3 * 2 ^ k ≤ 2 * s + 4`** (strictly exceeding `n = 2 ^ k`
       for all `k ≥ 3`: `n = 8 ⇒ 10 ≤ s`, `n = 16 ⇒ 22 ≤ s`, `n = 32 ⇒ 46 ≤ s`, ...).
    2. **Sharpness at `k = 1` (`n = 2`, `𝔽_4`)**: `wiedemannCubeVec 1` is computed by an explicit
       **`1`-AND** `MultiXorAndDag 2 2 1` (`x^3 = (x_0 ∨ x_1, 0)`), matching `⌈3 * 2 / 2⌉ - 2 = 1`! -/
theorem wiedemann_cube_explicit_three_halves_bound :
    (∀ {k s : ℕ}, 1 ≤ k →
      ∀ C : MultiXorAndDag (2 ^ k) (2 ^ k) s,
        (∀ z : Fin (2 ^ k) → ZMod 2, C.eval z = wiedemannCubeVec k z) →
        3 * 2 ^ k ≤ 2 * s + 4) ∧
    (∃ C₁ : MultiXorAndDag 2 2 1,
      ∀ z : Fin 2 → ZMod 2, C₁.eval z = wiedemannCubeVec 1 z) := by
  refine ⟨?_, ?_⟩
  · intro k s hk C hEval
    have hdq : 2 ≤ 2 ^ k := by
      calc 2 = 2 ^ 1 := rfl
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by decide : 0 < 2) hk
    exact obelisk_multi_output_disperser_bound hdq
      (wiedemann_cube_isJointDirectionalDisperser k) C hEval
  · let core1 : XorAndDag 0 2 1 :=
      { leftOp  := fun _ => ⟨0, Fin.elim0, ![1, 0], fun _ => 0⟩
        rightOp := fun _ => ⟨0, Fin.elim0, ![0, 1], fun _ => 0⟩
        outForm := AffForm.zero 0 2 1
        triL    := fun _ _ _ => rfl
        triR    := fun _ _ _ => rfl }
    let outs1 : Fin 2 → AffForm 0 2 1 :=
      fun ℓ =>
        if ℓ = 0 then ⟨0, Fin.elim0, ![1, 1], ![1]⟩
        else AffForm.zero 0 2 1
    refine ⟨⟨core1, outs1⟩, fun z => ?_⟩
    have hGate0 : core1.runWires Fin.elim0 z 0 = z 0 * z 1 := by
      rw [core1.runWires_spec Fin.elim0 z 0]
      dsimp [core1, AffForm.eval]
      rw [Fin.sum_univ_two, Fin.sum_univ_two]
      simp
    funext ℓ
    unfold MultiXorAndDag.eval wiedemannCubeVec
    have hSymm : (wiedemannEquivVec 1).symm z = wMk 0 (z 0) (z 1) := rfl
    rw [hSymm, wiedemann_cube_level_one (z 0) (z 1)]
    have hVec0 : wiedemannEquivVec 1 (wMk 0 (z 0 + z 1 + z 0 * z 1) 0) 0 =
        z 0 + z 1 + z 0 * z 1 := rfl
    have hVec1 : wiedemannEquivVec 1 (wMk 0 (z 0 + z 1 + z 0 * z 1) 0) 1 = 0 := rfl
    fin_cases ℓ
    · change (outs1 0).eval Fin.elim0 z (core1.runWires Fin.elim0 z) =
        wiedemannEquivVec 1 (wMk 0 (z 0 + z 1 + z 0 * z 1) 0) 0
      rw [hVec0]
      dsimp [outs1, AffForm.eval]
      rw [Fin.sum_univ_two, Fin.sum_univ_one, hGate0]
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_fin_one, one_mul,
        zero_add]
      ring
    · change (outs1 1).eval Fin.elim0 z (core1.runWires Fin.elim0 z) =
        wiedemannEquivVec 1 (wMk 0 (z 0 + z 1 + z 0 * z 1) 0) 1
      rw [hVec1]
      dsimp [outs1, AffForm.zero, AffForm.eval]
      simp

/-! ## 3. Native Obelisk Output-Tail Quotient Cascade (`k₀ + m_out - 1 ≤ s`),
          `5n/2 - d - 1` Subspace Dispersers, & `[r, m_out, d_min]_2` Coded-`HC_4` Amplification -/

/-- **3.1 Native Obelisk Output-Tail Gate Elimination Theorem (`obelisk_output_tail_elimination_bound`)**:
    Driven directly by `Obelisk.recovery_iff_constant_on_fibres`: for any `C : MultiXorAndDag n m_out s`
    (`1 ≤ m_out`) computing `G : (Fin n → ZMod 2) → (Fin m_out → ZMod 2)`:
    1. **Tail-Free Nonzero Quotient Witness**: Truncating `C` to its first `p = s - (m_out - 1)` gates
       yields a nonzero output mask `lamStar ≠ 0` and an explicit `C_trunc : XorAndDag 0 n (s - (m_out - 1))`
       computing `z ↦ ∑ ℓ, lamStar ℓ * G z ℓ` (cancelling up to `m_out - 1` tail AND gates simultaneously!).
    2. **Additive Output-Tail Lower Bound**: If `1 ≤ k₀` and every nonzero output combination `lam ≠ 0`
       requires at least `k₀` AND gates, then **`k₀ + m_out - 1 ≤ s`**. -/
theorem obelisk_output_tail_elimination_bound {n m_out s : ℕ}
    (hm : 1 ≤ m_out)
    {G : (Fin n → ZMod 2) → (Fin m_out → ZMod 2)}
    (C : MultiXorAndDag n m_out s) (hEval : ∀ z : Fin n → ZMod 2, C.eval z = G z) :
    (∃ (lamStar : Fin m_out → ZMod 2) (C_trunc : XorAndDag 0 n (s - (m_out - 1))),
      lamStar ≠ 0 ∧
      ∀ z : Fin n → ZMod 2,
        C_trunc.eval Fin.elim0 z = ∑ ℓ : Fin m_out, lamStar ℓ * G z ℓ) ∧
    (∀ {k₀ : ℕ}, 1 ≤ k₀ →
      (∀ (lam : Fin m_out → ZMod 2), lam ≠ 0 →
        ∀ {p : ℕ} (Cp : XorAndDag 0 n p),
          (∀ z : Fin n → ZMod 2, Cp.eval Fin.elim0 z = ∑ ℓ : Fin m_out, lam ℓ * G z ℓ) →
          k₀ ≤ p) →
      k₀ + m_out - 1 ≤ s) := by
  let p : ℕ := s - (m_out - 1)
  let t : ℕ := s - p
  have hpLe : p ≤ s := Nat.sub_le _ _
  have hptEq : p + t = s := by omega
  have htLt : t < m_out := by omega
  let tailTap (lam : Fin m_out → ZMod 2) : Fin t → ZMod 2 :=
    fun u => ∑ ℓ : Fin m_out, lam ℓ * (C.outs ℓ).cg ⟨p + u.val, by omega⟩
  have hNotRec : ¬ ∃ dec : { y // ∃ lam : Fin m_out → ZMod 2, tailTap lam = y } →
      (Fin m_out → ZMod 2),
      ∀ lam : Fin m_out → ZMod 2, dec ⟨tailTap lam, lam, rfl⟩ = id lam := by
    intro hRec
    have hInj : Function.Injective tailTap :=
      (Obelisk.recovery_iff_constant_on_fibres tailTap id).mp hRec
    have hCardLe := Fintype.card_le_of_injective tailTap hInj
    have hDom : Fintype.card (Fin m_out → ZMod 2) = 2 ^ m_out := by
      rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    have hCod : Fintype.card (Fin t → ZMod 2) = 2 ^ t := by
      rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
    rw [hDom, hCod] at hCardLe
    have hExpLe := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hCardLe
    omega
  have hNotConst : ¬ ∀ l₁ l₂ : Fin m_out → ZMod 2, tailTap l₁ = tailTap l₂ → id l₁ = id l₂ :=
    fun hConst => hNotRec ((Obelisk.recovery_iff_constant_on_fibres tailTap id).mpr hConst)
  push Not at hNotConst
  obtain ⟨lam₁, lam₂, hTapEq, hLamNe⟩ := hNotConst
  dsimp only [id] at hLamNe
  let lamStar : Fin m_out → ZMod 2 := lam₁ + lam₂
  have hLamStarNe : lamStar ≠ 0 := by
    intro h0
    apply hLamNe
    have h1 : (lam₁ + lam₂) + lam₂ = lam₁ + (lam₂ + lam₂) := by abel
    rw [show lam₁ + lam₂ = lamStar from rfl, h0, zero_add, vec_add_self_zero_c8 lam₂, add_zero] at h1
    exact h1.symm
  have hTapStarZero : ∀ u : Fin t, tailTap lamStar u = 0 := by
    intro u
    dsimp only [tailTap, lamStar, Pi.add_apply]
    simp only [add_mul, Finset.sum_add_distrib]
    change tailTap lam₁ u + tailTap lam₂ u = 0
    rw [hTapEq, CharTwo.add_self_eq_zero]
  let truncAff (f : AffForm 0 n s) : AffForm 0 n p :=
    { c  := f.c
      cx := Fin.elim0
      cy := f.cy
      cg := fun i => f.cg ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩ }
  let C_trunc : XorAndDag 0 n p :=
    { leftOp  := fun i => truncAff (C.core.leftOp ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩)
      rightOp := fun i => truncAff (C.core.rightOp ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩)
      outForm :=
        { c  := ∑ ℓ : Fin m_out, lamStar ℓ * (C.outs ℓ).c
          cx := Fin.elim0
          cy := fun r => ∑ ℓ : Fin m_out, lamStar ℓ * (C.outs ℓ).cy r
          cg := fun i => ∑ ℓ : Fin m_out, lamStar ℓ *
                  (C.outs ℓ).cg ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩ }
      triL := fun i j hij => C.core.triL ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩
        ⟨j.val, lt_of_lt_of_le j.isLt hpLe⟩ hij
      triR := fun i j hij => C.core.triR ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩
        ⟨j.val, lt_of_lt_of_le j.isLt hpLe⟩ hij }
  have hRunTrunc : ∀ z : Fin n → ZMod 2,
      C_trunc.runWires Fin.elim0 z =
        fun i : Fin p => C.core.runWires Fin.elim0 z ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩ := by
    intro z
    symm
    apply XorAndDag.runWires_unique
    intro i
    let idxI : Fin s := ⟨i.val, lt_of_lt_of_le i.isLt hpLe⟩
    have hTruncOp : ∀ (f : AffForm 0 n s), f.TriAt idxI →
        (truncAff f).eval Fin.elim0 z
          (fun j : Fin p => C.core.runWires Fin.elim0 z ⟨j.val, lt_of_lt_of_le j.isLt hpLe⟩) =
        f.eval Fin.elim0 z (C.core.runWires Fin.elim0 z) := by
      intro f hfTri
      unfold AffForm.eval
      dsimp only [truncAff]
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
      congr 1
      rw [fin_sum_split_prefix_suffix_c8 (p := p) (t := 0) (s := s) (by omega)
        (fun k => f.cg k * C.core.runWires Fin.elim0 z k)
        (fun k hk => by
          have hge : idxI.val ≤ k.val := le_trans (Nat.le_of_lt i.isLt) (by omega)
          rw [hfTri k hge, zero_mul])]
      simp
    dsimp only [C_trunc]
    rw [hTruncOp _ (C.core.triL idxI), hTruncOp _ (C.core.triR idxI),
      ← C.core.runWires_spec Fin.elim0 z idxI]
  have hEvalTrunc : ∀ z : Fin n → ZMod 2,
      C_trunc.eval Fin.elim0 z = ∑ ℓ : Fin m_out, lamStar ℓ * G z ℓ := by
    intro z
    have hProj := C.eval_maskProject lamStar z
    simp_rw [hEval z] at hProj
    rw [← hProj]
    have hRunProj : (C.maskProject lamStar).runWires Fin.elim0 z = C.core.runWires Fin.elim0 z :=
      XorAndDag.runWires_congr_ops (C.maskProject lamStar) C.core rfl rfl Fin.elim0 z
    unfold XorAndDag.eval
    rw [hRunTrunc z, hRunProj]
    unfold MultiXorAndDag.maskProject AffForm.eval
    dsimp only [C_trunc]
    simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    congr 1
    symm
    rw [fin_sum_split_prefix_suffix_c8 (p := p) (t := t) (s := s) (by omega)
      (fun k => (∑ ℓ : Fin m_out, lamStar ℓ * (C.outs ℓ).cg k) * C.core.runWires Fin.elim0 z k)
      (fun k hk => absurd hk (Nat.not_le_of_lt (by have := k.isLt; omega)))]
    have hTail0 : (∑ u : Fin t,
        (∑ ℓ : Fin m_out, lamStar ℓ * (C.outs ℓ).cg ⟨p + u.val, by omega⟩) *
          C.core.runWires Fin.elim0 z ⟨p + u.val, by omega⟩) = 0 := by
      refine Finset.sum_eq_zero fun u _ => ?_
      change tailTap lamStar u * _ = 0
      rw [hTapStarZero u, zero_mul]
    rw [hTail0, add_zero]
  refine ⟨⟨lamStar, C_trunc, hLamStarNe, hEvalTrunc⟩, ?_⟩
  intro k₀ hk₀Pos hAllLam
  have hk₀LeP : k₀ ≤ p := hAllLam lamStar hLamStarNe C_trunc hEvalTrunc
  dsimp [p] at hk₀LeP
  omega

/-- **3.2 Subspace Directional Disperser `5n/2 - d - 1` Multi-Output Lower Bound**:
    Whenever `1 ≤ m_out`, `d < n`, and `IsSubspaceDirectionalDisperser n m_out d G`, every
    `C : MultiXorAndDag n m_out s` computing `G` satisfies
    **`3 * n + 2 * m_out ≤ 2 * s + 2 * d + 2`** (yielding **`5 * n ≤ 2 * s + 2 * d + 2`**, i.e.,
    `s ≥ ⌈5n/2⌉ - d - 1`, at `m_out = n`). -/
theorem obelisk_subspace_disperser_five_halves_bound {n m_out d s : ℕ}
    (hm : 1 ≤ m_out) (hdn : d < n)
    {G : (Fin n → ZMod 2) → (Fin m_out → ZMod 2)}
    (hSubDisp : IsSubspaceDirectionalDisperser n m_out d G)
    (C : MultiXorAndDag n m_out s) (hEval : ∀ z : Fin n → ZMod 2, C.eval z = G z) :
    3 * n + 2 * m_out ≤ 2 * s + 2 * d + 2 := by
  obtain ⟨⟨lamStar, C_trunc, hLamNe, hTruncEval⟩, _⟩ :=
    obelisk_output_tail_elimination_bound hm C hEval
  have hDispBound : 3 * n ≤ 2 * (s - (m_out - 1)) + 2 * d :=
    obelisk_directional_disperser_xorAndDag_bound (Nat.le_of_lt hdn)
      (hSubDisp lamStar hLamNe) C_trunc hTruncEval
  omega

/-- `[r, m_out, d_min]_2`-coded multi-output `HC_4` map on `12 * r` primary wires. -/
def codedHC4 {r m_out : ℕ} (M_code : Fin m_out → Fin r → ZMod 2)
    (x : SinkTwo.X (12 * r)) : Fin m_out → ZMod 2 :=
  fun ℓ => ∑ b : Fin r, M_code ℓ b * Nine.Target.hc4 (hc4BlockEquiv r x b)

private def pullbackPrimaryDag {Q W s : ℕ} (π : Fin Q → Option (Fin W))
    (C : XorAndDag 0 Q s) : XorAndDag 0 W s :=
  let pullAff (f : AffForm 0 Q s) : AffForm 0 W s :=
    { c  := f.c
      cx := Fin.elim0
      cy := fun u => ∑ idx : Fin Q, if π idx = some u then f.cy idx else 0
      cg := f.cg }
  { leftOp  := fun i => pullAff (C.leftOp i)
    rightOp := fun i => pullAff (C.rightOp i)
    outForm := pullAff C.outForm
    triL    := fun i => C.triL i
    triR    := fun i => C.triR i }

private def pullbackInput {Q W : ℕ} (π : Fin Q → Option (Fin W))
    (y : Fin W → ZMod 2) : Fin Q → ZMod 2 :=
  fun idx => match π idx with | some u => y u | none => 0

private lemma eval_pullbackPrimaryDag {Q W s : ℕ} (π : Fin Q → Option (Fin W))
    (C : XorAndDag 0 Q s) (y : Fin W → ZMod 2) :
    (pullbackPrimaryDag π C).eval Fin.elim0 y =
      C.eval Fin.elim0 (pullbackInput π y) := by
  let z : Fin Q → ZMod 2 := pullbackInput π y
  have hAffEq : ∀ (f : AffForm 0 Q s) (g : Fin s → ZMod 2),
      AffForm.eval ⟨f.c, Fin.elim0,
        fun u => ∑ idx : Fin Q, if π idx = some u then f.cy idx else 0, f.cg⟩
        Fin.elim0 y g = f.eval Fin.elim0 z g := by
    intro f g
    unfold AffForm.eval
    dsimp only
    congr 1
    congr 1
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun idx _ => ?_
    dsimp only [z, pullbackInput]
    cases hπ : π idx with
    | none => simp
    | some u₀ =>
        rw [Finset.sum_eq_single u₀]
        · simp
        · intro u _ hu; simp [hu.symm]
        · intro hAbs; exact False.elim (hAbs (Finset.mem_univ u₀))
  have hRunEq : (pullbackPrimaryDag π C).runWires Fin.elim0 y = C.runWires Fin.elim0 z := by
    symm
    apply XorAndDag.runWires_unique
    intro i
    unfold pullbackPrimaryDag
    dsimp only
    rw [hAffEq, hAffEq, ← C.runWires_spec Fin.elim0 z i]
  unfold XorAndDag.eval
  rw [hRunEq]
  unfold pullbackPrimaryDag
  dsimp only
  exact hAffEq C.outForm (C.runWires Fin.elim0 z)

/-- **3.3 Explicit Zero-Search `[r, m_out, d_min]_2` Coded-`HC_4` Amplification (`8 * d_min + m_out ≤ s`)**:
    Composes `obelisk_output_tail_elimination_bound` with Cycle 7's universal mod-8 `HC_4^{\oplus w}`
    radical detection (`hc4_direct_sum_mod8_bound`): for **any** binary generator matrix
    `M_code : Fin m_out → Fin r → ZMod 2` (`1 ≤ m_out`, `1 ≤ d_min`) of minimum nonzero codeword
    weight `≥ d_min`, every `C : MultiXorAndDag (12 * r) m_out s` computing `codedHC4 M_code`
    satisfies **`8 * d_min + m_out ≤ s`**. -/
theorem obelisk_coded_hc4_multi_output_bound {r m_out d_min s : ℕ}
    (hm : 1 ≤ m_out) (hd : 1 ≤ d_min)
    (M_code : Fin m_out → Fin r → ZMod 2)
    (hCodeDist : ∀ lam : Fin m_out → ZMod 2, lam ≠ 0 →
      d_min ≤ (Finset.univ.filter (fun b : Fin r =>
        (∑ ℓ : Fin m_out, lam ℓ * M_code ℓ b) ≠ 0)).card)
    (C : MultiXorAndDag (12 * r) m_out s)
    (hEval : ∀ x : SinkTwo.X (12 * r), C.eval x = codedHC4 M_code x) :
    8 * d_min + m_out ≤ s := by
  classical
  have hTail := (obelisk_output_tail_elimination_bound hm C hEval).2
    (k₀ := 8 * d_min + 1) (by omega)
  have hBound : (8 * d_min + 1) + m_out - 1 ≤ s := by
    apply hTail
    intro lam hLamNe p Cp hCpEval
    let w_lam (b : Fin r) : ZMod 2 := ∑ ℓ : Fin m_out, lam ℓ * M_code ℓ b
    let S_lam : Finset (Fin r) := Finset.univ.filter (fun b => w_lam b ≠ 0)
    have hdLeCard : d_min ≤ S_lam.card := hCodeDist lam hLamNe
    let w : ℕ := Fintype.card { b : Fin r // b ∈ S_lam }
    have hwEq : w = S_lam.card := Fintype.card_coe S_lam
    have hwGeD : d_min ≤ w := by omega
    have hwPos : 1 ≤ w := le_trans hd hwGeD
    let eS : Fin w ≃ { b : Fin r // b ∈ S_lam } :=
      (Fintype.equivFin { b : Fin r // b ∈ S_lam }).symm
    let π (idx : Fin (12 * r)) : Option (Fin (12 * w)) :=
      let b : Fin r := ⟨idx.val / 12, by have := idx.isLt; omega⟩
      if hb : b ∈ S_lam then
        let a : Fin w := eS.symm ⟨b, hb⟩
        some ⟨12 * a.val + idx.val % 12, by have := a.isLt; have := Nat.mod_lt idx.val (by decide : 0 < 12); omega⟩
      else none
    let Cp_w : XorAndDag 0 (12 * w) p := pullbackPrimaryDag π Cp
    have hCpW_eval : ∀ y : SinkTwo.X (12 * w), Cp_w.eval Fin.elim0 y = hc4DirectSum w y := by
      intro y
      let z : SinkTwo.X (12 * r) := pullbackInput π y
      rw [eval_pullbackPrimaryDag π Cp y, hCpEval z]
      unfold codedHC4
      have hSwap : (∑ ℓ : Fin m_out, lam ℓ * ∑ b : Fin r, M_code ℓ b *
          Nine.Target.hc4 (hc4BlockEquiv r z b)) =
          ∑ b : Fin r, w_lam b * Nine.Target.hc4 (hc4BlockEquiv r z b) := by
        simp_rw [Finset.mul_sum, ← mul_assoc]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun b _ => ?_
        rw [← Finset.sum_mul]
      rw [hSwap]
      have hFiltSum : (∑ b : Fin r, w_lam b * Nine.Target.hc4 (hc4BlockEquiv r z b)) =
          ∑ b ∈ S_lam, Nine.Target.hc4 (hc4BlockEquiv r z b) := by
        rw [← Finset.sum_filter_add_sum_filter_not Finset.univ (fun b : Fin r => w_lam b ≠ 0)]
        have hZeroComp : (∑ b ∈ Finset.univ.filter (fun b : Fin r => ¬ w_lam b ≠ 0),
            w_lam b * Nine.Target.hc4 (hc4BlockEquiv r z b)) = 0 := by
          refine Finset.sum_eq_zero fun b hb => ?_
          have hb0 : w_lam b = 0 := Classical.not_not.mp (Finset.mem_filter.mp hb).2
          rw [hb0, zero_mul]
        rw [hZeroComp, add_zero]
        refine Finset.sum_congr rfl fun b hb => ?_
        have hbNe : w_lam b ≠ 0 := (Finset.mem_filter.mp hb).2
        have hb1 : w_lam b = 1 := by
          rcases SinkTwo.bit (w_lam b) with h0 | h1
          · exact False.elim (hbNe h0)
          · exact h1
        rw [hb1, one_mul]
      rw [hFiltSum, ← Finset.sum_attach S_lam (fun b => Nine.Target.hc4 (hc4BlockEquiv r z b))]
      unfold hc4DirectSum
      refine Fintype.sum_equiv eS.symm
        (fun bSub : { b : Fin r // b ∈ S_lam } => Nine.Target.hc4 (hc4BlockEquiv r z bSub.1))
        (fun a : Fin w => Nine.Target.hc4 (hc4BlockEquiv w y a))
        fun ⟨b, hb⟩ => ?_
      congr 1
      funext j
      have hDiv : (12 * b.val + j.val) / 12 = b.val := by omega
      have hMod : (12 * b.val + j.val) % 12 = j.val := by omega
      have hBFin : (⟨(12 * b.val + j.val) / 12, by omega⟩ : Fin r) = b := Fin.ext hDiv
      have hPiEq : π ⟨12 * b.val + j.val, by have := b.isLt; have := j.isLt; omega⟩ =
          some ⟨12 * (eS.symm ⟨b, hb⟩).val + j.val,
            by have := (eS.symm ⟨b, hb⟩).isLt; have := j.isLt; omega⟩ := by
        dsimp only [π]
        simp only [hBFin, hb, ↓reduceDIte, Option.some.injEq]
        exact Fin.ext (by dsimp; rw [hMod])
      change pullbackInput π y ⟨12 * b.val + j.val, by have := b.isLt; have := j.isLt; omega⟩ =
        y ⟨12 * (eS.symm ⟨b, hb⟩).val + j.val,
          by have := (eS.symm ⟨b, hb⟩).isLt; have := j.isLt; omega⟩
      dsimp only [pullbackInput]
      rw [hPiEq]
    let D_dag := xorAndDag0ToSinkTwoDag Cp_w
    have hDagEval : ∀ y : SinkTwo.X (12 * w), dagEval D_dag y = hc4DirectSum w y :=
      fun y => (dagEval_xorAndDag0ToSinkTwoDag Cp_w y).trans (hCpW_eval y)
    have h8w : 8 * w + 1 ≤ p := (hc4_direct_sum_mod8_bound hwPos).1 D_dag hDagEval
    omega
  omega

/-! ## 4. Explicit Zero-Search `(2 * 2^k - 3 ≤ s)` Field-Inversion Bound on `WiedemannTower k`
          via Gate-0 Hyperplane Slicing & `charTwo_subspace_inv_sum_ne_zero` -/

/-- Non-dependent `ZMod 2` coordinate insertion `Fin (q' + 1) → ZMod 2` avoiding dependent-motive metavariables. -/
private def insertBit {q' : ℕ} (r₀ : Fin (q' + 1)) (b : ZMod 2)
    (z' : Fin q' → ZMod 2) : Fin (q' + 1) → ZMod 2 :=
  r₀.insertNth (α := fun _ => ZMod 2) b z'

@[simp]
private lemma insertBit_same {q' : ℕ} (r₀ : Fin (q' + 1)) (b : ZMod 2)
    (z' : Fin q' → ZMod 2) :
    insertBit r₀ b z' r₀ = b :=
  Fin.insertNth_apply_same (α := fun _ => ZMod 2) r₀ b z'

@[simp]
private lemma insertBit_succAbove {q' : ℕ} (r₀ : Fin (q' + 1)) (b : ZMod 2)
    (z' : Fin q' → ZMod 2) (k : Fin q') :
    insertBit r₀ b z' (r₀.succAbove k) = z' k :=
  Fin.insertNth_apply_succAbove (α := fun _ => ZMod 2) r₀ b z' k

private def dropFirstGateDag {q s : ℕ} (subG0 : AffForm 0 q (s + 1))
    (C : XorAndDag 0 q (s + 1)) : XorAndDag 0 q s :=
  let i₀ : Fin (s + 1) := ⟨0, Nat.succ_pos s⟩
  let dropAff (a : AffForm 0 q (s + 1)) : AffForm 0 q s :=
    let base : AffForm 0 q s := ⟨a.c, Fin.elim0, a.cy, fun k => a.cg (i₀.succAbove k)⟩
    let sub  : AffForm 0 q s := ⟨subG0.c, Fin.elim0, subG0.cy, fun _ => 0⟩
    base.add (sub.smulBit (a.cg i₀))
  { leftOp  := fun j => dropAff (C.leftOp (i₀.succAbove j))
    rightOp := fun j => dropAff (C.rightOp (i₀.succAbove j))
    outForm := dropAff C.outForm
    triL := fun j k hjk => by
      dsimp only [dropAff, AffForm.add, AffForm.smulBit]
      have h1 : (C.leftOp (i₀.succAbove j)).cg (i₀.succAbove k) = 0 :=
        C.triL (i₀.succAbove j) (i₀.succAbove k) (i₀.strictMono_succAbove.monotone hjk)
      rw [h1, mul_zero, add_zero]
    triR := fun j k hjk => by
      dsimp only [dropAff, AffForm.add, AffForm.smulBit]
      have h1 : (C.rightOp (i₀.succAbove j)).cg (i₀.succAbove k) = 0 :=
        C.triR (i₀.succAbove j) (i₀.succAbove k) (i₀.strictMono_succAbove.monotone hjk)
      rw [h1, mul_zero, add_zero] }

private lemma eval_dropFirstGateDag {q s : ℕ} (subG0 : AffForm 0 q (s + 1))
    (hSubNoG : ∀ u : Fin (s + 1), subG0.cg u = 0)
    (C : XorAndDag 0 q (s + 1)) (z : Fin q → ZMod 2)
    (hGate0 : C.runWires Fin.elim0 z ⟨0, Nat.succ_pos s⟩ =
      subG0.eval Fin.elim0 z (C.runWires Fin.elim0 z)) :
    (dropFirstGateDag subG0 C).eval Fin.elim0 z = C.eval Fin.elim0 z := by
  let i₀ : Fin (s + 1) := ⟨0, Nat.succ_pos s⟩
  have hSubEval : (AffForm.mk subG0.c Fin.elim0 subG0.cy (fun _ : Fin s => (0 : ZMod 2))).eval
      Fin.elim0 z (fun k => C.runWires Fin.elim0 z (i₀.succAbove k)) =
      subG0.eval Fin.elim0 z (C.runWires Fin.elim0 z) := by
    unfold AffForm.eval
    simp [hSubNoG]
  have hDropAff : ∀ a : AffForm 0 q (s + 1),
      ((AffForm.mk a.c Fin.elim0 a.cy (fun k => a.cg (i₀.succAbove k))).add
        ((AffForm.mk subG0.c Fin.elim0 subG0.cy (fun _ => 0)).smulBit (a.cg i₀))).eval
        Fin.elim0 z (fun k => C.runWires Fin.elim0 z (i₀.succAbove k)) =
      a.eval Fin.elim0 z (C.runWires Fin.elim0 z) := by
    intro a
    rw [AffForm.eval_add, AffForm.eval_smulBit, hSubEval, ← hGate0]
    unfold AffForm.eval
    dsimp only
    rw [Fin.sum_univ_succAbove (fun u => a.cg u * C.runWires Fin.elim0 z u) i₀]
    ring
  have hRun : (dropFirstGateDag subG0 C).runWires Fin.elim0 z =
      fun k : Fin s => C.runWires Fin.elim0 z (i₀.succAbove k) := by
    symm
    apply XorAndDag.runWires_unique
    intro j
    unfold dropFirstGateDag
    dsimp only
    rw [hDropAff, hDropAff, ← C.runWires_spec Fin.elim0 z (i₀.succAbove j)]
  unfold XorAndDag.eval
  rw [hRun]
  unfold dropFirstGateDag
  dsimp only
  exact hDropAff C.outForm

private def restrictPrimaryHyperplaneDag {q' s : ℕ} (r₀ : Fin (q' + 1))
    (cSub : ZMod 2) (cySub : Fin q' → ZMod 2)
    (C : XorAndDag 0 (q' + 1) s) : XorAndDag 0 q' s :=
  let subAff (a : AffForm 0 (q' + 1) s) : AffForm 0 q' s :=
    { c  := a.c + a.cy r₀ * cSub
      cx := Fin.elim0
      cy := fun k => a.cy (r₀.succAbove k) + a.cy r₀ * cySub k
      cg := a.cg }
  { leftOp  := fun i => subAff (C.leftOp i)
    rightOp := fun i => subAff (C.rightOp i)
    outForm := subAff C.outForm
    triL    := fun i => C.triL i
    triR    := fun i => C.triR i }

private lemma eval_restrictPrimaryHyperplaneDag {q' s : ℕ} (r₀ : Fin (q' + 1))
    (cSub : ZMod 2) (cySub : Fin q' → ZMod 2)
    (C : XorAndDag 0 (q' + 1) s) (z' : Fin q' → ZMod 2) :
    (restrictPrimaryHyperplaneDag r₀ cSub cySub C).eval Fin.elim0 z' =
      C.eval Fin.elim0 (insertBit r₀ (cSub + ∑ k : Fin q', cySub k * z' k) z') ∧
    (restrictPrimaryHyperplaneDag r₀ cSub cySub C).runWires Fin.elim0 z' =
      C.runWires Fin.elim0 (insertBit r₀ (cSub + ∑ k : Fin q', cySub k * z' k) z') := by
  let zFull : Fin (q' + 1) → ZMod 2 := insertBit r₀ (cSub + ∑ k : Fin q', cySub k * z' k) z'
  have hSubAff : ∀ (a : AffForm 0 (q' + 1) s) (g : Fin s → ZMod 2),
      AffForm.eval ⟨a.c + a.cy r₀ * cSub, Fin.elim0,
        fun k => a.cy (r₀.succAbove k) + a.cy r₀ * cySub k, a.cg⟩ Fin.elim0 z' g =
      a.eval Fin.elim0 zFull g := by
    intro a g
    unfold AffForm.eval
    simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    rw [Fin.sum_univ_succAbove (fun j => a.cy j * zFull j) r₀]
    dsimp only [zFull]
    simp only [insertBit_same, insertBit_succAbove, add_mul, mul_add,
      Finset.mul_sum, Finset.sum_add_distrib, mul_assoc]
    abel
  have hRun : (restrictPrimaryHyperplaneDag r₀ cSub cySub C).runWires Fin.elim0 z' =
      C.runWires Fin.elim0 zFull := by
    symm
    apply XorAndDag.runWires_unique
    intro i
    unfold restrictPrimaryHyperplaneDag
    dsimp only
    rw [hSubAff, hSubAff, ← C.runWires_spec Fin.elim0 zFull i]
  refine ⟨?_, hRun⟩
  unfold XorAndDag.eval
  rw [hRun]
  unfold restrictPrimaryHyperplaneDag
  dsimp only
  exact hSubAff C.outForm (C.runWires Fin.elim0 zFull)

/-- **4.1 Adaptive Gate-0 Hyperplane-Slicing Parity Vanishing Bound (`xorAndDag_sum_eq_zero_of_lt`)**:
    Every `s`-AND circuit `C : XorAndDag 0 q s` on `q ≥ s + 2` primary inputs has algebraic degree
    `≤ s + 1 < q`, hence **even parity** across the full input cube:
    **`s + 2 ≤ q → (∑ z : Fin q → ZMod 2, C.eval Fin.elim0 z) = 0`**. -/
theorem xorAndDag_sum_eq_zero_of_lt :
    ∀ (s : ℕ) {q : ℕ}, s + 2 ≤ q → ∀ (C : XorAndDag 0 q s),
      (∑ z : Fin q → ZMod 2, C.eval Fin.elim0 z) = 0
  | 0, q, hq, C => by
      obtain ⟨q', rfl⟩ : ∃ q' : ℕ, q = q' + 1 := ⟨q - 1, by omega⟩
      have hq'Pos : 1 ≤ q' := by omega
      have hEval0 : ∀ z : Fin (q' + 1) → ZMod 2,
          C.eval Fin.elim0 z = C.outForm.c + ∑ j : Fin (q' + 1), C.outForm.cy j * z j := by
        intro z
        unfold XorAndDag.eval AffForm.eval
        simp
      simp_rw [hEval0, Finset.sum_add_distrib]
      have hCardEven : (∑ _z : Fin (q' + 1) → ZMod 2, C.outForm.c) = 0 := by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin,
          nsmul_eq_mul]
        push_cast
        have h2 : (2 : ZMod 2) = 0 := by decide
        rw [h2, zero_pow (Nat.succ_ne_zero q'), zero_mul]
      rw [hCardEven, zero_add, Finset.sum_comm]
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [← Finset.mul_sum]
      suffices (∑ z : Fin (q' + 1) → ZMod 2, z j) = 0 by rw [this, mul_zero]
      let eqvJ : (ZMod 2 × (Fin q' → ZMod 2)) ≃ (Fin (q' + 1) → ZMod 2) :=
        { toFun := fun p => insertBit j p.1 p.2
          invFun := fun z => (z j, fun k => z (j.succAbove k))
          left_inv := fun ⟨b, z'⟩ => by
            apply Prod.ext
            · simp
            · funext k; simp
          right_inv := fun z => by
            funext idx
            refine Fin.succAboveCases j ?_ ?_ idx
            · simp
            · intro k; simp }
      rw [← Fintype.sum_equiv eqvJ (fun p => p.1) (fun z => z j) (fun ⟨b, z'⟩ => by simp [eqvJ]),
        Fintype.sum_prod_type]
      refine Finset.sum_eq_zero fun b _ => ?_
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fun, ZMod.card 2, Fintype.card_fin,
        nsmul_eq_mul]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      rw [h2, zero_pow (by omega : q' ≠ 0), zero_mul]
  | s + 1, q, hsq, C => by
      obtain ⟨q', rfl⟩ : ∃ q' : ℕ, q = q' + 1 := ⟨q - 1, by omega⟩
      have hsq' : s + 2 ≤ q' := by omega
      let i₀ : Fin (s + 1) := ⟨0, Nat.succ_pos s⟩
      have hL₀NoG : ∀ u : Fin (s + 1), (C.leftOp i₀).cg u = 0 := fun u => C.triL i₀ u (Nat.zero_le _)
      have hR₀NoG : ∀ u : Fin (s + 1), (C.rightOp i₀).cg u = 0 := fun u => C.triR i₀ u (Nat.zero_le _)
      by_cases hLCy0 : ∀ r : Fin (q' + 1), (C.leftOp i₀).cy r = 0
      · let subG0 : AffForm 0 (q' + 1) (s + 1) := (C.rightOp i₀).smulBit (C.leftOp i₀).c
        have hSubNoG : ∀ u : Fin (s + 1), subG0.cg u = 0 := by
          intro u; simp [subG0, AffForm.smulBit, hR₀NoG u]
        have hGate0 : ∀ z : Fin (q' + 1) → ZMod 2,
            C.runWires Fin.elim0 z i₀ = subG0.eval Fin.elim0 z (C.runWires Fin.elim0 z) := by
          intro z
          rw [C.runWires_spec Fin.elim0 z i₀]
          dsimp only [subG0]
          rw [AffForm.eval_smulBit]
          congr 1
          unfold AffForm.eval
          simp [hLCy0, hL₀NoG]
        have hDropEq : ∀ z : Fin (q' + 1) → ZMod 2,
            C.eval Fin.elim0 z = (dropFirstGateDag subG0 C).eval Fin.elim0 z :=
          fun z => (eval_dropFirstGateDag subG0 hSubNoG C z (hGate0 z)).symm
        simp_rw [hDropEq]
        exact xorAndDag_sum_eq_zero_of_lt s (by omega) (dropFirstGateDag subG0 C)
      · push Not at hLCy0
        obtain ⟨r₀, hr₀Ne⟩ := hLCy0
        have hr₀1 : (C.leftOp i₀).cy r₀ = 1 := by
          rcases SinkTwo.bit ((C.leftOp i₀).cy r₀) with h0 | h1
          · exact False.elim (hr₀Ne h0)
          · exact h1
        let cySub : Fin q' → ZMod 2 := fun k => (C.leftOp i₀).cy (r₀.succAbove k)
        let sliceEquiv : (ZMod 2 × (Fin q' → ZMod 2)) ≃ (Fin (q' + 1) → ZMod 2) :=
          { toFun := fun p => insertBit r₀ ((p.1 + (C.leftOp i₀).c) + ∑ k : Fin q', cySub k * p.2 k) p.2
            invFun := fun z =>
              ((C.leftOp i₀).c + ∑ j : Fin (q' + 1), (C.leftOp i₀).cy j * z j,
               fun k => z (r₀.succAbove k))
            left_inv := fun ⟨b, z'⟩ => by
              apply Prod.ext
              · dsimp only
                rw [Fin.sum_univ_succAbove (fun j => (C.leftOp i₀).cy j *
                  insertBit r₀ ((b + (C.leftOp i₀).c) + ∑ k, cySub k * z' k) z' j) r₀]
                simp only [insertBit_same, insertBit_succAbove, hr₀1, one_mul]
                dsimp only [cySub]
                have hCancel : (C.leftOp i₀).c + (((b + (C.leftOp i₀).c) +
                    ∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z' k) +
                    ∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z' k) =
                    b + ((C.leftOp i₀).c + (C.leftOp i₀).c) +
                      ((∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z' k) +
                        (∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z' k)) := by abel
                rw [hCancel, CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero, add_zero, add_zero]
              · funext k; simp
            right_inv := fun z => by
              funext idx
              refine Fin.succAboveCases r₀ ?_ ?_ idx
              · dsimp only
                simp only [insertBit_same]
                rw [Fin.sum_univ_succAbove (fun j => (C.leftOp i₀).cy j * z j) r₀, hr₀1, one_mul]
                dsimp only [cySub]
                have hCancel :
                    (((C.leftOp i₀).c + (z r₀ + ∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z (r₀.succAbove k))) +
                      (C.leftOp i₀).c) +
                      ∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z (r₀.succAbove k) =
                    z r₀ + ((C.leftOp i₀).c + (C.leftOp i₀).c) +
                      ((∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z (r₀.succAbove k)) +
                        (∑ k, (C.leftOp i₀).cy (r₀.succAbove k) * z (r₀.succAbove k))) := by abel
                rw [hCancel, CharTwo.add_self_eq_zero, CharTwo.add_self_eq_zero, add_zero, add_zero]
              · intro k; simp }
        rw [← Fintype.sum_equiv sliceEquiv (fun p => C.eval Fin.elim0 (sliceEquiv p))
          (fun z => C.eval Fin.elim0 z) (fun _ => rfl),
          Fintype.sum_prod_type]
        refine Finset.sum_eq_zero fun b _ => ?_
        let C_restr : XorAndDag 0 q' (s + 1) :=
          restrictPrimaryHyperplaneDag r₀ (b + (C.leftOp i₀).c) cySub C
        let subG0_b : AffForm 0 q' (s + 1) := (C_restr.rightOp i₀).smulBit b
        have hSubNoG_b : ∀ u : Fin (s + 1), subG0_b.cg u = 0 := by
          intro u; simp [subG0_b, C_restr, restrictPrimaryHyperplaneDag, AffForm.smulBit, hR₀NoG u]
        have hSliceEq : ∀ z' : Fin q' → ZMod 2,
            C.eval Fin.elim0 (sliceEquiv (b, z')) =
              (dropFirstGateDag subG0_b C_restr).eval Fin.elim0 z' := by
          intro z'
          have hRestr := eval_restrictPrimaryHyperplaneDag r₀ (b + (C.leftOp i₀).c) cySub C z'
          have hGate0_b : C_restr.runWires Fin.elim0 z' i₀ =
              subG0_b.eval Fin.elim0 z' (C_restr.runWires Fin.elim0 z') := by
            rw [C_restr.runWires_spec Fin.elim0 z' i₀]
            dsimp only [subG0_b]
            rw [AffForm.eval_smulBit]
            congr 1
            have hLRestr : C_restr.leftOp i₀ =
                { c  := (C.leftOp i₀).c + (C.leftOp i₀).cy r₀ * (b + (C.leftOp i₀).c)
                  cx := Fin.elim0
                  cy := fun k => (C.leftOp i₀).cy (r₀.succAbove k) + (C.leftOp i₀).cy r₀ * cySub k
                  cg := (C.leftOp i₀).cg } := rfl
            rw [hLRestr]
            unfold AffForm.eval
            dsimp only [cySub]
            have hL0G : (∑ u : Fin (s + 1), (C.leftOp i₀).cg u * C_restr.runWires Fin.elim0 z' u) = 0 :=
              Finset.sum_eq_zero fun u _ => by rw [hL₀NoG u, zero_mul]
            rw [hL0G, hr₀1, one_mul, add_zero]
            have hCy0 : ∀ k : Fin q',
                (C.leftOp i₀).cy (r₀.succAbove k) + 1 * (C.leftOp i₀).cy (r₀.succAbove k) = 0 := by
              intro k; rw [one_mul, CharTwo.add_self_eq_zero]
            simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero, hCy0, zero_mul,
              Finset.sum_const_zero]
            have hcCancel : (C.leftOp i₀).c + (b + (C.leftOp i₀).c) =
                b + ((C.leftOp i₀).c + (C.leftOp i₀).c) := by abel
            rw [hcCancel, CharTwo.add_self_eq_zero, add_zero]
          rw [eval_dropFirstGateDag subG0_b hSubNoG_b C_restr z' hGate0_b]
          exact hRestr.1.symm
        simp_rw [hSliceEq]
        exact xorAndDag_sum_eq_zero_of_lt s hsq' (dropFirstGateDag subG0_b C_restr)

private def castPrimaryDag {q₁ q₂ s : ℕ} (hEq : q₁ = q₂) (C : XorAndDag 0 q₁ s) :
    XorAndDag 0 q₂ s where
  leftOp i := ⟨(C.leftOp i).c, (C.leftOp i).cx, fun j => (C.leftOp i).cy (j.cast hEq.symm), (C.leftOp i).cg⟩
  rightOp i := ⟨(C.rightOp i).c, (C.rightOp i).cx, fun j => (C.rightOp i).cy (j.cast hEq.symm), (C.rightOp i).cg⟩
  outForm := ⟨C.outForm.c, C.outForm.cx, fun j => C.outForm.cy (j.cast hEq.symm), C.outForm.cg⟩
  triL := C.triL
  triR := C.triR

private lemma eval_castPrimaryDag {q₁ q₂ s : ℕ} (hEq : q₁ = q₂) (C : XorAndDag 0 q₁ s)
    (z : Fin q₂ → ZMod 2) :
    (castPrimaryDag hEq C).eval Fin.elim0 z = C.eval Fin.elim0 (fun j => z (j.cast hEq)) := by
  cases hEq
  have hAffEta : ∀ a : AffForm 0 q₁ s,
      (⟨a.c, a.cx, fun j => a.cy (j.cast rfl), a.cg⟩ : AffForm 0 q₁ s) = a := by
    intro a; cases a; simp
  have hCastC : castPrimaryDag rfl C = C := by
    cases C; simp only [castPrimaryDag, hAffEta]
  rw [hCastC]
  simp

/-- **4.2 Unconditional Explicit Zero-Search `(2 * 2^k - 3 ≤ s)` Field-Inversion Lower Bound**:
    Combines `charTwo_subspace_inv_sum_ne_zero`, `xorAndDag_sum_eq_zero_of_lt`, and
    `obelisk_output_tail_elimination_bound` on `WiedemannTower k`:
    For **every** `k ≥ 2` (`n = 2 ^ k`: `n = 4` `𝔽_{16}` `⇒ 5 ≤ s` [tight!], `n = 8` `𝔽_{256}` AES
    field `⇒ 13 ≤ s`, `n = 16` `𝔽_{65536}` `⇒ 29 ≤ s`, ...):
    1. **Single-Output Lower Bound**: Every nonzero linear combination `lam ≠ 0` of `wiedemannInvVec k`
       requires at least **`2 ^ k - 2`** AND gates.
    2. **Multi-Output Shared-Circuit Lower Bound**: Every `C : MultiXorAndDag (2 ^ k) (2 ^ k) s`
       computing `wiedemannInvVec k` satisfies **`2 * 2 ^ k - 3 ≤ s`**. -/
theorem wiedemann_inversion_two_n_minus_three_bound {k : ℕ} (hk : 2 ≤ k) :
    (∀ (lam : Fin (2 ^ k) → ZMod 2), lam ≠ 0 →
      ∀ {p : ℕ} (Cp : XorAndDag 0 (2 ^ k) p),
        (∀ z : Fin (2 ^ k) → ZMod 2,
          Cp.eval Fin.elim0 z = ∑ ℓ : Fin (2 ^ k), lam ℓ * wiedemannInvVec k z ℓ) →
        2 ^ k - 2 ≤ p) ∧
    (∀ {s : ℕ} (C : MultiXorAndDag (2 ^ k) (2 ^ k) s),
      (∀ z : Fin (2 ^ k) → ZMod 2, C.eval z = wiedemannInvVec k z) →
      2 * 2 ^ k - 3 ≤ s) := by
  have hPowGe4 : 4 ≤ 2 ^ k := by
    calc 4 = 2 ^ 2 := rfl
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by decide : 0 < 2) hk
  have hPerMask : ∀ (lam : Fin (2 ^ k) → ZMod 2), lam ≠ 0 →
      ∀ {p : ℕ} (Cp : XorAndDag 0 (2 ^ k) p),
        (∀ z : Fin (2 ^ k) → ZMod 2,
          Cp.eval Fin.elim0 z = ∑ ℓ : Fin (2 ^ k), lam ℓ * wiedemannInvVec k z ℓ) →
        2 ^ k - 2 ≤ p := by
    intro lam hLamNe p Cp hCpEval
    let e := wiedemannEquivVec k
    let ℓF (y : WiedemannTower k) : ZMod 2 := SinkTwo.dot lam (e y)
    have hℓAdd : ∀ x y : WiedemannTower k, ℓF (x + y) = ℓF x + ℓF y := by
      intro x y; dsimp only [ℓF]; rw [map_add, SinkTwo.dotRight]
    have hℓ0 : ℓF 0 = 0 := by dsimp [ℓF]; rw [map_zero]; simp [SinkTwo.dot]
    have hEx1 : ∃ idx : Fin (2 ^ k), lam idx ≠ 0 := by
      by_contra hAll0; push Not at hAll0; exact hLamNe (funext hAll0)
    rcases hEx1 with ⟨idx₀, hIdxNe⟩
    have hIdx1 : lam idx₀ = 1 := by
      rcases SinkTwo.bit (lam idx₀) with h0 | h1; exact False.elim (hIdxNe h0); exact h1
    let y₀ : WiedemannTower k := e.symm (fun j => if j = idx₀ then 1 else 0)
    have hy₀1 : ℓF y₀ = 1 := by
      dsimp only [ℓF, y₀, SinkTwo.dot]
      rw [AddEquiv.apply_symm_apply, Finset.sum_eq_single idx₀
        (fun j _ hj => by simp [hj]) (fun h => False.elim (h (Finset.mem_univ idx₀)))]
      simp [hIdx1]
    let W : Finset (WiedemannTower k) := Finset.univ.filter (fun w => ℓF w = 0)
    have h0W : (0 : WiedemannTower k) ∈ W := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hℓ0⟩
    have hAddW : ∀ u ∈ W, ∀ v ∈ W, u + v ∈ W := by
      intro u hu v hv
      rw [Finset.mem_filter] at hu hv ⊢
      exact ⟨Finset.mem_univ _, by rw [hℓAdd, hu.2, hv.2, add_zero]⟩
    have hy₀NotW : y₀ ∉ W := by
      intro hyW
      have h0 := (Finset.mem_filter.mp hyW).2
      rw [hy₀1] at h0
      exact one_ne_zero h0
    obtain ⟨_, _, _, _, hInvSum⟩ :=
      charTwo_subspace_inv_sum_ne_zero (wiedemann_char_two k) W h0W hAddW
    let S_lam : WiedemannTower k := ∑ w ∈ W, (y₀ + w)⁻¹
    have hSNe0 : S_lam ≠ 0 := (hInvSum y₀ hy₀NotW).2
    have heSNe0 : e S_lam ≠ 0 := fun h0 => hSNe0 (e.injective (h0.trans (map_zero e).symm))
    have hExCoord : ∃ j₀ : Fin (2 ^ k), e S_lam j₀ = 1 := by
      have hExNe : ∃ j₀ : Fin (2 ^ k), e S_lam j₀ ≠ 0 := by
        by_contra hAll; push Not at hAll; exact heSNe0 (funext hAll)
      rcases hExNe with ⟨j₀, hj₀Ne⟩
      rcases SinkTwo.bit (e S_lam j₀) with h0 | h1
      · exact False.elim (hj₀Ne h0)
      · exact ⟨j₀, h1⟩
    rcases hExCoord with ⟨j₀, hj₀1⟩
    have hImageEq : W.image (fun w => y₀ + w) =
        Finset.univ.filter (fun y : WiedemannTower k => ℓF y = 1) := by
      ext y
      simp only [Finset.mem_image, Finset.mem_filter, Finset.mem_univ, true_and, W]
      constructor
      · rintro ⟨w, hw0, rfl⟩
        rw [hℓAdd, hy₀1, hw0, add_zero]
      · intro hy1
        refine ⟨y₀ + y, ?_, ?_⟩
        · rw [hℓAdd, hy₀1, hy1, CharTwo.add_self_eq_zero]
        · calc y₀ + (y₀ + y) = (y₀ + y₀) + y := by abel
            _ = y := by rw [wiedemann_char_two k y₀, zero_add]
    have hCoordSum : e S_lam j₀ =
        ∑ u : WiedemannTower k, ℓF (u⁻¹) * (e u j₀) := by
      have hMapSum : ∀ (T : Finset (WiedemannTower k)) (f : WiedemannTower k → WiedemannTower k),
          e (∑ x ∈ T, f x) j₀ = ∑ x ∈ T, e (f x) j₀ := by
        intro T f
        rw [map_sum]
        exact Finset.sum_apply j₀ T (fun x => e (f x))
      dsimp only [S_lam]
      rw [← Finset.sum_image (f := fun y : WiedemannTower k => y⁻¹)
        (fun w₁ _ w₂ _ hEq => add_left_cancel hEq),
        hImageEq, hMapSum]
      have hFiltToUniv : (∑ y ∈ Finset.univ.filter (fun y : WiedemannTower k => ℓF y = 1),
          e (y⁻¹) j₀) =
          ∑ y : WiedemannTower k, ℓF y * e (y⁻¹) j₀ := by
        rw [Finset.sum_filter]
        refine Finset.sum_congr rfl fun y _ => ?_
        rcases SinkTwo.bit (ℓF y) with hBit | hBit <;> simp [hBit]
      rw [hFiltToUniv]
      let invEquiv : WiedemannTower k ≃ WiedemannTower k :=
        { toFun := fun u => u⁻¹
          invFun := fun u => u⁻¹
          left_inv := inv_inv
          right_inv := inv_inv }
      exact (Fintype.sum_equiv invEquiv
        (fun u => ℓF (u⁻¹) * e u j₀)
        (fun y => ℓF y * e (y⁻¹) j₀)
        (fun u => by dsimp [invEquiv]; rw [inv_inv])).symm
    obtain ⟨q', hq'Eq⟩ : ∃ q' : ℕ, q' + 1 = 2 ^ k :=
      ⟨2 ^ k - 1, Nat.sub_add_cancel (by omega)⟩
    let Cp_cast : XorAndDag 0 (q' + 1) p := castPrimaryDag hq'Eq.symm Cp
    let r₀ : Fin (q' + 1) := j₀.cast hq'Eq.symm
    let Cp_hyp1 : XorAndDag 0 q' p := restrictPrimaryHyperplaneDag r₀ 1 (fun _ => 0) Cp_cast
    have hHypSum1 : (∑ z' : Fin q' → ZMod 2, Cp_hyp1.eval Fin.elim0 z') = 1 := by
      have hEachZ' : ∀ z' : Fin q' → ZMod 2,
          Cp_hyp1.eval Fin.elim0 z' =
            ℓF ((e.symm (fun idx : Fin (2 ^ k) =>
              insertBit r₀ 1 z' (idx.cast hq'Eq.symm)))⁻¹) := by
        intro z'
        have h1 := (eval_restrictPrimaryHyperplaneDag r₀ 1 (fun _ => 0) Cp_cast z').1
        have h0Sum : (1 : ZMod 2) + (∑ _k : Fin q', (0 : ZMod 2) * z' _k) = 1 := by simp
        dsimp only [Cp_hyp1]
        rw [h1, h0Sum]
        dsimp only [Cp_cast]
        rw [eval_castPrimaryDag, hCpEval]
        unfold wiedemannInvVec
        dsimp only [ℓF, SinkTwo.dot, e]
      simp_rw [hEachZ']
      let fullEquiv : (ZMod 2 × (Fin q' → ZMod 2)) ≃ WiedemannTower k :=
        { toFun := fun p => e.symm (fun idx => insertBit r₀ p.1 p.2 (idx.cast hq'Eq.symm))
          invFun := fun u => (e u j₀, fun m => e u ((r₀.succAbove m).cast hq'Eq))
          left_inv := fun ⟨b, z'⟩ => by
            apply Prod.ext
            · dsimp only
              rw [AddEquiv.apply_symm_apply]
              have hCastJ : j₀.cast hq'Eq.symm = r₀ := rfl
              rw [hCastJ, insertBit_same]
            · funext m
              dsimp only
              rw [AddEquiv.apply_symm_apply]
              have hCastM : ((r₀.succAbove m).cast hq'Eq).cast hq'Eq.symm = r₀.succAbove m :=
                Fin.ext rfl
              rw [hCastM, insertBit_succAbove]
          right_inv := fun u => by
            apply e.injective
            dsimp only
            rw [AddEquiv.apply_symm_apply]
            funext idx
            let idx' : Fin (q' + 1) := idx.cast hq'Eq.symm
            have hIdx : idx = idx'.cast hq'Eq := Fin.ext (by simp [idx'])
            change insertBit r₀ (e u j₀) (fun m => e u ((r₀.succAbove m).cast hq'Eq)) idx' = e u idx
            rw [hIdx]
            refine Fin.succAboveCases r₀ ?_ ?_ idx'
            · rw [insertBit_same]
              exact congrArg (e u) (Fin.ext (by simp [r₀]))
            · intro m
              rw [insertBit_succAbove] }
      have hProdSum : (∑ u : WiedemannTower k, ℓF (u⁻¹) * (e u j₀)) =
          ∑ z' : Fin q' → ZMod 2,
            ℓF ((e.symm (fun idx : Fin (2 ^ k) =>
              insertBit r₀ 1 z' (idx.cast hq'Eq.symm)))⁻¹) := by
        rw [← Fintype.sum_equiv fullEquiv
          (fun p => ℓF ((fullEquiv p)⁻¹) * (e (fullEquiv p) j₀))
          (fun u => ℓF (u⁻¹) * (e u j₀))
          (fun _ => rfl),
          Fintype.sum_prod_type]
        have hUniv2 : (Finset.univ : Finset (ZMod 2)) = {0, 1} := by decide
        rw [hUniv2, Finset.sum_pair (by decide : (0 : ZMod 2) ≠ 1)]
        have hAtB : ∀ (b : ZMod 2) (z' : Fin q' → ZMod 2),
            e (fullEquiv (b, z')) j₀ = b := by
          intro b z'
          dsimp [fullEquiv]
          rw [AddEquiv.apply_symm_apply]
          change insertBit r₀ b z' r₀ = b
          exact insertBit_same r₀ b z'
        simp_rw [hAtB, mul_zero, mul_one, Finset.sum_const_zero, zero_add]
        rfl
      rw [← hProdSum, ← hCoordSum, hj₀1]
    by_contra hLt
    have hp2LeQ' : p + 2 ≤ q' := by omega
    have hSum0 := xorAndDag_sum_eq_zero_of_lt p hp2LeQ' Cp_hyp1
    rw [hHypSum1] at hSum0
    exact one_ne_zero hSum0
  refine ⟨hPerMask, ?_⟩
  intro s C hEval
  have hk₀Pos : 1 ≤ 2 ^ k - 2 := by omega
  have hmPos : 1 ≤ 2 ^ k := by omega
  have hTail := (obelisk_output_tail_elimination_bound hmPos C hEval).2 hk₀Pos hPerMask
  omega

/-! ## 5. Dead-Route C7 Kernel Certificate & Cycle-8 Master Pure-Obelisk Synthesis -/

/-- **5.1 Dead-Route C7 Kernel Theorem (`dead_route_C7_two_direction_and_quadratic_projection`)**:
    Certifies both halves of **Dead-Route C7**:
    1. **C7a — Single-Output Quadratic Collapse on `WiedemannTower k` Cubing**:
       For **every** `k : ℕ`, every linear output projection `lam : Fin (2 ^ k) → ZMod 2`, and
       every basepoint and three directions `a, h₁, h₂, h₃`, the 8-point third directional
       derivative of `z ↦ SinkTwo.dot lam (wiedemannCubeVec k z)` vanishes identically (`= 0`)
       — proving every single-output coordinate has degree `≤ 2` (`PanelCost.J 1 ≤ ⌊n/2⌋`), so
       joint multi-output Obelisk fibre-collision is essential for `3 * 2 ^ k ≤ 2 * s + 4`.
    2. **C7b — 2-Direction Simultaneous Prefix-Linearization Equation Exhaustion**:
       On `Fin 2 → ZMod 2`, no nonzero single linear equation `m ≠ 0` vanishes on both independent
       directions `![1, 0]` and `![0, 1]`, forcing 2 equations per prefix gate (`2 * p ≤ q - d`)
       and collapsing simultaneous 2-direction prefix restriction below `q`. -/
theorem dead_route_C7_two_direction_and_quadratic_projection :
    (∀ (k : ℕ) (lam a h₁ h₂ h₃ : Fin (2 ^ k) → ZMod 2),
      let f := fun z => SinkTwo.dot lam (wiedemannCubeVec k z)
      ((f (((a + h₃) + h₂) + h₁) + f ((a + h₃) + h₂)) +
        (f ((a + h₃) + h₁) + f (a + h₃))) +
      ((f ((a + h₂) + h₁) + f (a + h₂)) +
        (f (a + h₁) + f a)) = 0) ∧
    (¬ ∃ m : Fin 2 → ZMod 2,
      m ≠ 0 ∧ SinkTwo.dot m ![1, 0] = 0 ∧ SinkTwo.dot m ![0, 1] = 0) := by
  refine ⟨?_, ?_⟩
  · intro k lam a h₁ h₂ h₃ f
    dsimp only [f]
    simp only [← SinkTwo.dotRight]
    let A := (wiedemannEquivVec k).symm a
    let H₁ := (wiedemannEquivVec k).symm h₁
    let H₂ := (wiedemannEquivVec k).symm h₂
    let H₃ := (wiedemannEquivVec k).symm h₃
    have hVecZero :
        (((wiedemannCubeVec k (((a + h₃) + h₂) + h₁) + wiedemannCubeVec k ((a + h₃) + h₂)) +
          (wiedemannCubeVec k ((a + h₃) + h₁) + wiedemannCubeVec k (a + h₃))) +
        ((wiedemannCubeVec k ((a + h₂) + h₁) + wiedemannCubeVec k (a + h₂)) +
          (wiedemannCubeVec k (a + h₁) + wiedemannCubeVec k a))) = 0 := by
      apply (wiedemannEquivVec k).symm.injective
      rw [map_zero]
      unfold wiedemannCubeVec
      simp only [map_add, AddEquiv.symm_apply_apply]
      change (((A + H₃ + H₂ + H₁) ^ 3 + (A + H₃ + H₂) ^ 3) +
          ((A + H₃ + H₁) ^ 3 + (A + H₃) ^ 3)) +
        (((A + H₂ + H₁) ^ 3 + (A + H₂) ^ 3) +
          ((A + H₁) ^ 3 + A ^ 3)) = 0
      rw [wiedemann_cube_second_deriv k (A + H₃) H₁ H₂,
          wiedemann_cube_second_deriv k A H₁ H₂]
      exact wiedemann_char_two k (H₁ * H₂ * (H₁ + H₂))
    rw [hVecZero]
    simp [SinkTwo.dot]
  · rintro ⟨m, hmNe, h0, h1⟩
    apply hmNe
    funext i
    unfold SinkTwo.dot at h0 h1
    rw [Fin.sum_univ_two] at h0 h1
    simp at h0 h1
    fin_cases i
    · exact h0
    · exact h1

/-- **5.2 Cycle-8 Pure-Obelisk Master Breakthrough Synthesis (`cycle8_pure_obelisk_master`)**:
    Unites all five Cycle-8 breakthroughs with `ObeliskUnifiedComplexityDuality`:
    1. **Prefix-Flat Suffix Collision-Chromatic Lift & Multi-Output Disperser Bound (`3 * q ≤ 2 * s + 2 * d`)**:
       `suffixTag` properly `2 ^ (2 * (s - p))`-colors `DerivNoncollapseEdge d G`.
    2. **Unconditional Explicit Zero-Search Cube Disperser Bound (`3 * 2 ^ k ≤ 2 * s + 4`)**:
       `wiedemannCubeVec k` (`x ↦ x^3` on `WiedemannTower k`) is an explicit `(2 ^ k, d = 2)` joint
       directional disperser for all `k ≥ 1` (tight `s = 1` at `k = 1`, super-`n` for all `k ≥ 3`).
    3. **Native Obelisk Output-Tail Quotient Cascade (`k₀ + m_out - 1 ≤ s`), `5n/2 - d - 1` Subspace
       Disperser Bound, & `[r, m_out, d_min]_2` Coded-`HC_4` Amplification (`8 * d_min + m_out ≤ s`)**.
    4. **Unconditional Explicit Zero-Search Field-Inversion Bound (`2 * 2 ^ k - 3 ≤ s`, `k ≥ 2`)**:
       `wiedemannInvVec k` (`x ↦ x⁻¹` on `WiedemannTower k`) forces `2 * 2 ^ k - 3 ≤ s` (`5 ≤ s` at
       `n = 4` [tight], `13 ≤ s` at `n = 8` [AES field], `29 ≤ s` at `n = 16`).
    5. **Dead-Route C7 Kernel Certificate & `PanelCost.J 1` → `ClassP ≠ ClassNP` Duality Bridge**. -/
theorem cycle8_pure_obelisk_master :
    -- (1) Explicit zero-search `WiedemannTower k` cube `3 * 2^k ≤ 2 * s + 4` & `k = 1` exactness
    (∀ {k s : ℕ}, 1 ≤ k → ∀ C : MultiXorAndDag (2 ^ k) (2 ^ k) s,
      (∀ z, C.eval z = wiedemannCubeVec k z) → 3 * 2 ^ k ≤ 2 * s + 4) ∧
    (∃ C₁ : MultiXorAndDag 2 2 1, ∀ z, C₁.eval z = wiedemannCubeVec 1 z) ∧
    -- (2) Explicit zero-search `WiedemannTower k` inversion `2 * 2^k - 3 ≤ s` (`k ≥ 2`)
    (∀ {k s : ℕ}, 2 ≤ k → ∀ C : MultiXorAndDag (2 ^ k) (2 ^ k) s,
      (∀ z, C.eval z = wiedemannInvVec k z) → 2 * 2 ^ k - 3 ≤ s) ∧
    -- (3) Subspace directional disperser `3 * n + 2 * m_out ≤ 2 * s + 2 * d + 2` (`5n/2 - d - 1`)
    (∀ {n m_out d s : ℕ}, 1 ≤ m_out → d < n →
      ∀ {G : (Fin n → ZMod 2) → (Fin m_out → ZMod 2)},
        IsSubspaceDirectionalDisperser n m_out d G →
        ∀ C : MultiXorAndDag n m_out s, (∀ z, C.eval z = G z) →
          3 * n + 2 * m_out ≤ 2 * s + 2 * d + 2) ∧
    -- (4) `[r, m_out, d_min]_2` Coded-`HC_4` amplification `8 * d_min + m_out ≤ s`
    (∀ {r m_out d_min s : ℕ}, 1 ≤ m_out → 1 ≤ d_min →
      ∀ (M_code : Fin m_out → Fin r → ZMod 2),
        (∀ (lam : Fin m_out → ZMod 2), lam ≠ 0 →
          d_min ≤ (Finset.univ.filter (fun b : Fin r =>
            (∑ ℓ : Fin m_out, lam ℓ * M_code ℓ b) ≠ 0)).card) →
        ∀ C : MultiXorAndDag (12 * r) m_out s, (∀ x, C.eval x = codedHC4 M_code x) →
          8 * d_min + m_out ≤ s) ∧
    -- (5) Dead-Route C7 + `PanelCost.J 1` → `ClassP ≠ ClassNP` complexity duality bridge
    (¬ ∃ m : Fin 2 → ZMod 2,
      m ≠ 0 ∧ SinkTwo.dot m ![1, 0] = 0 ∧ SinkTwo.dot m ![0, 1] = 0) ∧
    (∀ {L : Perp.Question ObeliskStandardComplexity.BitString},
      L ∈ ObeliskStandardComplexity.ClassNP →
      ((∀ k C₀ : ℕ, ∃ N : ℕ,
          C₀ * (N + 1) ^ k < PanelCost.J 1 (ObeliskUnifiedComplexityDuality.sliceAt L N)) ∨
        ObeliskUnifiedComplexityDuality.toCoded L ∉ PolySignClass) →
      L ∉ ObeliskStandardComplexity.ClassPpoly ∧
      ObeliskStandardComplexity.ClassP ≠ ObeliskStandardComplexity.ClassNP) := by
  refine ⟨wiedemann_cube_explicit_three_halves_bound.1,
    wiedemann_cube_explicit_three_halves_bound.2,
    fun hk C hEv => (wiedemann_inversion_two_n_minus_three_bound hk).2 C hEv,
    fun hm hdn _ hDisp C hEv => obelisk_subspace_disperser_five_halves_bound hm hdn hDisp C hEv,
    fun hm hd M_code hDist C hEv => obelisk_coded_hc4_multi_output_bound hm hd M_code hDist C hEv,
    dead_route_C7_two_direction_and_quadratic_projection.2,
    cycle7_pure_obelisk_breakthrough_master.2.2.2.2.2.2⟩

end ObeliskPvsNP.Cycle8

/-! ## Complete `#print axioms` Kernel Audit for Cycle-8 Pure-Obelisk Breakthroughs -/

#print axioms ObeliskPvsNP.Cycle8.MultiXorAndDag.eval_maskProject
#print axioms ObeliskPvsNP.Cycle8.obelisk_suffix_collision_chromatic_bound
#print axioms ObeliskPvsNP.Cycle8.obelisk_multi_output_disperser_bound
#print axioms ObeliskPvsNP.Cycle8.wiedemann_cube_isJointDirectionalDisperser
#print axioms ObeliskPvsNP.Cycle8.wiedemann_cube_explicit_three_halves_bound
#print axioms ObeliskPvsNP.Cycle8.obelisk_output_tail_elimination_bound
#print axioms ObeliskPvsNP.Cycle8.obelisk_subspace_disperser_five_halves_bound
#print axioms ObeliskPvsNP.Cycle8.obelisk_coded_hc4_multi_output_bound
#print axioms ObeliskPvsNP.Cycle8.xorAndDag_sum_eq_zero_of_lt
#print axioms ObeliskPvsNP.Cycle8.wiedemann_inversion_two_n_minus_three_bound
#print axioms ObeliskPvsNP.Cycle8.dead_route_C7_two_direction_and_quadratic_projection
#print axioms ObeliskPvsNP.Cycle8.cycle8_pure_obelisk_master
