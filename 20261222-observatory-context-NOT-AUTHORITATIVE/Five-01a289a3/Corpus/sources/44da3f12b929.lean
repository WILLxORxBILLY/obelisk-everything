import Obelisk.Readings.Handoff
import ObeliskV6.Bridges.TwoBoundaryReadings

/-! The choice of a four-by-three register bank and this handoff schedule fixes the counted transfers. -/

namespace ObeliskV6.Bridges.LiveRelay
open Obelisk.Readings.MixedWrites Obelisk.Readings.OddPersistence
namespace During
open Persistent Retain
open ObeliskV6.Bridges.ExchangeSelectors
open ObeliskV6.Bridges.ExchangeSelectors.Joint
open ObeliskV6.Bridges.CosetTransport (Table Dec)
set_option maxHeartbeats 6000000
set_option synthInstance.maxSize 4096

-- Read-only ports left l and right r. Mutable wires left p,e and right d.
-- Only mixed writes. A command input is the mixed result on its own ports.
abbrev Bank := H × H × H
def tick (l r : V) (s : Bank) : Bank :=
  (s.1,push s.2.1 (F l r),push s.2.2 (F l r))
def pulse (l r : V) (s : Bank) : Bank :=
  let (p,e,d) := s
  (push (push (push p (F e.1 d.1)) (F l d.1)) (F e.1 r),e,d)
def letter (i : Key) : V := if i = 0 then 1 else if i = 1 then 2 else 3
def run (l r : V) : Path → Bank → Bank
  | [], s => pulse l r s
  | i::w, s =>
    let t := tick l r
    let u := run l r w (t (push s.1 (letter i),s.2))
    t (t (t u))

def left (i : Fin 6) := (xy i).2
def right (i : Fin 6) := (xy i).1
def markZ (i : Fin 6) := F (left i) (right i)
def mask (i : Fin 6) (b : Bool) : V := if b then markZ i else 0
def toggle : Path → Bool → Bool
  | [], b => b
  | _::w,b => toggle w (!b)
def plain : Path → H → H
  | [], p => p
  | k::w,p => plain w (push p (letter k))
def effect (i : Fin 6) (b : Bool) (p : H) := if b then finish p i else p

theorem base (i : Fin 6) (b : Bool) (p e d : H)
    (he : e.1 = mask i b) (hd : d.1 = mask i b) :
    pulse (left i) (right i) (p,e,d) = (effect i b p,e,d) := by
  simp only [pulse,he,hd]
  cases b
  · simp [mask,effect,F]
    have idle : ∀ h : H, push h 0 = h := Positive.model.idle
    rw [idle,idle,idle]
  · have h : ∀ j : Fin 6, F (mask j true) (mask j true) = Emergence.first (seed j) ∧
        F (left j) (mask j true) = Emergence.second (seed j) ∧
        F (mask j true) (right j) = Emergence.third (seed j) := by decide +kernel
    rw [(h i).1,(h i).2.1,(h i).2.2]
    rfl

theorem clean (i : Fin 6) (w : Path) (b : Bool) (p e d : H)
    (he : e.1 = mask i b) (hd : d.1 = mask i b) :
    run (left i) (right i) w (p,e,d) =
    (effect i (toggle w b) (plain w p),e,d) := by
  induction w generalizing b p e d with
  | nil => exact base i b p e d he hd
  | cons k w ih =>
    have next (h : H) (a : h.1 = mask i b) :
        (push h (markZ i)).1 = mask i (!b) := by
      change xor h.1 (markZ i) = _
      rw [a]
      exact (by decide +kernel : ∀ j c, xor (mask j c) (markZ j) = mask j (!c)) i b
    simp only [run,tick]
    have recStep := ih (!b) (push p (letter k)) _ _ (next e he) (next d hd)
    unfold markZ at recStep
    rw [recStep]
    rw [(persistent e (F (left i) (right i)) 0 0).1,(persistent d (F (left i) (right i)) 0 0).1]
    rfl

