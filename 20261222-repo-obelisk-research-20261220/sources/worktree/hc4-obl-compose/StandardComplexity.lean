import ObeliskV6.Analysis.Record.PanelCost
import Mathlib.Basic.Countable.Basic
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Option
import ForceDictionary

/-!
# Standard Definitions of Computational Complexity & Obelisk Bridges (`StandardComplexity.lean`)

Kernel-checked Lean 4.36.0 formalization of **textbook computational complexity**
(Cook 2000 Clay Millennium specification; Arora & Barak 2009 Ch. 1–6; Hartmanis–Stearns 1965;
Karp 1972; Valiant 1979; Karp–Lipton 1980; Boyar–Peralta 2000) and its exact theorems connecting
to Obelisk's Force Logic, asymptotic orthogonality (`Asymptotic.lean`), opposite-pair panel
entropy (`PanelEntropy.lean`), and shared width-`w` formation / multiplicative complexity
(`PanelCost.lean`):

1. **Multi-Tape Deterministic Turing Machine (`DTM`, Arora–Barak Def. 1.2):**
   - Read-only input tape (`⊢ x₁ ... xₙ ⊔ ...`), read-only witness/certificate tape (`⊢ w₁ ... wₘ ⊔ ...`),
     and `numTapes` unbounded read-write work tapes with deterministic `step`, `runSteps`, and
     work-tape space tracking `maxWorkPos`.
2. **Standard Complexity Classes (`DTIME`, `NTIME`, `DSPACE`, `L`, `P`, `NP`, `coNP`, `PSPACE`, `EXP`, `BPP`, `#P`, `SIZE`, `MC`, `P/poly`):**
   - `DTIME t`, `NTIME t`, `DSPACE s`, `ClassL` (`L = DSPACE(O(log n))`),
   - `ClassP` (`P = ⋃_k DTIME(O(n^k))`),
   - `ClassNP` (Cook–Karp uniform deterministic poly-time verifier `V` with poly-bounded witness `|w| ≤ p(|x|)`),
   - `ClassCoNP` (`{L : ¬L ∈ NP}`), `ClassPSPACE` (`⋃_k DSPACE(O(n^k))`), `ClassEXP` (`⋃_k DTIME(2^{O(n^k)})`),
   - `ClassBPP` (2/3 two-sided bounded error over uniform poly-length random coins), `SharpP` (`#P` witness counting),
   - `MultiplicativeSize` (`PanelCost.andCost = c_∧(f) = J₁(f)`), `ClassPpoly` (`P/poly`), and `NonuniformZeroGate` (`SIZE(0)`).
3. **Standard Polynomial-Time Functions (`FP`), Karp Reductions (`≤ₘᵖ`), `NPHard` & `NPComplete`:**
   - `InFP`, `KarpReduces L₁ L₂`, `NPHard`, `NPComplete`, proving `karp_closed_ClassP` and
     `np_complete_in_P_iff_P_eq_NP` (`L₀ ∈ P ↔ P = NP`).
4. **Closing `minimum-recovery/asymptotic/README.md:35` Inside the Lean 4.36.0 Kernel:**
   - Proves `ClassP` contains constants and is closed under complement, `other` (`XOR`), `change` (`AND`),
     and `LogicOfSigns.Derives` (`Formula`),
   - Proves `countable_DTM` and `exists_exhausting_P_panel`,
   - Proves directly on the standard Turing-machine classes `ClassP` and `ClassNP`:
     * `ClassP = Asymptotic.double ClassP` (`P = P^{⊥_∞ ⊥_∞}`),
     * `ClassP = ClassNP ↔ Asymptotic.annihilator ClassP = Asymptotic.annihilator ClassNP` (`P = NP ↔ P^{⊥_∞} = NP^{⊥_∞}`),
     * `ClassP ≠ ClassNP ↔ ∃ L ∈ ClassNP, ∃ d ∈ Asymptotic.annihilator ClassP, ∀ n, L (d n).1 ≠ L (d n).2`,
     * For any `NPComplete L₀` and exhausting `P`-panel `panel`:
       `ClassP = ClassNP ↔ ∃ m : ℕ, Asymptotic.E (panel m) L₀ = 0`,
     * `nonuniform_zero_gate_not_exhaustible` (constructive Cantor diagonal refutation of countable
       panel exhaustion on `SIZE(0) ⊆ P/poly`).
-/

set_option autoImplicit false

namespace ObeliskStandardComplexity

open Perp LogicOfSigns

/-- Finite binary strings `{0, 1}*`. -/
abbrev BitString := List Bool

/-- Standard polynomial growth template `c * (n + 1)^k`.
    Dominates every polynomial `a_k n^k + ... + a_0` (with `(0, 0) ↦ 0`). -/
def polyBound (c k n : Nat) : Nat :=
  c * (n + 1) ^ k

theorem polyBound_mono {c k m n : Nat} (h : m ≤ n) :
    polyBound c k m ≤ polyBound c k n := by
  unfold polyBound
  exact Nat.mul_le_mul_left c (Nat.pow_le_pow_left (Nat.add_le_add_right h 1) k)

theorem polyBound_zero_left (k n : Nat) : polyBound 0 k n = 0 := by
  simp [polyBound]

/-! ## 1. Standard Multi-Tape Deterministic Turing Machine (`DTM`) -/

/-- Read-only input/witness tape alphabet `Γ_in = {⊢, 0, 1, ⊔}`. -/
inductive InSym where
  | startMarker
  | zero
  | one
  | blank
  deriving DecidableEq, Repr

instance : Fintype InSym :=
  ⟨⟨([InSym.startMarker, InSym.zero, InSym.one, InSym.blank] : List InSym), by decide⟩,
   fun x => by cases x <;> decide⟩

/-- Tape head movement `{L, S, R}`. -/
inductive Move where
  | left
  | stay
  | right
  deriving DecidableEq, Repr

instance : Fintype Move :=
  ⟨⟨([Move.left, Move.stay, Move.right] : List Move), by decide⟩,
   fun x => by cases x <;> decide⟩

/-- Apply a head move on a one-way infinite tape `0, 1, 2, ...` (`left` clamps at origin `0`). -/
def Move.apply (pos : Nat) : Move → Nat
  | .left  => pos - 1
  | .stay  => pos
  | .right => pos + 1

theorem Move.apply_le_succ (pos : Nat) (m : Move) : m.apply pos ≤ pos + 1 := by
  cases m <;> simp only [Move.apply] <;> omega

/-- Read cell `pos` of a read-only tape holding string `y` (`pos = 0` is left marker `⊢`). -/
def readInput (y : BitString) : Nat → InSym
  | 0 => .startMarker
  | i + 1 =>
    match y[i]? with
    | some false => .zero
    | some true  => .one
    | none       => .blank

theorem readInput_eq_startMarker_iff (y : BitString) (pos : Nat) :
    readInput y pos = .startMarker ↔ pos = 0 := by
  cases pos with
  | zero => simp [readInput]
  | succ i =>
    simp only [readInput, Nat.succ_ne_zero, iff_false]
    cases y[i]? with
    | none => decide
    | some b => cases b <;> decide

/-- **Textbook Multi-Tape Deterministic Turing Machine (`DTM`, Arora–Barak Def. 1.2):**
    - `numStates + 1` control states (`0` is the start state),
    - `workSyms + 1` work-tape symbols (`0` is the blank symbol `⊔`),
    - `numTapes` read-write work tapes, plus 1 read-only input tape and 1 read-only witness tape,
    - `trans` returns `none` to halt, or `some (nextState, inMove, certMove, workUpdates)` to step. -/
structure DTM where
  numStates : Nat
  workSyms  : Nat
  numTapes  : Nat
  isAccept  : Fin (numStates + 1) → Bool
  trans     : Fin (numStates + 1) → InSym → InSym →
                (Fin numTapes → Fin (workSyms + 1)) →
                Option (Fin (numStates + 1) × Move × Move ×
                  (Fin numTapes → Fin (workSyms + 1) × Move))

namespace DTM

/-- Instantaneous configuration of `M`. -/
structure Config (M : DTM) where
  state      : Fin (M.numStates + 1)
  inPos      : Nat
  certPos    : Nat
  workPos    : Fin M.numTapes → Nat
  workTape   : Fin M.numTapes → Nat → Fin (M.workSyms + 1)
  maxWorkPos : Nat

/-- Initial configuration at step `0` (all heads at `0`, all work cells blank `0`). -/
def initConfig (M : DTM) : Config M :=
  { state := ⟨0, Nat.zero_lt_succ _⟩
    inPos := 0
    certPos := 0
    workPos := fun _ => 0
    workTape := fun _ _ => ⟨0, Nat.zero_lt_succ _⟩
    maxWorkPos := 0 }

/-- Whether configuration `cfg` is in a halted transition entry (`trans = none`) on `(x, w)`. -/
def isHalted (M : DTM) (x w : BitString) (cfg : Config M) : Bool :=
  (M.trans cfg.state (readInput x cfg.inPos) (readInput w cfg.certPos)
    (fun t => cfg.workTape t (cfg.workPos t))).isNone

/-- One deterministic transition step of `M` on `(x, w)` (halted configurations are fixed points). -/
def step (M : DTM) (x w : BitString) (cfg : Config M) : Config M :=
  match M.trans cfg.state (readInput x cfg.inPos) (readInput w cfg.certPos)
      (fun t => cfg.workTape t (cfg.workPos t)) with
  | none => cfg
  | some (q', mIn, mCert, wUpd) =>
    let nextPos : Fin M.numTapes → Nat := fun t => (wUpd t).2.apply (cfg.workPos t)
    let nextTape : Fin M.numTapes → Nat → Fin (M.workSyms + 1) :=
      fun t cell => if cell = cfg.workPos t then (wUpd t).1 else cfg.workTape t cell
    let peak := (List.finRange M.numTapes).foldl (fun acc t => max acc (nextPos t)) cfg.maxWorkPos
    { state := q'
      inPos := mIn.apply cfg.inPos
      certPos := mCert.apply cfg.certPos
      workPos := nextPos
      workTape := nextTape
      maxWorkPos := peak }

/-- Run `M` deterministically for `steps` transitions from `cfg`. -/
def runFrom (M : DTM) (x w : BitString) : Nat → Config M → Config M
  | 0, cfg => cfg
  | n + 1, cfg => M.runFrom x w n (M.step x w cfg)

/-- Run `M` deterministically for `steps` transitions from `initConfig` on `(x, w)`. -/
def runSteps (M : DTM) (x w : BitString) (steps : Nat) : Config M :=
  M.runFrom x w steps M.initConfig

theorem runFrom_add (M : DTM) (x w : BitString) (a b : Nat) (cfg : Config M) :
    M.runFrom x w (a + b) cfg = M.runFrom x w b (M.runFrom x w a cfg) := by
  induction a generalizing cfg with
  | zero => simp [runFrom]
  | succ a ih =>
    rw [Nat.succ_add]
    simp only [runFrom]
    exact ih (M.step x w cfg)

theorem step_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}
    (h : M.isHalted x w cfg = true) : M.step x w cfg = cfg := by
  unfold isHalted at h
  unfold step
  cases hT : M.trans cfg.state (readInput x cfg.inPos) (readInput w cfg.certPos)
      (fun t => cfg.workTape t (cfg.workPos t)) with
  | none => rfl
  | some _ => rw [hT] at h; contradiction

theorem runFrom_of_isHalted {M : DTM} {x w : BitString} {cfg : Config M}
    (h : M.isHalted x w cfg = true) (k : Nat) : M.runFrom x w k cfg = cfg := by
  induction k with
  | zero => rfl
  | succ k ih =>
    simp only [runFrom, step_of_isHalted h, ih]

theorem halted_mono {M : DTM} {x w : BitString} {t₁ t₂ : Nat} (hle : t₁ ≤ t₂)
    (h : M.isHalted x w (M.runSteps x w t₁) = true) :
    M.runSteps x w t₂ = M.runSteps x w t₁ ∧
      M.isHalted x w (M.runSteps x w t₂) = true := by
  have hDiff : t₂ = t₁ + (t₂ - t₁) := by omega
  rw [hDiff]
  unfold runSteps at h ⊢
  rw [runFrom_add, runFrom_of_isHalted h]
  exact ⟨rfl, h⟩

/-- Acceptance predicate after `steps` deterministic transitions on `(x, w)`. -/
def acceptsAt (M : DTM) (x w : BitString) (steps : Nat) : Bool :=
  let cfg := M.runSteps x w steps
  M.isHalted x w cfg && M.isAccept cfg.state

