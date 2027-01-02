import Std
namespace ForkBeal.Corner
set_option maxHeartbeats 6000000
set_option maxRecDepth 20000
def wt (i : Nat) : Nat :=
    (i &&& 1) + ((i >>> 1) &&& 1) + ((i >>> 2) &&& 1) +
    ((i >>> 3) &&& 1) + ((i >>> 4) &&& 1) + ((i >>> 5) &&& 1)
def hit (x i j : Nat) : Bool :=
  (5 ≤ wt (x ^^^ i)) || (5 ≤ wt (x ^^^ j)) || (5 ≤ wt (x ^^^ i ^^^ j))
def cover (i j : Nat) : Bool := decide (4 ≤ wt (i ||| j))
def base (x i j : Nat) : Bool := hit x i j &&
  cover i j && cover (x ^^^ i) j && cover i (x ^^^ j) && cover (x ^^^ i) (x ^^^ j)
def extra (x i j : Nat) : Bool :=
  (i == j) || (i ^^^ j == x) || base x i j
def both (x i j : Nat) : Bool :=
  hit x i j && hit x (i ^^^ x) (j ^^^ x) && cover i j && cover (x ^^^ i) (x ^^^ j)
def pass (mixed : Bool) (x i j : Nat) : Bool :=
  if mixed then both x i j else base x i j
def last (mixed : Bool) (x i j k : Nat) : Bool :=
  let t := i ^^^ j ^^^ k
  mixed || (extra x i t && extra x j t && extra x k t)
def test (m : Bool) (x : Nat) : Bool :=
  (List.range 64).all fun i => (List.range 64).all fun j =>
    !pass m x i j || (List.range 64).all fun k =>
      !(pass m x i k && pass m x j k && last m x i j k)

theorem empty (m : Bool) (x : Nat) (hx : x = 31 ∨ x = 63) : test m x = true := by
  rcases hx with rfl | rfl <;> cases m <;> decide +kernel

theorem contradiction (m : Bool) (x i j k : Nat)
    (hx : x = 31 ∨ x = 63) (hi : i < 64) (hj : j < 64) (hk : k < 64)
    (a : pass m x i j) (b : pass m x i k) (c : pass m x j k)
    (d : last m x i j k) : False := by
  have z := empty m x hx
  unfold test at z
  have z' := List.all_eq_true.mp (List.all_eq_true.mp z i (List.mem_range.mpr hi))
      j (List.mem_range.mpr hj)
  simp only [a, Bool.not_true, Bool.false_or] at z'
  have bad := List.all_eq_true.mp z' k (List.mem_range.mpr hk)
  simp [b,c,d] at bad

#print axioms empty
#print axioms contradiction
end ForkBeal.Corner