abbrev mul := Obelisk.Readings.ClosureMemory.H
-- The fixed detector discards the low hidden bit.
def read (p : H) : Fin 8 :=
  let q : Fin 8 := if p.1 = 0 then 0 else if p.1 = 1 then 1 else if p.1 = 2 then 4 else 5
  if p.2.val < 2 then q else mul q 2
def sign (i : Fin 6) (b : Bool) : Fin 8 := if (!sense i && b) then 2 else 0
theorem readStep : ∀ a b : V, ∀ k : Key,
    read (push (a,b) (letter k)) = mul (wired false k) (read (a,b)) := by decide +kernel
theorem readEnd (i : Fin 6) (b : Bool) (p : H) :
    read (effect i b p) = mul (sign i b) (read p) := by
  rcases p with ⟨a,c⟩
  cases b
  · exact (by decide +kernel : ∀ j x y, read (x,y) = mul (sign j false) (read (x,y))) i a c
  · change read (finish (a,c) i) = _
    rw [closure]
    exact (by decide +kernel : ∀ j x y,
      read (x,xor y (if sense j then 1 else 3)) = mul (sign j true) (read (x,y))) i a c

theorem assoc : ∀ x y z, mul (mul x y) z = mul x (mul y z) := by decide +kernel
theorem law (i : Fin 6) (w : Path) (b : Bool) (p : H) :
    read (effect i (toggle w b) (plain w p)) =
      mul (away true (wired (!sense i)) w.reverse) (mul (sign i b) (read p)) := by
  induction w generalizing b p with
  | nil =>
    rw [readEnd]
    exact (by decide +kernel : ∀ x, x = mul 0 x) _
  | cons k w ih =>
    have app (v : Path) (s : Send) :
        away true s (v ++ [k]) = mul (away true s v) (s k) := by
      induction v with
      | nil => exact (by decide +kernel : ∀ x, mul x 0 = mul 0 x) (s k)
      | cons a v h =>
        rw [List.cons_append,away,h,away]
        exact (assoc _ _ _).symm
    rw [toggle,plain,ih,List.reverse_cons,app,assoc,readStep]
    exact congrArg (mul _) ((by decide +kernel : ∀ j t a x,
      mul (sign j (!t)) (mul (wired false a) x) =
      mul (wired (!sense j) a) (mul (sign j t) x)) i _ k _)

-- Same ports. Only the last two writes into p exchange temporal order.
def later (l r : V) (s : Bank) : Bank :=
  let (p,e,d) := s
  (push (push (push p (F e.1 d.1)) (F e.1 r)) (F l d.1),e,d)
def back (l r : V) : Path → Bank → Bank
  | [], s => later l r s
  | i::w, s =>
    let t := tick l r
    let u := back l r w (t (push s.1 (letter i),s.2))
    t (t (t u))

def flip (s : Bank) : Bank := (s.1,s.2.2,s.2.1)
theorem exchange (l r : V) (w : Path) (s : Bank) :
    back l r w s = flip (run r l w (flip s)) := by
  have comm : ∀ x y : V, F x y = F y x := by decide +kernel
  induction w generalizing s with
  | nil =>
    rcases s with ⟨p,e,d⟩
    simp only [back,later,flip,run,pulse]
    rw [comm d.1 e.1,comm r e.1,comm d.1 l]
  | cons k w ih =>
    simp only [back,ih,flip,tick,run,comm r l]

-- Order is an index of schedules, never stored in a bank.
def experiment (rev : Bool) (w : Path) (p : H) (e d : V) :=
  (if rev then back else run) 2 1 w.reverse (p,(0,e),(0,d))
