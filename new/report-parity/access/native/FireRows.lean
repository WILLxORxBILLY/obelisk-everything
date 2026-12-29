import FireCert
namespace FireRows
open Cert_Fire ObeliskDictionary
set_option autoImplicit false
abbrev P := Fin 5 → Bool

def rows := [case_row0,case_row1,case_row2,case_row3,case_row4,case_row5,case_row6,case_row7,case_row8,case_row9,case_row10,case_row11,case_row12,case_row13,case_row14,case_row15,case_row16,case_row17,case_row18,case_row19,case_row20,case_row21,case_row22,case_row23,case_row24,case_row25,case_row26,case_row27,case_row28,case_row29,case_row30,case_row31,case_row32,case_row33,case_row34,case_row35,case_row36,case_row37]
def atSlot (xs : List P) (i : Nat) := xs[i]?.getD (fun _ => false)
def low (xs : List P) :=
  let x := atSlot xs
  let m := produceProfile modelD
  m (x 1) (m (x 2) (x 3))
def high (xs : List P) :=
  let x := atSlot xs
  let m := produceProfile modelD
  m (x 1) (m (x 2) (m (x 3) (m (m (x 1) (x 4)) (m (x 3) (x 4)))))
def gate (t : List P → P) (xs : List P) := (pairD modelD (atSlot xs 0) (t xs)).toNat
def common (xs : List P) (j : Fin 5) := xs.foldl (fun b x => b ^^ x j) false

theorem expressions : case_lowTail = rows.map low ∧ case_highTail = rows.map high :=
  ⟨rfl,rfl⟩
theorem roots : read_low = rows.map (gate low) ∧ read_high = rows.map (gate high) :=
  ⟨rfl,rfl⟩
theorem relation : (rows.all fun xs =>
    (List.finRange 5).all fun j => common xs j == common xs 0) = true := by decide +kernel
theorem sound :
    (rows.all fun xs => (gate low xs == 0 || !common xs 0) &&
      (gate high xs == 0 || common xs 0)) = true := by decide +kernel

#print axioms expressions
#print axioms roots
#print axioms relation
#print axioms sound
end FireRows
