import Retain
import ObeliskV6.Bridges.TwoBoundaryReadings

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
#print axioms During.restored
#print axioms During.test
#print axioms During.oneKit
#print axioms During.readings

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
#print axioms During.cleanup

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
#print axioms During.streaming
#print axioms During.fixedTail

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
#print axioms During.repair
