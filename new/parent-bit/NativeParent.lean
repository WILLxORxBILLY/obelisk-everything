import Motion
import OneChain
import Marked
import SilentChange
import AllInputs
import Signs

open ObeliskDictionary Activity Geometry Deriv Parent
namespace NativeParent
section
open Cert_OneChain
local notation "B" => pairD modelD
local notation "d" => (atomProfile (3 : Fin 4))
local notation "a" => (atomProfile (0 : Fin 4))
local notation "b" => (atomProfile (1 : Fin 4))

theorem born :
    B alg_p alg_base = true ∧ B alg_p alg_x = true ∧
    B b alg_k = true ∧ B b alg_q = true ∧
    B alg_r alg_l = true ∧ B alg_r alg_u = true ∧
    B alg_t alg_m = true ∧ B alg_t alg_v = true := by decide

theorem returns :
    alg_k = alg_base ∧ alg_l = alg_base ∧ alg_m = alg_base ∧ alg_n = alg_base ∧
    alg_z = alg_zz ∧ alg_z = atomProfile 2 := by
  refine ⟨?_,?_,?_,?_,?_,?_⟩ <;> funext i <;> revert i <;> decide

theorem intermediates :
    alg_s = alg_x ∧ alg_ss = alg_u ∧ alg_h = alg_x ∧
    alg_j = otherProfile alg_u d ∧ alg_sz = alg_pz := by
  refine ⟨?_,?_,?_,?_,?_⟩ <;> funext i <;> revert i <;> decide

theorem profiles :
    read_parentBit = [0,1] ∧ read_checkpoint = [1,0] ∧
    read_stepA = [1,1] ∧ read_stepB = [1,1] ∧ read_stepC = [1,1] :=
    ⟨by decide,by decide,by decide,by decide,by decide⟩

theorem realized_path :
    alg_sz = Parent.path modelD alg_x alg_q d ∧
    alg_pz = Parent.path modelD alg_u alg_v d := ⟨rfl,rfl⟩

theorem complete_collision :
    B alg_x alg_q = false ∧ B alg_u alg_v = true ∧
    Parent.path modelD alg_x alg_q = Parent.path modelD alg_u alg_v := by
  refine ⟨by decide,by decide,?_⟩
  have eq : otherProfile alg_x alg_q = otherProfile alg_u alg_v :=
    returns.2.2.2.2.1
  rw [Parent.net modelD modelD_valid.1 modelD_valid.2,
      Parent.net modelD modelD_valid.1 modelD_valid.2,eq]

theorem no_decoder :
    Admissible modelD (Parent.path modelD) ∧ ¬ RecoversBit modelD (Parent.path modelD) := by
  have dxy : Domain modelD alg_x alg_q :=
    ⟨⟨alg_base,by decide⟩,⟨alg_base,by decide⟩,⟨d,by decide⟩⟩
  exact ⟨legal modelD modelD_valid.1 modelD_valid.2,
    Parent.lost modelD modelD_valid.1 modelD_valid.2 dxy complete_collision.1⟩
end

section
open Cert_Marked
theorem marks :
    read_e = [0,0,0,1,1,1,1] ∧ read_asOne = read_e ∧ read_asTwo = read_e ∧
    read_nextBit = read_e ∧ read_carried = read_e :=
  ⟨by decide,by decide,by decide,by decide,by decide⟩
end

section
open Cert_SilentChange
theorem changes :
    read_deltaA = [0,1,1,0,0,0,0] ∧ read_deltaB = [1,0,1,0,0,0,0] ∧
    read_moves = [1,1,1,0,0,0,0] := ⟨by decide,by decide,by decide⟩
end

section
open Cert_AllInputs
theorem numbers :
    countDistinctNat ccls_8_list = 4 ∧ countDistinctNat ccls_9_list = 4 ∧
    countDistinctNat ccls_12_list = 16 :=
  ⟨j_8_compile_checked.1,j_9_compile_checked.1,j_12_compile_checked.1⟩
end

section
open Cert_Signs
theorem signed :
    SignedWord.eqWord alg_sw alg_pw = true ∧ SignedWord.eqWord alg_sr alg_pr = false ∧
    read_bitPairs = [0,1] := ⟨by decide,by decide,by decide⟩
end

end NativeParent
#print axioms NativeParent.born
#print axioms NativeParent.returns
#print axioms NativeParent.intermediates
#print axioms NativeParent.profiles
#print axioms NativeParent.realized_path
#print axioms NativeParent.complete_collision
#print axioms NativeParent.no_decoder
#print axioms NativeParent.marks
#print axioms NativeParent.changes
#print axioms NativeParent.numbers
#print axioms NativeParent.signed