def trial (rev : Bool) : Fin 6 := if rev then 3 else 0
theorem restored (rev : Bool) (w : Path) (p : H) (e d : V) :
    experiment rev w p e d =
      (effect (trial rev) (toggle w.reverse false) (plain w.reverse p),(0,e),(0,d)) := by
  cases rev
  · exact clean 0 w.reverse false p (0,e) (0,d) rfl rfl
  · change back 2 1 _ _ = _
    rw [exchange]
    exact congrArg flip (clean 3 w.reverse false p (0,d) (0,e) rfl rfl)

def result (rev : Bool) (p : H) (e d : V) (w : Path) :=
  read (experiment rev w p e d).1

theorem exactResult (rev : Bool) (p : H) (e d : V) (w : Path) :
    result rev p e d w = mul (away true (wired rev) w) (read p) := by
  unfold result
  rw [restored]
  simp only [law,List.reverse_reverse]
  rw [show (!sense (trial rev)) = rev by cases rev <;> rfl,
      show sign (trial rev) false = 0 by cases rev <;> rfl]
  exact congrArg (mul _) ((by decide +kernel : ∀ x, mul 0 x = x) _)

theorem comparisons (rev : Bool) (p : H) (e d : V) (u v : Path) :
    result rev p e d u = result rev p e d v ↔
    away true (wired rev) u = away true (wired rev) v := by
  rw [exactResult,exactResult]
  exact (by decide +kernel : ∀ a b x, mul a x = mul b x ↔ a = b) _ _ _

theorem test (rev : Bool) (p : H) (e d : V) :
    (result rev p e d [2] = result rev p e d [0,1] ↔ rev = false) ∧
    (result rev p e d [2] = result rev p e d [1,0] ↔ rev = true) := by
  rw [comparisons,comparisons]
  cases rev <;> decide +kernel

-- A single fixed legal kit suffices on the emitted word.
def extra (rev : Bool) : Path := if rev then [0,1,2] else [1,0,2]
def emitted (rev : Bool) (w : Path) :=
  (if toggle w.reverse false then extra rev else []) ++ w
theorem oneKit {A : Dec} (tab : Table A mul) :
    ∃ c, Legal A c ∧ ∀ rev p e d u v,
      Equivalent c (emitted rev u) (emitted rev v) ↔ result rev p e d u = result rev p e d v := by
  obtain ⟨c,lc,h⟩ := (realizations (t := true) tab).2 (wired false)
  have eq (rev : Bool) (w : Path) : away true (wired false) (emitted rev w) =
      away true (wired rev) w := by
    have q := exactResult rev (0,0) 0 0 w
    unfold result at q
    rw [restored] at q
    have init := exactResult false (0,0) 0 0 w
    unfold result at init
    rw [restored] at init
    have unit : ∀ x, mul x (read (0,0)) = x := by decide +kernel
    simp only [readEnd,unit] at q init
    have id0 : ∀ b x, mul (sign (trial false) b) x = x := by decide +kernel
    rw [id0] at init
    rw [init] at q
    rw [← q]
    unfold emitted
    cases a : toggle w.reverse false <;> cases rev <;>
      simp only [Bool.false_eq_true,↓reduceIte,extra,List.cons_append,List.nil_append,away] <;>
      generalize away true (wired false) w = x <;> revert x <;> decide +kernel
  refine ⟨c,lc,fun rev p e d u v => ?_⟩
  rw [h,eq,eq,comparisons]

theorem readings {A : Dec} (tab : Table A mul) {m : Return.Machine}
    (ok : m.Test) (x : Return.X) (rev : Bool) :
    ∃ c, Privilege.Reading m x A c ∧ ∀ p e d u v,
      Equivalent c u v ↔ result rev p e d u = result rev p e d v := by
  obtain ⟨c,lc,h⟩ := (realizations (t := true) tab).2 (wired rev)
  refine ⟨c,⟨lc,?_⟩,fun p e d u v => ?_⟩
  · apply (Joint.exact h ok x ((sensitive h).mpr (wired_active _ _))).1.mpr
    exact ⟨rev,fun u v => by rw [h,quaternion_words,quaternion_words]⟩
  · rw [h,comparisons]
