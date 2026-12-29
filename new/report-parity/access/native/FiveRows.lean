import FiveCert
namespace FiveRows
open Cert_Five ObeliskDictionary
set_option autoImplicit false
abbrev P := Fin 5 → Bool

def rows := [case_bank0,case_bank1,case_bank2,case_bank3,case_bank4,case_bank5,case_bank6,case_bank7,case_bank8,case_bank9,case_bank10,case_bank11,case_bank12,case_bank13,case_bank14,case_bank15,case_bank16,case_bank17,case_bank18,case_bank19,case_bank20,case_bank21,case_bank22,case_bank23,case_bank24,case_bank25,case_bank26,case_bank27]
def word := [1,0,2,3,4,1,4,3,2,0,1,0,2,3,4]
def slot (xs : List P) (i : Nat) := xs[i]?.getD (fun _ => false)
def target (xs : List P) :=
  word.foldl (fun y k => turnProfile modelD (slot xs k) y) (slot xs 0)

theorem same_word : case_targets = rows.map target := rfl
theorem same_read : read_result = rows.map (fun xs => (pairD modelD (slot xs 0) (target xs)).toNat) := rfl

def total (xs : List P) (j : Fin 5) := xs.foldl (fun b x => b ^^ x j) false

theorem silent : (rows.all fun xs =>
    (List.finRange 5).all fun j => total xs j == total xs 0) = true := by decide +kernel

theorem answer : read_result = rows.map (fun xs => (total xs 0).toNat) := by decide +kernel

#print axioms same_word
#print axioms same_read
#print axioms silent
#print axioms answer
end FiveRows
