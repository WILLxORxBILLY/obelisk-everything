import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
namespace OutsideCounterexample
def baseline (a : Nat → Bool) : Bool :=
  let p0 := (((a 0 ^^ a 1 ^^ a 3 ^^ a 5 ^^ a 7)) && ((a 0 ^^ a 4 ^^ a 5)))
  let p1 := (((a 1 ^^ a 2 ^^ a 3)) && ((a 1 ^^ a 2 ^^ a 4 ^^ a 5 ^^ a 6)))
  let p2 := (((a 4 ^^ a 5 ^^ a 7)) && ((a 0 ^^ a 1 ^^ a 3 ^^ a 4 ^^ a 7)))
  let p3 := (((a 1 ^^ a 3 ^^ a 6)) && ((a 2 ^^ a 3 ^^ a 4 ^^ a 5 ^^ a 6)))
  let g1 := ((p0) && (p1))
  let s1 := (p0 ^^ p1 ^^ g1)
  let g2 := ((s1) && (p2))
  let s2 := (s1 ^^ p2 ^^ g2)
  let g3 := ((s2) && (p3))
  let s3 := (s2 ^^ p3 ^^ g3)
  (s3)

def candidate (a : Nat → Bool) : Bool :=
  let p0 := (((a 0 ^^ a 1 ^^ a 3 ^^ a 5 ^^ a 7)) && ((a 0 ^^ a 4 ^^ a 5)))
  let p1 := (((a 1 ^^ a 2 ^^ a 3)) && ((a 1 ^^ a 2 ^^ a 4 ^^ a 5 ^^ a 6) ^^ p0))
  let p2 := (((a 4 ^^ a 5 ^^ a 7) ^^ p1) && ((a 0 ^^ a 1 ^^ a 3 ^^ a 4 ^^ a 7) ^^ p1))
  let p3 := (((a 1 ^^ a 3 ^^ a 6) ^^ p2) && ((a 2 ^^ a 3 ^^ a 4 ^^ a 5 ^^ a 6) ^^ p0 ^^ p2))
  let g1 := ((p0) && (p1 ^^ p1 ^^ p2))
  let s1 := (p0 ^^ p1 ^^ g1)
  let g2 := ((s1) && (p2 ^^ p1))
  let s2 := (s1 ^^ p2 ^^ g2)
  let g3 := ((s2 ^^ p1) && (p3 ^^ p1))
  let s3 := (s2 ^^ p3 ^^ g3)
  (s3 ^^ p3)

def coeff (f : (Nat → Bool) → Bool) (omitted : Nat) : Bool :=
  (List.range 256).foldl (fun p z => if Nat.land z omitted = 0 then p ^^ f (fun i => Nat.testBit z i) else p) false

set_option maxRecDepth 100000 in
set_option maxHeartbeats 4000000 in
/-- The degree-five omission coefficient differs at {0,1,2}. -/
theorem cubic_difference : coeff baseline 7 ≠ coeff candidate 7 := by
  decide +kernel
#print axioms cubic_difference
end OutsideCounterexample
