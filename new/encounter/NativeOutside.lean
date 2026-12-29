import Additional
import Outside
import AfterContact
import Radical
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry Visibility
namespace NativeOutside

section
open Cert_Outside
theorem records : read_u = [1,1,1,1,0,0,0,0] ∧ read_v = [0,0,0,0,1,1,1,1] ∧
    read_outside = [0,1,1,1,0,1,1,1] :=
  ⟨by decide,by decide,by decide⟩

theorem after_hit : read_uNext = [0,0,0,0,1,1,1,1] ∧ read_vNext = [1,1,1,1,0,0,0,0] ∧
    read_pNext = [1,1,1,1,1,1,1,1] :=
  ⟨by decide,by decide,by decide⟩
end

section
open Cert_Radical
theorem gap : alg_hidden = atomProfile 2 := by
  funext i
  revert i
  decide

theorem inside_outside :
    read_silent = [0,0,0,0,0,0,0,0] ∧ read_forced = [1,1,1,1,1,1,1,1] ∧
    read_back = [1,1] := ⟨by decide,by decide,by decide⟩

theorem actual :
    pairD modelD alg_p (atomProfile 1) = true ∧ pairD modelD alg_p alg_bc = true ∧
    pairD modelD (atomProfile 3) alg_hidden = true :=
  ⟨by decide, by decide, by decide⟩
end

section
open Cert_AfterContact
theorem sizes :
    countDistinctNat ccls_0_list = 4 ∧ countDistinctNat ccls_1_list = 4 ∧
    countDistinctNat ccls_2_list = 8 ∧ countDistinctNat ccls_3_list = 16 :=
  ⟨j_0_compile_checked.1,j_1_compile_checked.1,j_2_compile_checked.1,j_3_compile_checked.1⟩
theorem shortest : read_want = [0,1] ∧ read_answer = [1,0] :=
  ⟨by decide,by decide⟩
end
end NativeOutside

#print axioms NativeOutside.records
#print axioms NativeOutside.after_hit
#print axioms NativeOutside.gap
#print axioms NativeOutside.inside_outside
#print axioms NativeOutside.actual
#print axioms NativeOutside.sizes
#print axioms NativeOutside.shortest
