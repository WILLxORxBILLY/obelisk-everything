import Mathlib
import Obelisk.Distinctions
import ObeliskV6.Bridges.Information.OneBit
import ObeliskV6.Analysis.Information.CutBits
import ObeliskV6.Analysis.Information.OneBitBarrier

/-!
# Shared-wire `(other, change)` circuits, affine-partition multiplicative lower bounds,
# cross-cut wire budgets, and four-relaxation exact-cover blindness

Mathlib. Joins the two-exchange crossing sign of `Obelisk.Distinctions`, the rational collision
threshold of `Bridges.Information.OneBit`, and the cut-entropy and one-bit laws of
`Analysis.Information.CutBits` and `Analysis.Information.OneBitBarrier` to straight-line Boolean
circuits built strictly from `otherOp` (XOR), `changeOp` (AND), constants, and shared-wire copying.

Proved:
1. **Combinatorial sign operations from `OneLaw` and `Obelisk.Distinctions`:**
   `oneLaw_not`, `oneLaw_moves`, `oneLaw_exhaust`, `oneLaw_involutive`, `oneLaw_unique`,
   `distinctions_crossing_sign` (the two port exchanges `exchIs` and `exchBoth` anticommute by
   `Distinctions.opp`), and `commutator_toggles_change`: on `Bool × Bool`, the group commutator of
   gated slot exchange `exchGated b` and conditional slot mark `markSlot a` toggles the second slot
   by `changeOp a b = (a && b)` via `otherOp`.
2. **Acyclic shared-wire `(other, change)` circuits (`Prog`) with explicit wire-copying counts:**
   `Prog m M` extends `m` live wires to `M` total wires by straight-line steps (`const`, `other`,
   `change`), allowing unrestricted fan-out reuse of earlier wires (`wireUses`, `copyCount`) and
   counting non-affine steps (`changeCount`) and total steps (`gateCount`). `decider_universal`
   proves constructive Boolean universality for every `f : (Fin n → Bool) → Bool`.
3. **Unconditional Schnorr / affine-subspace lower bound on `changeCount` under arbitrary wire
   copying and arbitrary `other` gates (`sum_prog_eq_zero_of_changeCount_lt`,
   `odd_cube_changeCount_ge`, `zero_change_square_sum_zero`, `conjAll_changeCount_ge`,
   `blockSwitch_changeCount_ge`):**
   Every affine functional on a `ZMod 2` subspace `S` of `finrank ≥ 2` sums to `0` over any coset
   (`sum_affine_eq_zero_of_two_le_finrank`). Inducting forward along `Prog m M`, each `.change u v`
   step partitions the active affine subspace into at most two cosets of codimension `≤ 1` on which
   the left factor `u` becomes constant and `u * v` remains affine. Hence any circuit with
   `changeCount + 2 ≤ d` sums to `0 ∈ ZMod 2` over every `d`-dimensional affine subcube, regardless
   of total gate count, depth, `other` gates, or wire copying. Consequently:
   * zero-`change` circuits vanish on every 2D affine square and cannot compute `changeOp`;
   * the `d`-way conjunction (`d ≥ 1`) requires at least `d - 1` `change` gates
     (`conjAll_changeCount_ge`);
   * coupling `K` independent blocks that each exhibit an odd-sum `d₀`-dimensional affine subcube
     (`K * d₀ ≥ 1`) forces `K * d₀ - 1 ≤ D.changeCount` (`blockSwitch_changeCount_ge`).
4. **Cross-cut wire-budget lower bound (`cut_wires_card_le`, `matching_cut_wires_ge`):**
   Any circuit evaluation across a left/right partition `(Fin nL) × (Fin nR)` that factors through
   `b` shared wires leaving the left part can distinguish at most `2 ^ b` pairwise continuation-
   separable left assignments; when `r` independent crossing pairs are present (matching the `r`-bit
   saturation `CutBits.bits_eq`), `r ≤ b` crossing wires are forced.
5. **Non-relativizing circuit-panel asymptotic escape (`poly_circuit_escape`):**
   Replaces black-box question sets with polynomial-size `(other, change)` circuit families
   (`PolySignClass`), proving closure under `otherOp` and `changeOp` and proving that a target
   decision problem lies outside `PolySignClass` if and only if every exhausting prefix schedule of
   polynomial-size circuits admits an eventual-agreement annihilator sequence of opposite-answer
   pairs, each retaining the `OneBitBarrier.same_bit` fair binary entropy `log 2` nats (`1` bit).
6. **Four-relaxation exact-cover blindness (`abelian_transversal_sum_zero`, `same_pair_marginals`,
   `opposite_cover_answers`, `regular_fractional_cover`, `signed_exact_margins`,
   `mod2_parity_margins`, `no_binary_cover`):**
   The Klein four-group table and cyclic `ℤ/4` table share identical unit pairwise marginals while
   having opposite transversal feasibility; the 12-row three-axis table admits an exact uniform
   rational cover `(1/3, …, 1/3) ∈ [0, 1]¹²`, an exact integer cover over `ℤ`, and an exact mod-2
   parity cover over `ZMod 2` (satisfying every `other`-only parity check), while having zero
   `{0, 1}` binary covers.
-/

namespace ObeliskV6.Analysis.Information.SignCircuitCut

open scoped BigOperators
open Module Real

/-! ## 1. `OneLaw`, crossing sign, and reversible commutator realization of `changeOp` -/

/-- Strict combinatorial unary law: each element has a unique other. -/
def OneLaw {B : Type*} (s : B → B) : Prop := ∀ x y, s x = y ↔ x ≠ y

theorem oneLaw_not : OneLaw Bool.not := by
  intro x y; cases x <;> cases y <;> decide

theorem oneLaw_moves {B : Type*} {s : B → B} (h : OneLaw s) (x : B) : s x ≠ x :=
  fun e => (h x x).mp e rfl

theorem oneLaw_exhaust {B : Type*} {s : B → B} (h : OneLaw s) (a x : B) :
    x = a ∨ x = s a := by
  by_cases e : x = a
  · exact .inl e
  · exact .inr ((h a x).mpr (Ne.symm e)).symm

theorem oneLaw_involutive {B : Type*} {s : B → B} (h : OneLaw s) (x : B) :
    s (s x) = x :=
  (h (s x) x).mpr (oneLaw_moves h x)

theorem oneLaw_unique {B : Type*} {s t : B → B} (hs : OneLaw s) (ht : OneLaw t) :
    s = t :=
  funext fun x => (hs x (t x)).mpr (Ne.symm (oneLaw_moves ht x))

/-- Direct join to `Obelisk.Distinctions`: the two port exchanges differ in order by the sign. -/
theorem distinctions_crossing_sign (p : Obelisk.ExteriorField.Port ℤ) :
    Obelisk.Distinctions.exchIs (Obelisk.Distinctions.exchBoth p) =
      Obelisk.Distinctions.opp
        (Obelisk.Distinctions.exchBoth (Obelisk.Distinctions.exchIs p)) :=
  Obelisk.Distinctions.exch_anticommute p

/-- Binary disagreement (`XOR`). -/
def otherOp (a b : Bool) : Bool := xor a b

/-- Crossing conjunction (`AND`). -/
def changeOp (a b : Bool) : Bool := a && b

/-- Gated exchange on the first slot of `Bool × Bool`. -/
def exchGated (b : Bool) (p : Bool × Bool) : Bool × Bool := (xor p.1 b, p.2)

/-- Conditional mark on the second slot of `Bool × Bool`, active when `a` and `p.1` both hold. -/
def markSlot (a : Bool) (p : Bool × Bool) : Bool × Bool :=
  (p.1, if a && p.1 then !p.2 else p.2)

theorem exchGated_involutive (b : Bool) (p : Bool × Bool) :
    exchGated b (exchGated b p) = p := by
  rcases p with ⟨x, y⟩; cases b <;> cases x <;> cases y <;> rfl

theorem markSlot_involutive (a : Bool) (p : Bool × Bool) :
    markSlot a (markSlot a p) = p := by
  rcases p with ⟨x, y⟩; cases a <;> cases x <;> cases y <;> rfl

/-- The group commutator of `markSlot a` and `exchGated b` toggles the second slot by
`changeOp a b`. -/
theorem commutator_toggles_change (a b x y : Bool) :
    markSlot a (exchGated b (markSlot a (exchGated b (x, y)))) =
      (x, otherOp y (changeOp a b)) := by
  cases a <;> cases b <;> cases x <;> cases y <;> rfl

/-! ## 2. Acyclic shared-wire `(other, change)` circuits and constructive universality -/

/-- One straight-line gate reading from `m` already-available wires. -/
inductive Gate (m : ℕ) where
  | const : Bool → Gate m
  | other : Fin m → Fin m → Gate m
  | change : Fin m → Fin m → Gate m

/-- Evaluate a single gate against `m` live wire values. -/
def evalGate {m : ℕ} (w : Fin m → Bool) : Gate m → Bool
  | .const b => b
  | .other u v => otherOp (w u) (w v)
  | .change u v => changeOp (w u) (w v)

/-- Straight-line shared-wire program taking `m` live wires to `M` total wires. -/
inductive Prog : ℕ → ℕ → Type where
  | nil (m : ℕ) : Prog m m
  | cons {m M : ℕ} (g : Gate m) (rest : Prog (m + 1) M) : Prog m M

/-- Extend a wire assignment `Fin m → Bool` by one newly computed bit at index `m`. -/
def snocWire {m : ℕ} (w : Fin m → Bool) (val : Bool) (i : Fin (m + 1)) : Bool :=
  if h : i.val < m then w ⟨i.val, h⟩ else val

@[simp]
theorem snocWire_castSucc {m : ℕ} (w : Fin m → Bool) (val : Bool) (i : Fin m) :
    snocWire w val i.castSucc = w i := by
  simp [snocWire, i.isLt]

@[simp]
theorem snocWire_last {m : ℕ} (w : Fin m → Bool) (val : Bool) :
    snocWire w val (Fin.last m) = val := by
  simp [snocWire]

/-- Total structural evaluation of all `M` wires of `Prog m M`. -/
def evalProg : {m M : ℕ} → Prog m M → (Fin m → Bool) → (Fin M → Bool)
  | _, _, .nil _, w => w
  | _, _, .cons g rest, w => evalProg rest (snocWire w (evalGate w g))