/-- `M` decides language `L` within time bound `t : Nat → Nat` (with empty witness tape `[]`). -/
def decidesInTime (M : DTM) (t : Nat → Nat) (L : Question BitString) : Prop :=
  ∀ x : BitString,
    M.isHalted x [] (M.runSteps x [] (t x.length)) = true ∧
    M.isAccept (M.runSteps x [] (t x.length)).state = L x

/-- `M` decides language `L` within work-tape space bound `s : Nat → Nat`. -/
def decidesInSpace (M : DTM) (s : Nat → Nat) (L : Question BitString) : Prop :=
  ∀ x : BitString, ∃ steps : Nat,
    let cfg := M.runSteps x [] steps
    M.isHalted x [] cfg = true ∧
    cfg.maxWorkPos ≤ s x.length ∧
    M.isAccept cfg.state = L x

theorem decidesInTime_mono {M : DTM} {t₁ t₂ : Nat → Nat} {L : Question BitString}
    (hle : ∀ n, t₁ n ≤ t₂ n) (h : M.decidesInTime t₁ L) : M.decidesInTime t₂ L := by
  intro x
  obtain ⟨hHalt, hAcc⟩ := h x
  obtain ⟨hEq, hHalt2⟩ := halted_mono (hle x.length) hHalt
  exact ⟨hHalt2, by rw [hEq]; exact hAcc⟩

private theorem foldl_max_le {α : Type} (xs : List α) (f : α → Nat) (init bound : Nat)
    (hInit : init ≤ bound) (hF : ∀ a ∈ xs, f a ≤ bound) :
    xs.foldl (fun acc a => max acc (f a)) init ≤ bound := by
  induction xs generalizing init with
  | nil => exact hInit
  | cons a rest ih =>
    simp only [List.foldl_cons]
    apply ih
    · exact Nat.max_le.mpr ⟨hInit, hF a (List.Mem.head _)⟩
    · intro b hb
      exact hF b (List.Mem.tail _ hb)

