import Overlap

namespace Encounter
open Autonomous Overlap
open Persistent (V xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 8000000
set_option maxRecDepth 8000
abbrev State := Bank × X

-- Extensional identity under all possible future experiments. Experiments
-- may themselves be adaptive. Only their observable reports enter here.
def profile {S I O : Type} (report : I → S → O) (s : S) := fun i => report i s
theorem anonymous {S I O Z : Type} (report : I → S → O) (q : S → Z) :
    Reads (profile report) q ↔
    ∀ a b, (∀ i, report i a = report i b) → q a = q b := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h a b e => h a b (funext e),fun h a b e => h a b (congrFun e)⟩

-- If even the next state has exactly the same future in an autonomous
-- process, every later observation on that orbit is constant.
def orbit {S : Type} (f : S → S) (s : S) : Nat → S
  | 0 => s
  | n+1 => f (orbit f s n)
theorem silent {S Y : Type} (f : S → S) (read : S → Y) (s : S) :
    (∀ n, read (orbit f s n) = read (orbit f (f s) n)) ↔
    (∀ n, read (orbit f s n) = read s) := by
  have shift (n : Nat) : orbit f (f s) n = orbit f s (n+1) := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg f ih
  constructor
  · intro h n
    induction n with
    | zero => rfl
    | succ n ih => rw [← shift,← h]; exact ih
  · intro h n
    rw [shift,h,h]

-- A common initial history cannot explain away the different futures.
theorem disputed (p : X) :
    pair (bank 6) = pair (bank 0) ∧
    (run (bank 6,p) 1).2 = (run (bank 0,p) 1).2 ∧
    (run (bank 6,p) 2).2.1 = p.1 ∧ (run (bank 0,p) 2).2.1 ≠ p.1 := by
  simp only [run,hit,vis]
  refine ⟨rfl,rfl,?_⟩
  exact (by decide +kernel : ∀ a : V, xor (xor a 3) 3 = a ∧ xor (xor a 3) 1 ≠ a) p.1

-- No extra sensing wire. Inspect only vacancy of the existing history.
def blank (s : State) := decide (s.2.1 = 0)
def window (s : State) : Nat → List Bool
  | 0 => []
  | n+1 => blank s :: window (tick s) n
def trace (i : Fin 7) (v : V) : Nat → List Bool
  | 0 => []
  | n+1 => decide (v = 0) :: trace (next i) (xor v (cmd i)) n

theorem observe (i : Fin 7) (p : X) (n : Nat) :
    window (bank i,p) n = trace i p.1 n := by
  induction n generalizing i p with
  | zero => rfl
  | succ n ih => rw [window,trace,hit,ih,vis]; rfl

theorem consecutive (i : Fin 7) (p : X) :
    window (bank i,p) 6 ≠ window (tick (bank i,p)) 6 := by
  rw [hit,observe,observe,vis]
  exact (by decide +kernel : ∀ j a, trace j a 6 ≠ trace (next j) (xor a (cmd j)) 6) i p.1

theorem short : ∃ i : Fin 7, ∃ a : V, trace i a 5 = trace (next i) (xor a (cmd i)) 5 :=
  by decide +kernel

theorem differentStarts (p q : X) :
    window (bank 6,p) 7 ≠ window (bank 0,q) 7 := by
  rw [observe,observe]
  exact (by decide +kernel : ∀ a b, trace 6 a 7 ≠ trace 0 b 7) p.1 q.1
theorem sixCanAgree : trace 6 1 6 = trace 0 1 6 := by decide +kernel

end Encounter

namespace Encounter
open Autonomous Overlap
open Persistent (V xor)
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
set_option maxHeartbeats 8000000

-- Optional explicit detector. Append the seven mixed signals to a separate
-- output on both sides of the ordinary relay. No phase variable, no naming
-- of active participants, no inspection of hidden slots.
def add (s : Bank) (d : X) := (pulses s).foldl put d
def sub (s : Bank) (d : X) := (pulses s).foldr (fun i q => unput q i) d
def instrument (z : State × X) :=
  let y := tick z.1
  (y,add y.1 (add z.1.1 z.2))
def reverseInstrument (z : State × X) :=
  let y := undoTick z.1
  (y,sub y.1 (sub z.1.1 z.2))

theorem instrumentLaw (z : State × X) :
    (instrument z).1 = tick z.1 ∧
    reverseInstrument (instrument z) = z ∧ instrument (reverseInstrument z) = z := by
  have inv (s : Bank) (d : X) : sub s (add s d) = d ∧ add s (sub s d) = d :=
    reverseFold put unput (fun q h => ⟨four q h,four q h⟩) (pulses s) d
  simp only [instrument,reverseInstrument,(Overlap.reversible _).1,(Overlap.reversible _).2,
    (inv _ _).1,(inv _ _).2,and_self]

theorem detector (i : Fin 7) (p : X) (h : V) :
    (instrument ((bank i,p),(0,h))).2.1 = 0 ↔ i = 6 := by
  have adds (j : Fin 7) (q : X) : add (bank j) q = put q (cmd j) :=
    congrArg Prod.snd (hit j q)
  simp only [instrument,hit,adds,vis]
  exact (by decide +kernel : ∀ j, xor (xor 0 (cmd j)) (cmd (next j)) = 0 ↔ j = 6) i

-- Behavioral change every time. The proof does not need the detector.
def state (p : X) (n : Nat) := run (bank 0,p) n
def readings (p : X) (n : Nat) := window (state p n) 6
theorem alwaysNew (p : X) (n : Nat) : readings p n ≠ readings p (n+1) := by
  obtain ⟨y,hy⟩ := forever 0 p n
  unfold readings state
  rw [run,hy]
  exact consecutive _ _

-- Only count steps which change the report. Classical equality on reports
-- is used for a mathematical count, not a program running inside the circuit.
open Classical in
noncomputable def changes {Y : Type} (r : Nat → Y) : Nat → Nat
  | 0 => 0
  | n+1 => if r n = r (n+1) then changes r n else changes r n + 1

theorem genuine {Y : Type} (p : X) (r : State → Y)
    (enough : ∀ a b, r a = r b → window a 6 = window b 6) (n : Nat) :
    changes (r ∘ state p) n = n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have diff : (r ∘ state p) n ≠ (r ∘ state p) (n+1) :=
      fun e => alwaysNew p n (enough _ _ e)
    rw [changes,ite_eq_right diff,ih]

-- Even granting every possible deterministic future test cannot recover
-- the parity of genuine changes. Here the observer gets the entire state.
theorem stillLost {Y : Type} (p : X) (r : State → Y)
    (enough : ∀ a b, r a = r b → window a 6 = window b 6) :
    ¬ Reads (state p) (fun n => Count.alt (changes (r ∘ state p) n)) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres (state p)
    (fun n => Count.alt (changes (r ∘ state p) n))).mp h 1 8 (periodic p 1).symm
  rw [genuine p r enough,genuine p r enough] at e
  exact (by decide : Count.alt 1 ≠ Count.alt 8) e

