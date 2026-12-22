import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Bridge
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, false, false, true, false, false, false, false, false, false], [false, false, false, false, true, true, false, false, true, false], [false, false, false, true, true, false, true, false, true, false], [true, false, true, false, false, true, true, false, false, false], [false, true, true, false, false, true, true, true, false, false], [false, true, false, true, true, false, true, true, false, true], [false, false, true, true, true, true, false, true, true, false], [false, false, false, false, true, true, true, false, false, true], [false, true, true, false, false, false, true, false, false, true], [false, false, false, false, false, true, false, true, true, false]]
def modelD (i j : Fin 10) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_start : List (Fin 10 → Bool) := [(ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)), (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10))]
theorem alg_start_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_start)) = [false, false, true, true, true, true, false, true, true, false] := by decide

def alg_short : List (Fin 10 → Bool) := (ObeliskDictionary.braidWord modelD alg_start [0, 0, 1, 0])
theorem alg_short_verified : List.ofFn (ObeliskDictionary.profileAt modelD (ObeliskDictionary.headProfile alg_short)) = [false, false, true, true, true, true, false, false, false, true] := by decide

def alg_direct : Fin 10 → Bool := (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))))
theorem alg_direct_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_direct) = [true, false, true, false, false, true, true, true, true, true] := by decide

def alg_sum : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10))))
theorem alg_sum_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_sum) = [false, false, false, false, false, false, false, true, true, true] := by decide

def alg_result : Fin 10 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_sum)
theorem alg_result_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_result) = [true, false, true, false, false, true, true, true, true, true] := by decide

def alg_beforeA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeA_verified : alg_beforeA = false := by decide

def alg_afterA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterA_verified : alg_afterA = false := by decide

def alg_deltaA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaA_verified : alg_deltaA = false := by decide

def alg_priorA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorA_verified : alg_priorA = true := by decide

def alg_predA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_result)
theorem alg_predA_verified : alg_predA = true := by decide

def alg_realA : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realA_verified : alg_realA = true := by decide

def alg_beforeB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeB_verified : alg_beforeB = false := by decide

def alg_afterB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterB_verified : alg_afterB = false := by decide

def alg_deltaB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaB_verified : alg_deltaB = false := by decide

def alg_priorB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorB_verified : alg_priorB = false := by decide

def alg_predB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_result)
theorem alg_predB_verified : alg_predB = false := by decide

def alg_realB : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realB_verified : alg_realB = false := by decide

def alg_beforeC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeC_verified : alg_beforeC = true := by decide

def alg_afterC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterC_verified : alg_afterC = true := by decide

def alg_deltaC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaC_verified : alg_deltaC = false := by decide

def alg_priorC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorC_verified : alg_priorC = true := by decide

def alg_predC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_result)
theorem alg_predC_verified : alg_predC = true := by decide

def alg_realC : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realC_verified : alg_realC = true := by decide

def alg_beforeD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeD_verified : alg_beforeD = true := by decide

def alg_afterD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterD_verified : alg_afterD = true := by decide

def alg_deltaD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaD_verified : alg_deltaD = false := by decide

def alg_priorD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorD_verified : alg_priorD = false := by decide

def alg_predD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_result)
theorem alg_predD_verified : alg_predD = false := by decide

def alg_realD : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realD_verified : alg_realD = false := by decide

def alg_beforeE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeE_verified : alg_beforeE = true := by decide

def alg_afterE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterE_verified : alg_afterE = true := by decide

def alg_deltaE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaE_verified : alg_deltaE = false := by decide

def alg_priorE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorE_verified : alg_priorE = false := by decide

def alg_predE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_result)
theorem alg_predE_verified : alg_predE = false := by decide

def alg_realE : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realE_verified : alg_realE = false := by decide

def alg_beforeF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeF_verified : alg_beforeF = true := by decide

def alg_afterF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterF_verified : alg_afterF = true := by decide

def alg_deltaF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaF_verified : alg_deltaF = false := by decide

def alg_priorF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorF_verified : alg_priorF = true := by decide

def alg_predF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_result)
theorem alg_predF_verified : alg_predF = true := by decide

def alg_realF : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realF_verified : alg_realF = true := by decide

def alg_beforeG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeG_verified : alg_beforeG = false := by decide

def alg_afterG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterG_verified : alg_afterG = false := by decide

