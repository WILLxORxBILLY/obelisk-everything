import Obelisk
set_option maxHeartbeats 4000000
open Obelisk
namespace Plane
#print axioms Obelisk.recovery_iff_constant_on_fibres
theorem paid (x y : Bool) : BinarySign.crossing x y = (x && y) :=
  BinarySign.crossing_eq_and x y
#print axioms paid

structure V where
  a : Bool
  b : Bool
  c : Bool
deriving DecidableEq
def zero : V := ⟨false,false,false⟩
def cross (p q : V) : V :=
  ⟨(p.b && q.c) ^^ (p.c && q.b), (p.a && q.c) ^^ (p.c && q.a),
    (p.a && q.b) ^^ (p.b && q.a)⟩
def diag (p q : V) : V := ⟨p.a && q.a,p.b && q.b,p.c && q.c⟩
def value (p q : V) := (diag p q,cross p q)
theorem noZero (p q : V) (hp : p ≠ zero) (hq : q ≠ zero) :
    value p q ≠ (zero,zero) := by
  revert hp hq
  rcases p with ⟨a,b,c⟩
  rcases q with ⟨d,e,f⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide
#print axioms noZero
theorem diagonal (p : V) : value p p = (p,zero) := by
  rcases p with ⟨a,b,c⟩
  cases a <;> cases b <;> cases c <;> decide
#print axioms diagonal
theorem addLeft (p q r : V) :
    let add := fun (u v : V) => V.mk (u.a ^^ v.a) (u.b ^^ v.b) (u.c ^^ v.c)
    value (add p q) r = (add (diag p r) (diag q r),add (cross p r) (cross q r)) := by
  rcases p with ⟨a,b,c⟩
  rcases q with ⟨d,e,f⟩
  rcases r with ⟨g,h,i⟩
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
    cases g <;> cases h <;> cases i <;> decide
#print axioms addLeft
theorem deficit (singles : Nat) (hit : 2 ≤ singles)
    (full : 59 ≤ (28 - singles) * 2 + singles + 4) (cap : singles ≤ 28) : False := by omega
#print axioms deficit
end Plane
