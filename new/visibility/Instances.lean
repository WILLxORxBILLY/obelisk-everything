import FirstLoss
import UpperGate
import IslandsMix
import OneCopy
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace Instances

section
open Cert_IslandsMix

theorem counts :
    countDistinctNat ccls_0_list = 4 ∧ countDistinctNat ccls_1_list = 13 :=
  ⟨j_0_compile_checked.1,j_1_compile_checked.1⟩

-- First-occurrence IDs in case_space order, checked separately against
-- the classes reported by the unmodified native run.
theorem packed :
    read_core = [0,0,0,0,1,1,1,1,2,2,2,2,3,3,3,3] ∧
    read_exactRecord = [0,0,0,0,1,2,3,4,5,6,7,8,9,10,11,12] ∧
    read_live = [0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1] :=
  ⟨by decide,by decide,by decide⟩

theorem first_loss :
    produceProfile modelD (atomProfile 2) (atomProfile 1) = alg_o ∧
    pairD modelD (atomProfile 0)
      (produceProfile modelD (atomProfile 2) (otherProfile (atomProfile 1) (atomProfile 3))) = true :=
  ⟨by funext i;revert i;decide,by decide⟩
end
section
open Cert_OneCopy
theorem two_records :
    read_t1 = [0,0,1,1] ∧ read_t2 = [0,1,1,0] ∧ read_tape = [0,0,1,2] :=
  ⟨by decide,by decide,by decide⟩
end

end Instances
#print axioms Instances.counts
#print axioms Instances.packed
#print axioms Instances.first_loss
#print axioms Instances.two_records