def alg_deltaG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaG_verified : alg_deltaG = false := by decide

def alg_priorG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorG_verified : alg_priorG = true := by decide

def alg_predG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) alg_result)
theorem alg_predG_verified : alg_predG = true := by decide

def alg_realG : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realG_verified : alg_realG = true := by decide

def alg_beforeH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeH_verified : alg_beforeH = true := by decide

def alg_afterH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterH_verified : alg_afterH = false := by decide

def alg_deltaH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaH_verified : alg_deltaH = true := by decide

def alg_priorH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorH_verified : alg_priorH = false := by decide

def alg_predH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) alg_result)
theorem alg_predH_verified : alg_predH = true := by decide

def alg_realH : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨7, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realH_verified : alg_realH = true := by decide

def alg_beforeI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeI_verified : alg_beforeI = true := by decide

def alg_afterI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterI_verified : alg_afterI = false := by decide

def alg_deltaI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaI_verified : alg_deltaI = true := by decide

def alg_priorI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorI_verified : alg_priorI = false := by decide

def alg_predI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) alg_result)
theorem alg_predI_verified : alg_predI = true := by decide

def alg_realI : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨8, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realI_verified : alg_realI = true := by decide

def alg_beforeJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10)))
theorem alg_beforeJ_verified : alg_beforeJ = false := by decide

def alg_afterJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) (ObeliskDictionary.headProfile alg_short))
theorem alg_afterJ_verified : alg_afterJ = true := by decide

def alg_deltaJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) alg_sum)
theorem alg_deltaJ_verified : alg_deltaJ = true := by decide

def alg_priorJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 10)))
theorem alg_priorJ_verified : alg_priorJ = false := by decide

def alg_predJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) alg_result)
theorem alg_predJ_verified : alg_predJ = true := by decide

def alg_realJ : Bool := (ObeliskDictionary.pairD modelD (ObeliskDictionary.atomProfile (⟨9, by decide⟩ : Fin 10)) alg_direct)
theorem alg_realJ_verified : alg_realJ = true := by decide

def read_start : List Nat := (ObeliskDictionary.packJointReadings [(ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨6, by decide⟩ : Fin 10))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨4, by decide⟩ : Fin 10))), (ObeliskDictionary.profileToNatList modelD (ObeliskDictionary.atomProfile (⟨5, by decide⟩ : Fin 10)))] 10)

def read_mask : List Nat := (ObeliskDictionary.otherNatLists [(if alg_beforeA then 1 else 0), (if alg_beforeB then 1 else 0), (if alg_beforeC then 1 else 0), (if alg_beforeD then 1 else 0), (if alg_beforeE then 1 else 0), (if alg_beforeF then 1 else 0), (if alg_beforeG then 1 else 0), (if alg_beforeH then 1 else 0), (if alg_beforeI then 1 else 0), (if alg_beforeJ then 1 else 0)] [(if alg_afterA then 1 else 0), (if alg_afterB then 1 else 0), (if alg_afterC then 1 else 0), (if alg_afterD then 1 else 0), (if alg_afterE then 1 else 0), (if alg_afterF then 1 else 0), (if alg_afterG then 1 else 0), (if alg_afterH then 1 else 0), (if alg_afterI then 1 else 0), (if alg_afterJ then 1 else 0)])

def read_proposed : List Nat := (ObeliskDictionary.otherNatLists read_mask [(if alg_priorA then 1 else 0), (if alg_priorB then 1 else 0), (if alg_priorC then 1 else 0), (if alg_priorD then 1 else 0), (if alg_priorE then 1 else 0), (if alg_priorF then 1 else 0), (if alg_priorG then 1 else 0), (if alg_priorH then 1 else 0), (if alg_priorI then 1 else 0), (if alg_priorJ then 1 else 0)])

def read_gap : List Nat := (ObeliskDictionary.otherNatLists read_proposed [(if alg_realA then 1 else 0), (if alg_realB then 1 else 0), (if alg_realC then 1 else 0), (if alg_realD then 1 else 0), (if alg_realE then 1 else 0), (if alg_realF then 1 else 0), (if alg_realG then 1 else 0), (if alg_realH then 1 else 0), (if alg_realI then 1 else 0), (if alg_realJ then 1 else 0)])

