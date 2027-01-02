import Std

/-! The gates of ENACT.md on signed labels. Registers are encoded by
    nonnegative masks and the sign is bit 8. No theorem on pulse amplitudes
    or external records is inferred from these endpoint calculations. -/
namespace Enact

def rows : List Nat := [22,41,73,134,97,146,148,104]

def parity (x : Nat) : Bool :=
  (List.range 8).foldl (fun b i => b ^^ x.testBit i) false

def eta (x y : Nat) : Bool :=
  (List.range 8).foldl (fun b i =>
    let m := 1 <<< i
    let lower := ((rows[i]?.getD 0) &&& (m - 1)) ||| m
    b ^^ (x.testBit i && parity (lower &&& y))) false

def step (a t : Nat) : Nat :=
  let e := eta a t
  if e ^^ eta t a then a ^^^ t ^^^ (if e then 256 else 0) else t

def rail (b : Bool) : Nat := if b then 7 else 1

def run (w : List Nat) (t : Nat) :=
  w.foldl (fun acc a => step a acc) t

def paired (x y : Nat) :=
  let a := run [2,y] x
  let b := step a y
  (step b a, step 4 b)

def route (x y z : Nat) :=
  let u := run [32,35,63] y
  (run [63,35,32] u, run [2,u,1,x,u,x,3] z)

set_option maxRecDepth 32768
set_option maxHeartbeats 5000000

theorem negate : ∀ b : Bool, run [4,2] (rail b) = rail (!b) := by decide

theorem add : ∀ x z : Bool, run [3,rail x,2] (rail z) = rail (z ^^ x) := by decide

theorem swapToggle : ∀ x y : Bool, paired (rail x) (rail y) = (rail y, rail (!x)) := by decide

theorem toffoli : ∀ x y z : Bool,
    route (rail x) (rail y) (rail z) = (rail y, rail (z ^^ (x && y))) := by decide

#print axioms negate
#print axioms add
#print axioms swapToggle
#print axioms toffoli
end Enact
