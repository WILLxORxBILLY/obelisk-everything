import StandardComplexity
import ObeliskFrontierDualityAndTransvection
import ObeliskV6.Analysis.Record.PanelCost
import ObeliskV6.Analysis.Information.SignCircuitCut
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

set_option autoImplicit false

/-!
# Track 5: Unified Lean 4.36.0 Bridge Across `StandardComplexity`, `#SAT` Minimum-Probe Repair Duality, `PanelCost`, and `TripleCutRank` / `SQS`

Unites four read-only Lean 4.36.0 developments in one single kernel-verified module:
1. **`ObeliskStandardComplexity`** (`StandardComplexity.lean`): multi-tape `DTM`, `ClassP`, `ClassNP`,
   `ClassPpoly`, `SharpP`, `NPComplete`, `ClassP_eq_double_annihilator`,
   `ClassP_eq_ClassNP_iff_annihilators_eq`, `ClassP_ne_ClassNP_iff_orthogonal_sequence`,
   `ClassP_eq_ClassNP_iff_panel_entropy_zero`, `ClassPpoly_not_exhaustible`.
2. **`ObeliskV6.Analysis.Record.PanelCost` & `ObeliskV6.Analysis.Information.SignCircuitCut`**:
   shared-wire `(other, change)` circuits (`Prog`, `Decider`), multiplicative complexity
   `PanelCost.J 1 = PanelCost.andCost`, width-`w` entropy threshold `PanelCost.threshold`,
   `PolySignClass`, `poly_circuit_escape`, `blockSwitch_changeCount_ge`, and `cut_wires_card_le`.
3. **`Lane3.ObeliskFrontier`** (`ObeliskFrontierDualityAndTransvection.lean`):
   `obelisk_probe_sat_cnf_minimum_repair_duality` (`#SAT` ↔ Use-Synthesis minimum-probe repair threshold).
4. **`TripleCutRank` / `SQS`** (`matJXorI (2 ^ r)` over `ZMod 2`): involutive full-rank cut operator
   `J_{2^r} ⊕ I_{2^r}` embedded across the balanced triple-cut bipartition `𝒯_A ⊔ 𝒯_B`.
-/

namespace ObeliskUnifiedComplexityDuality

open Perp LogicOfSigns
open ObeliskStandardComplexity
open ObeliskV6.Analysis.Information.SignCircuitCut
open Lane3.ObeliskFrontier
open Matrix Finset
open scoped BigOperators

/-! ## Section 1: Textbook `ClassP` / `ClassNP` / `ClassPpoly` ↔ `PolySignClass` & `PanelCost` Bridge -/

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

/-! ### 1.1 Constructive Pippenger–Fischer Compiler: `ClassPpoly` (`DTM` + Advice) → `PolySignClass` -/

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

/-! ### 1.2 One-Hot Register Encoding of Bounded Multi-Tape `DTM` Configurations -/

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

/-! ### 1.3 Bridge 1(a) & 1(b): Superpolynomial Multiplicative Separation & Uniform vs Nonuniform Duality -/

/-- **Bridge 1(a) — Superpolynomial `PanelCost.J 1` / `PolySignClass` Escape ⇒ `L ∉ P/poly` & `P ≠ NP`**:
    1. `ClassP ⊆ ClassPpoly` (`ClassP_subset_ClassPpoly`), and every `L ∈ ClassPpoly` satisfies
       `toCoded L ∈ PolySignClass` and has polynomially bounded `PanelCost.J 1 (sliceAt L N)`.
    2. Consequently, for any `L ∈ ClassNP`, if **either** `L` has superpolynomial slice multiplicative
       complexity (`∀ k C₀, ∃ N, C₀ * (N + 1) ^ k < PanelCost.J 1 (sliceAt L N)`) **or**
       `toCoded L ∉ PolySignClass`, then:
       - `L ∉ ClassPpoly` (and `L ∉ ClassP`),
       - **`ClassP ≠ ClassNP`**,
       - there exists an asymptotic eventual-agreement opposite-answer sequence
         `d ∈ Asymptotic.annihilator ClassP` with `∀ m, L (d m).1 ≠ L (d m).2`, and
       - for **every** exhausting `ClassP`-panel `panel`, `Asymptotic.E (panel m) L = 1` for all `m`. -/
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

/-- Nonuniform `PolySignClass` is ALSO uncountably non-exhaustible: no countable prefix schedule
    `panel : ℕ → List (CodedInput → Bool)` can exhaust `PolySignClass`. -/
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

/-- **Bridge 1(b) — Uniform vs Non-Uniform Completeness & Panel-Exhaustion Contrast**:
    Unites in one theorem:
    1. **Uniform Completeness (`ClassP`):** `ClassP` admits a countable exhausting panel schedule
       (`exists_exhausting_P_panel`) and equals its asymptotic double annihilator
       (`Asymptotic.double ClassP = ClassP`, `ClassP_eq_double_annihilator`), embedding into
       `PolySignClass` (`L ∈ ClassP → toCoded L ∈ PolySignClass`).
    2. **Non-Uniform Uncountability (`ClassPpoly` & `PolySignClass`):** Neither `ClassPpoly`
       (`ClassPpoly_not_exhaustible`) nor `PolySignClass` (`PolySignClass_not_exhaustible`) admits
       a countable exhausting panel schedule.
    3. **Circuit-Panel Escape Schema (`SignCircuitCut.poly_circuit_escape`):** `poly_circuit_escape`
       retains the one-bit Shannon barrier `Shannon.ent ![1/2, 1/2] = log 2` across any given
       circuit-panel schedule, explaining why countable exhaustion requires uniform `ClassP`! -/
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


/-! ## Section 2: `#SAT` Minimum-Probe Repair Duality ↔ `ClassP` / `ClassNP` / `SharpP` Bridge -/

/-- Variable-size CNF formula `(n, Φ)` with `n` Boolean variables and `Φ : CNF n`. -/
abbrev PackedCNF := Σ n : ℕ, CNF n

/-- Boolean satisfiability of a CNF formula `Φ : CNF n`. -/
def isSat {n : ℕ} (Φ : CNF n) : Bool :=
  decide (∃ σ : Fin n → Bool, evalCNF σ Φ = true)

/-- `#SAT(Φ)`: exact number of satisfying truth assignments of `Φ : CNF n`. -/
def sharpSat {n : ℕ} (Φ : CNF n) : ℕ :=
  Fintype.card {σ : Fin n → Bool // evalCNF σ Φ = true}

/-- Obelisk Use-Synthesis resolution predicate for `duality.py:as_relation` on `Φ : CNF n`. -/
def cnfProbeResolves {n : ℕ} (Φ : CNF n) (mask : Fin (2 * n) → Bool) : Bool :=
  Lane3.ObeliskAlgorithm.maskResolves (cnfRelRecord Φ) (cnfRelTarget Φ) (cnfRelProbes Φ) mask

/-- Set of achievable resolving probe counts for `Φ`'s Obelisk Use-Synthesis table. -/
def cnfResolvingCosts {n : ℕ} (Φ : CNF n) : Set ℕ :=
  {c : ℕ | ∃ mask : Fin (2 * n) → Bool,
    Lane3.ObeliskAlgorithm.maskCost (2 * n) mask = c ∧ cnfProbeResolves Φ mask = true}

/-- Minimum Obelisk Use-Synthesis probe-repair cost `sInf (cnfResolvingCosts Φ)`. -/
noncomputable def minProbeRepairCost {n : ℕ} (Φ : CNF n) : ℕ :=
  sInf (cnfResolvingCosts Φ)

/-- Number of threshold-`n` resolving Obelisk Use-Synthesis probe masks for `Φ : CNF n`. -/
def optProbeRepairCount {n : ℕ} (Φ : CNF n) : ℕ :=
  Fintype.card {mask : Fin (2 * n) → Bool //
    Lane3.ObeliskAlgorithm.maskCost (2 * n) mask = n ∧ cnfProbeResolves Φ mask = true}

private theorem allTrue_maskCost (M : ℕ) :
    Lane3.ObeliskAlgorithm.maskCost M (fun _ => true) = M := by
  induction M with
  | zero => rfl
  | succ M ih =>
    unfold Lane3.ObeliskAlgorithm.maskCost
    dsimp only [Bool.toNat]
    rw [ih]
    exact Nat.add_comm 1 M

/-- Whenever every clause of `Φ : CNF n` is non-empty, selecting all `2n` literal probes resolves
    the Obelisk Use-Synthesis table `(cnfRelRecord Φ, cnfRelTarget Φ)` with cost `2 * n`. -/
theorem allTrue_resolves_of_nonempty_clauses {n : ℕ} (Φ : CNF n)
    (hNe : ∀ cl ∈ Φ, cl ≠ []) :
    cnfProbeResolves Φ (fun _ => true) = true ∧
      2 * n ∈ cnfResolvingCosts Φ := by
  have hRes : cnfProbeResolves Φ (fun _ => true) = true := by
    unfold cnfProbeResolves
    rw [cnfRel_maskResolves_iff]
    intro r
    by_cases hlt : r.val < n
    · refine ⟨litToProbeIdx ⟨r.val, hlt⟩ true, rfl, ?_⟩
      unfold cnfEdgeHas
      split
      · rw [decide_eq_true_eq]
        have hp := congrArg Prod.fst
          (Equiv.symm_apply_apply (litProbeEquiv n) (⟨r.val, hlt⟩, true))
        exact hp
      · next hnlt => exact False.elim (hnlt hlt)
    · let cIdx : Fin Φ.length := ⟨r.val - n, by omega⟩
      have hClMem : Φ.get cIdx ∈ Φ := List.get_mem Φ cIdx
      have hClNe : Φ.get cIdx ≠ [] := hNe (Φ.get cIdx) hClMem
      cases hCl : Φ.get cIdx with
      | nil => exact False.elim (hClNe hCl)
      | cons lit rest =>
        refine ⟨litToProbeIdx lit.1 lit.2, rfl, ?_⟩
        unfold cnfEdgeHas
        split
        · next hlt' => exact False.elim (hlt hlt')
        · show (Φ.get cIdx).any (fun l => decide (litToProbeIdx l.1 l.2 = litToProbeIdx lit.1 lit.2)) = true
          rw [hCl]
          simp
  exact ⟨hRes, ⟨fun _ => true, allTrue_maskCost (2 * n), hRes⟩⟩

