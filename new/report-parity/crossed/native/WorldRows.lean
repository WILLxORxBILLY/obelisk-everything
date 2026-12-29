import WorldsCert

/- Count edges directly from the two lists in the exported certificate. -/
namespace WorldRows
open Cert_Worlds ObeliskDictionary
set_option autoImplicit false
abbrev P := Fin 4 → Bool

def matrix (w : List P) := w.map (fun p => compareProfileCases modelD p w)

def edges (w : List P) : Nat := ((matrix w).map List.sum).sum / 2

theorem allRows :
    matrix case_left = [read_XL, read_YL, read_AL, read_DL, read_ML, read_EL] ∧
    matrix case_right = [read_XR, read_YR, read_AR, read_DR, read_MR, read_ER] :=
  by decide +kernel

theorem distinct :
    case_left.length = 6 ∧ case_right.length = 6 ∧
    (matrix case_left).Nodup ∧ (matrix case_right).Nodup := by decide +kernel

theorem activePairs : edges case_left = 11 ∧ edges case_right = 10 := by decide +kernel

#print axioms allRows
#print axioms distinct
#print axioms activePairs
end WorldRows
