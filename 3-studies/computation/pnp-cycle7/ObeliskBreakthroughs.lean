import GovernorMod8AndCollisionReuse

/-!
# Cycle-7 Pure-Obelisk Breakthroughs:
# 1. `Decider → XorAndDag 0 → SinkTwo.Dag` Isomorphism & Unconditional Super-Symplectic `PanelCost.J 1`
#    Lower Bounds (`8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r)` & `t + 8 * r + 1 ≤ PanelCost.J 1`)
# 2. Native Obelisk Fibre-Collision (`Obelisk.recovery_iff_constant_on_fibres`) + Two-Point Idempotent
#    Prefix Restriction Theorem (`3 * q ≤ 2 * PanelCost.J 1 + 2 * d` & `5n/4 - d` Conjunction Transfer)
# 3. All-`k` Arbitrary-Precision Spectral Collision & 1-Bit Native Obelisk Recovery Theorem
# 4. End-to-End Cycle-7 Pure-Obelisk Breakthrough Master Theorem

Workspace: `/Users/will/Developer/obelisk-v6-wt/pnp-cycle7/`
Compiled single-core with Lean 4.36.0 (`-j1 -DwarningAsError=true`), `set_option autoImplicit false`,
zero `sorry`, zero `native_decide`, and standard axioms `[propext, Classical.choice, Quot.sound]` only.
-/

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace ObeliskPvsNP.Cycle7

open Finset BigOperators Matrix
open ObeliskV6.Analysis.Information.SignCircuitCut

/-! ## 5.1 `Decider → XorAndDag 0 → SinkTwo.Dag` Bridge & Super-Symplectic `PanelCost.J 1` Bounds -/

/-- Homogeneous `(y, g)` linear functional associated to an `m = 0` affine form `AffForm 0 n s`. -/
def aff0LinHom {n s : ℕ} (a : AffForm 0 n s) : SinkTwo.V n s →+ SinkTwo.K where
  toFun w := (∑ j : Fin n, a.cy j * w.1 j) + (∑ k : Fin s, a.cg k * w.2 k)
  map_zero' := by simp
  map_add' w₁ w₂ := by
    simp only [Prod.fst_add, Prod.snd_add, Pi.add_apply, mul_add, Finset.sum_add_distrib]
    abel

private lemma aff0LinHom_add_c_eq_eval {n s : ℕ} (a : AffForm 0 n s)
    (x : SinkTwo.X n) (g : SinkTwo.X s) :
    aff0LinHom a (x, g) + a.c = a.eval Fin.elim0 x g := by
  unfold aff0LinHom AffForm.eval
  simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk, Finset.univ_eq_empty, Finset.sum_empty, add_zero]
  abel

private lemma vec_add_self_zero {m : ℕ} (w : Fin m → ZMod 2) : w + w = 0 :=
  funext fun i => CharTwo.add_self_eq_zero (w i)

private lemma aff0LinHom_tri_congr {n s : ℕ} {a : AffForm 0 n s} {i : Fin s}
    (ha : a.TriAt i) (x : SinkTwo.X n) (y z : SinkTwo.X s)
    (hlt : ∀ j : Fin s, j < i → y j = z j) :
    aff0LinHom a (x, y) = aff0LinHom a (x, z) := by
  unfold aff0LinHom
  simp only [AddMonoidHom.coe_mk, ZeroHom.coe_mk]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  by_cases hk : k < i
  · rw [hlt k hk]
  · have hge : i.val ≤ k.val := Nat.le_of_not_lt hk
    rw [ha k hge, zero_mul, zero_mul]

/-- **5.1a Exact Constructive `XorAndDag 0 n s → SinkTwo.Dag n s` Translation**:
    Every `s`-AND `XorAndDag 0 n s` translates isomorphically into a `SinkTwo.Dag n s` with identical
    wire values and identical `ZMod 2` Boolean evaluation on all `x : SinkTwo.X n`. -/