/-- Sequential composition of shared-wire programs. -/
def Prog.trans : {a b c : ℕ} → Prog a b → Prog b c → Prog a c
  | _, _, _, .nil _, Q => Q
  | _, _, _, .cons g rest, Q => .cons g (rest.trans Q)

@[simp]
theorem evalProg_trans : {a b c : ℕ} → (P : Prog a b) → (Q : Prog b c) → (w : Fin a → Bool) →
    evalProg (P.trans Q) w = evalProg Q (evalProg P w)
  | _, _, _, .nil _, _, _ => rfl
  | _, _, _, .cons g rest, Q, w => evalProg_trans rest Q (snocWire w (evalGate w g))

theorem Prog.le : {m M : ℕ} → Prog m M → m ≤ M
  | _, _, .nil _ => le_rfl
  | _, _, .cons _ rest => Nat.le_of_succ_le rest.le

theorem evalProg_prefix : {m M : ℕ} → (P : Prog m M) → (w : Fin m → Bool) → (i : Fin m) →
    evalProg P w ⟨i.val, Nat.lt_of_lt_of_le i.isLt P.le⟩ = w i
  | _, _, .nil _, _, _ => rfl
  | _, _, .cons g rest, w, i => by
      simp only [evalProg]
      have ih := evalProg_prefix rest (snocWire w (evalGate w g)) i.castSucc
      simpa using ih

/-- Total gate count (`M - m` steps) of `Prog m M`. -/
def Prog.gateCount : {m M : ℕ} → Prog m M → ℕ
  | _, _, .nil _ => 0
  | _, _, .cons _ rest => rest.gateCount + 1

/-- Count of non-affine `.change` gates in `Prog m M`. -/
def Prog.changeCount : {m M : ℕ} → Prog m M → ℕ
  | _, _, .nil _ => 0
  | _, _, .cons (.change _ _) rest => rest.changeCount + 1
  | _, _, .cons (.const _) rest => rest.changeCount
  | _, _, .cons (.other _ _) rest => rest.changeCount

@[simp]
theorem Prog.gateCount_trans : {a b c : ℕ} → (P : Prog a b) → (Q : Prog b c) →
    (P.trans Q).gateCount = P.gateCount + Q.gateCount
  | _, _, _, .nil _, _ => by simp [Prog.trans, Prog.gateCount]
  | _, _, _, .cons _ rest, Q => by simp [Prog.trans, Prog.gateCount, Prog.gateCount_trans rest Q]; omega

@[simp]
theorem Prog.changeCount_trans : {a b c : ℕ} → (P : Prog a b) → (Q : Prog b c) →
    (P.trans Q).changeCount = P.changeCount + Q.changeCount
  | _, _, _, .nil _, _ => by simp [Prog.trans, Prog.changeCount]
  | _, _, _, .cons g rest, Q => by
      cases g with
      | const _ => simp [Prog.trans, Prog.changeCount, Prog.changeCount_trans rest Q]
      | other _ _ => simp [Prog.trans, Prog.changeCount, Prog.changeCount_trans rest Q]
      | change _ _ => simp [Prog.trans, Prog.changeCount, Prog.changeCount_trans rest Q]; omega

/-- How many times wire `i : Fin m` is directly read by a single `Gate m`. -/
def Gate.uses {m : ℕ} (i : Fin m) : Gate m → ℕ
  | .const _ => 0
  | .other u v => (if u = i then 1 else 0) + (if v = i then 1 else 0)
  | .change u v => (if u = i then 1 else 0) + (if v = i then 1 else 0)

/-- Total direct fan-out count of an initial wire `i : Fin m` across `Prog m M`. -/
def Prog.wireUses : {m M : ℕ} → Prog m M → Fin m → ℕ
  | _, _, .nil _, _ => 0
  | _, _, .cons g rest, i => g.uses i + rest.wireUses i.castSucc

/-- Total excess fan-out (wire-copying reuse events beyond one read) across `Prog m M`. -/
def Prog.copyCount : {m M : ℕ} → Prog m M → ℕ
  | _, _, .nil _ => 0
  | _, _, .cons g rest =>
      (rest.wireUses (Fin.last _) - 1) + rest.copyCount +
        match g with
        | .const _ => 0
        | .other u v => if u = v then 1 else 0
        | .change u v => if u = v then 1 else 0

/-- A pointed `(other, change)` circuit on `n` primary inputs with `M` total wires (`M ≥ n`). -/
structure Decider (n : ℕ) where
  totalWires : ℕ
  prog : Prog n totalWires
  out : Bool ⊕ Fin totalWires

/-- Evaluate a `Decider n` on input `x : Fin n → Bool`. -/
def Decider.eval {n : ℕ} (D : Decider n) (x : Fin n → Bool) : Bool :=
  match D.out with
  | .inl b => b
  | .inr idx => evalProg D.prog x idx

/-- Total gate count of a `Decider n`. -/
def Decider.gateCount {n : ℕ} (D : Decider n) : ℕ := D.prog.gateCount

/-- Total `.change` gate count of a `Decider n`. -/
def Decider.changeCount {n : ℕ} (D : Decider n) : ℕ := D.prog.changeCount

/-- Remap gate wire indices along `f : Fin m → Fin m'`. -/
def Gate.map {m m' : ℕ} (f : Fin m → Fin m') : Gate m → Gate m'
  | .const b => .const b
  | .other u v => .other (f u) (f v)
  | .change u v => .change (f u) (f v)

