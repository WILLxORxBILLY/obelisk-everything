import Kernel
open OblStudy
set_option maxRecDepth 8000
set_option maxHeartbeats 8000000
-- This total turn on z,a,b,c swaps b,c, and fixes z,a.
def turn4 (x : Nat) : Nat :=
  (x &&& 3) ||| ((x &&& 4) <<< 1) ||| ((x &&& 8) >>> 1)
def reuse4 (x : Nat) := covers 15 [x] [turn4 x]
def future4 (x : Nat) := covers 15 [x,turn4 x] [10,12]
def span16 (rs : List Nat) : List Nat :=
  rs.foldl (fun acc r => acc ++ acc.map (fun a => a ^^^ r)) [0,65535]
def odd16 (w x : Nat) :=
  (List.range 16).foldl (fun a i => a ^^ (w.testBit i && x.testBit i)) false
def star (r t : List Nat) (w k : Nat) : Bool :=
  match r with
  | [_,_,_,_,y,_,c] =>
     if k == 0 then t.all (span16 r).contains
     else k == 1 && t.all (span16 ((c &&& y)::r)).contains &&
         !(odd16 w 65535) && !(r.any (odd16 w)) && t.any (odd16 w)
  | _ => false

