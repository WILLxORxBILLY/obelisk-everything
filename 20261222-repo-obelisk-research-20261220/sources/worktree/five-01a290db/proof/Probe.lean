import Obelisk
open ObeliskV6.Bridges.FourStates
namespace Five
def rails (n : Nat) : S :=
  match n with
  | 0 => isS
  | 1 => neitherS
  | 2 => isNotS
  | _ => bothS
def code (s : S) : Nat :=
  match s with
  | (true,false) => 0
  | (false,false) => 1
  | (false,true) => 2
  | (true,true) => 3
abbrev P := Nat × Nat
def m (p : P) : P :=
  let q := R (rails p.1) (rails p.2)
  (code q.1, code q.2)
def cap (p : P) := m (Bqinv (m p))
def tag (x y z : Nat) :=
  let q := Bq (m (y,z))
  Bqinv ((cap (x,q.1)).2,q.2)
theorem cap_top : pairs4.all (fun p => p.1 == p.2 || (cap p).2 == 3) = true := by decide
theorem hidden : [1,3].all (fun x => [0,2].all (fun y => [0,2].all (fun z =>
  (tag x y z).2 == (if y == z then 1 else 3)))) = true := by decide
theorem switch : L4.all (fun t => m (1,t) == (1,t) && m (3,t) == (t,3)) = true := by decide
def ev (n : Nat) := if n % 2 == 0 then 1 else 0
def weight (p : P) := ev p.1 + ev p.2
theorem cost : pairs4.all (fun p =>
  weight (Bq p) == weight p && weight (Bqinv p) == weight p &&
  weight (m p) + (if p == (0,2) || p == (2,0) then 2 else 0) == weight p) = true := by decide
def back (a b : Nat) : Nat × P :=
  let r := m (a,b)
  let s := Bqinv r
  let u := Bqinv (s.2,3)
  let v := Bq (s.1,u.1)
  (v.1,m (v.2,u.2))
theorem reset : [1,3].all (fun a => [0,2].all (fun b =>
  back a b == (a,b,3))) = true := by decide
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms cap_top
#print axioms hidden
#print axioms switch
#print axioms cost
#print axioms reset
end Five
namespace Five
abbrev Quad := Nat × Nat × Nat × Nat
def go (a : Quad) (i : Int) : Quad :=
  let g := if i > 10 then m else if i < 0 then Bqinv else Bq
  let j := i.natAbs % 10
  let (x,e,z,y) := a
  if j == 1 then
    let b := g (x,e)
    (b.1,b.2,z,y)
  else if j == 2 then
    let b := g (e,z)
    (x,b.1,b.2,y)
  else
    let b := g (z,y)
    (x,e,b.1,b.2)
def hand : List Int :=
  [-2,12,-2,12,11,1,11,1,1,2,13,-2,3,-2,1,1,12]
def odds : List Nat := [1,3]
def evens : List Nat := [0,2]
set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem handoff : odds.all (fun x => evens.all (fun e =>
    odds.all (fun z => odds.all (fun y =>
      hand.foldl go (x,e,z,y) == (y,x ^^^ e ^^^ z ^^^ y ^^^ 3,3,y))))) = true := by decide
abbrev C := Bool × Bool × Bool
def stepC (p q : C) : C := (q.1,p.2.1,true)
def takeLeft (t : C × C × C) := (stepC t.1 t.2.1,t.2.1,t.2.2)
def takeRight (t : C × C × C) := (t.1,stepC t.2.1 t.2.2,t.2.2)
theorem braidC (t : C × C × C) :
    takeLeft (takeRight (takeLeft t)) = takeRight (takeLeft (takeRight t)) := rfl
#print axioms handoff
#print axioms braidC
end Five
namespace Five
def guardStep (p : P) (y : Nat) := if p.1 == y then p else Bq p
def settle (p : P) (y : Nat) := guardStep (guardStep (guardStep p y) y) y
theorem mixed : pairs4.all (fun p => L4.all (fun y =>
  p.1 % 2 == p.2 % 2 || settle p y == (y,(y + p.2 + 4 - p.1)%4))) = true := by decide
theorem sameTask : odds.all (fun x => evens.all (fun e =>
    odds.all (fun y => settle (x,e) y == (y,x ^^^ e ^^^ y)))) = true := by decide
def short : List Int := [11,1,11,1,1,2,13,-2,3,-2,1,1,12]
set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem spare : odds.all (fun x => evens.all (fun e => odds.all (fun y =>
  short.foldl go (x,e,3,y) == (y,x ^^^ e ^^^ y,3,y)))) = true := by decide
theorem idem (p q : C) : stepC (stepC p q) q = stepC p q := rfl
#print axioms mixed
#print axioms sameTask
#print axioms spare
#print axioms idem
end Five
namespace Five
def makeCopy (p : Quad) := ([11,1,11,12,-1] : List Int).foldl go p
set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem copy_ports : odds.all (fun x => evens.all (fun e => odds.all (fun y =>
    let s := x ^^^ e ^^^ 3
    let p := makeCopy (x,e,y,0)
    p == (if y == 1 then (1,1,s,0) else (s,3,3,0)) && makeCopy p == p))) = true := by decide
def outPort (q : Quad) : Bool := q.1 == q.2.1
def selected (q : Quad) : Nat := if outPort q then 1 else 3
theorem port_decoder : odds.all (fun x => evens.all (fun e => odds.all (fun y =>
    selected (makeCopy (x,e,y,0)) == y))) = true := by decide
#print axioms copy_ports
#print axioms port_decoder
end Five
namespace Five
def vword : List Int := [11,1,11,12,-1,2,12]
def route (p : Quad) : Quad :=
  let (x,e,y,_) := p
  if x != e && x != y && e != y then go p 1
  else if go p 11 == p then go p 12 else go p 11
def confluent (p : Quad) : Bool :=
  let (x,e,y,_) := p
  (x != e && x != y && e != y) || go p 11 == p || go p 12 == p || go p 11 == go p 12
set_option maxRecDepth 4096 in
set_option maxHeartbeats 2000000 in
theorem common_result : odds.all (fun x => evens.all (fun e => odds.all (fun y =>
  let s := x ^^^ e ^^^ y
  let p : Quad := (x,e,y,0)
  let q := route p
  let r := route q
  let u := route r
  confluent p && confluent q && confluent r && go u 11 == u && go u 12 == u &&
    u == (if y == 1 then (1,1,s,0) else (s,3,3,0)) && vword.foldl go p == u))) = true := by decide
#print axioms common_result
end Five
