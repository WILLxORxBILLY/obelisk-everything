import GapRows
import TwoLiftsCert

/- Exact two-wire signs. The data are terms exported by obelisk-lang.
   We use code L + 2R + 4B + 8C. In the split control these are the
   X and Z bits on wire 1 followed by the X and Z bits on wire 2. -/
namespace WordRows
open Cert_TwoLifts ObeliskDictionary
open ObeliskDictionary.SignedWord
abbrev W := SignedWord 2

def qWords : List W :=
  [alg_qI,alg_qL,alg_qR,alg_qLR,alg_qB,alg_qLB,alg_qRB,alg_qLRB,
   alg_qC,alg_qLC,alg_qRC,alg_qLRC,alg_qBC,alg_qLBC,alg_qRBC,alg_qLRBC]
def dWords : List W :=
  [alg_dI,alg_dL,alg_dR,alg_dLR,alg_dB,alg_dLB,alg_dRB,alg_dLRB,
   alg_dC,alg_dLC,alg_dRC,alg_dLRC,alg_dBC,alg_dLBC,alg_dRBC,alg_dLRBC]

def scalar (b : Nat) : W :=
  ⟨fun _ => false, fun _ => false, if b = 1 then 2 else 0⟩
def atCode (ws : List W) (i : Nat) := ws.getD i (one 2)

def squareTest (ws : List W) (signs : List Nat) : Bool :=
  (List.range 16).all fun i =>
    let u := atCode ws i
    eqWord (mul u u) (scalar (signs.getD i 0))

-- The full word, including both masks and the phase, is compared in each test.
theorem squares :
    Cert_TwoLifts.r_4_list = Cert_SixGaps.read_quadratic ∧
    squareTest qWords Cert_SixGaps.read_quadratic = true ∧
    squareTest dWords Cert_TwoLifts.q_4_list = true ∧
    Cert_TwoLifts.fq_1_nat_list = [1,1,1,1,1,1] ∧
    Cert_TwoLifts.fq_2_nat_list = [0,0,1,0,0,1] := by decide

def ordersTest (ws : List W) : Bool :=
  (GapRows.endpoints.zip Cert_SixGaps.read_polar).all fun ((i,j),s) =>
    let u := atCode ws i
    let v := atCode ws j
    eqWord (mul (mul u v) (inv (mul v u))) (scalar s)

theorem orders :
    Cert_SixGaps.read_polar.length = 15 ∧
    Cert_TwoLifts.fw_6_list = Cert_SixGaps.read_polar ∧
    ordersTest qWords = true ∧ ordersTest dWords = true := by decide

theorem representative :
    eqWord alg_qNegL (mul (scalar 1) alg_qL) = true ∧
    read_qRelative = [1,0] ∧ read_dRelative = [1,0] ∧ read_nRelative = [1,0] := by decide

-- T after reversing the four input bits. Reversing the order of the
-- two labels within each plane contributes LR + BC to the sign correction.
def index (i : Nat) : Nat :=
  let l := i.testBit 0
  let r := i.testBit 1
  let b := i.testBit 2
  let c := i.testBit 3
  let parity := l ^^ r ^^ b ^^ c
  (c ^^ parity).toNat + 2*(b ^^ parity).toNat + 4*(r ^^ parity).toNat + 8*(l ^^ parity).toNat

def correction (i : Nat) : Nat :=
  let l := i.testBit 0
  let r := i.testBit 1
  let b := i.testBit 2
  let c := i.testBit 3
  ((l && r) ^^ (b && c) ^^ (l && b) ^^ (r && c)).toNat

theorem reindex :
    ((List.range 16).map index).Nodup ∧
    ((List.range 16).all fun i =>
      decide (index i < 16) &&
      eqWord (atCode qWords i) (mul (scalar (correction i)) (atCode dWords (index i)))) = true := by decide

#print axioms squares
#print axioms orders
#print axioms representative
#print axioms reindex
end WordRows
