import SpectrumCert
namespace SpectrumRows
open Cert_Spectrum ObeliskDictionary SignedWord
set_option autoImplicit false

theorem active :
    case_before.length = 11 ∧ case_actor.length = 11 ∧
    ((case_before.zip case_actor).all fun (u,v) => pairD modelD u v) = true :=
  by decide +kernel

theorem stages :
    case_before = [atomProfile 0,atomProfile 1,alg_A,alg_A,alg_B,alg_H,alg_J,
        alg_H,alg_J,alg_L,alg_M] ∧
    case_actor = [atomProfile 1,atomProfile 0,atomProfile 1,atomProfile 0,atomProfile 0,
        alg_W,alg_W,alg_A,alg_A,atomProfile 1,atomProfile 1] :=
  ⟨rfl,rfl⟩

theorem returned :
    eqWord alg_qA alg_qP = true ∧ eqWord alg_qA alg_qS = true ∧
    eqWord alg_qB alg_qQ = true ∧ eqWord alg_qB alg_qT = true ∧
    eqWord alg_qA alg_qB = false ∧ fq_6_nat_list = [0,1,0,1,0,1] :=
  by decide +kernel

#print axioms active
#print axioms stages
#print axioms returned
end SpectrumRows