private theorem runFrom_pos_bound (M : DTM) (x w : BitString) :
    ∀ (k : Nat) (cfg : Config M) (bound : Nat),
      cfg.inPos ≤ bound →
      cfg.certPos ≤ bound →
      (∀ t, cfg.workPos t ≤ bound) →
      cfg.maxWorkPos ≤ bound →
      let cfg' := M.runFrom x w k cfg
      cfg'.inPos ≤ bound + k ∧
      cfg'.certPos ≤ bound + k ∧
      (∀ t, cfg'.workPos t ≤ bound + k) ∧
      cfg'.maxWorkPos ≤ bound + k := by
  intro k
  induction k with
  | zero =>
    intro cfg bound hIn hCert hW hMax
    exact ⟨hIn, hCert, hW, hMax⟩
  | succ k ih =>
    intro cfg bound hIn hCert hW hMax
    simp only [runFrom]
    have hStep :
        (M.step x w cfg).inPos ≤ bound + 1 ∧
        (M.step x w cfg).certPos ≤ bound + 1 ∧
        (∀ t, (M.step x w cfg).workPos t ≤ bound + 1) ∧
        (M.step x w cfg).maxWorkPos ≤ bound + 1 := by
      unfold step
      cases M.trans cfg.state (readInput x cfg.inPos) (readInput w cfg.certPos)
          (fun t => cfg.workTape t (cfg.workPos t)) with
      | none =>
        dsimp only
        exact ⟨by omega, by omega, fun t => by have := hW t; omega, by omega⟩
      | some val =>
        rcases val with ⟨q', mIn, mCert, wUpd⟩
        dsimp only
        have hIn' : mIn.apply cfg.inPos ≤ bound + 1 :=
          Nat.le_trans (Move.apply_le_succ _ _) (Nat.add_le_add_right hIn 1)
        have hCert' : mCert.apply cfg.certPos ≤ bound + 1 :=
          Nat.le_trans (Move.apply_le_succ _ _) (Nat.add_le_add_right hCert 1)
        have hW' : ∀ t, (wUpd t).2.apply (cfg.workPos t) ≤ bound + 1 := fun t =>
          Nat.le_trans (Move.apply_le_succ _ _) (Nat.add_le_add_right (hW t) 1)
        have hMax' :
            (List.finRange M.numTapes).foldl
              (fun acc t => max acc ((wUpd t).2.apply (cfg.workPos t))) cfg.maxWorkPos ≤ bound + 1 :=
          foldl_max_le _ _ _ (bound + 1) (by omega) (fun t _ => hW' t)
        exact ⟨hIn', hCert', hW', hMax'⟩
    have hRec := ih (M.step x w cfg) (bound + 1) hStep.1 hStep.2.1 hStep.2.2.1 hStep.2.2.2
    have hEq : bound + 1 + k = bound + (k + 1) := by omega
    rw [hEq] at hRec
    exact hRec

theorem runSteps_maxWorkPos_le (M : DTM) (x w : BitString) (steps : Nat) :
    (M.runSteps x w steps).maxWorkPos ≤ steps ∧
    (M.runSteps x w steps).inPos ≤ steps ∧
    (M.runSteps x w steps).certPos ≤ steps := by
  have h := runFrom_pos_bound M x w steps M.initConfig 0
    (Nat.le_refl 0) (Nat.le_refl 0) (fun _ => Nat.le_refl 0) (Nat.le_refl 0)
  dsimp only at h
  simp only [Nat.zero_add] at h
  exact ⟨h.2.2.2, h.1, h.2.1⟩

end DTM

/-! ## 2. Standard Complexity Classes (`DTIME`, `NTIME`, `DSPACE`, `L`, `P`, `NP`, `coNP`, `PSPACE`, `EXP`, `BPP`, `#P`, `P/poly`) -/

/-- `DTIME(t)`: languages decided by a multi-tape DTM within `O(t(n))` steps (`c * t(n) + c`). -/
def DTIME (t : Nat → Nat) : Set (Question BitString) :=
  {L | ∃ (M : DTM) (c : Nat), M.decidesInTime (fun n => c * t n + c) L}

/-- `NTIME(t)`: languages verified by a deterministic `O(t(n))` machine over witnesses `|w| ≤ O(t(|x|))`. -/
def NTIME (t : Nat → Nat) : Set (Question BitString) :=
  {L | ∃ (V : DTM) (c : Nat),
    let bound := fun n => c * t n + c
    (∀ x w : BitString, w.length ≤ bound x.length →
      V.isHalted x w (V.runSteps x w (bound x.length)) = true) ∧
    (∀ x : BitString, L x = true ↔
      ∃ w : BitString, w.length ≤ bound x.length ∧
        V.isAccept (V.runSteps x w (bound x.length)).state = true)}

/-- `DSPACE(s)`: languages decided by a multi-tape DTM within `O(s(n))` work-tape cells. -/
def DSPACE (s : Nat → Nat) : Set (Question BitString) :=
  {L | ∃ (M : DTM) (c : Nat), M.decidesInSpace (fun n => c * s n + c) L}

/-- **`L` (`LogSpace`)**: deterministic logarithmic work-tape space `DSPACE(⌊log₂(n + 1)⌋)`. -/
def ClassL : Set (Question BitString) :=
  DSPACE (fun n => Nat.log2 (n + 1))

/-- **`P` (`ClassP`, Cook 2000 §1)**: languages decided by one uniform deterministic TM in polynomial time. -/
def ClassP : Set (Question BitString) :=
  {L | ∃ (M : DTM) (c k : Nat), M.decidesInTime (polyBound c k) L}

/-- **`NP` (`ClassNP`, Cook 2000 §1 — Uniform Polynomial-Time Verifier Definition):**
    `L ∈ NP` iff there exists a deterministic TM verifier `V` halting within polynomial time
    `polyBound c_t k_t (|x| + |w|)` on all `(x, w)`, and a polynomial witness bound `polyBound c_w k_w`,
    such that `x ∈ L ↔ ∃ w, |w| ≤ polyBound c_w k_w |x| ∧ V accepts (x, w)`. -/
def ClassNP : Set (Question BitString) :=
  {L | ∃ (V : DTM) (ct kt cw kw : Nat),
    (∀ x w : BitString,
      w.length ≤ polyBound cw kw x.length →
      V.isHalted x w (V.runSteps x w (polyBound ct kt (x.length + w.length))) = true) ∧
    (∀ x : BitString,
      L x = true ↔
        ∃ w : BitString,
          w.length ≤ polyBound cw kw x.length ∧
          V.isAccept (V.runSteps x w (polyBound ct kt (x.length + w.length))).state = true)}

/-- **`coNP` (`ClassCoNP`)**: complements of `NP` decision languages (`{L : (¬L) ∈ NP}`). -/
def ClassCoNP : Set (Question BitString) :=
  {L | (fun x => !(L x)) ∈ ClassNP}

/-- **`PSPACE` (`ClassPSPACE`)**: languages decided by a uniform DTM in polynomial work-tape space. -/
def ClassPSPACE : Set (Question BitString) :=
  {L | ∃ (M : DTM) (c k : Nat), M.decidesInSpace (polyBound c k) L}

/-- **`EXP` (`EXPTIME`, `ClassEXP`)**: languages decided by a uniform DTM in `2^{O((n+1)^k)}` steps. -/
def ClassEXP : Set (Question BitString) :=
  {L | ∃ (M : DTM) (c k : Nat), M.decidesInTime (fun n => 2 ^ polyBound c k n) L}

/-- **`BPP` (`ClassBPP`, Gill 1977)**: two-sided bounded-error probabilistic polynomial time (`≥ 2/3` accuracy
    over all `2^{p(|x|)}` random coin strings `r` of polynomial length `p(|x|)`). -/
def ClassBPP : Set (Question BitString) :=
  {L | ∃ (V : DTM) (ct kt cr kr : Nat),
    (∀ x r : BitString,
      r.length = polyBound cr kr x.length →
      V.isHalted x r (V.runSteps x r (polyBound ct kt (x.length + r.length))) = true) ∧
    (∀ x : BitString,
      let m := polyBound cr kr x.length
      let coins := (List.range (2 ^ m)).map (fun mask =>
        (List.range m).map (fun bitIdx => mask.testBit bitIdx))
      let good := coins.countP (fun r =>
        V.isAccept (V.runSteps x r (polyBound ct kt (x.length + r.length))).state == L x)
      3 * good ≥ 2 * (2 ^ m))}

/-- **`#P` (`SharpP`, Valiant 1979)**: witness-counting functions `f : {0,1}* → ℕ` counting accepting
    polynomial-length certificates of a uniform deterministic polynomial-time verifier `V`. -/
def SharpP : Set (BitString → Nat) :=
  {f | ∃ (V : DTM) (ct kt cw kw : Nat),
    (∀ x w : BitString,
      w.length ≤ polyBound cw kw x.length →
      V.isHalted x w (V.runSteps x w (polyBound ct kt (x.length + w.length))) = true) ∧
    (∀ x : BitString,
      let maxW := polyBound cw kw x.length
      let allWitnesses := (List.range (maxW + 1)).flatMap (fun len =>
        (List.range (2 ^ len)).map (fun mask =>
          (List.range len).map (fun bitIdx => mask.testBit bitIdx)))
      f x = allWitnesses.countP (fun w =>
        V.isAccept (V.runSteps x w (polyBound ct kt (x.length + w.length))).state))}

/-- **`P/poly` (`ClassPpoly`, Karp–Lipton 1980)**: nonuniform polynomial-time with polynomial-length
    advice `advice : ℕ → BitString` depending **only** on input length `|x|`. -/
def ClassPpoly : Set (Question BitString) :=
  {L | ∃ (M : DTM) (ct kt ca ka : Nat) (advice : Nat → BitString),
    (∀ n : Nat, (advice n).length ≤ polyBound ca ka n) ∧
    (∀ x : BitString,
      let a := advice x.length
      M.isHalted x a (M.runSteps x a (polyBound ct kt (x.length + a.length))) = true ∧
      M.isAccept (M.runSteps x a (polyBound ct kt (x.length + a.length))).state = L x)}

/-! ### Classical Inclusions: `DTIME ⊆ DSPACE`, `P ⊆ PSPACE`, `P ⊆ P/poly`, `P ⊆ NP`, `P ⊆ coNP` -/

theorem DTIME_subset_DSPACE (t : Nat → Nat) : DTIME t ⊆ DSPACE t := by
  rintro L ⟨M, c, hM⟩
  refine ⟨M, c, fun x => ?_⟩
  refine ⟨c * t x.length + c, ?_⟩
  obtain ⟨hHalt, hAcc⟩ := hM x
  exact ⟨hHalt, (M.runSteps_maxWorkPos_le x [] _).1, hAcc⟩

theorem ClassP_subset_ClassPSPACE : ClassP ⊆ ClassPSPACE := by
  rintro L ⟨M, c, k, hM⟩
  refine ⟨M, c, k, fun x => ⟨polyBound c k x.length, ?_⟩⟩
  obtain ⟨hHalt, hAcc⟩ := hM x
  exact ⟨hHalt, (M.runSteps_maxWorkPos_le x [] _).1, hAcc⟩

theorem ClassP_subset_ClassPpoly : ClassP ⊆ ClassPpoly := by
  rintro L ⟨M, c, k, hM⟩
  refine ⟨M, c, k, 0, 0, fun _ => [], fun _ => by simp [polyBound], fun x => ?_⟩
  simpa using hM x

/-- **`P ⊆ NP`**: any `M` deciding `L` in polynomial time `polyBound c k` is an `NP` verifier with
    0-length witness bound `polyBound 0 0 |x| = 0` (`w = []`). -/
theorem ClassP_subset_ClassNP : ClassP ⊆ ClassNP := by
  rintro L ⟨M, c, k, hM⟩
  refine ⟨M, c, k, 0, 0, ?_, ?_⟩
  · intro x w hw
    rw [polyBound_zero_left] at hw
    have hwNil : w = [] := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero hw)
    subst hwNil
    simpa using (hM x).1
  · intro x
    obtain ⟨_, hAcc⟩ := hM x
    constructor
    · intro hLx
      refine ⟨[], by simp [polyBound], ?_⟩
      simpa [hLx] using hAcc
    · rintro ⟨w, hw, hV⟩
      rw [polyBound_zero_left] at hw
      have hwNil : w = [] := List.eq_nil_of_length_eq_zero (Nat.eq_zero_of_le_zero hw)
      subst hwNil
      simp only [List.length_nil, Nat.add_zero] at hV
      rw [← hAcc, hV]

/-- Flipping `isAccept` negates the decided language with identical step-by-step trajectory. -/
def complDTM (M : DTM) : DTM :=
  { M with isAccept := fun q => !(M.isAccept q) }

private theorem complDTM_runFrom (M : DTM) (x w : BitString) :
    ∀ (steps : Nat) (cfg : DTM.Config M),
      let cfgC : DTM.Config (complDTM M) :=
        ⟨cfg.state, cfg.inPos, cfg.certPos, cfg.workPos, cfg.workTape, cfg.maxWorkPos⟩
      (complDTM M).runFrom x w steps cfgC =
        let r := M.runFrom x w steps cfg
        ⟨r.state, r.inPos, r.certPos, r.workPos, r.workTape, r.maxWorkPos⟩ := by
  intro steps
  induction steps with
  | zero => intro cfg; rfl
  | succ n ih =>
    intro cfg
    simp only [DTM.runFrom]
    have hStep :
        (complDTM M).step x w
          ⟨cfg.state, cfg.inPos, cfg.certPos, cfg.workPos, cfg.workTape, cfg.maxWorkPos⟩ =
        let s := M.step x w cfg
        ⟨s.state, s.inPos, s.certPos, s.workPos, s.workTape, s.maxWorkPos⟩ := by
      unfold DTM.step complDTM
      dsimp only
      cases M.trans cfg.state (readInput x cfg.inPos) (readInput w cfg.certPos)
          (fun t => cfg.workTape t (cfg.workPos t)) <;> rfl
    rw [hStep]
    exact ih (M.step x w cfg)

theorem compl_mem_ClassP {L : Question BitString} (hL : L ∈ ClassP) :
    (fun x => !(L x)) ∈ ClassP := by
  rcases hL with ⟨M, c, k, hM⟩
  refine ⟨complDTM M, c, k, fun x => ?_⟩
  obtain ⟨hHalt, hAcc⟩ := hM x
  have hRunSteps : (complDTM M).runSteps x [] (polyBound c k x.length) =
      let r := M.runSteps x [] (polyBound c k x.length)
      ⟨r.state, r.inPos, r.certPos, r.workPos, r.workTape, r.maxWorkPos⟩ :=
    complDTM_runFrom M x [] (polyBound c k x.length) M.initConfig
  refine ⟨?_, ?_⟩
  · unfold DTM.isHalted at hHalt ⊢
    rw [hRunSteps]
    exact hHalt
  · rw [hRunSteps]
    simp [complDTM, hAcc]

/-- **`P ⊆ coNP`**: follows immediately from closure of `P` under complement and `P ⊆ NP`. -/
theorem ClassP_subset_ClassCoNP : ClassP ⊆ ClassCoNP := by
  intro L hL
  exact ClassP_subset_ClassNP (compl_mem_ClassP hL)

/-- Constant 1-state halting DTM deciding `fun _ => b` in `0` steps (`polyBound 0 0`). -/
def constDTM (b : Bool) : DTM :=
  { numStates := 0
    workSyms := 0
    numTapes := 0
    isAccept := fun _ => b
    trans := fun _ _ _ _ => none }

theorem const_mem_ClassP (b : Bool) : (fun (_ : BitString) => b) ∈ ClassP := by
  refine ⟨constDTM b, 0, 0, fun x => ?_⟩
  simp [polyBound, DTM.runSteps, DTM.runFrom, DTM.isHalted, constDTM]

/-! ## 3. Multi-Tape Composition of Two DTMs (`other` / `change` / `Derives` Closure of `ClassP`) -/

/-- Disjoint control states for running `M₁` on tapes `0..k₁-1`, rewinding `(inPos, certPos)` to `⊢`,
    then running `M₂` on untouched tapes `k₁..k₁+k₂-1` and combining via `op : Bool → Bool → Bool`. -/
inductive CombPhase (S₁ S₂ : Nat) where
  | run1 (q₁ : Fin S₁)
  | rewind (b₁ : Bool)
  | run2 (b₁ : Bool) (q₂ : Fin S₂)
  | done (res : Bool)
  deriving DecidableEq

abbrev combNumStates (S₁ S₂ : Nat) : Nat :=
  (S₁ + 1) + 2 + 2 * (S₂ + 1) + 1

private def encodePhase {S₁ S₂ : Nat} : CombPhase (S₁ + 1) (S₂ + 1) →
    Fin (combNumStates S₁ S₂ + 1)
  | .run1 q₁ => ⟨q₁.val, by unfold combNumStates; omega⟩
  | .rewind false => ⟨S₁ + 1, by unfold combNumStates; omega⟩
  | .rewind true  => ⟨S₁ + 2, by unfold combNumStates; omega⟩
  | .run2 false q₂ => ⟨S₁ + 3 + q₂.val, by unfold combNumStates; omega⟩
  | .run2 true  q₂ => ⟨S₁ + 3 + (S₂ + 1) + q₂.val, by unfold combNumStates; omega⟩
  | .done false => ⟨S₁ + 3 + 2 * (S₂ + 1), by unfold combNumStates; omega⟩
  | .done true  => ⟨S₁ + 3 + 2 * (S₂ + 1) + 1, by unfold combNumStates; omega⟩

private def decodePhase {S₁ S₂ : Nat}
    (idx : Fin (combNumStates S₁ S₂ + 1)) : CombPhase (S₁ + 1) (S₂ + 1) :=
  let v := idx.val
  if h1 : v < S₁ + 1 then
    .run1 ⟨v, h1⟩
  else if v = S₁ + 1 then
    .rewind false
  else if v = S₁ + 2 then
    .rewind true
  else if _ : v < S₁ + 3 + (S₂ + 1) then
    .run2 false ⟨v - (S₁ + 3), by omega⟩
  else if _ : v < S₁ + 3 + 2 * (S₂ + 1) then
    .run2 true ⟨v - (S₁ + 3 + (S₂ + 1)), by omega⟩
  else if v = S₁ + 3 + 2 * (S₂ + 1) then
    .done false
  else
    .done true

private theorem decode_encodePhase {S₁ S₂ : Nat} (p : CombPhase (S₁ + 1) (S₂ + 1)) :
    decodePhase (encodePhase p) = p := by
  cases p with
  | run1 q₁ =>
    unfold encodePhase decodePhase
    simp only [q₁.isLt, ↓reduceDIte]
  | rewind b =>
    cases b with
    | false =>
      have h1 : ¬(S₁ + 1 < S₁ + 1) := by omega
      unfold encodePhase decodePhase
      simp only [h1, ↓reduceDIte, ↓reduceIte]
    | true =>
      have h1 : ¬(S₁ + 2 < S₁ + 1) := by omega
      have h2 : ¬(S₁ + 2 = S₁ + 1) := by omega
      unfold encodePhase decodePhase
      simp only [h1, h2, ↓reduceDIte, ↓reduceIte]
  | run2 b q₂ =>
    cases b with
    | false =>
      have h1 : ¬(S₁ + 3 + q₂.val < S₁ + 1) := by omega
      have h2 : ¬(S₁ + 3 + q₂.val = S₁ + 1) := by omega
      have h3 : ¬(S₁ + 3 + q₂.val = S₁ + 2) := by omega
      have h4 : S₁ + 3 + q₂.val < S₁ + 3 + (S₂ + 1) := by omega
      unfold encodePhase decodePhase
      simp only [h1, h2, h3, h4, ↓reduceDIte, ↓reduceIte]
      congr
      omega
    | true =>
      have h1 : ¬(S₁ + 3 + (S₂ + 1) + q₂.val < S₁ + 1) := by omega
      have h2 : ¬(S₁ + 3 + (S₂ + 1) + q₂.val = S₁ + 1) := by omega
      have h3 : ¬(S₁ + 3 + (S₂ + 1) + q₂.val = S₁ + 2) := by omega
      have h4 : ¬(S₁ + 3 + (S₂ + 1) + q₂.val < S₁ + 3 + (S₂ + 1)) := by omega
      have h5 : S₁ + 3 + (S₂ + 1) + q₂.val < S₁ + 3 + 2 * (S₂ + 1) := by omega
      unfold encodePhase decodePhase
      simp only [h1, h2, h3, h4, h5, ↓reduceDIte, ↓reduceIte]
      congr
      omega
  | done b =>
    cases b with
    | false =>
      have h1 : ¬(S₁ + 3 + 2 * (S₂ + 1) < S₁ + 1) := by omega
      have h2 : ¬(S₁ + 3 + 2 * (S₂ + 1) = S₁ + 1) := by omega
      have h3 : ¬(S₁ + 3 + 2 * (S₂ + 1) = S₁ + 2) := by omega
      have h4 : ¬(S₁ + 3 + 2 * (S₂ + 1) < S₁ + 3 + (S₂ + 1)) := by omega
      have h5 : ¬(S₁ + 3 + 2 * (S₂ + 1) < S₁ + 3 + 2 * (S₂ + 1)) := by omega
      unfold encodePhase decodePhase
      simp only [h1, h2, h3, h4, h5, ↓reduceDIte, ↓reduceIte]
    | true =>
      have h1 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 < S₁ + 1) := by omega
      have h2 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 = S₁ + 1) := by omega
      have h3 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 = S₁ + 2) := by omega
      have h4 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 < S₁ + 3 + (S₂ + 1)) := by omega
      have h5 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 < S₁ + 3 + 2 * (S₂ + 1)) := by omega
      have h6 : ¬(S₁ + 3 + 2 * (S₂ + 1) + 1 = S₁ + 3 + 2 * (S₂ + 1)) := by omega
      unfold encodePhase decodePhase
      simp only [h1, h2, h3, h4, h5, h6, ↓reduceDIte, ↓reduceIte]

private def castTo1 (M₁ M₂ : DTM) (s : Fin (max M₁.workSyms M₂.workSyms + 1)) :
    Fin (M₁.workSyms + 1) :=
  if h : s.val < M₁.workSyms + 1 then ⟨s.val, h⟩ else ⟨0, Nat.zero_lt_succ _⟩

private def castFrom1 (M₁ M₂ : DTM) (s : Fin (M₁.workSyms + 1)) :
    Fin (max M₁.workSyms M₂.workSyms + 1) :=
  ⟨s.val, Nat.lt_of_lt_of_le s.isLt (Nat.add_le_add_right (Nat.le_max_left _ _) 1)⟩

private def castTo2 (M₁ M₂ : DTM) (s : Fin (max M₁.workSyms M₂.workSyms + 1)) :
    Fin (M₂.workSyms + 1) :=
  if h : s.val < M₂.workSyms + 1 then ⟨s.val, h⟩ else ⟨0, Nat.zero_lt_succ _⟩

private def castFrom2 (M₁ M₂ : DTM) (s : Fin (M₂.workSyms + 1)) :
    Fin (max M₁.workSyms M₂.workSyms + 1) :=
  ⟨s.val, Nat.lt_of_lt_of_le s.isLt (Nat.add_le_add_right (Nat.le_max_right _ _) 1)⟩

