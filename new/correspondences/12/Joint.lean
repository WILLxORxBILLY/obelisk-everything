import Std
namespace Joint
set_option maxHeartbeats 16000000
set_option synthInstance.maxSize 8192
set_option synthInstance.maxHeartbeats 1000000
-- A flip of the section by a binary character commutes with every product.
-- u and v are the character values of the input grades, c the cocycle.
theorem character (s t u v c : Bool) :
  ((s ^^ u) ^^ (t ^^ v) ^^ c) = ((s ^^ t ^^ c) ^^ (u ^^ v)) := by
  decide +revert +kernel
theorem blind (s t u : Bool) :
    (s ^^ u) ^^ (t ^^ u) = (s ^^ t) := by decide +revert +kernel
theorem registered (maker target fault : Bool) :
    (maker ^^ target) ^^ (maker ^^ (target ^^ fault)) = fault := by
  decide +revert +kernel
-- Universal extra coordinate of the lift on a positive addition.
theorem extra (x y : Bool) : (!(x ^^ y ^^ true)) = ((!x) ^^ (!y)) := by
  decide +revert +kernel
-- Signed crossing cube on a positive pair with square exponents p and q.
abbrev Triple := Bool × Bool × Bool
def cube (p q x y : Bool) := (x ^^ p ^^ q, y ^^ (!p))
def left (p x : Bool) (v : Triple) : Triple :=
  let w := cube p x v.1 v.2.1
  (w.1,w.2,v.2.2)
def right (x q : Bool) (v : Triple) : Triple :=
  let w := cube x q v.2.1 v.2.2
  (v.1,w.1,w.2)
theorem pulse (a b c p x q : Bool) :
  left p x (right x q (left p x (a,b,c))) = (a,b ^^ x ^^ q,c ^^ (!x)) := by
  decide +revert +kernel
-- For the two actual short-bank orientations, two more left actions
-- on a hit add p to the target sign. The centre square exponent is one.
theorem repair (a b c p : Bool) :
  let v := left p true (right true (!p) (left p true (a,b,c)))
  (v.1,v.2.1 ^^ p,v.2.2) = (a,b,c) := by decide +revert +kernel
theorem silent (a b c : Nat) :
    let swapL := fun v : Nat × Nat × Nat => (v.2.1,v.1,v.2.2)
    let swapR := fun v : Nat × Nat × Nat => (v.1,v.2.2,v.2.1)
    swapL (swapR (swapL (a,b,c))) = (c,b,a) := by rfl
theorem twoPass (h k : Bool) :
   ((!h) ^^ (!k)) = (h ^^ k) := by decide +revert +kernel
-- In the distinct prefix convention, 0..3 name A,B,C,D.
def word (u v w z : Bool) : List Nat :=
 [if u then 2 else 0, if v then 3 else 1, if u then 0 else 2, if v then 1 else 3,
  if w then 3 else 1, if z then 2 else 0, if w then 1 else 3, if z then 0 else 2]
def parity : List Nat → Bool
 | [] => false
 | a :: t => t.foldr (fun b r => decide (a>b) ^^ r) (parity t)
theorem distinctSign (u v w z : Bool) :
    parity (word u v w z) = (u ^^ v ^^ w ^^ z) := by decide +revert +kernel
theorem cannotSeparate (f : Bool → Bool) (h : f false = f true) :
   ¬ ∃ d : Bool → Bool, ∀ x, d (f x) = x := by
  rintro ⟨d,e⟩
  have a := e false
  rw [h,e] at a
  contradiction
-- Two permutations on two points are XOR updates.
theorem binaryPermutation (f : Bool → Bool) (h : f false ≠ f true) (x : Bool) :
    f x = (x ^^ f false) := by
  cases x <;> cases a : f false <;> cases b : f true <;> simp_all
#print axioms character
#print axioms blind
#print axioms registered
#print axioms extra
#print axioms pulse
#print axioms repair
#print axioms silent
#print axioms twoPass
#print axioms distinctSign
#print axioms cannotSeparate
#print axioms binaryPermutation
-- Four prefix parities, recovered from the current hit vector.
def steer (a b c d : Bool) (j : Fin 4) :=
  let e := a ^^ b ^^ c ^^ d
  let b' := (a ^^ c ^^ d) ^^ e
  let c' := true ^^ (true ^^ a ^^ b ^^ d) ^^ e
  let d' := (a ^^ b ^^ c) ^^ e
  if j = 0 then b' ^^ c' ^^ d' else if j = 1 then c' ^^ d' else if j = 2 then d' else false
theorem insertion (a b c d : Bool) (j : Fin 4) :
    steer a b c d j = ((decide (j < 1) && b) ^^ (decide (j < 2) && c) ^^
                         (decide (j < 3) && d)) := by decide +revert +kernel
theorem sample (original fault predicted : Bool) :
    (original ^^ (original ^^ predicted ^^ fault)) = (predicted ^^ fault) := by
  decide +revert +kernel
#print axioms insertion
#print axioms sample
end Joint
