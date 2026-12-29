import Sharp
import Bit
import Optimal
import Visible
import Unread
import Both
import OneRun
import TurnRead
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Single
namespace FromPrograms
open Cert_OneRun

abbrev a : P 4 := atomProfile 0
abbrev b : P 4 := atomProfile 1
abbrev c : P 4 := atomProfile 2
abbrev d : P 4 := atomProfile 3

theorem futures :
    read_start = [1,1,1,1] ∧ read_u = [0,0,1,1] ∧ read_v = [0,1,0,1] ∧
    rec_cm_7_list = [0,1,2,3,4] ∧
    case_square.map (tape modelD alg_p (fixed [c,d])) =
      [[true,false,false],[true,false,false],[true,true,true],[true,true,false]] := by decide

-- No gate, however chosen from the generated profiles, can violate the row sum.
theorem dependent : ¬ Upper.full modelD case_square := by
  intro h
  obtain ⟨r,g⟩ := h (fun x => x 2 && x 3)
  have h0 : pairD modelD r a = false := g a (by simp [case_square,a])
  have h1 : pairD modelD r alg_ac = false := g alg_ac (by simp [case_square])
  have h2 : pairD modelD r alg_ad = false := g alg_ad (by simp [case_square])
  have h3 : pairD modelD r alg_acd = true := g alg_acd (by simp [case_square])
  change pairD modelD r (otherProfile a d) = false at h2
  change pairD modelD r (otherProfile alg_ac d) = true at h3
  rw [Routing.addR,h0,Bool.false_xor] at h2
  rw [Routing.addR,h1,h2] at h3
  contradiction

theorem impossible (t : Test 4) :
    ¬ Sharp.separatesOn modelD alg_p case_square t := by
  have pos : ∀ x ∈ case_square, pairD modelD alg_p x = true := by
    simp only [case_square,List.forall_mem_cons,List.not_mem_nil,false_implies,
      implies_true,and_true]
    decide
  exact fun h => dependent (Single.start modelD alg_p t _ pos h)

theorem success :
    case_three.map (tape modelD alg_p (fixed [alg_r,d])) =
      [[true,true,true],[true,true,false],[true,false,false]] ∧
    case_four.map (tape modelD alg_p (fixed [b,b,alg_r,d])) =
      [[true,false,true,true,true],[true,false,false,false,false],
       [true,false,true,true,false],[true,false,true,false,false]] := by decide

theorem turns :
    Cert_TurnRead.read_u = read_u ∧ Cert_TurnRead.read_v = read_v ∧
    Cert_TurnRead.case_origin = case_square ∧ Cert_TurnRead.alg_p = alg_p := by
  exact ⟨by decide,by decide,rfl,rfl⟩

theorem parents :
    Cert_Unread.read_start = [1,1] ∧ Cert_Unread.read_first = [0,0] ∧
    Cert_Unread.read_second = [0,1] ∧ Cert_Unread.read_moved = [1,0] ∧
    Cert_Both.rec_cm_16_list = [0,1,1,2,3,3,2] := by decide
end FromPrograms
#print axioms FromPrograms.futures
#print axioms FromPrograms.dependent
#print axioms FromPrograms.impossible
#print axioms FromPrograms.success
#print axioms FromPrograms.turns
#print axioms FromPrograms.parents
