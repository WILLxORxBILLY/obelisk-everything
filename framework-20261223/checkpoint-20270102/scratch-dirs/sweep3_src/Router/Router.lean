import Basis
namespace Exchange
open Act
open ObeliskV6.Bridges.QuaternionFourClass (G)
set_option maxHeartbeats 65000000
set_option maxRecDepth 9000

-- A total extension off the fourteen encountered patterns is arbitrary.
def route (p q r s a b : Bool) : Act :=
  let n := p.toNat*32+q.toNat*16+r.toNat*8+s.toNat*4+a.toNat*2+b.toNat
  if n == 24 then F else
  if n == 36 then D else
  if n == 40 then D else
  if n == 42 then C else
  if n == 50 then F else
  if n == 51 then D else
  if n == 53 then F else
  if n == 56 then C else
  if n == 58 then F else
  if n == 60 then D else
  c

def pick (k r : Bool) (s : Sites) :=
  route (allow k r s D) (allow k r s F) (allow k r s C) (allow k r s c)
    (s.a == 0) (axis s.u == axis s.b)
def move (k r : Bool) (s : Sites) := attempt k r s (pick k r s)
def legal (k r : Bool) (s : Sites) := allow k r s (pick k r s)
def report (e : Bool) (s : Sites) := if e then s.a == 0 else s.u == 0
def safe (k r e : Bool) (s : Sites) := legal k r s && !report (!e) s

-- The path is a certificate only. The running rule sees neither the path
-- nor its position nor the correct answer.
def verifies (k r e : Bool) (s : Sites) : List Sites → Bool
  | [] => true
  | t :: ts => safe k r e s && decide (move k r s = t) && verifies k r e t ts

def arrival (r e : Bool) (u v : G) := seat r (mark e u) v e
def segment (k r e : Bool) (u v : G) : List Sites :=
  let b := compose r v u
  match k == r, e with
  | false, false =>
    [⟨b,u,v,b⟩,
     ⟨minus u,u,v,b⟩,
     ⟨minus u,minus v,v,b⟩,
     ⟨0,minus v,v,b⟩,
     ⟨u,minus v,v,b⟩,
     ⟨u,u,v,b⟩]
  | true, true =>
    [⟨b,minus u,v,b⟩,
     ⟨b,minus u,v,v⟩,
     ⟨b,0,v,v⟩,
     ⟨b,0,v,minus b⟩,
     ⟨b,u,v,minus b⟩,
     ⟨minus u,u,v,minus b⟩]
  | false, true =>
    [⟨minus b,minus u,v,b⟩,
     ⟨minus u,minus u,v,b⟩,
     ⟨minus u,v,v,b⟩,
     ⟨minus u,0,v,b⟩,
     ⟨minus u,0,v,0⟩,
     ⟨minus u,0,v,minus b⟩,
     ⟨minus u,v,v,minus b⟩,
     ⟨minus u,u,v,minus b⟩]
  | true, false =>
    [⟨minus b,u,v,b⟩,
     ⟨minus b,u,v,minus v⟩,
     ⟨0,u,v,minus v⟩,
     ⟨b,u,v,minus v⟩,
     ⟨b,u,v,b⟩,
     ⟨u,u,v,b⟩]

def correct (k r e : Bool) (u v : G) :=
  let l := segment k r e u v
  verifies k r e (seat r u v e) l && l.any (report e) &&
    decide (l.getLast? = some (arrival r e u v)) &&
    (l.length == (if e && k != r then 8 else 6))
