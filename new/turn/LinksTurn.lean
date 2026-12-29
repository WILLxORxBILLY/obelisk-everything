import Consequences
import Grammar
import PlaneMap
import Derived
import Cycles
import ExtraPlane
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance
namespace LinksTurn
-- Compare the native generated cases with the mathematical constructions.
-- No raw transition table is used as an action in any source program.
open Cert_Derived in
theorem code :
    case_derived = case_origin.map (fun x => Grammar.eval modelD (atomProfile 0) x Grammar.turnFree) :=
  rfl

open Cert_Derived in
theorem derived :
    case_derived = case_origin.map (turnProfile modelD (atomProfile 0)) := by
  rw [code]
  apply List.map_congr_left
  intro x _
  exact Grammar.synthesized modelD modelD_valid.1 modelD_valid.2 _ _

open Cert_PlaneMap in
theorem original :
    read_x = [0,0,1,1] ∧ read_y = [0,1,0,1] ∧ read_u = read_x ∧
    read_v = [0,1,1,0] ∧ read_sy = [1,0,1,0] ∧
    read_gx = [0,0,1,1] ∧ read_gy = [0,0,1,0] := by decide

open Cert_ExtraPlane in
theorem extra :
    case_image = case_all.map (fun x =>
      turnProfile modelD (atomProfile 2) (turnProfile modelD (atomProfile 0) x)) ∧
    (∀ i, alg_ha i = atomProfile 0 i ∧ alg_hb i = alg_p i) ∧
    read_active = [0,1] ∧ read_different = [0,1] ∧
    pairD modelD alg_bd alg_hbd = false ∧ pairD modelD (atomProfile 3) alg_hbd = true ∧
    pairD modelD (atomProfile 3) alg_bd = false := by
  exact ⟨rfl,by decide⟩

open Cert_Cycles in
theorem different_actors :
    case_ab = case_origin.map (fun x =>
      turnProfile modelD (atomProfile 1) (turnProfile modelD (atomProfile 0) x)) ∧
    (∀ i, alg_da i = atomProfile 1 i ∧ alg_db i = alg_p i ∧ alg_dp i = atomProfile 0 i) ∧
    (∀ i, alg_fa i = alg_p i ∧ alg_fb i = atomProfile 0 i ∧ alg_fp i = atomProfile 1 i) ∧
    read_forward = [0,1,1,1] ∧ read_backward = read_forward ∧ read_apart = read_forward := by
  exact ⟨rfl,by decide⟩

-- Both orientations give the original positive result. Neither is
-- selected by the requirement that the complete moving table be kept.
open Cert_Cycles in
theorem orientation :
    let a : P 2 := atomProfile 0
    let b : P 2 := atomProfile 1
    Geometry.Keeps modelD (turnProfile modelD a) ∧
    Geometry.Keeps modelD (turnProfile modelD b) ∧
    turnProfile modelD a b = turnProfile modelD b a ∧
    ¬ Geometry.Same modelD (turnProfile modelD a) (turnProfile modelD b) ∧
    (∀ x y, pairD modelD (turnProfile modelD a x) (turnProfile modelD a y) =
        pairD modelD (turnProfile modelD b x) (turnProfile modelD b y)) :=
  Consequences.alternatives modelD modelD_valid.1 modelD_valid.2 _ _ (by decide)
end LinksTurn
#print axioms LinksTurn.code
#print axioms LinksTurn.derived
#print axioms LinksTurn.original
#print axioms LinksTurn.extra
#print axioms LinksTurn.different_actors
#print axioms LinksTurn.orientation
