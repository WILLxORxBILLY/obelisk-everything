import SyncCert

namespace SyncRows
open ObeliskDictionary Cert_Sync
set_option autoImplicit false

abbrev P := Fin 5 → Bool
abbrev Z := Nat × Nat
def bits (m : Nat) : P := m.testBit ∘ Fin.val
def pack (x : P) := (List.finRange 5).foldl (fun s i =>
  if x i then s + 2^i.val else s) 0
def bank := (case_bankL.map pack).zip (case_bankR.map pack)
def item (i : Nat) : Z := bank.getD i (0,0)
def gate (x y : Z) :=
  (pairD modelD (bits x.1) (bits y.1),pairD modelD (bits x.2) (bits y.2))
def active (x y : Z) := gate x y == (true,true)
def fire (x y : Z) : Z :=
  (pack (produceProfile modelD (bits x.1) (bits y.1)),
   pack (produceProfile modelD (bits x.2) (bits y.2)))
def roles := List.range 5
def allTen := List.range 10
def pairs (n : Nat) := (List.range n).flatMap fun i =>
  ((List.range n).filter (i < ·)).map fun j => (i,j)
def tally (n : Nat) (s : Bool × Bool) :=
  ((pairs n).filter fun (i,j) => gate (item i) (item j) == s).length
def parity (l : List P) := (l.map pack).foldl (fun a b => a ^^^ b) 0
def row (v : Nat) := pack (profileAt modelD (bits v))

theorem inputs :
    ((List.finRange 5).all fun i => (List.finRange 5).all fun j =>
      modelD i j == (i != j)) = true ∧
    case_rolesL.map pack = [1,2,4,8,16] ∧ case_rolesR.map pack = [1,3,6,12,8] ∧
    bank = [(1,1),(2,3),(4,6),(8,12),(16,8),
            (3,2),(6,5),(12,10),(24,4),(17,9)] ∧
    parity case_rolesL = pack alg_sumL ∧ parity case_rolesR = pack alg_sumR ∧
    pack alg_sumL = 31 ∧ pack alg_sumR = 0 ∧
    read_totalL = [0,0,0,0,0] ∧ read_totalR = [0,0,0,0,0] := by decide +kernel

-- Extra markings on this K5 are precisely the cuts of odd size.
def cut (c v : Nat) := (List.finRange 5).foldl (fun s i =>
    s ^^ (bits c i && bits v i)) false
def marked (c : Nat) (l : List P) := l.foldl (fun s p => s ^^ cut c (pack p)) false
def extra := (List.range 32).filter fun c => !((List.range 32).map row).contains c

theorem intrinsic :
    extra = (List.range 32).filter (fun c => cut c 31) ∧ extra.length = 16 ∧
    (extra.all fun c => marked c case_rolesL && !marked c case_rolesR) = true ∧
    tally 5 (true,true) = 5 ∧ tally 5 (true,false) = 5 := by decide +kernel

def triangle (i : Nat) :=
  let x := item i
  let y := item ((i+1)%5)
  let z := item (5+i)
  active x y && fire x y == z && active z x && fire z x == y &&
  active y z && fire y z == x
def sharedEdge (i j : Nat) := i != j && roles.any fun k =>
  let t := [k,(k+1)%5,k+5]
  t.contains i && t.contains j

theorem exactClosure :
    roles.all triangle = true ∧
    (allTen.all fun i => allTen.all fun j =>
      let x := item i
      let y := item j
      (active x y == sharedEdge i j) && (!active x y || bank.contains (fire x y))) = true ∧
    [(true,true),(true,false),(false,true),(false,false)].map (tally 10) = [15,10,15,5] :=
  by decide +kernel

def jointRows := [read_j0,read_j1,read_j2,read_j3,read_j4,read_j5,read_j6,read_j7,read_j8,read_j9]
def tests (i : Nat) := roles.map fun j => active (item i) (item j)
theorem separated :
    jointRows = allTen.map (fun i => allTen.map fun j => (sharedEdge i j).toNat) ∧
    (allTen.map tests).Nodup ∧
    (bank.map (fun s => row s.1)).Nodup ∧ (bank.map (fun s => row s.2)).Nodup ∧
    gate (item 0) (item 2) = (true,false) ∧ gate (item 5) (item 7) = (false,true) :=
  by decide +kernel

#print axioms inputs
#print axioms intrinsic
#print axioms exactClosure
#print axioms separated
end SyncRows
