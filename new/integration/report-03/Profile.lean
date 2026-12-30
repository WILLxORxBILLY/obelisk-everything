import Std
namespace Profile

theorem absorption (a b : Nat) (ha : 1 ≤ a) (margin : a+b ≤ b) : False := by omega
theorem merge (a b c : Nat) (ha : 1 ≤ a) (hb : 1 ≤ b)
    (margin : a+b ≤ c) : 4 ≤ a+b+c := by omega

def shift (x : Bool × Bool) := (!x.1,x.2)
def label (x : Bool × Bool) := if x.1 then 2 else x.2.toNat
theorem copies : ∀ b : Bool,
    shift (shift (false,b)) = (false,b) ∧ label (shift (false,b)) = 2 ∧
    label (false,b) = b.toNat := by decide

def conditional (n : Nat) := 2^(n+1)+1
theorem filter (n : Nat) : conditional (n+1) = 2 * conditional n - 1 := by
  unfold conditional
  rw [Nat.pow_succ]
  omega

-- True indicates source 1. Two sign bits are the negative indicators.
def vertical (a y : Bool) := a ^^ y
def horizontal (c y : Bool) := !(c ^^ y)
def tag (i a c : Bool) := i ^^ a ^^ c
theorem endpoint : ∀ a c : Bool, tag false a c ≠ tag true a c ∧
    tag false a c ≠ tag false a (!c) ∧ tag true a c ≠ tag true (!a) c := by decide
theorem routes : ∀ a c y z i : Bool,
    ((vertical a y == i).toNat + (horizontal c z == i).toNat =
      if (a ^^ y) = (c ^^ z) then 1
      else if (if i then c ^^ z else a ^^ y) then 0 else 2) := by decide
theorem weights (q : Nat) (h : q ≤ 1000) :
    2*q+2*(1000-q)=2000 ∧ 2*q+(1000-q)+(1000-q)=2000 := by omega
#print axioms absorption
#print axioms merge
#print axioms copies
#print axioms filter
#print axioms endpoint
#print axioms routes
#print axioms weights
end Profile
