import PositiveDecision
import Being
import NoLoss
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace NativeSelf
section
open Cert_Being

theorem four :
    read_exact = [0,1,2,3,4,1,2,3,4] ∧ read_trace = [0,1,1,1,1,1,1,1,1] ∧
    countDistinctNat ccls_0_list = 5 ∧ read_nextState = [0,1,2,3,4,1,2,3,4] :=
  ⟨by decide, by decide, j_0_compile_checked.1, by decide⟩

theorem attempts :
    read_onC = [0,0,0,1,1,0,0,1,1] ∧ read_onD = [0,0,1,0,1,0,1,0,1] :=
  ⟨by decide, by decide⟩

-- The two targets obtained from b+c and b+d are distinct even by
-- comparing directly to each other. Every internal term on them with
-- a as its only named mark still yields the same comparison answers.
theorem positive : pairD modelD alg_q alg_r = true := by decide

theorem twins :
    OwnState.Internal modelD (fun i => i = atomProfile 0) alg_q alg_r := by
  apply (OwnState.internal_iff modelD modelD_valid.1 modelD_valid.2).mpr
  intro a e
  subst a
  decide

theorem separated :
    pairD modelD (atomProfile 0) (produceProfile modelD (atomProfile 2) alg_q) = false ∧
    pairD modelD (atomProfile 0) (produceProfile modelD (atomProfile 2) alg_r) = true :=
  ⟨by decide,by decide⟩
end

section
open Cert_NoLoss
theorem turns :
    countDistinctNat ccls_0_list = 3 ∧ read_h = [1,1,0,1,1,0] ∧ read_n = [0,1,1,0,1,1] ∧
    read_answer = [1,0,1,1,0,1] :=
  ⟨j_0_compile_checked.1,by decide,by decide,by decide⟩
end

end NativeSelf
#print axioms NativeSelf.four
#print axioms NativeSelf.attempts
#print axioms NativeSelf.positive
#print axioms NativeSelf.twins
#print axioms NativeSelf.separated
#print axioms NativeSelf.turns
