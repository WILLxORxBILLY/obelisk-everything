import Init
set_option autoImplicit false
/-!
Section 8d of NEW-RESULTS.md as a checked finite theorem.

A reading is one period `s` of a periodic binary sequence (positions 0 .. P-1, cyclic).
* F16 fibre by fibre: every value of the current reading leaves the next one free (both next
  values occur after it).
* F15, one added reading: the current and the previous reading together determine the next.
Theorem (`only_0011`): for every primitive period P from 1 to 12, the only readings that meet both
are the four rotations of 0011.  Checked by kernel evaluation over all 8,190 lists.  (Without
primitivity, 00110011 and its rotations also pass: they are 0011 written twice.)
-/
namespace Readings

def at' (s : List Bool) (i : Nat) : Bool := s.getD (i % s.length) false

def idx (s : List Bool) : List Nat := List.range s.length

/-- every attained value of `now` leaves `next` free -/
def freeEach (s : List Bool) : Bool :=
  [false, true].all fun v =>
    let nexts := (idx s).filter (fun i => at' s i == v) |>.map (fun i => at' s (i + 1))
    nexts.isEmpty || (nexts.contains false && nexts.contains true)

/-- `now` and `before` determine `next` -/
def coveredByTwo (s : List Bool) : Bool :=
  (idx s).all fun i => (idx s).all fun j =>
    !(at' s i == at' s j && at' s (i + s.length - 1) == at' s (j + s.length - 1)) ||
      at' s (i + 1) == at' s (j + 1)

/-- one primitive period: not a repetition of a shorter block -/
def primitive (s : List Bool) : Bool :=
  (List.range s.length).all fun d =>
    d == 0 || s.length % d != 0 || (idx s).any (fun i => at' s i != at' s (i + d))

def isRotOf0011 (s : List Bool) : Bool :=
  [[false,false,true,true],[false,true,true,false],[true,true,false,false],[true,false,false,true]].contains s

def allLists : Nat → List (List Bool)
  | 0 => [[]]
  | n + 1 => (allLists n).flatMap fun l => [false :: l, true :: l]

def upTo12 : List (List Bool) := (List.range 12).flatMap fun k => allLists (k + 1)

theorem only_0011 : upTo12.all (fun s => !(primitive s && freeEach s && coveredByTwo s) || isRotOf0011 s) = true := by
  decide +kernel

theorem rotations_meet : [[false,false,true,true],[false,true,true,false],[true,true,false,false],[true,false,false,true]].all
    (fun s => freeEach s && coveredByTwo s) = true := by
  decide +kernel

end Readings
#print axioms Readings.only_0011
#print axioms Readings.rotations_meet
