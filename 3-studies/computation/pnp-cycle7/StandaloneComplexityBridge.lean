import StandardComplexity
import ObeliskV6.Analysis.Record.PanelCost
import ObeliskV6.Analysis.Information.SignCircuitCut

set_option autoImplicit false

/-!
# Standalone Connected-Folder Complexity Duality Bridge (`StandardComplexity` ↔ `PolySignClass` & `PanelCost`)

Standalone kernel-verified extraction of Section 1 of `UnifiedComplexityDuality.lean`
(`completeness-pnp-cycle2/p5-standard-complexity-bridge/UnifiedComplexityDuality.lean`),
requiring **only** connected-folder modules (`StandardComplexity`, `ObeliskV6.Analysis.Record.PanelCost`,
and `ObeliskV6.Analysis.Information.SignCircuitCut`) with zero external `/Users/will/ArkenOS` dependency:
1. Constructive Pippenger–Fischer compiler `ClassPpoly_to_PolySignClass` (`DTM` + polynomial advice →
   polynomial-size shared-wire `(other, change)` `SignCircuitCut.Decider` family).
2. `bridge1a_superpoly_panelCost_separates_ClassP_ClassNP`: superpolynomial `PanelCost.J 1` slice
   multiplicative complexity (or `toCoded L ∉ PolySignClass`) for any `L ∈ ClassNP` separates
   `L ∉ ClassPpoly` and `ClassP ≠ ClassNP`, producing an asymptotic `ClassP`-annihilator sequence
   and `Asymptotic.E (panel m) L = 1` across every exhausting `ClassP`-panel.
3. `bridge1b_uniform_vs_nonuniform_panel_duality`: uniform countable panel exhaustion of `ClassP`
   versus uncountable non-exhaustibility of `ClassPpoly` and `PolySignClass`.
-/

namespace ObeliskUnifiedComplexityDuality

open Perp LogicOfSigns
open ObeliskStandardComplexity
open ObeliskV6.Analysis.Information.SignCircuitCut
open Finset
open scoped BigOperators

/-- Fixed-length slice `L|_N : (Fin N → Bool) → Bool` of a bitstring language `L`. -/
def sliceAt (L : Question BitString) (N : ℕ) : Question (PanelCost.Input N) :=
  fun x => L (List.ofFn x)

/-- Variable-length `CodedInput` view `(N, x) ↦ L (List.ofFn x)` of a bitstring language `L`. -/
def toCoded (L : Question BitString) : CodedInput → Bool :=
  fun z => L (List.ofFn z.2)

/-- Canonical conversion `BitString → CodedInput`. -/
def bitStringToCoded (s : BitString) : CodedInput :=
  ⟨s.length, fun i => s.get i⟩

@[simp]
theorem toCoded_bitStringToCoded (L : Question BitString) (s : BitString) :
    toCoded L (bitStringToCoded s) = L s := by
  simp [toCoded, bitStringToCoded]

/-- Every `(other, change)` program uses at most as many `.change` (AND) gates as total gates. -/
theorem prog_changeCount_le_gateCount : {m M : ℕ} → (P : Prog m M) → P.changeCount ≤ P.gateCount
  | _, _, .nil _ => le_rfl
  | _, _, .cons (.const _) rest => Nat.le_succ_of_le (prog_changeCount_le_gateCount rest)
  | _, _, .cons (.other _ _) rest => Nat.le_succ_of_le (prog_changeCount_le_gateCount rest)
  | _, _, .cons (.change _ _) rest => Nat.succ_le_succ (prog_changeCount_le_gateCount rest)

theorem decider_changeCount_le_gateCount {N : ℕ} (D : Decider N) :
    D.changeCount ≤ D.gateCount :=
  prog_changeCount_le_gateCount D.prog

/-- Any `Decider N` computing `f` upper-bounds `PanelCost.J 1 f = PanelCost.andCost f`. -/
theorem panelCost_J_one_le_decider_gateCount {N : ℕ} (f : Question (PanelCost.Input N))
    (D : Decider N) (hD : ∀ x, D.eval x = f x) :
    PanelCost.J 1 f ≤ D.gateCount := by
  rw [PanelCost.one f]
  exact le_trans (Nat.sInf_le ⟨D, rfl, hD⟩) (decider_changeCount_le_gateCount D)

/-- Membership `toCoded L ∈ PolySignClass` implies polynomial slice multiplicative complexity
    `PanelCost.J 1 (sliceAt L N) ≤ C₀ * (N + 1) ^ k`. -/
theorem polySignClass_imp_poly_panelCost_J_one {L : Question BitString}
    (hPoly : toCoded L ∈ PolySignClass) :
    ∃ k C₀ : ℕ, ∀ N : ℕ, PanelCost.J 1 (sliceAt L N) ≤ C₀ * (N + 1) ^ k := by
  rcases hPoly with ⟨k, C₀, hFam⟩
  refine ⟨k, C₀, fun N => ?_⟩
  obtain ⟨D, hGate, hEval⟩ := hFam N
  exact le_trans (panelCost_J_one_le_decider_gateCount (sliceAt L N) D hEval) hGate

/-! ### Constructive Pippenger–Fischer Compiler: `ClassPpoly` (`DTM` + Advice) → `PolySignClass` -/

/-- Forward an existing wire `i : Fin m` through an extension `P : Prog m M`. -/
def castWire {m M : ℕ} (P : Prog m M) (i : Fin m) : Fin M :=
  ⟨i.val, Nat.lt_of_lt_of_le i.isLt P.le⟩

@[simp]
theorem evalProg_castWire {m M : ℕ} (P : Prog m M) (w : Fin m → Bool) (i : Fin m) :
    evalProg P w (castWire P i) = w i :=
  evalProg_prefix P w i

/-- Local combinational formulas over `m` already-computed wires, compiled into `(other, change)` DAGs. -/
inductive LocalExpr (m : ℕ) where
  | wire  : Fin m → LocalExpr m
  | const : Bool → LocalExpr m
  | not   : LocalExpr m → LocalExpr m
  | and   : LocalExpr m → LocalExpr m → LocalExpr m
  | or    : LocalExpr m → LocalExpr m → LocalExpr m

namespace LocalExpr

def map {m m' : ℕ} (f : Fin m → Fin m') : LocalExpr m → LocalExpr m'
  | .wire i    => .wire (f i)
  | .const b   => .const b
  | .not e     => .not (e.map f)
  | .and e₁ e₂ => .and (e₁.map f) (e₂.map f)
  | .or e₁ e₂  => .or (e₁.map f) (e₂.map f)

def eval {m : ℕ} (w : Fin m → Bool) : LocalExpr m → Bool
  | .wire i    => w i
  | .const b   => b
  | .not e     => !(e.eval w)
  | .and e₁ e₂ => e₁.eval w && e₂.eval w
  | .or e₁ e₂  => e₁.eval w || e₂.eval w

def cost {m : ℕ} : LocalExpr m → ℕ
  | .wire _    => 0
  | .const _   => 1
  | .not e     => e.cost + 2
  | .and e₁ e₂ => e₁.cost + e₂.cost + 1
  | .or e₁ e₂  => e₁.cost + e₂.cost + 3

def nodeCount {m : ℕ} : LocalExpr m → ℕ
  | .wire _    => 1
  | .const _   => 1
  | .not e     => e.nodeCount + 1
  | .and e₁ e₂ => e₁.nodeCount + e₂.nodeCount + 1
  | .or e₁ e₂  => e₁.nodeCount + e₂.nodeCount + 1

@[simp]
theorem nodeCount_map {m m' : ℕ} (f : Fin m → Fin m') (e : LocalExpr m) :
    (e.map f).nodeCount = e.nodeCount := by
  induction e with
  | wire _ => rfl
  | const _ => rfl
  | not _ ih => simp [map, nodeCount, ih]
  | and _ _ ih₁ ih₂ => simp [map, nodeCount, ih₁, ih₂]
  | or _ _ ih₁ ih₂ => simp [map, nodeCount, ih₁, ih₂]

@[simp]
theorem eval_map {m m' : ℕ} (f : Fin m → Fin m') (w : Fin m' → Bool) (e : LocalExpr m) :
    (e.map f).eval w = e.eval (w ∘ f) := by
  induction e with
  | wire _ => rfl
  | const _ => rfl
  | not _ ih => simp [map, eval, ih]
  | and _ _ ih₁ ih₂ => simp [map, eval, ih₁, ih₂]
  | or _ _ ih₁ ih₂ => simp [map, eval, ih₁, ih₂]

@[simp]
theorem cost_map {m m' : ℕ} (f : Fin m → Fin m') (e : LocalExpr m) :
    (e.map f).cost = e.cost := by
  induction e with
  | wire _ => rfl
  | const _ => rfl
  | not _ ih => simp [map, cost, ih]
  | and _ _ ih₁ ih₂ => simp [map, cost, ih₁, ih₂]
  | or _ _ ih₁ ih₂ => simp [map, cost, ih₁, ih₂]

def anyList {m : ℕ} : List (LocalExpr m) → LocalExpr m
  | []      => .const false
  | e :: es => .or e (anyList es)

def allList {m : ℕ} : List (LocalExpr m) → LocalExpr m
  | []      => .const true
  | e :: es => .and e (allList es)

def mux {m : ℕ} (sel t f : LocalExpr m) : LocalExpr m :=
  .or (.and sel t) (.and (.not sel) f)

theorem eval_anyList {m : ℕ} (w : Fin m → Bool) (es : List (LocalExpr m)) :
    (anyList es).eval w = es.any (fun e => e.eval w) := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [anyList, eval, ih]

theorem cost_anyList_le {m B : ℕ} (es : List (LocalExpr m)) (hB : ∀ e ∈ es, e.cost ≤ B) :
    (anyList es).cost ≤ 1 + (B + 3) * es.length := by
  induction es with
  | nil => simp [anyList, cost]
  | cons e es ih =>
    have he : e.cost ≤ B := hB e (List.mem_cons_self ..)
    have hes : (anyList es).cost ≤ 1 + (B + 3) * es.length :=
      ih (fun e' he' => hB e' (List.mem_cons_of_mem _ he'))
    simp only [anyList, cost, List.length_cons]
    nlinarith

theorem eval_allList {m : ℕ} (w : Fin m → Bool) (es : List (LocalExpr m)) :
    (allList es).eval w = es.all (fun e => e.eval w) := by
  induction es with
  | nil => rfl
  | cons e es ih => simp [allList, eval, ih]

