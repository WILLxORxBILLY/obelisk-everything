import Obelisk.Recovery
namespace Imprint
set_option autoImplicit false
abbrev Rec {X Y Z : Type} (r : X → Y) (t : X → Z) :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x,x,rfl⟩ = t x

-- Twelve rows of twelve bits. Slot numbers only index the proof.
def slots := List.range 12
def row (g i : Nat) := (g >>> (12*i)) &&& 4095
def bit (r i : Nat) := (r >>> i) &&& 1 == 1
def deg (r : Nat) := (slots.filter (bit r)).length
def small (g i : Nat) : Bool := deg (row g i) <= 3
def seed := slots.foldl (fun g i =>
  g ||| (slots.foldl (fun r j =>
    if [1,2,4,6,8,10,11].contains ((12+j-i)%12) then r ||| (1 <<< j) else r) 0 <<< (12*i))) 0
def allow (g i j : Nat) : Bool :=
  let x := row g i
  let y := row g j
  let c := x &&& y
  bit x j && (
    ((deg c == 5) && (deg x == 7) && (deg y == 7) &&
      slots.all (fun z => !(bit c z) || deg (row g z) == 7)) ||
    ((deg c == 3) && ((deg x == 7 && deg y == 8) || (deg x == 8 && deg y == 7))) ||
    ((deg c == 4) && deg x == 8 && deg y == 8))
def turn (g i j : Nat) : Nat :=
  let r := row g i ^^^ (1 <<< j)
  let col := slots.foldl (fun m k => if bit r k then m ||| (1 <<< (12*k+j)) else m) 0
  g ^^^ (r <<< (12*j)) ^^^ col

-- Six alternating words at the surviving undirected edge.
def ring (a b : Nat) : List Nat :=
  let z := if (12+b-a)%12 == 2 then (a+11)%12 else (a+1)%12
  let g := turn seed a b
  let h := turn g a z
  let k := turn h z a
  let m := turn k a z
  let n := turn m z a
  [g,h,k,m,n,turn n a z]
def first (a b : Nat) := ((12+b-a)%12 == 2 || (12+b-a)%12 == 10)
def initial := slots.all fun a => deg (row seed a) == 7 &&
  slots.all fun b => (allow seed a b == first a b)
-- Counterfactual deletion of all incident links. Never executed by the system.
def cut (g b : Nat) := slots.foldl (fun m i =>
  if i == b then m else m ||| ((row g i &&& (4095 ^^^ (1 <<< b))) <<< (12*i))) 0
def check (a b : Nat) : Bool :=
  let states := ring a b
  states.all fun g =>
    slots.all (fun i => (small g i == (i == b))) &&
    slots.any (fun i => slots.any fun j => allow g i j) &&
    slots.all (fun i => slots.all fun j => !(allow g i j) ||
      ((allow g j i && turn g i j != g && states.contains (turn g i j)) &&
        (!(allow (cut g b) i j) && i != b && j != b)))
set_option maxRecDepth 10000
set_option maxHeartbeats 4000000
theorem start : initial = true := by decide +kernel
def rowCheck (a : Nat) := slots.all fun b => !(allow seed a b) || check a b
theorem c0 : rowCheck 0 = true := by decide +kernel
theorem c1 : rowCheck 1 = true := by decide +kernel
theorem c2 : rowCheck 2 = true := by decide +kernel
theorem c3 : rowCheck 3 = true := by decide +kernel
theorem c4 : rowCheck 4 = true := by decide +kernel
theorem c5 : rowCheck 5 = true := by decide +kernel
theorem c6 : rowCheck 6 = true := by decide +kernel
theorem c7 : rowCheck 7 = true := by decide +kernel
theorem c8 : rowCheck 8 = true := by decide +kernel
theorem c9 : rowCheck 9 = true := by decide +kernel
theorem c10 : rowCheck 10 = true := by decide +kernel
theorem c11 : rowCheck 11 = true := by decide +kernel
theorem allChecks : slots.all rowCheck = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all rowCheck = true
  simp [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11]
end Imprint