end During

namespace During
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return Privilege
open ObeliskV6.Bridges.QuaternionFourClass (aa G gmul)
def parity (w : Path) := toggle w.reverse false
theorem parityHome (w : Path) : parity w = decide (aa (home w) = 1) := by
  have last (v : Path) (i : Key) (b : Bool) :
      toggle (v ++ [i]) b = !(toggle v b) := by
    induction v generalizing b with
    | nil => rfl
    | cons k v ih => exact ih (!b)
  induction w with
  | nil => rfl
  | cons i w ih =>
    unfold parity at *
    rw [List.reverse_cons,last,ih,home]
    exact (by decide +kernel : ∀ j : Key, ∀ g : G,
      (!decide (aa g = 1)) = decide (aa (gmul (mark j) g) = 1)) i _

theorem parityIff {m : Machine} {x : X} (r : Reuse m x) :
    Reads (Joint.actual m x) parity ↔ m.Regular := by
  unfold Reads
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h
    have all (i j k : Key) : Pass m x i j k := by
      apply (decode _ _ _ _).mpr
      exact ⟨fun eq => (by decide : true ≠ false)
        (show true = false from h [i] [j,k] eq), fun eq => (by decide : true ≠ false)
        (show true = false from h [i] [k,j] eq)⟩
    exact (classification r).2.1.mp ⟨all _ _ _,all _ _ _,all _ _ _⟩
  · intro reg u v h
    rw [parityHome,parityHome,(same m (m.regular_iff.mpr reg) x u v).mp h]

-- Abstract reversible cleanup on the endpoint and one side bit only.
-- No claim that the arbitrary decoder is a native mixed write.
def Clear {Y : Type} (f : Path → Y) :=
  ∃ undo : Y × Bool → Y × Bool, (∀ t, undo (undo t) = t) ∧
    ∀ w, undo (f w,parity w) = (f w,false)

theorem clearIff {Y : Type} (f : Path → Y) : Clear f ↔ Reads f parity := by
  constructor
  · rintro ⟨undo,inv,ok⟩
    apply (Obelisk.recovery_iff_constant_on_fibres f parity).mpr
    intro u v sameF
    have undoAt (w : Path) : undo (f w,false) = (f w,parity w) := by
      rw [← ok w,inv]
    exact congrArg Prod.snd ((undoAt u).symm.trans (by rw [sameF,undoAt]))
  · intro h
    classical
    have hf := (Obelisk.recovery_iff_constant_on_fibres f parity).mp h
    let bit := fun y => decide (∃ w, f w = y ∧ parity w = true)
    have good (v : Path) : bit (f v) = parity v := by
      apply Bool.eq_iff_iff.mpr
      simp only [bit,decide_eq_true_eq]
      exact ⟨fun ⟨w,a,b⟩ => (hf w v a).symm.trans b,fun a => ⟨v,rfl,a⟩⟩
    refine ⟨fun t => (t.1,t.2 ^^ bit t.1),?_,?_⟩
    · rintro ⟨y,b⟩
      simp
    · intro w
      simp [good]

theorem cleanup {m : Machine} {x : X} (r : Reuse m x) :
    Clear (Joint.actual m x) ↔ m.Regular := (clearIff _).trans (parityIff r)
end During

namespace During
open Persistent
open ObeliskV6.Bridges.ExchangeSelectors.Joint
-- Consume commands in physical order, one completely restored block each.
def stream (rev : Bool) : Path → Bank → Bank
  | [], s => s
  | i::w, s => (if rev then back else run) 2 1 [i] (stream rev w s)
