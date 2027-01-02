import Std

/-! Kernel checks for the two small quotient Walsh criteria of FLAT.md. -/
namespace FlatWalsh

def signAt (s i : Nat) : Int := if s.testBit i then -1 else 1
def parity (z i : Nat) : Bool :=
  let h := z &&& i
  h.testBit 0 ^^ h.testBit 1 ^^ h.testBit 2

def chi (z i : Nat) : Int := if parity z i then -1 else 1

-- Quotient of size eight. Positive weight 3 at zero, seven free signs.
def heavy (s z : Nat) : Int :=
  (List.range 7).foldl (fun total j => total + signAt s j * chi z (j+1)) 3

def goodHeavy (s : Nat) : Bool :=
  (List.range 8).all (fun z => (heavy s z).natAbs == 4)

def negativeCharacter (s : Nat) : Bool :=
  (List.range 8).any fun z =>
    (List.range 7).all fun j => signAt s j == -chi z (j+1)

-- Quotient of size four. Unit amplitudes, four free signs.
def equal (s z : Nat) : Int :=
  (List.range 4).foldl (fun total j => total + signAt s j * chi z j) 0

def goodEqual (s : Nat) : Bool :=
  (List.range 4).all (fun z => (equal s z).natAbs == 2)

def oddSigns (s : Nat) : Bool :=
  (List.range 4).foldl (fun b j => b ^^ s.testBit j) false

set_option maxHeartbeats 4000000
set_option maxRecDepth 8192
theorem weighted : (List.range 128).all
    (fun s => goodHeavy s == negativeCharacter s) = true := by decide

theorem unweighted : (List.range 16).all
    (fun s => goodEqual s == oddSigns s) = true := by decide

#print axioms weighted
#print axioms unweighted
end FlatWalsh
