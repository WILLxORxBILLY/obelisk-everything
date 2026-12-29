import Narrow
import Paired
import ThinView
open ObeliskDictionary Visibility Pairs
namespace NativePairs
section
open Cert_Paired
abbrev V := Fin 4 → Bool
def noTurn : V → Prop := fun _ => False
def common : V → Prop := fun p => p = alg_base

theorem equal_forever :
    Future modelD noTurn common alg_x alg_q alg_u alg_v ∧
    pairD modelD alg_x alg_q = false ∧ pairD modelD alg_u alg_v = true := by
  refine ⟨sufficient modelD modelD_valid.1 modelD_valid.2 ?_ ?_,by decide,by decide⟩
  · funext i;revert i;decide
  · intro p h
    cases h with
    | start e => change p = alg_base at e;rw [e];unfold EqualBits;decide
    | back _ e => exact False.elim e

theorem decoded : case_hits = case_lefts ∧ case_misses = case_rights := by
  have hx : otherProfile (atomProfile (⟨3, by decide⟩ : Fin 4)) alg_sx = alg_x := by funext i;revert i;decide
  have hu : otherProfile (atomProfile (⟨3, by decide⟩ : Fin 4)) alg_su = alg_u := by funext i;revert i;decide
  have hq : otherProfile alg_z alg_x = alg_q := by funext i;revert i;decide
  have hv : otherProfile alg_zz alg_u = alg_v := by funext i;revert i;decide
  simp only [case_hits,case_misses,case_lefts,case_rights,hx,hu,hq,hv,and_self]
theorem revealed : read_parentBit = [0,1] ∧ read_seen = read_parentBit :=
  ⟨by decide,by decide⟩
end
section
open Cert_ThinView
theorem narrower :
    read_relation = [1,0,0] ∧ read_thin = [1,1,1] ∧ read_later = [0,1,0] :=
  ⟨by decide,by decide,by decide⟩
theorem instance_all (k : Nat) :
    pairD modelD alg_w (otherProfile (repeatProd modelD alg_u alg_u k)
      (repeatProd modelD alg_u alg_v k)) = true :=
  (thin_forever modelD modelD_valid.1 modelD_valid.2 (a:=alg_u) (b:=alg_v)
    (w:=alg_w) (by decide) (by decide) (by decide) k).1
end

end NativePairs
#print axioms NativePairs.equal_forever
#print axioms NativePairs.decoded
#print axioms NativePairs.revealed
#print axioms NativePairs.narrower
#print axioms NativePairs.instance_all