theorem streaming (rev : Bool) (w : Path) (p : H) (e d : V) :
    (stream rev w (p,(0,e),(0,d))).2 = ((0,e),(0,d)) ∧
    read (stream rev w (p,(0,e),(0,d))).1 = result rev p e d w := by
  induction w with
  | nil =>
    rw [exactResult]
    exact ⟨rfl,(by decide +kernel : ∀ x, x = mul 0 x) _⟩
  | cons i w ih =>
    let q := (stream rev w (p,(0,e),(0,d))).1
    have eq : stream rev (i::w) (p,(0,e),(0,d)) = experiment rev [i] q e d := by
      rw [stream,show stream rev w (p,(0,e),(0,d)) = (q,(0,e),(0,d)) from Prod.ext rfl ih.1]
      rfl
    rw [eq]
    constructor
    · rw [restored]
    · change result rev q e d [i] = _
      rw [exactResult,show read q = _ from ih.2,exactResult,exactResult,away,away,away]
      rw [(by decide +kernel : ∀ x, Obelisk.Readings.ClosureMemory.prod true x 0 = x) _]
      exact (assoc _ _ _).symm

-- An unconditional terminal triangle fails to select different comparisons.
theorem fixedTail (i : Fin 6) (u v : H) :
    read (Retain.finish u i) = read (Retain.finish v i) ↔ read u = read v := by
  change read (effect i true u) = read (effect i true v) ↔ _
  rw [readEnd,readEnd]
  exact (by decide +kernel : ∀ a b c, mul a b = mul a c ↔ b = c) _ _ _
end During

namespace During
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return Privilege
-- Exact cost in auxiliary answers if all we require is parity recovery.
theorem repair {m : Machine} {x : X} (r : Reuse m x) (bad : ¬ m.Regular) :
    (∃ u v, Joint.actual m x u = Joint.actual m x v ∧ parity u ≠ parity v ∧
      ∀ (Z : Type) (tag : Path → Z),
        Reads (fun w => (Joint.actual m x w,tag w)) parity → tag u ≠ tag v) ∧
    Reads (fun w => (Joint.actual m x w,parity w)) parity := by
  constructor
  · have miss : ∃ u v, Joint.actual m x u = Joint.actual m x v ∧ parity u ≠ parity v := by
      apply Classical.byContradiction
      intro no
      apply bad
      apply (parityIff r).mp
      apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
      exact fun u v eq => Classical.byContradiction fun ne => no ⟨u,v,eq,ne⟩
    obtain ⟨u,v,eq,ne⟩ := miss
    refine ⟨u,v,eq,ne,fun Z tag h t => ne ?_⟩
    exact (Obelisk.recovery_iff_constant_on_fibres
      (fun w => (Joint.actual m x w,tag w)) parity).mp h u v (Prod.ext eq t)
  · exact (Obelisk.recovery_iff_constant_on_fibres _ _).mpr fun _ _ h => congrArg Prod.snd h
end During

namespace Autonomous
open Persistent (V F xor)
open ObeliskV6.Bridges.ExchangeSelectors
open Joint Return Privilege
set_option maxHeartbeats 10000000
set_option synthInstance.maxSize 4096

def put (q : X) (t : V) : X :=
  if t = 0 then q else if t = 1 then Control.machine.P q
  else if t = 2 then Control.machine.Q q else Control.machine.R q
theorem idle (q : X) : put q 0 = q := rfl
theorem vis (q : X) (t : V) : (put q t).1 = xor q.1 t := by
  rcases q with ⟨a,b⟩
  exact (by decide +kernel : ∀ i j t, (put (i,j) t).1 = xor i t) a b t
theorem four (q : X) (t : V) : put (put (put (put q t) t) t) t = q := by
  rcases q with ⟨a,b⟩
  exact (by decide +kernel : ∀ i j t, put (put (put (put (i,j) t) t) t) t = (i,j)) a b t