/-- Exact characterization of `minProbeRepairCost Φ` and `optProbeRepairCount Φ` in both the
    `SAT` (`isSat Φ = true`) and `UNSAT` (`isSat Φ = false`) regimes. -/
theorem cnf_probe_repair_sat_vs_unsat {n : ℕ} (Φ : CNF n) :
    (optProbeRepairCount Φ = sharpSat Φ) ∧
    (isSat Φ = true ↔
      (n ∈ cnfResolvingCosts Φ ∧ minProbeRepairCost Φ = n ∧ 1 ≤ optProbeRepairCount Φ)) ∧
    (isSat Φ = false ↔
      (optProbeRepairCount Φ = 0 ∧ ∀ c ∈ cnfResolvingCosts Φ, n + 1 ≤ c)) ∧
    (isSat Φ = false → (∀ cl ∈ Φ, cl ≠ []) →
      minProbeRepairCost Φ ∈ cnfResolvingCosts Φ ∧
      n + 1 ≤ minProbeRepairCost Φ ∧ minProbeRepairCost Φ ≤ 2 * n) := by
  have ⟨hLower, hCardEq, hUnsatIff, _⟩ := obelisk_probe_sat_cnf_minimum_repair_duality
  have hCountEq : optProbeRepairCount Φ = sharpSat Φ := (hCardEq Φ).symm
  refine ⟨hCountEq, ?_, ?_, ?_⟩
  · constructor
    · intro hSat
      rw [isSat, decide_eq_true_eq] at hSat
      have hCardPos : 1 ≤ sharpSat Φ := by
        rcases hSat with ⟨σ, hσ⟩
        exact Fintype.card_pos_iff.mpr ⟨⟨σ, hσ⟩⟩
      rw [← hCountEq] at hCardPos
      obtain ⟨⟨mask₀, hCost₀, hRes₀⟩⟩ := Fintype.card_pos_iff.mp (by omega : 0 < optProbeRepairCount Φ)
      have hMemN : n ∈ cnfResolvingCosts Φ := ⟨mask₀, hCost₀, hRes₀⟩
      have hMinEq : minProbeRepairCost Φ = n := by
        apply le_antisymm (Nat.sInf_le hMemN)
        exact le_csInf ⟨n, hMemN⟩ (fun c hc => by
          rcases hc with ⟨m, rfl, hm⟩
          exact hLower Φ m hm)
      exact ⟨hMemN, hMinEq, hCardPos⟩
    · rintro ⟨⟨mask₀, hCost₀, hRes₀⟩, _, _⟩
      rw [isSat, decide_eq_true_eq]
      by_contra hNotSat
      have hGe := (hUnsatIff Φ).mp hNotSat mask₀ hRes₀
      omega
  · constructor
    · intro hUnsatB
      have hNotSat : ¬∃ σ : Fin n → Bool, evalCNF σ Φ = true := by
        simpa [isSat] using hUnsatB
      have hZero : optProbeRepairCount Φ = 0 := by
        rw [hCountEq]
        exact Fintype.card_eq_zero_iff.mpr ⟨fun ⟨σ, hσ⟩ => hNotSat ⟨σ, hσ⟩⟩
      refine ⟨hZero, ?_⟩
      rintro c ⟨mask, rfl, hRes⟩
      exact (hUnsatIff Φ).mp hNotSat mask hRes
    · rintro ⟨hZero, _⟩
      cases hB : isSat Φ
      · rfl
      · rw [isSat, decide_eq_true_eq] at hB
        rcases hB with ⟨σ, hσ⟩
        have hPos : 0 < sharpSat Φ := Fintype.card_pos_iff.mpr ⟨⟨σ, hσ⟩⟩
        rw [← hCountEq, hZero] at hPos
        omega
  · intro hUnsatB hNe
    have hNotSat : ¬∃ σ : Fin n → Bool, evalCNF σ Φ = true := by
      simpa [isSat] using hUnsatB
    have ⟨_, hMem2n⟩ := allTrue_resolves_of_nonempty_clauses Φ hNe
    have hNonempty : (cnfResolvingCosts Φ).Nonempty := ⟨2 * n, hMem2n⟩
    have hMinMem : minProbeRepairCost Φ ∈ cnfResolvingCosts Φ := Nat.sInf_mem hNonempty
    rcases hMinMem with ⟨mMin, hCostMin, hResMin⟩
    have hGe : n + 1 ≤ minProbeRepairCost Φ := by
      rw [← hCostMin]
      exact (hUnsatIff Φ).mp hNotSat mMin hResMin
    exact ⟨⟨mMin, hCostMin, hResMin⟩, hGe, Nat.sInf_le hMem2n⟩

/-! ### 2.1 Self-Delimiting Constructive Binary Codec `PackedCNF ↔ BitString` -/

def encNat : ℕ → BitString
  | 0     => [false]
  | m + 1 => true :: encNat m

def decNat : BitString → ℕ × BitString
  | []          => (0, [])
  | false :: xs => (0, xs)
  | true :: xs  =>
      let p := decNat xs
      (p.1 + 1, p.2)

private theorem decNat_encNat_append (m : ℕ) (rest : BitString) :
    decNat (encNat m ++ rest) = (m, rest) := by
  induction m with
  | zero => rfl
  | succ m ih => simp [encNat, decNat, ih]

def encClause {n : ℕ} : Clause n → BitString
  | []        => [false]
  | lit :: cl => true :: lit.2 :: (encNat lit.1.val ++ encClause cl)

def decClause (n : ℕ) : ℕ → BitString → Clause n × BitString
  | 0, xs => ([], xs)
  | _ + 1, [] => ([], [])
  | _ + 1, false :: xs => ([], xs)
  | _ + 1, [true] => ([], [])
  | fuel + 1, true :: pol :: xs =>
      let (idx, rest1) := decNat xs
      let (tl, rest2) := decClause n fuel rest1
      if h : idx < n then
        ((⟨idx, h⟩, pol) :: tl, rest2)
      else
        ([], rest2)

private theorem decClause_encClause_append {n : ℕ} :
    ∀ (cl : Clause n) (rest : BitString) (fuel : ℕ),
      (encClause cl ++ rest).length ≤ fuel →
      decClause n fuel (encClause cl ++ rest) = (cl, rest)
  | [], rest, fuel, hFuel => by
      cases fuel with
      | zero => simp [encClause] at hFuel
      | succ f => rfl
  | lit :: cl, rest, fuel, hFuel => by
      cases fuel with
      | zero => simp [encClause] at hFuel
      | succ f =>
        simp only [encClause, List.cons_append, List.append_assoc] at hFuel ⊢
        dsimp only [decClause]
        rw [decNat_encNat_append]
        have hSubFuel : (encClause cl ++ rest).length ≤ f := by
          simp only [List.length_cons, List.length_append] at hFuel ⊢
          omega
        rw [decClause_encClause_append cl rest f hSubFuel]
        simp [lit.1.isLt]

def encCNF {n : ℕ} : CNF n → BitString
  | []        => [false]
  | cl :: cls => true :: (encClause cl ++ encCNF cls)

def decCNF (n : ℕ) : ℕ → BitString → CNF n × BitString
  | 0, xs => ([], xs)
  | _ + 1, [] => ([], [])
  | _ + 1, false :: xs => ([], xs)
  | fuel + 1, true :: xs =>
      let (cl, rest1) := decClause n (xs.length) xs
      let (cls, rest2) := decCNF n fuel rest1
      (cl :: cls, rest2)

private theorem decCNF_encCNF_append {n : ℕ} :
    ∀ (Φ : CNF n) (rest : BitString) (fuel : ℕ),
      (encCNF Φ ++ rest).length ≤ fuel →
      decCNF n fuel (encCNF Φ ++ rest) = (Φ, rest)
  | [], rest, fuel, hFuel => by
      cases fuel with
      | zero => simp [encCNF] at hFuel
      | succ f => rfl
  | cl :: cls, rest, fuel, hFuel => by
      cases fuel with
      | zero => simp [encCNF] at hFuel
      | succ f =>
        simp only [encCNF, List.cons_append, List.append_assoc] at hFuel ⊢
        dsimp only [decCNF]
        rw [decClause_encClause_append cl (encCNF cls ++ rest) _ le_rfl]
        have hSubFuel : (encCNF cls ++ rest).length ≤ f := by
          simp only [List.length_cons, List.length_append] at hFuel ⊢
          omega
        rw [decCNF_encCNF_append cls rest f hSubFuel]

/-- Constructive injective binary encoding `PackedCNF → BitString`. -/
def encodePackedCNF (P : PackedCNF) : BitString :=
  encNat P.1 ++ encCNF P.2

/-- Total binary decoder `BitString → PackedCNF` (malformed trailing strings map to `0`-var UNSAT `⟨0, [[]]⟩`). -/
def decodePackedCNF (s : BitString) : PackedCNF :=
  let (n, rest1) := decNat s
  let (Φ, rest2) := decCNF n rest1.length rest1
  if rest2.isEmpty then ⟨n, Φ⟩ else ⟨0, [[]]⟩

