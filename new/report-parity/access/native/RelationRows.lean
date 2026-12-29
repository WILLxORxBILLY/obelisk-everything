import RelationCert

namespace RelationRows
open ObeliskDictionary Cert_Relation
set_option autoImplicit false

abbrev P := Fin 7 → Bool
def pack (x : P) := (List.finRange 7).foldl (fun a i =>
  if x i then a + 2^i.val else a) 0
def L := case_rosterL.map pack
def R := case_rosterR.map pack
def gram (xs : List P) := xs.map fun x => xs.map fun y => (pairD modelD x y).toNat
def twoTriples := (List.range 6).map fun i => (List.range 6).map fun j =>
  (i / 3 == j / 3 && i != j).toNat

theorem input :
    ((List.finRange 7).all fun i => (List.finRange 7).all fun j =>
      modelD i j == (i != j)) = true ∧
    case_seeds.map pack = [1,2,4,8,16,32,64] ∧
    L = [1,2,4,24,40,72] ∧ R = [1,2,3,24,40,48] :=
  by decide +kernel

theorem internal :
    gram case_rosterL = twoTriples ∧ gram case_rosterR = twoTriples ∧
    [read_l1,read_l2,read_l3,read_l4,read_l5,read_l6] = twoTriples ∧
    [read_r1,read_r2,read_r3,read_r4,read_r5,read_r6] = twoTriples :=
  by decide +kernel

def atC (xs : List P) := xs.map fun v => (v 2).toNat
def total (xs : List Nat) := xs.foldl (fun a x => a ^^^ x) 0

theorem coefficients :
    atC case_rosterL = read_coeffL ∧ atC case_rosterR = read_coeffR ∧
    total read_coeffL = 1 ∧ total read_coeffR = 0 ∧
    total L = pack alg_sumL ∧ total R = pack alg_sumR ∧
    pack alg_sumL = 127 ∧ pack alg_sumR = 0 ∧
    read_silenceL = List.replicate 7 0 ∧ read_silenceR = List.replicate 7 0 :=
  by decide +kernel

theorem extra :
    case_third.map pack = [4,3] ∧ read_d = [1,0] ∧
    pairD modelD (atomProfile 3) alg_topL = true ∧
    pairD modelD (atomProfile 3) alg_topR = false :=
  by decide +kernel

-- A 6-bit selector describes a subset of positions, not old names.
def dependencies (cols : List Nat) := (List.range 64).filter fun k =>
  (cols.zipIdx.foldl (fun s xi => if k.testBit xi.2 then s ^^^ xi.1 else s) 0) == 0
def answers (xs : List P) := xs.map fun x => pack (profileAt modelD x)
def sixAnswers (xs : List P) := (gram xs).map fun row =>
  row.zipIdx.foldl (fun s vi => s + vi.1 * 2^vi.2) 0

theorem allRelations :
    dependencies L = [0] ∧ dependencies R = [0,7,56,63] ∧
    dependencies (answers case_rosterL) = [0,63] ∧
    dependencies (answers case_rosterR) = [0,7,56,63] ∧
    dependencies (sixAnswers case_rosterL) = [0,7,56,63] ∧
    dependencies (sixAnswers case_rosterR) = [0,7,56,63] :=
  by decide +kernel

#print axioms input
#print axioms internal
#print axioms coefficients
#print axioms extra
#print axioms allRelations
end RelationRows
