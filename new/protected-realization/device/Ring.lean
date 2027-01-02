import Std
namespace RingTest
-- Rows by first-wire to fourth-wire integer masks x+16z.
def axes : List Nat := [19,38,100,200,137,76,50,145]
def parity4 (n : Nat) :=
  n.testBit 0 ^^ n.testBit 1 ^^ n.testBit 2 ^^ n.testBit 3
def pair (a b : Nat) := parity4 ((a &&& (b >>> 4)) ^^^ (b &&& (a >>> 4)))
def row (a : Nat) := (List.range 8).foldl
  (fun n i => n + if pair a axes[i]! then 2^i else 0) 0
theorem compare : axes.map row = [22,41,73,134,97,146,148,104] := by decide +kernel
theorem skew : axes.all (fun a => parity4 (a &&& (a >>> 4))) = true := by decide +kernel

-- Both incidence flags stay fixed. Each toggled sign derivative toggles again.
theorem aChain (j t p : Bool) :
    (j && (t ^^ (p ^^ j))) = ((j && (t ^^ p)) ^^ j) := by
  cases j <;> cases t <;> cases p <;> rfl
theorem dChain (j f w : Bool) :
    (j && (f ^^ (j && w))) = ((j && f) ^^ (j && w)) := by
  cases j <;> cases f <;> cases w <;> rfl
theorem fixed (u d w : Bool) :
    ((u ^^ w) ^^ (d ^^ w)) = (u ^^ d) := by
  cases u <;> cases d <;> cases w <;> rfl

theorem label :
   ((91 : Nat) ^^^ 4 ^^^ 2 ^^^ 32 ^^^ 16 ^^^ 128) = 237 := by decide
-- Relative signs of forward and reversed rotations against the control.
theorem echo (j : Bool) (t : Int) :
    t - (if j then -t else t) = (if j then 2*t else 0) := by
  cases j <;> simp <;> omega

-- 16 times overlap squared is at most 9 for an affine support of size m.
-- A large component counts twice in units of 1/sqrt(8).
theorem overlap (m n : Nat) (big : Bool)
    (hm : m = 1 ∨ m = 2 ∨ m = 4 ∨ 8 ≤ m)
    (hn : n ≤ 4) (cap : n + big.toNat ≤ m)
    (split : m = 4 → big = true → n ≤ 2) :
    2 * (2 * big.toNat + n)^2 ≤ 9*m := by
  have h : n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 3 ∨ n = 4 := by omega
  rcases h with h|h|h|h|h <;> subst n <;> cases big <;> simp_all <;> omega
end RingTest
#print axioms RingTest.compare
#print axioms RingTest.skew
#print axioms RingTest.aChain
#print axioms RingTest.dChain
#print axioms RingTest.fixed
#print axioms RingTest.label
#print axioms RingTest.echo
#print axioms RingTest.overlap