@[simp]
theorem decodePackedCNF_encodePackedCNF (P : PackedCNF) :
    decodePackedCNF (encodePackedCNF P) = P := by
  rcases P with ⟨n, Φ⟩
  have hDec : decCNF n (encCNF Φ).length (encCNF Φ) = (Φ, []) := by
    simpa using decCNF_encCNF_append Φ [] (encCNF Φ).length (by simp)
  unfold encodePackedCNF decodePackedCNF
  rw [decNat_encNat_append]
  dsimp only
  rw [hDec]
  rfl

theorem encodePackedCNF_injective : Function.Injective encodePackedCNF := by
  intro P₁ P₂ h
  have := congrArg decodePackedCNF h
  simpa using this

/-! ### 2.2 Bridge 2 Theorems: Orthogonal CNF Sequences ↔ Obelisk Minimum-Probe Repair Jumps & `SharpP` -/

/-- **Bridge 2(a) — `ClassP`-Orthogonal Opposite-SAT CNF Sequences ↔ Obelisk Probe-Repair Threshold Jumps**:
    For **any** CNF binary encoding `enc : PackedCNF → BitString` (in particular the constructive
    injective `encodePackedCNF`), **any** variable-count schedule `n : ℕ → ℕ`, and **any** sequence
    `seq : ∀ k : ℕ, CNF (n k) × CNF (n k)` of opposite-SAT CNFs (`isSat (seq k).1 = true`,
    `isSat (seq k).2 = false`) whose encodings lie in `Asymptotic.annihilator ClassP`:
    1. **Exact Use-Synthesis Repair Threshold Jump at Every Stage `k`:**
       - `(seq k).1` achieves minimum Obelisk Use-Synthesis repair cost `minProbeRepairCost (seq k).1 = n k`,
         with `1 ≤ optProbeRepairCount (seq k).1 = sharpSat (seq k).1` optimal cost-`n k` probe masks;
       - `(seq k).2` has `optProbeRepairCount (seq k).2 = sharpSat (seq k).2 = 0` cost-`n k` probe masks
         and forces **every** resolving probe mask to cost `≥ n k + 1` (and `n k + 1 ≤ minProbeRepairCost (seq k).2 ≤ 2 * n k`
         whenever `(seq k).2` has no syntactic empty clause `[]`).
    2. **Eventual Blindness of Every Polynomial-Time `DTM` (`ClassP`):**
       Every fixed polynomial-time decision test `q ∈ ClassP` eventually outputs the **same** bit on
       `enc ⟨n k, (seq k).1⟩` and `enc ⟨n k, (seq k).2⟩`.
    3. **Panel Entropy `E = 1` & `ClassP ≠ ClassNP`:**
       For any language `L_sat` consistent with `isSat` on `enc` (`∀ P, L_sat (enc P) = isSat P.2`),
       every exhausting `ClassP`-panel `panel` satisfies `Asymptotic.E (panel m) L_sat = 1` for all `m`;
       and if `L_sat ∈ ClassNP`, then **`ClassP ≠ ClassNP`**. -/
