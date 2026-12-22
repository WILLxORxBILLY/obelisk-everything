import Autonomous
import Count

namespace Overlap
open Autonomous
open Persistent (V F)
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return
set_option maxHeartbeats 15000000
set_option maxRecDepth 10000

-- Four left and three right registers. p is the separate continuing record.
structure Bank where
  a : X
  b : X
  c : X
  d : X
  e : X
  f : X
  g : X
  deriving DecidableEq

-- Transfer the active value u into an idle slot v, using the other field t.
-- On the orbit, v becomes active before u is restored. No guard is used.
def send (u v t : X) : X × X :=
  let w := put v (F u.1 t.1)
  (unput u (F w.1 t.1),w)
def back (u v t : X) : X × X :=
  let w := put u (F v.1 t.1)
  (w,unput v (F w.1 t.1))

-- The index here unrolls fixed wiring. It is never in the state.
def stage (op : X → X → X → X × X) (s : Bank) : Fin 8 → Bank
  | 0 => let z := op s.g s.f s.a
         { s with g := z.1, f := z.2 }
  | 1 => let z := op s.d s.a s.g
         { s with d := z.1, a := z.2 }
  | 2 => let z := op s.f s.g s.d
         { s with f := z.1, g := z.2 }
  | 3 => let z := op s.e s.f s.d
         { s with e := z.1, f := z.2 }
  | 4 => let z := op s.c s.d s.e
         { s with c := z.1, d := z.2 }
  | 5 => let z := op s.b s.c s.e
         { s with b := z.1, c := z.2 }
  | 6 => let z := op s.a s.b s.e
         { s with a := z.1, b := z.2 }
  | 7 => let z := op s.f s.e s.a
         { s with f := z.1, e := z.2 }

theorem inv (s : Bank) (i : Fin 8) :
    stage back (stage send s i) i = s ∧ stage send (stage back s i) i = s := by
  have cases8 : ∀ j : Fin 8, j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 ∨ j = 6 ∨ j = 7 := by decide
  rcases cases8 i with rfl|rfl|rfl|rfl|rfl|rfl|rfl|rfl <;> simp only [stage,back,send,unput,four,and_self]

def route : List (Fin 8) := [0,1,2,3,4,5,6,7]
def relay (s : Bank) := route.foldl (stage send) s
def pulses (s : Bank) : List V :=
  [F s.a.1 s.e.1, F s.b.1 s.e.1, F s.c.1 s.e.1, F s.d.1 s.e.1, F s.d.1 s.f.1, F s.d.1 s.g.1, F s.a.1 s.g.1]
def tick (s : Bank × X) := (relay s.1,(pulses s.1).foldl put s.2)
def undoTick (s : Bank × X) :=
  let t := route.foldr (fun k r => stage back r k) s.1
  (t,(pulses t).foldr (fun i p => unput p i) s.2)

theorem reverseFold {Y Z : Type} (f g : Y → Z → Y)
    (h : ∀ y z, g (f y z) z = y ∧ f (g y z) z = y) (l : List Z) (y : Y) :
    l.foldr (fun z a => g a z) (l.foldl f y) = y ∧
    l.foldl f (l.foldr (fun z a => g a z) y) = y := by
  induction l generalizing y with
  | nil => exact ⟨rfl,rfl⟩
  | cons z l ih =>
    simp only [List.foldr_cons,List.foldl_cons,(ih (f y z)).1,(h y z).1,
      (h (List.foldr (fun z a => g a z) y l) z).2,(ih y).2,and_self]

theorem reversible (s : Bank × X) : undoTick (tick s) = s ∧ tick (undoTick s) = s := by
  have gates := reverseFold (stage send) (stage back) inv route
  have pp := reverseFold put unput (fun y z => ⟨four y z,four y z⟩)
  simp only [undoTick,tick,relay,(gates _).1,(gates _).2,(pp _ _).1,(pp _ _).2,and_self]