-- Left sources l, a, b. Right sources r, c. Destination p is separate.
abbrev S := X × X × X × X
def sweep (l r : V) (s : S) : S :=
  let (a,b,c,p) := s
  let a := put a (F l r)
  let b := put b (F a.1 c.1)
  let b := put b (F a.1 c.1)
  let a := put a (F b.1 c.1)
  let b := put b (F a.1 c.1)
  let c := put c (F a.1 r)
  let p := put p (F b.1 c.1)
  (a,b,c,p)

def walk (l r : V) (s : S) : Nat → S
  | 0 => s
  | n+1 => sweep l r (walk l r s n)

def view (s : S) := (s.1.1,s.2.1.1,s.2.2.1.1)
def fresh (a b c : V) (p : X) : S := ((0,a),(0,b),(0,c),p)

-- Simplify visible gates without expanding the semidirect multiplication.
theorem signals : ∀ l r : V, l ≠ 0 → r ≠ 0 → l ≠ r →
    let z := F l r
    F z r = l ∧ F z l = r ∧ F r l = z ∧ F 0 l = 0 ∧ F 0 r = 0 ∧
    F z 0 = 0 ∧ F r 0 = 0 ∧ F 0 0 = 0 ∧
    xor 0 l = l ∧ xor 0 r = r ∧ xor 0 z = z ∧
    xor l l = 0 ∧ xor r r = 0 ∧ xor z z = 0 := by decide +kernel

theorem cycle (l r : V) (hl : l ≠ 0) (hr : r ≠ 0) (ne : l ≠ r)
    (a b c : V) (p : X) :
    walk l r (fresh a b c p) 7 = fresh a b c (put p (F l r)) := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14⟩ := signals l r hl hr ne
  simp only [walk,sweep,fresh,vis,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,idle,four]

theorem first (l r : V) (hl : l ≠ 0) (hr : r ≠ 0) (ne : l ≠ r)
    (a b c : V) (p : X) (n : Nat) (pos : 0 < n) (lt : n < 7) :
    view (walk l r (fresh a b c p) n) ≠ (0,0,0) := by
  obtain ⟨h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14⟩ := signals l r hl hr ne
  have nz : F l r ≠ 0 := by
    intro e
    rw [e,h5] at h1
    exact hl h1.symm
  have cases6 : n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 ∨ n = 5 ∨ n = 6 := by omega
  rcases cases6 with rfl|rfl|rfl|rfl|rfl|rfl <;>
    simp [view,walk,sweep,fresh,vis,h1,h2,h3,h4,h5,h6,h7,h8,h9,h10,h11,h12,h13,h14,idle,four,nz,hl,hr]

def unput (q : X) (t : V) := put (put (put q t) t) t
def undo (l r : V) (s : S) : S :=
  let (a,b,c,p) := s
  let p := unput p (F b.1 c.1)
  let c := unput c (F a.1 r)
  let b := unput b (F a.1 c.1)
  let a := unput a (F b.1 c.1)
  let b := unput b (F a.1 c.1)
  let b := unput b (F a.1 c.1)
  let a := unput a (F l r)
  (a,b,c,p)
theorem reversible (l r : V) (s : S) :
    undo l r (sweep l r s) = s ∧ sweep l r (undo l r s) = s := by
  simp only [sweep,undo,unput,four,and_self]

def sources (i : Key) : V × V := if i = 0 then (2,3) else if i = 1 then (3,1) else (1,2)
def process : Path → S → S
  | [], s => s
  | i::w, s => walk (sources i).1 (sources i).2 (process w s) 7

