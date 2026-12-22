import Obelisk.Recovery

namespace Cube.Packed

abbrev Edge := Nat × Nat
def width (n : Nat) := 24 <<< n
def full (n : Nat) := (1 <<< width n) - 1
def absent (n k : Nat) := full n / ((1 <<< width k) + 1)
def present (n k : Nat) := absent n k <<< width k

-- row a is toggled before the edge (x,y) is appended.
def hit (a x y : Nat) : Bool :=
  let z := a ^^^ y
  (a != x) && (z != 0) && ((z &&& (z-1)) == 0)

def negMask (n x y : Nat) : List Edge → Nat → Nat
  | [], _ => 0
  | (a,_) :: t, k =>
    (if hit a x y then present n k else 0) ^^^ negMask n x y t (k+1)

def step (es : List Edge) (p m : Nat) : List Edge → Nat → Nat
  | [], _ => 0
  | (x,y) :: t, k =>
    let mask := negMask es.length x y es 0
    let w := ((p &&& (full es.length ^^^ mask)) ||| (m &&& mask)) &&& absent es.length k
    (w <<< width k) + step es p m t (k+1)

def table (es : List Edge) : Nat → Nat × Nat
  | 0 => (1,0)
  | t+1 =>
    let u := table es t
    (step es u.1 u.2 es 0, step es u.2 u.1 es 0)

def split (es : List Edge) : Nat × Nat :=
  let u := table es es.length
  let d := width es.length - 24
  (u.1 >>> d, u.2 >>> d)

def face : List Edge := [(0,1),(3,1),(3,2),(0,2)]
def bent : List Edge := [(0,1),(3,1),(3,2),(6,2),(6,4),(0,4)]
def skew : List Edge := [(0,1),(3,1),(3,7),(6,7),(6,4),(0,4)]
def ten : List Edge := [(0,1),(3,1),(3,2),(6,2),(6,7),(5,7),(5,4),(12,4),(12,8),(0,8)]

set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem faceCounts : split face = (24,0) := by decide +kernel
theorem bentCounts : split bent = (408,312) := by decide +kernel
theorem skewCounts : split skew = (360,360) := by decide +kernel
theorem tenCounts : split ten = (1810560,1818240) := by decide +kernel

theorem negative : (split ten).1 + 7680 = (split ten).2 := by
  rw [tenCounts]
end Cube.Packed