-- Proof coordinates for the seven reachable active pairs.
def slot (t : V) : X := (t,0)
def bank : Fin 7 → Bank
  | 0 => ⟨slot 1,slot 0,slot 0,slot 0,slot 2,slot 0,slot 0⟩
  | 1 => ⟨slot 0,slot 3,slot 0,slot 0,slot 2,slot 0,slot 0⟩
  | 2 => ⟨slot 0,slot 0,slot 1,slot 0,slot 2,slot 0,slot 0⟩
  | 3 => ⟨slot 0,slot 0,slot 0,slot 3,slot 2,slot 0,slot 0⟩
  | 4 => ⟨slot 0,slot 0,slot 0,slot 3,slot 0,slot 1,slot 0⟩
  | 5 => ⟨slot 0,slot 0,slot 0,slot 3,slot 0,slot 0,slot 2⟩
  | 6 => ⟨slot 1,slot 0,slot 0,slot 0,slot 0,slot 0,slot 2⟩

def next (i : Fin 7) := i+1
def cmd : Fin 7 → V
  | 1 | 3 | 5 => 1
  | 4 => 2
  | _ => 3
theorem advance : ∀ i, relay (bank i) = bank (next i) := by decide +kernel
theorem fire : ∀ i, (pulses (bank i)).filter (· != 0) = [cmd i] := by decide +kernel


-- Live handoff even on arbitrary hidden backgrounds. The incoming loan
-- exists after the first write, while the outgoing register is still live.
theorem transfer : ∀ u t a b h : V, u ≠ 0 → t ≠ 0 → u ≠ t →
    let old := put (0,a) u
    let new := put (0,b) (F old.1 t)
    new.1 ≠ 0 ∧ old.1 ≠ 0 ∧
    send old (0,b) (t,h) = ((0,a),new) ∧ new.1 = F u t := by decide +kernel

def atWire (s : Bank) : Fin 7 → X
  | 0 => s.a
  | 1 => s.b
  | 2 => s.c
  | 3 => s.d
  | 4 => s.e
  | 5 => s.f
  | _ => s.g

def held : Fin 7 → Fin 7
  | 0 | 1 | 2 => 4
  | 3 | 4 => 3
  | 5 => 6
  | _ => 0

def before (i : Fin 7) (j : Fin 8) := (route.take j.val).foldl (stage send) (bank i)
def firstWrite (u v t : X) := (u,put v (F u.1 t.1))
theorem shared : ∀ i : Fin 7,
    (atWire (bank i) (held i)).1 ≠ 0 ∧
    atWire (bank (next i)) (held i) = atWire (bank i) (held i) ∧
    ∀ j : Fin 8, let s := before i j
    atWire s (held i) = atWire (bank i) (held i) ∧
    atWire (stage firstWrite s j) (held i) = atWire (bank i) (held i) := by decide +kernel

theorem released : ∀ j : Fin 7, ∃ i : Fin 7,
    atWire (bank i) j = slot 0 ∧ (atWire (bank (next i)) j).1 ≠ 0 := by decide +kernel

theorem hit (i : Fin 7) (p : X) :
    tick (bank i,p) = (bank (next i),put p (cmd i)) := by
  have drop (l : List V) (x : X) :
      l.foldl put x = (l.filter (· != 0)).foldl put x := by
    induction l generalizing x with
    | nil => rfl
    | cons a l ih =>
      by_cases h : a = 0
      · subst a
        exact ih x
      · simpa [h] using ih (put x a)
  change (relay (bank i),(pulses (bank i)).foldl put p) = _
  rw [advance,drop,fire]
  rfl

def run (s : Bank × X) : Nat → Bank × X
  | 0 => s
  | n+1 => tick (run s n)
def phase (i : Fin 7) : Nat → Fin 7
  | 0 => i
  | n+1 => next (phase i n)
theorem forever (i : Fin 7) (p : X) (n : Nat) :
    ∃ y, run (bank i,p) n = (bank (phase i n), y) := by
  induction n with
  | zero => exact ⟨p,rfl⟩
  | succ n ih =>
    obtain ⟨y,hy⟩ := ih
    rw [run,hy,hit]
    exact ⟨_,rfl⟩

theorem lap (p : X) : run (bank 0,p) 7 = (bank 0,p) := by
  simp only [run,hit]
  exact Prod.ext rfl ((by decide +kernel : ∀ a b : V,
    put (put (put (put (put (put (put (a,b) 3) 1) 3) 1) 2) 1) 3 = (a,b)) p.1 p.2)

