import Crossing
namespace Native
open Obelisk.Readings.MixedWrites.Persistent
open SelfRoute Pulse Receiver
open ObeliskV6.Bridges.QuaternionClass (Q)
set_option autoImplicit false
set_option maxHeartbeats 48000000
set_option maxRecDepth 35000
set_option synthInstance.maxSize 4000
-- An offline certificate. The physical circuit does not import this module.
def grey (x y : V) (n : Nat) : Ports :=
  let c := cell x y
  match n with
  | 0 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 1 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 0⟩
  | 2 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 0⟩
  | 3 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 1⟩
  | 4 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 2⟩
  | 5 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 2⟩
  | 6 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 0⟩
  | 7 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 0⟩
  | 8 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 0⟩
  | 9 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 0 0⟩
  | 10 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 1 0⟩
  | 11 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 2 1⟩
  | 12 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 1 2⟩
  | 13 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 1 2⟩
  | 14 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 0 0⟩
  | 15 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 1 0⟩
  | 16 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 17 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 1⟩
  | 18 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 0⟩
  | 19 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 2⟩
  | 20 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 2⟩
  | 21 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 2⟩
  | 22 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 1⟩
  | 23 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 0⟩
  | 24 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 1⟩
  | 25 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 3 1⟩
  | 26 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 2 2⟩
  | 27 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 1 1⟩
  | 28 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 2 0⟩
  | 29 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 2 0⟩
  | 30 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 3 1⟩
  | 31 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 2 2⟩
  | 32 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 33 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 1⟩
  | 34 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 3⟩
  | 35 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 3⟩
  | 36 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 1⟩
  | 37 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 1⟩
  | 38 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 1⟩
  | 39 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 3⟩
  | 40 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 1⟩
  | 41 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 2 1⟩
  | 42 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 3 0⟩
  | 43 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 0 2⟩
  | 44 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 3 2⟩
  | 45 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 3 2⟩
  | 46 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 2 1⟩
  | 47 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 3 0⟩
  | 48 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 49 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 1⟩
  | 50 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 2⟩
  | 51 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 1⟩
  | 52 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 0⟩
  | 53 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 0⟩
  | 54 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 1⟩
  | 55 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 2⟩
  | 56 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 1⟩
  | 57 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 1⟩
  | 58 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 3⟩
  | 59 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 3⟩
  | 60 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 1⟩
  | 61 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 1⟩
  | 62 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 1⟩
  | 63 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 3⟩
  | 64 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 65 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 0 2⟩
  | 66 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 2 2⟩
  | 67 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 3 3⟩
  | 68 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 2 0⟩
  | 69 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 2 0⟩
  | 70 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 0 2⟩
  | 71 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 2 2⟩
  | 72 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 0 2⟩
  | 73 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 0 2⟩
  | 74 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 1 2⟩
  | 75 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 2 3⟩
  | 76 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 1 0⟩
  | 77 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 1 0⟩
  | 78 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 0 2⟩
  | 79 => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 1 2⟩
  | 80 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 81 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 3 3⟩
  | 82 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 1 2⟩
  | 83 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 0 0⟩
  | 84 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 1 0⟩
  | 85 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 1 0⟩
  | 86 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 3 3⟩
  | 87 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 1 2⟩
  | 88 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 3 3⟩
  | 89 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 3 3⟩
  | 90 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 2 0⟩
  | 91 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 1 3⟩
  | 92 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 2 2⟩
  | 93 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 2 2⟩
  | 94 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 3 3⟩
  | 95 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 2 0⟩
  | 96 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 97 => ⟨c 3 0,c 3 0,c 0 0,c 0 2,c 2 3⟩
  | 98 => ⟨c 0 2,c 2 3,c 2 0,c 3 2,c 0 1⟩
  | 99 => ⟨c 3 2,c 1 0,c 1 3,c 3 2,c 1 1⟩
  | 100 => ⟨c 0 0,c 0 2,c 0 1,c 1 3,c 0 3⟩
  | 101 => ⟨c 3 0,c 3 2,c 0 1,c 1 3,c 0 3⟩
  | 102 => ⟨c 0 2,c 2 1,c 2 1,c 2 2,c 2 3⟩
  | 103 => ⟨c 3 2,c 1 2,c 1 2,c 2 2,c 0 1⟩
  | 104 => ⟨c 0 0,c 0 0,c 0 0,c 0 2,c 2 3⟩
  | 105 => ⟨c 2 0,c 2 0,c 0 0,c 0 2,c 2 3⟩
  | 106 => ⟨c 0 2,c 1 3,c 1 0,c 2 2,c 3 2⟩
  | 107 => ⟨c 2 2,c 3 0,c 3 3,c 2 2,c 0 0⟩
  | 108 => ⟨c 0 0,c 0 2,c 0 1,c 3 3,c 3 0⟩
  | 109 => ⟨c 2 0,c 2 2,c 0 1,c 3 3,c 3 0⟩
  | 110 => ⟨c 0 2,c 1 1,c 1 1,c 1 2,c 2 3⟩
  | 111 => ⟨c 2 2,c 3 2,c 3 2,c 1 2,c 3 2⟩
  | 112 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 113 => ⟨c 3 0,c 3 0,c 0 0,c 0 0,c 1 3⟩
  | 114 => ⟨c 0 2,c 2 3,c 2 0,c 3 0,c 3 0⟩
  | 115 => ⟨c 3 2,c 1 0,c 1 3,c 3 0,c 2 3⟩
  | 116 => ⟨c 0 0,c 0 2,c 0 1,c 1 1,c 3 2⟩
  | 117 => ⟨c 3 0,c 3 2,c 0 1,c 1 1,c 3 2⟩
  | 118 => ⟨c 0 2,c 2 1,c 2 1,c 2 0,c 1 3⟩
  | 119 => ⟨c 3 2,c 1 2,c 1 2,c 2 0,c 3 0⟩
  | 120 => ⟨c 0 0,c 0 0,c 0 0,c 0 0,c 1 3⟩
  | 121 => ⟨c 2 0,c 2 0,c 0 0,c 0 0,c 1 3⟩
  | 122 => ⟨c 0 2,c 1 3,c 1 0,c 2 0,c 0 1⟩
  | 123 => ⟨c 2 2,c 3 0,c 3 3,c 2 0,c 3 1⟩
  | 124 => ⟨c 0 0,c 0 2,c 0 1,c 3 1,c 0 3⟩
  | 125 => ⟨c 2 0,c 2 2,c 0 1,c 3 1,c 0 3⟩
  | 126 => ⟨c 0 2,c 1 1,c 1 1,c 1 0,c 1 3⟩
  | _ => ⟨c 2 2,c 3 2,c 3 2,c 1 0,c 0 1⟩

def shadow (x y : V) (q : Q) (c : Bool) (i : Fin 8) :=
  grey x y (16*q.val+8*c.toNat+i.val)
def pause (p : Ports) : Bool := p.r.1==0 && p.d.1==0 && p.u.1==0
theorem greyOpen : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool,
    shadow x y q b 0=picture x y (q,false) := by decide +kernel
theorem greyEdges : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ b : Bool, ∀ i : Fin 8,
    let req := if i=0 then some b else none
    let p := shadow x y q b i
    (control x y req p).1=b ∧
    fixed x y b p =
      (if i=7 then picture x y (Receiver.shift q b,false) else shadow x y q b (i+1)) :=
  by decide +kernel
theorem boundary : ∀ x y : V, x≠0 → y≠0 → x≠y → ∀ q : Q, ∀ m b : Bool, ∀ i : Fin 8,
    pause (tracePoint x y (q,m) b i) = (i==0) := by decide +kernel
end Native
