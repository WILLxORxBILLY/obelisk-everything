import ScheduleCert

namespace ScheduleRows
open Cert_Schedule ObeliskDictionary ObeliskDictionary.SignedWord
set_option autoImplicit false

abbrev W := SignedWord 3
def g : List W := [one 3,alg_g1,alg_g2,alg_g3,alg_g4,alg_g5]
def edges : List W := (List.range 6).flatMap fun i =>
  (g.drop (i+1)).map (mul (inv (g.getD i (one 3))))
def bank := edges ++ edges.map (mul (mul alg_g1 alg_g1))
def step (w c : W) := if eqWord (mul w c) (mul c w) then w else mul w c
def flip (w u : W) := signBit w ^^ signBit u

def trace (w : W) : List W → List Bool
  | [] => []
  | c :: cs => flip w (step w c) :: trace (step w c) cs

def fixed (w : W) :=
  signBit w :: trace w [alg_g1,alg_g1,alg_g2,alg_g1,alg_h7,alg_h13]

def adaptive (w : W) :=
  let head := trace w [alg_g1,alg_g1,alg_g3]
  let fourth := if head == [false,false,false] then alg_g5 else
    if head == [false,true,false] then alg_g3 else alg_g1
  signBit w :: trace w [alg_g1,alg_g1,alg_g3,fourth,alg_h10]

theorem all_states : bank.length = 30 ∧ (bank.map fixed).Nodup ∧
    (bank.map adaptive).Nodup := by decide +kernel

theorem branches :
    edges.map (fun w => ((adaptive w).getD 4 false).toNat) = read_a4 ∧
    edges.map (fun w => ((adaptive w).getD 5 false).toNat) = read_a5 := by decide +kernel

theorem weight : bank.all (fun c =>
    (edges.filter fun w => flip w (step w c)).length == 4) = true := by decide +kernel

#print axioms all_states
#print axioms branches
#print axioms weight
end ScheduleRows