theorem periodic (p : X) (n : Nat) :
    run (bank 0,p) (n+7) = run (bank 0,p) n := by
  induction n with
  | zero => exact lap p
  | succ n ih => exact congrArg tick ih

theorem lost (p : X) :
    ¬ Reads (run (bank 0,p)) Count.alt := by
  intro h
  exact (by decide : Count.alt 8 ≠ Count.alt 1)
    ((Obelisk.recovery_iff_constant_on_fibres (run (bank 0,p)) Count.alt).mp h 8 1 (periodic p 1))

end Overlap

namespace Overlap
open Persistent (V F rot)
open ObeliskV6.Bridges.ExchangeSelectors.Return (Reads X)

abbrev Pair := V × V
def valid (p : Pair) : Prop := p.1 ≠ 0 ∧ p.2 ≠ 0 ∧ p.1 ≠ p.2
def stays (p q : Pair) : Prop := p.1 = q.1 ∨ p.2 = q.2
def direction (p : Pair) := decide (rot p.1 = p.2)
def repeatLabel (p q : Pair) := decide (F p.1 p.2 = F q.1 q.2)

theorem change (p q : Pair) (a : valid p) (b : valid q) (s : stays p q) :
    direction q = ((!direction p) ^^ repeatLabel p q) := by
  have tab : ∀ i j k l : V,
      (i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j) → (k ≠ 0 ∧ l ≠ 0 ∧ k ≠ l) →
      (i = k ∨ j = l) →
      direction (k,l) = ((!direction (i,j)) ^^ repeatLabel (i,j) (k,l)) := by decide +kernel
  exact tab _ _ _ _ a b s

def missed (w : Nat → Pair) : Nat → Bool
  | 0 => false
  | n+1 => missed w n ^^ repeatLabel (w n) (w (n+1))

theorem accounting (w : Nat → Pair) (a : ∀ n, valid (w n))
    (s : ∀ n, stays (w n) (w (n+1))) (n : Nat) :
    direction (w n) = (direction (w 0) ^^ Count.alt n ^^ missed w n) := by
  induction n with
  | zero => simp [Count.alt,missed]
  | succ n ih =>
    rw [change _ _ (a n) (a (n+1)) (s n),ih,Count.alt,missed]
    exact (by decide : ∀ x y z t : Bool,
      ((!(x ^^ y ^^ z)) ^^ t) = (x ^^ (!y) ^^ (z ^^ t))) _ _ _ _

-- At a known start, any sensor retaining the current ordered pair
-- loses exactly the same distinctions for parity and for missed.
theorem criterion {Y : Type} (w : Nat → Pair) (a : ∀ n, valid (w n))
    (s : ∀ n, stays (w n) (w (n+1))) (r : Nat → Y)
    (see : ∀ n m, r n = r m → w n = w m) :
    Reads r Count.alt ↔ Reads r (missed w) := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres,Obelisk.recovery_iff_constant_on_fibres]
  have same (n m : Nat) (h : r n = r m) :
      Count.alt n = Count.alt m ↔ missed w n = missed w m := by
    have ex := congrArg direction (see n m h)
    rw [accounting w a s n,accounting w a s m] at ex
    exact (by decide : ∀ b i j k l : Bool, (b ^^ i ^^ j) = (b ^^ k ^^ l) →
      (i = k ↔ j = l)) _ _ _ _ _ ex
  exact ⟨fun h n m e => (same n m e).mp (h n m e),fun h n m e => (same n m e).mpr (h n m e)⟩

theorem strict (w : Nat → Pair) (a : ∀ n, valid (w n))
    (s : ∀ n, stays (w n) (w (n+1))) (fresh : ∀ n, w n ≠ w (n+1)) :
    Reads w Count.alt := by
  have no : ∀ n, repeatLabel (w n) (w (n+1)) = false := by
    intro n
    have tab : ∀ i j k l : V, (i ≠ 0 ∧ j ≠ 0 ∧ i ≠ j) → (k ≠ 0 ∧ l ≠ 0 ∧ k ≠ l) →
      (i = k ∨ j = l) → (i,j) ≠ (k,l) → repeatLabel (i,j) (k,l) = false := by decide +kernel
    exact tab _ _ _ _ (a n) (a (n+1)) (s n) (fresh n)
  have even (n : Nat) : missed w n = false := by
    induction n with
    | zero => rfl
    | succ n h => rw [missed,h,no]; rfl
  apply (criterion w a s w (fun _ _ e => e)).mpr
  exact (Obelisk.recovery_iff_constant_on_fibres w (missed w)).mpr
    fun n m _ => (even n).trans (even m).symm