theorem bridge2a_orthogonal_cnf_probe_repair_jump
    (enc : PackedCNF → BitString)
    (n : ℕ → ℕ)
    (seq : ∀ k : ℕ, CNF (n k) × CNF (n k))
    (hOrth : (fun k => (enc ⟨n k, (seq k).1⟩, enc ⟨n k, (seq k).2⟩)) ∈ Asymptotic.annihilator ClassP)
    (hSatPos : ∀ k : ℕ, isSat (seq k).1 = true)
    (hSatNeg : ∀ k : ℕ, isSat (seq k).2 = false) :
    (∀ k : ℕ,
      (n k ∈ cnfResolvingCosts (seq k).1 ∧
       minProbeRepairCost (seq k).1 = n k ∧
       1 ≤ optProbeRepairCount (seq k).1 ∧
       optProbeRepairCount (seq k).1 = sharpSat (seq k).1) ∧
      (optProbeRepairCount (seq k).2 = 0 ∧
       sharpSat (seq k).2 = 0 ∧
       (∀ c ∈ cnfResolvingCosts (seq k).2, n k + 1 ≤ c) ∧
       ((∀ cl ∈ (seq k).2, cl ≠ []) →
         minProbeRepairCost (seq k).2 ∈ cnfResolvingCosts (seq k).2 ∧
         n k + 1 ≤ minProbeRepairCost (seq k).2 ∧
         minProbeRepairCost (seq k).2 ≤ 2 * n k))) ∧
    (∀ q ∈ ClassP, ∃ K : ℕ, ∀ k ≥ K,
      q (enc ⟨n k, (seq k).1⟩) = q (enc ⟨n k, (seq k).2⟩)) ∧
    (∀ {L_sat : Question BitString},
      (∀ P : PackedCNF, L_sat (enc P) = isSat P.2) →
      (∀ {panel : ℕ → List ↥ClassP}, Asymptotic.Exhausts panel →
        ∀ m : ℕ, Asymptotic.E (panel m) L_sat = 1) ∧
      (L_sat ∈ ClassNP → ClassP ≠ ClassNP)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro k
    have ⟨hEq1, hSat1, _, _⟩ := cnf_probe_repair_sat_vs_unsat (seq k).1
    have ⟨hEq2, _, hUnsat2, hRange2⟩ := cnf_probe_repair_sat_vs_unsat (seq k).2
    obtain ⟨hMem1, hMin1, hPos1⟩ := hSat1.mp (hSatPos k)
    obtain ⟨hZero2, hGe2⟩ := hUnsat2.mp (hSatNeg k)
    refine ⟨⟨hMem1, hMin1, hPos1, hEq1⟩, ⟨hZero2, ?_, hGe2, hRange2 (hSatNeg k)⟩⟩
    rw [← hEq2, hZero2]
  · intro q hq
    exact hOrth q hq
  · intro L_sat hConsistent
    let d : ℕ → BitString × BitString :=
      fun k => (enc ⟨n k, (seq k).1⟩, enc ⟨n k, (seq k).2⟩)
    have hOpp : ∀ k : ℕ, L_sat (d k).1 ≠ L_sat (d k).2 := by
      intro k
      dsimp only [d]
      rw [hConsistent ⟨n k, (seq k).1⟩, hConsistent ⟨n k, (seq k).2⟩, hSatPos k, hSatNeg k]
      decide
    refine ⟨?_, ?_⟩
    · intro panel hExh
      exact (Asymptotic.escapes_iff hExh L_sat).mpr ⟨d, hOrth, hOpp⟩
    · intro hNP
      exact ClassP_ne_ClassNP_iff_orthogonal_sequence.mpr ⟨L_sat, hNP, d, hOrth, hOpp⟩

/-- **Bridge 2(b) — Bidirectional `NPComplete` CNF-SAT ↔ Use-Synthesis Repair-Threshold Annihilator & `SharpP`**:
    For **any** total CNF decoder `dec : BitString → PackedCNF` (such as `decodePackedCNF`, for which
    `decodePackedCNF (encodePackedCNF P) = P` is proved constructively above), let
    `L_sat := fun x => isSat (dec x).2` and `count_sat := fun x => sharpSat (dec x).2`:
    1. **`#SAT` / `SharpP` Probe-Mask Bijection:** On every bitstring `x`, `count_sat x = optProbeRepairCount (dec x).2`
       (and if `count_sat ∈ SharpP`, its uniform `#P` witness count coincides identically on every `x`
       with the number of cost-`(dec x).1` resolving Obelisk Use-Synthesis probe masks!).
    2. **Exact Bidirectional `ClassP ≠ ClassNP` Equivalence:** Whenever `NPComplete L_sat`,
       `ClassP ≠ ClassNP` holds **if and only if** there exists an input-pair sequence
       `d ∈ Asymptotic.annihilator ClassP` on which every fixed `ClassP` machine eventually agrees
       while at **every** stage `k`, one member of `(dec (d k).1, dec (d k).2)` achieves exact
       minimum Obelisk probe-repair threshold `= n` (`optProbeRepairCount ≥ 1`) and the other forces
       every resolving probe mask to cost `≥ n + 1` (`optProbeRepairCount = 0`). -/
theorem bridge2b_np_complete_sat_iff_probe_repair_annihilator_and_sharpP
    (dec : BitString → PackedCNF) :
    let L_sat : Question BitString := fun x => isSat (dec x).2
    let count_sat : BitString → ℕ := fun x => sharpSat (dec x).2
    (∀ x : BitString, count_sat x = optProbeRepairCount (dec x).2) ∧
    (count_sat ∈ SharpP →
      ∃ (V : DTM) (ct kt cw kw : ℕ),
        (∀ x w : BitString,
          w.length ≤ polyBound cw kw x.length →
          V.isHalted x w (V.runSteps x w (polyBound ct kt (x.length + w.length))) = true) ∧
        (∀ x : BitString,
          let maxW := polyBound cw kw x.length
          let allWitnesses := (List.range (maxW + 1)).flatMap (fun len =>
            (List.range (2 ^ len)).map (fun mask =>
              (List.range len).map (fun bitIdx => mask.testBit bitIdx)))
          optProbeRepairCount (dec x).2 = allWitnesses.countP (fun w =>
            V.isAccept (V.runSteps x w (polyBound ct kt (x.length + w.length))).state))) ∧
    (NPComplete L_sat →
      (ClassP ≠ ClassNP ↔
        ∃ d ∈ Asymptotic.annihilator ClassP, ∀ k : ℕ,
          let P₁ := dec (d k).1
          let P₂ := dec (d k).2
          (minProbeRepairCost P₁.2 = P₁.1 ∧ 1 ≤ optProbeRepairCount P₁.2 ∧
           optProbeRepairCount P₂.2 = 0 ∧ ∀ c ∈ cnfResolvingCosts P₂.2, P₂.1 + 1 ≤ c) ∨
          (minProbeRepairCost P₂.2 = P₂.1 ∧ 1 ≤ optProbeRepairCount P₂.2 ∧
           optProbeRepairCount P₁.2 = 0 ∧ ∀ c ∈ cnfResolvingCosts P₁.2, P₁.1 + 1 ≤ c))) := by
  intro L_sat count_sat
  refine ⟨?_, ?_, ?_⟩
  · intro x
    exact (cnf_probe_repair_sat_vs_unsat (dec x).2).1.symm
  · rintro ⟨V, ct, kt, cw, kw, hHalt, hCnt⟩
    refine ⟨V, ct, kt, cw, kw, hHalt, fun x => ?_⟩
    rw [(cnf_probe_repair_sat_vs_unsat (dec x).2).1]
    exact hCnt x
  · intro hNPC
    constructor
    · intro hPneNP
      have hNotInP : L_sat ∉ ClassP :=
        fun hInP => hPneNP ((np_complete_in_P_iff_P_eq_NP hNPC).mp hInP)
      obtain ⟨panel, hExh⟩ := exists_exhausting_P_panel
      have hNotDer : ¬LogicOfSigns.Derives ClassP L_sat :=
        fun hD => hNotInP (derives_closed_ClassP L_sat hD)
      obtain ⟨d, hdAnn, hOpp⟩ := (Asymptotic.escape hExh L_sat).mp hNotDer
      refine ⟨d, hdAnn, fun k => ?_⟩
      have hNe := hOpp k
      dsimp only [L_sat] at hNe
      have ⟨_, hSat1, hUnsat1, _⟩ := cnf_probe_repair_sat_vs_unsat (dec (d k).1).2
      have ⟨_, hSat2, hUnsat2, _⟩ := cnf_probe_repair_sat_vs_unsat (dec (d k).2).2
      cases h1 : isSat (dec (d k).1).2 <;> cases h2 : isSat (dec (d k).2).2
      · rw [h1, h2] at hNe; exact False.elim (hNe rfl)
      · right
        obtain ⟨_, hMin2, hPos2⟩ := hSat2.mp h2
        obtain ⟨hZero1, hGe1⟩ := hUnsat1.mp h1
        exact ⟨hMin2, hPos2, hZero1, hGe1⟩
      · left
        obtain ⟨_, hMin1, hPos1⟩ := hSat1.mp h1
        obtain ⟨hZero2, hGe2⟩ := hUnsat2.mp h2
        exact ⟨hMin1, hPos1, hZero2, hGe2⟩
      · rw [h1, h2] at hNe; exact False.elim (hNe rfl)
    · rintro ⟨d, hdAnn, hJump⟩
      refine ClassP_ne_ClassNP_iff_orthogonal_sequence.mpr ⟨L_sat, hNPC.1, d, hdAnn, fun k => ?_⟩
      dsimp only [L_sat]
      have ⟨_, hSat1, hUnsat1, _⟩ := cnf_probe_repair_sat_vs_unsat (dec (d k).1).2
      have ⟨_, hSat2, hUnsat2, _⟩ := cnf_probe_repair_sat_vs_unsat (dec (d k).2).2
      rcases hJump k with ⟨_, hPos1, hZero2, hGe2⟩ | ⟨_, hPos2, hZero1, hGe1⟩
      · have hT1 : isSat (dec (d k).1).2 = true := by
          cases hb : isSat (dec (d k).1).2
          · obtain ⟨hz, _⟩ := hUnsat1.mp hb; omega
          · rfl
        have hF2 : isSat (dec (d k).2).2 = false := hUnsat2.mpr ⟨hZero2, hGe2⟩
        rw [hT1, hF2]; decide
      · have hT2 : isSat (dec (d k).2).2 = true := by
          cases hb : isSat (dec (d k).2).2
          · obtain ⟨hz, _⟩ := hUnsat2.mp hb; omega
          · rfl
        have hF1 : isSat (dec (d k).1).2 = false := hUnsat1.mpr ⟨hZero1, hGe1⟩
        rw [hF1, hT2]; decide


/-! ## Section 3: Multi-Block & `TripleCutRank` / `SQS` Entropy-Cost Bridge (`PanelCost.threshold`) -/

/-! ### 3.1 `TripleCutRank` (`J_{2^r} ⊕ I_{2^r}` over `ZMod 2`): Involution, Full Rank & Width Bound -/

/-- The matrix `J_n ⊕ I_n` over `ZMod 2`: `0` on the diagonal, `1` off the diagonal. -/
def matJXorI (n : ℕ) : Matrix (Fin n) (Fin n) (ZMod 2) :=
  fun i j => if i = j then 0 else 1

/-- For any even `n`, `(J_n ⊕ I_n)^2 = I_n` over `ZMod 2`. -/
theorem matJXorI_sq_even (n : ℕ) (hn : Even n) :
    matJXorI n * matJXorI n = 1 := by
  ext i j
  simp only [Matrix.mul_apply, matJXorI, Matrix.one_apply]
  by_cases hij : i = j
  · subst hij
    simp only [↓reduceIte]
    have hcard : (univ.filter (fun k : Fin n => k ≠ i)).card = n - 1 := by
      have h := card_sdiff (s := ({i} : Finset (Fin n))) (t := univ)
      simp only [sdiff_eq_filter, mem_singleton, inter_univ, card_univ, Fintype.card_fin,
        card_singleton] at h
      exact h
    have hsum : (∑ k : Fin n, (if i = k then (0 : ZMod 2) else 1) * (if k = i then 0 else 1)) =
        ∑ k : Fin n, if k ≠ i then (1 : ZMod 2) else 0 :=
      sum_congr rfl (fun k _ => by by_cases h : k = i <;> simp [h, Ne.symm])
    rw [hsum, ← sum_filter, sum_const, nsmul_eq_mul, mul_one, hcard]
    rcases hn with ⟨m, hm⟩
    rcases Nat.eq_zero_or_pos m with rfl | hmpos
    · exfalso; subst hm; exact Fin.elim0 i
    · have hsub : n - 1 = 2 * (m - 1) + 1 := by omega
      rw [hsub]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      simp [h2]
  · simp only [hij, ↓reduceIte]
    have hcard2 : (univ.filter (fun k : Fin n => k ≠ i ∧ k ≠ j)).card = n - 2 := by
      have hs : ({i, j} : Finset (Fin n)).card = 2 := card_pair hij
      have h := card_sdiff (s := ({i, j} : Finset (Fin n))) (t := univ)
      have hfilt : univ \ ({i, j} : Finset (Fin n)) = univ.filter (fun k : Fin n => k ≠ i ∧ k ≠ j) := by
        ext k
        simp [mem_sdiff, mem_insert, mem_singleton, not_or]
      rw [hfilt, inter_univ, card_univ, Fintype.card_fin, hs] at h
      exact h
    have hsum : (∑ k : Fin n, (if i = k then (0 : ZMod 2) else 1) * (if k = j then 0 else 1)) =
        ∑ k : Fin n, if k ≠ i ∧ k ≠ j then (1 : ZMod 2) else 0 :=
      sum_congr rfl (fun k _ => by by_cases hki : k = i <;> by_cases hkj : k = j <;> simp [hki, hkj, Ne.symm])
    rw [hsum, ← sum_filter, sum_const, nsmul_eq_mul, mul_one, hcard2]
    rcases hn with ⟨m, hm⟩
    rcases Nat.eq_zero_or_pos m with rfl | hmpos
    · exfalso; subst hm; exact Fin.elim0 i
    · have hsub : n - 2 = 2 * (m - 1) := by omega
      rw [hsub]
      push_cast
      have h2 : (2 : ZMod 2) = 0 := by decide
      simp [h2]

theorem matJXorI_rank_pow2 (r : ℕ) (hr : 1 ≤ r) :
    (matJXorI (2 ^ r)).rank = 2 ^ r := by
  have heven : Even (2 ^ r) := by
    obtain ⟨r', rfl⟩ := Nat.exists_eq_add_of_le' hr
    exact ⟨2 ^ r', by ring⟩
  have hsq : matJXorI (2 ^ r) * matJXorI (2 ^ r) = 1 := matJXorI_sq_even (2 ^ r) heven
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hge : 2 ^ r ≤ (matJXorI (2 ^ r)).rank := by
    have h1 : (1 : Matrix (Fin (2 ^ r)) (Fin (2 ^ r)) (ZMod 2)).rank = 2 ^ r := by
      rw [Matrix.rank_one, Fintype.card_fin]
    have hmul := Matrix.rank_mul_le_left (matJXorI (2 ^ r)) (matJXorI (2 ^ r))
    rw [hsq, h1] at hmul
    exact hmul
  have hle : (matJXorI (2 ^ r)).rank ≤ 2 ^ r := by
    simpa using (Matrix.rank_le_height (matJXorI (2 ^ r)))
  exact le_antisymm hle hge

theorem quadratic_gate_lower_bound (r s : ℕ) (hr : 1 ≤ r)
    (P : Matrix (Fin (2 ^ r)) (Fin (s + 2)) (ZMod 2))
    (Q : Matrix (Fin (s + 2)) (Fin (2 ^ r)) (ZMod 2))
    (hPQ : P * Q = matJXorI (2 ^ r)) :
    2 ^ r ≤ s + 2 := by
  have hrk := matJXorI_rank_pow2 r hr
  rw [← hPQ] at hrk
  have hle : (P * Q).rank ≤ s + 2 :=
    calc (P * Q).rank ≤ Q.rank := Matrix.rank_mul_le_right P Q
      _ ≤ s + 2 := by simpa using Matrix.rank_le_height Q
  omega

/-! ### 3.2 Width-`w` to Width-`1` `PanelCost` Trade-Off & Multi-Block `PanelCost.threshold` Scaling -/

theorem prog_embed_changeCount :
    {m M : ℕ} → (P : Prog m M) → {L : ℕ} → (f : Fin m → Fin L) →
      (P.embed f).1.2.1.changeCount = P.changeCount
  | _, _, .nil _, _, _ => rfl
  | _, _, .cons g rest, _, f => by
      have ih := prog_embed_changeCount rest (liftFinMap f)
      cases g <;> simp [Prog.embed, Gate.map, Prog.changeCount, ih]

theorem decider_toWire_changeCount {n : ℕ} (D : Decider n) :
    D.toWire.1.2.1.changeCount = D.changeCount := by
  rcases D with ⟨totalWires, prog, b | idx⟩
  · simp [Decider.toWire, Decider.changeCount, Prog.changeCount_trans, Prog.changeCount]
  · rfl

/-- Shannon expansion constructs an `(other, change)` `Decider w` for any `g : (Fin w → Bool) → Bool`
    using at most `2 ^ w - 1` `.change` (AND) gates. -/
theorem universal_decider_changeCount_le :
    ∀ (w : ℕ) (g : (Fin w → Bool) → Bool),
      ∃ D : Decider w, D.changeCount ≤ 2 ^ w - 1 ∧ ∀ y : Fin w → Bool, D.eval y = g y
  | 0, g =>
      ⟨⟨0, .nil 0, .inl (g Fin.elim0)⟩, by simp [Decider.changeCount, Prog.changeCount], fun y => by
        have hy : y = Fin.elim0 := funext fun i => Fin.elim0 i
        subst hy; rfl⟩
  | w + 1, g => by
      let g0 : (Fin w → Bool) → Bool := fun y => g (snocWire y false)
      let g1 : (Fin w → Bool) → Bool := fun y => g (snocWire y true)
      obtain ⟨D0, hC0, hD0⟩ := universal_decider_changeCount_le w g0
      obtain ⟨D1, hC1, hD1⟩ := universal_decider_changeCount_le w g1
      let tw0 := D0.toWire
      let tw1 := D1.toWire
      let emb0 : Fin w → Fin (w + 1) := Fin.castSucc
      let eP0 := tw0.1.2.1.embed emb0
      let emb1 : Fin w → Fin eP0.1.1 := fun i =>
        ⟨i.val, Nat.lt_of_lt_of_le (Nat.lt_succ_of_lt i.isLt) eP0.1.2.1.le⟩
      let eP1 := tw1.1.2.1.embed emb1
      let L1 := eP1.1.1
      let w0' : Fin L1 := ⟨(eP0.1.2.2 tw0.1.2.2).val,
        Nat.lt_of_lt_of_le (eP0.1.2.2 tw0.1.2.2).isLt eP1.1.2.1.le⟩
      let w1' : Fin L1 := eP1.1.2.2 tw1.1.2.2
      let xLast : Fin L1 :=
        ⟨w, Nat.lt_of_lt_of_le (Nat.lt_succ_self w) (le_trans eP0.1.2.1.le eP1.1.2.1.le)⟩
      let muxProg : Prog L1 (L1 + 3) :=
        .cons (.other w1' w0')
          (.cons (.change xLast.castSucc (Fin.last L1))
            (.cons (.other w0'.castSucc.castSucc (Fin.last (L1 + 1))) (.nil (L1 + 3))))
      let fullProg : Prog (w + 1) (L1 + 3) := (eP0.1.2.1.trans eP1.1.2.1).trans muxProg
      refine ⟨⟨L1 + 3, fullProg, .inr (Fin.last (L1 + 2))⟩, ?_, fun x => ?_⟩
      · have hQ0C : eP0.1.2.1.changeCount = D0.changeCount :=
          (prog_embed_changeCount tw0.1.2.1 emb0).trans (decider_toWire_changeCount D0)
        have hQ1C : eP1.1.2.1.changeCount = D1.changeCount :=
          (prog_embed_changeCount tw1.1.2.1 emb1).trans (decider_toWire_changeCount D1)
        have hMuxC : muxProg.changeCount = 1 := by simp [muxProg, Prog.changeCount]
        have hPowPos : 1 ≤ 2 ^ w := Nat.one_le_pow w 2 (by decide)
        have hPowSucc : 2 ^ (w + 1) = 2 ^ w + 2 ^ w := by ring
        change ((eP0.1.2.1.trans eP1.1.2.1).trans muxProg).changeCount ≤ 2 ^ (w + 1) - 1
        rw [Prog.changeCount_trans, Prog.changeCount_trans, hQ0C, hQ1C, hMuxC]
        omega
      · let xInit : Fin w → Bool := x ∘ emb0
        have hComp1 : (evalProg eP0.1.2.1 x) ∘ emb1 = xInit :=
          funext fun i => evalProg_prefix eP0.1.2.1 x i.castSucc
        have hv0 : evalProg (eP0.1.2.1.trans eP1.1.2.1) x w0' = g0 xInit := by
          rw [evalProg_trans]
          calc evalProg eP1.1.2.1 (evalProg eP0.1.2.1 x) w0'
              = evalProg eP0.1.2.1 x (eP0.1.2.2 tw0.1.2.2) :=
                  evalProg_prefix eP1.1.2.1 (evalProg eP0.1.2.1 x) (eP0.1.2.2 tw0.1.2.2)
            _ = evalProg tw0.1.2.1 xInit tw0.1.2.2 := eP0.2.2 x tw0.1.2.2
            _ = D0.eval xInit := tw0.2.2 xInit
            _ = g0 xInit := hD0 xInit
        have hv1 : evalProg (eP0.1.2.1.trans eP1.1.2.1) x w1' = g1 xInit := by
          rw [evalProg_trans, eP1.2.2 (evalProg eP0.1.2.1 x) tw1.1.2.2, hComp1,
            tw1.2.2 xInit, hD1 xInit]
        have hvX : evalProg (eP0.1.2.1.trans eP1.1.2.1) x xLast = x (Fin.last w) := by
          rw [evalProg_trans]
          have hp1 := evalProg_prefix eP1.1.2.1 (evalProg eP0.1.2.1 x)
            ⟨w, Nat.lt_of_lt_of_le (Nat.lt_succ_self w) eP0.1.2.1.le⟩
          have hp0 := evalProg_prefix eP0.1.2.1 x (Fin.last w)
          exact hp1.trans hp0
        have hMux : Decider.eval ⟨L1 + 3, fullProg, .inr (Fin.last (L1 + 2))⟩ x =
            otherOp (evalProg (eP0.1.2.1.trans eP1.1.2.1) x w0')
              (changeOp (evalProg (eP0.1.2.1.trans eP1.1.2.1) x xLast)
                (otherOp (evalProg (eP0.1.2.1.trans eP1.1.2.1) x w1')
                  (evalProg (eP0.1.2.1.trans eP1.1.2.1) x w0'))) := by
          simp only [Decider.eval, fullProg, evalProg_trans, muxProg, L1,
            evalProg, evalGate, snocWire_last, snocWire_castSucc]
        rw [hMux, hv0, hv1, hvX]
        have hSplit : x = snocWire xInit (x (Fin.last w)) := by
          funext i
          by_cases hi : i.val < w
          · have hEq : i = (⟨i.val, hi⟩ : Fin w).castSucc := Fin.ext rfl
            rw [hEq, snocWire_castSucc]; rfl
          · have hEq : i = Fin.last w := Fin.ext (by simp; omega)
            subst hEq; simp
        conv_rhs => rw [hSplit]
        cases hLast : x (Fin.last w) <;>
          cases h0 : g0 xInit <;> cases h1 : g1 xInit <;>
          simp [g0, g1, otherOp, changeOp] at h0 h1 ⊢ <;> simp [h0, h1]

/-- Materialize all `w` outputs `Bool ⊕ Fin size` of `Q : PanelCost.Encoder n w` as genuine wires
    using `0` additional `.change` gates (appending two `.const` wires `false, true`). -/
def materializeEncoderOuts {n w : ℕ} (Q : PanelCost.Encoder n w) :
    { R : Prog n (Q.size + 2) × (Fin w → Fin (Q.size + 2)) //
      R.1.changeCount = PanelCost.cost Q ∧
      ∀ (x : PanelCost.Input n) (i : Fin w),
        evalProg R.1 x (R.2 i) = PanelCost.read Q x i } := by
  let tail : Prog Q.size (Q.size + 2) :=
    .cons (.const false) (.cons (.const true) (.nil (Q.size + 2)))
  let idxF : Fin (Q.size + 2) := ⟨Q.size, Nat.lt_succ_of_lt (Nat.lt_succ_self Q.size)⟩
  let idxT : Fin (Q.size + 2) := Fin.last (Q.size + 1)
  let outMap : Fin w → Fin (Q.size + 2) := fun i =>
    match Q.outs i with
    | .inl false => idxF
    | .inl true  => idxT
    | .inr k     => k.castSucc.castSucc
  refine ⟨(Q.prog.trans tail, outMap), ?_, ?_⟩
  · simp [PanelCost.cost, Prog.changeCount_trans, tail, Prog.changeCount]
  · intro x i
    simp only [evalProg_trans, tail, evalProg, evalGate, outMap, PanelCost.read, Decider.eval]
    cases hOut : Q.outs i with
    | inl b =>
      cases b
      · dsimp only [idxF]
        have hEq : (⟨Q.size, Nat.lt_succ_of_lt (Nat.lt_succ_self Q.size)⟩ : Fin (Q.size + 2)) =
            (Fin.last Q.size).castSucc := Fin.ext rfl
        rw [hEq, snocWire_castSucc, snocWire_last]
      · dsimp only [idxT]
        rw [snocWire_last]
    | inr k =>
      dsimp only
      rw [snocWire_castSucc, snocWire_castSucc]

/-- **Universal Width-`w` vs Width-`1` `PanelCost.J` Trade-Off**:
    For every `n : ℕ`, positive panel width `0 < w`, and target `f : Question (PanelCost.Input n)`,
    `PanelCost.J 1 f ≤ PanelCost.J w f + (2 ^ w - 1)`. -/
theorem panelCost_J_one_le_J_add_pow {n w : ℕ} (hw : 0 < w) (f : Question (PanelCost.Input n)) :
    PanelCost.J 1 f ≤ PanelCost.J w f + (2 ^ w - 1) := by
  obtain ⟨Q, hQCost, g, hg⟩ := (PanelCost.least hw f).1
  obtain ⟨Dg, hDgC, hDgE⟩ := universal_decider_changeCount_le w g
  let ⟨(P_enc, outMap), hEncC, hEncE⟩ := materializeEncoderOuts Q
  let tw := Dg.toWire
  let emb := tw.1.2.1.embed outMap
  let D_full : Decider n := ⟨emb.1.1, P_enc.trans emb.1.2.1, .inr (emb.1.2.2 tw.1.2.2)⟩
  have hFullEval : ∀ x : PanelCost.Input n, D_full.eval x = f x := by
    intro x
    simp only [D_full, Decider.eval, evalProg_trans]
    rw [emb.2.2 (evalProg P_enc x) tw.1.2.2]
    have hComp : (evalProg P_enc x) ∘ outMap = PanelCost.read Q x :=
      funext fun i => hEncE x i
    rw [hComp, tw.2.2 (PanelCost.read Q x), hDgE (PanelCost.read Q x), hg x]
  have hFullCost : D_full.changeCount ≤ PanelCost.J w f + (2 ^ w - 1) := by
    simp only [D_full, Decider.changeCount, Prog.changeCount_trans, hEncC, hQCost]
    have hEmbC : emb.1.2.1.changeCount = Dg.changeCount :=
      (prog_embed_changeCount tw.1.2.1 outMap).trans (decider_toWire_changeCount Dg)
    rw [hEmbC]
    exact Nat.add_le_add_left hDgC _
  rw [PanelCost.one f]
  exact le_trans (Nat.sInf_le ⟨D_full, rfl, hFullEval⟩) hFullCost

/-- Multi-block `PanelCost.threshold` consequence: on any `K`-block odd-cube switch (`1 ≤ K * d₀`),
    any width-`w` (`0 < w`) shared-program budget `s` with `s + 2 ^ w < K * d₀` forces
    `PanelCost.E s w f = 1`! -/
theorem multiblock_switch_panelCost_E_eq_one {K m d₀ s w : ℕ}
    (hw : 0 < w) (hKd : 1 ≤ K * d₀)
    (B : (Fin m → Bool) → Bool)
    (φ₀ : (Fin d₀ → ZMod 2) → (Fin m → Bool))
    (hAff₀ : ∀ j : Fin m, IsAffineOn ⊤ 0 (fun z => b2z (φ₀ z j)))
    (hOdd₀ : (∑ z : (Fin d₀ → ZMod 2), b2z (B (φ₀ z))) = 1)
    (f : Question (PanelCost.Input (K * m)))
    (hSwitch : ∀ x : Fin (K * m) → Bool,
      f x = decide (∀ t : Fin K, B (fun j : Fin m => x ⟨t.val * m + j.val, by
        nlinarith [t.isLt, j.isLt]⟩)))
    (hs : s + 2 ^ w < K * d₀) :
    PanelCost.E s w f = 1 := by
  rw [PanelCost.threshold s hw f]
  have hJ1 : K * d₀ - 1 ≤ PanelCost.J 1 f := by
    rw [PanelCost.one f]
    obtain ⟨_, hMin⟩ := PanelCost.least (by decide : 0 < 1) f
    have hEx : (PanelCost.costs f).Nonempty := by
      obtain ⟨D, hD⟩ := decider_universal (K * m) f
      exact ⟨D.changeCount, D, rfl, hD⟩
    obtain ⟨D₀, hD₀C, hD₀E⟩ := Nat.sInf_mem hEx
    change D₀.changeCount = PanelCost.andCost f at hD₀C
    rw [← hD₀C]
    exact blockSwitch_changeCount_ge hKd B φ₀ hAff₀ hOdd₀ D₀
      (fun x => (hD₀E x).trans (hSwitch x))
  have hTrade := panelCost_J_one_le_J_add_pow hw f
  have hPowPos : 1 ≤ 2 ^ w := Nat.one_le_pow w 2 (by decide)
  omega

/-! ### 3.3 Cross-Cut Bipartition Encoders & `J_{2^r} ⊕ I_{2^r}` Budget-Independent Entropy `E = 1` -/

/-- Concatenate left and right inputs `(xL : Input nL, xR : Input nR) ↦ Input (nL + nR)`. -/
def appendInput {nL nR : ℕ} (xL : PanelCost.Input nL) (xR : PanelCost.Input nR) :
    PanelCost.Input (nL + nR) :=
  fun k => if h : k.val < nL then xL ⟨k.val, h⟩ else xR ⟨k.val - nL, by omega⟩

/-- Project `Input (nL + nR)` to its left half `Input nL`. -/
def leftHalf {nL nR : ℕ} (x : PanelCost.Input (nL + nR)) : PanelCost.Input nL :=
  fun i => x ⟨i.val, Nat.lt_add_right nR i.isLt⟩

/-- Project `Input (nL + nR)` to its right half `Input nR`. -/
def rightHalf {nL nR : ℕ} (x : PanelCost.Input (nL + nR)) : PanelCost.Input nR :=
  fun j => x ⟨nL + j.val, Nat.add_lt_add_left j.isLt nL⟩

@[simp]
theorem leftHalf_appendInput {nL nR : ℕ} (xL : PanelCost.Input nL) (xR : PanelCost.Input nR) :
    leftHalf (appendInput xL xR) = xL := by
  funext i
  simp [leftHalf, appendInput, i.isLt]

@[simp]
theorem rightHalf_appendInput {nL nR : ℕ} (xL : PanelCost.Input nL) (xR : PanelCost.Input nR) :
    rightHalf (appendInput xL xR) = xR := by
  funext j
  have hNotLt : ¬(nL + j.val < nL) := by omega
  simp [rightHalf, appendInput, hNotLt]

/-- `f : Question (Input (nL + nR))` embeds `J_{2^r} ⊕ I_{2^r}` across `(nL, nR)` (as `K_k` does
    with `r = (m - 4) / 2` across the balanced SQS triple-cut `𝒯_A ⊔ 𝒯_B`). -/
def EmbedsJXorIAcrossCut {nL nR : ℕ} (r : ℕ)
    (f : Question (PanelCost.Input (nL + nR))) : Prop :=
  ∃ (embL : Fin (2 ^ r) → PanelCost.Input nL) (embR : Fin (2 ^ r) → PanelCost.Input nR),
    ∀ i j : Fin (2 ^ r),
      b2z (f (appendInput (embL i) (embR j))) = matJXorI (2 ^ r) i j

/-- Lift a left-side encoder `Q_L : PanelCost.Encoder nL w` to `PanelCost.Encoder (nL + nR) w`
    preserving exact `PanelCost.cost` and `PanelCost.read`. -/
def liftLeftEncoder {nL w : ℕ} (nR : ℕ) (Q_L : PanelCost.Encoder nL w) :
    PanelCost.Encoder (nL + nR) w :=
  let projL : Fin nL → Fin (nL + nR) := fun i => ⟨i.val, Nat.lt_add_right nR i.isLt⟩
  let emb := Q_L.prog.embed projL
  { size := emb.1.1
    prog := emb.1.2.1
    outs := fun i =>
      match Q_L.outs i with
      | .inl b => .inl b
      | .inr idx => .inr (emb.1.2.2 idx) }

theorem liftLeftEncoder_cost {nL nR w : ℕ} (Q_L : PanelCost.Encoder nL w) :
    PanelCost.cost (liftLeftEncoder nR Q_L) = PanelCost.cost Q_L :=
  prog_embed_changeCount Q_L.prog _

theorem liftLeftEncoder_read {nL nR w : ℕ} (Q_L : PanelCost.Encoder nL w)
    (x : PanelCost.Input (nL + nR)) (i : Fin w) :
    PanelCost.read (liftLeftEncoder nR Q_L) x i = PanelCost.read Q_L (leftHalf x) i := by
  unfold liftLeftEncoder PanelCost.read Decider.eval
  dsimp only
  cases h : Q_L.outs i with
  | inl b => rfl
  | inr idx =>
    dsimp only
    exact (Q_L.prog.embed (fun j : Fin nL => ⟨j.val, Nat.lt_add_right nR j.isLt⟩)).2.2 x idx

/-- Full cross-cut observation panel exposing `Q_L`'s `w` cut wires from the left half **plus all
    `nR` raw right-half input wires** (allowing unrestricted nonlinear right-side decoding). -/
def crossCutPanel {nL nR w : ℕ} (Q_L : PanelCost.Encoder nL w) :
    List (↥(Set.univ : Set (Question (PanelCost.Input (nL + nR))))) :=
  PanelCost.panel (liftLeftEncoder nR Q_L) ++
    List.ofFn (fun j : Fin nR => ⟨fun x => rightHalf x j, Set.mem_univ _⟩)

/-- Cross-cut entropy scores under left cut-width `w` and internal left AND budget `s`. -/
noncomputable def cutScores {nL nR : ℕ} (s w : ℕ)
    (f : Question (PanelCost.Input (nL + nR))) : Set ℝ :=
  {a : ℝ | ∃ Q_L : PanelCost.Encoder nL w,
    PanelCost.cost Q_L ≤ s ∧ Asymptotic.E (crossCutPanel Q_L) f = a}

/-- Minimum achievable cross-cut opposite-pair conditional entropy under width `w` and AND budget `s`. -/
noncomputable def cutE {nL nR : ℕ} (s w : ℕ)
    (f : Question (PanelCost.Input (nL + nR))) : ℝ :=
  sInf (cutScores s w f)

private theorem b2z_eq_zero_iff (b : Bool) : b2z b = 0 ↔ b = false := by
  cases b <;> decide

private theorem b2z_eq_one_iff (b : Bool) : b2z b = 1 ↔ b = true := by
  cases b <;> decide

/-- **Core Cross-Cut Width `< r` Opposite-Pair Collision Theorem (Joining `SignCircuitCut.cut_wires_card_le`,
    `TripleCutRank`, `PanelCost.decoder`, and `Asymptotic.pair_bits`)**:
    Whenever `f` embeds `J_{2^r} ⊕ I_{2^r}` across `(nL, nR)` (`1 ≤ r`) and `w < r`, **every**
    shared-program left cut-encoder `Q_L : PanelCost.Encoder nL w` — regardless of its internal
    AND gate count `PanelCost.cost Q_L`! — suffers:
    1. A pair of opposite-answer inputs `(x⁺, x⁻)` with **identical** right half (`rightHalf x⁺ = rightHalf x⁻`)
       and **identical** `w`-wire cut code (`PanelCost.read Q_L (leftHalf x⁺) = PanelCost.read Q_L (leftHalf x⁻)`),
       forcing `Asymptotic.conditional (crossCutPanel Q_L) f x⁺ x⁻ = 1`,
    2. `Asymptotic.E (crossCutPanel Q_L) f = 1` and `Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1`,
    3. An explicit right-cut fiber `j : Fin (2 ^ r)` on which `¬PanelCost.exactRead Q_L f_j` and
       `Asymptotic.E (PanelCost.panel Q_L) f_j = 1` (`PanelCost.decoder`). -/
theorem cut_encoder_width_lt_forces_entropy_one {nL nR r w : ℕ}
    (_hr : 1 ≤ r) (hw : w < r)
    {f : Question (PanelCost.Input (nL + nR))}
    (hEmb : EmbedsJXorIAcrossCut r f)
    (Q_L : PanelCost.Encoder nL w) :
    (∃ xPos xNeg : PanelCost.Input (nL + nR),
      f xPos = true ∧ f xNeg = false ∧
      rightHalf xPos = rightHalf xNeg ∧
      PanelCost.read Q_L (leftHalf xPos) = PanelCost.read Q_L (leftHalf xNeg) ∧
      Asymptotic.conditional (crossCutPanel Q_L) f xPos xNeg = 1) ∧
    Asymptotic.E (crossCutPanel Q_L) f = 1 ∧
    Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1 ∧
    (∃ xR : PanelCost.Input nR,
      ¬PanelCost.exactRead Q_L (fun xL => f (appendInput xL xR)) ∧
      Asymptotic.E (PanelCost.panel Q_L) (fun xL => f (appendInput xL xR)) = 1) := by
  rcases hEmb with ⟨embL, embR, hMat⟩
  -- First show `embL` cannot map injectively under `PanelCost.read Q_L ∘ embL` (via `cut_wires_card_le`!)
  have hCollision : ∃ i₁ i₂ : Fin (2 ^ r), i₁ ≠ i₂ ∧
      PanelCost.read Q_L (embL i₁) = PanelCost.read Q_L (embL i₂) := by
    by_contra hNo
    push Not at hNo
    -- All `2 ^ r` left states `embL i` are pairwise separated by right continuations `embR i`
    have hEmbLInj : Function.Injective embL := by
      intro i₁ i₂ hEq
      by_contra hNe
      have h1 := hMat i₁ i₁
      have h2 := hMat i₂ i₁
      rw [← hEq, h1] at h2
      simp [matJXorI, Ne.symm hNe] at h2
    let A : Finset (PanelCost.Input nL) := Finset.univ.image embL
    have hCardA : A.card = 2 ^ r := by
      rw [Finset.card_image_of_injective _ hEmbLInj, Finset.card_univ, Fintype.card_fin]
    -- Build right-side combinator factoring `f` on `A` through `PanelCost.read Q_L`
    classical
    let combine : PanelCost.Input w → PanelCost.Input nR → Bool := fun code xR =>
      if h : ∃ i : Fin (2 ^ r), PanelCost.read Q_L (embL i) = code then
        f (appendInput (embL h.choose) xR)
      else false
    let fTilde : PanelCost.Input nL → PanelCost.Input nR → Bool :=
      fun xL xR => combine (PanelCost.read Q_L xL) xR
    have hOnEmb : ∀ (i : Fin (2 ^ r)) (xR : PanelCost.Input nR),
        fTilde (embL i) xR = f (appendInput (embL i) xR) := by
      intro i xR
      have hEx : ∃ i' : Fin (2 ^ r), PanelCost.read Q_L (embL i') = PanelCost.read Q_L (embL i) :=
        ⟨i, rfl⟩
      dsimp only [fTilde, combine]
      simp only [hEx, ↓reduceDIte]
      have hEqIdx : hEx.choose = i := by
        by_contra hNe
        exact hNo hEx.choose i hNe hEx.choose_spec
      rw [hEqIdx]
    have hCardBound := cut_wires_card_le
      (f := fTilde) (cutWires := PanelCost.read Q_L) (combine := combine)
      (hFactor := fun _ _ => rfl) (A := A)
      (hSep := by
        intro x hx y hy hxy
        rcases Finset.mem_image.mp hx with ⟨i₁, _, rfl⟩
        rcases Finset.mem_image.mp hy with ⟨i₂, _, rfl⟩
        have hNeIdx : i₁ ≠ i₂ := fun h => hxy (congrArg embL h)
        refine ⟨embR i₁, ?_⟩
        rw [hOnEmb i₁ (embR i₁), hOnEmb i₂ (embR i₁)]
        have h1 : f (appendInput (embL i₁) (embR i₁)) = false := by
          rw [← b2z_eq_zero_iff, hMat i₁ i₁]
          simp [matJXorI]
        have h2 : f (appendInput (embL i₂) (embR i₁)) = true := by
          rw [← b2z_eq_one_iff, hMat i₂ i₁]
          simp [matJXorI, Ne.symm hNeIdx]
        rw [h1, h2]
        decide)
    rw [hCardA] at hCardBound
    have hLe : r ≤ w := (Nat.pow_le_pow_iff_right (by decide : 1 < 2)).mp hCardBound
    omega
  obtain ⟨i₁, i₂, hNe, hCodeEq⟩ := hCollision
  let xPos : PanelCost.Input (nL + nR) := appendInput (embL i₂) (embR i₁)
  let xNeg : PanelCost.Input (nL + nR) := appendInput (embL i₁) (embR i₁)
  have hfPos : f xPos = true := by
    rw [← b2z_eq_one_iff]
    dsimp only [xPos]
    rw [hMat i₂ i₁]
    simp [matJXorI, Ne.symm hNe]
  have hfNeg : f xNeg = false := by
    rw [← b2z_eq_zero_iff]
    dsimp only [xNeg]
    rw [hMat i₁ i₁]
    simp [matJXorI]
  have hRightEq : rightHalf xPos = rightHalf xNeg := by
    simp [xPos, xNeg]
  have hReadEq : PanelCost.read Q_L (leftHalf xPos) = PanelCost.read Q_L (leftHalf xNeg) := by
    simp [xPos, xNeg, hCodeEq.symm]
  have hLiftAgree : ∀ q ∈ PanelCost.panel (liftLeftEncoder nR Q_L), q.val xPos = q.val xNeg := by
    intro q hq
    simp only [PanelCost.panel, List.mem_ofFn] at hq
    rcases hq with ⟨idx, rfl⟩
    dsimp only
    rw [liftLeftEncoder_read, liftLeftEncoder_read, hReadEq]
  have hCrossAgree : ∀ q ∈ crossCutPanel Q_L, q.val xPos = q.val xNeg := by
    intro q hq
    unfold crossCutPanel at hq
    rcases List.mem_append.mp hq with hL | hR
    · exact hLiftAgree q hL
    · simp only [List.mem_ofFn] at hR
      rcases hR with ⟨j, rfl⟩
      dsimp only
      rw [hRightEq]
  have hRowEq : Asymptotic.row (crossCutPanel Q_L) xPos = Asymptotic.row (crossCutPanel Q_L) xNeg :=
    (Asymptotic.row_eq (crossCutPanel Q_L) xPos xNeg).mpr hCrossAgree
  have hfDiff : f xPos ≠ f xNeg := by rw [hfPos, hfNeg]; decide
  have hCondOne : Asymptotic.conditional (crossCutPanel Q_L) f xPos xNeg = 1 := by
    rw [Asymptotic.pair_bits (crossCutPanel Q_L) f hfDiff, ite_eq_left hRowEq]
  have hECross : Asymptotic.E (crossCutPanel Q_L) f = 1 := by
    unfold Asymptotic.E
    exact ite_eq_right (fun hDet => hfDiff (hDet xPos xNeg hCrossAgree))
  have hELift : Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1 := by
    unfold Asymptotic.E
    exact ite_eq_right (fun hDet => hfDiff (hDet xPos xNeg hLiftAgree))
  let fFiber : Question (PanelCost.Input nL) := fun xL => f (appendInput xL (embR i₁))
  have hNoExactFiber : ¬PanelCost.exactRead Q_L fFiber := by
    rintro ⟨g, hg⟩
    have h1 : fFiber (embL i₁) = false := hfNeg
    have h2 : fFiber (embL i₂) = true := hfPos
    have hEqG : g (PanelCost.read Q_L (embL i₁)) = g (PanelCost.read Q_L (embL i₂)) := by
      rw [hCodeEq]
    rw [hg (embL i₁), hg (embL i₂), h1, h2] at hEqG
    exact Bool.noConfusion hEqG
  have hEFiber : Asymptotic.E (PanelCost.panel Q_L) fFiber = 1 := by
    have hNotZero : Asymptotic.E (PanelCost.panel Q_L) fFiber ≠ 0 :=
      fun hZ => hNoExactFiber ((PanelCost.decoder Q_L fFiber).mp hZ)
    unfold Asymptotic.E at hNotZero ⊢
    split at hNotZero
    · exact False.elim (hNotZero rfl)
    · rename_i hNotDet
      exact ite_eq_right hNotDet
  exact ⟨⟨xPos, xNeg, hfPos, hfNeg, hRightEq, hReadEq, hCondOne⟩,
    hECross, hELift, ⟨embR i₁, hNoExactFiber, hEFiber⟩⟩

/-- Whenever `f` embeds `J_{2^r} ⊕ I_{2^r}` (`1 ≤ r`) and `w < r`, `cutE s w f = 1` for **all** `s : ℕ`. -/
theorem cutE_eq_one_of_width_lt {nL nR r s w : ℕ}
    (hr : 1 ≤ r) (hw : w < r)
    {f : Question (PanelCost.Input (nL + nR))}
    (hEmb : EmbedsJXorIAcrossCut r f) :
    cutE s w f = 1 := by
  have hSetEq : cutScores s w f = {1} := by
    ext a
    simp only [cutScores, Set.mem_ofPred_eq, Set.mem_singleton_iff]
    constructor
    · rintro ⟨Q_L, _, rfl⟩
      exact (cut_encoder_width_lt_forces_entropy_one hr hw hEmb Q_L).2.1
    · rintro rfl
      let blankL : PanelCost.Encoder nL w := ⟨nL, .nil nL, fun _ => .inl false⟩
      have hCost0 : PanelCost.cost blankL ≤ s := by
        simp [blankL, PanelCost.cost, Prog.changeCount]
      exact ⟨blankL, hCost0, (cut_encoder_width_lt_forces_entropy_one hr hw hEmb blankL).2.1⟩
  unfold cutE
  rw [hSetEq, csInf_singleton]

/-- **Bridge 3 — Master Multi-Block & `TripleCutRank` / `SQS` Entropy-Cost Duality**:
    Unites `PanelCost.threshold`, `SignCircuitCut.cut_wires_card_le`, `SignCircuitCut.blockSwitch_changeCount_ge`,
    and `TripleCutRank` (`J_{2^r} ⊕ I_{2^r}`):
    1. **`PanelCost.threshold` Law:** For every `n s w : ℕ` (`0 < w`) and `g : Question (Input n)`,
       `PanelCost.E s w g = 1 ↔ s < PanelCost.J w g`, with `PanelCost.J 1 g ≤ PanelCost.J w g + (2 ^ w - 1)`.
    2. **Budget-Independent Cross-Cut Entropy `E = 1` (`w < r`):** Across **any** cut `(nL, nR)`
       embedding `J_{2^r} ⊕ I_{2^r}` (`1 ≤ r`, as realized by `SQS` / `K_k` across the balanced
       triple-cut `𝒯_A ⊔ 𝒯_B` at `r = (m - 4) / 2`), **every** shared-program cut-encoder
       `Q_L : PanelCost.Encoder nL w` of width `w < r` forces `Asymptotic.E (crossCutPanel Q_L) f = 1`,
       `Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1`, `cutE s w f = 1`, and a
       right-fiber escape `Asymptotic.E (PanelCost.panel Q_L) f_j = 1` **for all internal AND budgets `s : ℕ`**!
    3. **`TripleCutRank` Full `𝔽₂`-Rank & Quadratic Cross-Term Bound:** `(matJXorI (2 ^ r)).rank = 2 ^ r`,
       `(matJXorI (2 ^ r))^2 = 1`, and any `𝔽₂` factorization `P * Q = matJXorI (2 ^ r)` with inner
       dimension `s_quad + 2` satisfies `2 ^ r ≤ s_quad + 2`.
    4. **Multi-Block Coupled Switch Entropy Law:** On any `K`-block odd-cube switch (`1 ≤ K * d₀`),
       `PanelCost.E s w g = 1` whenever `0 < w` and `s + 2 ^ w < K * d₀`. -/
theorem bridge3_triple_cut_and_multiblock_panelCost_entropy :
    (∀ {n : ℕ} (s : ℕ) {w : ℕ} (_hw : 0 < w) (g : Question (PanelCost.Input n)),
      (PanelCost.E s w g = 1 ↔ s < PanelCost.J w g) ∧
      PanelCost.J 1 g ≤ PanelCost.J w g + (2 ^ w - 1)) ∧
    (∀ {nL nR r w : ℕ} (_hr : 1 ≤ r) (_hw : w < r)
       {f : Question (PanelCost.Input (nL + nR))}
       (_hEmb : EmbedsJXorIAcrossCut r f),
      (∀ s : ℕ, cutE s w f = 1) ∧
      (∀ (s : ℕ) (Q_L : PanelCost.Encoder nL w),
        PanelCost.cost Q_L ≤ s →
        Asymptotic.E (crossCutPanel Q_L) f = 1 ∧
        Asymptotic.E (PanelCost.panel (liftLeftEncoder nR Q_L)) f = 1 ∧
        ∃ xR : PanelCost.Input nR,
          ¬PanelCost.exactRead Q_L (fun xL => f (appendInput xL xR)) ∧
          Asymptotic.E (PanelCost.panel Q_L) (fun xL => f (appendInput xL xR)) = 1)) ∧
    (∀ {r : ℕ} (_hr : 1 ≤ r),
      matJXorI (2 ^ r) * matJXorI (2 ^ r) = 1 ∧
      (matJXorI (2 ^ r)).rank = 2 ^ r ∧
      ∀ (s_quad : ℕ)
        (P : Matrix (Fin (2 ^ r)) (Fin (s_quad + 2)) (ZMod 2))
        (Q : Matrix (Fin (s_quad + 2)) (Fin (2 ^ r)) (ZMod 2)),
        P * Q = matJXorI (2 ^ r) → 2 ^ r ≤ s_quad + 2) ∧
    (∀ {K m d₀ s w : ℕ} (_hw : 0 < w) (_hKd : 1 ≤ K * d₀)
       (B : (Fin m → Bool) → Bool)
       (φ₀ : (Fin d₀ → ZMod 2) → (Fin m → Bool))
       (_hAff₀ : ∀ j : Fin m, IsAffineOn ⊤ 0 (fun z => b2z (φ₀ z j)))
       (_hOdd₀ : (∑ z : (Fin d₀ → ZMod 2), b2z (B (φ₀ z))) = 1)
       (g : Question (PanelCost.Input (K * m)))
       (_hSwitch : ∀ x : Fin (K * m) → Bool,
         g x = decide (∀ t : Fin K, B (fun j : Fin m => x ⟨t.val * m + j.val, by
           nlinarith [t.isLt, j.isLt]⟩))),
      s + 2 ^ w < K * d₀ → PanelCost.E s w g = 1) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n s w hw g
    exact ⟨PanelCost.threshold s hw g, panelCost_J_one_le_J_add_pow hw g⟩
  · intro nL nR r w hr hw f hEmb
    refine ⟨fun s => cutE_eq_one_of_width_lt hr hw hEmb, ?_⟩
    intro _ Q_L _
    have hAll := cut_encoder_width_lt_forces_entropy_one hr hw hEmb Q_L
    exact ⟨hAll.2.1, hAll.2.2.1, hAll.2.2.2⟩
  · intro r hr
    have heven : Even (2 ^ r) := by
      obtain ⟨r', rfl⟩ := Nat.exists_eq_add_of_le' hr
      exact ⟨2 ^ r', by ring⟩
    exact ⟨matJXorI_sq_even (2 ^ r) heven, matJXorI_rank_pow2 r hr,
      fun s_quad P Q hPQ => quadratic_gate_lower_bound r s_quad hr P Q hPQ⟩
  · intro K m d₀ s w hw hKd B φ₀ hAff₀ hOdd₀ g hSwitch hs
    exact multiblock_switch_panelCost_E_eq_one hw hKd B φ₀ hAff₀ hOdd₀ g hSwitch hs

/-! ## Section 4: Complete Axiom Audit (Strictly `[propext, Classical.choice, Quot.sound]`) -/

#print axioms ClassPpoly_to_PolySignClass
#print axioms ClassPpoly_imp_poly_panelCost_J_one
#print axioms bridge1a_superpoly_panelCost_separates_ClassP_ClassNP
#print axioms PolySignClass_not_exhaustible
#print axioms bridge1b_uniform_vs_nonuniform_panel_duality
#print axioms cnf_probe_repair_sat_vs_unsat
#print axioms decodePackedCNF_encodePackedCNF
#print axioms encodePackedCNF_injective
#print axioms bridge2a_orthogonal_cnf_probe_repair_jump
#print axioms bridge2b_np_complete_sat_iff_probe_repair_annihilator_and_sharpP
#print axioms universal_decider_changeCount_le
#print axioms panelCost_J_one_le_J_add_pow
#print axioms multiblock_switch_panelCost_E_eq_one
#print axioms cut_encoder_width_lt_forces_entropy_one
#print axioms cutE_eq_one_of_width_lt
#print axioms bridge3_triple_cut_and_multiblock_panelCost_entropy

end ObeliskUnifiedComplexityDuality