theorem evalGate_map {m m' : ℕ} (f : Fin m → Fin m') (w : Fin m' → Bool) (g : Gate m) :
    evalGate w (g.map f) = evalGate (w ∘ f) g := by
  cases g <;> rfl

/-- Lift `f : Fin m → Fin m'` to `Fin (m + 1) → Fin (m' + 1)` sending `last m` to `last m'`. -/
def liftFinMap {m m' : ℕ} (f : Fin m → Fin m') (i : Fin (m + 1)) : Fin (m' + 1) :=
  if h : i.val < m then (f ⟨i.val, h⟩).castSucc else Fin.last m'

theorem snocWire_comp_liftFinMap {m m' : ℕ} (f : Fin m → Fin m')
    (w : Fin m' → Bool) (val : Bool) :
    snocWire w val ∘ liftFinMap f = snocWire (w ∘ f) val := by
  funext i
  by_cases h : i.val < m
  · simp [Function.comp, liftFinMap, snocWire, h]
  · have hi : i = Fin.last m := Fin.ext (by simp; omega)
    subst hi
    simp [Function.comp, liftFinMap, snocWire]

/-- Embed `Prog m M` into a wire space starting with `L` wires via any `f : Fin m → Fin L`. -/
def Prog.embed : {m M : ℕ} → (P : Prog m M) → {L : ℕ} → (f : Fin m → Fin L) →
    { R : Σ L' : ℕ, Prog L L' × (Fin M → Fin L') //
      R.2.1.gateCount = P.gateCount ∧
      ∀ w : Fin L → Bool, ∀ j : Fin M,
        evalProg R.2.1 w (R.2.2 j) = evalProg P (w ∘ f) j }
  | _, _, .nil _, L, f => ⟨⟨L, .nil L, f⟩, rfl, fun _ _ => rfl⟩
  | _, _, .cons g rest, L, f =>
      let ⟨⟨L', rest', outMap⟩, hGate, hRest⟩ := rest.embed (liftFinMap f)
      ⟨⟨L', .cons (g.map f) rest', outMap⟩,
        by simp [Prog.gateCount, hGate],
        fun w j => by
          simp only [evalProg, evalGate_map]
          have h := hRest (snocWire w (evalGate (w ∘ f) g)) j
          rw [snocWire_comp_liftFinMap] at h
          exact h⟩

/-- Ensure a `Decider n` outputs via an actual wire index `Fin M` (adding one `.const` gate if
needed). -/
def Decider.toWire {n : ℕ} (D : Decider n) :
    { R : Σ M : ℕ, Prog n M × Fin M //
      R.2.1.gateCount ≤ D.gateCount + 1 ∧
      ∀ x : Fin n → Bool, evalProg R.2.1 x R.2.2 = D.eval x } :=
  match h : D.out with
  | .inr idx => ⟨⟨D.totalWires, D.prog, idx⟩, Nat.le_succ _, fun x => by simp [Decider.eval, h]⟩
  | .inl b =>
      ⟨⟨D.totalWires + 1, D.prog.trans (.cons (.const b) (.nil _)), Fin.last D.totalWires⟩,
        by simp [Decider.gateCount, Prog.gateCount],
        fun x => by simp [Decider.eval, h, evalProg, evalGate]⟩

/-- **Constructive Boolean Universality:** Every Boolean function `f : (Fin n → Bool) → Bool` is
computed by an explicit shared-wire `(other, change)` circuit. -/
theorem decider_universal : ∀ (n : ℕ) (f : (Fin n → Bool) → Bool),
    ∃ D : Decider n, ∀ x, D.eval x = f x
  | 0, f =>
      ⟨⟨0, .nil 0, .inl (f Fin.elim0)⟩, fun x => by
        have hx : x = Fin.elim0 := funext fun i => Fin.elim0 i
        subst hx; rfl⟩
  | n + 1, f => by
      let f0 : (Fin n → Bool) → Bool := fun y => f (snocWire y false)
      let f1 : (Fin n → Bool) → Bool := fun y => f (snocWire y true)
      obtain ⟨D0, hD0⟩ := decider_universal n f0
      obtain ⟨D1, hD1⟩ := decider_universal n f1
      let ⟨⟨M0, P0, w0⟩, _, hW0⟩ := D0.toWire
      let ⟨⟨M1, P1, w1⟩, _, hW1⟩ := D1.toWire
      let emb0 : Fin n → Fin (n + 1) := Fin.castSucc
      let ⟨⟨L0, Q0, m0⟩, _, hQ0⟩ := P0.embed emb0
      let emb1 : Fin n → Fin L0 := fun i =>
        ⟨i.val, Nat.lt_of_lt_of_le (Nat.lt_succ_of_lt i.isLt) Q0.le⟩
      let ⟨⟨L1, Q1, m1⟩, _, hQ1⟩ := P1.embed emb1
      let w0' : Fin L1 := ⟨(m0 w0).val, Nat.lt_of_lt_of_le (m0 w0).isLt Q1.le⟩
      let w1' : Fin L1 := m1 w1
      let xLast : Fin L1 :=
        ⟨n, Nat.lt_of_lt_of_le (Nat.lt_succ_self n) (le_trans Q0.le Q1.le)⟩
      -- Mux via 3 native gates: w0 ⊕ (xLast ∧ (w1 ⊕ w0))
      let gDiff : Gate L1 := .other w1' w0'
      let gMask : Gate (L1 + 1) := .change xLast.castSucc (Fin.last L1)
      let gOut : Gate (L1 + 2) := .other w0'.castSucc.castSucc (Fin.last (L1 + 1))
      let muxProg : Prog L1 (L1 + 3) :=
        .cons gDiff (.cons gMask (.cons gOut (.nil (L1 + 3))))
      let fullProg : Prog (n + 1) (L1 + 3) := (Q0.trans Q1).trans muxProg
      refine ⟨⟨L1 + 3, fullProg, .inr (Fin.last (L1 + 2))⟩, fun x => ?_⟩
      let xInit : Fin n → Bool := x ∘ emb0
      have hComp1 : (evalProg Q0 x) ∘ emb1 = xInit := by
        funext i
        exact evalProg_prefix Q0 x i.castSucc
      have hv0 : evalProg (Q0.trans Q1) x w0' = f0 xInit := by
        rw [evalProg_trans]
        have hp := evalProg_prefix Q1 (evalProg Q0 x) (m0 w0)
        calc evalProg Q1 (evalProg Q0 x) w0'
            = evalProg Q0 x (m0 w0) := hp
          _ = evalProg P0 xInit w0 := hQ0 x w0
          _ = D0.eval xInit := hW0 xInit
          _ = f0 xInit := hD0 xInit
      have hv1 : evalProg (Q0.trans Q1) x w1' = f1 xInit := by
        rw [evalProg_trans, hQ1 (evalProg Q0 x) w1, hComp1, hW1 xInit, hD1 xInit]
      have hvX : evalProg (Q0.trans Q1) x xLast = x (Fin.last n) := by
        rw [evalProg_trans]
        have hp1 := evalProg_prefix Q1 (evalProg Q0 x)
          ⟨n, Nat.lt_of_lt_of_le (Nat.lt_succ_self n) Q0.le⟩
        have hp0 := evalProg_prefix Q0 x (Fin.last n)
        exact hp1.trans hp0
      have hMux : Decider.eval ⟨L1 + 3, fullProg, .inr (Fin.last (L1 + 2))⟩ x =
          otherOp (evalProg (Q0.trans Q1) x w0')
            (changeOp (evalProg (Q0.trans Q1) x xLast)
              (otherOp (evalProg (Q0.trans Q1) x w1') (evalProg (Q0.trans Q1) x w0'))) := by
        simp only [Decider.eval, fullProg, evalProg_trans, muxProg, gDiff, gMask, gOut,
          evalProg, evalGate, snocWire_last, snocWire_castSucc]
      rw [hMux, hv0, hv1, hvX]
      have hSplit : x = snocWire xInit (x (Fin.last n)) := by
        funext i
        by_cases hi : i.val < n
        · have hEq : i = (⟨i.val, hi⟩ : Fin n).castSucc := Fin.ext rfl
          rw [hEq, snocWire_castSucc]; rfl
        · have hEq : i = Fin.last n := Fin.ext (by simp; omega)
          subst hEq; simp
      conv_rhs => rw [hSplit]
      cases hLast : x (Fin.last n) <;>
        cases h0 : f0 xInit <;> cases h1 : f1 xInit <;>
        simp [f0, f1, otherOp, changeOp] at h0 h1 ⊢ <;> simp [h0, h1]

/-! ## 3. Schnorr / affine-subspace lower bound on `changeCount` under arbitrary wire copying -/

/-- Map `Bool` to `ZMod 2` (`false ↦ 0`, `true ↦ 1`). -/
def b2z (b : Bool) : ZMod 2 := if b then 1 else 0

/-- Map `ZMod 2` back to `Bool` (`0 ↦ false`, `1 ↦ true`). -/
def z2b (z : ZMod 2) : Bool := decide (z = 1)

@[simp]
theorem b2z_z2b (z : ZMod 2) : b2z (z2b z) = z := by
  by_cases h : z = 1
  · subst h; simp [b2z, z2b]
  · simp only [b2z, z2b, decide_eq_false h, Bool.false_eq_true, ↓reduceIte]
    fin_cases z
    · rfl
    · exact False.elim (h rfl)

@[simp]
theorem z2b_b2z (b : Bool) : z2b (b2z b) = b := by
  cases b <;> decide

theorem b2z_other (a b : Bool) : b2z (otherOp a b) = b2z a + b2z b := by
  cases a <;> cases b <;> decide

theorem b2z_change (a b : Bool) : b2z (changeOp a b) = b2z a * b2z b := by
  cases a <;> cases b <;> decide

/-- A `ZMod 2`-valued function on `(Fin d → ZMod 2)` is affine on the coset `coset + S` when it
agrees there with `c₀ + lin`. -/
def IsAffineOn {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2))
    (coset : Fin d → ZMod 2) (f : (Fin d → ZMod 2) → ZMod 2) : Prop :=
  ∃ (c0 : ZMod 2) (lin : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2),
    ∀ u ∈ S, f (coset + u) = c0 + lin u

theorem isAffineOn_const {d : ℕ} (S : Submodule (ZMod 2) (Fin d → ZMod 2))
    (coset : Fin d → ZMod 2) (c : ZMod 2) :
    IsAffineOn S coset (fun _ => c) :=
  ⟨c, 0, fun _ _ => by simp⟩

theorem isAffineOn_add {d : ℕ} {S : Submodule (ZMod 2) (Fin d → ZMod 2)}
    {coset : Fin d → ZMod 2} {f g : (Fin d → ZMod 2) → ZMod 2}
    (hf : IsAffineOn S coset f) (hg : IsAffineOn S coset g) :
    IsAffineOn S coset (fun x => f x + g x) := by
  rcases hf with ⟨cf, lf, hfeq⟩
  rcases hg with ⟨cg, lg, hgeq⟩
  refine ⟨cf + cg, lf + lg, fun u hu => ?_⟩
  dsimp only
  rw [hfeq u hu, hgeq u hu, LinearMap.add_apply]
  ring

theorem isAffineOn_const_mul {d : ℕ} {S : Submodule (ZMod 2) (Fin d → ZMod 2)}
    {coset : Fin d → ZMod 2} {f : (Fin d → ZMod 2) → ZMod 2}
    (c : ZMod 2) (hf : IsAffineOn S coset f) :
    IsAffineOn S coset (fun x => c * f x) := by
  rcases hf with ⟨cf, lf, hfeq⟩
  refine ⟨c * cf, c • lf, fun u hu => ?_⟩
  dsimp only
  rw [hfeq u hu, LinearMap.smul_apply, smul_eq_mul]
  ring

theorem isAffineOn_mono {d : ℕ} {S' S : Submodule (ZMod 2) (Fin d → ZMod 2)}
    (hSub : S' ≤ S) {coset : Fin d → ZMod 2} (v : Fin d → ZMod 2) (hv : v ∈ S)
    {f : (Fin d → ZMod 2) → ZMod 2} (hf : IsAffineOn S coset f) :
    IsAffineOn S' (coset + v) f := by
  rcases hf with ⟨cf, lf, hfeq⟩
  refine ⟨cf + lf v, lf, fun u hu => ?_⟩
  have huv : v + u ∈ S := S.add_mem hv (hSub hu)
  rw [add_assoc, hfeq (v + u) huv, map_add]
  ring

private theorem zmod2_eq_one_of_ne_zero {x : ZMod 2} (h : x ≠ 0) : x = 1 := by
  fin_cases x
  · exact False.elim (h rfl)
  · rfl

private theorem card_submodule_zmod2_zero {V : Type*} [AddCommGroup V] [Module (ZMod 2) V]
    [Fintype V] (W : Submodule (ZMod 2) V) [Fintype W]
    (hPos : 1 ≤ finrank (ZMod 2) W) : (Fintype.card W : ZMod 2) = 0 := by
  rw [Module.card_eq_pow_finrank (K := ZMod 2) (V := W), ZMod.card 2, Nat.cast_pow]
  have h2 : ((2 : ℕ) : ZMod 2) = 0 := by decide
  rw [h2, zero_pow (by omega)]

open Classical in
/-- Every affine functional on a `ZMod 2` subspace of dimension `≥ 2` sums to `0` over any coset. -/
theorem sum_affine_eq_zero_of_two_le_finrank {d : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (f : (Fin d → ZMod 2) → ZMod 2) (hRank : 2 ≤ finrank (ZMod 2) S)
    (hf : IsAffineOn S coset f) :
    (∑ u : S, f (coset + u.1)) = 0 := by
  rcases hf with ⟨c0, lin, hfeq⟩
  have hEq : (∑ u : S, f (coset + u.1)) =
      (∑ _u : S, c0) + ∑ u : S, lin u.1 := by
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun u _ => hfeq u.1 u.2
  rw [hEq]
  have hConst : (∑ _u : S, c0) = 0 := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
      card_submodule_zmod2_zero S (by omega), zero_mul]
  rw [hConst, zero_add]
  let linS : S →ₗ[ZMod 2] ZMod 2 := lin.comp S.subtype
  change (∑ u : S, linS u) = 0
  by_cases hZero : ∀ u : S, linS u = 0
  · exact Finset.sum_eq_zero fun u _ => hZero u
  · push Not at hZero
    obtain ⟨v0, hv0⟩ := hZero
    have hv1 : linS v0 = 1 := zmod2_eq_one_of_ne_zero hv0
    let K : Submodule (ZMod 2) S := LinearMap.ker linS
    have hRange : finrank (ZMod 2) (LinearMap.range linS) = 1 := by
      have hTop : LinearMap.range linS = ⊤ := by
        rw [eq_top_iff]
        intro z _
        refine ⟨z • v0, ?_⟩
        rw [map_smul, hv1, smul_eq_mul, mul_one]
      rw [hTop, finrank_top, Module.finrank_self]
    have hKerRank : 1 ≤ finrank (ZMod 2) K := by
      have hRN := LinearMap.finrank_range_add_finrank_ker linS
      change finrank (ZMod 2) (LinearMap.range linS) + finrank (ZMod 2) K = finrank (ZMod 2) S at hRN
      omega
    -- Split `Finset.univ : Finset S` into `K` (where `linS = 0`) and its complement (bijective to `K`)
    have hSplit := Finset.sum_filter_add_sum_filter_not
      (s := (Finset.univ : Finset S)) (p := fun u : S => u ∈ K) (f := linS)
    have hLeft : (∑ u ∈ Finset.univ.filter (fun u : S => u ∈ K), linS u) = 0 := by
      apply Finset.sum_eq_zero
      intro u hu
      exact LinearMap.mem_ker.mp (Finset.mem_filter.mp hu).2
    have hRight : (∑ u ∈ Finset.univ.filter (fun u : S => u ∉ K), linS u) =
        (Fintype.card K : ZMod 2) := by
      have hVal : ∀ u ∈ Finset.univ.filter (fun u : S => u ∉ K), linS u = 1 := by
        intro u hu
        have hnk : linS u ≠ 0 := (Finset.mem_filter.mp hu).2
        exact zmod2_eq_one_of_ne_zero hnk
      rw [Finset.sum_congr rfl hVal, Finset.sum_const, nsmul_eq_mul, mul_one]
      congr 1
      rw [← Fintype.card_coe]
      symm
      -- Bijection `k : K ↦ k.1 + v0` onto `{u : S | u ∉ K}`
      refine Fintype.card_of_bijective (f := fun k : K =>
        (⟨k.1 + v0, Finset.mem_filter.mpr ⟨Finset.mem_univ _, fun hk => by
          have : linS (k.1 + v0) = 0 := hk
          rw [map_add, LinearMap.mem_ker.mp k.2, hv1, zero_add] at this
          exact one_ne_zero this⟩⟩ : {u : S // u ∈ Finset.univ.filter (fun u : S => u ∉ K)})) ?_
      constructor
      · intro k1 k2 hEq
        have hSub := congrArg Subtype.val hEq
        exact Subtype.ext (add_right_cancel hSub)
      · rintro ⟨u, hu⟩
        have hnk : linS u ≠ 0 := (Finset.mem_filter.mp hu).2
        have hu1 : linS u = 1 := zmod2_eq_one_of_ne_zero hnk
        have hMem : u - v0 ∈ K := by
          rw [LinearMap.mem_ker, map_sub, hu1, hv1, sub_self]
        refine ⟨⟨u - v0, hMem⟩, Subtype.ext (sub_add_cancel u v0)⟩
    rw [← hSplit, hLeft, zero_add, hRight]
    exact card_submodule_zmod2_zero K hKerRank

open Classical in
/-- Hyperplane coset decomposition: when `lin` takes `1` at `v0 ∈ S`, summing any `G` over
`coset + S` splits into the sums over `coset + S'` and `(coset + v0) + S'` where
`S' = (ker (lin|_S)).map S.subtype` has `finrank S' + 1 = finrank S`. -/
private theorem sum_coset_hyperplane_split {d : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (lin : (Fin d → ZMod 2) →ₗ[ZMod 2] ZMod 2)
    (v0 : S) (hv0 : lin v0.1 = 1)
    (G : (Fin d → ZMod 2) → ZMod 2) :
    ∃ S' : Submodule (ZMod 2) (Fin d → ZMod 2),
      S' ≤ S ∧
      finrank (ZMod 2) S' + 1 = finrank (ZMod 2) S ∧
      (∀ u ∈ S', lin u = 0) ∧
      (∑ u : S, G (coset + u.1)) =
        (∑ w : S', G (coset + w.1)) + (∑ w : S', G ((coset + v0.1) + w.1)) := by
  let linS : S →ₗ[ZMod 2] ZMod 2 := lin.comp S.subtype
  let K : Submodule (ZMod 2) S := LinearMap.ker linS
  let S' : Submodule (ZMod 2) (Fin d → ZMod 2) := K.map S.subtype
  have hSub : S' ≤ S := by
    rintro _ ⟨k, _, rfl⟩; exact k.2
  have hRankEq : finrank (ZMod 2) S' = finrank (ZMod 2) K := by
    have hEqRange : S' = LinearMap.range (S.subtype.comp K.subtype) := by
      ext x; simp [S', K]
    rw [hEqRange]
    exact LinearMap.finrank_range_of_inj
      ((Submodule.subtype_injective S).comp (Submodule.subtype_injective K))
  have hv0S : linS v0 = 1 := hv0
  have hRange : finrank (ZMod 2) (LinearMap.range linS) = 1 := by
    have hTop : LinearMap.range linS = ⊤ := by
      rw [eq_top_iff]
      intro z _
      refine ⟨z • v0, ?_⟩
      rw [map_smul, hv0S, smul_eq_mul, mul_one]
    rw [hTop, finrank_top, Module.finrank_self]
  have hRN : finrank (ZMod 2) S' + 1 = finrank (ZMod 2) S := by
    have h := LinearMap.finrank_range_add_finrank_ker linS
    change finrank (ZMod 2) (LinearMap.range linS) + finrank (ZMod 2) K = finrank (ZMod 2) S at h
    omega
  have hZeroOn : ∀ u ∈ S', lin u = 0 := by
    rintro _ ⟨k, hk, rfl⟩
    exact hk
  refine ⟨S', hSub, hRN, hZeroOn, ?_⟩
  have hSplit := Finset.sum_filter_add_sum_filter_not
    (s := (Finset.univ : Finset S)) (p := fun u : S => u ∈ K)
    (f := fun u : S => G (coset + u.1))
  rw [← hSplit]
  congr 1
  · -- Bijection `w : S' ↦ ⟨w.1, hSub w.2⟩` onto `{u : S | u ∈ K}`
    symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨w.1, hSub w.2⟩ : S)) ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, ?_⟩
      rw [LinearMap.mem_ker]
      exact hZeroOn w.1 w.2
    · intro w1 _ w2 _ hEq
      exact Subtype.ext (congrArg (Subtype.val : S → _) hEq)
    · intro u hu
      have hk : u ∈ K := (Finset.mem_filter.mp hu).2
      exact ⟨⟨u.1, ⟨u, hk, rfl⟩⟩, Finset.mem_univ _, Subtype.ext rfl⟩
    · intro _ _; rfl
  · -- Bijection `w : S' ↦ ⟨v0.1 + w.1, ...⟩` onto `{u : S | u ∉ K}`
    symm
    refine Finset.sum_bij (fun (w : S') _ => (⟨v0.1 + w.1, S.add_mem v0.2 (hSub w.2)⟩ : S))
      ?_ ?_ ?_ ?_
    · intro w _
      rw [Finset.mem_filter]
      refine ⟨Finset.mem_univ _, fun hk => ?_⟩
      have h0 : lin (v0.1 + w.1) = 0 := hk
      rw [map_add, hv0, hZeroOn w.1 w.2, add_zero] at h0
      exact one_ne_zero h0
    · intro w1 _ w2 _ hEq
      have hVal := congrArg (Subtype.val : S → _) hEq
      exact Subtype.ext (add_left_cancel hVal)
    · intro u hu
      have hnk : lin u.1 ≠ 0 := (Finset.mem_filter.mp hu).2
      have hu1 : lin u.1 = 1 := zmod2_eq_one_of_ne_zero hnk
      have hDiffK : u - v0 ∈ K := by
        change lin (u.1 - v0.1) = 0
        rw [map_sub, hu1, hv0, sub_self]
      refine ⟨⟨u.1 - v0.1, ⟨u - v0, hDiffK, rfl⟩⟩, Finset.mem_univ _, ?_⟩
      ext; simp [add_sub_cancel]
    · intro w _
      rw [add_assoc]

private theorem isAffineOn_snocWire {d m : ℕ}
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) (coset : Fin d → ZMod 2)
    (w : (Fin d → ZMod 2) → (Fin m → Bool))
    (val : (Fin d → ZMod 2) → Bool)
    (hW : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (w z i)))
    (hVal : IsAffineOn S coset (fun z => b2z (val z)))
    (i : Fin (m + 1)) :
    IsAffineOn S coset (fun z => b2z (snocWire (w z) (val z) i)) := by
  by_cases hi : i.val < m
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (w z ⟨i.val, hi⟩)) := by
      funext z; simp [snocWire, hi]
    rw [hEq]; exact hW ⟨i.val, hi⟩
  · have hEq : (fun z => b2z (snocWire (w z) (val z) i)) =
        (fun z => b2z (val z)) := by
      funext z; simp [snocWire, hi]
    rw [hEq]; exact hVal

open Classical in
/-- **Core Schnorr / Affine-Subspace Induction:** For any shared-wire program `P : Prog m M`
(with arbitrary `other` gates and arbitrary wire copying), if the `m` starting wires are affine
on `coset + S` and `P.changeCount + 2 ≤ finrank S`, then every output wire of `P` sums to `0`
over `coset + S`. -/
theorem sum_prog_eq_zero_of_changeCount_lt :
    {m M : ℕ} → (P : Prog m M) → {d : ℕ} →
    (S : Submodule (ZMod 2) (Fin d → ZMod 2)) →
    (coset : Fin d → ZMod 2) →
    (w : (Fin d → ZMod 2) → (Fin m → Bool)) →
    (hAff : ∀ i : Fin m, IsAffineOn S coset (fun z => b2z (w z i))) →
    (hRank : P.changeCount + 2 ≤ finrank (ZMod 2) S) →
    (outIdx : Fin M) →
    (∑ u : S, b2z (evalProg P (w (coset + u.1)) outIdx)) = 0
  | _, _, .nil _, _, S, coset, w, hAff, hRank, outIdx =>
      sum_affine_eq_zero_of_two_le_finrank S coset (fun z => b2z (w z outIdx))
        (by simpa [Prog.changeCount] using hRank) (hAff outIdx)
  | m, M, .cons (.const b) rest, d, S, coset, w, hAff, hRank, outIdx => by
      have hAff' : ∀ i : Fin (m + 1),
          IsAffineOn S coset (fun z => b2z (snocWire (w z) b i)) :=
        isAffineOn_snocWire S coset w (fun _ => b) hAff (isAffineOn_const S coset (b2z b))
      exact sum_prog_eq_zero_of_changeCount_lt rest S coset (fun z => snocWire (w z) b) hAff'
        (by simpa [Prog.changeCount] using hRank) outIdx
  | m, M, .cons (.other u v) rest, d, S, coset, w, hAff, hRank, outIdx => by
      have hVal : IsAffineOn S coset (fun z => b2z (otherOp (w z u) (w z v))) := by
        have hEq : (fun z => b2z (otherOp (w z u) (w z v))) =
            (fun z => b2z (w z u) + b2z (w z v)) := by
          funext z; exact b2z_other (w z u) (w z v)
        rw [hEq]
        exact isAffineOn_add (hAff u) (hAff v)
      have hAff' := isAffineOn_snocWire S coset w (fun z => otherOp (w z u) (w z v)) hAff hVal
      exact sum_prog_eq_zero_of_changeCount_lt rest S coset
        (fun z => snocWire (w z) (otherOp (w z u) (w z v))) hAff'
        (by simpa [Prog.changeCount] using hRank) outIdx
  | m, M, .cons (.change u v) rest, d, S, coset, w, hAff, hRank, outIdx => by
      let w' : (Fin d → ZMod 2) → (Fin (m + 1) → Bool) :=
        fun z => snocWire (w z) (changeOp (w z u) (w z v))
      rcases hAff u with ⟨cu, linu, hUeq⟩
      by_cases hConst : ∀ z ∈ S, linu z = 0
      · -- `w z u` is constant `cu` on `coset + S`, so `changeOp` is affine without splitting!
        have hVal : IsAffineOn S coset (fun z => b2z (changeOp (w z u) (w z v))) := by
          rcases isAffineOn_const_mul cu (hAff v) with ⟨cv, linv, hVeq⟩
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change]
          have hUz : b2z (w (coset + z) u) = cu + linu z := hUeq z hz
          rw [hUz, hConst z hz, add_zero]
          exact hVeq z hz
        have hAff' := isAffineOn_snocWire S coset w (fun z => changeOp (w z u) (w z v)) hAff hVal
        have hRank' : rest.changeCount + 2 ≤ finrank (ZMod 2) S := by
          simp only [Prog.changeCount] at hRank; omega
        exact sum_prog_eq_zero_of_changeCount_lt rest S coset w' hAff' hRank' outIdx
      · -- `linu` varies on `S`: split `S` into two hyperplane cosets of codimension 1
        push Not at hConst
        obtain ⟨z0, hz0S, hz0ne⟩ := hConst
        have hz01 : linu z0 = 1 := zmod2_eq_one_of_ne_zero hz0ne
        obtain ⟨S', hSub, hRN, hZeroOn, hSplitSum⟩ :=
          sum_coset_hyperplane_split S coset linu ⟨z0, hz0S⟩ hz01
            (fun z => b2z (evalProg rest (w' z) outIdx))
        have hRank' : rest.changeCount + 2 ≤ finrank (ZMod 2) S' := by
          simp only [Prog.changeCount] at hRank; omega
        -- Branch 0: on `coset + S'`, `w z u` equals `cu`
        have hW0 : ∀ j : Fin m, IsAffineOn S' coset (fun z => b2z (w z j)) := by
          intro j
          have h0 := isAffineOn_mono hSub 0 S.zero_mem (hAff j)
          rw [add_zero] at h0; exact h0
        have hVal0 : IsAffineOn S' coset (fun z => b2z (changeOp (w z u) (w z v))) := by
          rcases isAffineOn_const_mul cu (hW0 v) with ⟨cv, linv, hVeq⟩
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change]
          have hUz : b2z (w (coset + z) u) = cu + linu z := hUeq z (hSub hz)
          rw [hUz, hZeroOn z hz, add_zero]
          exact hVeq z hz
        have hAff0 := isAffineOn_snocWire S' coset w (fun z => changeOp (w z u) (w z v)) hW0 hVal0
        -- Branch 1: on `(coset + z0) + S'`, `w z u` equals `cu + 1`
        have hW1 : ∀ j : Fin m, IsAffineOn S' (coset + z0) (fun z => b2z (w z j)) :=
          fun j => isAffineOn_mono hSub z0 hz0S (hAff j)
        have hVal1 : IsAffineOn S' (coset + z0) (fun z => b2z (changeOp (w z u) (w z v))) := by
          rcases isAffineOn_const_mul (cu + 1) (hW1 v) with ⟨cv, linv, hVeq⟩
          refine ⟨cv, linv, fun z hz => ?_⟩
          dsimp only
          rw [b2z_change]
          have hUz : b2z (w ((coset + z0) + z) u) = cu + 1 := by
            have h0 : b2z (w (coset + (z0 + z)) u) = cu + linu (z0 + z) :=
              hUeq (z0 + z) (S.add_mem hz0S (hSub hz))
            rw [add_assoc, h0, map_add, hz01, hZeroOn z hz, add_zero]
          rw [hUz]
          exact hVeq z hz
        have hAff1 := isAffineOn_snocWire S' (coset + z0) w
          (fun z => changeOp (w z u) (w z v)) hW1 hVal1
        have hSum0 := sum_prog_eq_zero_of_changeCount_lt rest S' coset w' hAff0 hRank' outIdx
        have hSum1 := sum_prog_eq_zero_of_changeCount_lt rest S' (coset + z0) w' hAff1 hRank' outIdx
        change (∑ u : S, b2z (evalProg rest (w' (coset + u.1)) outIdx)) = 0
        rw [hSplitSum, hSum0, hSum1, add_zero]

/-- **Odd-Cube Multiplicative Lower Bound:** If an affine map `φ : (Fin d → ZMod 2) → (Fin n → Bool)`
(`d ≥ 1`) gives `D.eval` an odd number of `true` values across `(Fin d → ZMod 2)`
(`∑ u, b2z (D.eval (φ u)) = 1`), then **every** `(other, change)` circuit `D` (with unrestricted
size, `other` gates, and wire copying) satisfies `d - 1 ≤ D.changeCount`. -/
theorem odd_cube_changeCount_ge {n d : ℕ} (hd : 1 ≤ d) (D : Decider n)
    (φ : (Fin d → ZMod 2) → (Fin n → Bool))
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i)))
    (hOdd : (∑ u : (Fin d → ZMod 2), b2z (D.eval (φ u))) = 1) :
    d - 1 ≤ D.changeCount := by
  classical
  by_contra hLt
  have hRank : D.changeCount + 2 ≤ finrank (ZMod 2) (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) := by
    rw [finrank_top, Module.finrank_pi, Fintype.card_fin]
    omega
  have hZero : (∑ u : (Fin d → ZMod 2), b2z (D.eval (φ u))) = 0 := by
    cases hOut : D.out with
    | inl b =>
        have hCard : (Fintype.card (Fin d → ZMod 2) : ZMod 2) = 0 := by
          rw [Fintype.card_fun, ZMod.card 2, Fintype.card_fin, Nat.cast_pow]
          have h2 : ((2 : ℕ) : ZMod 2) = 0 := by decide
          rw [h2, zero_pow (by omega)]
        simp only [Decider.eval, hOut, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
        rw [hCard, zero_mul]
    | inr outIdx =>
        have hSub := sum_prog_eq_zero_of_changeCount_lt D.prog ⊤ 0 φ hAff
          (by simpa [Decider.changeCount] using hRank) outIdx
        -- Sum over `⊤` equals sum over `Fin d → ZMod 2`
        let eTop : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) ≃ (Fin d → ZMod 2) :=
          { toFun := Subtype.val
            invFun := fun u => ⟨u, Submodule.mem_top⟩
            left_inv := fun ⟨_, _⟩ => rfl
            right_inv := fun _ => rfl }
        have hEquiv : (∑ u : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)),
            b2z (evalProg D.prog (φ (0 + u.1)) outIdx)) =
            ∑ u : (Fin d → ZMod 2), b2z (D.eval (φ u)) := by
          simp only [zero_add, Decider.eval, hOut]
          exact Fintype.sum_equiv eTop
            (fun u : (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) =>
              b2z (evalProg D.prog (φ u.1) outIdx))
            (fun u : (Fin d → ZMod 2) => b2z (evalProg D.prog (φ u) outIdx))
            (fun _ => rfl)
        exact hEquiv.symm.trans hSub
  rw [hZero] at hOdd
  exact zero_ne_one hOdd

/-- **Zero-`change` circuits vanish on every 2D affine square** (hence cannot compute `changeOp`). -/
theorem zero_change_square_sum_zero {n : ℕ} (D : Decider n) (hZero : D.changeCount = 0)
    (φ : (Fin 2 → ZMod 2) → (Fin n → Bool))
    (hAff : ∀ i : Fin n, IsAffineOn ⊤ 0 (fun z => b2z (φ z i))) :
    (∑ u : (Fin 2 → ZMod 2), b2z (D.eval (φ u))) = 0 := by
  by_contra hNe
  have h1 : (∑ u : (Fin 2 → ZMod 2), b2z (D.eval (φ u))) = 1 := zmod2_eq_one_of_ne_zero hNe
  have hGe := odd_cube_changeCount_ge (by omega : 1 ≤ 2) D φ hAff h1
  omega

/-- Coordinate-wise conversion `(Fin d → ZMod 2) → (Fin d → Bool)` is affine on `⊤`. -/
private theorem coord_z2b_isAffine {d : ℕ} (i : Fin d) :
    IsAffineOn (⊤ : Submodule (ZMod 2) (Fin d → ZMod 2)) 0 (fun z => b2z (z2b (z i))) := by
  refine ⟨0, LinearMap.proj i, fun u _ => ?_⟩
  simp

/-- The `d`-way conjunction (`∀ i, x i = true`). -/
def conjAll (d : ℕ) (x : Fin d → Bool) : Bool := decide (∀ i : Fin d, x i = true)

private theorem sum_conjAll_eq_one (d : ℕ) :
    (∑ u : (Fin d → ZMod 2), b2z (conjAll d (fun i => z2b (u i)))) = 1 := by
  classical
  let allOne : Fin d → ZMod 2 := fun _ => 1
  rw [Finset.sum_eq_single allOne]
  · have hTrue : conjAll d (fun i => z2b (allOne i)) = true := by
      simp [conjAll, allOne, z2b]
    simp [hTrue, b2z]
  · intro u _ hNe
    have hNot : ∃ i, u i ≠ 1 := by
      by_contra hAll
      push Not at hAll
      exact hNe (funext hAll)
    obtain ⟨i, hi⟩ := hNot
    have hFalse : conjAll d (fun j => z2b (u j)) = false := by
      simp only [conjAll, decide_eq_false_iff_not, not_forall]
      exact ⟨i, fun h1 => hi (of_decide_eq_true h1)⟩
    rw [hFalse]; rfl
  · intro hAbs; exact False.elim (hAbs (Finset.mem_univ allOne))

/-- **`d`-way Conjunction Multiplicative Bound:** Every `(other, change)` circuit computing
`conjAll d` (`d ≥ 1`) requires at least `d - 1` `.change` gates, regardless of total size, depth,
`other` gates, or wire copying. -/
theorem conjAll_changeCount_ge {d : ℕ} (hd : 1 ≤ d) (D : Decider d)
    (hComputes : ∀ x, D.eval x = conjAll d x) :
    d - 1 ≤ D.changeCount := by
  apply odd_cube_changeCount_ge hd D (fun u i => z2b (u i)) coord_z2b_isAffine
  simp_rw [hComputes]
  exact sum_conjAll_eq_one d

/-- **`K`-Block Switch Multiplicative Scaling:** If a single block predicate
`B : (Fin m → Bool) → Bool` has an odd-sum affine subcube of dimension `d₀`, then any `(other, change)`
circuit deciding the `K`-block conjunction switch (`∀ t : Fin K, B (block t)`) on `K * m` input
wires (`1 ≤ K * d₀`) requires at least `K * d₀ - 1` `.change` gates. -/
theorem blockSwitch_changeCount_ge {K m d₀ : ℕ} (hKd : 1 ≤ K * d₀)
    (B : (Fin m → Bool) → Bool)
    (φ₀ : (Fin d₀ → ZMod 2) → (Fin m → Bool))
    (hAff₀ : ∀ j : Fin m, IsAffineOn ⊤ 0 (fun z => b2z (φ₀ z j)))
    (hOdd₀ : (∑ z : (Fin d₀ → ZMod 2), b2z (B (φ₀ z))) = 1)
    (D : Decider (K * m))
    (hSwitch : ∀ x : Fin (K * m) → Bool,
      D.eval x = decide (∀ t : Fin K, B (fun j : Fin m => x ⟨t.val * m + j.val, by
        nlinarith [t.isLt, j.isLt]⟩))) :
    K * d₀ - 1 ≤ D.changeCount := by
  classical
  -- Split `Fin (K * d₀) → ZMod 2` into `K` blocks of `Fin d₀ → ZMod 2`
  let slice (u : Fin (K * d₀) → ZMod 2) (t : Fin K) : Fin d₀ → ZMod 2 :=
    fun r => u ⟨t.val * d₀ + r.val, by nlinarith [t.isLt, r.isLt]⟩
  let φ (u : Fin (K * d₀) → ZMod 2) : Fin (K * m) → Bool :=
    fun idx =>
      if hm : 0 < m then
        let t : Fin K := ⟨idx.val / m, (Nat.div_lt_iff_lt_mul hm).mpr idx.isLt⟩
        let j : Fin m := ⟨idx.val % m, Nat.mod_lt _ hm⟩
        φ₀ (slice u t) j
      else false
  have hAff : ∀ idx : Fin (K * m), IsAffineOn ⊤ 0 (fun u => b2z (φ u idx)) := by
    intro idx
    by_cases hm : 0 < m
    · let t : Fin K := ⟨idx.val / m, (Nat.div_lt_iff_lt_mul hm).mpr idx.isLt⟩
      let j : Fin m := ⟨idx.val % m, Nat.mod_lt _ hm⟩
      rcases hAff₀ j with ⟨c0, lin0, hEq0⟩
      let projSlice : (Fin (K * d₀) → ZMod 2) →ₗ[ZMod 2] (Fin d₀ → ZMod 2) :=
        LinearMap.pi fun r => LinearMap.proj ⟨t.val * d₀ + r.val, by nlinarith [t.isLt, r.isLt]⟩
      refine ⟨c0, lin0.comp projSlice, fun u _ => ?_⟩
      simp only [zero_add, φ, hm, ↓reduceDIte, LinearMap.comp_apply]
      have h0 := hEq0 (slice u t) trivial
      rw [zero_add] at h0
      exact h0
    · have hConst : (fun u => b2z (φ u idx)) = (fun _ => b2z false) := by
        funext u; simp [φ, hm]
      rw [hConst]
      exact isAffineOn_const ⊤ 0 (b2z false)
  apply odd_cube_changeCount_ge hKd D φ hAff
  simp_rw [hSwitch]
  -- Convert boolean conjunction across `t : Fin K` into product in `ZMod 2`
  have hProdVal : ∀ u : Fin (K * d₀) → ZMod 2,
      b2z (decide (∀ t : Fin K, B (fun j : Fin m => φ u ⟨t.val * m + j.val, by
        nlinarith [t.isLt, j.isLt]⟩))) =
      ∏ t : Fin K, b2z (B (φ₀ (slice u t))) := by
    intro u
    have hInner : ∀ t : Fin K,
        (fun j : Fin m => φ u ⟨t.val * m + j.val, by nlinarith [t.isLt, j.isLt]⟩) =
        φ₀ (slice u t) := by
      intro t
      funext j
      have hm : 0 < m := Nat.zero_lt_of_lt j.isLt
      simp only [φ, hm, ↓reduceDIte]
      have hDiv : (t.val * m + j.val) / m = t.val := by
        rw [Nat.mul_comm t.val m, Nat.mul_add_div hm, Nat.div_eq_of_lt j.isLt, add_zero]
      have hMod : (t.val * m + j.val) % m = j.val := by
        rw [Nat.mul_comm t.val m, Nat.mul_add_mod, Nat.mod_eq_of_lt j.isLt]
      congr 1
      · ext r; simp [slice, hDiv]
      · ext; exact hMod
    simp_rw [hInner]
    by_cases hAll : ∀ t : Fin K, B (φ₀ (slice u t)) = true
    · simp only [decide_eq_true hAll, b2z, ↓reduceIte]
      symm; apply Finset.prod_eq_one
      intro t _; simp [hAll t]
    · simp only [decide_eq_false hAll, b2z, Bool.false_eq_true, ↓reduceIte]
      push Not at hAll
      obtain ⟨t0, ht0⟩ := hAll
      symm; apply Finset.prod_eq_zero (Finset.mem_univ t0)
      have hbf : B (φ₀ (slice u t0)) = false := Bool.eq_false_iff.mpr ht0
      simp [hbf]
  simp_rw [hProdVal]
  -- Factor `∑_{u : Fin (K * d₀) → ZMod 2} ∏_{t : Fin K} g(slice u t) = (∑_z g z)^K = 1^K = 1`
  let ev : (Fin (K * d₀) → ZMod 2) ≃ (Fin K → Fin d₀ → ZMod 2) :=
    { toFun := slice
      invFun := fun f idx =>
        if hd0 : 0 < d₀ then
          f ⟨idx.val / d₀, (Nat.div_lt_iff_lt_mul hd0).mpr idx.isLt⟩
            ⟨idx.val % d₀, Nat.mod_lt _ hd0⟩
        else 0
      left_inv := fun u => by
        funext idx
        have hd0 : 0 < d₀ := by
          by_contra h0; push Not at h0
          have : d₀ = 0 := Nat.le_zero.mp h0
          subst this; simp at hKd
        simp only [hd0, ↓reduceDIte, slice]
        congr 1; ext
        have := Nat.div_add_mod idx.val d₀
        linarith
      right_inv := fun f => by
        funext t r
        have hd0 : 0 < d₀ := Nat.zero_lt_of_lt r.isLt
        simp only [slice, hd0, ↓reduceDIte]
        have hDiv : (t.val * d₀ + r.val) / d₀ = t.val := by
          rw [Nat.mul_comm t.val d₀, Nat.mul_add_div hd0, Nat.div_eq_of_lt r.isLt, add_zero]
        have hMod : (t.val * d₀ + r.val) % d₀ = r.val := by
          rw [Nat.mul_comm t.val d₀, Nat.mul_add_mod, Nat.mod_eq_of_lt r.isLt]
        congr 1
        · ext; exact hDiv
        · ext; exact hMod }
  refine (Fintype.sum_equiv ev
    (fun x => ∏ t : Fin K, b2z (B (φ₀ (slice x t))))
    (fun f => ∏ t : Fin K, b2z (B (φ₀ (f t))))
    (fun _ => rfl)).trans ?_
  rw [← Fintype.prod_sum (fun (_t : Fin K) (z : Fin d₀ → ZMod 2) => b2z (B (φ₀ z)))]
  apply Finset.prod_eq_one
  intro _ _; exact hOdd₀

/-! ## 4. Cross-cut wire-budget lower bound and join to `CutBits` -/

/-- If evaluation across a cut `(Fin nL) × R` factors through `b` shared wires
`cutWires : (Fin nL → Bool) → (Fin b → Bool)`, any finite set of left inputs pairwise separated by
right continuations in `R` has cardinality at most `2 ^ b`. -/
theorem cut_wires_card_le {nL b : ℕ} {R : Type*}
    (f : (Fin nL → Bool) → R → Bool)
    (cutWires : (Fin nL → Bool) → (Fin b → Bool))
    (combine : (Fin b → Bool) → R → Bool)
    (hFactor : ∀ xL xR, f xL xR = combine (cutWires xL) xR)
    (A : Finset (Fin nL → Bool))
    (hSep : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ∃ xR, f x xR ≠ f y xR) :
    A.card ≤ 2 ^ b := by
  have hInj : Set.InjOn cutWires A := by
    intro x hx y hy hEq
    by_contra hNe
    obtain ⟨xR, hDiff⟩ := hSep x hx y hy hNe
    apply hDiff
    rw [hFactor x xR, hFactor y xR, hEq]
  have hCard := Finset.card_le_card_of_injOn cutWires (fun _ _ => Finset.mem_univ _) hInj
  simpa [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] using hCard

/-- **Matching Cut-Rank Wire Lower Bound (joined to `CutBits.bits_eq`):** When `r` independent
crossing bit-checks `xL i` (`i : Fin r`) can each be queried from the right side across a cut (whose
quantum Bell-pair saturation in `CutBits.bits_eq` carries `r` bits = `r * log 2` nats), any circuit
factoring across the cut through `b` shared wires satisfies `r ≤ b` (and `r` bits ≤ `b` bits). -/
theorem matching_cut_wires_ge {r b : ℕ}
    (cutWires : (Fin r → Bool) → (Fin b → Bool))
    (combine : (Fin b → Bool) → Fin r → Bool)
    (hRead : ∀ (xL : Fin r → Bool) (i : Fin r), combine (cutWires xL) i = xL i) :
    r ≤ b ∧
      ((CutBits.sideA r).card : ℤ) -
        finrank (ZMod 2)
          (CutBits.pairs r ⊓ AreaLawN.U (r + r) (CutBits.sideA r) :
            Submodule (ZMod 2) (AreaLawN.V (r + r))) = r := by
  refine ⟨?_, CutBits.bits_eq r⟩
  have hBound := cut_wires_card_le
    (f := fun xL i => xL i) (cutWires := cutWires) (combine := combine)
    (hFactor := fun xL i => (hRead xL i).symm)
    (A := Finset.univ)
    (hSep := fun x _ y _ hNe => by
      by_contra hAll
      push Not at hAll
      exact hNe (funext hAll))
  simp only [Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] at hBound
  exact (Nat.pow_le_pow_iff_right (by omega : 1 < 2)).mp hBound

/-! ## 5. Non-relativizing polynomial `(other, change)` circuit class and asymptotic escape -/

/-- Variable-length binary instance `(N, x)` with `N` input wires. -/
abbrev CodedInput := Σ N : ℕ, Fin N → Bool

/-- Predicate on variable-length binary instances computable by a family of `(other, change)`
circuits of gate count at most `C₀ * (N + 1) ^ k`. -/
def PolySignClass : Set (CodedInput → Bool) :=
  {q | ∃ k C₀ : ℕ, ∀ N : ℕ, ∃ D : Decider N,
    D.gateCount ≤ C₀ * (N + 1) ^ k ∧ ∀ x : Fin N → Bool, D.eval x = q ⟨N, x⟩}

theorem polySignClass_const (b : Bool) : (fun _ : CodedInput => b) ∈ PolySignClass :=
  ⟨0, 0, fun N => ⟨⟨N, .nil N, .inl b⟩, by simp [Decider.gateCount, Prog.gateCount], fun _ => rfl⟩⟩

theorem polySignClass_other {p q : CodedInput → Bool}
    (hp : p ∈ PolySignClass) (hq : q ∈ PolySignClass) :
    (fun z => otherOp (p z) (q z)) ∈ PolySignClass := by
  rcases hp with ⟨kp, Cp, hDp⟩
  rcases hq with ⟨kq, Cq, hDq⟩
  refine ⟨max kp kq, Cp + Cq + 3, fun N => ?_⟩
  obtain ⟨Dp, hGp, hEp⟩ := hDp N
  obtain ⟨Dq, hGq, hEq⟩ := hDq N
  let ⟨⟨Mp, Pp, wp⟩, hWpGate, hWp⟩ := Dp.toWire
  let ⟨⟨Mq, Pq, wq⟩, hWqGate, hWq⟩ := Dq.toWire
  let emb : Fin N → Fin Mp := fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt Pp.le⟩
  let ⟨⟨L, Qq, mq⟩, hQqGate, hQq⟩ := Pq.embed emb
  let wp' : Fin L := ⟨wp.val, Nat.lt_of_lt_of_le wp.isLt Qq.le⟩
  let wq' : Fin L := mq wq
  let full : Prog N (L + 1) := (Pp.trans Qq).trans (.cons (.other wp' wq') (.nil (L + 1)))
  refine ⟨⟨L + 1, full, .inr (Fin.last L)⟩, ?_, fun x => ?_⟩
  · have hkp : Cp * (N + 1) ^ kp ≤ Cp * (N + 1) ^ max kp kq :=
      Nat.mul_le_mul_left Cp (Nat.pow_le_pow_right (by omega) (le_max_left _ _))
    have hkq : Cq * (N + 1) ^ kq ≤ Cq * (N + 1) ^ max kp kq :=
      Nat.mul_le_mul_left Cq (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
    have h1 : 1 ≤ (N + 1) ^ max kp kq := Nat.one_le_pow _ _ (by omega)
    have hExp : (Cp + Cq + 3) * (N + 1) ^ max kp kq =
        Cp * (N + 1) ^ max kp kq + Cq * (N + 1) ^ max kp kq + 3 * (N + 1) ^ max kp kq := by ring
    change Pp.gateCount ≤ Dp.gateCount + 1 at hWpGate
    change Pq.gateCount ≤ Dq.gateCount + 1 at hWqGate
    change Qq.gateCount = Pq.gateCount at hQqGate
    simp only [Decider.gateCount, full, Prog.gateCount_trans, Prog.gateCount] at hGp hGq hWpGate hWqGate ⊢
    omega
  · simp only [Decider.eval, full, evalProg_trans, evalProg, evalGate, snocWire_last]
    have hpVal : evalProg Qq (evalProg Pp x) wp' = p ⟨N, x⟩ := by
      rw [evalProg_prefix Qq (evalProg Pp x) wp, hWp x, hEp x]
    have hqVal : evalProg Qq (evalProg Pp x) wq' = q ⟨N, x⟩ := by
      have hComp : (evalProg Pp x) ∘ emb = x := funext fun i => evalProg_prefix Pp x i
      rw [hQq (evalProg Pp x) wq, hComp, hWq x, hEq x]
    rw [hpVal, hqVal]

theorem polySignClass_change {p q : CodedInput → Bool}
    (hp : p ∈ PolySignClass) (hq : q ∈ PolySignClass) :
    (fun z => changeOp (p z) (q z)) ∈ PolySignClass := by
  rcases hp with ⟨kp, Cp, hDp⟩
  rcases hq with ⟨kq, Cq, hDq⟩
  refine ⟨max kp kq, Cp + Cq + 3, fun N => ?_⟩
  obtain ⟨Dp, hGp, hEp⟩ := hDp N
  obtain ⟨Dq, hGq, hEq⟩ := hDq N
  let ⟨⟨Mp, Pp, wp⟩, hWpGate, hWp⟩ := Dp.toWire
  let ⟨⟨Mq, Pq, wq⟩, hWqGate, hWq⟩ := Dq.toWire
  let emb : Fin N → Fin Mp := fun i => ⟨i.val, Nat.lt_of_lt_of_le i.isLt Pp.le⟩
  let ⟨⟨L, Qq, mq⟩, hQqGate, hQq⟩ := Pq.embed emb
  let wp' : Fin L := ⟨wp.val, Nat.lt_of_lt_of_le wp.isLt Qq.le⟩
  let wq' : Fin L := mq wq
  let full : Prog N (L + 1) := (Pp.trans Qq).trans (.cons (.change wp' wq') (.nil (L + 1)))
  refine ⟨⟨L + 1, full, .inr (Fin.last L)⟩, ?_, fun x => ?_⟩
  · have hkp : Cp * (N + 1) ^ kp ≤ Cp * (N + 1) ^ max kp kq :=
      Nat.mul_le_mul_left Cp (Nat.pow_le_pow_right (by omega) (le_max_left _ _))
    have hkq : Cq * (N + 1) ^ kq ≤ Cq * (N + 1) ^ max kp kq :=
      Nat.mul_le_mul_left Cq (Nat.pow_le_pow_right (by omega) (le_max_right _ _))
    have h1 : 1 ≤ (N + 1) ^ max kp kq := Nat.one_le_pow _ _ (by omega)
    have hExp : (Cp + Cq + 3) * (N + 1) ^ max kp kq =
        Cp * (N + 1) ^ max kp kq + Cq * (N + 1) ^ max kp kq + 3 * (N + 1) ^ max kp kq := by ring
    change Pp.gateCount ≤ Dp.gateCount + 1 at hWpGate
    change Pq.gateCount ≤ Dq.gateCount + 1 at hWqGate
    change Qq.gateCount = Pq.gateCount at hQqGate
    simp only [Decider.gateCount, full, Prog.gateCount_trans, Prog.gateCount] at hGp hGq hWpGate hWqGate ⊢
    omega
  · simp only [Decider.eval, full, evalProg_trans, evalProg, evalGate, snocWire_last]
    have hpVal : evalProg Qq (evalProg Pp x) wp' = p ⟨N, x⟩ := by
      rw [evalProg_prefix Qq (evalProg Pp x) wp, hWp x, hEp x]
    have hqVal : evalProg Qq (evalProg Pp x) wq' = q ⟨N, x⟩ := by
      have hComp : (evalProg Pp x) ∘ emb = x := funext fun i => evalProg_prefix Pp x i
      rw [hQq (evalProg Pp x) wq, hComp, hWq x, hEq x]
    rw [hpVal, hqVal]

/-- Eventual agreement of a circuit predicate `q` along a pair sequence `d`. -/
def EventualAgree (q : CodedInput → Bool) (d : ℕ → CodedInput × CodedInput) : Prop :=
  ∃ M : ℕ, ∀ m ≥ M, q (d m).1 = q (d m).2

/-- A finite panel `L` of circuit predicates determines `b` when agreement on `L` forces agreement
on `b`. -/
def PanelDetermines (L : List (CodedInput → Bool)) (b : CodedInput → Bool) : Prop :=
  ∀ x y : CodedInput, (∀ q ∈ L, q x = q y) → b x = b y

/-- By Boolean closure of `PolySignClass` (`otherOp`, `changeOp`, constants), any `b` determined by
a finite panel `L` of members of `PolySignClass` is itself in `PolySignClass`. -/
theorem mem_polySignClass_of_panelDetermines :
    ∀ (L : List (CodedInput → Bool)) (_hL : ∀ q ∈ L, q ∈ PolySignClass)
      (b : CodedInput → Bool) (P : CodedInput → Prop)
      (_hDet : ∀ x y, P x → P y → (∀ q ∈ L, q x = q y) → b x = b y),
      ∃ g ∈ PolySignClass, ∀ x, P x → g x = b x
  | [], _, b, P, hDet => by
      classical
      by_cases hEx : ∃ x, P x
      · obtain ⟨x0, hx0⟩ := hEx
        refine ⟨fun _ => b x0, polySignClass_const (b x0), fun y hy => ?_⟩
        exact hDet x0 y hx0 hy (by simp)
      · refine ⟨fun _ => false, polySignClass_const false, fun x hx => False.elim (hEx ⟨x, hx⟩)⟩
  | q :: rest, hL, b, P, hDet => by
      have hq : q ∈ PolySignClass := hL q (List.mem_cons_self ..)
      have hRest : ∀ r ∈ rest, r ∈ PolySignClass :=
        fun r hr => hL r (List.mem_cons_of_mem _ hr)
      obtain ⟨gT, hgT, hEqT⟩ := mem_polySignClass_of_panelDetermines rest hRest b
        (fun x => P x ∧ q x = true) (fun x y hx hy hAgr =>
          hDet x y hx.1 hy.1 fun r hr => by
            rcases List.mem_cons.mp hr with rfl | hMem
            · exact hx.2.trans hy.2.symm
            · exact hAgr r hMem)
      obtain ⟨gF, hgF, hEqF⟩ := mem_polySignClass_of_panelDetermines rest hRest b
        (fun x => P x ∧ q x = false) (fun x y hx hy hAgr =>
          hDet x y hx.1 hy.1 fun r hr => by
            rcases List.mem_cons.mp hr with rfl | hMem
            · exact hx.2.trans hy.2.symm
            · exact hAgr r hMem)
      -- Mux `gF ⊕ (q ∧ (gT ⊕ gF))` in `PolySignClass`
      let mux : CodedInput → Bool :=
        fun z => otherOp (gF z) (changeOp (q z) (otherOp (gT z) (gF z)))
      have hMuxMem : mux ∈ PolySignClass :=
        polySignClass_other hgF (polySignClass_change hq (polySignClass_other hgT hgF))
      refine ⟨mux, hMuxMem, fun x hx => ?_⟩
      cases hqx : q x
      · have h0 := hEqF x ⟨hx, hqx⟩
        simp [mux, hqx, h0, otherOp, changeOp]
      · have h1 := hEqT x ⟨hx, hqx⟩
        cases hgFx : gF x <;> cases hb : b x <;>
          simp [mux, hqx, h1, hgFx, hb, otherOp, changeOp] at h1 ⊢

/-- **Non-Relativizing Circuit-Panel Escape (joined to `OneBitBarrier.same_bit` and `OneBit`):**
For any prefix schedule `panel : ℕ → List (CodedInput → Bool)` of `PolySignClass` circuits that
eventually includes every `q ∈ PolySignClass`, a target predicate `b` lies outside `PolySignClass`
if and only if there is a pair sequence `d` in the eventual-agreement annihilator of `PolySignClass`
with `b (d m).1 ≠ b (d m).2` at every stage `m` — retaining the exact one-bit fair binary entropy
`log 2` nats (`OneBitBarrier.same_bit`, collision `1/2` of `Bridges.Information.OneBit`). -/
theorem poly_circuit_escape
    (panel : ℕ → List (CodedInput → Bool))
    (hSub : ∀ m q, q ∈ panel m → q ∈ PolySignClass)
    (hExh : ∀ q ∈ PolySignClass, ∃ M, ∀ m ≥ M, q ∈ panel m)
    (b : CodedInput → Bool) :
    (b ∉ PolySignClass ↔
      ∃ d : ℕ → CodedInput × CodedInput,
        (∀ q ∈ PolySignClass, EventualAgree q d) ∧
        (∀ m : ℕ, b (d m).1 ≠ b (d m).2)) ∧
      Shannon.ent ![(1 : ℝ) / 2, 1 / 2] = Real.log 2 := by
  refine ⟨⟨?_, ?_⟩, OneBitBarrier.same_bit.1⟩
  · intro hbNot
    classical
    have hCollision : ∀ m : ℕ, ∃ p : CodedInput × CodedInput,
        (∀ q ∈ panel m, q p.1 = q p.2) ∧ b p.1 ≠ b p.2 := by
      intro m
      by_contra hNo
      push Not at hNo
      obtain ⟨g, hgMem, hgEq⟩ := mem_polySignClass_of_panelDetermines (panel m) (hSub m) b
        (fun _ => True) (fun x y _ _ hAgr => hNo (x, y) hAgr)
      have hEq : g = b := funext fun x => hgEq x trivial
      exact hbNot (hEq ▸ hgMem)
    choose d hd using hCollision
    refine ⟨d, fun q hq => ?_, fun m => (hd m).2⟩
    obtain ⟨M, hM⟩ := hExh q hq
    exact ⟨M, fun m hm => (hd m).1 q (hM m hm)⟩
  · rintro ⟨d, hAnn, hDiff⟩ hbMem
    obtain ⟨M, hM⟩ := hAnn b hbMem
    exact hDiff M (hM M le_rfl)

/-! ## 6. Four-relaxation exact-cover blindness (ℚ, ℤ, `ZMod 2`, and pairwise marginals) -/

/-- A transversal of a finite abelian group addition table forces the sum of all group elements
to vanish. -/
theorem abelian_transversal_sum_zero {G : Type*} [Fintype G] [AddCommGroup G] (p q : G ≃ G)
    (h : ∀ a, a + p a = q a) : (∑ a : G, a) = 0 := by
  classical
  have hp : (∑ a : G, p a) = ∑ a : G, a := p.sum_comp id
  have hq : (∑ a : G, q a) = ∑ a : G, a := q.sum_comp id
  have hBal : (∑ a : G, a) + (∑ a : G, a) = ∑ a : G, a := calc
    _ = (∑ a : G, a) + (∑ a : G, p a) := by rw [hp]
    _ = ∑ a : G, (a + p a) := Finset.sum_add_distrib.symm
    _ = ∑ a : G, q a := Finset.sum_congr rfl fun a _ => h a
    _ = _ := hq
  apply add_right_cancel (b := ∑ a : G, a)
  simpa only [zero_add] using hBal

abbrev Label4 := Fin 4
abbrev Table4 := Label4 → Label4 → Label4

/-- Cyclic `ℤ/4` addition table. -/
def cyclicTable : Table4 := (· + ·)

/-- Klein four-group `(ℤ/2)²` XOR table. -/
def kleinTable : Table4 := fun a b => ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩

def Distinct4 (a b c d : Label4) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def HasTransversal (t : Table4) (a b c d : Label4) : Prop :=
  Distinct4 a b c d ∧ Distinct4 (t 0 a) (t 1 b) (t 2 c) (t 3 d)

def PairComplete (t : Table4) : Prop :=
  (∀ a z : Label4, (Finset.univ.filter fun b => t a b = z).card = 1) ∧
  (∀ b z : Label4, (Finset.univ.filter fun a => t a b = z).card = 1)

theorem same_pair_marginals : PairComplete cyclicTable ∧ PairComplete kleinTable := by
  unfold PairComplete cyclicTable kleinTable
  decide

theorem opposite_cover_answers :
    (¬ ∃ a b c d : Label4, HasTransversal cyclicTable a b c d) ∧
      HasTransversal kleinTable 0 2 3 1 := by
  unfold HasTransversal Distinct4 cyclicTable kleinTable
  decide

/-- 12-row three-axis exact-cover obstruction over `Fin 4`. -/
def latticeRows : Fin 12 → Fin 3 → Label4 :=
  ![![0, 0, 2], ![0, 1, 1], ![0, 0, 0],
    ![1, 2, 3], ![1, 1, 1], ![1, 3, 0],
    ![2, 3, 1], ![2, 0, 3], ![2, 2, 2],
    ![3, 3, 2], ![3, 2, 0], ![3, 1, 3]]

def signedWeight : Fin 12 → ℤ :=
  ![1, 1, -1, 0, 0, 1, 0, 1, 0, 0, 1, 0]

def parityWeight : Fin 12 → ZMod 2 :=
  ![1, 1, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0]

/-- **1. Exact rational LP cover in `[0, 1]¹²`:** uniform weight `1/3` gives exact marginal `1` on
every `(axis, label)`. -/
theorem regular_fractional_cover (axis : Fin 3) (label : Label4) :
    (∑ row : Fin 12, if latticeRows row axis = label then (1 / 3 : ℚ) else 0) = 1 := by
  have hCard : (Finset.univ.filter fun row : Fin 12 => latticeRows row axis = label).card = 3 := by
    revert axis label; decide
  rw [← Finset.sum_filter, Finset.sum_const, hCard]
  norm_num

/-- **2. Exact signed-integer cover over `ℤ`:** `signedWeight` gives exact marginal `1` on every
`(axis, label)`. -/
theorem signed_exact_margins :
    ∀ (axis : Fin 3) (label : Label4),
      (∑ row : Fin 12, if latticeRows row axis = label then signedWeight row else 0) = 1 := by
  decide

/-- **3. Exact mod-2 parity cover over `ZMod 2` (`other`-only blindness):** `parityWeight` satisfies
every mod-2 marginal equation `= 1 ∈ ZMod 2`. -/
theorem mod2_parity_margins :
    ∀ (axis : Fin 3) (label : Label4),
      (∑ row : Fin 12, if latticeRows row axis = label then parityWeight row else 0) = 1 := by
  decide

def pickSlot (row : Label4) (slot : Fin 3) : Fin 3 → Label4 :=
  latticeRows ⟨3 * row.val + slot.val, by omega⟩

/-- **4. Binary `{0, 1}` exact cover is unsatisfiable:** choosing one slot per row can never cover
axes `1` and `2` simultaneously. -/
theorem no_binary_cover :
    ¬ ∃ a b c d : Fin 3,
      Distinct4 (pickSlot 0 a 1) (pickSlot 1 b 1) (pickSlot 2 c 1) (pickSlot 3 d 1) ∧
        Distinct4 (pickSlot 0 a 2) (pickSlot 1 b 2) (pickSlot 2 c 2) (pickSlot 3 d 2) := by
  unfold Distinct4 pickSlot latticeRows
  decide

end ObeliskV6.Analysis.Information.SignCircuitCut
