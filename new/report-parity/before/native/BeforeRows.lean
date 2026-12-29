import TwinsCert
import PathCert
import Line6Cert

/- A mask records seed parity. Its row is the list of answers, which
   can agree with the row of a different mask. All gates use pairD. -/
namespace BeforeRows
open ObeliskDictionary
set_option autoImplicit false

abbrev Mask (n : Nat) := Fin n → Bool
abbrev Matrix (n : Nat) := Fin n → Fin n → Bool
variable {n : Nat}

def pack (m : Mask n) := (List.finRange n).foldl (fun a i =>
  if m i then a + 2^i.val else a) 0
def bits (m : Nat) : Mask n := fun i => m.testBit i.val
def row (d : Matrix n) (m : Nat) := pack (profileAt d (bits m))
def seeds (n : Nat) := (List.finRange n).map fun i => pack (atomProfile i)

-- Replay an explicit list of legal constructors. A failed gate or
-- absent parent rejects the certificate. Then check every possible firing.
def build (d : Matrix n) (s : List Nat) : List (Nat × Nat) → List Nat
  | [] => s
  | (a,b)::rest =>
    if s.contains a && s.contains b && pairD d (bits a) (bits b) then
      build d (s ++ [pack (produceProfile d (bits a) (bits b))]) rest
    else []

def closed (d : Matrix n) (s : List Nat) :=
  s.all fun a => s.all fun b =>
    !pairD d (bits a) (bits b) || s.contains (pack (produceProfile d (bits a) (bits b)))

def complete (d : Matrix n) (bank : List (Mask n)) (steps : List (Nat × Nat)) :=
  let s := bank.map pack
  let t := build d (seeds n) steps
  s.length == t.length && s.eraseDups.length == s.length && s.all t.contains && closed d s

def agreement (d : Matrix n) (s : List (Mask n)) :=
  s.all fun u => s.all fun v =>
    let same := eqProfile d u v
    let tests := s.all fun p => pairD d u p == pairD d v p
    (same == tests) && (!same || s.all fun p =>
      pairD d p u == pairD d p v &&
      eqProfile d (produceProfile d u p) (produceProfile d v p) &&
      eqProfile d (produceProfile d p u) (produceProfile d p v) &&
      eqProfile d (turnProfile d p u) (turnProfile d p v) &&
      eqProfile d (turnProfile d u p) (turnProfile d v p))

section
open Cert_Twins
theorem twins :
    case_cube.map pack = List.range 8 ∧
    case_bank.map pack = [1,4,2,7,3,6] ∧
    case_bank.map (fun v => pack (profileAt modelD v)) = [2,2,5,5,7,7] ∧
    complete modelD case_bank [(1,2),(2,4),(1,6)] = true ∧
    (List.range 8).filter (fun i => row modelD i == 0) = [0,5] ∧
    pack alg_R = 5 ∧ pack alg_blocked = 0 :=
  by decide +kernel

theorem history :
    case_bank.map (fun v => (v 2).toNat) = read_cParity ∧
    case_bank.map (fun v => (!(seeds 3).contains (pack v)).toNat) = read_made ∧
    case_orders.map pack = [3,3] ∧
    pairD modelD (atomProfile 1) (atomProfile 0) = true :=
  by decide +kernel

theorem legalTests :
    agreement modelD case_bank = true ∧ agreement modelD case_cube = true :=
  by decide +kernel
end

theorem extension :
    (Cert_Path.modelDTable.take 3).map (List.take 3) = Cert_Twins.modelDTable ∧
    Cert_Path.case_bank.map pack = Cert_Twins.case_bank.map pack ∧
    Cert_Path.read_a = Cert_Twins.read_a ∧ Cert_Path.read_b = Cert_Twins.read_b ∧
    Cert_Path.read_c = Cert_Twins.read_c ∧ Cert_Path.read_d = Cert_Twins.read_cParity ∧
    pack Cert_Path.alg_R = 5 ∧ row Cert_Path.modelD 5 = 8 ∧
    pack Cert_Path.alg_blocked = 0 := by decide +kernel

section
open Cert_Path
theorem four :
    case_cube.map pack = List.range 16 ∧
    ((List.range 16).map (row modelD)).Nodup ∧
    complete modelD case_reached [(1,2),(2,4),(4,8),(1,6),(2,12),(3,12)] = true ∧
    (List.range 16).filter (fun a => !(case_reached.map pack).contains a) = [0,5,9,10,11,13] ∧
    (List.range 16).map (fun a => ((case_reached.map pack).contains a).toNat) = read_charge :=
  by decide +kernel
end

section
open Cert_Line6
def steps : List (Nat × Nat) :=
  [(1,2),(2,4),(4,8),(8,16),(16,32),(1,6),(2,12),(4,24),(8,48),
   (3,12),(6,24),(12,48),(3,28),(6,56),(7,56)]
theorem six :
    case_reached.length = 21 ∧ complete modelD case_reached steps = true ∧
    ((List.range 64).map (row modelD)).Nodup ∧
    case_bank.map pack = case_reached.map pack ++ [21] ∧
    pack alg_ACE = 21 ∧ row modelD 21 = 32 ∧
    (case_reached.map pack).contains 21 = false ∧
    read_charge = List.replicate 22 1 ∧ read_split = List.replicate 21 0 ++ [1] :=
  by decide +kernel
end

#print axioms twins
#print axioms history
#print axioms legalTests
#print axioms extension
#print axioms four
#print axioms six
end BeforeRows
