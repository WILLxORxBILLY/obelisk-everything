import SameTable
import SilentWalk
import Relations
import Twins
import Anchors
import Lifts
import Path
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified
namespace NativeWitness
section
open Cert_Twins
theorem all_positive :
    pairD modelD (atomProfile 0) (atomProfile 1) = true ∧
    read_startHit = [1,1] ∧ read_secondHit = [1,1] ∧ read_thirdHit = [1,1] :=
  ⟨by decide,by decide,by decide,by decide⟩
theorem endpoints :
    alg_start = atomProfile 0 ∧ alg_middle = atomProfile 1 ∧
    alg_endA = atomProfile 0 ∧ alg_endB = otherProfile (atomProfile 0) (atomProfile 2) := by
  refine ⟨?_,?_,?_,?_⟩ <;> funext i <;> revert i <;> decide
theorem gaps :
    alg_gapA = (fun _ => false) ∧ alg_gapB = atomProfile 2 ∧ read_reveal = [0,1] := by
  refine ⟨?_,?_,by decide⟩ <;> funext i <;> revert i <;> decide
theorem classes :
    countDistinctNat ccls_17_list = 4 ∧ countDistinctNat ccls_18_list = 8 :=
  ⟨j_17_compile_checked.1,j_18_compile_checked.1⟩
theorem shift :
    read_moved = read_acted ∧ read_acted = [0,0,1,1,1,1,0,0] :=
  ⟨by decide,by decide⟩
end

section
open Cert_Anchors
theorem two_actual_ports :
    eqProfile modelD alg_r alg_s = true ∧
    eqProfile modelD alg_r alg_miss = false ∧ eqProfile modelD alg_r alg_born = true ∧
    pairD modelD (atomProfile 4) alg_tw = true :=
  ⟨by decide,by decide,by decide,by decide⟩
theorem record :
    read_ext = [0,1,1,1] ∧ read_hit = [1,1] ∧ read_orient = [0,1] :=
  ⟨by decide,by decide,by decide⟩
end

section
open Cert_Lifts
theorem five_patterns :
    read_revealOne = [0,0,1,1,1] ∧ read_revealTwo = [0,1,0,1,1] ∧
    read_revealSum = [0,1,1,0,1] ∧ read_bothFree = [0,0,0,0,1] :=
  ⟨by decide,by decide,by decide,by decide⟩
end

section
open Cert_Path
theorem path_size : countDistinctNat ccls_2_list = 15 := j_2_compile_checked.1
theorem three_terms :
    eqProfile modelD alg_bornA (atomProfile 0) = true ∧
    eqProfile modelD alg_mid (atomProfile 2) = true ∧
    eqProfile modelD alg_bornE (atomProfile 4) = true ∧
    pairD modelD (atomProfile 5) alg_r = true :=
  ⟨by decide,by decide,by decide,by decide⟩
end

end NativeWitness
#print axioms NativeWitness.all_positive
#print axioms NativeWitness.endpoints
#print axioms NativeWitness.gaps
#print axioms NativeWitness.classes
#print axioms NativeWitness.shift
#print axioms NativeWitness.two_actual_ports
#print axioms NativeWitness.record
#print axioms NativeWitness.five_patterns
#print axioms NativeWitness.path_size
#print axioms NativeWitness.three_terms
