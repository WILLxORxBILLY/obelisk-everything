import InsideCert

namespace InsideRows
open ObeliskDictionary Cert_Inside
set_option autoImplicit false

abbrev P := Fin 5 → Bool
def pack (x : P) := (List.finRange 5).foldl (fun a i =>
  if x i then a + 2^i.val else a) 0
def bits (s : Nat) : P := fun i => s.testBit i.val
def masks := case_start.map pack
def basis := (List.finRange 5).map atomProfile
def row (n : Nat) := pack (profileAt modelD (bits n))
def dot (c s : Nat) := (List.finRange 5).foldl (fun b i =>
  b ^^ (bits c i && bits s i)) false
def cut (c : Nat) := masks.map fun s => dot c s
def allMasks := List.range 32
def closed (a b : Nat) :=
  !pairD modelD (bits a) (bits b) ||
  masks.contains (pack (produceProfile modelD (bits a) (bits b)))

theorem generated :
    masks = [1,2,4,8,16,3,5,9,17,6,10,18,12,20,24] ∧
    (basis.all fun s => basis.all fun t =>
      pack s == pack t || (pairD modelD s t && masks.contains (pack (produceProfile modelD s t)))) = true ∧
    (masks.all fun a => masks.all (closed a)) = true ∧
    (masks.map row).Nodup ∧ allMasks.filter (fun s => row s == 0) = [0,31] :=
  by decide +kernel

def stepBy (i : Fin 5) (l : List P) := l.map (turnProfile modelD (atomProfile i))
theorem path :
    case_step1.map pack = (stepBy 0 case_start).map pack ∧
    case_step2.map pack = (stepBy 1 case_step1).map pack ∧
    case_step3.map pack = (stepBy 2 case_step2).map pack ∧
    case_step4.map pack = (stepBy 3 case_step3).map pack ∧
    [read_a,read_b,read_c,read_d,read_e] = [read_qA,read_qB,read_qC,read_qD,read_qE] :=
  by decide +kernel

def recovered := [read_gA,read_gB,read_gC,read_gD,read_gE]
def coefficients (s : List Nat) := (List.finRange 5).map fun i =>
  s.map fun v => (bits v i).toNat
theorem recover :
    recovered = coefficients masks ∧ read_gC = (cut 4).map Bool.toNat ∧
    read_single = (cut 31).map Bool.toNat ∧
    read_single = [1,1,1,1,1,0,0,0,0,0,0,0,0,0,0] := by decide +kernel

-- The five recovered coefficient columns determine every mask cut.
-- An old comparison has coefficient vector equal to its seed row.
def linear := (allMasks.map row).eraseDups
theorem cuts :
    (allMasks.map cut).Nodup ∧ linear.length = 16 ∧
    (allMasks.all fun i => (linear.contains i) == !(dot 31 i)) = true ∧
    linear.contains 4 = false ∧
    (allMasks.all fun a => masks.all fun t =>
      pairD modelD (bits a) (bits t) == dot (row a) t) = true := by decide +kernel

def swap (i : Fin 5) : Fin 5 := if i == 2 then 3 else if i == 3 then 2 else i
theorem symmetry :
    swap 0 = 0 ∧ swap 1 = 1 ∧ swap 2 = 3 ∧ swap 3 = 2 ∧ swap 4 = 4 ∧
    ((List.finRange 5).all fun i => (List.finRange 5).all fun j =>
      modelD i j == modelD (swap i) (swap j)) = true ∧
    read_gC[2]? = some 1 ∧ read_gC[3]? = some 0 ∧
    (pairD modelD (atomProfile 0) (atomProfile 1)) = true := by decide +kernel

def branch (s : P) : Bool :=
  let p := pairD modelD alg_AB s
  let t := turnProfile modelD alg_AB s
  let q := pairD modelD (atomProfile 2) t
  let u := turnProfile modelD (atomProfile 2) t
  if p then q && pairD modelD (atomProfile 3) u
  else if q then pairD modelD (atomProfile 0) u
  else !pairD modelD alg_AD u

theorem conditional :
    case_start.map (fun s => (branch s).toNat) = read_gC ∧
    case_afterAB.map pack = (case_start.map (turnProfile modelD alg_AB)).map pack ∧
    case_afterC.map pack = (stepBy 2 case_afterAB).map pack :=
  by decide +kernel

#print axioms generated
#print axioms path
#print axioms recover
#print axioms cuts
#print axioms symmetry
#print axioms conditional
end InsideRows
