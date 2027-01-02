import Std

namespace Race35

-- Local ordered basis x,y,s,t. Only the pairs x,y and s,t compare.
abbrev x : Nat := 1
abbrev y : Nat := 2
abbrev a : Nat := 3

def B (u v : Nat) : Bool :=
  let z := (((u &&& 5) <<< 1) ||| ((u &&& 10) >>> 1)) &&& v
  ((z ^^^ (z >>> 1) ^^^ (z >>> 2) ^^^ (z >>> 3)) &&& 1) == 1

def T (u v : Nat) : Nat := if B u v then u ^^^ v else v

-- A zero opcode reads the left resident. In the alias case its current
-- value is the current target, including at internal stages of the word.
def step (alias : Bool) (left right op : Nat) : Nat :=
  T (if op == 0 then if alias then right else left else op) right

def play (alias : Bool) (left : Nat) (right : Nat) : List Nat → Nat
  | [] => right
  | op::ops => play alias left (step alias left right op) ops

-- A single right pulse occupies gap k. Gap zero precedes the first
-- opcode. Gap word.length follows the last opcode.
def insertPulse (left : Nat) (right : Nat) (word : List Nat) (k : Nat) : Nat :=
  play false left (T a (play false left right (word.take k))) (word.drop k)

-- Exact generated/relay.txt second line.
def word : List Nat :=
  [3,7,0,3,9,11,0,1,3,0,11,0,3,5,7,0,3,7,0,3,11,0,3,0,11,3,0,7,3,2,0,7,3,0,11,3,1,0,11,9,3,0,7,3,2]

def active (u : Nat) : Bool := (u == y || u == a)

set_option maxRecDepth 8192
set_option maxHeartbeats 10000000

theorem table :
    word.length = 45 ∧
    play false x x word = x ∧
    play false y x word = a ∧ play false a x word = a ∧
    play false y y word = y ∧ play false a y word = y ∧
    play true x x word = x ∧ play true y y word = y := by decide +kernel

def both (k : Nat) : Bool :=
  active (insertPulse y x word k) && active (insertPulse a x word k)

def check : Nat → Bool
  | 0 => true
  | n+1 => both n && check n

theorem gaps : check 46 = true := by decide +kernel
#print axioms table
#print axioms gaps

theorem checked {n : Nat} (ok : check n = true) (k : Nat) (bound : k < n) :
    both k = true := by
  induction n with
  | zero => omega
  | succ n ih =>
    rw [check,Bool.and_eq_true] at ok
    by_cases h : k = n
    · exact h.symm ▸ ok.1
    · exact ih ok.2 (by omega)

theorem alternatives {u : Nat} (h : active u = true) : u = y ∨ u = a := by
  simpa [active] using h

theorem relay {left : Nat} (h : active left = true) (k : Nat) (bound : k ≤ 45) :
    active (insertPulse left x word k) = true := by
  have t := checked gaps k (by omega)
  rw [both,Bool.and_eq_true] at t
  rcases alternatives h with rfl|rfl
  · exact t.1
  · exact t.2

-- The first directed contact sees a left which has taken its pulse.
-- The first right resident takes its pulse either before or after contact.
def entry (early : Bool) :=
  if early then T (T a x) (T a x) else T a (T (T a x) x)

theorem entryOK (early : Bool) : active (entry early) = true := by
  cases early <;> decide +kernel

-- One gap per intermediate resident and fresh receiver x in each stage.
-- The left value is stable within its word. No occurrence clock is inferred.
def chain (left : Nat) : List (Fin 46) → Nat
  | [] => left
  | k::ks => chain (insertPulse left x word k.val) ks

theorem chainOK (left : Nat) (h : active left = true) (ks : List (Fin 46)) :
    active (chain left ks) = true := by
  induction ks generalizing left with
  | nil => exact h
  | cons k ks ih =>
    rw [chain]
    exact ih _ (relay h k.val (Nat.le_of_lt_succ k.isLt))

-- The last target has not yet pulsed at contact. Check both the gate
-- and the end after its pulse. Checking end alone can mask a gate error.
theorem exitOK (u : Nat) (h : active u = true) :
    B u (T u x) = true ∧ B u (T a (T u x)) = true := by
  rcases alternatives h with rfl|rfl <;> decide +kernel

theorem integrated (early : Bool) (ks : List (Fin 46)) :
    let u := chain (entry early) ks
    B u (T u x) = true ∧ B u (T a (T u x)) = true :=
  exitOK _ (chainOK _ (entryOK early) _)

-- An 8-turn solution for still targets can miss an in-flight pulse.
def short : List Nat := [6,0,11,0,10,0,7,1]

theorem shortMiss :
    let u := insertPulse y x short 6
    u = x ∧ B u (T u x) = false ∧ B u (T a (T u x)) = true := by decide +kernel

-- Shared aliases and already-synchronized residents are still confusable.
theorem coherent (alias : Bool) :
    play alias y y word = y ∧ B y (T y y) = false := by
  cases alias <;> decide +kernel

#print axioms checked
#print axioms alternatives
#print axioms relay
#print axioms entryOK
#print axioms chainOK
#print axioms exitOK
#print axioms integrated
#print axioms shortMiss
#print axioms coherent
end Race35