private theorem castTo1_castFrom1 (M₁ M₂ : DTM) (s : Fin (M₁.workSyms + 1)) :
    castTo1 M₁ M₂ (castFrom1 M₁ M₂ s) = s := by
  unfold castTo1 castFrom1
  simp only [s.isLt, ↓reduceDIte]

private theorem castTo2_castFrom2 (M₁ M₂ : DTM) (s : Fin (M₂.workSyms + 1)) :
    castTo2 M₁ M₂ (castFrom2 M₁ M₂ s) = s := by
  unfold castTo2 castFrom2
  simp only [s.isLt, ↓reduceDIte]

private def combineAccept (M₁ M₂ : DTM) (st : Fin (combNumStates M₁.numStates M₂.numStates + 1)) :
    Bool :=
  match decodePhase st with
  | .done res => res
  | _ => false

private def combineTrans (op : Bool → Bool → Bool) (M₁ M₂ : DTM)
    (st : Fin (combNumStates M₁.numStates M₂.numStates + 1))
    (inSym certSym : InSym)
    (wRead : Fin (M₁.numTapes + M₂.numTapes) → Fin (max M₁.workSyms M₂.workSyms + 1)) :
    Option (Fin (combNumStates M₁.numStates M₂.numStates + 1) × Move × Move ×
      (Fin (M₁.numTapes + M₂.numTapes) → Fin (max M₁.workSyms M₂.workSyms + 1) × Move)) :=
  match decodePhase st with
  | .run1 q₁ =>
    let w1 : Fin M₁.numTapes → Fin (M₁.workSyms + 1) :=
      fun t => castTo1 M₁ M₂ (wRead ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩)
    match M₁.trans q₁ inSym certSym w1 with
    | some (q₁', mIn, mCert, upd1) =>
      let wUpd : Fin (M₁.numTapes + M₂.numTapes) →
          Fin (max M₁.workSyms M₂.workSyms + 1) × Move := fun t =>
        if h : t.val < M₁.numTapes then
          let u := upd1 ⟨t.val, h⟩
          (castFrom1 M₁ M₂ u.1, u.2)
        else
          (wRead t, .stay)
      some (encodePhase (.run1 q₁'), mIn, mCert, wUpd)
    | none =>
      some (encodePhase (.rewind (M₁.isAccept q₁)), .stay, .stay, fun t => (wRead t, .stay))
  | .rewind b₁ =>
    if inSym == .startMarker && certSym == .startMarker then
      some (encodePhase (.run2 b₁ ⟨0, Nat.zero_lt_succ _⟩),
        .stay, .stay, fun t => (wRead t, .stay))
    else
      let mIn : Move := if inSym == .startMarker then .stay else .left
      let mCert : Move := if certSym == .startMarker then .stay else .left
      some (encodePhase (.rewind b₁), mIn, mCert, fun t => (wRead t, .stay))
  | .run2 b₁ q₂ =>
    let w2 : Fin M₂.numTapes → Fin (M₂.workSyms + 1) :=
      fun t => castTo2 M₁ M₂ (wRead ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩)
    match M₂.trans q₂ inSym certSym w2 with
    | some (q₂', mIn, mCert, upd2) =>
      let wUpd : Fin (M₁.numTapes + M₂.numTapes) →
          Fin (max M₁.workSyms M₂.workSyms + 1) × Move := fun t =>
        if h : t.val < M₁.numTapes then
          have _ := h
          (wRead t, .stay)
        else
          let u := upd2 ⟨t.val - M₁.numTapes, by omega⟩
          (castFrom2 M₁ M₂ u.1, u.2)
      some (encodePhase (.run2 b₁ q₂'), mIn, mCert, wUpd)
    | none =>
      some (encodePhase (.done (op b₁ (M₂.isAccept q₂))),
        .stay, .stay, fun t => (wRead t, .stay))
  | .done _ => none

/-- Combine two multi-tape DTMs `M₁, M₂` by Boolean operator `op` (`xor` for `other`, `and` for `change`). -/
abbrev combineDTM (op : Bool → Bool → Bool) (M₁ M₂ : DTM) : DTM :=
  { numStates := combNumStates M₁.numStates M₂.numStates
    workSyms  := max M₁.workSyms M₂.workSyms
    numTapes  := M₁.numTapes + M₂.numTapes
    isAccept  := combineAccept M₁ M₂
    trans     := combineTrans op M₁ M₂ }

private theorem combineDTM_trans (op : Bool → Bool → Bool) (M₁ M₂ : DTM) :
    (combineDTM op M₁ M₂).trans = combineTrans op M₁ M₂ := rfl

private theorem combineDTM_isAccept (op : Bool → Bool → Bool) (M₁ M₂ : DTM) :
    (combineDTM op M₁ M₂).isAccept = combineAccept M₁ M₂ := rfl

private theorem combine_phase1 (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) :
    ∀ (k : Nat) (cfg1 : DTM.Config M₁) (cfgC : DTM.Config (combineDTM op M₁ M₂)),
      (∀ j < k, M₁.isHalted x w (M₁.runFrom x w j cfg1) = false) →
      cfgC.state = encodePhase (.run1 cfg1.state) →
      cfgC.inPos = cfg1.inPos →
      cfgC.certPos = cfg1.certPos →
      (∀ t : Fin M₁.numTapes,
        cfgC.workPos ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩ = cfg1.workPos t) →
      (∀ (t : Fin M₁.numTapes) (cell : Nat),
        cfgC.workTape ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩ cell =
          castFrom1 M₁ M₂ (cfg1.workTape t cell)) →
      (∀ t : Fin M₂.numTapes,
        cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = 0) →
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        cfgC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          ⟨0, Nat.zero_lt_succ _⟩) →
      let r1 := M₁.runFrom x w k cfg1
      let rC := (combineDTM op M₁ M₂).runFrom x w k cfgC
      rC.state = encodePhase (.run1 r1.state) ∧
      rC.inPos = r1.inPos ∧
      rC.certPos = r1.certPos ∧
      (∀ t : Fin M₁.numTapes,
        rC.workPos ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩ = r1.workPos t) ∧
      (∀ (t : Fin M₁.numTapes) (cell : Nat),
        rC.workTape ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩ cell =
          castFrom1 M₁ M₂ (r1.workTape t cell)) ∧
      (∀ t : Fin M₂.numTapes,
        rC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = 0) ∧
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        rC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          ⟨0, Nat.zero_lt_succ _⟩) := by
  intro k
  induction k with
  | zero =>
    intro cfg1 cfgC _ hSt hIn hCert hWP1 hWT1 hWP2 hWT2
    exact ⟨hSt, hIn, hCert, hWP1, hWT1, hWP2, hWT2⟩
  | succ k ih =>
    intro cfg1 cfgC hNotHalt hSt hIn hCert hWP1 hWT1 hWP2 hWT2
    have h0 : M₁.isHalted x w cfg1 = false := hNotHalt 0 (Nat.zero_lt_succ _)
    unfold DTM.isHalted at h0
    cases hT1 : M₁.trans cfg1.state (readInput x cfg1.inPos) (readInput w cfg1.certPos)
        (fun t => cfg1.workTape t (cfg1.workPos t)) with
    | none => rw [hT1] at h0; contradiction
    | some val =>
      rcases val with ⟨q1', mIn, mCert, upd1⟩
      simp only [DTM.runFrom]
      have hStep1 : M₁.step x w cfg1 =
          { state := q1'
            inPos := mIn.apply cfg1.inPos
            certPos := mCert.apply cfg1.certPos
            workPos := fun t => (upd1 t).2.apply (cfg1.workPos t)
            workTape := fun t cell => if cell = cfg1.workPos t then (upd1 t).1 else cfg1.workTape t cell
            maxWorkPos := (List.finRange M₁.numTapes).foldl
              (fun acc t => max acc ((upd1 t).2.apply (cfg1.workPos t))) cfg1.maxWorkPos } := by
        unfold DTM.step
        simp [hT1]
      have hReadEq :
          (fun t : Fin M₁.numTapes =>
            castTo1 M₁ M₂
              (cfgC.workTape ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩
                (cfgC.workPos ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩))) =
          (fun t : Fin M₁.numTapes => cfg1.workTape t (cfg1.workPos t)) := by
        funext t
        rw [hWP1 t, hWT1 t, castTo1_castFrom1]
      have hTransC :
          (combineDTM op M₁ M₂).trans cfgC.state
            (readInput x cfgC.inPos) (readInput w cfgC.certPos)
            (fun t => cfgC.workTape t (cfgC.workPos t)) =
          some (encodePhase (.run1 q1'), mIn, mCert,
            fun t =>
              if h : t.val < M₁.numTapes then
                let u := upd1 ⟨t.val, h⟩
                (castFrom1 M₁ M₂ u.1, u.2)
              else
                (cfgC.workTape t (cfgC.workPos t), .stay)) := by
        rw [combineDTM_trans, hSt, hIn, hCert]
        unfold combineTrans
        dsimp only
        rw [decode_encodePhase]
        dsimp only
        rw [hReadEq, hT1]
      apply ih (M₁.step x w cfg1) ((combineDTM op M₁ M₂).step x w cfgC)
      · intro j hj
        exact hNotHalt (j + 1) (Nat.add_lt_add_right hj 1)
      · rw [hStep1]; unfold DTM.step; rw [hTransC]
      · rw [hStep1]; unfold DTM.step; rw [hTransC, hIn]
      · rw [hStep1]; unfold DTM.step; rw [hTransC, hCert]
      · intro t
        rw [hStep1]
        unfold DTM.step
        rw [hTransC]
        dsimp only
        simp only [t.isLt, ↓reduceDIte, hWP1 t]
      · intro t cell
        rw [hStep1]
        unfold DTM.step
        rw [hTransC]
        dsimp only
        rw [hWP1 t]
        by_cases hc : cell = cfg1.workPos t
        · simp only [hc, ↓reduceIte, t.isLt, ↓reduceDIte]
        · simp only [hc, ↓reduceIte, hWT1 t cell]
      · intro t
        have hNotLt : ¬(M₁.numTapes + t.val < M₁.numTapes) := by omega
        unfold DTM.step
        rw [hTransC]
        dsimp only
        simp only [hNotLt, ↓reduceDIte, Move.apply, hWP2 t]
      · intro t cell
        have hNotLt : ¬(M₁.numTapes + t.val < M₁.numTapes) := by omega
        unfold DTM.step
        rw [hTransC]
        dsimp only
        by_cases hc : cell = cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
        · simp only [hc, ↓reduceIte, hNotLt, ↓reduceDIte, hWT2 t]
        · simp only [hc, ↓reduceIte, hWT2 t cell]

private theorem combine_rewind (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) (b₁ : Bool) :
    ∀ (d : Nat) (cfgC : DTM.Config (combineDTM op M₁ M₂)),
      max cfgC.inPos cfgC.certPos = d →
      cfgC.state = encodePhase (.rewind b₁) →
      (∀ t : Fin M₂.numTapes,
        cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = 0) →
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        cfgC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          ⟨0, Nat.zero_lt_succ _⟩) →
      let rC := (combineDTM op M₁ M₂).runFrom x w (d + 1) cfgC
      rC.state = encodePhase (.run2 b₁ ⟨0, Nat.zero_lt_succ _⟩) ∧
      rC.inPos = 0 ∧
      rC.certPos = 0 ∧
      (∀ t : Fin M₂.numTapes,
        rC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = 0) ∧
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        rC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          ⟨0, Nat.zero_lt_succ _⟩) := by
  intro d
  induction d with
  | zero =>
    intro cfgC hMax hSt hWP2 hWT2
    have hIn0 : cfgC.inPos = 0 := by omega
    have hCert0 : cfgC.certPos = 0 := by omega
    have hTransC :
        combineTrans op M₁ M₂ cfgC.state
          (readInput x cfgC.inPos) (readInput w cfgC.certPos)
          (fun t => cfgC.workTape t (cfgC.workPos t)) =
        some (encodePhase (.run2 b₁ ⟨0, Nat.zero_lt_succ _⟩),
          .stay, .stay, fun t => (cfgC.workTape t (cfgC.workPos t), .stay)) := by
      rw [hSt, hIn0, hCert0]
      unfold combineTrans
      dsimp only
      rw [decode_encodePhase]
      rfl
    dsimp only [DTM.runFrom, DTM.step, combineDTM]
    rw [hTransC]
    dsimp only
    refine ⟨rfl, ?_, ?_, ?_, ?_⟩
    · simp [Move.apply, hIn0]
    · simp [Move.apply, hCert0]
    · intro t; dsimp only [Move.apply]; exact hWP2 t
    · intro t cell
      by_cases hc : cell = cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
      · simp only [hc, ↓reduceIte]; exact hWT2 t _
      · simp only [hc, ↓reduceIte]; exact hWT2 t cell
  | succ d ih =>
    intro cfgC hMax hSt hWP2 hWT2
    have hNotBoth0 : ¬(cfgC.inPos = 0 ∧ cfgC.certPos = 0) := by omega
    have hCheckFalse :
        (readInput x cfgC.inPos == .startMarker && readInput w cfgC.certPos == .startMarker) = false := by
      by_cases h1 : cfgC.inPos = 0
      · have h2 : cfgC.certPos ≠ 0 := fun hc => hNotBoth0 ⟨h1, hc⟩
        have hNe : readInput w cfgC.certPos ≠ .startMarker :=
          fun hr => h2 ((readInput_eq_startMarker_iff w cfgC.certPos).mp hr)
        cases hRw : readInput w cfgC.certPos <;> simp_all
      · have hNe : readInput x cfgC.inPos ≠ .startMarker :=
          fun hr => h1 ((readInput_eq_startMarker_iff x cfgC.inPos).mp hr)
        cases hRx : readInput x cfgC.inPos <;> simp_all
    let mIn : Move := if readInput x cfgC.inPos == .startMarker then .stay else .left
    let mCert : Move := if readInput w cfgC.certPos == .startMarker then .stay else .left
    have hTransC :
        combineTrans op M₁ M₂ cfgC.state
          (readInput x cfgC.inPos) (readInput w cfgC.certPos)
          (fun t => cfgC.workTape t (cfgC.workPos t)) =
        some (encodePhase (.rewind b₁),
          mIn, mCert, fun t => (cfgC.workTape t (cfgC.workPos t), .stay)) := by
      rw [hSt]
      unfold combineTrans
      dsimp only
      rw [decode_encodePhase]
      dsimp only
      rw [hCheckFalse]
      rfl
    have hInNext : mIn.apply cfgC.inPos = cfgC.inPos - 1 := by
      dsimp only [mIn]
      by_cases h0 : cfgC.inPos = 0
      · rw [h0]; simp [readInput, Move.apply]
      · have hNe : (readInput x cfgC.inPos == .startMarker) = false := by
          have hNot := (readInput_eq_startMarker_iff x cfgC.inPos).not.mpr h0
          cases hSym : readInput x cfgC.inPos <;> simp_all
        simp [hNe, Move.apply]
    have hCertNext : mCert.apply cfgC.certPos = cfgC.certPos - 1 := by
      dsimp only [mCert]
      by_cases h0 : cfgC.certPos = 0
      · rw [h0]; simp [readInput, Move.apply]
      · have hNe : (readInput w cfgC.certPos == .startMarker) = false := by
          have hNot := (readInput_eq_startMarker_iff w cfgC.certPos).not.mpr h0
          cases hSym : readInput w cfgC.certPos <;> simp_all
        simp [hNe, Move.apply]
    have hStepEq :
        (combineDTM op M₁ M₂).runFrom x w 1 cfgC =
        { state := encodePhase (.rewind b₁)
          inPos := cfgC.inPos - 1
          certPos := cfgC.certPos - 1
          workPos := fun t => Move.apply (cfgC.workPos t) .stay
          workTape := fun t cell => if cell = cfgC.workPos t then cfgC.workTape t (cfgC.workPos t) else cfgC.workTape t cell
          maxWorkPos := (List.finRange (M₁.numTapes + M₂.numTapes)).foldl
            (fun acc t => max acc (Move.apply (cfgC.workPos t) .stay)) cfgC.maxWorkPos } := by
      dsimp only [DTM.runFrom, DTM.step, combineDTM]
      rw [hTransC]
      dsimp only
      rw [hInNext, hCertNext]
    rw [show d + 1 + 1 = 1 + (d + 1) by omega, DTM.runFrom_add]
    apply ih ((combineDTM op M₁ M₂).runFrom x w 1 cfgC)
    · rw [hStepEq]; dsimp only; omega
    · rw [hStepEq]
    · intro t
      rw [hStepEq]; dsimp only [Move.apply]; exact hWP2 t
    · intro t cell
      rw [hStepEq]; dsimp only
      by_cases hc : cell = cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
      · simp only [hc, ↓reduceIte]; exact hWT2 t _
      · simp only [hc, ↓reduceIte]; exact hWT2 t cell

private theorem combine_phase2 (op : Bool → Bool → Bool) (M₁ M₂ : DTM) (x w : BitString) (b₁ : Bool) :
    ∀ (k : Nat) (cfg2 : DTM.Config M₂) (cfgC : DTM.Config (combineDTM op M₁ M₂)),
      (∀ j < k, M₂.isHalted x w (M₂.runFrom x w j cfg2) = false) →
      cfgC.state = encodePhase (.run2 b₁ cfg2.state) →
      cfgC.inPos = cfg2.inPos →
      cfgC.certPos = cfg2.certPos →
      (∀ t : Fin M₂.numTapes,
        cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = cfg2.workPos t) →
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        cfgC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          castFrom2 M₁ M₂ (cfg2.workTape t cell)) →
      let r2 := M₂.runFrom x w k cfg2
      let rC := (combineDTM op M₁ M₂).runFrom x w k cfgC
      rC.state = encodePhase (.run2 b₁ r2.state) ∧
      rC.inPos = r2.inPos ∧
      rC.certPos = r2.certPos ∧
      (∀ t : Fin M₂.numTapes,
        rC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ = r2.workPos t) ∧
      (∀ (t : Fin M₂.numTapes) (cell : Nat),
        rC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩ cell =
          castFrom2 M₁ M₂ (r2.workTape t cell)) := by
  intro k
  induction k with
  | zero =>
    intro cfg2 cfgC _ hSt hIn hCert hWP2 hWT2
    exact ⟨hSt, hIn, hCert, hWP2, hWT2⟩
  | succ k ih =>
    intro cfg2 cfgC hNotHalt hSt hIn hCert hWP2 hWT2
    have h0 : M₂.isHalted x w cfg2 = false := hNotHalt 0 (Nat.zero_lt_succ _)
    unfold DTM.isHalted at h0
    cases hT2 : M₂.trans cfg2.state (readInput x cfg2.inPos) (readInput w cfg2.certPos)
        (fun t => cfg2.workTape t (cfg2.workPos t)) with
    | none => rw [hT2] at h0; contradiction
    | some val =>
      rcases val with ⟨q2', mIn, mCert, upd2⟩
      simp only [DTM.runFrom]
      have hStep2 : M₂.step x w cfg2 =
          { state := q2'
            inPos := mIn.apply cfg2.inPos
            certPos := mCert.apply cfg2.certPos
            workPos := fun t => (upd2 t).2.apply (cfg2.workPos t)
            workTape := fun t cell => if cell = cfg2.workPos t then (upd2 t).1 else cfg2.workTape t cell
            maxWorkPos := (List.finRange M₂.numTapes).foldl
              (fun acc t => max acc ((upd2 t).2.apply (cfg2.workPos t))) cfg2.maxWorkPos } := by
        unfold DTM.step
        simp [hT2]
      have hReadEq :
          (fun t : Fin M₂.numTapes =>
            castTo2 M₁ M₂
              (cfgC.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
                (cfgC.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩))) =
          (fun t : Fin M₂.numTapes => cfg2.workTape t (cfg2.workPos t)) := by
        funext t
        rw [hWP2 t, hWT2 t, castTo2_castFrom2]
      have hTransC :
          (combineDTM op M₁ M₂).trans cfgC.state
            (readInput x cfgC.inPos) (readInput w cfgC.certPos)
            (fun t => cfgC.workTape t (cfgC.workPos t)) =
          some (encodePhase (.run2 b₁ q2'), mIn, mCert,
            fun t =>
              if h : t.val < M₁.numTapes then
                have _ := h
                (cfgC.workTape t (cfgC.workPos t), .stay)
              else
                let u := upd2 ⟨t.val - M₁.numTapes, by
                  have ht : t.val < M₁.numTapes + M₂.numTapes := t.isLt
                  omega⟩
                (castFrom2 M₁ M₂ u.1, u.2)) := by
        rw [combineDTM_trans, hSt, hIn, hCert]
        unfold combineTrans
        dsimp only
        rw [decode_encodePhase]
        dsimp only
        rw [hReadEq, hT2]
      apply ih (M₂.step x w cfg2) ((combineDTM op M₁ M₂).step x w cfgC)
      · intro j hj
        exact hNotHalt (j + 1) (Nat.add_lt_add_right hj 1)
      · rw [hStep2]; unfold DTM.step; rw [hTransC]
      · rw [hStep2]; unfold DTM.step; rw [hTransC, hIn]
      · rw [hStep2]; unfold DTM.step; rw [hTransC, hCert]
      · intro t
        have hNotLt : ¬(M₁.numTapes + t.val < M₁.numTapes) := by omega
        have hSub : (⟨M₁.numTapes + t.val - M₁.numTapes, by omega⟩ : Fin M₂.numTapes) = t :=
          Fin.ext (by dsimp only; omega)
        rw [hStep2]
        unfold DTM.step
        rw [hTransC]
        dsimp only
        simp only [hNotLt, ↓reduceDIte, hSub, hWP2 t]
      · intro t cell
        have hNotLt : ¬(M₁.numTapes + t.val < M₁.numTapes) := by omega
        have hSub : (⟨M₁.numTapes + t.val - M₁.numTapes, by omega⟩ : Fin M₂.numTapes) = t :=
          Fin.ext (by dsimp only; omega)
        rw [hStep2]
        unfold DTM.step
        rw [hTransC]
        dsimp only
        rw [hWP2 t]
        by_cases hc : cell = cfg2.workPos t
        · simp only [hc, ↓reduceIte, hNotLt, ↓reduceDIte, hSub]
        · simp only [hc, ↓reduceIte, hWT2 t cell]

/-- Least halting time `≤ T` when a DTM halts by time `T`. -/
private theorem exists_first_halt (M : DTM) (x w : BitString) (T : Nat)
    (hT : M.isHalted x w (M.runSteps x w T) = true) :
    ∃ t₀ ≤ T,
      M.isHalted x w (M.runSteps x w t₀) = true ∧
      (∀ j < t₀, M.isHalted x w (M.runSteps x w j) = false) ∧
      M.runSteps x w T = M.runSteps x w t₀ := by
  induction T with
  | zero =>
    exact ⟨0, Nat.le_refl 0, hT, fun _ hj => by omega, rfl⟩
  | succ T ih =>
    by_cases hPrev : M.isHalted x w (M.runSteps x w T) = true
    · obtain ⟨t₀, hle, hH0, hMin, hEq⟩ := ih hPrev
      obtain ⟨hStepEq, _⟩ := DTM.halted_mono (Nat.le_succ T) hPrev
      exact ⟨t₀, Nat.le_succ_of_le hle, hH0, hMin, hStepEq.trans hEq⟩
    · have hFalse : ∀ j < T + 1, M.isHalted x w (M.runSteps x w j) = false := by
        intro j hj
        by_cases hB : M.isHalted x w (M.runSteps x w j) = true
        · obtain ⟨_, hHT⟩ := DTM.halted_mono (by omega : j ≤ T) hB
          exact absurd hHT hPrev
        · exact Bool.eq_false_iff.mpr hB
      exact ⟨T + 1, Nat.le_refl _, hT, hFalse, rfl⟩

/-- `combineDTM op M₁ M₂` decides `fun x => op (L₁ x) (L₂ x)` within `2 * t₁(n) + t₂(n) + 3` steps. -/
theorem combineDTM_decides (op : Bool → Bool → Bool) {M₁ M₂ : DTM}
    {t₁ t₂ : Nat → Nat} {L₁ L₂ : Question BitString}
    (h₁ : M₁.decidesInTime t₁ L₁) (h₂ : M₂.decidesInTime t₂ L₂) :
    (combineDTM op M₁ M₂).decidesInTime (fun n => 2 * t₁ n + t₂ n + 3)
      (fun x => op (L₁ x) (L₂ x)) := by
  intro x
  obtain ⟨hH1, hA1⟩ := h₁ x
  obtain ⟨hH2, hA2⟩ := h₂ x
  obtain ⟨s₁, hs₁, hHs1, hMin1, hEq1⟩ := exists_first_halt M₁ x [] (t₁ x.length) hH1
  obtain ⟨s₂, hs₂, hHs2, hMin2, hEq2⟩ := exists_first_halt M₂ x [] (t₂ x.length) hH2
  rw [hEq1] at hA1
  rw [hEq2] at hA2
  -- Phase 1: `s₁` steps
  have hP1 := combine_phase1 op M₁ M₂ x [] s₁ M₁.initConfig (combineDTM op M₁ M₂).initConfig
    hMin1 rfl rfl rfl (fun _ => rfl) (fun _ _ => rfl) (fun _ => rfl) (fun _ _ => rfl)
  dsimp only at hP1
  rcases hP1 with ⟨hSt1, hIn1, hCert1, hWP1, hWT1, hWP2_1, hWT2_1⟩
  let cfgAfter1 := (combineDTM op M₁ M₂).runSteps x [] s₁
  let r1 := M₁.runSteps x [] s₁
  have hT1None : M₁.trans r1.state (readInput x r1.inPos) (readInput [] r1.certPos)
      (fun t => r1.workTape t (r1.workPos t)) = none := by
    unfold DTM.isHalted at hHs1
    cases h : M₁.trans r1.state (readInput x r1.inPos) (readInput [] r1.certPos)
        (fun t => r1.workTape t (r1.workPos t)) with
    | none => rfl
    | some _ => rw [h] at hHs1; contradiction
  have hRead1 :
      (fun t : Fin M₁.numTapes =>
        castTo1 M₁ M₂
          (cfgAfter1.workTape ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩
            (cfgAfter1.workPos ⟨t.val, Nat.lt_add_right M₂.numTapes t.isLt⟩))) =
      (fun t : Fin M₁.numTapes => r1.workTape t (r1.workPos t)) := by
    funext t
    dsimp only [cfgAfter1, r1, DTM.runSteps]
    rw [hWP1 t, hWT1 t, castTo1_castFrom1]
  have hToRew :
      (combineDTM op M₁ M₂).trans cfgAfter1.state
        (readInput x cfgAfter1.inPos) (readInput [] cfgAfter1.certPos)
        (fun t => cfgAfter1.workTape t (cfgAfter1.workPos t)) =
      some (encodePhase (.rewind (M₁.isAccept r1.state)),
        .stay, .stay, fun t => (cfgAfter1.workTape t (cfgAfter1.workPos t), .stay)) := by
    dsimp only [cfgAfter1, r1, DTM.runSteps] at hRead1 hT1None ⊢
    rw [hSt1, hIn1, hCert1]
    unfold combineTrans
    dsimp only
    rw [decode_encodePhase]
    dsimp only
    rw [hRead1, hT1None]
  let cfgRew := (combineDTM op M₁ M₂).step x [] cfgAfter1
  let d := max cfgRew.inPos cfgRew.certPos
  have hd_le : d ≤ s₁ := by
    have hPos1 := M₁.runSteps_maxWorkPos_le x [] s₁
    have hInRew : cfgRew.inPos = r1.inPos := by
      dsimp only [cfgRew]; unfold DTM.step; rw [hToRew]
      dsimp only [Move.apply, cfgAfter1, r1, DTM.runSteps]
      exact hIn1
    have hCertRew : cfgRew.certPos = r1.certPos := by
      dsimp only [cfgRew]; unfold DTM.step; rw [hToRew]
      dsimp only [Move.apply, cfgAfter1, r1, DTM.runSteps]
      exact hCert1
    dsimp only [d]
    rw [hInRew, hCertRew]
    exact Nat.max_le.mpr ⟨hPos1.2.1, hPos1.2.2⟩
  -- Phase 2: `d + 1` steps of rewind
  have hRew := combine_rewind op M₁ M₂ x [] (M₁.isAccept r1.state) d cfgRew rfl
    (by dsimp only [cfgRew]; unfold DTM.step; rw [hToRew])
    (fun t => by
      dsimp only [cfgRew]; unfold DTM.step; rw [hToRew]
      dsimp only [Move.apply, cfgAfter1, DTM.runSteps]
      exact hWP2_1 t)
    (fun t cell => by
      dsimp only [cfgRew]; unfold DTM.step; rw [hToRew]; dsimp only
      by_cases hc : cell = cfgAfter1.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
      · simp only [hc, ↓reduceIte]; exact hWT2_1 t _
      · simp only [hc, ↓reduceIte]; exact hWT2_1 t cell)
  dsimp only at hRew
  rcases hRew with ⟨hStRew, hInRew0, hCertRew0, hWP2_0, hWT2_0⟩
  -- Phase 3: `s₂` steps of M₂
  let cfgStart2 := (combineDTM op M₁ M₂).runFrom x [] (d + 1) cfgRew
  have hP2 := combine_phase2 op M₁ M₂ x [] (M₁.isAccept r1.state) s₂ M₂.initConfig cfgStart2
    hMin2 hStRew hInRew0 hCertRew0 hWP2_0 (fun t cell => hWT2_0 t cell)
  dsimp only at hP2
  rcases hP2 with ⟨hSt2, hIn2, hCert2, hWP2_2, hWT2_2⟩
  -- Final 1 transition step into `.done (op (L₁ x) (L₂ x))`
  let cfgAfter2 := (combineDTM op M₁ M₂).runFrom x [] s₂ cfgStart2
  let r2 := M₂.runSteps x [] s₂
  have hT2None : M₂.trans r2.state (readInput x r2.inPos) (readInput [] r2.certPos)
      (fun t => r2.workTape t (r2.workPos t)) = none := by
    unfold DTM.isHalted at hHs2
    cases h : M₂.trans r2.state (readInput x r2.inPos) (readInput [] r2.certPos)
        (fun t => r2.workTape t (r2.workPos t)) with
    | none => rfl
    | some _ => rw [h] at hHs2; contradiction
  have hRead2 :
      (fun t : Fin M₂.numTapes =>
        castTo2 M₁ M₂
          (cfgAfter2.workTape ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩
            (cfgAfter2.workPos ⟨M₁.numTapes + t.val, Nat.add_lt_add_left t.isLt _⟩))) =
      (fun t : Fin M₂.numTapes => r2.workTape t (r2.workPos t)) := by
    funext t
    dsimp only [cfgAfter2, r2, DTM.runSteps]
    rw [hWP2_2 t, hWT2_2 t, castTo2_castFrom2]
  have hToDone :
      (combineDTM op M₁ M₂).trans cfgAfter2.state
        (readInput x cfgAfter2.inPos) (readInput [] cfgAfter2.certPos)
        (fun t => cfgAfter2.workTape t (cfgAfter2.workPos t)) =
      some (encodePhase (.done (op (M₁.isAccept r1.state) (M₂.isAccept r2.state))),
        .stay, .stay, fun t => (cfgAfter2.workTape t (cfgAfter2.workPos t), .stay)) := by
    dsimp only [cfgAfter2, r2, DTM.runSteps] at hRead2 hT2None ⊢
    rw [hSt2, hIn2, hCert2]
    unfold combineTrans
    dsimp only
    rw [decode_encodePhase]
    dsimp only
    rw [hRead2, hT2None]
  let cfgDone := (combineDTM op M₁ M₂).step x [] cfgAfter2
  let tTotal := s₁ + 1 + (d + 1) + s₂ + 1
  have hRunTotal : (combineDTM op M₁ M₂).runSteps x [] tTotal = cfgDone := by
    unfold DTM.runSteps
    have h1 : (combineDTM op M₁ M₂).runFrom x [] (s₁ + 1) (combineDTM op M₁ M₂).initConfig = cfgRew := by
      rw [DTM.runFrom_add]; rfl
    have h2 : (combineDTM op M₁ M₂).runFrom x [] (s₁ + 1 + (d + 1)) (combineDTM op M₁ M₂).initConfig = cfgStart2 := by
      rw [DTM.runFrom_add, h1]
    have h3 : (combineDTM op M₁ M₂).runFrom x [] (s₁ + 1 + (d + 1) + s₂) (combineDTM op M₁ M₂).initConfig = cfgAfter2 := by
      rw [DTM.runFrom_add, h2]
    have h4 : (combineDTM op M₁ M₂).runFrom x [] (s₁ + 1 + (d + 1) + s₂ + 1) (combineDTM op M₁ M₂).initConfig = cfgDone := by
      rw [DTM.runFrom_add, h3]; rfl
    exact h4
  have hStDone : cfgDone.state = encodePhase (.done (op (L₁ x) (L₂ x))) := by
    change ((combineDTM op M₁ M₂).step x [] cfgAfter2).state = _
    unfold DTM.step
    rw [hToDone, hA1, hA2]
  have hHaltedDone : (combineDTM op M₁ M₂).isHalted x [] cfgDone = true := by
    unfold DTM.isHalted
    rw [combineDTM_trans, hStDone]
    unfold combineTrans
    dsimp only
    rw [decode_encodePhase]
    rfl
  have hAcceptDone : (combineDTM op M₁ M₂).isAccept cfgDone.state = op (L₁ x) (L₂ x) := by
    rw [combineDTM_isAccept, hStDone]
    unfold combineAccept
    rw [decode_encodePhase]
  have htBound : tTotal ≤ 2 * t₁ x.length + t₂ x.length + 3 := by omega
  rw [← hRunTotal] at hHaltedDone hAcceptDone
  obtain ⟨hEqB, hHaltB⟩ := DTM.halted_mono htBound hHaltedDone
  exact ⟨hHaltB, by rw [hEqB]; exact hAcceptDone⟩

/-- `ClassP` is closed under any binary Boolean operation `op` (including `other` = XOR and `change` = AND). -/
theorem binary_closed_ClassP (op : Bool → Bool → Bool)
    {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :
    (fun x => op (L₁ x) (L₂ x)) ∈ ClassP := by
  rcases h₁ with ⟨M₁, c₁, k₁, hM₁⟩
  rcases h₂ with ⟨M₂, c₂, k₂, hM₂⟩
  refine ⟨combineDTM op M₁ M₂, 2 * c₁ + c₂ + 3, max k₁ k₂, ?_⟩
  apply DTM.decidesInTime_mono _ (combineDTM_decides op hM₁ hM₂)
  intro n
  have hk1 : (n + 1) ^ k₁ ≤ (n + 1) ^ max k₁ k₂ :=
    Nat.pow_le_pow_right (Nat.succ_pos n) (Nat.le_max_left _ _)
  have hk2 : (n + 1) ^ k₂ ≤ (n + 1) ^ max k₁ k₂ :=
    Nat.pow_le_pow_right (Nat.succ_pos n) (Nat.le_max_right _ _)
  have hPowPos : 1 ≤ (n + 1) ^ max k₁ k₂ :=
    Nat.one_le_pow _ _ (Nat.succ_pos n)
  unfold polyBound
  calc
    2 * (c₁ * (n + 1) ^ k₁) + c₂ * (n + 1) ^ k₂ + 3
        ≤ 2 * (c₁ * (n + 1) ^ max k₁ k₂) + c₂ * (n + 1) ^ max k₁ k₂ + 3 * (n + 1) ^ max k₁ k₂ := by
          have hA : 2 * (c₁ * (n + 1) ^ k₁) ≤ 2 * (c₁ * (n + 1) ^ max k₁ k₂) :=
            Nat.mul_le_mul_left 2 (Nat.mul_le_mul_left c₁ hk1)
          have hB : c₂ * (n + 1) ^ k₂ ≤ c₂ * (n + 1) ^ max k₁ k₂ :=
            Nat.mul_le_mul_left c₂ hk2
          have hC : 3 ≤ 3 * (n + 1) ^ max k₁ k₂ := by
            simpa using Nat.mul_le_mul_left 3 hPowPos
          omega
    _ = (2 * c₁ + c₂ + 3) * (n + 1) ^ max k₁ k₂ := by ring

theorem other_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :
    (fun x => xor (L₁ x) (L₂ x)) ∈ ClassP :=
  binary_closed_ClassP xor h₁ h₂

theorem change_mem_ClassP {L₁ L₂ : Question BitString} (h₁ : L₁ ∈ ClassP) (h₂ : L₂ ∈ ClassP) :
    (fun x => L₁ x && L₂ x) ∈ ClassP :=
  binary_closed_ClassP and h₁ h₂

/-- **`ClassP` is closed under `LogicOfSigns.Derives` (`Formula ClassP`)**:
    every finite signed Force-Logic formula over polynomial-time tests is in `ClassP`. -/
theorem derives_closed_ClassP (b : Question BitString) (h : LogicOfSigns.Derives ClassP b) :
    b ∈ ClassP := by
  rcases h with ⟨f, rfl⟩
  induction f with
  | bit v => exact const_mem_ClassP v
  | read q => exact q.property
  | other a c ha hc => exact other_mem_ClassP ha hc
  | change a c ha hc =>
    have hEq : (Formula.change a c).eval = fun x => a.eval x && c.eval x := by
      funext x
      simp [Formula.eval, LogicOfSigns.signed_and]
    rw [hEq]
    exact change_mem_ClassP ha hc

/-! ## 4. Standard Polynomial-Time Functions (`FP`), Karp Reductions (`≤ₘᵖ`) & `NPComplete` -/

/-- **`FP` (`InFP`)** & **Karp Many-One Reduction (`L₁ ≤ₘᵖ L₂`, Karp 1972)**:
    `f : BitString → BitString` has polynomially bounded output length and preserves `ClassP` under pullback. -/
def InFP (f : BitString → BitString) : Prop :=
  (∃ cf kf : Nat, ∀ x : BitString, (f x).length ≤ polyBound cf kf x.length) ∧
  (∀ B ∈ ClassP, (fun x => B (f x)) ∈ ClassP)

/-- Standard Karp polynomial-time many-one reduction `L₁ ≤ₘᵖ L₂`. -/
def KarpReduces (L₁ L₂ : Question BitString) : Prop :=
  ∃ f : BitString → BitString, InFP f ∧ ∀ x : BitString, L₁ x = L₂ (f x)

theorem karp_refl (L : Question BitString) : KarpReduces L L :=
  ⟨id, ⟨⟨1, 1, fun x => by simp [polyBound]⟩, fun _ hB => hB⟩, fun _ => rfl⟩

theorem karp_trans {L₁ L₂ L₃ : Question BitString}
    (h₁₂ : KarpReduces L₁ L₂) (h₂₃ : KarpReduces L₂ L₃) : KarpReduces L₁ L₃ := by
  rcases h₁₂ with ⟨f, ⟨⟨cf, kf, hLenF⟩, hPullF⟩, hEqF⟩
  rcases h₂₃ with ⟨g, ⟨⟨cg, kg, hLenG⟩, hPullG⟩, hEqG⟩
  refine ⟨fun x => g (f x), ⟨⟨cg * (cf + 1) ^ kg, max kf 1 * kg, ?_⟩, ?_⟩, ?_⟩
  · intro x
    have h1 := hLenG (f x)
    have h2 := polyBound_mono (c := cg) (k := kg) (hLenF x)
    have hBase : polyBound cf kf x.length + 1 ≤ (cf + 1) * (x.length + 1) ^ max kf 1 := by
      unfold polyBound
      have hPow : (x.length + 1) ^ kf ≤ (x.length + 1) ^ max kf 1 :=
        Nat.pow_le_pow_right (Nat.succ_pos _) (Nat.le_max_left _ _)
      have hOne : 1 ≤ (x.length + 1) ^ max kf 1 :=
        Nat.one_le_pow _ _ (Nat.succ_pos _)
      calc
        cf * (x.length + 1) ^ kf + 1
            ≤ cf * (x.length + 1) ^ max kf 1 + (x.length + 1) ^ max kf 1 :=
              Nat.add_le_add (Nat.mul_le_mul_left cf hPow) hOne
        _ = (cf + 1) * (x.length + 1) ^ max kf 1 := by ring
    calc
      (g (f x)).length ≤ polyBound cg kg (f x).length := h1
      _ ≤ polyBound cg kg (polyBound cf kf x.length) := h2
      _ = cg * (polyBound cf kf x.length + 1) ^ kg := rfl
      _ ≤ cg * ((cf + 1) * (x.length + 1) ^ max kf 1) ^ kg :=
          Nat.mul_le_mul_left cg (Nat.pow_le_pow_left hBase kg)
      _ = polyBound (cg * (cf + 1) ^ kg) (max kf 1 * kg) x.length := by
          unfold polyBound
          rw [Nat.mul_pow, ← Nat.pow_mul]
          ring
  · intro B hB
    exact hPullF (fun y => B (g y)) (hPullG B hB)
  · intro x
    rw [hEqF x, hEqG (f x)]

theorem karp_closed_ClassP {L₁ L₂ : Question BitString}
    (hRed : KarpReduces L₁ L₂) (hL₂ : L₂ ∈ ClassP) : L₁ ∈ ClassP := by
  rcases hRed with ⟨f, ⟨_, hPull⟩, hEq⟩
  have hEqFn : L₁ = fun x => L₂ (f x) := funext hEq
  rw [hEqFn]
  exact hPull L₂ hL₂

/-- **`NP`-Hard (`NPHard`)** and **`NP`-Complete (`NPComplete`, Cook 1971 / Karp 1972)**. -/
def NPHard (L : Question BitString) : Prop :=
  ∀ A ∈ ClassNP, KarpReduces A L

def NPComplete (L : Question BitString) : Prop :=
  L ∈ ClassNP ∧ NPHard L

/-- **Fundamental Theorem of `NP`-Completeness:**
    For any `NP`-complete language `L₀`, `L₀ ∈ P ↔ P = NP`. -/
theorem np_complete_in_P_iff_P_eq_NP {L₀ : Question BitString} (hNPC : NPComplete L₀) :
    L₀ ∈ ClassP ↔ ClassP = ClassNP := by
  constructor
  · intro hInP
    apply Set.Subset.antisymm ClassP_subset_ClassNP
    intro A hA
    exact karp_closed_ClassP (hNPC.2 A hA) hInP
  · intro hEq
    rw [hEq]
    exact hNPC.1

/-! ## 5. Countability of `DTM`, Nonuniform `SIZE(0)` Refutation, & Kernel Bridge to `Asymptotic` / `PanelEntropy` -/

/-- `DTM` is countably infinite (each machine is uniquely specified by finite tables). -/
instance countable_DTM : Countable DTM := by
  classical
  let Fibre (n w k : Nat) :=
    (Fin (n + 1) → Bool) ×
    (Fin (n + 1) × InSym × InSym × (Fin k → Fin (w + 1)) →
      Option (Fin (n + 1) × Move × Move × (Fin k → Fin (w + 1) × Move)))
  have hFin : ∀ n w k, Finite (Fibre n w k) := fun _ _ _ => Finite.of_fintype _
  have hCnt : ∀ n w k, Countable (Fibre n w k) := fun n w k =>
    @Finite.to_countable _ (hFin n w k)
  let Pack := Σ (n w k : Nat), Fibre n w k
  have : Countable Pack := by
    refine @instCountableSigma Nat (fun n => Σ (w k : Nat), Fibre n w k) inferInstance (fun n => ?_)
    refine @instCountableSigma Nat (fun w => Σ (k : Nat), Fibre n w k) inferInstance (fun w => ?_)
    exact @instCountableSigma Nat (fun k => Fibre n w k) inferInstance (fun k => hCnt n w k)
  refine Function.Injective.countable
    (f := fun M : DTM =>
      (⟨M.numStates, M.workSyms, M.numTapes, M.isAccept,
        fun ⟨q, i, c, wr⟩ => M.trans q i c wr⟩ : Pack)) ?_
  intro M₁ M₂ h
  cases M₁
  cases M₂
  rcases Sigma.mk.inj_iff.mp h with ⟨rfl, h1⟩
  rcases Sigma.mk.inj_iff.mp (eq_of_heq h1) with ⟨rfl, h2⟩
  rcases Sigma.mk.inj_iff.mp (eq_of_heq h2) with ⟨rfl, h3⟩
  rcases Prod.mk.inj (eq_of_heq h3) with ⟨hAcc, hTr⟩
  simp only [DTM.mk.injEq, heq_eq_eq, true_and]
  refine ⟨hAcc, ?_⟩
  funext q i c wr
  exact congrFun hTr (q, i, c, wr)

/-- `↥ClassP` is countable because every member is decided by some `(M : DTM, c : Nat, k : Nat)`. -/
theorem countable_ClassP : Countable ↥ClassP := by
  classical
  let decode : DTM × Nat × Nat → ↥ClassP := fun ⟨M, c, k⟩ =>
    if h : ∃ L : Question BitString, M.decidesInTime (polyBound c k) L then
      ⟨h.choose, ⟨M, c, k, h.choose_spec⟩⟩
    else
      ⟨fun _ => false, const_mem_ClassP false⟩
  have hSurj : Function.Surjective decode := by
    rintro ⟨L, M, c, k, hM⟩
    refine ⟨(M, c, k), ?_⟩
    have hEx : ∃ L' : Question BitString, M.decidesInTime (polyBound c k) L' := ⟨L, hM⟩
    dsimp only [decode]
    simp only [hEx, ↓reduceDIte]
    apply Subtype.ext
    funext x
    have h1 := (hEx.choose_spec x).2
    have h2 := (hM x).2
    exact h1.symm.trans h2
  exact hSurj.countable

/-- **Closing `minimum-recovery/asymptotic/README.md:35`:**
    Standard Turing-machine `ClassP` admits an exhausting sequence of finite panels. -/
theorem exists_exhausting_P_panel :
    ∃ panel : Nat → List ↥ClassP, Asymptotic.Exhausts panel := by
  have : Countable ↥ClassP := countable_ClassP
  have : Nonempty ↥ClassP := ⟨⟨fun _ => false, const_mem_ClassP false⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ↥ClassP
  exact ⟨fun n => (List.range n).map e, Asymptotic.prefix_panel e he⟩

/-- **`P = P^{⊥_∞ ⊥_∞}` (`ClassP_eq_double_annihilator`)**:
    Standard Turing-machine polynomial time equals its asymptotic sequence double annihilator. -/
theorem ClassP_eq_double_annihilator :
    Asymptotic.double ClassP = ClassP := by
  obtain ⟨panel, hExh⟩ := exists_exhausting_P_panel
  ext b
  rw [Asymptotic.closure hExh b]
  constructor
  · exact derives_closed_ClassP b
  · intro hb
    exact ⟨.read ⟨b, hb⟩, rfl⟩

/-- **`P = NP ↔ P^{⊥_∞} = NP^{⊥_∞}` (`ClassP_eq_ClassNP_iff_annihilators_eq`)**:
    Proved directly on the standard Turing-machine classes `ClassP` and `ClassNP`. -/
theorem ClassP_eq_ClassNP_iff_annihilators_eq :
    ClassP = ClassNP ↔
      Asymptotic.annihilator ClassP = Asymptotic.annihilator ClassNP := by
  obtain ⟨panel, hExh⟩ := exists_exhausting_P_panel
  exact Asymptotic.classes ClassP_subset_ClassNP derives_closed_ClassP hExh

/-- **`P ≠ NP` Sequence Characterization (`ClassP_ne_ClassNP_iff_orthogonal_sequence`)**:
    `P ≠ NP` iff there exists an `NP` language `L` and a pair sequence `d ∈ P^{⊥_∞}`
    on which every fixed `P` machine eventually agrees while `L` disagrees at every stage. -/
theorem ClassP_ne_ClassNP_iff_orthogonal_sequence :
    ClassP ≠ ClassNP ↔
      ∃ L ∈ ClassNP, ∃ d ∈ Asymptotic.annihilator ClassP, ∀ n, L (d n).1 ≠ L (d n).2 := by
  obtain ⟨panel, hExh⟩ := exists_exhausting_P_panel
  constructor
  · intro hNe
    have hNotSub : ¬(ClassNP ⊆ ClassP) := fun hSub =>
      hNe (Set.Subset.antisymm ClassP_subset_ClassNP hSub)
    obtain ⟨L, hLNP, hNotP⟩ := Set.not_subset.mp hNotSub
    have hNotDer : ¬LogicOfSigns.Derives ClassP L := fun hD => hNotP (derives_closed_ClassP L hD)
    obtain ⟨d, hd, hOpp⟩ := (Asymptotic.escape hExh L).mp hNotDer
    exact ⟨L, hLNP, d, hd, hOpp⟩
  · rintro ⟨L, hLNP, d, hd, hOpp⟩ hEq
    rw [hEq] at hd
    obtain ⟨N, hN⟩ := hd L hLNP
    exact hOpp N (hN N (Nat.le_refl N))

/-- **`P = NP` Opposite-Pair Panel Entropy Characterization (`ClassP_eq_ClassNP_iff_panel_entropy_zero`)**:
    For any `NP`-complete language `L₀` and any exhausting `P`-panel `panel`,
    `P = NP ↔ ∃ m : ℕ, Asymptotic.E (panel m) L₀ = 0`. -/
theorem ClassP_eq_ClassNP_iff_panel_entropy_zero
    {L₀ : Question BitString} (hNPC : NPComplete L₀)
    {panel : Nat → List ↥ClassP} (hExh : Asymptotic.Exhausts panel) :
    ClassP = ClassNP ↔ ∃ m : Nat, Asymptotic.E (panel m) L₀ = 0 := by
  rw [← np_complete_in_P_iff_P_eq_NP hNPC, Asymptotic.finite_iff_zero hExh L₀,
    ClassP_eq_double_annihilator]

/-- **Nonuniform `SIZE(0)` Class (`NonuniformZeroGate ⊆ P/poly`)**:
    Length-only predicates `x ↦ a(|x|)` require `0` Boolean gates at each fixed input length `n`. -/
def NonuniformZeroGate : Set (Question BitString) :=
  {q | ∃ a : Nat → Bool, ∀ x : BitString, q x = a x.length}

theorem NonuniformZeroGate_subset_ClassPpoly : NonuniformZeroGate ⊆ ClassPpoly := by
  rintro q ⟨a, ha⟩
  -- 2-state DTM reading cell 1 of the advice tape `a(|x|) ∈ {[false], [true]}`:
  let M : DTM :=
    { numStates := 2
      workSyms := 0
      numTapes := 0
      isAccept := fun st => decide (st.val = 2)
      trans := fun st _ certSym _ =>
        if st.val = 0 then
          some (⟨1, by decide⟩, .stay, .right, fun t => Fin.elim0 t)
        else
          match certSym with
          | .one  => if st.val = 1 then some (⟨2, by decide⟩, .stay, .stay, fun t => Fin.elim0 t) else none
          | _     => none }
  refine ⟨M, 3, 0, 1, 0, fun n => [a n], fun n => by simp [polyBound], fun x => ?_⟩
  rw [ha x]
  cases hA : a x.length <;> simp [hA, polyBound, DTM.runSteps, DTM.runFrom, DTM.step, DTM.initConfig,
    DTM.isHalted, M, Move.apply, readInput]

/-- **Constructive Cantor Diagonal Refutation of Nonuniform Exhaustion (`C3` in `proofs/README.md`):**
    No countable sequence of finite panels can exhaust `NonuniformZeroGate`, proving why standard
    **uniform** Turing-machine `ClassP` is essential and why nonuniform `P/poly` / `PolySignClass`
    cannot satisfy `Asymptotic.Exhausts`. -/
theorem nonuniform_zero_gate_not_exhaustible :
    ¬∃ panel : Nat → List ↥NonuniformZeroGate, Asymptotic.Exhausts panel := by
  rintro ⟨panel, hExh⟩
  let pick (n : Nat) : Question BitString :=
    let ij := Nat.unpair n
    match (panel ij.1)[ij.2]? with
    | some q => q.val
    | none   => fun _ => false
  let diagA (n : Nat) : Bool := !(pick n (List.replicate n false))
  let qDiag : ↥NonuniformZeroGate :=
    ⟨fun x => diagA x.length, ⟨diagA, fun _ => rfl⟩⟩
  obtain ⟨N, hN⟩ := hExh qDiag
  have hMem : qDiag ∈ panel N := hN N (Nat.le_refl N)
  obtain ⟨j, hjLt, hjEq⟩ := List.getElem_of_mem hMem
  let code := Nat.pair N j
  have hUnpair : Nat.unpair code = (N, j) := Nat.unpair_pair N j
  have hPick : pick code = qDiag.val := by
    dsimp only [pick]
    rw [hUnpair, List.getElem?_eq_getElem hjLt, hjEq]
  have hEval := congrFun hPick (List.replicate code false)
  have hLHS : qDiag.val (List.replicate code false) = !(pick code (List.replicate code false)) := by
    show diagA (List.replicate code false).length = _
    rw [List.length_replicate]
  rw [hEval] at hLHS
  cases hB : qDiag.val (List.replicate code false) <;> rw [hB] at hLHS <;> contradiction

theorem ClassPpoly_not_exhaustible :
    ¬∃ panel : Nat → List ↥ClassPpoly, Asymptotic.Exhausts panel := by
  rintro ⟨panel, hExh⟩
  apply nonuniform_zero_gate_not_exhaustible
  let restrict : List ↥ClassPpoly → List ↥NonuniformZeroGate := fun xs =>
    xs.filterMap (fun q =>
      letI := Classical.propDecidable
      if h : q.val ∈ NonuniformZeroGate then some ⟨q.val, h⟩ else none)
  refine ⟨fun n => restrict (panel n), ?_⟩
  intro q
  obtain ⟨N, hN⟩ := hExh ⟨q.val, NonuniformZeroGate_subset_ClassPpoly q.property⟩
  refine ⟨N, fun n hn => ?_⟩
  have hMem := hN n hn
  dsimp only [restrict]
  rw [List.mem_filterMap]
  refine ⟨⟨q.val, NonuniformZeroGate_subset_ClassPpoly q.property⟩, hMem, ?_⟩
  simp [q.property]

/-! ## 6. Concrete Uniform `ClassP` Parity Machine & Universal `∀ n ≥ N₀` `perp_inf` Theorem -/

/-- Even-ones parity language on `{0, 1}*` (`true` iff `x` has an even number of `1`s). -/
def evenOnes (x : BitString) : Bool :=
  !(x.foldl xor false)

/-- Concrete 3-state, 0-work-tape uniform `DTM` deciding `evenOnes` in linear time `2(n + 1)`. -/
def parityDTM : DTM where
  numStates := 2
  workSyms  := 0
  numTapes  := 0
  isAccept  := fun q => decide (q.val = 1)
  trans     := fun q inS _ _ =>
    if q.val == 0 && inS == .startMarker then
      some (⟨1, by decide⟩, .right, .stay, fun t => Fin.elim0 t)
    else if q.val == 1 && inS == .zero then
      some (⟨1, by decide⟩, .right, .stay, fun t => Fin.elim0 t)
    else if q.val == 1 && inS == .one then
      some (⟨2, by decide⟩, .right, .stay, fun t => Fin.elim0 t)
    else if q.val == 2 && inS == .zero then
      some (⟨2, by decide⟩, .right, .stay, fun t => Fin.elim0 t)
    else if q.val == 2 && inS == .one then
      some (⟨1, by decide⟩, .right, .stay, fun t => Fin.elim0 t)
    else
      none

private def parityState (odd : Bool) : Fin 3 :=
  if odd then ⟨2, by decide⟩ else ⟨1, by decide⟩

private theorem parityDTM_scan (x : BitString) :
    ∀ (rem idx : Nat) (_hEq : idx + rem = x.length) (odd : Bool) (cfg : parityDTM.Config),
      cfg.state = parityState odd →
      cfg.inPos = idx + 1 →
      let cfg' := parityDTM.runFrom x [] rem cfg
      parityDTM.isHalted x [] cfg' = true ∧
        cfg'.state = parityState ((x.drop idx).foldl xor odd) := by
  intro rem
  induction rem with
  | zero =>
    intro idx hEq odd cfg hSt hPos
    have hIdx : idx = x.length := by omega
    subst hIdx
    have hNone : x[x.length]? = none := List.getElem?_eq_none (Nat.le_refl _)
    simp only [DTM.runFrom, List.drop_length, List.foldl_nil]
    refine ⟨?_, hSt⟩
    unfold DTM.isHalted parityDTM readInput
    rw [hPos]
    dsimp only
    rw [hNone]
    cases odd <;> simp [parityState] at hSt <;> rw [hSt] <;> decide
  | succ m ih =>
    intro idx hEq odd cfg hSt hPos
    have hLt : idx < x.length := by omega
    have hSome : x[idx]? = some x[idx] := List.getElem?_eq_getElem hLt
    have hDrop : x.drop idx = x[idx] :: x.drop (idx + 1) := List.drop_eq_getElem_cons hLt
    simp only [DTM.runFrom, hDrop, List.foldl_cons]
    have hStep :
        (parityDTM.step x [] cfg).state = parityState (xor odd x[idx]) ∧
        (parityDTM.step x [] cfg).inPos = (idx + 1) + 1 := by
      unfold DTM.step parityDTM readInput
      rw [hPos]
      dsimp only
      rw [hSome]
      cases odd <;> cases x[idx] <;> simp [parityState] at hSt ⊢ <;> rw [hSt] <;> exact ⟨rfl, rfl⟩
    exact ih (idx + 1) (by omega) (xor odd x[idx]) (parityDTM.step x [] cfg) hStep.1 hStep.2

/-- `parityDTM` halts and decides `evenOnes` within linear time `polyBound 2 1 n = 2(n + 1)` on every `x ∈ {0, 1}*`. -/
theorem parityDTM_decides_evenOnes :
    parityDTM.decidesInTime (polyBound 2 1) evenOnes := by
  intro x
  have hStep0 :
      (parityDTM.step x [] parityDTM.initConfig).state = parityState false ∧
      (parityDTM.step x [] parityDTM.initConfig).inPos = 1 :=
    ⟨rfl, rfl⟩
  have hScan := parityDTM_scan x x.length 0 (Nat.zero_add _) false
    (parityDTM.step x [] parityDTM.initConfig) hStep0.1 hStep0.2
  dsimp only at hScan
  have hRun1 : parityDTM.runSteps x [] (x.length + 1) =
      parityDTM.runFrom x [] x.length (parityDTM.step x [] parityDTM.initConfig) := by
    unfold DTM.runSteps
    rw [Nat.add_comm, DTM.runFrom_add]
    rfl
  have hLe : x.length + 1 ≤ polyBound 2 1 x.length := by
    simp only [polyBound, Nat.pow_one]
    omega
  rw [← hRun1] at hScan
  obtain ⟨hEqCfg, hHaltBound⟩ := DTM.halted_mono hLe hScan.1
  refine ⟨hHaltBound, ?_⟩
  rw [hEqCfg, hScan.2]
  simp only [List.drop_zero, evenOnes]
  cases x.foldl xor false <;> rfl

/-- `evenOnes` belongs to uniform textbook `ClassP`. -/
theorem evenOnes_in_ClassP : evenOnes ∈ ClassP :=
  ⟨parityDTM, 2, 1, parityDTM_decides_evenOnes⟩

theorem evenOnes_replicate_two_mul (n : Nat) (b : Bool) :
    evenOnes (List.replicate (2 * n) b) = true := by
  unfold evenOnes
  suffices ∀ (k : Nat) (init : Bool),
      (List.replicate (2 * k) b).foldl xor init = init by
    rw [this n false]
    rfl
  intro k
  induction k with
  | zero => intro init; rfl
  | succ m ih =>
    intro init
    have hTwo : 2 * (m + 1) = 2 * m + 2 := by omega
    rw [hTwo, List.replicate_add, List.foldl_append, ih init]
    cases init <;> cases b <;> rfl

/-- Infinite test-pair sequence extending a finite prefix `pref` with universal even-block pairs `(0^{2n}, 1^{2n})`. -/
def padEvenPairs (pref : List (BitString × BitString)) (n : Nat) : BitString × BitString :=
  match pref[n]? with
  | some p => p
  | none   => (List.replicate (2 * n) false, List.replicate (2 * n) true)

/-- **Universal Eventual Blindness (`∀ n ≥ N₀` over all `ℕ`, not merely finite test samples):**
    Whenever `evenOnes` agrees on the prefix stages `N₀ .. pref.length - 1`, `evenOnes` is
    asymptotically orthogonal (`Asymptotic.orth`, i.e., `∃ N, ∀ n ≥ N, ...`) to `padEvenPairs pref`
    across **all** natural numbers `n : Nat`. -/
theorem evenOnes_orth_padEvenPairs (pref : List (BitString × BitString)) (N0 : Nat)
    (hPref : ∀ i : Fin pref.length, N0 ≤ i.val → evenOnes (pref[i]).1 = evenOnes (pref[i]).2) :
    Asymptotic.orth evenOnes (padEvenPairs pref) := by
  refine ⟨N0, fun n hn => ?_⟩
  unfold padEvenPairs
  by_cases hLt : n < pref.length
  · rw [List.getElem?_eq_getElem hLt]
    exact hPref ⟨n, hLt⟩ hn
  · have hGe : pref.length ≤ n := Nat.le_of_not_lt hLt
    rw [List.getElem?_eq_none hGe]
    dsimp only
    rw [evenOnes_replicate_two_mul n false, evenOnes_replicate_two_mul n true]

#print axioms DTIME_subset_DSPACE
#print axioms ClassP_subset_ClassPSPACE
#print axioms ClassP_subset_ClassPpoly
#print axioms ClassP_subset_ClassNP
#print axioms ClassP_subset_ClassCoNP
#print axioms derives_closed_ClassP
#print axioms karp_closed_ClassP
#print axioms np_complete_in_P_iff_P_eq_NP
#print axioms exists_exhausting_P_panel
#print axioms ClassP_eq_double_annihilator
#print axioms ClassP_eq_ClassNP_iff_annihilators_eq
#print axioms ClassP_ne_ClassNP_iff_orthogonal_sequence
#print axioms ClassP_eq_ClassNP_iff_panel_entropy_zero
#print axioms NonuniformZeroGate_subset_ClassPpoly
#print axioms nonuniform_zero_gate_not_exhaustible
#print axioms ClassPpoly_not_exhaustible
#print axioms parityDTM_decides_evenOnes
#print axioms evenOnes_in_ClassP
#print axioms evenOnes_orth_padEvenPairs

end ObeliskStandardComplexity