theorem cost_allList_le {m B : ℕ} (es : List (LocalExpr m)) (hB : ∀ e ∈ es, e.cost ≤ B) :
    (allList es).cost ≤ 1 + (B + 1) * es.length := by
  induction es with
  | nil => simp [allList, cost]
  | cons e es ih =>
    have he : e.cost ≤ B := hB e (List.mem_cons_self ..)
    have hes : (allList es).cost ≤ 1 + (B + 1) * es.length :=
      ih (fun e' he' => hB e' (List.mem_cons_of_mem _ he'))
    simp only [allList, cost, List.length_cons]
    nlinarith

theorem eval_mux {m : ℕ} (w : Fin m → Bool) (sel t f : LocalExpr m) :
    (mux sel t f).eval w = cond (sel.eval w) (t.eval w) (f.eval w) := by
  unfold mux
  simp only [eval]
  cases sel.eval w <;> cases t.eval w <;> cases f.eval w <;> rfl

/-- Compile any `LocalExpr m` into an exact `(other, change)` program extension. -/
def compile {m : ℕ} (e : LocalExpr m) :
    { R : Σ M : ℕ, Prog m M × Fin M //
      R.2.1.gateCount = e.cost ∧
      ∀ w : Fin m → Bool, evalProg R.2.1 w R.2.2 = e.eval w } :=
  match e with
  | .wire i =>
      ⟨⟨m, .nil m, i⟩, rfl, fun _ => rfl⟩
  | .const b =>
      ⟨⟨m + 1, .cons (.const b) (.nil (m + 1)), Fin.last m⟩, rfl,
        fun _ => by simp [evalProg, evalGate, eval]⟩
  | .not e₁ =>
      let ⟨⟨M₁, P₁, o₁⟩, hG₁, hE₁⟩ := compile e₁
      let Q : Prog M₁ (M₁ + 2) :=
        .cons (.const true) (.cons (.other o₁.castSucc (Fin.last M₁)) (.nil (M₁ + 2)))
      ⟨⟨M₁ + 2, P₁.trans Q, Fin.last (M₁ + 1)⟩,
        by simp [Prog.gateCount_trans, hG₁, Q, Prog.gateCount, cost],
        fun w => by
          simp only [evalProg_trans, Q, evalProg, evalGate, snocWire_last, snocWire_castSucc, eval]
          rw [hE₁ w]
          cases e₁.eval w <;> rfl⟩
  | .and e₁ e₂ =>
      let ⟨⟨M₁, P₁, o₁⟩, hG₁, hE₁⟩ := compile e₁
      let ⟨⟨M₂, P₂, o₂⟩, hG₂, hE₂⟩ := compile (e₂.map (castWire P₁))
      let o₁' : Fin M₂ := castWire P₂ o₁
      let Q : Prog M₂ (M₂ + 1) := .cons (.change o₁' o₂) (.nil (M₂ + 1))
      ⟨⟨M₂ + 1, (P₁.trans P₂).trans Q, Fin.last M₂⟩,
        by simp [Prog.gateCount_trans, hG₁, hG₂, Q, Prog.gateCount, cost],
        fun w => by
          simp only [evalProg_trans, Q, evalProg, evalGate, snocWire_last, eval]
          have hv₁ : evalProg P₂ (evalProg P₁ w) o₁' = e₁.eval w := by
            rw [evalProg_castWire, hE₁ w]
          have hv₂ : evalProg P₂ (evalProg P₁ w) o₂ = e₂.eval w := by
            rw [hE₂ (evalProg P₁ w), eval_map]
            have hComp : (evalProg P₁ w) ∘ (castWire P₁) = w :=
              funext fun i => evalProg_castWire P₁ w i
            rw [hComp]
          rw [hv₁, hv₂]
          rfl⟩
  | .or e₁ e₂ =>
      let ⟨⟨M₁, P₁, o₁⟩, hG₁, hE₁⟩ := compile e₁
      let ⟨⟨M₂, P₂, o₂⟩, hG₂, hE₂⟩ := compile (e₂.map (castWire P₁))
      let o₁' : Fin M₂ := castWire P₂ o₁
      let Q : Prog M₂ (M₂ + 3) :=
        .cons (.other o₁' o₂)
          (.cons (.change o₁'.castSucc o₂.castSucc)
            (.cons (.other ⟨M₂, Nat.lt_succ_of_lt (Nat.lt_succ_self M₂)⟩ (Fin.last (M₂ + 1)))
              (.nil (M₂ + 3))))
      ⟨⟨M₂ + 3, (P₁.trans P₂).trans Q, Fin.last (M₂ + 2)⟩,
        by simp [Prog.gateCount_trans, hG₁, hG₂, Q, Prog.gateCount, cost],
        fun w => by
          simp only [evalProg_trans, Q, evalProg, evalGate, snocWire_last, snocWire_castSucc, eval]
          have hMid : snocWire
              (snocWire (evalProg P₂ (evalProg P₁ w))
                (otherOp (evalProg P₂ (evalProg P₁ w) o₁') (evalProg P₂ (evalProg P₁ w) o₂)))
              (changeOp (evalProg P₂ (evalProg P₁ w) o₁') (evalProg P₂ (evalProg P₁ w) o₂))
              ⟨M₂, Nat.lt_succ_of_lt (Nat.lt_succ_self M₂)⟩ =
              otherOp (evalProg P₂ (evalProg P₁ w) o₁') (evalProg P₂ (evalProg P₁ w) o₂) := by
            have hCast : (⟨M₂, Nat.lt_succ_of_lt (Nat.lt_succ_self M₂)⟩ : Fin (M₂ + 2)) =
                (Fin.last M₂).castSucc := Fin.ext rfl
            rw [hCast, snocWire_castSucc, snocWire_last]
          rw [hMid]
          have hv₁ : evalProg P₂ (evalProg P₁ w) o₁' = e₁.eval w := by
            rw [evalProg_castWire, hE₁ w]
          have hv₂ : evalProg P₂ (evalProg P₁ w) o₂ = e₂.eval w := by
            rw [hE₂ (evalProg P₁ w), eval_map]
            have hComp : (evalProg P₁ w) ∘ (castWire P₁) = w :=
              funext fun i => evalProg_castWire P₁ w i
            rw [hComp]
          rw [hv₁, hv₂]
          cases e₁.eval w <;> cases e₂.eval w <;> rfl⟩
termination_by e.nodeCount
decreasing_by
  all_goals (simp_wf; simp only [nodeCount]; omega)

/-- Compile a vector `Fin R → LocalExpr m` of combinational expressions into a single shared `Prog`. -/
def compileVec : {m : ℕ} → (R : ℕ) → (es : Fin R → LocalExpr m) →
    { Res : Σ M : ℕ, Prog m M × (Fin R → Fin M) //
      Res.2.1.gateCount = (∑ r : Fin R, (es r).cost) ∧
      ∀ (w : Fin m → Bool) (r : Fin R), evalProg Res.2.1 w (Res.2.2 r) = (es r).eval w }
  | m, 0, _ =>
      ⟨⟨m, .nil m, fun r => Fin.elim0 r⟩, rfl, fun _ r => Fin.elim0 r⟩
  | m, R + 1, es =>
      let ⟨⟨M₁, P₁, outs₁⟩, hG₁, hE₁⟩ := compileVec R (fun r => es r.castSucc)
      let ⟨⟨M₂, P₂, outLast⟩, hG₂, hE₂⟩ := compile ((es (Fin.last R)).map (castWire P₁))
      let outs : Fin (R + 1) → Fin M₂ := fun r =>
        if h : r.val < R then castWire P₂ (outs₁ ⟨r.val, h⟩) else outLast
      ⟨⟨M₂, P₁.trans P₂, outs⟩,
        by
          rw [Prog.gateCount_trans, hG₁, hG₂, cost_map, Fin.sum_univ_castSucc]
        ,
        fun w r => by
          rw [evalProg_trans]
          dsimp only [outs]
          by_cases hr : r.val < R
          · simp only [hr, ↓reduceDIte, evalProg_castWire]
            have hEq : (⟨r.val, hr⟩ : Fin R).castSucc = r := Fin.ext rfl
            rw [hE₁ w ⟨r.val, hr⟩, hEq]
          · have hLast : r = Fin.last R := Fin.ext (by simp; omega)
            subst hLast
            simp only [Fin.val_last, Nat.lt_irrefl, ↓reduceDIte]
            rw [hE₂ (evalProg P₁ w), eval_map]
            have hComp : (evalProg P₁ w) ∘ (castWire P₁) = w :=
              funext fun i => evalProg_castWire P₁ w i
            rw [hComp]⟩

/-- Compile any finite indexed family `ι → LocalExpr m` (`[Fintype ι]`) into one shared `Prog`. -/
noncomputable def compileFamily {m : ℕ} {ι : Type} [Fintype ι] (es : ι → LocalExpr m) :
    { Res : Σ M : ℕ, Prog m M × (ι → Fin M) //
      Res.2.1.gateCount ≤ Fintype.card ι * (Finset.univ.sup (fun i => (es i).cost)) ∧
      ∀ (w : Fin m → Bool) (i : ι), evalProg Res.2.1 w (Res.2.2 i) = (es i).eval w } := by
  classical
  let eqv : ι ≃ Fin (Fintype.card ι) := Fintype.equivFin ι
  let ⟨⟨M, P, outs⟩, hG, hE⟩ := compileVec (Fintype.card ι) (fun r => es (eqv.symm r))
  refine ⟨⟨M, P, fun i => outs (eqv i)⟩, ?_, ?_⟩
  · rw [hG]
    calc
      (∑ r : Fin (Fintype.card ι), (es (eqv.symm r)).cost)
          ≤ ∑ _r : Fin (Fintype.card ι), Finset.univ.sup (fun i => (es i).cost) := by
            refine Finset.sum_le_sum fun r _ => ?_
            exact Finset.le_sup (f := fun i => (es i).cost) (Finset.mem_univ (eqv.symm r))
      _ = Fintype.card ι * Finset.univ.sup (fun i => (es i).cost) := by
            rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul]
  · intro w i
    rw [hE w (eqv i), eqv.symm_apply_apply]

end LocalExpr

/-- Shared-wire circuit state carrying an `ι`-indexed register bundle over `N` primary inputs. -/
structure RegBundle (N : ℕ) (ι : Type) where
  wires : ℕ
  prog  : Prog N wires
  out   : ι → Fin wires

namespace RegBundle

def eval {N : ℕ} {ι : Type} (B : RegBundle N ι) (x : Fin N → Bool) (i : ι) : Bool :=
  evalProg B.prog x (B.out i)

def primaryWire {N : ℕ} {ι : Type} (B : RegBundle N ι) (j : Fin N) : Fin B.wires :=
  castWire B.prog j

@[simp]
theorem eval_primaryWire {N : ℕ} {ι : Type} (B : RegBundle N ι) (x : Fin N → Bool) (j : Fin N) :
    evalProg B.prog x (B.primaryWire j) = x j :=
  evalProg_castWire B.prog x j

end RegBundle

private theorem dtm_runSteps_succ (M : DTM) (y a : BitString) (t : ℕ) :
    M.runSteps y a (t + 1) = M.step y a (M.runSteps y a t) := by
  unfold DTM.runSteps
  rw [DTM.runFrom_add]
  rfl

private theorem dtm_workPos_le (M : DTM) (y a : BitString) :
    ∀ (t : ℕ) (τ : Fin M.numTapes), (M.runSteps y a t).workPos τ ≤ t
  | 0, _ => Nat.le_refl 0
  | t + 1, τ => by
      rw [dtm_runSteps_succ]
      have ih := dtm_workPos_le M y a t τ
      unfold DTM.step
      cases M.trans (M.runSteps y a t).state
          (readInput y (M.runSteps y a t).inPos)
          (readInput a (M.runSteps y a t).certPos)
          (fun t' => (M.runSteps y a t).workTape t' ((M.runSteps y a t).workPos t')) with
      | none => exact Nat.le_succ_of_le ih
      | some val =>
        rcases val with ⟨_, _, _, wUpd⟩
        dsimp only
        exact le_trans (Move.apply_le_succ _ _) (Nat.add_le_add_right ih 1)

/-- Register indices representing a `DTM` configuration up to time/position horizon `T`. -/
inductive CfgBit (M : DTM) (T : ℕ) where
  | state    : Fin (M.numStates + 1) → CfgBit M T
  | inPos    : Fin (T + 1) → CfgBit M T
  | certPos  : Fin (T + 1) → CfgBit M T
  | workPos  : Fin M.numTapes → Fin (T + 1) → CfgBit M T
  | workTape : Fin M.numTapes → Fin (T + 1) → Fin (M.workSyms + 1) → CfgBit M T
  deriving DecidableEq

def cfgBitEquiv (M : DTM) (T : ℕ) :
    CfgBit M T ≃
      Fin (M.numStates + 1) ⊕ Fin (T + 1) ⊕ Fin (T + 1) ⊕
      (Fin M.numTapes × Fin (T + 1)) ⊕
      (Fin M.numTapes × Fin (T + 1) × Fin (M.workSyms + 1)) where
  toFun
    | .state q => .inl q
    | .inPos p => .inr (.inl p)
    | .certPos p => .inr (.inr (.inl p))
    | .workPos τ p => .inr (.inr (.inr (.inl (τ, p))))
    | .workTape τ c s => .inr (.inr (.inr (.inr (τ, c, s))))
  invFun
    | .inl q => .state q
    | .inr (.inl p) => .inPos p
    | .inr (.inr (.inl p)) => .certPos p
    | .inr (.inr (.inr (.inl (τ, p)))) => .workPos τ p
    | .inr (.inr (.inr (.inr (τ, c, s)))) => .workTape τ c s
  left_inv b := by cases b <;> rfl
  right_inv s := by
    rcases s with q | p | p | ⟨τ, p⟩ | ⟨τ, c, s⟩ <;> rfl

instance (M : DTM) (T : ℕ) : Fintype (CfgBit M T) :=
  Fintype.ofEquiv _ (cfgBitEquiv M T).symm

theorem card_cfgBit_le (M : DTM) (T : ℕ) :
    Fintype.card (CfgBit M T) ≤
      (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1) := by
  rw [Fintype.card_congr (cfgBitEquiv M T)]
  simp only [Fintype.card_sum, Fintype.card_prod, Fintype.card_fin]
  have h1 : 1 ≤ T + 1 := Nat.succ_pos T
  nlinarith

def cfgBitVal {M : DTM} {T : ℕ} (cfg : DTM.Config M) : CfgBit M T → Bool
  | .state q        => decide (cfg.state = q)
  | .inPos p        => decide (cfg.inPos = p.val)
  | .certPos p      => decide (cfg.certPos = p.val)
  | .workPos τ p    => decide (cfg.workPos τ = p.val)
  | .workTape τ c s => decide (cfg.workTape τ c.val = s)

/-- Sub-layer 1 read signals: symbols currently under `inPos`, `certPos`, and each `workPos τ`. -/
inductive StepRead (M : DTM) where
  | inSym   : InSym → StepRead M
  | certSym : InSym → StepRead M
  | wRead   : Fin M.numTapes → Fin (M.workSyms + 1) → StepRead M
  deriving DecidableEq

def stepReadEquiv (M : DTM) :
    StepRead M ≃ InSym ⊕ InSym ⊕ (Fin M.numTapes × Fin (M.workSyms + 1)) where
  toFun
    | .inSym s => .inl s
    | .certSym s => .inr (.inl s)
    | .wRead τ s => .inr (.inr (τ, s))
  invFun
    | .inl s => .inSym s
    | .inr (.inl s) => .certSym s
    | .inr (.inr (τ, s)) => .wRead τ s
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with s | s | ⟨τ, s⟩ <;> rfl

instance (M : DTM) : Fintype (StepRead M) :=
  Fintype.ofEquiv _ (stepReadEquiv M).symm

def stepReadVal {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString) (cfg : DTM.Config M) :
    StepRead M → Bool
  | .inSym sym   => decide (readInput (List.ofFn x) cfg.inPos = sym)
  | .certSym sym => decide (readInput a cfg.certPos = sym)
  | .wRead τ s   => decide (cfg.workTape τ (cfg.workPos τ) = s)

/-- Transition-domain tuple of `M.trans`. -/
abbrev DTMTuple (M : DTM) :=
  Fin (M.numStates + 1) × InSym × InSym × (Fin M.numTapes → Fin (M.workSyms + 1))

def dtmCurTuple {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString) (cfg : DTM.Config M) :
    DTMTuple M :=
  (cfg.state, readInput (List.ofFn x) cfg.inPos, readInput a cfg.certPos,
    fun τ => cfg.workTape τ (cfg.workPos τ))

/-- Sub-layer 2b decoded transition actions. -/
inductive StepAct (M : DTM) where
  | nextState : Fin (M.numStates + 1) → StepAct M
  | halted    : StepAct M
  | inMove    : Move → StepAct M
  | certMove  : Move → StepAct M
  | workMove  : Fin M.numTapes → Move → StepAct M
  | workWrite : Fin M.numTapes → Fin (M.workSyms + 1) → StepAct M
  deriving DecidableEq

def stepActEquiv (M : DTM) :
    StepAct M ≃
      Fin (M.numStates + 1) ⊕ Unit ⊕ Move ⊕ Move ⊕
      (Fin M.numTapes × Move) ⊕ (Fin M.numTapes × Fin (M.workSyms + 1)) where
  toFun
    | .nextState q => .inl q
    | .halted => .inr (.inl ())
    | .inMove mv => .inr (.inr (.inl mv))
    | .certMove mv => .inr (.inr (.inr (.inl mv)))
    | .workMove τ mv => .inr (.inr (.inr (.inr (.inl (τ, mv)))))
    | .workWrite τ s => .inr (.inr (.inr (.inr (.inr (τ, s)))))
  invFun
    | .inl q => .nextState q
    | .inr (.inl ()) => .halted
    | .inr (.inr (.inl mv)) => .inMove mv
    | .inr (.inr (.inr (.inl mv))) => .certMove mv
    | .inr (.inr (.inr (.inr (.inl (τ, mv))))) => .workMove τ mv
    | .inr (.inr (.inr (.inr (.inr (τ, s))))) => .workWrite τ s
  left_inv x := by cases x <;> rfl
  right_inv x := by rcases x with q | ⟨⟩ | mv | mv | ⟨τ, mv⟩ | ⟨τ, s⟩ <;> rfl

instance (M : DTM) : Fintype (StepAct M) :=
  Fintype.ofEquiv _ (stepActEquiv M).symm

def dtmNextStateOf (M : DTM) (tup : DTMTuple M) : Fin (M.numStates + 1) :=
  match M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2 with
  | none => tup.1
  | some (q', _, _, _) => q'

def dtmInMoveOf (M : DTM) (tup : DTMTuple M) : Move :=
  match M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2 with
  | none => .stay
  | some (_, mIn, _, _) => mIn

def dtmCertMoveOf (M : DTM) (tup : DTMTuple M) : Move :=
  match M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2 with
  | none => .stay
  | some (_, _, mCert, _) => mCert

def dtmWorkMoveOf (M : DTM) (tup : DTMTuple M) (τ : Fin M.numTapes) : Move :=
  match M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2 with
  | none => .stay
  | some (_, _, _, upd) => (upd τ).2

def dtmWorkWriteOf (M : DTM) (tup : DTMTuple M) (τ : Fin M.numTapes) : Fin (M.workSyms + 1) :=
  match M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2 with
  | none => ⟨0, Nat.zero_lt_succ _⟩
  | some (_, _, _, upd) => (upd τ).1

def tupActPred (M : DTM) (tup : DTMTuple M) : StepAct M → Bool
  | .nextState q   => decide (dtmNextStateOf M tup = q)
  | .halted        => (M.trans tup.1 tup.2.1 tup.2.2.1 tup.2.2.2).isNone
  | .inMove mv     => decide (dtmInMoveOf M tup = mv)
  | .certMove mv   => decide (dtmCertMoveOf M tup = mv)
  | .workMove τ mv => decide (dtmWorkMoveOf M tup τ = mv)
  | .workWrite τ s => decide (dtmWorkWriteOf M tup τ = s)

/-- Combinational expression matching `readInput (List.ofFn x) pos = sym` at fixed `pos : ℕ`. -/
def inCellSymExpr {N m : ℕ} (prim : Fin N → Fin m) (pos : ℕ) (sym : InSym) : LocalExpr m :=
  match pos with
  | 0 => .const (decide (InSym.startMarker = sym))
  | i + 1 =>
    if h : i < N then
      match sym with
      | .startMarker => .const false
      | .blank       => .const false
      | .one         => .wire (prim ⟨i, h⟩)
      | .zero        => .not (.wire (prim ⟨i, h⟩))
    else
      .const (decide (InSym.blank = sym))

private theorem eval_inCellSymExpr {N m : ℕ} (prim : Fin N → Fin m) (w : Fin m → Bool)
    (x : Fin N → Bool) (hPrim : ∀ i : Fin N, w (prim i) = x i) (pos : ℕ) (sym : InSym) :
    (inCellSymExpr prim pos sym).eval w = decide (readInput (List.ofFn x) pos = sym) := by
  cases pos with
  | zero =>
    rfl
  | succ i =>
    by_cases h : i < N
    · have hGet : (List.ofFn x)[i]? = some (x ⟨i, h⟩) := by simp [h]
      dsimp only [inCellSymExpr, readInput]
      simp only [h, ↓reduceDIte, hGet]
      cases sym <;> simp only [LocalExpr.eval, hPrim] <;> cases x ⟨i, h⟩ <;> decide
    · have hNone : (List.ofFn x)[i]? = none := List.getElem?_eq_none (by simp; omega)
      dsimp only [inCellSymExpr, readInput]
      simp only [h, ↓reduceDIte, hNone, LocalExpr.eval]

private theorem cost_inCellSymExpr_le {N m : ℕ} (prim : Fin N → Fin m) (pos : ℕ) (sym : InSym) :
    (inCellSymExpr prim pos sym).cost ≤ 2 := by
  cases pos with
  | zero => simp [inCellSymExpr, LocalExpr.cost]
  | succ i =>
    by_cases h : i < N
    · cases sym <;> simp [inCellSymExpr, h, LocalExpr.cost]
    · simp [inCellSymExpr, h, LocalExpr.cost]

private theorem list_any_eq_true_iff {α : Type} (xs : List α) (p : α → Bool) :
    xs.any p = true ↔ ∃ a ∈ xs, p a = true := List.any_eq_true

private theorem list_all_eq_true_iff {α : Type} (xs : List α) (p : α → Bool) :
    xs.all p = true ↔ ∀ a ∈ xs, p a = true := List.all_eq_true

private theorem unique_finRange_hit {T : ℕ} (pos : ℕ) (hPos : pos ≤ T)
    (g : Fin (T + 1) → Bool) :
    (List.finRange (T + 1)).any (fun p => decide (pos = p.val) && g p) =
      g ⟨pos, Nat.lt_succ_of_le hPos⟩ := by
  apply Bool.eq_iff_iff.mpr
  rw [list_any_eq_true_iff]
  constructor
  · rintro ⟨p, _, hAnd⟩
    rw [Bool.and_eq_true, decide_eq_true_eq] at hAnd
    rcases hAnd with ⟨hEq, hgp⟩
    have hp : p = ⟨pos, Nat.lt_succ_of_le hPos⟩ := Fin.ext hEq.symm
    subst hp
    exact hgp
  · intro hg
    refine ⟨⟨pos, Nat.lt_succ_of_le hPos⟩, List.mem_finRange _, ?_⟩
    simp [hg]

private theorem unique_univ_filter_hit {α : Type} [Fintype α] [DecidableEq α]
    (a₀ : α) (P : α → Bool) :
    ((Finset.univ : Finset α).toList.filter P).any (fun a => decide (a = a₀)) = P a₀ := by
  apply Bool.eq_iff_iff.mpr
  rw [list_any_eq_true_iff]
  constructor
  · rintro ⟨a, hMem, hEq⟩
    rw [List.mem_filter] at hMem
    rw [decide_eq_true_eq] at hEq
    subst hEq
    exact hMem.2
  · intro hP
    refine ⟨a₀, ?_, decide_eq_true rfl⟩
    rw [List.mem_filter]
    exact ⟨Finset.mem_toList.mpr (Finset.mem_univ a₀), hP⟩

/-- Head-position update expression over `Fin (T + 1)` and `[Move.left, Move.stay, Move.right]`. -/
def posStepExpr {m T : ℕ} (posWire : Fin (T + 1) → Fin m) (mvWire : Move → Fin m)
    (p' : Fin (T + 1)) : LocalExpr m :=
  let pairs : List (Fin (T + 1) × Move) :=
    ((List.finRange (T + 1)).flatMap (fun p =>
      [Move.left, Move.stay, Move.right].map (fun mv => (p, mv)))).filter
      (fun pm => decide (pm.2.apply pm.1.val = p'.val))
  LocalExpr.anyList (pairs.map (fun pm => .and (.wire (posWire pm.1)) (.wire (mvWire pm.2))))

private theorem cost_posStepExpr_le {m T : ℕ} (posWire : Fin (T + 1) → Fin m)
    (mvWire : Move → Fin m) (p' : Fin (T + 1)) :
    (posStepExpr posWire mvWire p').cost ≤ 1 + 12 * (T + 1) := by
  unfold posStepExpr
  dsimp only
  let allPairs : List (Fin (T + 1) × Move) :=
    (List.finRange (T + 1)).flatMap (fun p =>
      [Move.left, Move.stay, Move.right].map (fun mv => (p, mv)))
  have hLenAll : allPairs.length = 3 * (T + 1) := by
    simp [allPairs, List.length_flatMap, List.length_finRange, List.map_const', Nat.mul_comm]
  have hLenFilt : (allPairs.filter (fun pm => decide (pm.2.apply pm.1.val = p'.val))).length ≤
      3 * (T + 1) := by
    rw [← hLenAll]
    exact List.length_filter_le _ _
  have hCost := LocalExpr.cost_anyList_le
    ((allPairs.filter (fun pm => decide (pm.2.apply pm.1.val = p'.val))).map
      (fun pm => LocalExpr.and (.wire (posWire pm.1)) (.wire (mvWire pm.2))))
    (B := 1) (fun e he => by
      rcases List.mem_map.mp he with ⟨pm, _, rfl⟩
      simp [LocalExpr.cost])
  rw [List.length_map] at hCost
  nlinarith

private theorem eval_posStepExpr {m T : ℕ} (w : Fin m → Bool)
    (posWire : Fin (T + 1) → Fin m) (mvWire : Move → Fin m)
    (curPos : ℕ) (hCur : curPos < T + 1) (curMv : Move)
    (hPosW : ∀ p : Fin (T + 1), w (posWire p) = decide (curPos = p.val))
    (hMvW : ∀ mv : Move, w (mvWire mv) = decide (curMv = mv))
    (p' : Fin (T + 1)) :
    (posStepExpr posWire mvWire p').eval w = decide (curMv.apply curPos = p'.val) := by
  unfold posStepExpr
  dsimp only
  rw [LocalExpr.eval_anyList]
  apply Bool.eq_iff_iff.mpr
  rw [list_any_eq_true_iff]
  constructor
  · rintro ⟨e, he, hEv⟩
    rcases List.mem_map.mp he with ⟨⟨p, mv⟩, hMemFilt, rfl⟩
    rw [List.mem_filter] at hMemFilt
    simp only [LocalExpr.eval, hPosW, hMvW, Bool.and_eq_true, decide_eq_true_eq] at hEv hMemFilt
    rw [hEv.2, hEv.1, hMemFilt.2]
    exact decide_eq_true rfl
  · intro hEq
    rw [decide_eq_true_eq] at hEq
    let p₀ : Fin (T + 1) := ⟨curPos, hCur⟩
    have hMemAll : (p₀, curMv) ∈ (List.finRange (T + 1)).flatMap (fun p =>
        [Move.left, Move.stay, Move.right].map (fun mv => (p, mv))) := by
      rw [List.mem_flatMap]
      refine ⟨p₀, List.mem_finRange p₀, ?_⟩
      rw [List.mem_map]
      refine ⟨curMv, ?_, rfl⟩
      cases curMv <;> decide
    have hMemFilt : (p₀, curMv) ∈ ((List.finRange (T + 1)).flatMap (fun p =>
        [Move.left, Move.stay, Move.right].map (fun mv => (p, mv)))).filter
        (fun pm => decide (pm.2.apply pm.1.val = p'.val)) := by
      rw [List.mem_filter]
      exact ⟨hMemAll, decide_eq_true hEq⟩
    refine ⟨.and (.wire (posWire p₀)) (.wire (mvWire curMv)),
      List.mem_map.mpr ⟨(p₀, curMv), hMemFilt, rfl⟩, ?_⟩
    simp [LocalExpr.eval, hPosW, hMvW, p₀]

/-- Per-step constant factor depending only on `M : DTM`. -/
noncomputable def dtmStepConst (M : DTM) : ℕ :=
  let cCfg := M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)
  let cRead := Fintype.card (StepRead M)
  let cTup := Fintype.card (DTMTuple M)
  let cAct := Fintype.card (StepAct M)
  cRead * 14 + cTup * (M.numTapes + 6) + cAct * (4 * cTup + 2) + cCfg * 16 + 10

private theorem dtm_step_state_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) :
    dtmNextStateOf M (dtmCurTuple x a cfg) = (M.step (List.ofFn x) a cfg).state := by
  dsimp only [dtmNextStateOf, dtmCurTuple, DTM.step]
  cases M.trans cfg.state (readInput (List.ofFn x) cfg.inPos) (readInput a cfg.certPos)
      (fun τ => cfg.workTape τ (cfg.workPos τ)) <;> rfl

private theorem tupActPred_nextState {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (q : Fin (M.numStates + 1)) :
    tupActPred M (dtmCurTuple x a cfg) (.nextState q) =
      decide ((M.step (List.ofFn x) a cfg).state = q) :=
  congrArg (fun z => decide (z = q)) (dtm_step_state_eq x a cfg)

private theorem tupActPred_inMove {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (mv : Move) :
    tupActPred M (dtmCurTuple x a cfg) (.inMove mv) =
      decide (dtmInMoveOf M (dtmCurTuple x a cfg) = mv) := rfl

private theorem dtm_step_inPos_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) :
    (dtmInMoveOf M (dtmCurTuple x a cfg)).apply cfg.inPos =
      (M.step (List.ofFn x) a cfg).inPos := by
  dsimp only [dtmInMoveOf, dtmCurTuple, DTM.step]
  cases M.trans cfg.state (readInput (List.ofFn x) cfg.inPos) (readInput a cfg.certPos)
      (fun τ => cfg.workTape τ (cfg.workPos τ)) with
  | none => simp [Move.apply]
  | some _ => rfl

private theorem tupActPred_certMove {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (mv : Move) :
    tupActPred M (dtmCurTuple x a cfg) (.certMove mv) =
      decide (dtmCertMoveOf M (dtmCurTuple x a cfg) = mv) := rfl

private theorem dtm_step_certPos_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) :
    (dtmCertMoveOf M (dtmCurTuple x a cfg)).apply cfg.certPos =
      (M.step (List.ofFn x) a cfg).certPos := by
  dsimp only [dtmCertMoveOf, dtmCurTuple, DTM.step]
  cases M.trans cfg.state (readInput (List.ofFn x) cfg.inPos) (readInput a cfg.certPos)
      (fun τ => cfg.workTape τ (cfg.workPos τ)) with
  | none => simp [Move.apply]
  | some _ => rfl

private theorem tupActPred_workMove {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (τ : Fin M.numTapes) (mv : Move) :
    tupActPred M (dtmCurTuple x a cfg) (.workMove τ mv) =
      decide (dtmWorkMoveOf M (dtmCurTuple x a cfg) τ = mv) := rfl

private theorem dtm_step_workPos_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (τ : Fin M.numTapes) :
    (dtmWorkMoveOf M (dtmCurTuple x a cfg) τ).apply (cfg.workPos τ) =
      (M.step (List.ofFn x) a cfg).workPos τ := by
  dsimp only [dtmWorkMoveOf, dtmCurTuple, DTM.step]
  cases M.trans cfg.state (readInput (List.ofFn x) cfg.inPos) (readInput a cfg.certPos)
      (fun τ => cfg.workTape τ (cfg.workPos τ)) with
  | none => simp [Move.apply]
  | some _ => rfl

private theorem cond_decide_eq {α : Type} [DecidableEq α] (sel : Bool) (u v s : α) :
    cond sel (decide (u = s)) (decide (v = s)) = decide (cond sel u v = s) := by
  cases sel <;> rfl

private theorem dtm_step_workTape_val_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (τ : Fin M.numTapes) (c : ℕ) :
    cond (!(tupActPred M (dtmCurTuple x a cfg) .halted) && decide (cfg.workPos τ = c))
      (dtmWorkWriteOf M (dtmCurTuple x a cfg) τ)
      (cfg.workTape τ c) =
      (M.step (List.ofFn x) a cfg).workTape τ c := by
  dsimp only [tupActPred, dtmWorkWriteOf, dtmCurTuple, DTM.step]
  cases M.trans cfg.state (readInput (List.ofFn x) cfg.inPos) (readInput a cfg.certPos)
      (fun τ' => cfg.workTape τ' (cfg.workPos τ')) with
  | none => rfl
  | some val =>
    rcases val with ⟨_, _, _, upd⟩
    dsimp only
    by_cases hc : c = cfg.workPos τ
    · subst hc; simp
    · have hc' : decide (cfg.workPos τ = c) = false :=
        decide_eq_false (fun h => hc h.symm)
      simp [hc, hc']

private theorem dtm_step_workTape_eq {M : DTM} {N : ℕ} (x : Fin N → Bool) (a : BitString)
    (cfg : DTM.Config M) (τ : Fin M.numTapes) (c : ℕ) (s : Fin (M.workSyms + 1)) :
    cond (!(tupActPred M (dtmCurTuple x a cfg) .halted) && decide (cfg.workPos τ = c))
      (tupActPred M (dtmCurTuple x a cfg) (.workWrite τ s))
      (decide (cfg.workTape τ c = s)) =
      decide ((M.step (List.ofFn x) a cfg).workTape τ c = s) := by
  change cond (!(tupActPred M (dtmCurTuple x a cfg) .halted) && decide (cfg.workPos τ = c))
      (decide (dtmWorkWriteOf M (dtmCurTuple x a cfg) τ = s))
      (decide (cfg.workTape τ c = s)) = _
  rw [cond_decide_eq, dtm_step_workTape_val_eq x a cfg τ c]

/-- Compile one deterministic transition step `cfg_t ↦ M.step (List.ofFn x) a cfg_t` (`t < T`)
    onto an existing `RegBundle N (CfgBit M T)`. -/
theorem compileDTMStep {M : DTM} {N T : ℕ} (a : BitString)
    (B : RegBundle N (CfgBit M T)) :
    ∃ B' : RegBundle N (CfgBit M T),
      B'.prog.gateCount ≤ B.prog.gateCount + dtmStepConst M * (T + 1) ^ 2 ∧
      ∀ (x : Fin N → Bool) (t : ℕ),
        t < T →
        (∀ b : CfgBit M T, B.eval x b = cfgBitVal (M.runSteps (List.ofFn x) a t) b) →
        (∀ b : CfgBit M T, B'.eval x b = cfgBitVal (M.runSteps (List.ofFn x) a (t + 1)) b) := by
  classical
  let eRead : StepRead M → LocalExpr B.wires
    | .inSym sym =>
        LocalExpr.anyList ((List.finRange (T + 1)).map (fun p =>
          .and (.wire (B.out (.inPos p))) (inCellSymExpr B.primaryWire p.val sym)))
    | .certSym sym =>
        LocalExpr.anyList ((List.finRange (T + 1)).map (fun p =>
          .and (.wire (B.out (.certPos p))) (.const (decide (readInput a p.val = sym)))))
    | .wRead τ s =>
        LocalExpr.anyList ((List.finRange (T + 1)).map (fun c =>
          .and (.wire (B.out (.workPos τ c))) (.wire (B.out (.workTape τ c s)))))
  have hCost1 : ∀ r : StepRead M, (eRead r).cost ≤ 1 + 6 * (T + 1) := by
    intro r
    cases r with
    | inSym sym =>
      dsimp only [eRead]
      have hc := LocalExpr.cost_anyList_le
        ((List.finRange (T + 1)).map (fun p =>
          LocalExpr.and (.wire (B.out (.inPos p))) (inCellSymExpr B.primaryWire p.val sym)))
        (B := 3) (fun e he => by
          rcases List.mem_map.mp he with ⟨p, _, rfl⟩
          have hIn := cost_inCellSymExpr_le B.primaryWire p.val sym
          simp only [LocalExpr.cost]; omega)
      simpa [List.length_map, List.length_finRange] using hc
    | certSym sym =>
      dsimp only [eRead]
      have hc := LocalExpr.cost_anyList_le
        ((List.finRange (T + 1)).map (fun p =>
          LocalExpr.and (.wire (B.out (.certPos p))) (.const (decide (readInput a p.val = sym)))))
        (B := 3) (fun e he => by
          rcases List.mem_map.mp he with ⟨p, _, rfl⟩
          simp [LocalExpr.cost])
      simpa [List.length_map, List.length_finRange] using hc
    | wRead τ s =>
      dsimp only [eRead]
      have hc := LocalExpr.cost_anyList_le
        ((List.finRange (T + 1)).map (fun c =>
          LocalExpr.and (.wire (B.out (.workPos τ c))) (.wire (B.out (.workTape τ c s)))))
        (B := 3) (fun e he => by
          rcases List.mem_map.mp he with ⟨c, _, rfl⟩
          simp [LocalExpr.cost])
      simpa [List.length_map, List.length_finRange] using hc
  rcases LocalExpr.compileFamily eRead with ⟨⟨M₁, P₁, outRead⟩, hG₁, hE₁⟩
  dsimp only at hG₁ hE₁
  let B₁_prog : Prog N M₁ := B.prog.trans P₁
  let cfgW₁ : CfgBit M T → Fin M₁ := fun b => castWire P₁ (B.out b)
  let e2 : DTMTuple M → LocalExpr M₁ := fun tup =>
    .and (.wire (cfgW₁ (.state tup.1)))
      (.and (.wire (outRead (.inSym tup.2.1)))
        (.and (.wire (outRead (.certSym tup.2.2.1)))
          (LocalExpr.allList ((List.finRange M.numTapes).map (fun τ =>
            .wire (outRead (.wRead τ (tup.2.2.2 τ))))))))
  rcases LocalExpr.compileFamily e2 with ⟨⟨M₂, P₂, outTup⟩, hG₂, hE₂⟩
  dsimp only at hG₂ hE₂
  let cfgW₂ : CfgBit M T → Fin M₂ := fun b => castWire P₂ (cfgW₁ b)
  let allTups : List (DTMTuple M) := (Finset.univ : Finset (DTMTuple M)).toList
  let eAct : StepAct M → LocalExpr M₂ := fun act =>
    LocalExpr.anyList ((allTups.filter (fun tup => tupActPred M tup act)).map
      (fun tup => .wire (outTup tup)))
  rcases LocalExpr.compileFamily eAct with ⟨⟨M₃, P₃, outAct⟩, hG₃, hE₃⟩
  dsimp only at hG₃ hE₃
  let cfgW₃ : CfgBit M T → Fin M₃ := fun b => castWire P₃ (cfgW₂ b)
  let eNext : CfgBit M T → LocalExpr M₃
    | .state q => .wire (outAct (.nextState q))
    | .inPos p' => posStepExpr (fun p => cfgW₃ (.inPos p)) (fun mv => outAct (.inMove mv)) p'
    | .certPos p' => posStepExpr (fun p => cfgW₃ (.certPos p)) (fun mv => outAct (.certMove mv)) p'
    | .workPos τ p' => posStepExpr (fun p => cfgW₃ (.workPos τ p)) (fun mv => outAct (.workMove τ mv)) p'
    | .workTape τ c s =>
        LocalExpr.mux
          (.and (.not (.wire (outAct .halted))) (.wire (cfgW₃ (.workPos τ c))))
          (.wire (outAct (.workWrite τ s)))
          (.wire (cfgW₃ (.workTape τ c s)))
  rcases LocalExpr.compileFamily eNext with ⟨⟨M₄, P₄, outNext⟩, hG₄, hE₄⟩
  dsimp only at hG₄ hE₄
  let fullProg : Prog N M₄ := ((B₁_prog.trans P₂).trans P₃).trans P₄
  refine ⟨⟨M₄, fullProg, outNext⟩, ?_, ?_⟩
  · simp only [fullProg, B₁_prog, Prog.gateCount_trans]
    have hSup1 : Finset.univ.sup (fun r : StepRead M => (eRead r).cost) ≤ 1 + 6 * (T + 1) :=
      Finset.sup_le fun r _ => hCost1 r
    have hSup2 : Finset.univ.sup (fun tup : DTMTuple M => (e2 tup).cost) ≤ M.numTapes + 6 := by
      refine Finset.sup_le fun tup _ => ?_
      dsimp only [e2, LocalExpr.cost]
      have hAll := LocalExpr.cost_allList_le
        ((List.finRange M.numTapes).map (fun τ => LocalExpr.wire (outRead (.wRead τ (tup.2.2.2 τ)))))
        (B := 0) (fun e he => by
          rcases List.mem_map.mp he with ⟨_, _, rfl⟩
          simp [LocalExpr.cost])
      rw [List.length_map, List.length_finRange] at hAll
      omega
    have hSup3 : Finset.univ.sup (fun act : StepAct M => (eAct act).cost) ≤
        4 * Fintype.card (DTMTuple M) + 2 := by
      refine Finset.sup_le fun act _ => ?_
      dsimp only [eAct]
      have hAny := LocalExpr.cost_anyList_le
        ((allTups.filter (fun tup => tupActPred M tup act)).map (fun tup => LocalExpr.wire (outTup tup)))
        (B := 0) (fun e he => by
          rcases List.mem_map.mp he with ⟨_, _, rfl⟩
          simp [LocalExpr.cost])
      rw [List.length_map] at hAny
      have hFilt : (allTups.filter (fun tup => tupActPred M tup act)).length ≤
          Fintype.card (DTMTuple M) := by
        have hLen : allTups.length = Fintype.card (DTMTuple M) := Finset.length_toList _
        rw [← hLen]
        exact List.length_filter_le _ _
      nlinarith
    have hSup4 : Finset.univ.sup (fun b : CfgBit M T => (eNext b).cost) ≤ 16 * (T + 1) := by
      refine Finset.sup_le fun b _ => ?_
      cases b with
      | state q => simp [eNext, LocalExpr.cost]
      | inPos p' =>
        have hp := cost_posStepExpr_le (fun p => cfgW₃ (.inPos p)) (fun mv => outAct (.inMove mv)) p'
        dsimp only [eNext]; omega
      | certPos p' =>
        have hp := cost_posStepExpr_le (fun p => cfgW₃ (.certPos p)) (fun mv => outAct (.certMove mv)) p'
        dsimp only [eNext]; omega
      | workPos τ p' =>
        have hp := cost_posStepExpr_le (fun p => cfgW₃ (.workPos τ p)) (fun mv => outAct (.workMove τ mv)) p'
        dsimp only [eNext]; omega
      | workTape τ c s =>
        simp only [eNext, LocalExpr.mux, LocalExpr.cost]
        omega
    have hB1 : P₁.gateCount ≤ Fintype.card (StepRead M) * (7 * (T + 1)) := by
      calc P₁.gateCount
          ≤ Fintype.card (StepRead M) * Finset.univ.sup (fun r => (eRead r).cost) := hG₁
        _ ≤ Fintype.card (StepRead M) * (1 + 6 * (T + 1)) := Nat.mul_le_mul_left _ hSup1
        _ ≤ Fintype.card (StepRead M) * (7 * (T + 1)) := Nat.mul_le_mul_left _ (by omega)
    have hB2 : P₂.gateCount ≤ Fintype.card (DTMTuple M) * (M.numTapes + 6) :=
      le_trans hG₂ (Nat.mul_le_mul_left _ hSup2)
    have hB3 : P₃.gateCount ≤ Fintype.card (StepAct M) * (4 * Fintype.card (DTMTuple M) + 2) :=
      le_trans hG₃ (Nat.mul_le_mul_left _ hSup3)
    have hCardCfg := card_cfgBit_le M T
    have hB4 : P₄.gateCount ≤
        (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * 16 * (T + 1) ^ 2 := by
      calc P₄.gateCount
          ≤ Fintype.card (CfgBit M T) * Finset.univ.sup (fun b => (eNext b).cost) := hG₄
        _ ≤ ((M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1)) *
              (16 * (T + 1)) := Nat.mul_le_mul hCardCfg hSup4
        _ = (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * 16 * (T + 1) ^ 2 := by
              ring
    have hT1 : 1 ≤ T + 1 := Nat.succ_pos T
    have hTsq : T + 1 ≤ (T + 1) ^ 2 := by nlinarith
    have h1sq : 1 ≤ (T + 1) ^ 2 := by nlinarith
    unfold dtmStepConst
    dsimp only
    nlinarith
  · intro x t htLt hInv b
    let cfg := M.runSteps (List.ofFn x) a t
    have hPosBounds := M.runSteps_maxWorkPos_le (List.ofFn x) a t
    have hInLe : cfg.inPos ≤ T := le_trans hPosBounds.2.1 (Nat.le_of_lt htLt)
    have hCertLe : cfg.certPos ≤ T := le_trans hPosBounds.2.2 (Nat.le_of_lt htLt)
    have hWorkLe : ∀ τ, cfg.workPos τ ≤ T :=
      fun τ => le_trans (dtm_workPos_le M (List.ofFn x) a t τ) (Nat.le_of_lt htLt)
    let w₀ := evalProg B.prog x
    let w₁ := evalProg P₁ w₀
    let w₂ := evalProg P₂ w₁
    let w₃ := evalProg P₃ w₂
    have hw₀_cfg : ∀ c : CfgBit M T, w₀ (B.out c) = cfgBitVal cfg c := hInv
    have hw₁_cfg : ∀ c : CfgBit M T, w₁ (cfgW₁ c) = cfgBitVal cfg c := by
      intro c; simp [w₁, cfgW₁, hw₀_cfg]
    have hw₂_cfg : ∀ c : CfgBit M T, w₂ (cfgW₂ c) = cfgBitVal cfg c := by
      intro c; simp [w₂, cfgW₂, hw₁_cfg]
    have hw₃_cfg : ∀ c : CfgBit M T, w₃ (cfgW₃ c) = cfgBitVal cfg c := by
      intro c; simp [w₃, cfgW₃, hw₂_cfg]
    have hw₁_read : ∀ r : StepRead M, w₁ (outRead r) = stepReadVal x a cfg r := by
      intro r
      dsimp only [w₁]
      rw [hE₁ w₀ r]
      cases r with
      | inSym sym =>
        dsimp only [eRead, stepReadVal]
        rw [LocalExpr.eval_anyList, List.any_map]
        have hEqFn : ((fun e => LocalExpr.eval w₀ e) ∘ fun p : Fin (T + 1) =>
            LocalExpr.and (.wire (B.out (.inPos p)))
              (inCellSymExpr B.primaryWire p.val sym)) =
            (fun p : Fin (T + 1) =>
              decide (cfg.inPos = p.val) && decide (readInput (List.ofFn x) p.val = sym)) := by
          funext p
          dsimp only [Function.comp]
          simp only [LocalExpr.eval, hw₀_cfg, cfgBitVal]
          rw [eval_inCellSymExpr B.primaryWire w₀ x (fun i => B.eval_primaryWire x i) p.val sym]
        rw [hEqFn, unique_finRange_hit cfg.inPos hInLe]
      | certSym sym =>
        dsimp only [eRead, stepReadVal]
        rw [LocalExpr.eval_anyList, List.any_map]
        have hEqFn : ((fun e => LocalExpr.eval w₀ e) ∘ fun p : Fin (T + 1) =>
            LocalExpr.and (.wire (B.out (.certPos p)))
              (.const (decide (readInput a p.val = sym)))) =
            (fun p : Fin (T + 1) =>
              decide (cfg.certPos = p.val) && decide (readInput a p.val = sym)) := by
          funext p
          simp [Function.comp, LocalExpr.eval, hw₀_cfg, cfgBitVal]
        rw [hEqFn, unique_finRange_hit cfg.certPos hCertLe]
      | wRead τ s =>
        dsimp only [eRead, stepReadVal]
        rw [LocalExpr.eval_anyList, List.any_map]
        have hEqFn : ((fun e => LocalExpr.eval w₀ e) ∘ fun c : Fin (T + 1) =>
            LocalExpr.and (.wire (B.out (.workPos τ c)))
              (.wire (B.out (.workTape τ c s)))) =
            (fun c : Fin (T + 1) =>
              decide (cfg.workPos τ = c.val) && decide (cfg.workTape τ c.val = s)) := by
          funext c
          simp [Function.comp, LocalExpr.eval, hw₀_cfg, cfgBitVal]
        rw [hEqFn, unique_finRange_hit (cfg.workPos τ) (hWorkLe τ)]
    let tup₀ : DTMTuple M := dtmCurTuple x a cfg
    have hw₂_tup : ∀ tup : DTMTuple M, w₂ (outTup tup) = decide (tup = tup₀) := by
      intro tup
      dsimp only [w₂]
      rw [hE₂ w₁ tup]
      dsimp only [e2, LocalExpr.eval]
      rw [hw₁_cfg, hw₁_read, hw₁_read, LocalExpr.eval_allList]
      dsimp only [cfgBitVal, stepReadVal]
      apply Bool.eq_iff_iff.mpr
      rw [decide_eq_true_eq]
      simp only [Bool.and_eq_true, list_all_eq_true_iff, List.mem_map, List.mem_finRange,
        true_and, forall_exists_index, forall_apply_eq_imp_iff, LocalExpr.eval, hw₁_read,
        stepReadVal, decide_eq_true_eq]
      rcases tup with ⟨q, isym, csym, wvec⟩
      dsimp only [tup₀, dtmCurTuple]
      simp only [Prod.mk.injEq]
      constructor
      · rintro ⟨hq, hi, hc, hw⟩
        exact ⟨hq.symm, hi.symm, hc.symm, (funext hw).symm⟩
      · rintro ⟨rfl, rfl, rfl, rfl⟩
        exact ⟨rfl, rfl, rfl, fun _ => rfl⟩
    have hw₃_act : ∀ act : StepAct M, w₃ (outAct act) = tupActPred M tup₀ act := by
      intro act
      dsimp only [w₃]
      rw [hE₃ w₂ act]
      dsimp only [eAct]
      rw [LocalExpr.eval_anyList, List.any_map]
      have hEqFn : ((fun e => LocalExpr.eval w₂ e) ∘ fun tup : DTMTuple M =>
          LocalExpr.wire (outTup tup)) =
          (fun tup : DTMTuple M => decide (tup = tup₀)) := by
        funext tup
        exact hw₂_tup tup
      rw [hEqFn]
      exact unique_univ_filter_hit tup₀ (fun tup => tupActPred M tup act)
    rw [dtm_runSteps_succ]
    have hEvalFull : (RegBundle.mk M₄ fullProg outNext).eval x b = (eNext b).eval w₃ := by
      simp only [RegBundle.eval, fullProg, B₁_prog, evalProg_trans]
      exact hE₄ w₃ b
    rw [hEvalFull]
    cases b with
    | state q =>
      dsimp only [eNext, LocalExpr.eval, cfgBitVal]
      rw [hw₃_act]
      exact tupActPred_nextState x a cfg q
    | inPos p' =>
      dsimp only [eNext, cfgBitVal]
      have hMvW : ∀ mv : Move, w₃ (outAct (.inMove mv)) = decide (dtmInMoveOf M tup₀ = mv) := by
        intro mv; rw [hw₃_act]; exact tupActPred_inMove x a cfg mv
      rw [eval_posStepExpr w₃ (fun p => cfgW₃ (.inPos p)) (fun mv => outAct (.inMove mv))
        cfg.inPos (Nat.lt_succ_of_le hInLe) (dtmInMoveOf M tup₀)
        (fun p => hw₃_cfg (.inPos p)) hMvW p']
      rw [dtm_step_inPos_eq x a cfg]
    | certPos p' =>
      dsimp only [eNext, cfgBitVal]
      have hMvW : ∀ mv : Move, w₃ (outAct (.certMove mv)) = decide (dtmCertMoveOf M tup₀ = mv) := by
        intro mv; rw [hw₃_act]; exact tupActPred_certMove x a cfg mv
      rw [eval_posStepExpr w₃ (fun p => cfgW₃ (.certPos p)) (fun mv => outAct (.certMove mv))
        cfg.certPos (Nat.lt_succ_of_le hCertLe) (dtmCertMoveOf M tup₀)
        (fun p => hw₃_cfg (.certPos p)) hMvW p']
      rw [dtm_step_certPos_eq x a cfg]
    | workPos τ p' =>
      dsimp only [eNext, cfgBitVal]
      have hMvW : ∀ mv : Move, w₃ (outAct (.workMove τ mv)) =
          decide (dtmWorkMoveOf M tup₀ τ = mv) := by
        intro mv; rw [hw₃_act]; exact tupActPred_workMove x a cfg τ mv
      rw [eval_posStepExpr w₃ (fun p => cfgW₃ (.workPos τ p)) (fun mv => outAct (.workMove τ mv))
        (cfg.workPos τ) (Nat.lt_succ_of_le (hWorkLe τ)) (dtmWorkMoveOf M tup₀ τ)
        (fun p => hw₃_cfg (.workPos τ p)) hMvW p']
      rw [dtm_step_workPos_eq x a cfg τ]
    | workTape τ c s =>
      dsimp only [eNext, cfgBitVal]
      rw [LocalExpr.eval_mux]
      simp only [LocalExpr.eval, hw₃_act, hw₃_cfg, cfgBitVal]
      exact dtm_step_workTape_eq x a cfg τ c.val s

/-- Compile `t ≤ T` steps of `M.runSteps (List.ofFn x) a t` into a polynomial-size `RegBundle`. -/
theorem compileDTMRollout (M : DTM) (N T : ℕ) (a : BitString) :
    ∀ (t : ℕ) (_ht : t ≤ T),
      ∃ B : RegBundle N (CfgBit M T),
        B.prog.gateCount ≤
          (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1) +
          t * (dtmStepConst M * (T + 1) ^ 2) ∧
        ∀ (x : Fin N → Bool) (b : CfgBit M T),
          B.eval x b = cfgBitVal (M.runSteps (List.ofFn x) a t) b
  | 0, _ => by
      let initExprs : CfgBit M T → LocalExpr N :=
        fun b => .const (cfgBitVal M.initConfig b)
      rcases LocalExpr.compileFamily initExprs with ⟨⟨M₀, P₀, outs₀⟩, hG₀, hE₀⟩
      dsimp only at hG₀ hE₀
      refine ⟨⟨M₀, P₀, outs₀⟩, ?_, ?_⟩
      · simp only [Nat.zero_mul, Nat.add_zero]
        have hSup : Finset.univ.sup (fun b => (initExprs b).cost) ≤ 1 :=
          Finset.sup_le fun _ _ => by simp [initExprs, LocalExpr.cost]
        calc P₀.gateCount
            ≤ Fintype.card (CfgBit M T) * 1 := le_trans hG₀ (Nat.mul_le_mul_left _ hSup)
          _ = Fintype.card (CfgBit M T) := Nat.mul_one _
          _ ≤ (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1) :=
              card_cfgBit_le M T
      · intro x b
        simp only [RegBundle.eval, DTM.runSteps, DTM.runFrom]
        rw [hE₀ x b]
        rfl
  | t + 1, ht => by
      have htLt : t < T := Nat.lt_of_succ_le ht
      obtain ⟨B_t, hGt, hEt⟩ := compileDTMRollout M N T a t (Nat.le_of_lt htLt)
      obtain ⟨B_next, hGnext, hEnext⟩ := compileDTMStep a B_t
      refine ⟨B_next, ?_, ?_⟩
      · calc B_next.prog.gateCount
            ≤ B_t.prog.gateCount + dtmStepConst M * (T + 1) ^ 2 := hGnext
          _ ≤ (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1) +
                t * (dtmStepConst M * (T + 1) ^ 2) + dtmStepConst M * (T + 1) ^ 2 :=
              Nat.add_le_add_right hGt _
          _ = (M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)) * (T + 1) +
                (t + 1) * (dtmStepConst M * (T + 1) ^ 2) := by ring
      · intro x b
        exact hEnext x t htLt (hEt x) b

/-- Any fixed `T`-step advice-driven `DTM` computation on `N`-bit inputs compiles into an
    `(other, change)` `Decider N` of size `O((T + 1)^3)`. -/
theorem dtm_advice_to_decider (M : DTM) (N T : ℕ) (a : BitString) :
    ∃ D : Decider N,
      D.gateCount ≤
        (dtmStepConst M + 4 * M.numStates + 8 + M.numTapes * (M.workSyms + 2)) * (T + 1) ^ 3 ∧
      ∀ x : Fin N → Bool,
        D.eval x = M.isAccept (M.runSteps (List.ofFn x) a T).state := by
  obtain ⟨B_T, hGT, hET⟩ := compileDTMRollout M N T a T le_rfl
  let accStates : List (Fin (M.numStates + 1)) :=
    (List.finRange (M.numStates + 1)).filter (fun q => M.isAccept q)
  let accExpr : LocalExpr B_T.wires :=
    LocalExpr.anyList (accStates.map (fun q => .wire (B_T.out (.state q))))
  rcases LocalExpr.compile accExpr with ⟨⟨M_out, P_out, w_out⟩, hGout, hEout⟩
  dsimp only at hGout hEout
  refine ⟨⟨M_out, B_T.prog.trans P_out, .inr w_out⟩, ?_, ?_⟩
  · simp only [Decider.gateCount, Prog.gateCount_trans, hGout]
    have hAccCost : accExpr.cost ≤ 1 + 3 * (M.numStates + 1) := by
      have hc := LocalExpr.cost_anyList_le
        (accStates.map (fun q => LocalExpr.wire (B_T.out (.state q))))
        (B := 0) (fun e he => by
          rcases List.mem_map.mp he with ⟨_, _, rfl⟩
          simp [LocalExpr.cost])
      rw [List.length_map] at hc
      have hFilt : accStates.length ≤ M.numStates + 1 := by
        calc accStates.length
            ≤ (List.finRange (M.numStates + 1)).length := List.length_filter_le _ _
          _ = M.numStates + 1 := List.length_finRange
      nlinarith
    have h1 : 1 ≤ (T + 1) ^ 3 := Nat.one_le_pow 3 (T + 1) (Nat.succ_pos T)
    have hT1 : T + 1 ≤ (T + 1) ^ 3 := by
      have : (T + 1) ^ 1 ≤ (T + 1) ^ 3 := Nat.pow_le_pow_right (Nat.succ_pos T) (by decide)
      simpa using this
    have hT3 : T * (dtmStepConst M * (T + 1) ^ 2) ≤ dtmStepConst M * (T + 1) ^ 3 := by
      have : T ≤ T + 1 := Nat.le_succ T
      calc T * (dtmStepConst M * (T + 1) ^ 2)
          ≤ (T + 1) * (dtmStepConst M * (T + 1) ^ 2) := Nat.mul_le_mul_right _ this
        _ = dtmStepConst M * (T + 1) ^ 3 := by ring
    let C₀ : ℕ := M.numStates + 3 + M.numTapes + M.numTapes * (M.workSyms + 1)
    have hPart1 : C₀ * (T + 1) ≤ C₀ * (T + 1) ^ 3 :=
      Nat.mul_le_mul_left C₀ hT1
    have hPart2 : accExpr.cost ≤ (3 * M.numStates + 4) * (T + 1) ^ 3 := by
      calc accExpr.cost
          ≤ 3 * M.numStates + 4 := by omega
        _ = (3 * M.numStates + 4) * 1 := (Nat.mul_one _).symm
        _ ≤ (3 * M.numStates + 4) * (T + 1) ^ 3 := Nat.mul_le_mul_left _ h1
    have hSumLe : B_T.prog.gateCount + accExpr.cost ≤
        (C₀ + dtmStepConst M + (3 * M.numStates + 4)) * (T + 1) ^ 3 := by
      have hGT' : B_T.prog.gateCount ≤ C₀ * (T + 1) + T * (dtmStepConst M * (T + 1) ^ 2) := hGT
      calc B_T.prog.gateCount + accExpr.cost
          ≤ C₀ * (T + 1) ^ 3 + dtmStepConst M * (T + 1) ^ 3 +
              (3 * M.numStates + 4) * (T + 1) ^ 3 := by omega
        _ = (C₀ + dtmStepConst M + (3 * M.numStates + 4)) * (T + 1) ^ 3 := by ring
    have hMulTapes : M.numTapes + M.numTapes * (M.workSyms + 1) =
        M.numTapes * (M.workSyms + 2) := by ring
    exact le_trans hSumLe (Nat.mul_le_mul_right ((T + 1) ^ 3) (by dsimp only [C₀]; omega))
  · intro x
    simp only [Decider.eval, evalProg_trans]
    rw [hEout (evalProg B_T.prog x)]
    dsimp only [accExpr]
    rw [LocalExpr.eval_anyList, List.any_map]
    let q_fin := (M.runSteps (List.ofFn x) a T).state
    have hStateW : ∀ q : Fin (M.numStates + 1),
        (LocalExpr.wire (B_T.out (.state q))).eval (evalProg B_T.prog x) = decide (q_fin = q) :=
      fun q => hET x (.state q)
    apply Bool.eq_iff_iff.mpr
    rw [list_any_eq_true_iff]
    constructor
    · rintro ⟨q, hMem, hEv⟩
      dsimp only [Function.comp] at hEv
      rw [hStateW q, decide_eq_true_eq] at hEv
      rw [List.mem_filter] at hMem
      subst hEv
      exact hMem.2
    · intro hAcc
      refine ⟨q_fin, ?_, ?_⟩
      · rw [List.mem_filter]
        exact ⟨List.mem_finRange q_fin, hAcc⟩
      · dsimp only [Function.comp]
        rw [hStateW q_fin]
        exact decide_eq_true rfl

/-- **Pippenger–Fischer Theorem for `(other, change)` Circuits (`ClassPpoly_to_PolySignClass`)**:
    Every nonuniform `P/poly` language (`L ∈ ClassPpoly`) compiles into a polynomial-size family
    of shared-wire `(other, change)` circuits (`toCoded L ∈ PolySignClass`). -/
theorem ClassPpoly_to_PolySignClass {L : Question BitString} (hL : L ∈ ClassPpoly) :
    toCoded L ∈ PolySignClass := by
  rcases hL with ⟨M, ct, kt, ca, ka, advice, hAdvLen, hDec⟩
  let K_M : ℕ := dtmStepConst M + 4 * M.numStates + 8 + M.numTapes * (M.workSyms + 2)
  let deg1 : ℕ := max ka 1
  let C1 : ℕ := ca + 2
  let degT : ℕ := deg1 * kt
  let CT : ℕ := ct * C1 ^ kt + 1
  refine ⟨3 * degT, K_M * CT ^ 3, fun N => ?_⟩
  let a := advice N
  let T := polyBound ct kt (N + a.length)
  obtain ⟨D, hDGate, hDEval⟩ := dtm_advice_to_decider M N T a
  refine ⟨D, ?_, ?_⟩
  · have hAdvN : a.length ≤ ca * (N + 1) ^ ka := hAdvLen N
    have hPowKa : (N + 1) ^ ka ≤ (N + 1) ^ deg1 :=
      Nat.pow_le_pow_right (Nat.succ_pos N) (le_max_left _ _)
    have hPow1 : N + 1 ≤ (N + 1) ^ deg1 := by
      have : (N + 1) ^ 1 ≤ (N + 1) ^ deg1 :=
        Nat.pow_le_pow_right (Nat.succ_pos N) (le_max_right _ _)
      simpa using this
    have hOneDeg1 : 1 ≤ (N + 1) ^ deg1 := Nat.one_le_pow _ _ (Nat.succ_pos N)
    have hInner : N + a.length + 1 ≤ C1 * (N + 1) ^ deg1 := by
      have h1 : a.length ≤ ca * (N + 1) ^ deg1 :=
        le_trans hAdvN (Nat.mul_le_mul_left ca hPowKa)
      dsimp only [C1]
      nlinarith
    have hTBound : T + 1 ≤ CT * (N + 1) ^ degT := by
      have hPowKt : (N + a.length + 1) ^ kt ≤ (C1 * (N + 1) ^ deg1) ^ kt :=
        Nat.pow_le_pow_left hInner kt
      have hOneDegT : 1 ≤ (N + 1) ^ degT := Nat.one_le_pow _ _ (Nat.succ_pos N)
      calc T + 1
          = ct * (N + a.length + 1) ^ kt + 1 := rfl
        _ ≤ ct * (C1 * (N + 1) ^ deg1) ^ kt + (N + 1) ^ degT :=
            Nat.add_le_add (Nat.mul_le_mul_left ct hPowKt) hOneDegT
        _ = ct * C1 ^ kt * (N + 1) ^ degT + (N + 1) ^ degT := by
            dsimp only [degT]
            rw [Nat.mul_pow, ← Nat.pow_mul]
            ring
        _ = CT * (N + 1) ^ degT := by
            dsimp only [CT]; ring
    calc D.gateCount
        ≤ K_M * (T + 1) ^ 3 := hDGate
      _ ≤ K_M * (CT * (N + 1) ^ degT) ^ 3 :=
          Nat.mul_le_mul_left K_M (Nat.pow_le_pow_left hTBound 3)
      _ = K_M * CT ^ 3 * (N + 1) ^ (3 * degT) := by
          rw [Nat.mul_pow, ← Nat.pow_mul, Nat.mul_comm degT 3]
          ring
  · intro x
    rw [hDEval x]
    have hLen : (List.ofFn x).length = N := List.length_ofFn
    have hSpec := (hDec (List.ofFn x)).2
    simp only [hLen] at hSpec
    exact hSpec

/-- Every `L ∈ ClassPpoly` has polynomially bounded slice multiplicative complexity `PanelCost.J 1`. -/
theorem ClassPpoly_imp_poly_panelCost_J_one {L : Question BitString} (hL : L ∈ ClassPpoly) :
    ∃ k C₀ : ℕ, ∀ N : ℕ, PanelCost.J 1 (sliceAt L N) ≤ C₀ * (N + 1) ^ k :=
  polySignClass_imp_poly_panelCost_J_one (ClassPpoly_to_PolySignClass hL)

/-- **Bridge 1(a) — Superpolynomial `PanelCost.J 1` / `PolySignClass` Escape ⇒ `L ∉ P/poly` & `P ≠ NP`** -/
theorem bridge1a_superpoly_panelCost_separates_ClassP_ClassNP :
    ClassP ⊆ ClassPpoly ∧
    (∀ L ∈ ClassPpoly,
      toCoded L ∈ PolySignClass ∧
      ∃ k C₀ : ℕ, ∀ N : ℕ, PanelCost.J 1 (sliceAt L N) ≤ C₀ * (N + 1) ^ k) ∧
    (∀ {L : Question BitString},
      L ∈ ClassNP →
      ((∀ k C₀ : ℕ, ∃ N : ℕ, C₀ * (N + 1) ^ k < PanelCost.J 1 (sliceAt L N)) ∨
        toCoded L ∉ PolySignClass) →
      L ∉ ClassPpoly ∧
      ClassP ≠ ClassNP ∧
      (∃ d ∈ Asymptotic.annihilator ClassP, ∀ m : ℕ, L (d m).1 ≠ L (d m).2) ∧
      (∀ {panel : ℕ → List ↥ClassP}, Asymptotic.Exhausts panel →
        ∀ m : ℕ, Asymptotic.E (panel m) L = 1)) := by
  refine ⟨ClassP_subset_ClassPpoly, ?_, ?_⟩
  · intro L hPpoly
    exact ⟨ClassPpoly_to_PolySignClass hPpoly, ClassPpoly_imp_poly_panelCost_J_one hPpoly⟩
  · intro L hLNP hHard
    have hNotPolySign : toCoded L ∉ PolySignClass := by
      rcases hHard with hSuperMC | hNotPS
      · intro hPS
        rcases polySignClass_imp_poly_panelCost_J_one hPS with ⟨k, C₀, hBound⟩
        obtain ⟨N, hGt⟩ := hSuperMC k C₀
        exact Nat.lt_irrefl _ (Nat.lt_of_le_of_lt (hBound N) hGt)
      · exact hNotPS
    have hNotPpoly : L ∉ ClassPpoly := fun hPp => hNotPolySign (ClassPpoly_to_PolySignClass hPp)
    have hNotP : L ∉ ClassP := fun hP => hNotPpoly (ClassP_subset_ClassPpoly hP)
    have hPneNP : ClassP ≠ ClassNP := by
      intro hEq
      rw [hEq] at hNotP
      exact hNotP hLNP
    obtain ⟨panel₀, hExh₀⟩ := exists_exhausting_P_panel
    have hNotDer : ¬LogicOfSigns.Derives ClassP L :=
      fun hD => hNotP (derives_closed_ClassP L hD)
    obtain ⟨d, hdAnn, hOpp⟩ := (Asymptotic.escape hExh₀ L).mp hNotDer
    refine ⟨hNotPpoly, hPneNP, ⟨d, hdAnn, hOpp⟩, ?_⟩
    intro panel hExh
    exact (Asymptotic.escapes_iff hExh L).mpr ⟨d, hdAnn, hOpp⟩

/-- Nonuniform `PolySignClass` is ALSO uncountably non-exhaustible. -/
theorem PolySignClass_not_exhaustible :
    ¬∃ panel : ℕ → List (CodedInput → Bool),
      (∀ m q, q ∈ panel m → q ∈ PolySignClass) ∧
      (∀ q ∈ PolySignClass, ∃ M, ∀ m ≥ M, q ∈ panel m) := by
  rintro ⟨panel, _, hExh⟩
  apply nonuniform_zero_gate_not_exhaustible
  let toZeroGate (q : CodedInput → Bool) : Option ↥NonuniformZeroGate :=
    letI := Classical.propDecidable
    let Lq : Question BitString := fun s => q (bitStringToCoded s)
    if h : Lq ∈ NonuniformZeroGate then some ⟨Lq, h⟩ else none
  refine ⟨fun m => (panel m).filterMap toZeroGate, ?_⟩
  intro ⟨L, a, ha⟩
  let qa : CodedInput → Bool := fun z => a z.1
  have hqaMem : qa ∈ PolySignClass :=
    ⟨0, 0, fun N => ⟨⟨N, .nil N, .inl (a N)⟩,
      by simp [Decider.gateCount, Prog.gateCount], fun _ => rfl⟩⟩
  obtain ⟨M, hM⟩ := hExh qa hqaMem
  refine ⟨M, fun m hm => ?_⟩
  rw [List.mem_filterMap]
  refine ⟨qa, hM m hm, ?_⟩
  have hEqL : (fun s : BitString => qa (bitStringToCoded s)) = L := by
    funext s
    dsimp only [qa, bitStringToCoded]
    exact (ha s).symm
  have hMemZ : (fun s : BitString => qa (bitStringToCoded s)) ∈ NonuniformZeroGate :=
    ⟨a, fun _ => rfl⟩
  dsimp only [toZeroGate]
  simp only [hMemZ, ↓reduceDIte, Option.some.injEq]
  exact Subtype.ext hEqL

/-- **Bridge 1(b) — Uniform vs Non-Uniform Completeness & Panel-Exhaustion Contrast** -/
theorem bridge1b_uniform_vs_nonuniform_panel_duality :
    (∃ panel : ℕ → List ↥ClassP, Asymptotic.Exhausts panel) ∧
    (Asymptotic.double ClassP = ClassP) ∧
    (∀ L ∈ ClassP, toCoded L ∈ PolySignClass) ∧
    (¬∃ panel : ℕ → List ↥ClassPpoly, Asymptotic.Exhausts panel) ∧
    (¬∃ panel : ℕ → List (CodedInput → Bool),
      (∀ m q, q ∈ panel m → q ∈ PolySignClass) ∧
      (∀ q ∈ PolySignClass, ∃ M, ∀ m ≥ M, q ∈ panel m)) ∧
    (∀ (panel : ℕ → List (CodedInput → Bool))
       (_hSub : ∀ m q, q ∈ panel m → q ∈ PolySignClass)
       (_hExh : ∀ q ∈ PolySignClass, ∃ M, ∀ m ≥ M, q ∈ panel m)
       (b : CodedInput → Bool),
      (b ∉ PolySignClass ↔
        ∃ d : ℕ → CodedInput × CodedInput,
          (∀ q ∈ PolySignClass, EventualAgree q d) ∧
          (∀ m : ℕ, b (d m).1 ≠ b (d m).2)) ∧
      ObeliskV6.Analysis.Information.Shannon.ent ![(1 : ℝ) / 2, 1 / 2] = Real.log 2) :=
  ⟨exists_exhausting_P_panel,
   ClassP_eq_double_annihilator,
   fun _ hL => ClassPpoly_to_PolySignClass (ClassP_subset_ClassPpoly hL),
   ClassPpoly_not_exhaustible,
   PolySignClass_not_exhaustible,
   poly_circuit_escape⟩

end ObeliskUnifiedComplexityDuality