def pair (z : Bank) : Pair :=
  (([z.a,z.b,z.c,z.d].map Prod.fst).foldl Persistent.xor 0,
   ([z.e,z.f,z.g].map Prod.fst).foldl Persistent.xor 0)
theorem exception : ∀ i : Fin 7,
    let a := pair (bank i)
    let b := pair (bank (next i))
    (a.1 ≠ 0 ∧ a.2 ≠ 0 ∧ a.1 ≠ a.2) ∧ (a.1 = b.1 ∨ a.2 = b.2) ∧
    (repeatLabel a b = true ↔ i = 6) := by decide +kernel

end Overlap
#print axioms Overlap.reversible
#print axioms Overlap.transfer
#print axioms Overlap.shared
#print axioms Overlap.released
#print axioms Overlap.fire
#print axioms Overlap.forever
#print axioms Overlap.periodic
#print axioms Overlap.lost
#print axioms Overlap.criterion
#print axioms Overlap.strict
#print axioms Overlap.exception

namespace Overlap
open Autonomous
open ObeliskV6.Bridges.ExchangeSelectors.Return (X Reads)
-- On the actual trajectory a productive stage opens a new loan
-- and closes an old one. The other stages have no effect.
def cleanStage (u v t : X) : Bool :=
  let w := put v (Persistent.F u.1 t.1)
  if w = v then decide (Persistent.F w.1 t.1 = 0)
  else decide (u.1 ≠ 0 ∧ t.1 ≠ 0 ∧ v = slot 0 ∧ w.1 ≠ 0 ∧
    w.1 ≠ t.1 ∧ u.1 ≠ t.1 ∧ (send u v t).1 = slot 0)

def stagesOK (s : Bank) : Fin 8 → Bool
  | 0 => cleanStage s.g s.f s.a
  | 1 => cleanStage s.d s.a s.g
  | 2 => cleanStage s.f s.g s.d
  | 3 => cleanStage s.e s.f s.d
  | 4 => cleanStage s.c s.d s.e
  | 5 => cleanStage s.b s.c s.e
  | 6 => cleanStage s.a s.b s.e
  | 7 => cleanStage s.f s.e s.a
theorem handoffs : ∀ i : Fin 7,
    (∀ j, stagesOK (before i j) j = true) ∧
    (route.filter (fun j => stage send (before i j) j != before i j)).length =
      (if i = 6 then 2 else 1) := by decide +kernel

def live (n : Nat) := pair (bank (phase 0 n))
theorem validLive (n : Nat) : valid (live n) := (exception (phase 0 n)).1
theorem staysLive (n : Nat) : stays (live n) (live (n+1)) := (exception (phase 0 n)).2.1

theorem cost (p : X) :
    let r := run (bank 0,p)
    Reads (fun n => (r n,missed live n)) Count.alt ∧
    ∀ (Z : Type) (tag : Nat → Z), Reads (fun n => (r n,tag n)) Count.alt → tag 1 ≠ tag 8 := by
  intro r
  constructor
  · have see (n : Nat) : pair (r n).1 = live n := by
      obtain ⟨y,h⟩ := forever 0 p n
      unfold r
      rw [h]
      rfl
    apply (criterion live validLive staysLive (fun n => (r n,missed live n)) ?_).mpr
    · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun _ _ e => congrArg Prod.snd e
    · intro n m e
      rw [← see n,← see m,show r n = r m from congrArg Prod.fst e]
  · intro Z tag h e
    exact (by decide : Count.alt 1 ≠ Count.alt 8)
      ((Obelisk.recovery_iff_constant_on_fibres (fun n => (r n,tag n)) Count.alt).mp
        h 1 8 (Prod.ext (periodic p 1).symm e))
end Overlap
#print axioms Overlap.handoffs
#print axioms Overlap.cost
