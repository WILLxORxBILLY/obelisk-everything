import PairFold
open Obelisk.PairFold
namespace Delay
abbrev Grid := Nat → Nat → Rat
def start (a : Nat) (flip : Bool) : Grid := fun i j =>
  if (i = a ∧ j = (if flip then 3 else 2)) ∨
     (i = a+1 ∧ j = (if flip then 2 else 3)) then 1/2 else 0
def tick (v : Grid) : Grid := fun i j => v i j + sealedL 4 v i j / 4
def cut2 (v : Grid) := v 0 0 + v 0 1 + v 1 1
def cut1 (v : Grid) := v 0 0
def gap (a : Nat) : Grid := fun i j => start a false i j - start a true i j
def visible (v : Grid) : Prop :=
  v 0 0 ≠ 0 ∨ v 0 1 + v 1 1 ≠ 0 ∨ v 0 2 + v 1 2 + v 2 2 ≠ 0
set_option maxRecDepth 20000
set_option maxHeartbeats 8000000
theorem first : cut2 (tick (gap 1)) = 1/8 := by decide +kernel
theorem late : cut1 (tick (tick (gap 0))) = 1/32 := by decide +kernel
theorem hidden (v : Grid) (h : v 0 0 = 0 ∧ v 0 1 + v 1 1 = 0 ∧ v 0 2 + v 1 2 + v 2 2 = 0) :
    ¬ visible v := by unfold visible; grind
theorem wait_one : ¬ visible (tick (gap 0)) := by apply hidden; decide +kernel
theorem tied_again : ¬ visible (tick (tick (gap 1))) := by apply hidden; decide +kernel
-- Injectivity of one convolution step on finite prefixes (zero left boundary).
def pascal (x : Nat → Rat) : Nat → Rat
  | 0 => x 0
  | i+1 => x (i+1) + x i
theorem injective (x y : Nat → Rat) (n : Nat)
    (h : ∀ i, i < n → pascal x i = pascal y i) (i : Nat) (hi : i < n) :
    x i = y i := by
  induction i with
  | zero => exact h 0 hi
  | succ i ih =>
    have e := h (i+1) hi
    rw [pascal,pascal,ih (by omega)] at e
    grind
theorem repeat_injective (x y : Nat → Rat) (d n : Nat)
    (h : ∀ i, i < n → Nat.repeat pascal d x i = Nat.repeat pascal d y i) :
    ∀ i, i < n → x i = y i := by
  induction d with
  | zero => exact h
  | succ d ih =>
    apply ih
    apply injective
    exact h
#print axioms first
#print axioms late
#print axioms wait_one
#print axioms tied_again
#print axioms repeat_injective
end Delay
