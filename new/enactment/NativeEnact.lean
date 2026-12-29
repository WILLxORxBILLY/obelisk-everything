import Continuation
import SameBit
import Factors
import Crossing
import Futures
open ObeliskDictionary Distance Geometry Enact
namespace NativeEnact

section
open Cert_SameBit
theorem actors :
    alg_x = atomProfile 0 ∧ alg_q = otherProfile (atomProfile 0) (atomProfile 2) ∧
    alg_z = atomProfile 2 := by
  refine ⟨?_,?_,?_⟩ <;> funext i <;> revert i <;> decide

theorem outputs :
    alg_one = otherProfile (atomProfile 3) alg_z ∧
    alg_two = otherProfile (atomProfile 3) alg_q ∧
    alg_two = alg_reverse ∧ alg_two = alg_n := by
  refine ⟨?_,?_,?_,?_⟩ <;> funext i <;> revert i <;> decide

theorem observed :
    read_queryBit = [1,1] ∧ read_parentBit = [0,1] ∧ read_beforeAfter = [0,0] ∧
    read_outside = [0,1] ∧ read_afterBit = [0,1,1] :=
  ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem two_exhaust (U : (Fin 4 → Bool) → Fin 4 → Bool)
    (e : Keeps modelD U) (j : Reads modelD alg_z U)
    (t : ∀ i, Enact.Built alg_x alg_q i (U i)) :
    Same modelD U (turnProfile modelD alg_z) ∨
    Same modelD U (Witness.two modelD alg_x alg_q) :=
  dichotomy modelD modelD_valid.1 modelD_valid.2 (a:=atomProfile 1) (b:=atomProfile 3)
    (x:=alg_x) (y:=alg_q) (by decide) e t j (by decide) (by decide) (by decide)
end

section
open Cert_Crossing
theorem mismatch :
    read_gap = [0,1,1,0] ∧ read_forwardBit = [0,1,1,1] ∧ read_reverseBit = read_forwardBit ∧
    read_groupBit = read_gap := ⟨by decide,by decide,by decide,by decide⟩
end

section
open Cert_Factors
theorem four :
    read_selfRead = [1,1,1,1] ∧ read_seenA = [0,0,1,1] ∧ read_seenB = [0,1,0,1] :=
  ⟨by decide,by decide,by decide⟩
end

section
open Cert_Futures
theorem composition :
    read_first = read_j ∧ read_second = read_j ∧ read_atD = [1,1] ∧ read_appended = [0,1] :=
  ⟨by decide,by decide,by decide,by decide⟩
theorem sizes : countDistinctNat ccls_9_list = 8 ∧ countDistinctNat ccls_10_list = 16 :=
  ⟨j_9_compile_checked.1,j_10_compile_checked.1⟩
end

end NativeEnact
#print axioms NativeEnact.actors
#print axioms NativeEnact.outputs
#print axioms NativeEnact.observed
#print axioms NativeEnact.two_exhaust
#print axioms NativeEnact.mismatch
#print axioms NativeEnact.four
#print axioms NativeEnact.composition
#print axioms NativeEnact.sizes
