import Std
set_option autoImplicit false
namespace Worlds
class Bank (V : Type) extends Add V where
  B : V → V → Bool
  silent : ∀ x, B x x = false
  recp : ∀ x y, B x y = B y x
  lin : ∀ x y z, B (x+y) z = (B x z ^^ B y z)
  cancel : ∀ x y : V, (x+y)+y=x
  comm : ∀ x y : V, x+y=y+x
  assoc : ∀ x y z : V, (x+y)+z=x+(y+z)
open Bank
variable {V : Type} [Bank V]
def turn (a b : V) := if B a b then b+a else b
def active (a : V) := ∃ z, B a z = true
theorem right (a b c : V) : B a (b+c) = (B a b ^^ B a c) := by
  rw [recp,lin,recp b,recp c]

theorem cross (p q x : V) (h : B p q = true) :
    turn (p+q) (turn p x) = turn p (turn q x) := by
  have h' := recp q p
  rw [h] at h'
  cases a : B p x <;> cases b : B q x <;>
    simp [turn,lin,right,a,b,silent,h,h',← assoc, cancel]
  all_goals first | rw [assoc,comm p q,← assoc,cancel] | rw [assoc,comm p q] | rw [comm p q,← assoc]
  all_goals rw [assoc]

theorem preserve (p q : V) (h : B p q = true) :
    B (p+q) p = true := by rw [lin,silent,recp q,h];rfl

theorem returnPair (p q : V) : (p+q+p,q+(p+q))=(q,p) := by
  rw [comm p q,cancel,comm q (q+p),comm q p,cancel]

-- A contact between two pairs occurs exactly when their rectangular block is nonzero.
def linked (p q a b : V) := B p a || B p b || B q a || B q b
theorem leftCross (p q a b : V) : linked (p+q) p a b = linked p q a b := by
  unfold linked
  rw [lin,lin]
  cases B p a <;> cases B p b <;> cases B q a <;> cases B q b <;> rfl
theorem rightCross (p q a b : V) : linked p q (a+b) a = linked p q a b := by
  unfold linked
  rw [right,right]
  cases B p a <;> cases B p b <;> cases B q a <;> cases B q b <;> rfl

namespace Exact
def parity (x : Nat) : Bool :=
  let a := x ^^^ (x >>> 4)
  let b := a ^^^ (a >>> 2)
  (b ^^^ (b >>> 1)) &&& 1 == 1
def hit (a row x : Nat) := if parity (row &&& x) then x ^^^ a else x
def word (a row x : Nat) :=
  hit 1 22 (hit a row (hit 8 134 (hit 53 172
    (hit 104 128 (hit 148 64 (hit 14 230 (hit 73 4 x)))))))
def sqr := word 112 103
def tail := word 22 1
def basis := [1,2,4,8,16,32,64,128]
def idOn (f : Nat → Nat) (k : Nat) := basis.all (fun x => Nat.repeat f k x == x)
theorem square : idOn sqr 6 = true ∧ idOn sqr 3 = false ∧ idOn sqr 2 = false := by decide +kernel
theorem other : idOn tail 15 = true ∧ idOn tail 5 = false ∧ idOn tail 3 = false := by decide +kernel
theorem reading : Nat.repeat sqr 6 8 = 8 ∧ Nat.repeat tail 6 8 = 114 ∧
    parity (134 &&& 8) = false ∧ parity (134 &&& 114) = true := by decide +kernel
end Exact

#print axioms cross
#print axioms preserve
#print axioms returnPair
#print axioms leftCross
#print axioms rightCross
#print axioms Exact.square
#print axioms Exact.other
#print axioms Exact.reading
end Worlds