def read_zero : List Nat := (ObeliskDictionary.otherNatLists [(if alg_beforeA then 1 else 0), (if alg_beforeB then 1 else 0), (if alg_beforeC then 1 else 0), (if alg_beforeD then 1 else 0), (if alg_beforeE then 1 else 0), (if alg_beforeF then 1 else 0), (if alg_beforeG then 1 else 0), (if alg_beforeH then 1 else 0), (if alg_beforeI then 1 else 0), (if alg_beforeJ then 1 else 0)] [(if alg_beforeA then 1 else 0), (if alg_beforeB then 1 else 0), (if alg_beforeC then 1 else 0), (if alg_beforeD then 1 else 0), (if alg_beforeE then 1 else 0), (if alg_beforeF then 1 else 0), (if alg_beforeG then 1 else 0), (if alg_beforeH then 1 else 0), (if alg_beforeI then 1 else 0), (if alg_beforeJ then 1 else 0)])

def r_0_list : List Nat := read_zero
def r_0 (i : Fin 10) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_gap
def q_0 (i : Fin 10) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_proved : ObeliskUnified.Covers r_0 q_0 := (fibre_iff r_0 q_0).mp (checkFibre_sound rfl)

def r_1_list : List Nat := read_zero
def r_1 (i : Fin 10) : Nat := r_1_list.getD i.1 0
def q_1_list : List Nat := read_mask
def q_1 (i : Fin 10) : Nat := q_1_list.getD i.1 0
theorem j_1_covers_refuted : ¬ ObeliskUnified.Covers r_1 q_1 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 10)) (y := (⟨7, by decide⟩ : Fin 10)) rfl (by decide) ((fibre_iff r_1 q_1).mpr h)

#print axioms modelD_valid
#print axioms alg_start_verified
#print axioms alg_short_verified
#print axioms alg_direct_verified
#print axioms alg_sum_verified
#print axioms alg_result_verified
#print axioms alg_beforeA_verified
#print axioms alg_afterA_verified
#print axioms alg_deltaA_verified
#print axioms alg_priorA_verified
#print axioms alg_predA_verified
#print axioms alg_realA_verified
#print axioms alg_beforeB_verified
#print axioms alg_afterB_verified
#print axioms alg_deltaB_verified
#print axioms alg_priorB_verified
#print axioms alg_predB_verified
#print axioms alg_realB_verified
#print axioms alg_beforeC_verified
#print axioms alg_afterC_verified
#print axioms alg_deltaC_verified
#print axioms alg_priorC_verified
#print axioms alg_predC_verified
#print axioms alg_realC_verified
#print axioms alg_beforeD_verified
#print axioms alg_afterD_verified
#print axioms alg_deltaD_verified
#print axioms alg_priorD_verified
#print axioms alg_predD_verified
#print axioms alg_realD_verified
#print axioms alg_beforeE_verified
#print axioms alg_afterE_verified
#print axioms alg_deltaE_verified
#print axioms alg_priorE_verified
#print axioms alg_predE_verified
#print axioms alg_realE_verified
#print axioms alg_beforeF_verified
#print axioms alg_afterF_verified
#print axioms alg_deltaF_verified
#print axioms alg_priorF_verified
#print axioms alg_predF_verified
#print axioms alg_realF_verified
#print axioms alg_beforeG_verified
#print axioms alg_afterG_verified
#print axioms alg_deltaG_verified
#print axioms alg_priorG_verified
#print axioms alg_predG_verified
#print axioms alg_realG_verified
#print axioms alg_beforeH_verified
#print axioms alg_afterH_verified
#print axioms alg_deltaH_verified
#print axioms alg_priorH_verified
#print axioms alg_predH_verified
#print axioms alg_realH_verified
#print axioms alg_beforeI_verified
#print axioms alg_afterI_verified
#print axioms alg_deltaI_verified
#print axioms alg_priorI_verified
#print axioms alg_predI_verified
#print axioms alg_realI_verified
#print axioms alg_beforeJ_verified
#print axioms alg_afterJ_verified
#print axioms alg_deltaJ_verified
#print axioms alg_priorJ_verified
#print axioms alg_predJ_verified
#print axioms alg_realJ_verified
#print axioms j_0_covers_proved
#print axioms j_1_covers_refuted
end Cert_Bridge
