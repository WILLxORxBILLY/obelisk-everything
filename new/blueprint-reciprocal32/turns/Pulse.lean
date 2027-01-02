import Std
namespace Carrier
set_option maxRecDepth 4000
set_option maxHeartbeats 1800000
abbrev V := Bool × Bool × Bool × Bool
def f (a b : V) : V :=
  let (x,y,h,j) := a
  let (u,v,p,q) := b
  if ((x && (v ^^ p)) ^^ (y && (u ^^ q)) ^^ (h && u) ^^ (j && v))
  then (x ^^ u,y ^^ v,h ^^ p,j ^^ q) else b
def data (x : Bool) : V := (!x,x,false,false)
def leaf (x : Bool) : V := (false,false,!x,x)
def v3 (x : Fin 3) : V := (x.val != 1,x.val != 0,false,false)
theorem rankTwo : ∀ x y : Fin 3, f (v3 x) (v3 y) = v3 ⟨(6-x.val-y.val)%3,by omega⟩ := by decide +kernel
#print axioms rankTwo
def direct (x y z : Bool) : V × V × V :=
  let c0 := f (data false) (data z)
  let c1 := f (leaf false) (c0)
  let c2 := f (data x) (c1)
  let c3 := f (data true) (c2)
  let c4 := f (leaf true) (c3)
  let c5 := f (data y) (c4)
  let c6 := f (leaf true) (c5)
  let c7 := f (data x) (c6)
  let c8 := f (leaf true) (c7)
  let c9 := f (data true) (c8)
  let c10 := f (data y) (c9)
  let c11 := f (leaf false) (c10)
  let c12 := f (data false) (c11)
  (data x, data y, c12)
theorem directOK : ∀ x y z : Bool, direct x y z = (data x, data y, data (z ^^ (x && y))) := by decide +kernel
#print axioms directOK
def chain (x y z : Bool) : V × V × V :=
  let c0 := f (data x) (data y)
  let c1 := f (data false) (c0)
  let c2 := f (data false) (data z)
  let c3 := f (leaf false) (c2)
  let c4 := f (c1) (c3)
  let c5 := f (data false) (c1)
  let c6 := f (leaf true) (c4)
  let c7 := f (data true) (c6)
  let c8 := f (c5) (c7)
  let c9 := f (leaf true) (c8)
  let c10 := f (c5) (c9)
  let c11 := f (data false) (c10)
  let c12 := f (leaf false) (c11)
  let c13 := f (data false) (c12)
  let c14 := f (data x) (c5)
  (data x, c14, c13)
theorem chainOK : ∀ x y z : Bool, chain x y z = (data x, data y, data (z ^^ (x && y))) := by decide +kernel
#print axioms chainOK
def recip (x y z : Bool) : V × V × V :=
  let c0 := f (data y) (data x)
  let c1 := f (c0) (data y)
  let c2 := f (data false) (c0)
  let c3 := f (leaf false) (c2)
  let c4 := f (c1) (c3)
  let c5 := f (leaf true) (c4)
  let c6 := f (data true) (c5)
  let c7 := f (c6) (c1)
  let c8 := f (c7) (c6)
  let c9 := f (leaf true) (c7)
  let c10 := f (leaf false) (c9)
  (c8, c10, data z)
theorem recipOK : ∀ x y z : Bool, recip x y z = (data x, data (x ^^ y), data z) := by decide +kernel
#print axioms recipOK

def modPow : Nat → Nat → Nat → Nat → Nat
| 0,_,_,_ => 1
| k+1,b,e,m => ((if e%2==1 then b else 1) * modPow k (b*b%m) (e/2) m)%m
def ok (b m k : Nat) := modPow 12 b ((m-1)/k) m != 1
def trials (p : Nat) := ((List.range 41).all fun i => p%(i+2)!=0)
theorem orders :
  trials 101 && trials 1747 &&
  [2,3].all (fun b => (modPow 12 b 100 101 == 1) &&
                       (modPow 12 b 1746 1747 == 1) &&
                       [2,5].all (ok b 101) &&
                       [2,3,97].all (ok b 1747)) := by decide +kernel
#print axioms orders
end Carrier
