import Observation
import Retain
import Records
import Decode
import Panel
open ObeliskDictionary Distance Geometry Deriv
namespace NativeDeriv
section
open Cert_SameBit
theorem retained :
    alg_recovered = alg_q ∧ alg_two = alg_rebuilt ∧ alg_two = alg_reverse ∧
    alg_one ≠ alg_two := by
  refine ⟨?_,?_,?_,?_⟩
  · funext i;revert i;decide
  · funext i;revert i;decide
  · funext i;revert i;decide
  · intro h;have m := congrFun h 0;revert m;decide

theorem future :
    read_selfBit = [0,1,1] ∧ read_separator = [0,0,1] ∧
    read_observed = [1,1,1,1] ∧ read_diff = [0,1,1,1] :=
    ⟨by decide,by decide,by decide,by decide⟩

theorem application (M : (Fin 4 → Bool) → (Fin 4 → Bool) → (Fin 4 → Bool) → Fin 4 → Bool)
    (f : Admissible modelD M) (r : RecoversBit modelD M) :
    Row modelD (M alg_x alg_q (atomProfile 3)) alg_two := by
  have d : Domain modelD alg_x alg_q :=
    ⟨⟨atomProfile 1,by decide⟩,⟨atomProfile 1,by decide⟩,⟨atomProfile 3,by decide⟩⟩
  have h := (Deriv.unique modelD modelD_valid.1 modelD_valid.2 f).mp r alg_x alg_q d
  have k : pairD modelD alg_x alg_q = false := by decide
  rw [form modelD modelD_valid.1 modelD_valid.2,k] at h
  exact h (atomProfile 3)
end

section
open Cert_Records
theorem seven :
    read_parent = [0,0,0,1,1,1,1] ∧ read_decoded = read_parent ∧
    read_u = [0,1,1,0,0,0,0] ∧ read_v = [1,0,1,0,0,0,0] :=
  ⟨by decide,by decide,by decide,by decide⟩

theorem expression :
    alg_m0 = mixed modelD (atomProfile 0) alg_ac (atomProfile 3) ∧
    alg_m3 = mixed modelD (atomProfile 3) alg_dc (atomProfile 3) := ⟨rfl,rfl⟩
end

section
open Cert_Decode
theorem decoder :
    read_h = read_expectedH ∧ read_m = read_expectedM ∧ read_orderBit = [0,1,0,1,0,1] :=
  ⟨by decide,by decide,by decide⟩
end

section
open Cert_Panel
theorem sizes :
    countDistinctNat ccls_1_list = 4 ∧ countDistinctNat ccls_3_list = 8 :=
  ⟨j_1_compile_checked.1,j_3_compile_checked.1⟩
theorem rows :
    read_rowD = [0,0,1,1] ∧ read_rowBD = [0,1,0,1] ∧ read_rowB = [0,1,1,0] :=
  ⟨by decide,by decide,by decide⟩
end

end NativeDeriv
#print axioms NativeDeriv.retained
#print axioms NativeDeriv.future
#print axioms NativeDeriv.application
#print axioms NativeDeriv.seven
#print axioms NativeDeriv.expression
#print axioms NativeDeriv.decoder
#print axioms NativeDeriv.sizes
#print axioms NativeDeriv.rows
