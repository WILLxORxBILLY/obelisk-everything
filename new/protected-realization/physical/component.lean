import Std
namespace Aperture

-- Positive birth 3=1 xor 2, and the signed first transvection on the plane.
def turn (u v s : Bool) := (u ^^ v,v,s ^^ (v && u))
def undo (r : Bool × Bool × Bool) := (r.1 ^^ r.2.1,r.2.1,r.2.2)
theorem compact (u v s : Bool) : undo (turn u v s) = (u,v,s ^^ (u && v)) := by
  cases u <;> cases v <;> cases s <;> rfl

-- Any section change adds the same bit to the two hit increments.
def gauge (u v : Bool) (f : Bool → Bool → Bool) := (u && v) ^^ f u v ^^ f (u ^^ v) v
theorem sectionChange (f : Bool → Bool → Bool) (u v : Bool) :
    gauge u v f = ((u && v) ^^ (v && (f false true ^^ f true true))) := by
  cases u <;> cases v <;> simp [gauge] <;>
    cases f false false <;> cases f true false <;> cases f false true <;> cases f true true <;> rfl

def echo (u v : Bool) :=
  let a := u && v
  (a, ((!u && v) ^^ a ^^ v), ((!u && !v) ^^ a ^^ u ^^ v ^^ true), ((u && !v) ^^ a ^^ u))
theorem erase (u v : Bool) : echo u v = (u && v,false,false,false) := by
  cases u <;> cases v <;> rfl
theorem phaseVisits (u v p q : Bool) :
    ((u == p && v == q).toNat + (!u == p && v == q).toNat +
      (!u == p && !v == q).toNat + (u == p && !v == q).toNat) = 1 := by
  cases u <;> cases v <;> cases p <;> cases q <;> decide

def defect (x y a b c d : Bool) :=
  (x && y) ^^ ((x ^^ a) && (y ^^ b)) ^^ ((x ^^ c) && (y ^^ d)) ^^ ((x ^^ a ^^ c) && (y ^^ b ^^ d))
theorem polar (x y a b c d : Bool) : defect x y a b c d = ((a && d) ^^ (b && c)) := by
  cases x <;> cases y <;> cases a <;> cases b <;> cases c <;> cases d <;> rfl

-- The first affine packing maps the odd strings to AND and its complement.
theorem oddPack (a b c d : Bool) (h : (a ^^ b ^^ c ^^ d) = true) :
    (c ^^ ((a ^^ c) && (b ^^ c))) =
      decide (a.toNat + b.toNat + c.toNat + d.toNat = 3) := by
  cases a <;> cases b <;> cases c <;> cases d <;> first | rfl | contradiction

-- Sum the two Hadamard paths at fixed output x,y,z and fixed input weight.
def amp (x y z : Bool) (k : Nat) : Int :=
  let w := (x ^^ false).toNat + (y ^^ false).toNat + (!(x ^^ y)).toNat
  let v := (!x).toNat + (!y).toNat + 1 + (x ^^ y).toNat
  (if k == w then 1 else 0) + (if k == v then (if z then -1 else 1) else 0)
    + (if k == w+2 then (if z then 1 else -1) else 0)
    + (if k == v+2 then -1 else 0)
theorem polynomial : ∀ x y z : Bool, ∀ k : Fin 7,
  amp x y z k.val = (if x && y && z then -1 else 1) *
    (if k.val == 1 then 1 else if k.val == 5 then -1 else 0) := by decide +kernel
end Aperture
#print axioms Aperture.compact
#print axioms Aperture.sectionChange
#print axioms Aperture.erase
#print axioms Aperture.phaseVisits
#print axioms Aperture.polar
#print axioms Aperture.oddPack
#print axioms Aperture.polynomial
