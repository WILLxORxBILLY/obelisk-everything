import Std
namespace Loop
-- On the code the borrowed role picks up the product during compute.
def pack (a b t : Bool) := t ^^ (a && b)
def write (a t y : Bool) := y ^^ (a && t)
theorem clean (a b y : Bool) :
    let t := pack a b false
    (write a t y, pack a b t) = (y ^^ (a && b), false) := by
  cases a <;> cases b <;> cases y <;> decide

-- Conditional relay: both legs meet, and the duplicate base cancels.
theorem relay (base bit : Bool) :
    ((base ^^ bit) ^^ base) = bit := by cases base <;> cases bit <;> decide

-- Project the actual six F18 turns onto one arbitrary coordinate.
def one (p u h : Bool) := p ^^ (u && h)
def pulse (x a l y k h r : Bool) :=
  let t := r ^^ (k && h)
  let y1 := one y x k
  let y2 := one y1 a t
  let y3 := one y2 (a ^^ l) t
  let y4 := one y3 x k
  let y5 := one y4 a r
  one y5 (a ^^ l) r
theorem sign (x a l y k h r : Bool) :
    pulse x a l y k h r = one y l (k && h) := by
  cases x <;> cases a <;> cases l <;> cases y <;>
    cases k <;> cases h <;> cases r <;> decide
-- Local guard and section exponent at a cut. p and s are lower and higher sums.
theorem cut (x p s : Bool) :
    let h := p ^^ s
    (h && (x ^^ p)) = ((h ^^ (p && x)) ^^ ((x ^^ h) && s)) := by
  cases x <;> cases p <;> cases s <;> decide
theorem polar (a b u v : Bool) :
    ((((a ^^ u) && (b ^^ v)) ^^ (a && b)) ^^ (u && v)) =
      ((a && v) ^^ (u && b)) := by
  cases a <;> cases b <;> cases u <;> cases v <;> decide
theorem no_affine (c l r : Bool) :
    ¬ (∀ x y : Bool, (c ^^ (l && x) ^^ (r && y)) = (x && y)) := by
  cases c <;> cases l <;> cases r <;> decide
theorem turnTwice (x a b : Bool) :
    one (one x a b) a b = x := by cases x <;> cases a <;> cases b <;> decide

-- A single 3-cycle applied to a binary dependence with nonconstant support.
theorem orbit (a b c : Bool) (h : a ≠ b) :
    ((a ^^ c), (b ^^ a), (c ^^ b)) = (true,true,false) ∨
    ((a ^^ c), (b ^^ a), (c ^^ b)) = (false,true,true) := by
  cases a <;> cases b <;> cases c <;> simp_all
#print axioms clean
#print axioms relay
#print axioms sign
#print axioms cut
#print axioms polar
#print axioms no_affine
#print axioms turnTwice
#print axioms orbit
end Loop

namespace Loop
-- Literal finite binary table. The five spine rows contain their own leaf
-- and the adjacent spines. Inputs are the five leaf coordinates.
def gram : List Nat := [2,9,8,38,32,152,128,608,512,384]
def inner (x y : Nat) : Bool :=
  (List.range 10).foldl (fun b i =>
     b ^^ (x.testBit i && (List.range 10).foldl (fun z j =>
       z ^^ ((gram[i]!).testBit j && y.testBit j)) false)) false
def contact (a y : Nat) : Nat :=
  if inner a y then y ^^^ a else y
def window : List Nat := [5,9,8,7,6,5,7,9,8,7,6,5,7,9]
def applyWindow (w : List Nat) (y : Nat) :=
  w.foldl (fun s i => contact (2^i) s) y
def device (x : Nat) : Nat × Nat :=
  let y := contact x (applyWindow window (contact x 2))
  let u := contact 2 (contact y x)
  (u, contact u (applyWindow window.reverse (contact u y)))
def place (i : Nat) := (List.range 5).foldl
    (fun s j => if i.testBit j then s + 2^(2*j) else s) 0
set_option maxRecDepth 8192 in
set_option maxHeartbeats 2500000 in
theorem localTable : ((List.range 32).all fun i =>
    let x := place i
    device x == ((if i.testBit 0 && i.testBit 2 then x ^^^ 320 else x), 2)) = true := by
  decide +kernel
#print axioms localTable
end Loop
