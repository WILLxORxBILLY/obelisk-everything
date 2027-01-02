import During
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
end Autonomous
#print axioms Autonomous.reversible
#print axioms Autonomous.first
#print axioms Autonomous.cycle
#print axioms Autonomous.allWords
#print axioms Autonomous.counter
