import Machine
/-! Proof certificate only. The machine never inspects this list. -/
namespace SelfRoute
open Obelisk.Readings.MixedWrites.Persistent
open Encounter Pulse Gate
set_option autoImplicit false
set_option maxHeartbeats 12000000
set_option maxRecDepth 20000
def relabel (x y t : V) : V :=
  if t=0 then 0 else if t=1 then x else if t=2 then y else F x y
def cell (x y i j : V) : H :=
  (relabel x y i,if rot x=y then j else xor j (if Products.lo j then 2 else 0))
def cert (x y : V) (n : Fin 64) : Ports :=
  let c := cell x y
  match n.val with
  | 0 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 1 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 0⟩
  | 2 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 0⟩
  | 3 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 1⟩
  | 4 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 2⟩
  | 5 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 2⟩
  | 6 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 0⟩
  | 7 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 0⟩
  | 8 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 9 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 1⟩
  | 10 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 0⟩
  | 11 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 2⟩
  | 12 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 2⟩
  | 13 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 2⟩
  | 14 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 1⟩
  | 15 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 0⟩
  | 16 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 17 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 2⟩
  | 18 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 2⟩
  | 19 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 3⟩
  | 20 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 0⟩
  | 21 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 0⟩
  | 22 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 2⟩
  | 23 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 2⟩
  | 24 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 25 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 3 3⟩
  | 26 => ⟨c 0 2,c 3 1,c 3 0,c 2 2,c 0 1⟩
  | 27 => ⟨c 2 2,c 1 0,c 1 1,c 2 2,c 1 1⟩
  | 28 => ⟨c 0 0,c 0 2,c 0 3,c 1 1,c 0 3⟩
  | 29 => ⟨c 2 0,c 2 2,c 0 3,c 1 1,c 0 3⟩
  | 30 => ⟨c 0 2,c 3 3,c 3 3,c 3 2,c 3 3⟩
  | 31 => ⟨c 2 2,c 1 2,c 1 2,c 3 2,c 0 1⟩
  | 32 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 33 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 1⟩
  | 34 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 2⟩
  | 35 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 1⟩
  | 36 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 0⟩
  | 37 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 0⟩
  | 38 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 1⟩
  | 39 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 2⟩
  | 40 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 41 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 1⟩
  | 42 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 3⟩
  | 43 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 3⟩
  | 44 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 1⟩
  | 45 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 1⟩
  | 46 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 1⟩
  | 47 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 3⟩
  | 48 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 49 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 3⟩
  | 50 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 0⟩
  | 51 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 3⟩
  | 52 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 2⟩
  | 53 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 2⟩
  | 54 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 3⟩
  | 55 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 0⟩
  | 56 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 57 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 2 3⟩
  | 58 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 3 2⟩
  | 59 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 0 0⟩
  | 60 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 3 0⟩
  | 61 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 3 0⟩
  | 62 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 2 3⟩
  | _ => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 3 2⟩

def tag (i : Fin 64) : Gate := if i.val/8=3 then B else if i.val/8=7 then C else A
theorem edges : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ i : Fin 64,
    evolve x y (cert x y i)=cert x y (i+1) ∧ route x y (cert x y i)=tag i :=
  by decide +kernel
#print axioms edges
end SelfRoute