def xorAndDag0ToSinkTwoDag {n s : ℕ} (C : XorAndDag 0 n s) : SinkTwo.Dag n s where
  row i :=
    { toFun := fun w => (aff0LinHom (C.leftOp i) w, aff0LinHom (C.rightOp i) w)
      map_zero' := Prod.ext (map_zero _) (map_zero _)
      map_add' := fun w₁ w₂ => Prod.ext (map_add _ w₁ w₂) (map_add _ w₁ w₂) }
  d i := ((C.leftOp i).c, (C.rightOp i).c)
  p := C.outForm.cy
  b := C.outForm.cg
  e := C.outForm.c
  tri i x y z hlt :=
    Prod.ext
      (aff0LinHom_tri_congr (C.triL i) x y z hlt)
      (aff0LinHom_tri_congr (C.triR i) x y z hlt)
  run x := C.runWires Fin.elim0 x
  ok x i := by
    change C.runWires Fin.elim0 x i =
      (aff0LinHom (C.leftOp i) (x, C.runWires Fin.elim0 x) + (C.leftOp i).c) *
        (aff0LinHom (C.rightOp i) (x, C.runWires Fin.elim0 x) + (C.rightOp i).c)
    rw [aff0LinHom_add_c_eq_eval, aff0LinHom_add_c_eq_eval]
    exact C.runWires_spec Fin.elim0 x i

theorem dagEval_xorAndDag0ToSinkTwoDag {n s : ℕ} (C : XorAndDag 0 n s) (x : SinkTwo.X n) :
    dagEval (xorAndDag0ToSinkTwoDag C) x = C.eval Fin.elim0 x := by
  unfold dagEval xorAndDag0ToSinkTwoDag SinkTwo.dot XorAndDag.eval AffForm.eval
  dsimp only
  have hEmpty : (∑ i : Fin 0, C.outForm.cx i * (Fin.elim0 : Fin 0 → ZMod 2) i) = 0 := by simp
  rw [hEmpty, add_zero]

private lemma decider_to_xorAndDag0 {n : ℕ} (D : Decider n) :
    ∃ C : XorAndDag 0 n D.changeCount,
      ∀ y : Fin n → Bool, C.eval Fin.elim0 (fun j => b2z (y j)) = b2z (D.eval y) := by
  have h0 : 0 + n = n := Nat.zero_add n
  have hSplit : ∀ (m n₁ n₂ : ℕ) (hEq : m + n₁ = n₂) (D₀ : Decider n₂),
      ∃ C : XorAndDag m n₁ D₀.changeCount,
        ∀ (x : Fin m → Bool) (y : Fin n₁ → Bool),
          C.eval (fun i => b2z (x i)) (fun j => b2z (y j)) =
            b2z (D₀.eval (fun idx => (joinInputs x y) (idx.cast hEq.symm))) := by
    intro m n₁ n₂ hEq D₀
    subst hEq
    exact decider_to_xorAndDag D₀
  obtain ⟨C, hC⟩ := hSplit 0 n n h0 D
  refine ⟨C, fun y => ?_⟩
  have h1 := hC Fin.elim0 y
  have hElimEq : (fun i : Fin 0 => b2z ((Fin.elim0 : Fin 0 → Bool) i)) = Fin.elim0 :=
    funext fun i => Fin.elim0 i
  have hInpEq : (fun idx : Fin n => (joinInputs (Fin.elim0 : Fin 0 → Bool) y) (idx.cast h0.symm)) = y := by
    funext idx
    dsimp only [joinInputs, Fin.cast]
    have hNot : ¬ (idx.val < 0) := Nat.not_lt_zero _
    simp only [hNot, ↓reduceDIte]
    congr 1
  rwa [hElimEq, hInpEq] at h1

/-- Boolean-input `PanelCost.Question` formulation of `r`-fold direct-sum directed 4-cycle parity
    `HC_4^{\oplus r}` on `12 * r` primary wires. -/
def hc4DirectSumBool (r : ℕ) (z : PanelCost.Input (12 * r)) : Bool :=
  z2b (hc4DirectSum r (fun i => b2z (z i)))

/-- **5.1b Unconditional Super-Symplectic `PanelCost.J 1` Lower Bound (`8 * r + 1 ≤ PanelCost.J 1`)**:
    Lifts Pillar 1's universal mod-8 `(pol_2, four_4)` radical-detection bound directly onto native
    `SignCircuitCut.Decider` and `PanelCost.J 1`: for **every** `r ≥ 1` (`n = 12 * r` inputs),
    1. Every `D : SignCircuitCut.Decider (12 * r)` computing `hc4DirectSumBool r` satisfies
       `8 * r + 1 ≤ D.changeCount` (`(2 / 3) * n + 1`, strictly exceeding the `n / 2 = 6 * r`
       symplectic ceiling and Cycle 6's `3 * r` quadratic bound).
    2. **`8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r)`** (and `9 ≤ PanelCost.J 1 (hc4DirectSumBool 1)`). -/
theorem hc4_direct_sum_panelCost_super_symplectic {r : ℕ} (hr : 1 ≤ r) :
    (∀ D : Decider (12 * r),
      (∀ z : PanelCost.Input (12 * r), D.eval z = hc4DirectSumBool r z) →
      8 * r + 1 ≤ D.changeCount) ∧
    8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r) := by
  have hPerDec : ∀ D : Decider (12 * r),
      (∀ z : PanelCost.Input (12 * r), D.eval z = hc4DirectSumBool r z) →
      8 * r + 1 ≤ D.changeCount := by
    intro D hEval
    obtain ⟨C, hCEval⟩ := decider_to_xorAndDag0 D
    let D_dag := xorAndDag0ToSinkTwoDag C
    have hDagEval : ∀ xZ : SinkTwo.X (12 * r), dagEval D_dag xZ = hc4DirectSum r xZ := by
      intro xZ
      rw [dagEval_xorAndDag0ToSinkTwoDag]
      let zB : Fin (12 * r) → Bool := fun i => z2b (xZ i)
      have hzEq : (fun i => b2z (zB i)) = xZ := funext fun i => b2z_z2b (xZ i)
      rw [← hzEq, hCEval zB, hEval zB]
      dsimp only [hc4DirectSumBool]
      rw [b2z_z2b]
    exact (hc4_direct_sum_mod8_bound hr).1 D_dag hDagEval
  refine ⟨hPerDec, ?_⟩
  rw [PanelCost.one (hc4DirectSumBool r)]
  have hEx : (PanelCost.costs (hc4DirectSumBool r)).Nonempty := by
    obtain ⟨D₀, hD₀⟩ := decider_universal (12 * r) (hc4DirectSumBool r)
    exact ⟨D₀.changeCount, D₀, rfl, hD₀⟩
  obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
  change D₀.changeCount = PanelCost.andCost (hc4DirectSumBool r) at hD₀C
  rw [← hD₀C]
  exact hPerDec D₀ hD₀E

/-- Explicit zero-search graph-conjunction hybrid family `HC_4^{\oplus r}(y) ⊕ (⋀_{i ≤ t} x_i)`
    on `(t + 1) + 12 * r` primary wires. -/
def hc4ConjHybrid (r t : ℕ) (z : PanelCost.Input ((t + 1) + 12 * r)) : Bool :=
  xor (hc4DirectSumBool r (fun j : Fin (12 * r) => z ⟨(t + 1) + j.val, by omega⟩))
    (decide (∀ i : Fin (t + 1), z ⟨i.val, by omega⟩ = true))

/-- **5.1c Recursive Obelisk Potential Hybrid Bound (`t + 8 * r + 1 ≤ PanelCost.J 1`)**:
    Composes Pillar 2's constructive wire-dependent conjunction gate elimination
    (`xorAndDag_conj_direct_sum_elim`) with Pillar 1's universal mod-8 radical detection
    (`hc4_direct_sum_mod8_bound`) via `xorAndDag0ToSinkTwoDag`: for **every** `r ≥ 1` and `t : ℕ`,
    **`t + 8 * r + 1 ≤ PanelCost.J 1 (hc4ConjHybrid r t)`** without any truth-table enumeration. -/
theorem hc4_conj_hybrid_panelCost_bound {r : ℕ} (hr : 1 ≤ r) (t : ℕ) :
    (∀ D : Decider ((t + 1) + 12 * r),
      (∀ z : PanelCost.Input ((t + 1) + 12 * r), D.eval z = hc4ConjHybrid r t z) →
      t + 8 * r + 1 ≤ D.changeCount) ∧
    t + 8 * r + 1 ≤ PanelCost.J 1 (hc4ConjHybrid r t) := by
  have hPerDec : ∀ D : Decider ((t + 1) + 12 * r),
      (∀ z : PanelCost.Input ((t + 1) + 12 * r), D.eval z = hc4ConjHybrid r t z) →
      t + 8 * r + 1 ≤ D.changeCount := by
    intro D hDEval
    obtain ⟨C, hCEval⟩ := decider_to_xorAndDag D
    let g_func : SinkTwo.X (12 * r) → ZMod 2 := hc4DirectSum r
    let h_func : SinkTwo.X (12 * r) → ZMod 2 := fun _ => 1
    have hCompZ : ∀ (xZ : Fin (t + 1) → ZMod 2) (yZ : Fin (12 * r) → ZMod 2),
        C.eval xZ yZ = g_func yZ + (∏ i : Fin (t + 1), xZ i) * h_func yZ := by
      intro xZ yZ
      let xB : Fin (t + 1) → Bool := fun i => z2b (xZ i)
      let yB : Fin (12 * r) → Bool := fun j => z2b (yZ j)
      have hxEq : (fun i => b2z (xB i)) = xZ := funext fun i => b2z_z2b (xZ i)
      have hyEq : (fun j => b2z (yB j)) = yZ := funext fun j => b2z_z2b (yZ j)
      rw [← hxEq, ← hyEq, hCEval xB yB, hDEval (joinInputs xB yB)]
      dsimp only [hc4ConjHybrid, hc4DirectSumBool, g_func, h_func]
      have hB2zXor : ∀ a b : Bool, b2z (xor a b) = b2z a + b2z b := fun a b => by
        cases a <;> cases b <;> rfl
      rw [hB2zXor, b2z_z2b, mul_one]
      refine congrArg₂ (· + ·) ?_ ?_
      · apply congrArg (hc4DirectSum r)
        funext j
        dsimp only [joinInputs]
        have hNot : ¬ ((t + 1) + j.val < t + 1) := by omega
        simp only [hNot, ↓reduceDIte]
        have hSub : ((t + 1) + j.val) - (t + 1) = j.val := by omega
        have hFin : (⟨((t + 1) + j.val) - (t + 1), by omega⟩ : Fin (12 * r)) = j := Fin.ext hSub
        rw [hFin]
      · have hAllX : (∀ i : Fin (t + 1),
            (joinInputs xB yB) ⟨i.val, by omega⟩ = true) ↔
            (∀ i : Fin (t + 1), xB i = true) := by
          constructor
          · intro hAll i
            have hi := hAll i
            dsimp only [joinInputs] at hi
            simp only [i.isLt, ↓reduceDIte] at hi
            exact hi
          · intro hAll i
            dsimp only [joinInputs]
            simp only [i.isLt, ↓reduceDIte]
            exact hAll i
        by_cases hAll : ∀ i : Fin (t + 1), xB i = true
        · rw [decide_eq_true (hAllX.mpr hAll), show b2z true = 1 from rfl]
          symm
          exact Finset.prod_eq_one fun i _ => by
            rw [hAll i]; rfl
        · have hNotAll : ¬ ∀ i : Fin (t + 1), (joinInputs xB yB) ⟨i.val, by omega⟩ = true :=
            fun h => hAll (hAllX.mp h)
          rw [decide_eq_false hNotAll, show b2z false = 0 from rfl]
          push Not at hAll
          rcases hAll with ⟨i₀, hi₀⟩
          have hi₀F : xB i₀ = false := Bool.eq_false_iff.mpr hi₀
          symm
          refine Finset.prod_eq_zero (Finset.mem_univ i₀) ?_
          rw [hi₀F]; rfl
    obtain ⟨htLe, C_res, hC_res⟩ :=
      xorAndDag_conj_direct_sum_elim t C g_func h_func 0 rfl hCompZ
    let D_dag := xorAndDag0ToSinkTwoDag C_res
    have hDagEval : ∀ yZ : SinkTwo.X (12 * r), dagEval D_dag yZ = hc4DirectSum r yZ := by
      intro yZ
      rw [dagEval_xorAndDag0ToSinkTwoDag, hC_res yZ]
    have hResGe : 8 * r + 1 ≤ D.changeCount - t :=
      (hc4_direct_sum_mod8_bound hr).1 D_dag hDagEval
    omega
  refine ⟨hPerDec, ?_⟩
  rw [PanelCost.one (hc4ConjHybrid r t)]
  have hEx : (PanelCost.costs (hc4ConjHybrid r t)).Nonempty := by
    obtain ⟨D₀, hD₀⟩ := decider_universal ((t + 1) + 12 * r) (hc4ConjHybrid r t)
    exact ⟨D₀.changeCount, D₀, rfl, hD₀⟩
  obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
  change D₀.changeCount = PanelCost.andCost (hc4ConjHybrid r t) at hD₀C
  rw [← hD₀C]
  exact hPerDec D₀ hD₀E

/-! ## 5.2 Obelisk Fibre-Collision + Two-Point Idempotent Prefix Restriction (`3q/2 - d` & `5n/4 - d`) -/

/-- A subset `V ⊆ (Fin q → ZMod 2)` is an `𝔽₂`-linear subspace iff `0 ∈ V` and `V` is closed under `+`. -/
def IsLinearSubspaceF2 {q : ℕ} (V : Finset (Fin q → ZMod 2)) : Prop :=
  (0 : Fin q → ZMod 2) ∈ V ∧ ∀ u ∈ V, ∀ v ∈ V, u + v ∈ V

/-- A Boolean function `g : (Fin q → ZMod 2) → ZMod 2` is a `d`-dimensional **directional affine
    disperser** iff on every affine flat `a + V` of dimension `≥ d` (`IsLinearSubspaceF2 V` and
    `2 ^ d ≤ V.card`), every nonzero in-flat direction `h ∈ V` (`h ≠ 0`) has a **nonconstant**
    directional derivative `v ↦ g ((a + v) + h) + g (a + v)` across `v ∈ V`. -/
def IsDirectionalDisperser (q d : ℕ) (g : (Fin q → ZMod 2) → ZMod 2) : Prop :=
  ∀ (V : Finset (Fin q → ZMod 2)),
    IsLinearSubspaceF2 V →
    2 ^ d ≤ V.card →
    ∀ (a h : Fin q → ZMod 2), h ∈ V → h ≠ 0 →
      ∃ v₁ ∈ V, ∃ v₂ ∈ V,
        g ((a + v₁) + h) + g (a + v₁) ≠ g ((a + v₂) + h) + g (a + v₂)

/-- Homogeneous `p`-row linear parity map `(Fin q → ZMod 2) →+ (Fin p → ZMod 2)`. -/
def maskHom {p q : ℕ} (M : Fin p → Fin q → ZMod 2) :
    (Fin q → ZMod 2) →+ (Fin p → ZMod 2) where
  toFun v j := SinkTwo.dot (M j) v
  map_zero' := by funext j; simp [SinkTwo.dot]
  map_add' v₁ v₂ := by funext j; exact SinkTwo.dotRight (M j) v₁ v₂

/-- Kernel `Finset` of `maskHom M` (`{v : Fin q → ZMod 2 | ∀ j : Fin p, dot (M j) v = 0}`). -/
def maskKerFinset {p q : ℕ} (M : Fin p → Fin q → ZMod 2) : Finset (Fin q → ZMod 2) :=
  Finset.univ.filter (fun v => maskHom M v = 0)

private lemma mem_maskKerFinset_iff {p q : ℕ} (M : Fin p → Fin q → ZMod 2)
    (v : Fin q → ZMod 2) :
    v ∈ maskKerFinset M ↔ ∀ j : Fin p, SinkTwo.dot (M j) v = 0 := by
  simp only [maskKerFinset, Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h j => congrFun h j, fun h => funext h⟩

private lemma isLinearSubspaceF2_maskKerFinset {p q : ℕ} (M : Fin p → Fin q → ZMod 2) :
    IsLinearSubspaceF2 (maskKerFinset M) := by
  refine ⟨?_, ?_⟩
  · simp [maskKerFinset]
  · intro u hu v hv
    simp only [maskKerFinset, Finset.mem_filter, Finset.mem_univ, true_and] at hu hv ⊢
    rw [map_add, hu, hv, add_zero]

private lemma card_maskKerFinset_ge {p q d : ℕ} (M : Fin p → Fin q → ZMod 2)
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
        have hzMem : z ∈ Sw := hz
        have hzEq : maskHom M z = w := (Finset.mem_filter.mp hzMem).2
        show z + z₀ ∈ maskKerFinset M
        rw [maskKerFinset, Finset.mem_filter]
        exact ⟨Finset.mem_univ _, by rw [map_add, hzEq, hz₀Eq, vec_add_self_zero w]⟩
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
  have hMulLe : 2 ^ p * 2 ^ d ≤ 2 ^ p * (maskKerFinset M).card := le_trans hPowLe hSumLe
  exact Nat.le_of_mul_le_mul_left hMulLe (Nat.pos_of_ne_zero (pow_ne_zero p (by decide)))

private lemma zmod2_mul_add_const (u κ : ZMod 2) :
    u * (u + κ) = (1 + κ) * u := by
  rcases SinkTwo.bit u with rfl | rfl <;>
    rcases SinkTwo.bit κ with rfl | rfl <;>
    decide

private lemma zmod2_eq_add_of_add_eq {x y κ : ZMod 2} (h : x + y = κ) :
    y = x + κ := by
  calc y = (x + x) + y := by rw [CharTwo.add_self_eq_zero, zero_add]
    _ = x + (x + y) := by abel
    _ = x + κ := by rw [h]

/-- **Obelisk Two-Point Idempotent Prefix Restriction Algorithm**:
    Given `C : XorAndDag 0 q s`, any basepoint `a` and shift `h`, and any prefix length `p ≤ s`,
    constructs `p` linear equations `M : Fin p → Fin q → ZMod 2` vanishing on `h` (so both `a` and
    `a + h` remain in the affine flat `a + maskKerFinset M`) together with affine wire coefficients
    `(cW, αW)` linearizing all `p` prefix gates of `C` simultaneously on `a + maskKerFinset M`. -/
private theorem prefix_idempotent_flat_linearization {q s : ℕ}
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
        (mem_maskKerFinset_iff Fin.elim0 h).mpr fun j => Fin.elim0 j,
        fun _ _ i => Fin.elim0 i⟩
  | p + 1, hp1 => by
      have hp : p ≤ s := Nat.le_of_succ_le hp1
      obtain ⟨M, cW, αW, hhM, hLinP⟩ := prefix_idempotent_flat_linearization C a h p hp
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
              have hREq := zmod2_eq_add_of_add_eq hSumConst
              rw [hREq, zmod2_mul_add_const]
              unfold SinkTwo.dot
              simp only [mul_add, Finset.mul_sum, mul_assoc]
      obtain ⟨mNew, cNew, αNew, hmNewH, hmNewProd⟩ := hStepGate
      let M' : Fin (p + 1) → Fin q → ZMod 2 := Fin.snoc M mNew
      let cW' : Fin (p + 1) → ZMod 2 := Fin.snoc cW cNew
      let αW' : Fin (p + 1) → Fin q → ZMod 2 := Fin.snoc αW αNew
      have hhM' : h ∈ maskKerFinset M' := by
        rw [mem_maskKerFinset_iff] at hhM ⊢
        intro j
        induction j using Fin.lastCases with
        | last => simpa [M'] using hmNewH
        | cast i => simpa [M'] using hhM i
      refine ⟨M', cW', αW', hhM', fun v hvM' i => ?_⟩
      have hvAll := (mem_maskKerFinset_iff M' v).mp hvM'
      have hvM : v ∈ maskKerFinset M :=
        (mem_maskKerFinset_iff M v).mpr fun j => by simpa [M'] using hvAll j.castSucc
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

private lemma fin_sum_split_prefix_suffix {p t s : ℕ} (hpt : p + t ≤ s)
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

/-- **5.2a Native Obelisk Fibre-Collision Directional-Affine-Disperser Theorem (`3 * q ≤ 2 * s + 2 * d`)**:
    First-ever Lean 4.36.0 kernel proof of the `⌈3q/2⌉ - d` directional affine disperser lower bound,
    explicitly driven by `Obelisk.recovery_iff_constant_on_fibres`:
    Every `C : XorAndDag 0 q s` computing `g` where `IsDirectionalDisperser q d g` (`d ≤ q`) satisfies
    **`3 * q ≤ 2 * s + 2 * d`**. -/
theorem obelisk_directional_disperser_xorAndDag_bound {q d s : ℕ}
    (hdq : d ≤ q)
    {g : (Fin q → ZMod 2) → ZMod 2} (hDisp : IsDirectionalDisperser q d g)
    (C : XorAndDag 0 q s) (hEval : ∀ z : Fin q → ZMod 2, C.eval Fin.elim0 z = g z) :
    3 * q ≤ 2 * s + 2 * d := by
  by_contra hNotGe
  have hLt : 2 * s + 2 * d < 3 * q := Nat.lt_of_not_le hNotGe
  have hqPos : 1 ≤ q := by omega
  let prefEval (p : ℕ) (hp : p ≤ s) (f : AffForm 0 q s) (z : Fin q → ZMod 2) : ZMod 2 :=
    f.c + (∑ u : Fin q, f.cy u * z u) +
      (∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ *
        C.runWires Fin.elim0 z ⟨i.val, lt_of_lt_of_le i.isLt hp⟩)
  have hPrefAff : ∀ (p : ℕ) (hp : p ≤ s) (a : Fin q → ZMod 2)
      (M : Fin p → Fin q → ZMod 2) (cW : Fin p → ZMod 2) (αW : Fin p → Fin q → ZMod 2),
      (∀ v ∈ maskKerFinset M, ∀ i : Fin p,
        C.runWires Fin.elim0 (a + v) ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ =
          cW i + SinkTwo.dot (αW i) (a + v)) →
      ∀ f : AffForm 0 q s, ∃ (cF : ZMod 2) (αF : Fin q → ZMod 2),
        ∀ v ∈ maskKerFinset M, prefEval p hp f (a + v) = cF + SinkTwo.dot αF (a + v) := by
    intro p hp a M cW αW hLin f
    refine ⟨f.c + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * cW i,
      fun u => f.cy u + ∑ i : Fin p, f.cg ⟨i.val, lt_of_lt_of_le i.isLt hp⟩ * αW i u,
      fun v hv => ?_⟩
    dsimp only [prefEval]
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
  by_cases hsLe : s ≤ q - d
  · -- Case A (`s ≤ q - d`): Linearize ALL `s` gates on a `≥ d`-flat containing a nonzero `h₀`
    let h₀ : Fin q → ZMod 2 := fun u => if u = ⟨0, hqPos⟩ then 1 else 0
    have hh₀Ne : h₀ ≠ 0 := by
      intro hEq
      have hAt0 := congrFun hEq ⟨0, hqPos⟩
      simp [h₀] at hAt0
    obtain ⟨M, cW, αW, hh₀M, hLinS⟩ :=
      prefix_idempotent_flat_linearization C 0 h₀ s le_rfl
    obtain ⟨cOut, αOut, hOutAff⟩ := hPrefAff s le_rfl 0 M cW αW hLinS C.outForm
    have hSubsp := isLinearSubspaceF2_maskKerFinset M
    have hCardGe : 2 ^ d ≤ (maskKerFinset M).card := card_maskKerFinset_ge M (by omega)
    obtain ⟨v₁, hv₁, v₂, hv₂, hDiffNe⟩ := hDisp (maskKerFinset M) hSubsp hCardGe 0 h₀ hh₀M hh₀Ne
    apply hDiffNe
    have hEvalEqPref : ∀ z : Fin q → ZMod 2, g z = prefEval s le_rfl C.outForm z := by
      intro z
      rw [← hEval z]
      unfold XorAndDag.eval AffForm.eval
      dsimp only [prefEval]
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
    have hDerivConst : ∀ v ∈ maskKerFinset M,
        g ((0 + v) + h₀) + g (0 + v) = SinkTwo.dot αOut h₀ := by
      intro v hv
      have hvh : v + h₀ ∈ maskKerFinset M := hSubsp.2 v hv h₀ hh₀M
      have h1 : g ((0 + v) + h₀) = cOut + SinkTwo.dot αOut (0 + (v + h₀)) := by
        rw [show (0 + v) + h₀ = 0 + (v + h₀) by abel, hEvalEqPref, hOutAff (v + h₀) hvh]
      have h2 : g (0 + v) = cOut + SinkTwo.dot αOut (0 + v) := by
        rw [hEvalEqPref, hOutAff v hv]
      rw [h1, h2, zero_add, zero_add, SinkTwo.dotRight]
      calc (cOut + (SinkTwo.dot αOut v + SinkTwo.dot αOut h₀)) + (cOut + SinkTwo.dot αOut v)
          = (cOut + cOut) + (SinkTwo.dot αOut v + SinkTwo.dot αOut v) + SinkTwo.dot αOut h₀ := by abel
        _ = SinkTwo.dot αOut h₀ := by simp only [CharTwo.add_self_eq_zero, zero_add]
    rw [hDerivConst v₁ hv₁, hDerivConst v₂ hv₂]
  · -- Case B (`q - d < s`): Split into prefix `p = q - d` and suffix `r = s - p` with `2 * r < q`
    let p : ℕ := q - d
    let r : ℕ := s - p
    have hpLeS : p ≤ s := by omega
    have hprEq : p + r = s := by omega
    have hpdEq : p + d = q := by omega
    have h2rLtQ : 2 * r < q := by omega
    let suffixObs (z : Fin q → ZMod 2) : Fin r → ZMod 2 × ZMod 2 :=
      fun j =>
        (prefEval p hpLeS (C.leftOp ⟨p + j.val, by omega⟩) z,
         prefEval p hpLeS (C.rightOp ⟨p + j.val, by omega⟩) z)
    -- Native Obelisk `Obelisk.recovery_iff_constant_on_fibres` certifies an exact fibre collision `a ≠ b`:
    have hNotRec : ¬ ∃ dec : { y // ∃ z : Fin q → ZMod 2, suffixObs z = y } → (Fin q → ZMod 2),
        ∀ z : Fin q → ZMod 2, dec ⟨suffixObs z, z, rfl⟩ = id z := by
      intro hRec
      have hInj : Function.Injective suffixObs :=
        (Obelisk.recovery_iff_constant_on_fibres suffixObs id).mp hRec
      have hCardLe := Fintype.card_le_of_injective suffixObs hInj
      have hDom : Fintype.card (Fin q → ZMod 2) = 2 ^ q := by
        rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]
      have hCod : Fintype.card (Fin r → ZMod 2 × ZMod 2) = 2 ^ (2 * r) := by
        rw [Fintype.card_fun, Fintype.card_prod, ZMod.card 2, Fintype.card_fin,
          show 2 * 2 = 2 ^ 2 from rfl, ← pow_mul]
      rw [hDom, hCod] at hCardLe
      have hExpLe := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hCardLe
      omega
    have hNotConstFibre : ¬ ∀ a b : Fin q → ZMod 2, suffixObs a = suffixObs b → id a = id b :=
      fun hConst => hNotRec ((Obelisk.recovery_iff_constant_on_fibres suffixObs id).mpr hConst)
    push Not at hNotConstFibre
    obtain ⟨a, b, hObsAB, habNe⟩ := hNotConstFibre
    dsimp only [id] at habNe
    have hVecTwo : ∀ w : Fin q → ZMod 2, w + w = 0 := vec_add_self_zero
    let h : Fin q → ZMod 2 := a + b
    have hhNe : h ≠ 0 := by
      intro hh0
      apply habNe
      have h1 : (a + b) + b = a + (b + b) := by abel
      rw [show a + b = h from rfl, hh0, zero_add, hVecTwo b, add_zero] at h1
      exact h1.symm
    have hahEqB : a + h = b := by
      dsimp only [h]
      calc a + (a + b) = (a + a) + b := by abel
        _ = b := by rw [hVecTwo a, zero_add]
    -- Linearize the `p = q - d` prefix gates on an affine `≥ d`-flat containing `{a, b = a + h}`:
    obtain ⟨M, cW, αW, hhM, hLinP⟩ :=
      prefix_idempotent_flat_linearization C a h p hpLeS
    have hSubsp := isLinearSubspaceF2_maskKerFinset M
    have hCardGe : 2 ^ d ≤ (maskKerFinset M).card := card_maskKerFinset_ge M (by omega)
    -- Every `prefEval p hpLeS f` has constant `+ h` derivative `= prefEval f b + prefEval f a` on `a + maskKerFinset M`:
    have hPrefShift : ∀ (f : AffForm 0 q s), ∀ v ∈ maskKerFinset M,
        prefEval p hpLeS f ((a + v) + h) + prefEval p hpLeS f (a + v) =
          prefEval p hpLeS f b + prefEval p hpLeS f a := by
      intro f v hv
      obtain ⟨cF, αF, hfAff⟩ := hPrefAff p hpLeS a M cW αW hLinP f
      have hvh : v + h ∈ maskKerFinset M := hSubsp.2 v hv h hhM
      have h0M : (0 : Fin q → ZMod 2) ∈ maskKerFinset M := hSubsp.1
      have h1 : prefEval p hpLeS f ((a + v) + h) = cF + SinkTwo.dot αF (a + (v + h)) := by
        rw [show (a + v) + h = a + (v + h) by abel, hfAff (v + h) hvh]
      have h2 : prefEval p hpLeS f (a + v) = cF + SinkTwo.dot αF (a + v) := hfAff v hv
      have h3 : prefEval p hpLeS f b = cF + SinkTwo.dot αF (a + h) := by
        rw [← hahEqB, hfAff h hhM]
      have h4 : prefEval p hpLeS f a = cF + SinkTwo.dot αF a := by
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
    -- Because `suffixObs a = suffixObs b`, all suffix prefix-operands are `+ h`-invariant on `a + maskKerFinset M`:
    have hSufInv : ∀ v ∈ maskKerFinset M, ∀ j : Fin r,
        C.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩ =
          C.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩ := by
      intro v hv
      suffices ∀ t : ℕ, ∀ j : Fin r, j.val < t →
          C.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩ =
            C.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩ from
        fun j => this r j j.isLt
      intro t
      induction t with
      | zero => intro _ hlt; exact absurd hlt (Nat.not_lt_zero _)
      | succ t ih =>
          intro j hlt
          by_cases hjLt : j.val < t
          · exact ih j hjLt
          · have hjEqT : j.val = t := by omega
            let idxJ : Fin s := ⟨p + j.val, by omega⟩
            have hEvalSplit : ∀ (f : AffForm 0 q s), f.TriAt idxJ → ∀ z : Fin q → ZMod 2,
                f.eval Fin.elim0 z (C.runWires Fin.elim0 z) =
                  prefEval p hpLeS f z +
                    ∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                      C.runWires Fin.elim0 z ⟨p + u.val, by omega⟩ := by
              intro f hfTri z
              unfold AffForm.eval
              dsimp only [prefEval]
              simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
              rw [fin_sum_split_prefix_suffix (p := p) (t := j.val) (s := s) (by omega)
                (fun k => f.cg k * C.runWires Fin.elim0 z k)
                (fun k hk => by rw [hfTri k hk, zero_mul]),
                ← add_assoc]
            have hObsJ := congrFun hObsAB j
            have hPrefLEq : prefEval p hpLeS (C.leftOp idxJ) ((a + v) + h) =
                prefEval p hpLeS (C.leftOp idxJ) (a + v) := by
              have hEqAB : prefEval p hpLeS (C.leftOp idxJ) b =
                  prefEval p hpLeS (C.leftOp idxJ) a := (congrArg Prod.fst hObsJ).symm
              have hSh := hPrefShift (C.leftOp idxJ) v hv
              rw [hEqAB, CharTwo.add_self_eq_zero] at hSh
              exact ((zmod2_eq_add_of_add_eq hSh).trans (add_zero _)).symm
            have hPrefREq : prefEval p hpLeS (C.rightOp idxJ) ((a + v) + h) =
                prefEval p hpLeS (C.rightOp idxJ) (a + v) := by
              have hEqAB : prefEval p hpLeS (C.rightOp idxJ) b =
                  prefEval p hpLeS (C.rightOp idxJ) a := (congrArg Prod.snd hObsJ).symm
              have hSh := hPrefShift (C.rightOp idxJ) v hv
              rw [hEqAB, CharTwo.add_self_eq_zero] at hSh
              exact ((zmod2_eq_add_of_add_eq hSh).trans (add_zero _)).symm
            have hTailEq : ∀ f : AffForm 0 q s,
                (∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                  C.runWires Fin.elim0 ((a + v) + h) ⟨p + u.val, by omega⟩) =
                (∑ u : Fin j.val, f.cg ⟨p + u.val, by omega⟩ *
                  C.runWires Fin.elim0 (a + v) ⟨p + u.val, by omega⟩) := by
              intro f
              refine Finset.sum_congr rfl fun u _ => ?_
              have huJ : u.val < r := lt_trans u.isLt j.isLt
              have huT : u.val < t := by omega
              rw [ih ⟨u.val, huJ⟩ huT]
            rw [C.runWires_spec Fin.elim0 ((a + v) + h) idxJ,
                C.runWires_spec Fin.elim0 (a + v) idxJ,
                hEvalSplit (C.leftOp idxJ) (C.triL idxJ),
                hEvalSplit (C.leftOp idxJ) (C.triL idxJ),
                hEvalSplit (C.rightOp idxJ) (C.triR idxJ),
                hEvalSplit (C.rightOp idxJ) (C.triR idxJ),
                hPrefLEq, hPrefREq, hTailEq, hTailEq]
    -- Now `g ((a + v) + h) + g (a + v)` cancels all `r` suffix wires identically across `v ∈ maskKerFinset M`!
    obtain ⟨v₁, hv₁, v₂, hv₂, hDiffNe⟩ := hDisp (maskKerFinset M) hSubsp hCardGe a h hhM hhNe
    apply hDiffNe
    have hOutSplit : ∀ z : Fin q → ZMod 2,
        g z = prefEval p hpLeS C.outForm z +
          ∑ j : Fin r, C.outForm.cg ⟨p + j.val, by omega⟩ *
            C.runWires Fin.elim0 z ⟨p + j.val, by omega⟩ := by
      intro z
      rw [← hEval z]
      unfold XorAndDag.eval AffForm.eval
      dsimp only [prefEval]
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
      rw [fin_sum_split_prefix_suffix (p := p) (t := r) (s := s) (by omega)
        (fun k => C.outForm.cg k * C.runWires Fin.elim0 z k)
        (fun k hk => absurd hk (Nat.not_le_of_lt (by have := k.isLt; omega))),
        ← add_assoc]
    have hOutDerivConst : ∀ v ∈ maskKerFinset M,
        g ((a + v) + h) + g (a + v) =
          prefEval p hpLeS C.outForm b + prefEval p hpLeS C.outForm a := by
      intro v hv
      have hSumSufEq :
          (∑ j : Fin r, C.outForm.cg ⟨p + j.val, by omega⟩ *
            C.runWires Fin.elim0 ((a + v) + h) ⟨p + j.val, by omega⟩) =
          (∑ j : Fin r, C.outForm.cg ⟨p + j.val, by omega⟩ *
            C.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩) := by
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [hSufInv v hv j]
      rw [hOutSplit ((a + v) + h), hOutSplit (a + v), hSumSufEq]
      let S_suf := ∑ j : Fin r, C.outForm.cg ⟨p + j.val, by omega⟩ *
        C.runWires Fin.elim0 (a + v) ⟨p + j.val, by omega⟩
      change (prefEval p hpLeS C.outForm ((a + v) + h) + S_suf) +
        (prefEval p hpLeS C.outForm (a + v) + S_suf) = _
      have hGroup : (prefEval p hpLeS C.outForm ((a + v) + h) + S_suf) +
          (prefEval p hpLeS C.outForm (a + v) + S_suf) =
          (prefEval p hpLeS C.outForm ((a + v) + h) + prefEval p hpLeS C.outForm (a + v)) +
            (S_suf + S_suf) := by abel
      rw [hGroup, CharTwo.add_self_eq_zero, add_zero]
      exact hPrefShift C.outForm v hv
    rw [hOutDerivConst v₁ hv₁, hOutDerivConst v₂ hv₂]

/-- **5.2b Native `PanelCost.J 1` Directional Affine Disperser Lower Bound (`3 * q ≤ 2 * J 1 + 2 * d`)**:
    Every `d`-dimensional directional affine disperser `g : (Fin q → ZMod 2) → ZMod 2` (`d ≤ q`)
    satisfies **`3 * q ≤ 2 * PanelCost.J 1 gBool + 2 * d`** (`⌈3q/2⌉ - d ≤ PanelCost.J 1 gBool`). -/
theorem obelisk_directional_disperser_three_halves_bound {q d : ℕ}
    (hdq : d ≤ q)
    {g : (Fin q → ZMod 2) → ZMod 2} (hDisp : IsDirectionalDisperser q d g) :
    let gBool : Perp.Question (PanelCost.Input q) := fun y => z2b (g (fun j => b2z (y j)))
    (∀ D : Decider q, (∀ y : PanelCost.Input q, D.eval y = gBool y) →
      3 * q ≤ 2 * D.changeCount + 2 * d) ∧
    3 * q ≤ 2 * PanelCost.J 1 gBool + 2 * d := by
  intro gBool
  have hPerDec : ∀ D : Decider q, (∀ y : PanelCost.Input q, D.eval y = gBool y) →
      3 * q ≤ 2 * D.changeCount + 2 * d := by
    intro D hDEval
    obtain ⟨C, hCEval⟩ := decider_to_xorAndDag0 D
    have hCZ : ∀ z : Fin q → ZMod 2, C.eval Fin.elim0 z = g z := by
      intro z
      let yB : Fin q → Bool := fun j => z2b (z j)
      have hyEq : (fun j => b2z (yB j)) = z := funext fun j => b2z_z2b (z j)
      rw [← hyEq, hCEval yB, hDEval yB]
      dsimp only [gBool]
      rw [b2z_z2b, hyEq]
    exact obelisk_directional_disperser_xorAndDag_bound hdq hDisp C hCZ
  refine ⟨hPerDec, ?_⟩
  rw [PanelCost.one gBool]
  have hEx : (PanelCost.costs gBool).Nonempty := by
    obtain ⟨D₀, hD₀⟩ := decider_universal q gBool
    exact ⟨D₀.changeCount, D₀, rfl, hD₀⟩
  obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
  change D₀.changeCount = PanelCost.andCost gBool at hD₀C
  rw [← hD₀C]
  exact hPerDec D₀ hD₀E

/-- **5.2c `5n/4 - d` Obelisk Disperser-Conjunction Transfer Theorem (`2 * n + q ≤ 2 * J 1 + 2 * d + 2`)**:
    Transfers `obelisk_directional_disperser_xorAndDag_bound` through `xorAndDag_conj_direct_sum_elim`
    onto `F_n(z) = xor (gBool y) (∀ i < n - q, x_i = true)` for any `d ≤ q` and `q + 1 ≤ n`:
    **`2 * n + q ≤ 2 * PanelCost.J 1 F_n + 2 * d + 2`** (yielding `5n/4 - d - O(1)` at `q = ⌊n/2⌋`). -/
theorem obelisk_disperser_conj_five_quarters_transfer {q d n : ℕ}
    (hdq : d ≤ q) (hn : q + 1 ≤ n)
    {g : (Fin q → ZMod 2) → ZMod 2} (hDisp : IsDirectionalDisperser q d g) :
    let F_n : Perp.Question (PanelCost.Input n) := fun z =>
      xor (z2b (g (fun j : Fin q => b2z (z ⟨(n - q) + j.val, by omega⟩))))
        (decide (∀ i : Fin (n - q), z ⟨i.val, by omega⟩ = true))
    (∀ D : Decider n, (∀ z : PanelCost.Input n, D.eval z = F_n z) →
      2 * n + q ≤ 2 * D.changeCount + 2 * d + 2) ∧
    2 * n + q ≤ 2 * PanelCost.J 1 F_n + 2 * d + 2 := by
  intro F_n
  let t : ℕ := n - q - 1
  have hSplitN : (t + 1) + q = n := by dsimp [t]; omega
  have hSplitHelper : ∀ (m : ℕ) (hEq : m + q = n) (D₀ : Decider n),
      ∃ C : XorAndDag m q D₀.changeCount,
        ∀ (x : Fin m → Bool) (y : Fin q → Bool),
          C.eval (fun i => b2z (x i)) (fun j => b2z (y j)) =
            b2z (D₀.eval (fun idx => (joinInputs x y) (idx.cast hEq.symm))) := by
    intro m hEq D₀; subst hEq; exact decider_to_xorAndDag D₀
  have hPerDec : ∀ D : Decider n, (∀ z : PanelCost.Input n, D.eval z = F_n z) →
      2 * n + q ≤ 2 * D.changeCount + 2 * d + 2 := by
    intro D hDEval
    obtain ⟨C, hCEval⟩ := hSplitHelper (t + 1) hSplitN D
    let h_func : (Fin q → ZMod 2) → ZMod 2 := fun _ => 1
    have hCompZ : ∀ (xZ : Fin (t + 1) → ZMod 2) (yZ : Fin q → ZMod 2),
        C.eval xZ yZ = g yZ + (∏ i : Fin (t + 1), xZ i) * h_func yZ := by
      intro xZ yZ
      let xB : Fin (t + 1) → Bool := fun i => z2b (xZ i)
      let yB : Fin q → Bool := fun j => z2b (yZ j)
      let zIn : PanelCost.Input n := fun idx => (joinInputs xB yB) (idx.cast hSplitN.symm)
      have hxEq : (fun i => b2z (xB i)) = xZ := funext fun i => b2z_z2b (xZ i)
      have hyEq : (fun j => b2z (yB j)) = yZ := funext fun j => b2z_z2b (yZ j)
      rw [← hxEq, ← hyEq, hCEval xB yB]
      change b2z (D.eval zIn) = _
      rw [hDEval zIn]
      dsimp only [F_n, h_func]
      have hB2zXor : ∀ a b : Bool, b2z (xor a b) = b2z a + b2z b := fun a b => by
        cases a <;> cases b <;> rfl
      rw [hB2zXor, b2z_z2b, mul_one]
      congr 1
      · congr 1; funext j
        have hCast : zIn ⟨(n - q) + j.val, by omega⟩ = yB j := by
          dsimp only [zIn, joinInputs, Fin.cast]
          have hnot : ¬ ((n - q) + j.val < t + 1) := by omega
          simp only [hnot, ↓reduceDIte]
          congr 1; ext; dsimp; omega
        rw [hCast]
      · have hAllX : (∀ i : Fin (n - q), zIn ⟨i.val, by omega⟩ = true) ↔
            (∀ i : Fin (t + 1), xB i = true) := by
          constructor
          · intro hAll i
            have hi := hAll ⟨i.val, by omega⟩
            dsimp only [zIn, joinInputs, Fin.cast] at hi
            simp only [i.isLt, ↓reduceDIte] at hi
            exact hi
          · intro hAll i
            have hlt : i.val < t + 1 := by omega
            dsimp only [zIn, joinInputs, Fin.cast]
            simp only [hlt, ↓reduceDIte]
            exact hAll ⟨i.val, hlt⟩
        by_cases hAll : ∀ i : Fin (t + 1), xB i = true
        · rw [decide_eq_true (hAllX.mpr hAll), show b2z true = 1 from rfl]
          symm
          exact Finset.prod_eq_one fun i _ => by rw [hAll i]; rfl
        · have hNotN : ¬ ∀ i : Fin (n - q), zIn ⟨i.val, by omega⟩ = true :=
            fun h => hAll (hAllX.mp h)
          rw [decide_eq_false hNotN, show b2z false = 0 from rfl]
          push Not at hAll
          rcases hAll with ⟨i₀, hi₀⟩
          have hi₀F : xB i₀ = false := Bool.eq_false_iff.mpr hi₀
          symm
          exact Finset.prod_eq_zero (Finset.mem_univ i₀) (by rw [hi₀F]; rfl)
    obtain ⟨htLe, C_res, hC_res⟩ :=
      xorAndDag_conj_direct_sum_elim t C g h_func 0 rfl hCompZ
    have hDispRes : 3 * q ≤ 2 * (D.changeCount - t) + 2 * d :=
      obelisk_directional_disperser_xorAndDag_bound hdq hDisp C_res hC_res
    omega
  refine ⟨hPerDec, ?_⟩
  rw [PanelCost.one F_n]
  have hEx : (PanelCost.costs F_n).Nonempty := by
    obtain ⟨D₀, hD₀⟩ := decider_universal n F_n
    exact ⟨D₀.changeCount, D₀, rfl, hD₀⟩
  obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
  change D₀.changeCount = PanelCost.andCost F_n at hD₀C
  rw [← hD₀C]
  exact hPerDec D₀ hD₀E

/-! ## 5.3 All-`k` Arbitrary-Precision Spectral Collision & 1-Bit Native Obelisk Recovery -/

/-- `(2 * k + 3)`-bit input/frequency space `ZMod 2 × (Fin (k + 1) → ZMod 2) × (Fin (k + 1) → ZMod 2)`. -/
abbrev PrecDomain (k : ℕ) : Type :=
  SinkTwo.K × SinkTwo.X (k + 1) × SinkTwo.X (k + 1)

def precModeBit (μ : Bool) : SinkTwo.K :=
  if μ then 1 else 0

def precModeVec (k : ℕ) (μ : Bool) : SinkTwo.X (k + 1) :=
  fun i => if i = ⟨0, Nat.succ_pos k⟩ then precModeBit μ else 0

/-- Mode-indexed pair `(f_k, g_k)` on `2 * k + 3` bits (`k = 1 ⇒ 5` bits of `Sink.lean`,
    `k = 2 ⇒ 7` bits of `SinkRankTwo.PairCase`, generalized to **all** `k : ℕ`):
    - `μ = false`: `f_k(a, b, c) = a * ∑_{i ≤ k} b_i * c_i`
    - `μ = true`:  `g_k(a, b, c) = a * ∑_{i ≤ k} b_i * c_i + (1 + a) * b_0`. -/
def precFamily (k : ℕ) (μ : Bool) (z : PrecDomain k) : SinkTwo.K :=
  z.1 * (∑ i : Fin (k + 1), z.2.1 i * z.2.2 i) +
    (1 + z.1) * precModeBit μ * z.2.1 ⟨0, Nat.succ_pos k⟩

def precDot (k : ℕ) (ξ z : PrecDomain k) : SinkTwo.K :=
  ξ.1 * z.1 + SinkTwo.dot ξ.2.1 z.2.1 + SinkTwo.dot ξ.2.2 z.2.2

/-- Exact Walsh transform of `precFamily k μ` on `PrecDomain k`. -/
def walshPrec (k : ℕ) (μ : Bool) (ξ : PrecDomain k) : ℤ :=
  ∑ z : PrecDomain k, SinkTwo.sg (precFamily k μ z + precDot k ξ z)

/-- Normalized Walsh quotient `W_{k, μ}(ξ) / 2^{k + 1}`:
    `\widehat{W}_{k, μ}(u, v, w) = (-1)^{u + v · w} + 2^{k + 1} [v = precModeVec k μ ∧ w = 0]`. -/
def normWalshPrec (k : ℕ) (μ : Bool) (ξ : PrecDomain k) : ℤ :=
  SinkTwo.sg (ξ.1 + ∑ i : Fin (k + 1), ξ.2.1 i * ξ.2.2 i) +
    (2 : ℤ) ^ (k + 1) * (if ξ.2.1 = precModeVec k μ ∧ ξ.2.2 = 0 then 1 else 0)

/-- Modulo-`2^{k + 1}` normalized Walsh residue table across all `2^{2k + 3}` frequencies. -/
def shortResiduePrec (k : ℕ) (μ : Bool) (ξ : PrecDomain k) : ℤ :=
  normWalshPrec k μ ξ % ((2 : ℤ) ^ (k + 1))

/-- Single next DC bit (`ξ = 0`) repairing the `2^{k + 1}`-precision spectral collision for all `k`. -/
def extraBitPrec (k : ℕ) (μ : Bool) : Bool :=
  decide (normWalshPrec k μ 0 = 1 + (2 : ℤ) ^ (k + 1))

private lemma dot_eq_zero_fun_iff {m : ℕ} (u : SinkTwo.X m) :
    (fun x : SinkTwo.X m => SinkTwo.dot u x) = 0 ↔ u = 0 := by
  constructor
  · intro h
    funext i
    have hi := congrFun h (fun j => if j = i then 1 else 0)
    dsimp only [SinkTwo.dot, Pi.zero_apply] at hi
    rw [Finset.sum_eq_single i
      (fun j _ hj => by simp [hj])
      (fun hAbs => False.elim (hAbs (Finset.mem_univ i)))] at hi
    simpa using hi
  · intro h
    subst h
    funext x
    simp [SinkTwo.dot]

/-- **5.3a Exact All-`k` Walsh Closed-Form Factorization (`walshPrec_eq_pow_mul_normWalshPrec`)**:
    For **every** `k : ℕ`, `μ : Bool`, and `ξ : PrecDomain k`,
    `walshPrec k μ ξ = 2 ^ (k + 1) * normWalshPrec k μ ξ`. -/
theorem walshPrec_eq_pow_mul_normWalshPrec (k : ℕ) (μ : Bool) (ξ : PrecDomain k) :
    walshPrec k μ ξ = (2 : ℤ) ^ (k + 1) * normWalshPrec k μ ξ := by
  unfold walshPrec
  rw [Fintype.sum_prod_type]
  have hUnivK : (Finset.univ : Finset SinkTwo.K) = {0, 1} := by decide
  rw [hUnivK, Finset.sum_pair (by decide : (0 : SinkTwo.K) ≠ 1)]
  -- Slice `a = 0`:
  have hSlice0 : (∑ bc : SinkTwo.X (k + 1) × SinkTwo.X (k + 1),
      SinkTwo.sg (precFamily k μ (0, bc) + precDot k ξ (0, bc))) =
      (2 : ℤ) ^ (k + 1) * ((2 : ℤ) ^ (k + 1) *
        (if ξ.2.1 = precModeVec k μ ∧ ξ.2.2 = 0 then 1 else 0)) := by
    rw [Fintype.sum_prod_type]
    have hExp0 : ∀ (b c : SinkTwo.X (k + 1)),
        precFamily k μ (0, b, c) + precDot k ξ (0, b, c) =
          SinkTwo.dot (precModeVec k μ + ξ.2.1) b + SinkTwo.dot ξ.2.2 c := by
      intro b c
      unfold precFamily precDot
      dsimp only
      have hModeDot : precModeBit μ * b ⟨0, Nat.succ_pos k⟩ =
          SinkTwo.dot (precModeVec k μ) b := by
        unfold SinkTwo.dot precModeVec
        symm
        rw [Finset.sum_eq_single ⟨0, Nat.succ_pos k⟩
          (fun j _ hj => by simp only [hj, ↓reduceIte, zero_mul])
          (fun hAbs => False.elim (hAbs (Finset.mem_univ _)))]
        simp
      rw [zero_mul, zero_add, add_zero, one_mul, mul_zero, zero_add, hModeDot, SinkTwo.dotAdd]
      abel
    simp_rw [hExp0, SinkTwo.sgAdd, ← Finset.mul_sum, ← Finset.sum_mul]
    rw [SinkTwo.orth (fun b => SinkTwo.dot (precModeVec k μ + ξ.2.1) b)
          (fun x y => SinkTwo.dotRight _ x y),
        SinkTwo.orth (fun c => SinkTwo.dot ξ.2.2 c)
          (fun x y => SinkTwo.dotRight _ x y)]
    have hCardX : (Fintype.card (SinkTwo.X (k + 1)) : ℤ) = (2 : ℤ) ^ (k + 1) := by
      rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin]; simp
    rw [hCardX]
    have hCond1 : ((fun b => SinkTwo.dot (precModeVec k μ + ξ.2.1) b) = 0) ↔
        ξ.2.1 = precModeVec k μ := by
      rw [dot_eq_zero_fun_iff]
      constructor
      · intro hAdd0
        funext i
        have hi := congrFun hAdd0 i
        dsimp only [Pi.add_apply, Pi.zero_apply] at hi
        exact (zmod2_eq_add_of_add_eq hi).trans (add_zero _)
      · intro hEq
        rw [hEq]
        exact vec_add_self_zero (precModeVec k μ)
    have hCond2 : ((fun c => SinkTwo.dot ξ.2.2 c) = 0) ↔ ξ.2.2 = 0 :=
      dot_eq_zero_fun_iff ξ.2.2
    rw [if_congr hCond1 rfl rfl, if_congr hCond2 rfl rfl]
    by_cases hc1 : ξ.2.1 = precModeVec k μ <;> by_cases hc2 : ξ.2.2 = 0 <;>
      simp [hc1, hc2]
  -- Slice `a = 1`:
  have hSlice1 : (∑ bc : SinkTwo.X (k + 1) × SinkTwo.X (k + 1),
      SinkTwo.sg (precFamily k μ (1, bc) + precDot k ξ (1, bc))) =
      (2 : ℤ) ^ (k + 1) * SinkTwo.sg (ξ.1 + ∑ i : Fin (k + 1), ξ.2.1 i * ξ.2.2 i) := by
    have hExp1 : ∀ bc : SinkTwo.X (k + 1) × SinkTwo.X (k + 1),
        SinkTwo.sg (precFamily k μ (1, bc) + precDot k ξ (1, bc)) =
          SinkTwo.sg ξ.1 *
            ∏ i : Fin (k + 1),
              SinkTwo.sg (bc.1 i * bc.2 i + (ξ.2.1 i * bc.1 i + ξ.2.2 i * bc.2 i)) := by
      intro ⟨b, c⟩
      unfold precFamily precDot SinkTwo.dot
      dsimp only
      have h11 : (1 : SinkTwo.K) + 1 = 0 := by decide
      rw [one_mul, h11, zero_mul, zero_mul, add_zero, mul_one]
      have hSumGroup : (∑ i : Fin (k + 1), b i * c i) +
          (ξ.1 + (∑ i : Fin (k + 1), ξ.2.1 i * b i) + (∑ i : Fin (k + 1), ξ.2.2 i * c i)) =
          ξ.1 + ∑ i : Fin (k + 1), (b i * c i + (ξ.2.1 i * b i + ξ.2.2 i * c i)) := by
        simp only [Finset.sum_add_distrib]
        abel
      rw [hSumGroup, SinkTwo.sgAdd, SinkTwo.sgSum]
    simp_rw [hExp1, ← Finset.mul_sum]
    let pairFnEquiv : (SinkTwo.X (k + 1) × SinkTwo.X (k + 1)) ≃ (Fin (k + 1) → SinkTwo.Pair) :=
      { toFun := fun bc i => (bc.1 i, bc.2 i)
        invFun := fun p => (fun i => (p i).1, fun i => (p i).2)
        left_inv := fun ⟨_, _⟩ => rfl
        right_inv := fun _ => rfl }
    have hSumPair : (∑ bc : SinkTwo.X (k + 1) × SinkTwo.X (k + 1),
        ∏ i : Fin (k + 1),
          SinkTwo.sg (bc.1 i * bc.2 i + (ξ.2.1 i * bc.1 i + ξ.2.2 i * bc.2 i))) =
        ∑ p : Fin (k + 1) → SinkTwo.Pair,
          ∏ i : Fin (k + 1),
            SinkTwo.sg ((p i).1 * (p i).2 + SinkTwo.inner (ξ.2.1 i, ξ.2.2 i) (p i)) := by
      refine Fintype.sum_equiv pairFnEquiv _ _ fun bc => ?_
      rfl
    rw [hSumPair, ← Fintype.prod_sum
      (fun (i : Fin (k + 1)) (q : SinkTwo.Pair) =>
        SinkTwo.sg (q.1 * q.2 + SinkTwo.inner (ξ.2.1 i, ξ.2.2 i) q))]
    have hEachQuad : ∀ i : Fin (k + 1),
        (∑ q : SinkTwo.Pair,
          SinkTwo.sg (q.1 * q.2 + SinkTwo.inner (ξ.2.1 i, ξ.2.2 i) q)) =
          2 * SinkTwo.sg (ξ.2.1 i * ξ.2.2 i) :=
      fun i => SinkTwo.PairCase.quadratic (ξ.2.1 i, ξ.2.2 i)
    simp_rw [hEachQuad]
    rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      ← SinkTwo.sgSum, ← mul_assoc, mul_comm (SinkTwo.sg ξ.1) ((2 : ℤ) ^ (k + 1)),
      mul_assoc, ← SinkTwo.sgAdd]
  rw [hSlice0, hSlice1]
  unfold normWalshPrec
  ring

/-- **5.3b All-`k` Arbitrary-Precision Spectral Collision & 1-Bit Native Obelisk Recovery Theorem**:
    For **every** `k : ℕ` (precision `2^{k + 1}` on `2 * k + 3` bits) and any shared auxiliary
    circuit-structure record `rawRec : Bool → Y` (`rawRec false = rawRec true`):
    1. **Universal `2^{k + 1}`-Precision Spectral Collision**: `shortResiduePrec k false = shortResiduePrec k true`
       across **all** `2^{2k + 3}` frequencies (defeating any fixed `B`-bit residue precision once `k + 1 ≥ B`).
    2. **Zero-Bit Impossibility (`¬ Recover`)**: No decoder from `(shortResiduePrec k μ, rawRec μ)` can
       recover `!μ`.
    3. **Universal 1-Bit Probe Necessity**: Every auxiliary probe `p : Bool → A` enabling recovery must
       separate `p false ≠ p true`.
    4. **Exact 1-Bit Native Obelisk Recovery**: Adjoining the single next DC bit `extraBitPrec k μ`
       compiles an exact recovery decoder via `Obelisk.recovery_iff_constant_on_fibres`. -/
theorem obelisk_arbitrary_precision_walsh_collision_and_repair (k : ℕ)
    {Y : Type} (rawRec : Bool → Y) (hSameRaw : rawRec false = rawRec true) :
    let obs := fun μ : Bool => (shortResiduePrec k μ, rawRec μ)
    shortResiduePrec k false = shortResiduePrec k true ∧
    (¬ ∃ dec : { y // ∃ μ : Bool, obs μ = y } → Bool,
      ∀ μ : Bool, dec ⟨obs μ, μ, rfl⟩ = !μ) ∧
    (∀ {A : Type} (p : Bool → A),
      (∃ dec : { y // ∃ μ : Bool, (obs μ, p μ) = y } → Bool,
        ∀ μ : Bool, dec ⟨(obs μ, p μ), μ, rfl⟩ = !μ) →
      p false ≠ p true) ∧
    (∃ dec : { y // ∃ μ : Bool, (obs μ, extraBitPrec k μ) = y } → Bool,
      ∀ μ : Bool, dec ⟨(obs μ, extraBitPrec k μ), μ, rfl⟩ = !μ) := by
  intro obs
  have hSameShort : shortResiduePrec k false = shortResiduePrec k true := by
    funext ξ
    unfold shortResiduePrec normWalshPrec
    rw [Int.add_mul_emod_self_left, Int.add_mul_emod_self_left]
  have hObsEq : obs false = obs true := Prod.ext hSameShort hSameRaw
  have hExtraEval : ∀ μ : Bool, extraBitPrec k μ = !μ := by
    intro μ
    unfold extraBitPrec normWalshPrec
    have h0Sum : (0 : SinkTwo.K) + (∑ _i : Fin (k + 1), (0 : SinkTwo.K) * 0) = 0 := by simp
    have hSg0 : SinkTwo.sg (0 : SinkTwo.K) = 1 := rfl
    cases μ with
    | false =>
        have hMode0 : precModeVec k false = 0 := by
          funext i; simp [precModeVec, precModeBit]
        have hCondT : ((0 : SinkTwo.X (k + 1)) = precModeVec k false ∧
            (0 : SinkTwo.X (k + 1)) = 0) := ⟨hMode0.symm, rfl⟩
        change decide (SinkTwo.sg ((0 : SinkTwo.K) + ∑ _i : Fin (k + 1), (0 : SinkTwo.K) * 0) +
          (2 : ℤ) ^ (k + 1) * (if (0 : SinkTwo.X (k + 1)) = precModeVec k false ∧
            (0 : SinkTwo.X (k + 1)) = 0 then 1 else 0) = 1 + (2 : ℤ) ^ (k + 1)) = true
        rw [h0Sum, hSg0]
        simp [hMode0]
    | true =>
        have hModeNe0 : (0 : SinkTwo.X (k + 1)) ≠ precModeVec k true := by
          intro hEq
          have hAt0 := congrFun hEq ⟨0, Nat.succ_pos k⟩
          simp [precModeVec, precModeBit] at hAt0
        have hPowNe0 : ((2 : ℤ) ^ (k + 1)) ≠ 0 := pow_ne_zero _ (by decide)
        change decide (SinkTwo.sg ((0 : SinkTwo.K) + ∑ _i : Fin (k + 1), (0 : SinkTwo.K) * 0) +
          (2 : ℤ) ^ (k + 1) * (if (0 : SinkTwo.X (k + 1)) = precModeVec k true ∧
            (0 : SinkTwo.X (k + 1)) = 0 then 1 else 0) = 1 + (2 : ℤ) ^ (k + 1)) = false
        rw [h0Sum, hSg0]
        simp [hModeNe0, hPowNe0]
  refine ⟨hSameShort, ?_, ?_, ?_⟩
  · intro hRec
    have hConst := (Obelisk.recovery_iff_constant_on_fibres obs (fun μ => !μ)).mp hRec
    have hTF := hConst false true hObsEq
    exact Bool.noConfusion hTF
  · intro A p hRec hpEq
    have hConst := (Obelisk.recovery_iff_constant_on_fibres
      (fun μ => (obs μ, p μ)) (fun μ => !μ)).mp hRec
    have hTF := hConst false true (Prod.ext hObsEq hpEq)
    exact Bool.noConfusion hTF
  · refine (Obelisk.recovery_iff_constant_on_fibres
      (fun μ => (obs μ, extraBitPrec k μ)) (fun μ => !μ)).mpr ?_
    intro μ₁ μ₂ hEq
    exact (hExtraEval μ₁).symm.trans ((congrArg Prod.snd hEq).trans (hExtraEval μ₂))

/-! ## 5.4 Cycle-7 End-to-End Pure-Obelisk Master Breakthrough Synthesis -/

/-- **5.4 Cycle-7 Pure-Obelisk Master Breakthrough Theorem (`cycle7_pure_obelisk_breakthrough_master`)**:
    Joins all three new Pure-Obelisk breakthroughs with `GovernorMod8AndCollisionReuse` and
    `ObeliskUnifiedComplexityDuality`:
    1. **Unconditional Super-Symplectic `PanelCost.J 1` Bound (`(2/3)n + 1`)**:
       `8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r)` and `t + 8 * r + 1 ≤ PanelCost.J 1 (hc4ConjHybrid r t)`
       for all `r ≥ 1, t ≥ 0`.
    2. **Native Obelisk Fibre-Collision `3q/2 - d` & `5n/4 - d` Directional-Disperser Lower Bounds**:
       `3 * q ≤ 2 * PanelCost.J 1 gBool + 2 * d` and `2 * n + q ≤ 2 * PanelCost.J 1 F_n + 2 * d + 2`.
    3. **All-`k` Arbitrary-Precision Spectral Collision & 1-Bit `Obelisk.Recovery` Repair**:
       modulo-`2^{k + 1}` Walsh collision across all `2^{2k + 3}` frequencies repaired by 1 DC bit.
    4. **Super-`n` Census Bounds (`n + 27 ≤ PanelCost.J 1`), `# governor` Unification, Dead-Routes C5–C6,
       and `PanelCost.J 1` → `ClassP ≠ ClassNP` Complexity Duality**. -/
theorem cycle7_pure_obelisk_breakthrough_master :
    -- (1) Unconditional `(2/3)n + 1` and `t + 8r + 1` bounds directly on `PanelCost.J 1`
    (∀ {r : ℕ}, 1 ≤ r → 8 * r + 1 ≤ PanelCost.J 1 (hc4DirectSumBool r)) ∧
    (∀ {r : ℕ}, 1 ≤ r → ∀ t : ℕ, t + 8 * r + 1 ≤ PanelCost.J 1 (hc4ConjHybrid r t)) ∧
    -- (2) Obelisk Fibre-Collision `3q/2 - d` & `5n/4 - d` directional-disperser `PanelCost.J 1` bounds
    (∀ {q d : ℕ}, d ≤ q → ∀ {g : (Fin q → ZMod 2) → ZMod 2},
      IsDirectionalDisperser q d g →
      3 * q ≤ 2 * PanelCost.J 1 (fun y : PanelCost.Input q => z2b (g (fun j => b2z (y j)))) + 2 * d) ∧
    (∀ {q d n : ℕ} (_hdq : d ≤ q) (hn : q + 1 ≤ n) {g : (Fin q → ZMod 2) → ZMod 2},
      IsDirectionalDisperser q d g →
      2 * n + q ≤
        2 * PanelCost.J 1
          (fun z : PanelCost.Input n =>
            xor (z2b (g (fun j : Fin q => b2z (z ⟨(n - q) + j.val, by have := j.isLt; omega⟩))))
              (decide (∀ i : Fin (n - q), z ⟨i.val, by have := i.isLt; omega⟩ = true))) +
        2 * d + 2) ∧
    -- (3) All-`k` arbitrary-precision spectral collision + exact 1-bit `Obelisk.Recovery` repair
    (∀ k : ℕ,
      shortResiduePrec k false = shortResiduePrec k true ∧
      ∃ dec : { y // ∃ μ : Bool, (shortResiduePrec k μ, extraBitPrec k μ) = y } → Bool,
        ∀ μ : Bool, dec ⟨(shortResiduePrec k μ, extraBitPrec k μ), μ, rfl⟩ = !μ) ∧
    -- (4) Super-`n` `n + 27` (`n ≥ 13`) + `# governor` + `ClassP ≠ ClassNP` complexity duality
    (∀ n : ℕ, 13 ≤ n → ∃ F_n : Perp.Question (PanelCost.Input n), n + 27 ≤ PanelCost.J 1 F_n) ∧
    (∀ {L : Perp.Question ObeliskStandardComplexity.BitString},
      L ∈ ObeliskStandardComplexity.ClassNP →
      ((∀ k C₀ : ℕ, ∃ N : ℕ,
          C₀ * (N + 1) ^ k < PanelCost.J 1 (ObeliskUnifiedComplexityDuality.sliceAt L N)) ∨
        ObeliskUnifiedComplexityDuality.toCoded L ∉ PolySignClass) →
      L ∉ ObeliskStandardComplexity.ClassPpoly ∧
      ObeliskStandardComplexity.ClassP ≠ ObeliskStandardComplexity.ClassNP) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro _ hr
    exact (hc4_direct_sum_panelCost_super_symplectic hr).2
  · intro _ hr t
    exact (hc4_conj_hybrid_panelCost_bound hr t).2
  · intro _ _ hdq _ hDisp
    exact (obelisk_directional_disperser_three_halves_bound hdq hDisp).2
  · intro _ _ _ hdq hn _ hDisp
    exact (obelisk_disperser_conj_five_quarters_transfer hdq hn hDisp).2
  · intro k
    have h := obelisk_arbitrary_precision_walsh_collision_and_repair k (fun _ => ()) rfl
    refine ⟨h.1, ?_⟩
    obtain ⟨dec, hDec⟩ := h.2.2.2
    refine ⟨fun sub => dec ⟨((sub.1.1, ()), sub.1.2),
      by obtain ⟨μ, hμ⟩ := sub.2; exact ⟨μ, by rw [← hμ]⟩⟩, fun μ => hDec μ⟩
  · exact superlinear_n_plus_1_7_27_panelCost_corollaries.2.2
  · exact cycle7_governor_obelisk_master_synthesis.2.2.2.2.2.2.2.2

end ObeliskPvsNP.Cycle7

/-! ## Complete `#print axioms` Kernel Audit for Cycle-7 Pure-Obelisk Breakthroughs -/

#print axioms ObeliskPvsNP.Cycle7.dagEval_xorAndDag0ToSinkTwoDag
#print axioms ObeliskPvsNP.Cycle7.hc4_direct_sum_panelCost_super_symplectic
#print axioms ObeliskPvsNP.Cycle7.hc4_conj_hybrid_panelCost_bound
#print axioms ObeliskPvsNP.Cycle7.obelisk_directional_disperser_xorAndDag_bound
#print axioms ObeliskPvsNP.Cycle7.obelisk_directional_disperser_three_halves_bound
#print axioms ObeliskPvsNP.Cycle7.obelisk_disperser_conj_five_quarters_transfer
#print axioms ObeliskPvsNP.Cycle7.walshPrec_eq_pow_mul_normWalshPrec
#print axioms ObeliskPvsNP.Cycle7.obelisk_arbitrary_precision_walsh_collision_and_repair
#print axioms ObeliskPvsNP.Cycle7.cycle7_pure_obelisk_breakthrough_master
