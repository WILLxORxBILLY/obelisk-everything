import Census
namespace Eight
set_option maxRecDepth 10000
set_option maxHeartbeats 14000000

def H : List G := [36,96,67,99,100]
def S : List G := [68,103,71,64,35,3,4,32,39,7]
def vAt (v : List G) (i : Nat) : G := (v[i]?).getD 0

-- Count every unordered positive parent choice, then every incident,
-- unequal, silent actor/recipient pair for that positive junction.
def openings (u : Bool) : List (Nat × Nat) :=
  let v := roots u
  (List.range 8).flatMap fun i =>
    ((List.range i).filter fun j => B (vAt v i) (vAt v j)).map (fun j => (i,j))

def firsts (u : Bool) (p : Nat × Nat) : List (Option Nat) :=
  let x := roots u
  let v := x ++ [vAt x p.1 ^^^ vAt x p.2]
  [p.1,p.2,8].flatMap fun j =>
    (List.range 9).filterMap fun i =>
      let a := vAt v i
      let t := vAt v j
      if i != j && a != t && !B a t then
        if H.contains (a ^^^ t) then some (some ((v.set j (a ^^^ t)).countP S.contains))
        else some none
      else none

def prices (u : Bool) :=
  let initial := openings u
  let free := initial.flatMap (firsts u)
  let now := free.filterMap id
  [initial.length,free.length,now.length,now.count 2,now.count 3,now.countP (fun x => 4 ≤ x)]

theorem variantsE : prices false = [12,120,14,10,4,0] := by decide +kernel
theorem variantsU : prices true = [20,136,13,8,5,0] := by decide +kernel

-- A fifth-depth search over only successful corrections. Every accepted
-- branch tests whether the target already has the opposite lift.
def noShort (u : Bool) (x : W) : Nat → Bool
  | 0 => x != twist (target u) true
  | n+1 =>
    x != twist (target u) true &&
    (List.range 5).all fun i =>
      let a := actor u i
      if B x.1 a.1 then noShort u (mul x a) n else true

theorem short (u : Bool) : noShort u (target u) 5 = true := by cases u <;> decide +kernel

theorem charge (setup test undo extra : Nat)
    (start : 7 ≤ setup) (paid : 8 ≤ test) (back : 7 ≤ undo) (born : 2 ≤ extra) :
    24 ≤ setup + test + undo + extra := by omega

end Eight
#print axioms Eight.variantsE
#print axioms Eight.variantsU
#print axioms Eight.short
#print axioms Eight.charge