-- General test for whether the parity of real changes is present in reports.
open Classical in
theorem color {Y : Type} (r : Nat → Y) :
    Reads r (fun n => Count.alt (changes r n)) ↔
    ∃ paint : {y // ∃ n, r n = y} → Bool, ∀ n, r n ≠ r (n+1) →
      paint ⟨r (n+1),n+1,rfl⟩ = !(paint ⟨r n,n,rfl⟩) := by
  constructor
  · rintro ⟨paint,h⟩
    refine ⟨paint,fun n ne => ?_⟩
    rw [h (n+1),h n]
    simp only [changes,ne,↓reduceIte,Count.alt]
  · rintro ⟨paint,h⟩
    let c := fun n => paint ⟨r n,n,rfl⟩
    have eq (n : Nat) : c n = (c 0 ^^ Count.alt (changes r n)) := by
      induction n with
      | zero => simp [changes,Count.alt]
      | succ n ih =>
        by_cases e : r n = r (n+1)
        · have st : c n = c (n+1) := congrArg paint (Subtype.ext e)
          rw [← st,changes,ite_eq_left e,ih]
        · have sw : c (n+1) = !(c n) := h n e
          rw [sw,changes,ite_eq_right e,Count.alt,ih]
          exact (by decide : ∀ x y : Bool, (!(x ^^ y)) = (x ^^ (!y))) _ _
    apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro n m a
    have b : c n = c m := congrArg paint (Subtype.ext a)
    rw [eq n,eq m] at b
    exact (by decide : ∀ i j k : Bool, (i ^^ j) = (i ^^ k) → j = k) _ _ _ b
end Encounter

-- Two hidden carriers exchange roles forever while their complete relational
-- response stays fixed. This extra carrier model tests the identity criterion.
namespace Encounter
open Overlap
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads)
def exchange (s : Bool × Pair) := (!s.1,s.2)
theorem invisible (p : Pair) :
    (∀ b, exchange (exchange (b,p)) = (b,p) ∧ exchange (b,p) ≠ (b,p)) ∧
    ¬ Reads (fun b : Bool => fun n => (orbit exchange (b,p) n).2) id := by
  have unchanged (b : Bool) (n : Nat) : (orbit exchange (b,p) n).2 = p := by
    induction n with
    | zero => rfl
    | succ n h => exact h
  refine ⟨fun b => by cases b <;> simp [exchange],fun h => ?_⟩
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres
    (fun b : Bool => fun n => (orbit exchange (b,p) n).2) id).mp h false true
      (funext fun n => (unchanged false n).trans (unchanged true n).symm))
end Encounter
#print axioms Encounter.anonymous
#print axioms Encounter.silent
#print axioms Encounter.disputed
#print axioms Encounter.consecutive
#print axioms Encounter.short
#print axioms Encounter.differentStarts
#print axioms Encounter.sixCanAgree
#print axioms Encounter.instrumentLaw
#print axioms Encounter.detector
#print axioms Encounter.alwaysNew
#print axioms Encounter.stillLost
#print axioms Encounter.color
#print axioms Encounter.invisible