theorem allWords (a b c : V) (p : X) (w : Path) :
    process w (fresh a b c p) = fresh a b c (Joint.actual Control.machine p w) := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    have fact : ∀ k : Key, (sources k).1 ≠ 0 ∧ (sources k).2 ≠ 0 ∧ (sources k).1 ≠ (sources k).2 := by decide
    rw [process,ih,cycle _ _ (fact i).1 (fact i).2.1 (fact i).2.2]
    have three : i = 0 ∨ i = 1 ∨ i = 2 := (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i
    rcases three with rfl|rfl|rfl <;> rfl

theorem counter (a b c : V) (p : X) :
    Reuse Control.machine p ∧
    ¬ Reads (fun w => process w (fresh a b c p)) During.parity := by
  obtain ⟨_,_,_,_,u⟩ := readings_witness.2
  refine ⟨(u p).1,fun h => ?_⟩
  have eq : process [2] (fresh a b c p) = process [0,1] (fresh a b c p) := by
    rw [allWords,allWords]
    exact congrArg (fresh a b c) ((by decide +kernel : ∀ i j : V,
        Joint.actual Control.machine (i,j) [2] = Joint.actual Control.machine (i,j) [0,1]) p.1 p.2)
  exact (by decide : During.parity [2] ≠ During.parity [0,1])
    ((Obelisk.recovery_iff_constant_on_fibres
      (fun w => process w (fresh a b c p)) During.parity).mp h _ _ eq)
theorem cycle_witness :
    walk 1 2 (fresh 0 0 0 (0,0)) 7 = fresh 0 0 0 (put (0,0) (F 1 2)) ∧
    ∀ n : Fin 7, 0 < n.val → view (walk 1 2 (fresh 0 0 0 (0,0)) n.val) ≠ (0,0,0) :=
  ⟨cycle 1 2 (by decide) (by decide) (by decide) _ _ _ _,
   fun n h => first 1 2 (by decide) (by decide) (by decide) _ _ _ _ _ h n.isLt⟩

end Autonomous

namespace Count
open ObeliskV6.Bridges.ExchangeSelectors
open Return Privilege Joint
variable {m : Machine} {x : X} {D : Type}
def observable (m : Machine) (x : X) (f : Nat → D) :=
  Reads (Joint.actual m x) (fun w => f w.length)

-- Any equal endpoints can be prefixed with a common list of arbitrary length.
theorem translate {f : Nat → D} (obs : observable m x f)
    {u v : Path} (eq : Joint.actual m x u = Joint.actual m x v) (n : Nat) :
    f (n + u.length) = f (n + v.length) := by
  let w : Path := List.replicate n 0
  have h : Joint.actual m x (w ++ u) = Joint.actual m x (w ++ v) := by
    rw [Auxiliary.at_append,Auxiliary.at_append,eq]
  have a := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x)
    (fun a => f a.length)).mp obs _ _ h
  simpa only [List.length_append,w,List.length_replicate] using a

theorem constant (r : Reuse m x) {f : Nat → D} (obs : observable m x f)
    (bad : ¬ m.Regular) : ∀ n, f n = f 0 := by
  have stepEq (n : Nat) : f (n+1) = f (n+2) := by
    apply Classical.byContradiction
    intro ne
    have each (i j k : Key) : Pass m x i j k := by
      apply (decode _ _ _ _).mpr
      exact ⟨fun h => ne (translate obs (u := [i]) (v := [j,k]) h n),
        fun h => ne (translate obs (u := [i]) (v := [k,j]) h n)⟩
    exact bad ((classification r).2.1.mp ⟨each _ _ _,each _ _ _,each _ _ _⟩)
  have after (n : Nat) : f (n+1) = f 1 := by
    induction n with
    | zero => rfl
    | succ n ih => exact (stepEq n).symm.trans ih
  obtain ⟨y,hy⟩ := m.p.2.2 x
  have full : ∃ w, Joint.actual m x w = y := by
    rcases some_pass r with h|h|h
    · exact orbit_full (by unfold perm; decide) h y
    · exact orbit_full (by unfold perm; decide) h y
    · exact orbit_full (by unfold perm; decide) h y
  obtain ⟨w,hw⟩ := full
  have loop : Joint.actual m x (0::w) = Joint.actual m x [] := by
    change m.P (Joint.actual m x w) = x
    rw [hw,hy]
  have zero := (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x)
    (fun a => f a.length)).mp obs _ _ loop
  rintro (_|n)
  · rfl
  · exact (after n).trans ((after w.length).symm.trans zero)

