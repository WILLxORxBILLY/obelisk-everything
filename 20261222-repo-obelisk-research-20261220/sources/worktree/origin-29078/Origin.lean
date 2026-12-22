import Std
set_option maxRecDepth 12000
set_option maxHeartbeats 100000000
namespace Origin
def mask (k : Bool) : Array Nat := if k then #[206, 213, 35, 161, 98, 156, 147, 107] else #[76, 84, 59, 181, 110, 156, 147, 104]
def lower (k : Bool) : Array Nat := if k then #[76, 84, 0, 0, 0, 28, 16, 104] else #[0, 0, 35, 161, 98, 128, 131, 0]
def single (x : Nat) : Bool := x != 0 && (x &&& (x-1)) == 0
def menu (k : Bool) (s : Nat) : List Nat :=
  (List.range 8).filter fun i => s.testBit i && single (s &&& (lower k)[i]!)
def step (k : Bool) (s : Nat) : Nat :=
  match menu k s with
  | [i] => s ^^^ (mask k)[i]!
  | _ => 256
def mark (x : Nat) := x.testBit 0 ^^ x.testBit 1 ^^ x.testBit 3 ^^ x.testBit 4 ^^ x.testBit 5
def key (k : Bool) (s : Nat) : Nat :=
  let t := step k s
  2*t + (mark (s ^^^ t)).toNat
def keep (k : Bool) (v : List Nat) := v.filter fun s => v.contains (step k s)
def level (k : Bool) : Nat → List Nat
  | 0 => List.range 256
  | n+1 => keep k (level k n)
def check (k : Bool) : Bool :=
  let x := level k 4
  let y := keep k x
  x.length == 44 && y.length == 39 && keep k y == y
def separate (u v : List Nat) := u.all fun s => !(v.contains s)
def good : Bool :=
  let a := level false 4
  let b := level true 4
  separate (a.map (key false)) (b.map (key true))
theorem short : (level false 3).contains 118 = true ∧ (level true 3).contains 118 = true ∧
  step false 118 = 229 ∧ step true 118 = 229 := by decide +kernel
theorem sizes : check false = true ∧ check true = true := by decide +kernel
theorem enough : good = true := by decide +kernel
theorem needed : (level false 5).contains 250 = true ∧ (level true 5).contains 250 = true ∧
  step false 250 = 102 ∧ step true 250 = 105 ∧
  step false 105 = 250 ∧ step true 102 = 250 := by decide +kernel
theorem obstruction {X Y Z : Type} (read : X → Y) (write : X → Z) (a b : X)
    (same : read a = read b) (diff : write a ≠ write b) :
    ¬ ∃ f : Y → Z, ∀ x, f (read x) = write x := by
  rintro ⟨f,h⟩
  exact diff ((h a).symm.trans ((congrArg f same).trans (h b)))
#print axioms sizes
#print axioms enough
#print axioms needed
#print axioms short
end Origin