theorem period (r : Reuse m x) {f : Nat → D} (obs : observable m x f) (n : Nat) :
    f (n+2) = f n := by
  by_cases reg : m.Regular
  · have ok := m.regular_iff.mpr reg
    have a := translate obs ((same m ok x [0,0] [0,1,0,1]).mpr (by decide +kernel)) n
    have b := translate obs ((same m ok x [0,0,0,0] []).mpr (by decide +kernel)) n
    exact a.trans b
  · exact (constant r obs reg _).trans (constant r obs reg _).symm

-- The borrowed register may have arbitrary state space and arbitrary dynamics.
-- Only the state still present when the history ends matters.
def returnsLoan (m : Machine) (x : X) (f : Nat → D) :=
  ∃ reset : X × D → X × D,
    (∀ a b, reset a = reset b → a = b) ∧
    ∀ w, reset (Joint.actual m x w, f w.length) = (Joint.actual m x w, f 0)

theorem recover {f : Nat → D} (h : returnsLoan m x f) : observable m x f := by
  obtain ⟨reset,inj,ok⟩ := h
  apply (Obelisk.recovery_iff_constant_on_fibres (Joint.actual m x) (fun a => f a.length)).mpr
  intro u v e
  exact congrArg Prod.snd (inj _ _ ((ok u).trans (by rw [e,ok])))

theorem force (r : Reuse m x) {f : Nat → D} (h : returnsLoan m x f)
    (live : ∃ n, f n ≠ f 0) : Reads (Joint.actual m x) During.parity ∧
      m.Regular ∧ f 1 ≠ f 0 ∧ ∀ n, f (n+2) = f n := by
  obtain ⟨n,ne⟩ := live
  have obs := recover h
  have reg := Classical.byContradiction (fun bad => ne (constant r obs bad n))
  refine ⟨(During.parityIff r).mpr reg,reg,?_,period r obs⟩
  intro e
  have all (k : Nat) : f k = f 0 ∧ f (k+1) = f 0 := by
    induction k with
    | zero => exact ⟨rfl,e⟩
    | succ k h => exact ⟨h.2,(period r obs k).trans h.1⟩
  exact ne (all n).1

-- A binary witness for the converse, with no choice of a particular command.
def alt : Nat → Bool
  | 0 => false
  | n+1 => !(alt n)

theorem alt_eq (w : Path) : alt w.length = During.parity w := by
  have last (v : Path) (i : Key) (b : Bool) :
      During.toggle (v ++ [i]) b = !(During.toggle v b) := by
    induction v generalizing b with
    | nil => rfl
    | cons k v ih => exact ih (!b)
  induction w with
  | nil => rfl
  | cons i w ih =>
    unfold During.parity at *
    rw [List.length_cons,alt,List.reverse_cons,last,ih]

theorem exactCriterion (r : Reuse m x) :
    m.Regular ↔ ∃ f : Nat → Bool, returnsLoan m x f ∧ ∃ n, f n ≠ f 0 := by
  constructor
  · intro reg
    obtain ⟨reset,inv,ok⟩ := (During.cleanup r).mpr reg
    refine ⟨alt,⟨reset,fun a b h => ?_,fun w => ?_⟩,1,by decide⟩
    · exact (inv a).symm.trans ((congrArg reset h).trans (inv b))
    · rw [alt_eq]; exact ok w
  · rintro ⟨f,h,n⟩
    exact (force r h n).2.1

theorem tooMuch (r : Reuse m x) {f : Nat → D} (ne : f 2 ≠ f 0) :
    ¬ returnsLoan m x f := fun h => ne (period r (recover h) 0)
end Count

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
end ObeliskV6.Bridges.LiveRelay
