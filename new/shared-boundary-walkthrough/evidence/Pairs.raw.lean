import ForceDictionary
import StandardComplexity
set_option autoImplicit false
namespace Cert_Pairs
open ObeliskFundamental

def modelDTable : List (List Bool) := [[false, true, true, true], [true, false, true, true], [true, true, false, true], [true, true, true, false]]
def modelD (i j : Fin 4) : Bool := (modelDTable.getD i.1 []).getD j.1 false
theorem modelD_valid : Sym modelD ∧ SilentDiag modelD := checkSymDiag_sound rfl

def alg_o : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))
theorem alg_o_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_o) = [false, false, false, false] := by decide

def alg_ax : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))
theorem alg_ax_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ax) = [true, true, false, false] := by decide

def alg_ay : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_ay_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ay) = [true, false, true, false] := by decide

def alg_az : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_az_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_az) = [true, false, false, true] := by decide

def alg_xy : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_xy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xy) = [false, true, true, false] := by decide

def alg_xz : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_xz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xz) = [false, true, false, true] := by decide

def alg_yz : Fin 4 → Bool := (ObeliskDictionary.otherProfile (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_yz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_yz) = [false, false, true, true] := by decide

def alg_axy : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ax (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))
theorem alg_axy_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axy) = [false, false, false, true] := by decide

def alg_axz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ax (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_axz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_axz) = [false, false, true, false] := by decide

def alg_ayz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ay (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_ayz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_ayz) = [false, true, false, false] := by decide

def alg_xyz : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))
theorem alg_xyz_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_xyz) = [true, false, false, false] := by decide

def alg_all4 : Fin 4 → Bool := (ObeliskDictionary.otherProfile alg_ax alg_yz)
theorem alg_all4_verified : List.ofFn (ObeliskDictionary.profileAt modelD alg_all4) = [true, true, true, true] := by decide

def case_start : List (Fin 4 → Bool) := [alg_o, (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)), (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)), alg_ax, (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)), alg_ay, alg_xy, alg_axy, (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)), alg_az, alg_xz, alg_axz, alg_yz, alg_ayz, alg_xyz, alg_all4]

def case_c0 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o alg_o), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_o alg_ax), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_o alg_ay), (ObeliskDictionary.turnProfile modelD alg_o alg_xy), (ObeliskDictionary.turnProfile modelD alg_o alg_axy), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_o alg_az), (ObeliskDictionary.turnProfile modelD alg_o alg_xz), (ObeliskDictionary.turnProfile modelD alg_o alg_axz), (ObeliskDictionary.turnProfile modelD alg_o alg_yz), (ObeliskDictionary.turnProfile modelD alg_o alg_ayz), (ObeliskDictionary.turnProfile modelD alg_o alg_xyz), (ObeliskDictionary.turnProfile modelD alg_o alg_all4)]

def case_c1 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4)]

def case_c2 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4)]

def case_c3 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy alg_o), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xy alg_ax), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xy alg_ay), (ObeliskDictionary.turnProfile modelD alg_xy alg_xy), (ObeliskDictionary.turnProfile modelD alg_xy alg_axy), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xy alg_az), (ObeliskDictionary.turnProfile modelD alg_xy alg_xz), (ObeliskDictionary.turnProfile modelD alg_xy alg_axz), (ObeliskDictionary.turnProfile modelD alg_xy alg_yz), (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz), (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz), (ObeliskDictionary.turnProfile modelD alg_xy alg_all4)]

def case_c4 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4)]

def case_c5 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz alg_o), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xz alg_ax), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xz alg_ay), (ObeliskDictionary.turnProfile modelD alg_xz alg_xy), (ObeliskDictionary.turnProfile modelD alg_xz alg_axy), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xz alg_az), (ObeliskDictionary.turnProfile modelD alg_xz alg_xz), (ObeliskDictionary.turnProfile modelD alg_xz alg_axz), (ObeliskDictionary.turnProfile modelD alg_xz alg_yz), (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz), (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz), (ObeliskDictionary.turnProfile modelD alg_xz alg_all4)]

def case_c6 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz alg_o), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_yz alg_ax), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_yz alg_ay), (ObeliskDictionary.turnProfile modelD alg_yz alg_xy), (ObeliskDictionary.turnProfile modelD alg_yz alg_axy), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_yz alg_az), (ObeliskDictionary.turnProfile modelD alg_yz alg_xz), (ObeliskDictionary.turnProfile modelD alg_yz alg_axz), (ObeliskDictionary.turnProfile modelD alg_yz alg_yz), (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz), (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz), (ObeliskDictionary.turnProfile modelD alg_yz alg_all4)]

def case_c7 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz alg_o), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay), (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy), (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4))), (ObeliskDictionary.turnProfile modelD alg_xyz alg_az), (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz), (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz), (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz), (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz), (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz), (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4)]

def case_c00 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c01 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c02 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c03 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c04 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c05 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c06 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c07 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_o alg_all4))]

def case_c10 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c11 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c12 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c13 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c14 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c15 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c16 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c17 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) alg_all4))]

def case_c20 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c21 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c22 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c23 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c24 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c25 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c26 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c27 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) alg_all4))]

def case_c30 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c31 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c32 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c33 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c34 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c35 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c36 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c37 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xy alg_all4))]

def case_c40 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c41 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c42 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c43 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c44 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c45 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c46 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c47 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) alg_all4))]

def case_c50 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c51 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c52 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c53 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c54 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c55 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c56 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c57 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xz alg_all4))]

def case_c60 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c61 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c62 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c63 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c64 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c65 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c66 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c67 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_yz alg_all4))]

def case_c70 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_o (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c71 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c72 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c73 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xy (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c74 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)) (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c75 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xz (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c76 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_yz (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def case_c77 : List (Fin 4 → Bool) := [(ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_o)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨1, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ax)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨2, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ay)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axy)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.atomProfile (⟨3, by decide⟩ : Fin 4)))), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_az)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_axz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_yz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_ayz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_xyz)), (ObeliskDictionary.turnProfile modelD alg_xyz (ObeliskDictionary.turnProfile modelD alg_xyz alg_all4))]

def read_initial : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_start)

def read_need : List Nat := (ObeliskDictionary.compareProfileCases modelD alg_xy case_start)

def read_zero : List Nat := (ObeliskDictionary.otherNatLists read_initial read_initial)

def read_u0 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c0)

def read_u1 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c1)

def read_u2 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c2)

def read_u3 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c3)

def read_u4 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c4)

def read_u5 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c5)

def read_u6 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c6)

def read_u7 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c7)

def read_u00 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c00)

def read_u01 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c01)

def read_u02 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c02)

def read_u03 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c03)

def read_u04 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c04)

def read_u05 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c05)

def read_u06 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c06)

def read_u07 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c07)

def read_u10 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c10)

def read_u11 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c11)

def read_u12 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c12)

def read_u13 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c13)

def read_u14 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c14)

def read_u15 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c15)

def read_u16 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c16)

def read_u17 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c17)

def read_u20 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c20)

def read_u21 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c21)

def read_u22 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c22)

def read_u23 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c23)

def read_u24 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c24)

def read_u25 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c25)

def read_u26 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c26)

def read_u27 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c27)

def read_u30 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c30)

def read_u31 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c31)

def read_u32 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c32)

def read_u33 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c33)

def read_u34 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c34)

def read_u35 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c35)

def read_u36 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c36)

def read_u37 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c37)

def read_u40 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c40)

def read_u41 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c41)

def read_u42 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c42)

def read_u43 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c43)

def read_u44 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c44)

def read_u45 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c45)

def read_u46 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c46)

def read_u47 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c47)

def read_u50 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c50)

def read_u51 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c51)

def read_u52 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c52)

def read_u53 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c53)

def read_u54 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c54)

def read_u55 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c55)

def read_u56 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c56)

def read_u57 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c57)

def read_u60 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c60)

def read_u61 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c61)

def read_u62 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c62)

def read_u63 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c63)

def read_u64 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c64)

def read_u65 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c65)

def read_u66 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c66)

def read_u67 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c67)

def read_u70 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c70)

def read_u71 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c71)

def read_u72 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c72)

def read_u73 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c73)

def read_u74 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c74)

def read_u75 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c75)

def read_u76 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c76)

def read_u77 : List Nat := (ObeliskDictionary.compareProfileCases modelD (ObeliskDictionary.atomProfile (⟨0, by decide⟩ : Fin 4)) case_c77)

def r_0_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0] 16)
def r_0 (i : Fin 16) : Nat := r_0_list.getD i.1 0
def q_0_list : List Nat := read_need
def q_0 (i : Fin 16) : Nat := q_0_list.getD i.1 0
theorem j_0_covers_refuted : ¬ ObeliskUnified.Covers r_0 q_0 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_0 q_0).mpr h)

def fw_1_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0] 16)
def fw_1 (i : Fin 16) : Nat := fw_1_list.getD i.1 0
def fq_1_nat_list : List Nat := read_need
def fq_1 (i : Fin 16) : Bool := (fq_1_nat_list.getD i.1 0) != 0
theorem j_1_force_checked : ObeliskDictionary.evalForce fw_1 0 fq_1 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_2_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u0)
def fw_2 (i : Fin 16) : Nat := fw_2_list.getD i.1 0
def fq_2_nat_list : List Nat := read_need
def fq_2 (i : Fin 16) : Bool := (fq_2_nat_list.getD i.1 0) != 0
theorem j_2_force_checked : ObeliskDictionary.evalForce fw_2 1 fq_2 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_3_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1] 16)
def r_3 (i : Fin 16) : Nat := r_3_list.getD i.1 0
def q_3_list : List Nat := read_need
def q_3 (i : Fin 16) : Nat := q_3_list.getD i.1 0
theorem j_3_covers_refuted : ¬ ObeliskUnified.Covers r_3 q_3 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_3 q_3).mpr h)

def fw_4_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1] 16)
def fw_4 (i : Fin 16) : Nat := fw_4_list.getD i.1 0
def fq_4_nat_list : List Nat := read_need
def fq_4 (i : Fin 16) : Bool := (fq_4_nat_list.getD i.1 0) != 0
theorem j_4_force_checked : ObeliskDictionary.evalForce fw_4 0 fq_4 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_5_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u1)
def fw_5 (i : Fin 16) : Nat := fw_5_list.getD i.1 0
def fq_5_nat_list : List Nat := read_need
def fq_5 (i : Fin 16) : Bool := (fq_5_nat_list.getD i.1 0) != 0
theorem j_5_force_checked : ObeliskDictionary.evalForce fw_5 1 fq_5 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_6_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2] 16)
def r_6 (i : Fin 16) : Nat := r_6_list.getD i.1 0
def q_6_list : List Nat := read_need
def q_6 (i : Fin 16) : Nat := q_6_list.getD i.1 0
theorem j_6_covers_refuted : ¬ ObeliskUnified.Covers r_6 q_6 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_6 q_6).mpr h)

def fw_7_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2] 16)
def fw_7 (i : Fin 16) : Nat := fw_7_list.getD i.1 0
def fq_7_nat_list : List Nat := read_need
def fq_7 (i : Fin 16) : Bool := (fq_7_nat_list.getD i.1 0) != 0
theorem j_7_force_checked : ObeliskDictionary.evalForce fw_7 0 fq_7 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_8_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u2)
def fw_8 (i : Fin 16) : Nat := fw_8_list.getD i.1 0
def fq_8_nat_list : List Nat := read_need
def fq_8 (i : Fin 16) : Bool := (fq_8_nat_list.getD i.1 0) != 0
theorem j_8_force_checked : ObeliskDictionary.evalForce fw_8 1 fq_8 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_9_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3] 16)
def r_9 (i : Fin 16) : Nat := r_9_list.getD i.1 0
def q_9_list : List Nat := read_need
def q_9 (i : Fin 16) : Nat := q_9_list.getD i.1 0
theorem j_9_covers_refuted : ¬ ObeliskUnified.Covers r_9 q_9 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_9 q_9).mpr h)

def fw_10_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3] 16)
def fw_10 (i : Fin 16) : Nat := fw_10_list.getD i.1 0
def fq_10_nat_list : List Nat := read_need
def fq_10 (i : Fin 16) : Bool := (fq_10_nat_list.getD i.1 0) != 0
theorem j_10_force_checked : ObeliskDictionary.evalForce fw_10 0 fq_10 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_11_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u3)
def fw_11 (i : Fin 16) : Nat := fw_11_list.getD i.1 0
def fq_11_nat_list : List Nat := read_need
def fq_11 (i : Fin 16) : Bool := (fq_11_nat_list.getD i.1 0) != 0
theorem j_11_force_checked : ObeliskDictionary.evalForce fw_11 1 fq_11 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_12_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4] 16)
def r_12 (i : Fin 16) : Nat := r_12_list.getD i.1 0
def q_12_list : List Nat := read_need
def q_12 (i : Fin 16) : Nat := q_12_list.getD i.1 0
theorem j_12_covers_refuted : ¬ ObeliskUnified.Covers r_12 q_12 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_12 q_12).mpr h)

def fw_13_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4] 16)
def fw_13 (i : Fin 16) : Nat := fw_13_list.getD i.1 0
def fq_13_nat_list : List Nat := read_need
def fq_13 (i : Fin 16) : Bool := (fq_13_nat_list.getD i.1 0) != 0
theorem j_13_force_checked : ObeliskDictionary.evalForce fw_13 0 fq_13 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_14_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u4)
def fw_14 (i : Fin 16) : Nat := fw_14_list.getD i.1 0
def fq_14_nat_list : List Nat := read_need
def fq_14 (i : Fin 16) : Bool := (fq_14_nat_list.getD i.1 0) != 0
theorem j_14_force_checked : ObeliskDictionary.evalForce fw_14 1 fq_14 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_15_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5] 16)
def r_15 (i : Fin 16) : Nat := r_15_list.getD i.1 0
def q_15_list : List Nat := read_need
def q_15 (i : Fin 16) : Nat := q_15_list.getD i.1 0
theorem j_15_covers_refuted : ¬ ObeliskUnified.Covers r_15 q_15 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_15 q_15).mpr h)

def fw_16_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5] 16)
def fw_16 (i : Fin 16) : Nat := fw_16_list.getD i.1 0
def fq_16_nat_list : List Nat := read_need
def fq_16 (i : Fin 16) : Bool := (fq_16_nat_list.getD i.1 0) != 0
theorem j_16_force_checked : ObeliskDictionary.evalForce fw_16 0 fq_16 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_17_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u5)
def fw_17 (i : Fin 16) : Nat := fw_17_list.getD i.1 0
def fq_17_nat_list : List Nat := read_need
def fq_17 (i : Fin 16) : Bool := (fq_17_nat_list.getD i.1 0) != 0
theorem j_17_force_checked : ObeliskDictionary.evalForce fw_17 1 fq_17 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_18_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6] 16)
def r_18 (i : Fin 16) : Nat := r_18_list.getD i.1 0
def q_18_list : List Nat := read_need
def q_18 (i : Fin 16) : Nat := q_18_list.getD i.1 0
theorem j_18_covers_refuted : ¬ ObeliskUnified.Covers r_18 q_18 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_18 q_18).mpr h)

def fw_19_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6] 16)
def fw_19 (i : Fin 16) : Nat := fw_19_list.getD i.1 0
def fq_19_nat_list : List Nat := read_need
def fq_19 (i : Fin 16) : Bool := (fq_19_nat_list.getD i.1 0) != 0
theorem j_19_force_checked : ObeliskDictionary.evalForce fw_19 0 fq_19 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_20_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u6)
def fw_20 (i : Fin 16) : Nat := fw_20_list.getD i.1 0
def fq_20_nat_list : List Nat := read_need
def fq_20 (i : Fin 16) : Bool := (fq_20_nat_list.getD i.1 0) != 0
theorem j_20_force_checked : ObeliskDictionary.evalForce fw_20 1 fq_20 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_21_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7] 16)
def r_21 (i : Fin 16) : Nat := r_21_list.getD i.1 0
def q_21_list : List Nat := read_need
def q_21 (i : Fin 16) : Nat := q_21_list.getD i.1 0
theorem j_21_covers_refuted : ¬ ObeliskUnified.Covers r_21 q_21 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_21 q_21).mpr h)

def fw_22_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7] 16)
def fw_22 (i : Fin 16) : Nat := fw_22_list.getD i.1 0
def fq_22_nat_list : List Nat := read_need
def fq_22 (i : Fin 16) : Bool := (fq_22_nat_list.getD i.1 0) != 0
theorem j_22_force_checked : ObeliskDictionary.evalForce fw_22 0 fq_22 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_23_list : List Nat := (ObeliskDictionary.changeNatLists read_initial read_u7)
def fw_23 (i : Fin 16) : Nat := fw_23_list.getD i.1 0
def fq_23_nat_list : List Nat := read_need
def fq_23 (i : Fin 16) : Bool := (fq_23_nat_list.getD i.1 0) != 0
theorem j_23_force_checked : ObeliskDictionary.evalForce fw_23 1 fq_23 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_24_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u00] 16)
def r_24 (i : Fin 16) : Nat := r_24_list.getD i.1 0
def q_24_list : List Nat := read_need
def q_24 (i : Fin 16) : Nat := q_24_list.getD i.1 0
theorem j_24_covers_refuted : ¬ ObeliskUnified.Covers r_24 q_24 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_24 q_24).mpr h)

def fw_25_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u00] 16)
def fw_25 (i : Fin 16) : Nat := fw_25_list.getD i.1 0
def fq_25_nat_list : List Nat := read_need
def fq_25 (i : Fin 16) : Bool := (fq_25_nat_list.getD i.1 0) != 0
theorem j_25_force_checked : ObeliskDictionary.evalForce fw_25 0 fq_25 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_26_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u00)
def fw_26 (i : Fin 16) : Nat := fw_26_list.getD i.1 0
def fq_26_nat_list : List Nat := read_need
def fq_26 (i : Fin 16) : Bool := (fq_26_nat_list.getD i.1 0) != 0
theorem j_26_force_checked : ObeliskDictionary.evalForce fw_26 1 fq_26 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_27_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u01] 16)
def r_27 (i : Fin 16) : Nat := r_27_list.getD i.1 0
def q_27_list : List Nat := read_need
def q_27 (i : Fin 16) : Nat := q_27_list.getD i.1 0
theorem j_27_covers_refuted : ¬ ObeliskUnified.Covers r_27 q_27 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_27 q_27).mpr h)

def fw_28_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u01] 16)
def fw_28 (i : Fin 16) : Nat := fw_28_list.getD i.1 0
def fq_28_nat_list : List Nat := read_need
def fq_28 (i : Fin 16) : Bool := (fq_28_nat_list.getD i.1 0) != 0
theorem j_28_force_checked : ObeliskDictionary.evalForce fw_28 0 fq_28 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_29_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u01)
def fw_29 (i : Fin 16) : Nat := fw_29_list.getD i.1 0
def fq_29_nat_list : List Nat := read_need
def fq_29 (i : Fin 16) : Bool := (fq_29_nat_list.getD i.1 0) != 0
theorem j_29_force_checked : ObeliskDictionary.evalForce fw_29 1 fq_29 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_30_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u02] 16)
def r_30 (i : Fin 16) : Nat := r_30_list.getD i.1 0
def q_30_list : List Nat := read_need
def q_30 (i : Fin 16) : Nat := q_30_list.getD i.1 0
theorem j_30_covers_refuted : ¬ ObeliskUnified.Covers r_30 q_30 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_30 q_30).mpr h)

def fw_31_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u02] 16)
def fw_31 (i : Fin 16) : Nat := fw_31_list.getD i.1 0
def fq_31_nat_list : List Nat := read_need
def fq_31 (i : Fin 16) : Bool := (fq_31_nat_list.getD i.1 0) != 0
theorem j_31_force_checked : ObeliskDictionary.evalForce fw_31 0 fq_31 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_32_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u02)
def fw_32 (i : Fin 16) : Nat := fw_32_list.getD i.1 0
def fq_32_nat_list : List Nat := read_need
def fq_32 (i : Fin 16) : Bool := (fq_32_nat_list.getD i.1 0) != 0
theorem j_32_force_checked : ObeliskDictionary.evalForce fw_32 1 fq_32 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_33_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u03] 16)
def r_33 (i : Fin 16) : Nat := r_33_list.getD i.1 0
def q_33_list : List Nat := read_need
def q_33 (i : Fin 16) : Nat := q_33_list.getD i.1 0
theorem j_33_covers_refuted : ¬ ObeliskUnified.Covers r_33 q_33 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_33 q_33).mpr h)

def fw_34_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u03] 16)
def fw_34 (i : Fin 16) : Nat := fw_34_list.getD i.1 0
def fq_34_nat_list : List Nat := read_need
def fq_34 (i : Fin 16) : Bool := (fq_34_nat_list.getD i.1 0) != 0
theorem j_34_force_checked : ObeliskDictionary.evalForce fw_34 0 fq_34 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_35_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u03)
def fw_35 (i : Fin 16) : Nat := fw_35_list.getD i.1 0
def fq_35_nat_list : List Nat := read_need
def fq_35 (i : Fin 16) : Bool := (fq_35_nat_list.getD i.1 0) != 0
theorem j_35_force_checked : ObeliskDictionary.evalForce fw_35 1 fq_35 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_36_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u04] 16)
def r_36 (i : Fin 16) : Nat := r_36_list.getD i.1 0
def q_36_list : List Nat := read_need
def q_36 (i : Fin 16) : Nat := q_36_list.getD i.1 0
theorem j_36_covers_refuted : ¬ ObeliskUnified.Covers r_36 q_36 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_36 q_36).mpr h)

def fw_37_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u04] 16)
def fw_37 (i : Fin 16) : Nat := fw_37_list.getD i.1 0
def fq_37_nat_list : List Nat := read_need
def fq_37 (i : Fin 16) : Bool := (fq_37_nat_list.getD i.1 0) != 0
theorem j_37_force_checked : ObeliskDictionary.evalForce fw_37 0 fq_37 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_38_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u04)
def fw_38 (i : Fin 16) : Nat := fw_38_list.getD i.1 0
def fq_38_nat_list : List Nat := read_need
def fq_38 (i : Fin 16) : Bool := (fq_38_nat_list.getD i.1 0) != 0
theorem j_38_force_checked : ObeliskDictionary.evalForce fw_38 1 fq_38 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_39_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u05] 16)
def r_39 (i : Fin 16) : Nat := r_39_list.getD i.1 0
def q_39_list : List Nat := read_need
def q_39 (i : Fin 16) : Nat := q_39_list.getD i.1 0
theorem j_39_covers_refuted : ¬ ObeliskUnified.Covers r_39 q_39 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_39 q_39).mpr h)

def fw_40_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u05] 16)
def fw_40 (i : Fin 16) : Nat := fw_40_list.getD i.1 0
def fq_40_nat_list : List Nat := read_need
def fq_40 (i : Fin 16) : Bool := (fq_40_nat_list.getD i.1 0) != 0
theorem j_40_force_checked : ObeliskDictionary.evalForce fw_40 0 fq_40 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_41_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u05)
def fw_41 (i : Fin 16) : Nat := fw_41_list.getD i.1 0
def fq_41_nat_list : List Nat := read_need
def fq_41 (i : Fin 16) : Bool := (fq_41_nat_list.getD i.1 0) != 0
theorem j_41_force_checked : ObeliskDictionary.evalForce fw_41 1 fq_41 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_42_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u06] 16)
def r_42 (i : Fin 16) : Nat := r_42_list.getD i.1 0
def q_42_list : List Nat := read_need
def q_42 (i : Fin 16) : Nat := q_42_list.getD i.1 0
theorem j_42_covers_refuted : ¬ ObeliskUnified.Covers r_42 q_42 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_42 q_42).mpr h)

def fw_43_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u06] 16)
def fw_43 (i : Fin 16) : Nat := fw_43_list.getD i.1 0
def fq_43_nat_list : List Nat := read_need
def fq_43 (i : Fin 16) : Bool := (fq_43_nat_list.getD i.1 0) != 0
theorem j_43_force_checked : ObeliskDictionary.evalForce fw_43 0 fq_43 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_44_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u06)
def fw_44 (i : Fin 16) : Nat := fw_44_list.getD i.1 0
def fq_44_nat_list : List Nat := read_need
def fq_44 (i : Fin 16) : Bool := (fq_44_nat_list.getD i.1 0) != 0
theorem j_44_force_checked : ObeliskDictionary.evalForce fw_44 1 fq_44 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_45_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u0, read_u07] 16)
def r_45 (i : Fin 16) : Nat := r_45_list.getD i.1 0
def q_45_list : List Nat := read_need
def q_45 (i : Fin 16) : Nat := q_45_list.getD i.1 0
theorem j_45_covers_refuted : ¬ ObeliskUnified.Covers r_45 q_45 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_45 q_45).mpr h)

def fw_46_list : List Nat := (ObeliskDictionary.packJointReadings [read_u0, read_u07] 16)
def fw_46 (i : Fin 16) : Nat := fw_46_list.getD i.1 0
def fq_46_nat_list : List Nat := read_need
def fq_46 (i : Fin 16) : Bool := (fq_46_nat_list.getD i.1 0) != 0
theorem j_46_force_checked : ObeliskDictionary.evalForce fw_46 0 fq_46 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_47_list : List Nat := (ObeliskDictionary.changeNatLists read_u0 read_u07)
def fw_47 (i : Fin 16) : Nat := fw_47_list.getD i.1 0
def fq_47_nat_list : List Nat := read_need
def fq_47 (i : Fin 16) : Bool := (fq_47_nat_list.getD i.1 0) != 0
theorem j_47_force_checked : ObeliskDictionary.evalForce fw_47 1 fq_47 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_48_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u10] 16)
def r_48 (i : Fin 16) : Nat := r_48_list.getD i.1 0
def q_48_list : List Nat := read_need
def q_48 (i : Fin 16) : Nat := q_48_list.getD i.1 0
theorem j_48_covers_refuted : ¬ ObeliskUnified.Covers r_48 q_48 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_48 q_48).mpr h)

def fw_49_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u10] 16)
def fw_49 (i : Fin 16) : Nat := fw_49_list.getD i.1 0
def fq_49_nat_list : List Nat := read_need
def fq_49 (i : Fin 16) : Bool := (fq_49_nat_list.getD i.1 0) != 0
theorem j_49_force_checked : ObeliskDictionary.evalForce fw_49 0 fq_49 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_50_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u10)
def fw_50 (i : Fin 16) : Nat := fw_50_list.getD i.1 0
def fq_50_nat_list : List Nat := read_need
def fq_50 (i : Fin 16) : Bool := (fq_50_nat_list.getD i.1 0) != 0
theorem j_50_force_checked : ObeliskDictionary.evalForce fw_50 1 fq_50 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_51_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u11] 16)
def r_51 (i : Fin 16) : Nat := r_51_list.getD i.1 0
def q_51_list : List Nat := read_need
def q_51 (i : Fin 16) : Nat := q_51_list.getD i.1 0
theorem j_51_covers_refuted : ¬ ObeliskUnified.Covers r_51 q_51 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_51 q_51).mpr h)

def fw_52_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u11] 16)
def fw_52 (i : Fin 16) : Nat := fw_52_list.getD i.1 0
def fq_52_nat_list : List Nat := read_need
def fq_52 (i : Fin 16) : Bool := (fq_52_nat_list.getD i.1 0) != 0
theorem j_52_force_checked : ObeliskDictionary.evalForce fw_52 0 fq_52 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_53_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u11)
def fw_53 (i : Fin 16) : Nat := fw_53_list.getD i.1 0
def fq_53_nat_list : List Nat := read_need
def fq_53 (i : Fin 16) : Bool := (fq_53_nat_list.getD i.1 0) != 0
theorem j_53_force_checked : ObeliskDictionary.evalForce fw_53 1 fq_53 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_54_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u12] 16)
def r_54 (i : Fin 16) : Nat := r_54_list.getD i.1 0
def q_54_list : List Nat := read_need
def q_54 (i : Fin 16) : Nat := q_54_list.getD i.1 0
theorem j_54_covers_proved : ObeliskUnified.Covers r_54 q_54 := (fibre_iff r_54 q_54).mp (checkFibre_sound rfl)

def fw_55_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u12] 16)
def fw_55 (i : Fin 16) : Nat := fw_55_list.getD i.1 0
def fq_55_nat_list : List Nat := read_need
def fq_55 (i : Fin 16) : Bool := (fq_55_nat_list.getD i.1 0) != 0
theorem j_55_force_checked : ObeliskDictionary.evalForce fw_55 0 fq_55 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_56_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u12)
def fw_56 (i : Fin 16) : Nat := fw_56_list.getD i.1 0
def fq_56_nat_list : List Nat := read_need
def fq_56 (i : Fin 16) : Bool := (fq_56_nat_list.getD i.1 0) != 0
theorem j_56_force_checked : ObeliskDictionary.evalForce fw_56 1 fq_56 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_57_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u13] 16)
def r_57 (i : Fin 16) : Nat := r_57_list.getD i.1 0
def q_57_list : List Nat := read_need
def q_57 (i : Fin 16) : Nat := q_57_list.getD i.1 0
theorem j_57_covers_refuted : ¬ ObeliskUnified.Covers r_57 q_57 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_57 q_57).mpr h)

def fw_58_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u13] 16)
def fw_58 (i : Fin 16) : Nat := fw_58_list.getD i.1 0
def fq_58_nat_list : List Nat := read_need
def fq_58 (i : Fin 16) : Bool := (fq_58_nat_list.getD i.1 0) != 0
theorem j_58_force_checked : ObeliskDictionary.evalForce fw_58 0 fq_58 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_59_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u13)
def fw_59 (i : Fin 16) : Nat := fw_59_list.getD i.1 0
def fq_59_nat_list : List Nat := read_need
def fq_59 (i : Fin 16) : Bool := (fq_59_nat_list.getD i.1 0) != 0
theorem j_59_force_checked : ObeliskDictionary.evalForce fw_59 1 fq_59 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_60_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u14] 16)
def r_60 (i : Fin 16) : Nat := r_60_list.getD i.1 0
def q_60_list : List Nat := read_need
def q_60 (i : Fin 16) : Nat := q_60_list.getD i.1 0
theorem j_60_covers_refuted : ¬ ObeliskUnified.Covers r_60 q_60 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_60 q_60).mpr h)

def fw_61_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u14] 16)
def fw_61 (i : Fin 16) : Nat := fw_61_list.getD i.1 0
def fq_61_nat_list : List Nat := read_need
def fq_61 (i : Fin 16) : Bool := (fq_61_nat_list.getD i.1 0) != 0
theorem j_61_force_checked : ObeliskDictionary.evalForce fw_61 0 fq_61 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_62_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u14)
def fw_62 (i : Fin 16) : Nat := fw_62_list.getD i.1 0
def fq_62_nat_list : List Nat := read_need
def fq_62 (i : Fin 16) : Bool := (fq_62_nat_list.getD i.1 0) != 0
theorem j_62_force_checked : ObeliskDictionary.evalForce fw_62 1 fq_62 = (ObeliskDictionary.ForceVal.free 1 5) := by decide

def r_63_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u15] 16)
def r_63 (i : Fin 16) : Nat := r_63_list.getD i.1 0
def q_63_list : List Nat := read_need
def q_63 (i : Fin 16) : Nat := q_63_list.getD i.1 0
theorem j_63_covers_refuted : ¬ ObeliskUnified.Covers r_63 q_63 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_63 q_63).mpr h)

def fw_64_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u15] 16)
def fw_64 (i : Fin 16) : Nat := fw_64_list.getD i.1 0
def fq_64_nat_list : List Nat := read_need
def fq_64 (i : Fin 16) : Bool := (fq_64_nat_list.getD i.1 0) != 0
theorem j_64_force_checked : ObeliskDictionary.evalForce fw_64 0 fq_64 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_65_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u15)
def fw_65 (i : Fin 16) : Nat := fw_65_list.getD i.1 0
def fq_65_nat_list : List Nat := read_need
def fq_65 (i : Fin 16) : Bool := (fq_65_nat_list.getD i.1 0) != 0
theorem j_65_force_checked : ObeliskDictionary.evalForce fw_65 1 fq_65 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_66_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u16] 16)
def r_66 (i : Fin 16) : Nat := r_66_list.getD i.1 0
def q_66_list : List Nat := read_need
def q_66 (i : Fin 16) : Nat := q_66_list.getD i.1 0
theorem j_66_covers_refuted : ¬ ObeliskUnified.Covers r_66 q_66 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_66 q_66).mpr h)

def fw_67_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u16] 16)
def fw_67 (i : Fin 16) : Nat := fw_67_list.getD i.1 0
def fq_67_nat_list : List Nat := read_need
def fq_67 (i : Fin 16) : Bool := (fq_67_nat_list.getD i.1 0) != 0
theorem j_67_force_checked : ObeliskDictionary.evalForce fw_67 0 fq_67 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_68_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u16)
def fw_68 (i : Fin 16) : Nat := fw_68_list.getD i.1 0
def fq_68_nat_list : List Nat := read_need
def fq_68 (i : Fin 16) : Bool := (fq_68_nat_list.getD i.1 0) != 0
theorem j_68_force_checked : ObeliskDictionary.evalForce fw_68 1 fq_68 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_69_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u1, read_u17] 16)
def r_69 (i : Fin 16) : Nat := r_69_list.getD i.1 0
def q_69_list : List Nat := read_need
def q_69 (i : Fin 16) : Nat := q_69_list.getD i.1 0
theorem j_69_covers_refuted : ¬ ObeliskUnified.Covers r_69 q_69 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_69 q_69).mpr h)

def fw_70_list : List Nat := (ObeliskDictionary.packJointReadings [read_u1, read_u17] 16)
def fw_70 (i : Fin 16) : Nat := fw_70_list.getD i.1 0
def fq_70_nat_list : List Nat := read_need
def fq_70 (i : Fin 16) : Bool := (fq_70_nat_list.getD i.1 0) != 0
theorem j_70_force_checked : ObeliskDictionary.evalForce fw_70 0 fq_70 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_71_list : List Nat := (ObeliskDictionary.changeNatLists read_u1 read_u17)
def fw_71 (i : Fin 16) : Nat := fw_71_list.getD i.1 0
def fq_71_nat_list : List Nat := read_need
def fq_71 (i : Fin 16) : Bool := (fq_71_nat_list.getD i.1 0) != 0
theorem j_71_force_checked : ObeliskDictionary.evalForce fw_71 1 fq_71 = (ObeliskDictionary.ForceVal.free 6 2) := by decide

def r_72_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u20] 16)
def r_72 (i : Fin 16) : Nat := r_72_list.getD i.1 0
def q_72_list : List Nat := read_need
def q_72 (i : Fin 16) : Nat := q_72_list.getD i.1 0
theorem j_72_covers_refuted : ¬ ObeliskUnified.Covers r_72 q_72 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_72 q_72).mpr h)

def fw_73_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u20] 16)
def fw_73 (i : Fin 16) : Nat := fw_73_list.getD i.1 0
def fq_73_nat_list : List Nat := read_need
def fq_73 (i : Fin 16) : Bool := (fq_73_nat_list.getD i.1 0) != 0
theorem j_73_force_checked : ObeliskDictionary.evalForce fw_73 0 fq_73 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_74_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u20)
def fw_74 (i : Fin 16) : Nat := fw_74_list.getD i.1 0
def fq_74_nat_list : List Nat := read_need
def fq_74 (i : Fin 16) : Bool := (fq_74_nat_list.getD i.1 0) != 0
theorem j_74_force_checked : ObeliskDictionary.evalForce fw_74 1 fq_74 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_75_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u21] 16)
def r_75 (i : Fin 16) : Nat := r_75_list.getD i.1 0
def q_75_list : List Nat := read_need
def q_75 (i : Fin 16) : Nat := q_75_list.getD i.1 0
theorem j_75_covers_proved : ObeliskUnified.Covers r_75 q_75 := (fibre_iff r_75 q_75).mp (checkFibre_sound rfl)

def fw_76_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u21] 16)
def fw_76 (i : Fin 16) : Nat := fw_76_list.getD i.1 0
def fq_76_nat_list : List Nat := read_need
def fq_76 (i : Fin 16) : Bool := (fq_76_nat_list.getD i.1 0) != 0
theorem j_76_force_checked : ObeliskDictionary.evalForce fw_76 0 fq_76 = (ObeliskDictionary.ForceVal.forcedFalse 0) := by decide

def fw_77_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u21)
def fw_77 (i : Fin 16) : Nat := fw_77_list.getD i.1 0
def fq_77_nat_list : List Nat := read_need
def fq_77 (i : Fin 16) : Bool := (fq_77_nat_list.getD i.1 0) != 0
theorem j_77_force_checked : ObeliskDictionary.evalForce fw_77 1 fq_77 = (ObeliskDictionary.ForceVal.forcedFalse 1) := by decide

def r_78_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u22] 16)
def r_78 (i : Fin 16) : Nat := r_78_list.getD i.1 0
def q_78_list : List Nat := read_need
def q_78 (i : Fin 16) : Nat := q_78_list.getD i.1 0
theorem j_78_covers_refuted : ¬ ObeliskUnified.Covers r_78 q_78 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_78 q_78).mpr h)

def fw_79_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u22] 16)
def fw_79 (i : Fin 16) : Nat := fw_79_list.getD i.1 0
def fq_79_nat_list : List Nat := read_need
def fq_79 (i : Fin 16) : Bool := (fq_79_nat_list.getD i.1 0) != 0
theorem j_79_force_checked : ObeliskDictionary.evalForce fw_79 0 fq_79 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_80_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u22)
def fw_80 (i : Fin 16) : Nat := fw_80_list.getD i.1 0
def fq_80_nat_list : List Nat := read_need
def fq_80 (i : Fin 16) : Bool := (fq_80_nat_list.getD i.1 0) != 0
theorem j_80_force_checked : ObeliskDictionary.evalForce fw_80 1 fq_80 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_81_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u23] 16)
def r_81 (i : Fin 16) : Nat := r_81_list.getD i.1 0
def q_81_list : List Nat := read_need
def q_81 (i : Fin 16) : Nat := q_81_list.getD i.1 0
theorem j_81_covers_refuted : ¬ ObeliskUnified.Covers r_81 q_81 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_81 q_81).mpr h)

def fw_82_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u23] 16)
def fw_82 (i : Fin 16) : Nat := fw_82_list.getD i.1 0
def fq_82_nat_list : List Nat := read_need
def fq_82 (i : Fin 16) : Bool := (fq_82_nat_list.getD i.1 0) != 0
theorem j_82_force_checked : ObeliskDictionary.evalForce fw_82 0 fq_82 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_83_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u23)
def fw_83 (i : Fin 16) : Nat := fw_83_list.getD i.1 0
def fq_83_nat_list : List Nat := read_need
def fq_83 (i : Fin 16) : Bool := (fq_83_nat_list.getD i.1 0) != 0
theorem j_83_force_checked : ObeliskDictionary.evalForce fw_83 1 fq_83 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_84_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u24] 16)
def r_84 (i : Fin 16) : Nat := r_84_list.getD i.1 0
def q_84_list : List Nat := read_need
def q_84 (i : Fin 16) : Nat := q_84_list.getD i.1 0
theorem j_84_covers_refuted : ¬ ObeliskUnified.Covers r_84 q_84 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨13, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_84 q_84).mpr h)

def fw_85_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u24] 16)
def fw_85 (i : Fin 16) : Nat := fw_85_list.getD i.1 0
def fq_85_nat_list : List Nat := read_need
def fq_85 (i : Fin 16) : Bool := (fq_85_nat_list.getD i.1 0) != 0
theorem j_85_force_checked : ObeliskDictionary.evalForce fw_85 0 fq_85 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_86_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u24)
def fw_86 (i : Fin 16) : Nat := fw_86_list.getD i.1 0
def fq_86_nat_list : List Nat := read_need
def fq_86 (i : Fin 16) : Bool := (fq_86_nat_list.getD i.1 0) != 0
theorem j_86_force_checked : ObeliskDictionary.evalForce fw_86 1 fq_86 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_87_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u25] 16)
def r_87 (i : Fin 16) : Nat := r_87_list.getD i.1 0
def q_87_list : List Nat := read_need
def q_87 (i : Fin 16) : Nat := q_87_list.getD i.1 0
theorem j_87_covers_refuted : ¬ ObeliskUnified.Covers r_87 q_87 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_87 q_87).mpr h)

def fw_88_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u25] 16)
def fw_88 (i : Fin 16) : Nat := fw_88_list.getD i.1 0
def fq_88_nat_list : List Nat := read_need
def fq_88 (i : Fin 16) : Bool := (fq_88_nat_list.getD i.1 0) != 0
theorem j_88_force_checked : ObeliskDictionary.evalForce fw_88 0 fq_88 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_89_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u25)
def fw_89 (i : Fin 16) : Nat := fw_89_list.getD i.1 0
def fq_89_nat_list : List Nat := read_need
def fq_89 (i : Fin 16) : Bool := (fq_89_nat_list.getD i.1 0) != 0
theorem j_89_force_checked : ObeliskDictionary.evalForce fw_89 1 fq_89 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_90_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u26] 16)
def r_90 (i : Fin 16) : Nat := r_90_list.getD i.1 0
def q_90_list : List Nat := read_need
def q_90 (i : Fin 16) : Nat := q_90_list.getD i.1 0
theorem j_90_covers_refuted : ¬ ObeliskUnified.Covers r_90 q_90 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_90 q_90).mpr h)

def fw_91_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u26] 16)
def fw_91 (i : Fin 16) : Nat := fw_91_list.getD i.1 0
def fq_91_nat_list : List Nat := read_need
def fq_91 (i : Fin 16) : Bool := (fq_91_nat_list.getD i.1 0) != 0
theorem j_91_force_checked : ObeliskDictionary.evalForce fw_91 0 fq_91 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_92_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u26)
def fw_92 (i : Fin 16) : Nat := fw_92_list.getD i.1 0
def fq_92_nat_list : List Nat := read_need
def fq_92 (i : Fin 16) : Bool := (fq_92_nat_list.getD i.1 0) != 0
theorem j_92_force_checked : ObeliskDictionary.evalForce fw_92 1 fq_92 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_93_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u2, read_u27] 16)
def r_93 (i : Fin 16) : Nat := r_93_list.getD i.1 0
def q_93_list : List Nat := read_need
def q_93 (i : Fin 16) : Nat := q_93_list.getD i.1 0
theorem j_93_covers_refuted : ¬ ObeliskUnified.Covers r_93 q_93 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_93 q_93).mpr h)

def fw_94_list : List Nat := (ObeliskDictionary.packJointReadings [read_u2, read_u27] 16)
def fw_94 (i : Fin 16) : Nat := fw_94_list.getD i.1 0
def fq_94_nat_list : List Nat := read_need
def fq_94 (i : Fin 16) : Bool := (fq_94_nat_list.getD i.1 0) != 0
theorem j_94_force_checked : ObeliskDictionary.evalForce fw_94 0 fq_94 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_95_list : List Nat := (ObeliskDictionary.changeNatLists read_u2 read_u27)
def fw_95 (i : Fin 16) : Nat := fw_95_list.getD i.1 0
def fq_95_nat_list : List Nat := read_need
def fq_95 (i : Fin 16) : Bool := (fq_95_nat_list.getD i.1 0) != 0
theorem j_95_force_checked : ObeliskDictionary.evalForce fw_95 1 fq_95 = (ObeliskDictionary.ForceVal.free 6 4) := by decide

def r_96_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u30] 16)
def r_96 (i : Fin 16) : Nat := r_96_list.getD i.1 0
def q_96_list : List Nat := read_need
def q_96 (i : Fin 16) : Nat := q_96_list.getD i.1 0
theorem j_96_covers_refuted : ¬ ObeliskUnified.Covers r_96 q_96 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_96 q_96).mpr h)

def fw_97_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u30] 16)
def fw_97 (i : Fin 16) : Nat := fw_97_list.getD i.1 0
def fq_97_nat_list : List Nat := read_need
def fq_97 (i : Fin 16) : Bool := (fq_97_nat_list.getD i.1 0) != 0
theorem j_97_force_checked : ObeliskDictionary.evalForce fw_97 0 fq_97 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_98_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u30)
def fw_98 (i : Fin 16) : Nat := fw_98_list.getD i.1 0
def fq_98_nat_list : List Nat := read_need
def fq_98 (i : Fin 16) : Bool := (fq_98_nat_list.getD i.1 0) != 0
theorem j_98_force_checked : ObeliskDictionary.evalForce fw_98 1 fq_98 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_99_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u31] 16)
def r_99 (i : Fin 16) : Nat := r_99_list.getD i.1 0
def q_99_list : List Nat := read_need
def q_99 (i : Fin 16) : Nat := q_99_list.getD i.1 0
theorem j_99_covers_refuted : ¬ ObeliskUnified.Covers r_99 q_99 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_99 q_99).mpr h)

def fw_100_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u31] 16)
def fw_100 (i : Fin 16) : Nat := fw_100_list.getD i.1 0
def fq_100_nat_list : List Nat := read_need
def fq_100 (i : Fin 16) : Bool := (fq_100_nat_list.getD i.1 0) != 0
theorem j_100_force_checked : ObeliskDictionary.evalForce fw_100 0 fq_100 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_101_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u31)
def fw_101 (i : Fin 16) : Nat := fw_101_list.getD i.1 0
def fq_101_nat_list : List Nat := read_need
def fq_101 (i : Fin 16) : Bool := (fq_101_nat_list.getD i.1 0) != 0
theorem j_101_force_checked : ObeliskDictionary.evalForce fw_101 1 fq_101 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_102_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u32] 16)
def r_102 (i : Fin 16) : Nat := r_102_list.getD i.1 0
def q_102_list : List Nat := read_need
def q_102 (i : Fin 16) : Nat := q_102_list.getD i.1 0
theorem j_102_covers_refuted : ¬ ObeliskUnified.Covers r_102 q_102 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_102 q_102).mpr h)

def fw_103_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u32] 16)
def fw_103 (i : Fin 16) : Nat := fw_103_list.getD i.1 0
def fq_103_nat_list : List Nat := read_need
def fq_103 (i : Fin 16) : Bool := (fq_103_nat_list.getD i.1 0) != 0
theorem j_103_force_checked : ObeliskDictionary.evalForce fw_103 0 fq_103 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_104_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u32)
def fw_104 (i : Fin 16) : Nat := fw_104_list.getD i.1 0
def fq_104_nat_list : List Nat := read_need
def fq_104 (i : Fin 16) : Bool := (fq_104_nat_list.getD i.1 0) != 0
theorem j_104_force_checked : ObeliskDictionary.evalForce fw_104 1 fq_104 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_105_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u33] 16)
def r_105 (i : Fin 16) : Nat := r_105_list.getD i.1 0
def q_105_list : List Nat := read_need
def q_105 (i : Fin 16) : Nat := q_105_list.getD i.1 0
theorem j_105_covers_refuted : ¬ ObeliskUnified.Covers r_105 q_105 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_105 q_105).mpr h)

def fw_106_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u33] 16)
def fw_106 (i : Fin 16) : Nat := fw_106_list.getD i.1 0
def fq_106_nat_list : List Nat := read_need
def fq_106 (i : Fin 16) : Bool := (fq_106_nat_list.getD i.1 0) != 0
theorem j_106_force_checked : ObeliskDictionary.evalForce fw_106 0 fq_106 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_107_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u33)
def fw_107 (i : Fin 16) : Nat := fw_107_list.getD i.1 0
def fq_107_nat_list : List Nat := read_need
def fq_107 (i : Fin 16) : Bool := (fq_107_nat_list.getD i.1 0) != 0
theorem j_107_force_checked : ObeliskDictionary.evalForce fw_107 1 fq_107 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_108_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u34] 16)
def r_108 (i : Fin 16) : Nat := r_108_list.getD i.1 0
def q_108_list : List Nat := read_need
def q_108 (i : Fin 16) : Nat := q_108_list.getD i.1 0
theorem j_108_covers_refuted : ¬ ObeliskUnified.Covers r_108 q_108 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_108 q_108).mpr h)

def fw_109_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u34] 16)
def fw_109 (i : Fin 16) : Nat := fw_109_list.getD i.1 0
def fq_109_nat_list : List Nat := read_need
def fq_109 (i : Fin 16) : Bool := (fq_109_nat_list.getD i.1 0) != 0
theorem j_109_force_checked : ObeliskDictionary.evalForce fw_109 0 fq_109 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_110_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u34)
def fw_110 (i : Fin 16) : Nat := fw_110_list.getD i.1 0
def fq_110_nat_list : List Nat := read_need
def fq_110 (i : Fin 16) : Bool := (fq_110_nat_list.getD i.1 0) != 0
theorem j_110_force_checked : ObeliskDictionary.evalForce fw_110 1 fq_110 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_111_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u35] 16)
def r_111 (i : Fin 16) : Nat := r_111_list.getD i.1 0
def q_111_list : List Nat := read_need
def q_111 (i : Fin 16) : Nat := q_111_list.getD i.1 0
theorem j_111_covers_refuted : ¬ ObeliskUnified.Covers r_111 q_111 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_111 q_111).mpr h)

def fw_112_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u35] 16)
def fw_112 (i : Fin 16) : Nat := fw_112_list.getD i.1 0
def fq_112_nat_list : List Nat := read_need
def fq_112 (i : Fin 16) : Bool := (fq_112_nat_list.getD i.1 0) != 0
theorem j_112_force_checked : ObeliskDictionary.evalForce fw_112 0 fq_112 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_113_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u35)
def fw_113 (i : Fin 16) : Nat := fw_113_list.getD i.1 0
def fq_113_nat_list : List Nat := read_need
def fq_113 (i : Fin 16) : Bool := (fq_113_nat_list.getD i.1 0) != 0
theorem j_113_force_checked : ObeliskDictionary.evalForce fw_113 1 fq_113 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_114_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u36] 16)
def r_114 (i : Fin 16) : Nat := r_114_list.getD i.1 0
def q_114_list : List Nat := read_need
def q_114 (i : Fin 16) : Nat := q_114_list.getD i.1 0
theorem j_114_covers_refuted : ¬ ObeliskUnified.Covers r_114 q_114 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_114 q_114).mpr h)

def fw_115_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u36] 16)
def fw_115 (i : Fin 16) : Nat := fw_115_list.getD i.1 0
def fq_115_nat_list : List Nat := read_need
def fq_115 (i : Fin 16) : Bool := (fq_115_nat_list.getD i.1 0) != 0
theorem j_115_force_checked : ObeliskDictionary.evalForce fw_115 0 fq_115 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_116_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u36)
def fw_116 (i : Fin 16) : Nat := fw_116_list.getD i.1 0
def fq_116_nat_list : List Nat := read_need
def fq_116 (i : Fin 16) : Bool := (fq_116_nat_list.getD i.1 0) != 0
theorem j_116_force_checked : ObeliskDictionary.evalForce fw_116 1 fq_116 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_117_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u3, read_u37] 16)
def r_117 (i : Fin 16) : Nat := r_117_list.getD i.1 0
def q_117_list : List Nat := read_need
def q_117 (i : Fin 16) : Nat := q_117_list.getD i.1 0
theorem j_117_covers_refuted : ¬ ObeliskUnified.Covers r_117 q_117 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_117 q_117).mpr h)

def fw_118_list : List Nat := (ObeliskDictionary.packJointReadings [read_u3, read_u37] 16)
def fw_118 (i : Fin 16) : Nat := fw_118_list.getD i.1 0
def fq_118_nat_list : List Nat := read_need
def fq_118 (i : Fin 16) : Bool := (fq_118_nat_list.getD i.1 0) != 0
theorem j_118_force_checked : ObeliskDictionary.evalForce fw_118 0 fq_118 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_119_list : List Nat := (ObeliskDictionary.changeNatLists read_u3 read_u37)
def fw_119 (i : Fin 16) : Nat := fw_119_list.getD i.1 0
def fq_119_nat_list : List Nat := read_need
def fq_119 (i : Fin 16) : Bool := (fq_119_nat_list.getD i.1 0) != 0
theorem j_119_force_checked : ObeliskDictionary.evalForce fw_119 1 fq_119 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_120_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u40] 16)
def r_120 (i : Fin 16) : Nat := r_120_list.getD i.1 0
def q_120_list : List Nat := read_need
def q_120 (i : Fin 16) : Nat := q_120_list.getD i.1 0
theorem j_120_covers_refuted : ¬ ObeliskUnified.Covers r_120 q_120 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_120 q_120).mpr h)

def fw_121_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u40] 16)
def fw_121 (i : Fin 16) : Nat := fw_121_list.getD i.1 0
def fq_121_nat_list : List Nat := read_need
def fq_121 (i : Fin 16) : Bool := (fq_121_nat_list.getD i.1 0) != 0
theorem j_121_force_checked : ObeliskDictionary.evalForce fw_121 0 fq_121 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_122_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u40)
def fw_122 (i : Fin 16) : Nat := fw_122_list.getD i.1 0
def fq_122_nat_list : List Nat := read_need
def fq_122 (i : Fin 16) : Bool := (fq_122_nat_list.getD i.1 0) != 0
theorem j_122_force_checked : ObeliskDictionary.evalForce fw_122 1 fq_122 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_123_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u41] 16)
def r_123 (i : Fin 16) : Nat := r_123_list.getD i.1 0
def q_123_list : List Nat := read_need
def q_123 (i : Fin 16) : Nat := q_123_list.getD i.1 0
theorem j_123_covers_refuted : ¬ ObeliskUnified.Covers r_123 q_123 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_123 q_123).mpr h)

def fw_124_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u41] 16)
def fw_124 (i : Fin 16) : Nat := fw_124_list.getD i.1 0
def fq_124_nat_list : List Nat := read_need
def fq_124 (i : Fin 16) : Bool := (fq_124_nat_list.getD i.1 0) != 0
theorem j_124_force_checked : ObeliskDictionary.evalForce fw_124 0 fq_124 = (ObeliskDictionary.ForceVal.free 0 4) := by decide

def fw_125_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u41)
def fw_125 (i : Fin 16) : Nat := fw_125_list.getD i.1 0
def fq_125_nat_list : List Nat := read_need
def fq_125 (i : Fin 16) : Bool := (fq_125_nat_list.getD i.1 0) != 0
theorem j_125_force_checked : ObeliskDictionary.evalForce fw_125 1 fq_125 = (ObeliskDictionary.ForceVal.free 1 5) := by decide

def r_126_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u42] 16)
def r_126 (i : Fin 16) : Nat := r_126_list.getD i.1 0
def q_126_list : List Nat := read_need
def q_126 (i : Fin 16) : Nat := q_126_list.getD i.1 0
theorem j_126_covers_refuted : ¬ ObeliskUnified.Covers r_126 q_126 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨13, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_126 q_126).mpr h)

def fw_127_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u42] 16)
def fw_127 (i : Fin 16) : Nat := fw_127_list.getD i.1 0
def fq_127_nat_list : List Nat := read_need
def fq_127 (i : Fin 16) : Bool := (fq_127_nat_list.getD i.1 0) != 0
theorem j_127_force_checked : ObeliskDictionary.evalForce fw_127 0 fq_127 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_128_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u42)
def fw_128 (i : Fin 16) : Nat := fw_128_list.getD i.1 0
def fq_128_nat_list : List Nat := read_need
def fq_128 (i : Fin 16) : Bool := (fq_128_nat_list.getD i.1 0) != 0
theorem j_128_force_checked : ObeliskDictionary.evalForce fw_128 1 fq_128 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_129_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u43] 16)
def r_129 (i : Fin 16) : Nat := r_129_list.getD i.1 0
def q_129_list : List Nat := read_need
def q_129 (i : Fin 16) : Nat := q_129_list.getD i.1 0
theorem j_129_covers_refuted : ¬ ObeliskUnified.Covers r_129 q_129 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_129 q_129).mpr h)

def fw_130_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u43] 16)
def fw_130 (i : Fin 16) : Nat := fw_130_list.getD i.1 0
def fq_130_nat_list : List Nat := read_need
def fq_130 (i : Fin 16) : Bool := (fq_130_nat_list.getD i.1 0) != 0
theorem j_130_force_checked : ObeliskDictionary.evalForce fw_130 0 fq_130 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_131_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u43)
def fw_131 (i : Fin 16) : Nat := fw_131_list.getD i.1 0
def fq_131_nat_list : List Nat := read_need
def fq_131 (i : Fin 16) : Bool := (fq_131_nat_list.getD i.1 0) != 0
theorem j_131_force_checked : ObeliskDictionary.evalForce fw_131 1 fq_131 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_132_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u44] 16)
def r_132 (i : Fin 16) : Nat := r_132_list.getD i.1 0
def q_132_list : List Nat := read_need
def q_132 (i : Fin 16) : Nat := q_132_list.getD i.1 0
theorem j_132_covers_refuted : ¬ ObeliskUnified.Covers r_132 q_132 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_132 q_132).mpr h)

def fw_133_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u44] 16)
def fw_133 (i : Fin 16) : Nat := fw_133_list.getD i.1 0
def fq_133_nat_list : List Nat := read_need
def fq_133 (i : Fin 16) : Bool := (fq_133_nat_list.getD i.1 0) != 0
theorem j_133_force_checked : ObeliskDictionary.evalForce fw_133 0 fq_133 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_134_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u44)
def fw_134 (i : Fin 16) : Nat := fw_134_list.getD i.1 0
def fq_134_nat_list : List Nat := read_need
def fq_134 (i : Fin 16) : Bool := (fq_134_nat_list.getD i.1 0) != 0
theorem j_134_force_checked : ObeliskDictionary.evalForce fw_134 1 fq_134 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_135_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u45] 16)
def r_135 (i : Fin 16) : Nat := r_135_list.getD i.1 0
def q_135_list : List Nat := read_need
def q_135 (i : Fin 16) : Nat := q_135_list.getD i.1 0
theorem j_135_covers_refuted : ¬ ObeliskUnified.Covers r_135 q_135 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_135 q_135).mpr h)

def fw_136_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u45] 16)
def fw_136 (i : Fin 16) : Nat := fw_136_list.getD i.1 0
def fq_136_nat_list : List Nat := read_need
def fq_136 (i : Fin 16) : Bool := (fq_136_nat_list.getD i.1 0) != 0
theorem j_136_force_checked : ObeliskDictionary.evalForce fw_136 0 fq_136 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_137_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u45)
def fw_137 (i : Fin 16) : Nat := fw_137_list.getD i.1 0
def fq_137_nat_list : List Nat := read_need
def fq_137 (i : Fin 16) : Bool := (fq_137_nat_list.getD i.1 0) != 0
theorem j_137_force_checked : ObeliskDictionary.evalForce fw_137 1 fq_137 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_138_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u46] 16)
def r_138 (i : Fin 16) : Nat := r_138_list.getD i.1 0
def q_138_list : List Nat := read_need
def q_138 (i : Fin 16) : Nat := q_138_list.getD i.1 0
theorem j_138_covers_refuted : ¬ ObeliskUnified.Covers r_138 q_138 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_138 q_138).mpr h)

def fw_139_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u46] 16)
def fw_139 (i : Fin 16) : Nat := fw_139_list.getD i.1 0
def fq_139_nat_list : List Nat := read_need
def fq_139 (i : Fin 16) : Bool := (fq_139_nat_list.getD i.1 0) != 0
theorem j_139_force_checked : ObeliskDictionary.evalForce fw_139 0 fq_139 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_140_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u46)
def fw_140 (i : Fin 16) : Nat := fw_140_list.getD i.1 0
def fq_140_nat_list : List Nat := read_need
def fq_140 (i : Fin 16) : Bool := (fq_140_nat_list.getD i.1 0) != 0
theorem j_140_force_checked : ObeliskDictionary.evalForce fw_140 1 fq_140 = (ObeliskDictionary.ForceVal.free 1 3) := by decide

def r_141_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u4, read_u47] 16)
def r_141 (i : Fin 16) : Nat := r_141_list.getD i.1 0
def q_141_list : List Nat := read_need
def q_141 (i : Fin 16) : Nat := q_141_list.getD i.1 0
theorem j_141_covers_proved : ObeliskUnified.Covers r_141 q_141 := (fibre_iff r_141 q_141).mp (checkFibre_sound rfl)

def fw_142_list : List Nat := (ObeliskDictionary.packJointReadings [read_u4, read_u47] 16)
def fw_142 (i : Fin 16) : Nat := fw_142_list.getD i.1 0
def fq_142_nat_list : List Nat := read_need
def fq_142 (i : Fin 16) : Bool := (fq_142_nat_list.getD i.1 0) != 0
theorem j_142_force_checked : ObeliskDictionary.evalForce fw_142 0 fq_142 = (ObeliskDictionary.ForceVal.free 0 2) := by decide

def fw_143_list : List Nat := (ObeliskDictionary.changeNatLists read_u4 read_u47)
def fw_143 (i : Fin 16) : Nat := fw_143_list.getD i.1 0
def fq_143_nat_list : List Nat := read_need
def fq_143 (i : Fin 16) : Bool := (fq_143_nat_list.getD i.1 0) != 0
theorem j_143_force_checked : ObeliskDictionary.evalForce fw_143 1 fq_143 = (ObeliskDictionary.ForceVal.free 8 10) := by decide

def r_144_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u50] 16)
def r_144 (i : Fin 16) : Nat := r_144_list.getD i.1 0
def q_144_list : List Nat := read_need
def q_144 (i : Fin 16) : Nat := q_144_list.getD i.1 0
theorem j_144_covers_refuted : ¬ ObeliskUnified.Covers r_144 q_144 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_144 q_144).mpr h)

def fw_145_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u50] 16)
def fw_145 (i : Fin 16) : Nat := fw_145_list.getD i.1 0
def fq_145_nat_list : List Nat := read_need
def fq_145 (i : Fin 16) : Bool := (fq_145_nat_list.getD i.1 0) != 0
theorem j_145_force_checked : ObeliskDictionary.evalForce fw_145 0 fq_145 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_146_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u50)
def fw_146 (i : Fin 16) : Nat := fw_146_list.getD i.1 0
def fq_146_nat_list : List Nat := read_need
def fq_146 (i : Fin 16) : Bool := (fq_146_nat_list.getD i.1 0) != 0
theorem j_146_force_checked : ObeliskDictionary.evalForce fw_146 1 fq_146 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_147_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u51] 16)
def r_147 (i : Fin 16) : Nat := r_147_list.getD i.1 0
def q_147_list : List Nat := read_need
def q_147 (i : Fin 16) : Nat := q_147_list.getD i.1 0
theorem j_147_covers_refuted : ¬ ObeliskUnified.Covers r_147 q_147 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_147 q_147).mpr h)

def fw_148_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u51] 16)
def fw_148 (i : Fin 16) : Nat := fw_148_list.getD i.1 0
def fq_148_nat_list : List Nat := read_need
def fq_148 (i : Fin 16) : Bool := (fq_148_nat_list.getD i.1 0) != 0
theorem j_148_force_checked : ObeliskDictionary.evalForce fw_148 0 fq_148 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_149_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u51)
def fw_149 (i : Fin 16) : Nat := fw_149_list.getD i.1 0
def fq_149_nat_list : List Nat := read_need
def fq_149 (i : Fin 16) : Bool := (fq_149_nat_list.getD i.1 0) != 0
theorem j_149_force_checked : ObeliskDictionary.evalForce fw_149 1 fq_149 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_150_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u52] 16)
def r_150 (i : Fin 16) : Nat := r_150_list.getD i.1 0
def q_150_list : List Nat := read_need
def q_150 (i : Fin 16) : Nat := q_150_list.getD i.1 0
theorem j_150_covers_refuted : ¬ ObeliskUnified.Covers r_150 q_150 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_150 q_150).mpr h)

def fw_151_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u52] 16)
def fw_151 (i : Fin 16) : Nat := fw_151_list.getD i.1 0
def fq_151_nat_list : List Nat := read_need
def fq_151 (i : Fin 16) : Bool := (fq_151_nat_list.getD i.1 0) != 0
theorem j_151_force_checked : ObeliskDictionary.evalForce fw_151 0 fq_151 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_152_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u52)
def fw_152 (i : Fin 16) : Nat := fw_152_list.getD i.1 0
def fq_152_nat_list : List Nat := read_need
def fq_152 (i : Fin 16) : Bool := (fq_152_nat_list.getD i.1 0) != 0
theorem j_152_force_checked : ObeliskDictionary.evalForce fw_152 1 fq_152 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_153_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u53] 16)
def r_153 (i : Fin 16) : Nat := r_153_list.getD i.1 0
def q_153_list : List Nat := read_need
def q_153 (i : Fin 16) : Nat := q_153_list.getD i.1 0
theorem j_153_covers_refuted : ¬ ObeliskUnified.Covers r_153 q_153 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_153 q_153).mpr h)

def fw_154_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u53] 16)
def fw_154 (i : Fin 16) : Nat := fw_154_list.getD i.1 0
def fq_154_nat_list : List Nat := read_need
def fq_154 (i : Fin 16) : Bool := (fq_154_nat_list.getD i.1 0) != 0
theorem j_154_force_checked : ObeliskDictionary.evalForce fw_154 0 fq_154 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_155_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u53)
def fw_155 (i : Fin 16) : Nat := fw_155_list.getD i.1 0
def fq_155_nat_list : List Nat := read_need
def fq_155 (i : Fin 16) : Bool := (fq_155_nat_list.getD i.1 0) != 0
theorem j_155_force_checked : ObeliskDictionary.evalForce fw_155 1 fq_155 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_156_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u54] 16)
def r_156 (i : Fin 16) : Nat := r_156_list.getD i.1 0
def q_156_list : List Nat := read_need
def q_156 (i : Fin 16) : Nat := q_156_list.getD i.1 0
theorem j_156_covers_refuted : ¬ ObeliskUnified.Covers r_156 q_156 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_156 q_156).mpr h)

def fw_157_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u54] 16)
def fw_157 (i : Fin 16) : Nat := fw_157_list.getD i.1 0
def fq_157_nat_list : List Nat := read_need
def fq_157 (i : Fin 16) : Bool := (fq_157_nat_list.getD i.1 0) != 0
theorem j_157_force_checked : ObeliskDictionary.evalForce fw_157 0 fq_157 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_158_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u54)
def fw_158 (i : Fin 16) : Nat := fw_158_list.getD i.1 0
def fq_158_nat_list : List Nat := read_need
def fq_158 (i : Fin 16) : Bool := (fq_158_nat_list.getD i.1 0) != 0
theorem j_158_force_checked : ObeliskDictionary.evalForce fw_158 1 fq_158 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_159_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u55] 16)
def r_159 (i : Fin 16) : Nat := r_159_list.getD i.1 0
def q_159_list : List Nat := read_need
def q_159 (i : Fin 16) : Nat := q_159_list.getD i.1 0
theorem j_159_covers_refuted : ¬ ObeliskUnified.Covers r_159 q_159 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_159 q_159).mpr h)

def fw_160_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u55] 16)
def fw_160 (i : Fin 16) : Nat := fw_160_list.getD i.1 0
def fq_160_nat_list : List Nat := read_need
def fq_160 (i : Fin 16) : Bool := (fq_160_nat_list.getD i.1 0) != 0
theorem j_160_force_checked : ObeliskDictionary.evalForce fw_160 0 fq_160 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_161_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u55)
def fw_161 (i : Fin 16) : Nat := fw_161_list.getD i.1 0
def fq_161_nat_list : List Nat := read_need
def fq_161 (i : Fin 16) : Bool := (fq_161_nat_list.getD i.1 0) != 0
theorem j_161_force_checked : ObeliskDictionary.evalForce fw_161 1 fq_161 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_162_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u56] 16)
def r_162 (i : Fin 16) : Nat := r_162_list.getD i.1 0
def q_162_list : List Nat := read_need
def q_162 (i : Fin 16) : Nat := q_162_list.getD i.1 0
theorem j_162_covers_refuted : ¬ ObeliskUnified.Covers r_162 q_162 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_162 q_162).mpr h)

def fw_163_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u56] 16)
def fw_163 (i : Fin 16) : Nat := fw_163_list.getD i.1 0
def fq_163_nat_list : List Nat := read_need
def fq_163 (i : Fin 16) : Bool := (fq_163_nat_list.getD i.1 0) != 0
theorem j_163_force_checked : ObeliskDictionary.evalForce fw_163 0 fq_163 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_164_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u56)
def fw_164 (i : Fin 16) : Nat := fw_164_list.getD i.1 0
def fq_164_nat_list : List Nat := read_need
def fq_164 (i : Fin 16) : Bool := (fq_164_nat_list.getD i.1 0) != 0
theorem j_164_force_checked : ObeliskDictionary.evalForce fw_164 1 fq_164 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_165_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u5, read_u57] 16)
def r_165 (i : Fin 16) : Nat := r_165_list.getD i.1 0
def q_165_list : List Nat := read_need
def q_165 (i : Fin 16) : Nat := q_165_list.getD i.1 0
theorem j_165_covers_refuted : ¬ ObeliskUnified.Covers r_165 q_165 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_165 q_165).mpr h)

def fw_166_list : List Nat := (ObeliskDictionary.packJointReadings [read_u5, read_u57] 16)
def fw_166 (i : Fin 16) : Nat := fw_166_list.getD i.1 0
def fq_166_nat_list : List Nat := read_need
def fq_166 (i : Fin 16) : Bool := (fq_166_nat_list.getD i.1 0) != 0
theorem j_166_force_checked : ObeliskDictionary.evalForce fw_166 0 fq_166 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_167_list : List Nat := (ObeliskDictionary.changeNatLists read_u5 read_u57)
def fw_167 (i : Fin 16) : Nat := fw_167_list.getD i.1 0
def fq_167_nat_list : List Nat := read_need
def fq_167 (i : Fin 16) : Bool := (fq_167_nat_list.getD i.1 0) != 0
theorem j_167_force_checked : ObeliskDictionary.evalForce fw_167 1 fq_167 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_168_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u60] 16)
def r_168 (i : Fin 16) : Nat := r_168_list.getD i.1 0
def q_168_list : List Nat := read_need
def q_168 (i : Fin 16) : Nat := q_168_list.getD i.1 0
theorem j_168_covers_refuted : ¬ ObeliskUnified.Covers r_168 q_168 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_168 q_168).mpr h)

def fw_169_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u60] 16)
def fw_169 (i : Fin 16) : Nat := fw_169_list.getD i.1 0
def fq_169_nat_list : List Nat := read_need
def fq_169 (i : Fin 16) : Bool := (fq_169_nat_list.getD i.1 0) != 0
theorem j_169_force_checked : ObeliskDictionary.evalForce fw_169 0 fq_169 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_170_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u60)
def fw_170 (i : Fin 16) : Nat := fw_170_list.getD i.1 0
def fq_170_nat_list : List Nat := read_need
def fq_170 (i : Fin 16) : Bool := (fq_170_nat_list.getD i.1 0) != 0
theorem j_170_force_checked : ObeliskDictionary.evalForce fw_170 1 fq_170 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_171_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u61] 16)
def r_171 (i : Fin 16) : Nat := r_171_list.getD i.1 0
def q_171_list : List Nat := read_need
def q_171 (i : Fin 16) : Nat := q_171_list.getD i.1 0
theorem j_171_covers_refuted : ¬ ObeliskUnified.Covers r_171 q_171 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_171 q_171).mpr h)

def fw_172_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u61] 16)
def fw_172 (i : Fin 16) : Nat := fw_172_list.getD i.1 0
def fq_172_nat_list : List Nat := read_need
def fq_172 (i : Fin 16) : Bool := (fq_172_nat_list.getD i.1 0) != 0
theorem j_172_force_checked : ObeliskDictionary.evalForce fw_172 0 fq_172 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_173_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u61)
def fw_173 (i : Fin 16) : Nat := fw_173_list.getD i.1 0
def fq_173_nat_list : List Nat := read_need
def fq_173 (i : Fin 16) : Bool := (fq_173_nat_list.getD i.1 0) != 0
theorem j_173_force_checked : ObeliskDictionary.evalForce fw_173 1 fq_173 = (ObeliskDictionary.ForceVal.free 9 2) := by decide

def r_174_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u62] 16)
def r_174 (i : Fin 16) : Nat := r_174_list.getD i.1 0
def q_174_list : List Nat := read_need
def q_174 (i : Fin 16) : Nat := q_174_list.getD i.1 0
theorem j_174_covers_refuted : ¬ ObeliskUnified.Covers r_174 q_174 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨11, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_174 q_174).mpr h)

def fw_175_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u62] 16)
def fw_175 (i : Fin 16) : Nat := fw_175_list.getD i.1 0
def fq_175_nat_list : List Nat := read_need
def fq_175 (i : Fin 16) : Bool := (fq_175_nat_list.getD i.1 0) != 0
theorem j_175_force_checked : ObeliskDictionary.evalForce fw_175 0 fq_175 = (ObeliskDictionary.ForceVal.free 0 11) := by decide

def fw_176_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u62)
def fw_176 (i : Fin 16) : Nat := fw_176_list.getD i.1 0
def fq_176_nat_list : List Nat := read_need
def fq_176 (i : Fin 16) : Bool := (fq_176_nat_list.getD i.1 0) != 0
theorem j_176_force_checked : ObeliskDictionary.evalForce fw_176 1 fq_176 = (ObeliskDictionary.ForceVal.free 8 3) := by decide

def r_177_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u63] 16)
def r_177 (i : Fin 16) : Nat := r_177_list.getD i.1 0
def q_177_list : List Nat := read_need
def q_177 (i : Fin 16) : Nat := q_177_list.getD i.1 0
theorem j_177_covers_refuted : ¬ ObeliskUnified.Covers r_177 q_177 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_177 q_177).mpr h)

def fw_178_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u63] 16)
def fw_178 (i : Fin 16) : Nat := fw_178_list.getD i.1 0
def fq_178_nat_list : List Nat := read_need
def fq_178 (i : Fin 16) : Bool := (fq_178_nat_list.getD i.1 0) != 0
theorem j_178_force_checked : ObeliskDictionary.evalForce fw_178 0 fq_178 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_179_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u63)
def fw_179 (i : Fin 16) : Nat := fw_179_list.getD i.1 0
def fq_179_nat_list : List Nat := read_need
def fq_179 (i : Fin 16) : Bool := (fq_179_nat_list.getD i.1 0) != 0
theorem j_179_force_checked : ObeliskDictionary.evalForce fw_179 1 fq_179 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_180_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u64] 16)
def r_180 (i : Fin 16) : Nat := r_180_list.getD i.1 0
def q_180_list : List Nat := read_need
def q_180 (i : Fin 16) : Nat := q_180_list.getD i.1 0
theorem j_180_covers_refuted : ¬ ObeliskUnified.Covers r_180 q_180 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_180 q_180).mpr h)

def fw_181_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u64] 16)
def fw_181 (i : Fin 16) : Nat := fw_181_list.getD i.1 0
def fq_181_nat_list : List Nat := read_need
def fq_181 (i : Fin 16) : Bool := (fq_181_nat_list.getD i.1 0) != 0
theorem j_181_force_checked : ObeliskDictionary.evalForce fw_181 0 fq_181 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_182_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u64)
def fw_182 (i : Fin 16) : Nat := fw_182_list.getD i.1 0
def fq_182_nat_list : List Nat := read_need
def fq_182 (i : Fin 16) : Bool := (fq_182_nat_list.getD i.1 0) != 0
theorem j_182_force_checked : ObeliskDictionary.evalForce fw_182 1 fq_182 = (ObeliskDictionary.ForceVal.free 9 3) := by decide

def r_183_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u65] 16)
def r_183 (i : Fin 16) : Nat := r_183_list.getD i.1 0
def q_183_list : List Nat := read_need
def q_183 (i : Fin 16) : Nat := q_183_list.getD i.1 0
theorem j_183_covers_refuted : ¬ ObeliskUnified.Covers r_183 q_183 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_183 q_183).mpr h)

def fw_184_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u65] 16)
def fw_184 (i : Fin 16) : Nat := fw_184_list.getD i.1 0
def fq_184_nat_list : List Nat := read_need
def fq_184 (i : Fin 16) : Bool := (fq_184_nat_list.getD i.1 0) != 0
theorem j_184_force_checked : ObeliskDictionary.evalForce fw_184 0 fq_184 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_185_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u65)
def fw_185 (i : Fin 16) : Nat := fw_185_list.getD i.1 0
def fq_185_nat_list : List Nat := read_need
def fq_185 (i : Fin 16) : Bool := (fq_185_nat_list.getD i.1 0) != 0
theorem j_185_force_checked : ObeliskDictionary.evalForce fw_185 1 fq_185 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_186_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u66] 16)
def r_186 (i : Fin 16) : Nat := r_186_list.getD i.1 0
def q_186_list : List Nat := read_need
def q_186 (i : Fin 16) : Nat := q_186_list.getD i.1 0
theorem j_186_covers_refuted : ¬ ObeliskUnified.Covers r_186 q_186 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_186 q_186).mpr h)

def fw_187_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u66] 16)
def fw_187 (i : Fin 16) : Nat := fw_187_list.getD i.1 0
def fq_187_nat_list : List Nat := read_need
def fq_187 (i : Fin 16) : Bool := (fq_187_nat_list.getD i.1 0) != 0
theorem j_187_force_checked : ObeliskDictionary.evalForce fw_187 0 fq_187 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_188_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u66)
def fw_188 (i : Fin 16) : Nat := fw_188_list.getD i.1 0
def fq_188_nat_list : List Nat := read_need
def fq_188 (i : Fin 16) : Bool := (fq_188_nat_list.getD i.1 0) != 0
theorem j_188_force_checked : ObeliskDictionary.evalForce fw_188 1 fq_188 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_189_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u6, read_u67] 16)
def r_189 (i : Fin 16) : Nat := r_189_list.getD i.1 0
def q_189_list : List Nat := read_need
def q_189 (i : Fin 16) : Nat := q_189_list.getD i.1 0
theorem j_189_covers_refuted : ¬ ObeliskUnified.Covers r_189 q_189 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_189 q_189).mpr h)

def fw_190_list : List Nat := (ObeliskDictionary.packJointReadings [read_u6, read_u67] 16)
def fw_190 (i : Fin 16) : Nat := fw_190_list.getD i.1 0
def fq_190_nat_list : List Nat := read_need
def fq_190 (i : Fin 16) : Bool := (fq_190_nat_list.getD i.1 0) != 0
theorem j_190_force_checked : ObeliskDictionary.evalForce fw_190 0 fq_190 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_191_list : List Nat := (ObeliskDictionary.changeNatLists read_u6 read_u67)
def fw_191 (i : Fin 16) : Nat := fw_191_list.getD i.1 0
def fq_191_nat_list : List Nat := read_need
def fq_191 (i : Fin 16) : Bool := (fq_191_nat_list.getD i.1 0) != 0
theorem j_191_force_checked : ObeliskDictionary.evalForce fw_191 1 fq_191 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

def r_192_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u70] 16)
def r_192 (i : Fin 16) : Nat := r_192_list.getD i.1 0
def q_192_list : List Nat := read_need
def q_192 (i : Fin 16) : Nat := q_192_list.getD i.1 0
theorem j_192_covers_refuted : ¬ ObeliskUnified.Covers r_192 q_192 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_192 q_192).mpr h)

def fw_193_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u70] 16)
def fw_193 (i : Fin 16) : Nat := fw_193_list.getD i.1 0
def fq_193_nat_list : List Nat := read_need
def fq_193 (i : Fin 16) : Bool := (fq_193_nat_list.getD i.1 0) != 0
theorem j_193_force_checked : ObeliskDictionary.evalForce fw_193 0 fq_193 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_194_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u70)
def fw_194 (i : Fin 16) : Nat := fw_194_list.getD i.1 0
def fq_194_nat_list : List Nat := read_need
def fq_194 (i : Fin 16) : Bool := (fq_194_nat_list.getD i.1 0) != 0
theorem j_194_force_checked : ObeliskDictionary.evalForce fw_194 1 fq_194 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_195_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u71] 16)
def r_195 (i : Fin 16) : Nat := r_195_list.getD i.1 0
def q_195_list : List Nat := read_need
def q_195 (i : Fin 16) : Nat := q_195_list.getD i.1 0
theorem j_195_covers_refuted : ¬ ObeliskUnified.Covers r_195 q_195 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨12, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_195 q_195).mpr h)

def fw_196_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u71] 16)
def fw_196 (i : Fin 16) : Nat := fw_196_list.getD i.1 0
def fq_196_nat_list : List Nat := read_need
def fq_196 (i : Fin 16) : Bool := (fq_196_nat_list.getD i.1 0) != 0
theorem j_196_force_checked : ObeliskDictionary.evalForce fw_196 0 fq_196 = (ObeliskDictionary.ForceVal.free 0 5) := by decide

def fw_197_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u71)
def fw_197 (i : Fin 16) : Nat := fw_197_list.getD i.1 0
def fq_197_nat_list : List Nat := read_need
def fq_197 (i : Fin 16) : Bool := (fq_197_nat_list.getD i.1 0) != 0
theorem j_197_force_checked : ObeliskDictionary.evalForce fw_197 1 fq_197 = (ObeliskDictionary.ForceVal.free 7 2) := by decide

def r_198_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u72] 16)
def r_198 (i : Fin 16) : Nat := r_198_list.getD i.1 0
def q_198_list : List Nat := read_need
def q_198 (i : Fin 16) : Nat := q_198_list.getD i.1 0
theorem j_198_covers_refuted : ¬ ObeliskUnified.Covers r_198 q_198 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_198 q_198).mpr h)

def fw_199_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u72] 16)
def fw_199 (i : Fin 16) : Nat := fw_199_list.getD i.1 0
def fq_199_nat_list : List Nat := read_need
def fq_199 (i : Fin 16) : Bool := (fq_199_nat_list.getD i.1 0) != 0
theorem j_199_force_checked : ObeliskDictionary.evalForce fw_199 0 fq_199 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_200_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u72)
def fw_200 (i : Fin 16) : Nat := fw_200_list.getD i.1 0
def fq_200_nat_list : List Nat := read_need
def fq_200 (i : Fin 16) : Bool := (fq_200_nat_list.getD i.1 0) != 0
theorem j_200_force_checked : ObeliskDictionary.evalForce fw_200 1 fq_200 = (ObeliskDictionary.ForceVal.free 7 4) := by decide

def r_201_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u73] 16)
def r_201 (i : Fin 16) : Nat := r_201_list.getD i.1 0
def q_201_list : List Nat := read_need
def q_201 (i : Fin 16) : Nat := q_201_list.getD i.1 0
theorem j_201_covers_refuted : ¬ ObeliskUnified.Covers r_201 q_201 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_201 q_201).mpr h)

def fw_202_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u73] 16)
def fw_202 (i : Fin 16) : Nat := fw_202_list.getD i.1 0
def fq_202_nat_list : List Nat := read_need
def fq_202 (i : Fin 16) : Bool := (fq_202_nat_list.getD i.1 0) != 0
theorem j_202_force_checked : ObeliskDictionary.evalForce fw_202 0 fq_202 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_203_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u73)
def fw_203 (i : Fin 16) : Nat := fw_203_list.getD i.1 0
def fq_203_nat_list : List Nat := read_need
def fq_203 (i : Fin 16) : Bool := (fq_203_nat_list.getD i.1 0) != 0
theorem j_203_force_checked : ObeliskDictionary.evalForce fw_203 1 fq_203 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_204_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u74] 16)
def r_204 (i : Fin 16) : Nat := r_204_list.getD i.1 0
def q_204_list : List Nat := read_need
def q_204 (i : Fin 16) : Nat := q_204_list.getD i.1 0
theorem j_204_covers_proved : ObeliskUnified.Covers r_204 q_204 := (fibre_iff r_204 q_204).mp (checkFibre_sound rfl)

def fw_205_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u74] 16)
def fw_205 (i : Fin 16) : Nat := fw_205_list.getD i.1 0
def fq_205_nat_list : List Nat := read_need
def fq_205 (i : Fin 16) : Bool := (fq_205_nat_list.getD i.1 0) != 0
theorem j_205_force_checked : ObeliskDictionary.evalForce fw_205 0 fq_205 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_206_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u74)
def fw_206 (i : Fin 16) : Nat := fw_206_list.getD i.1 0
def fq_206_nat_list : List Nat := read_need
def fq_206 (i : Fin 16) : Bool := (fq_206_nat_list.getD i.1 0) != 0
theorem j_206_force_checked : ObeliskDictionary.evalForce fw_206 1 fq_206 = (ObeliskDictionary.ForceVal.free 8 11) := by decide

def r_207_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u75] 16)
def r_207 (i : Fin 16) : Nat := r_207_list.getD i.1 0
def q_207_list : List Nat := read_need
def q_207 (i : Fin 16) : Nat := q_207_list.getD i.1 0
theorem j_207_covers_refuted : ¬ ObeliskUnified.Covers r_207 q_207 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_207 q_207).mpr h)

def fw_208_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u75] 16)
def fw_208 (i : Fin 16) : Nat := fw_208_list.getD i.1 0
def fq_208_nat_list : List Nat := read_need
def fq_208 (i : Fin 16) : Bool := (fq_208_nat_list.getD i.1 0) != 0
theorem j_208_force_checked : ObeliskDictionary.evalForce fw_208 0 fq_208 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_209_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u75)
def fw_209 (i : Fin 16) : Nat := fw_209_list.getD i.1 0
def fq_209_nat_list : List Nat := read_need
def fq_209 (i : Fin 16) : Bool := (fq_209_nat_list.getD i.1 0) != 0
theorem j_209_force_checked : ObeliskDictionary.evalForce fw_209 1 fq_209 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_210_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u76] 16)
def r_210 (i : Fin 16) : Nat := r_210_list.getD i.1 0
def q_210_list : List Nat := read_need
def q_210 (i : Fin 16) : Nat := q_210_list.getD i.1 0
theorem j_210_covers_refuted : ¬ ObeliskUnified.Covers r_210 q_210 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_210 q_210).mpr h)

def fw_211_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u76] 16)
def fw_211 (i : Fin 16) : Nat := fw_211_list.getD i.1 0
def fq_211_nat_list : List Nat := read_need
def fq_211 (i : Fin 16) : Bool := (fq_211_nat_list.getD i.1 0) != 0
theorem j_211_force_checked : ObeliskDictionary.evalForce fw_211 0 fq_211 = (ObeliskDictionary.ForceVal.free 0 3) := by decide

def fw_212_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u76)
def fw_212 (i : Fin 16) : Nat := fw_212_list.getD i.1 0
def fq_212_nat_list : List Nat := read_need
def fq_212 (i : Fin 16) : Bool := (fq_212_nat_list.getD i.1 0) != 0
theorem j_212_force_checked : ObeliskDictionary.evalForce fw_212 1 fq_212 = (ObeliskDictionary.ForceVal.free 1 2) := by decide

def r_213_list : List Nat := (ObeliskDictionary.packJointReadings [read_initial, read_u7, read_u77] 16)
def r_213 (i : Fin 16) : Nat := r_213_list.getD i.1 0
def q_213_list : List Nat := read_need
def q_213 (i : Fin 16) : Nat := q_213_list.getD i.1 0
theorem j_213_covers_refuted : ¬ ObeliskUnified.Covers r_213 q_213 := fun h =>
  collision_refutes (x := (⟨0, by decide⟩ : Fin 16)) (y := (⟨10, by decide⟩ : Fin 16)) rfl (by decide) ((fibre_iff r_213 q_213).mpr h)

def fw_214_list : List Nat := (ObeliskDictionary.packJointReadings [read_u7, read_u77] 16)
def fw_214 (i : Fin 16) : Nat := fw_214_list.getD i.1 0
def fq_214_nat_list : List Nat := read_need
def fq_214 (i : Fin 16) : Bool := (fq_214_nat_list.getD i.1 0) != 0
theorem j_214_force_checked : ObeliskDictionary.evalForce fw_214 0 fq_214 = (ObeliskDictionary.ForceVal.free 0 10) := by decide

def fw_215_list : List Nat := (ObeliskDictionary.changeNatLists read_u7 read_u77)
def fw_215 (i : Fin 16) : Nat := fw_215_list.getD i.1 0
def fq_215_nat_list : List Nat := read_need
def fq_215 (i : Fin 16) : Bool := (fq_215_nat_list.getD i.1 0) != 0
theorem j_215_force_checked : ObeliskDictionary.evalForce fw_215 1 fq_215 = (ObeliskDictionary.ForceVal.free 8 2) := by decide

#print axioms modelD_valid
#print axioms alg_o_verified
#print axioms alg_ax_verified
#print axioms alg_ay_verified
#print axioms alg_az_verified
#print axioms alg_xy_verified
#print axioms alg_xz_verified
#print axioms alg_yz_verified
#print axioms alg_axy_verified
#print axioms alg_axz_verified
#print axioms alg_ayz_verified
#print axioms alg_xyz_verified
#print axioms alg_all4_verified
#print axioms j_0_covers_refuted
#print axioms j_1_force_checked
#print axioms j_2_force_checked
#print axioms j_3_covers_refuted
#print axioms j_4_force_checked
#print axioms j_5_force_checked
#print axioms j_6_covers_refuted
#print axioms j_7_force_checked
#print axioms j_8_force_checked
#print axioms j_9_covers_refuted
#print axioms j_10_force_checked
#print axioms j_11_force_checked
#print axioms j_12_covers_refuted
#print axioms j_13_force_checked
#print axioms j_14_force_checked
#print axioms j_15_covers_refuted
#print axioms j_16_force_checked
#print axioms j_17_force_checked
#print axioms j_18_covers_refuted
#print axioms j_19_force_checked
#print axioms j_20_force_checked
#print axioms j_21_covers_refuted
#print axioms j_22_force_checked
#print axioms j_23_force_checked
#print axioms j_24_covers_refuted
#print axioms j_25_force_checked
#print axioms j_26_force_checked
#print axioms j_27_covers_refuted
#print axioms j_28_force_checked
#print axioms j_29_force_checked
#print axioms j_30_covers_refuted
#print axioms j_31_force_checked
#print axioms j_32_force_checked
#print axioms j_33_covers_refuted
#print axioms j_34_force_checked
#print axioms j_35_force_checked
#print axioms j_36_covers_refuted
#print axioms j_37_force_checked
#print axioms j_38_force_checked
#print axioms j_39_covers_refuted
#print axioms j_40_force_checked
#print axioms j_41_force_checked
#print axioms j_42_covers_refuted
#print axioms j_43_force_checked
#print axioms j_44_force_checked
#print axioms j_45_covers_refuted
#print axioms j_46_force_checked
#print axioms j_47_force_checked
#print axioms j_48_covers_refuted
#print axioms j_49_force_checked
#print axioms j_50_force_checked
#print axioms j_51_covers_refuted
#print axioms j_52_force_checked
#print axioms j_53_force_checked
#print axioms j_54_covers_proved
#print axioms j_55_force_checked
#print axioms j_56_force_checked
#print axioms j_57_covers_refuted
#print axioms j_58_force_checked
#print axioms j_59_force_checked
#print axioms j_60_covers_refuted
#print axioms j_61_force_checked
#print axioms j_62_force_checked
#print axioms j_63_covers_refuted
#print axioms j_64_force_checked
#print axioms j_65_force_checked
#print axioms j_66_covers_refuted
#print axioms j_67_force_checked
#print axioms j_68_force_checked
#print axioms j_69_covers_refuted
#print axioms j_70_force_checked
#print axioms j_71_force_checked
#print axioms j_72_covers_refuted
#print axioms j_73_force_checked
#print axioms j_74_force_checked
#print axioms j_75_covers_proved
#print axioms j_76_force_checked
#print axioms j_77_force_checked
#print axioms j_78_covers_refuted
#print axioms j_79_force_checked
#print axioms j_80_force_checked
#print axioms j_81_covers_refuted
#print axioms j_82_force_checked
#print axioms j_83_force_checked
#print axioms j_84_covers_refuted
#print axioms j_85_force_checked
#print axioms j_86_force_checked
#print axioms j_87_covers_refuted
#print axioms j_88_force_checked
#print axioms j_89_force_checked
#print axioms j_90_covers_refuted
#print axioms j_91_force_checked
#print axioms j_92_force_checked
#print axioms j_93_covers_refuted
#print axioms j_94_force_checked
#print axioms j_95_force_checked
#print axioms j_96_covers_refuted
#print axioms j_97_force_checked
#print axioms j_98_force_checked
#print axioms j_99_covers_refuted
#print axioms j_100_force_checked
#print axioms j_101_force_checked
#print axioms j_102_covers_refuted
#print axioms j_103_force_checked
#print axioms j_104_force_checked
#print axioms j_105_covers_refuted
#print axioms j_106_force_checked
#print axioms j_107_force_checked
#print axioms j_108_covers_refuted
#print axioms j_109_force_checked
#print axioms j_110_force_checked
#print axioms j_111_covers_refuted
#print axioms j_112_force_checked
#print axioms j_113_force_checked
#print axioms j_114_covers_refuted
#print axioms j_115_force_checked
#print axioms j_116_force_checked
#print axioms j_117_covers_refuted
#print axioms j_118_force_checked
#print axioms j_119_force_checked
#print axioms j_120_covers_refuted
#print axioms j_121_force_checked
#print axioms j_122_force_checked
#print axioms j_123_covers_refuted
#print axioms j_124_force_checked
#print axioms j_125_force_checked
#print axioms j_126_covers_refuted
#print axioms j_127_force_checked
#print axioms j_128_force_checked
#print axioms j_129_covers_refuted
#print axioms j_130_force_checked
#print axioms j_131_force_checked
#print axioms j_132_covers_refuted
#print axioms j_133_force_checked
#print axioms j_134_force_checked
#print axioms j_135_covers_refuted
#print axioms j_136_force_checked
#print axioms j_137_force_checked
#print axioms j_138_covers_refuted
#print axioms j_139_force_checked
#print axioms j_140_force_checked
#print axioms j_141_covers_proved
#print axioms j_142_force_checked
#print axioms j_143_force_checked
#print axioms j_144_covers_refuted
#print axioms j_145_force_checked
#print axioms j_146_force_checked
#print axioms j_147_covers_refuted
#print axioms j_148_force_checked
#print axioms j_149_force_checked
#print axioms j_150_covers_refuted
#print axioms j_151_force_checked
#print axioms j_152_force_checked
#print axioms j_153_covers_refuted
#print axioms j_154_force_checked
#print axioms j_155_force_checked
#print axioms j_156_covers_refuted
#print axioms j_157_force_checked
#print axioms j_158_force_checked
#print axioms j_159_covers_refuted
#print axioms j_160_force_checked
#print axioms j_161_force_checked
#print axioms j_162_covers_refuted
#print axioms j_163_force_checked
#print axioms j_164_force_checked
#print axioms j_165_covers_refuted
#print axioms j_166_force_checked
#print axioms j_167_force_checked
#print axioms j_168_covers_refuted
#print axioms j_169_force_checked
#print axioms j_170_force_checked
#print axioms j_171_covers_refuted
#print axioms j_172_force_checked
#print axioms j_173_force_checked
#print axioms j_174_covers_refuted
#print axioms j_175_force_checked
#print axioms j_176_force_checked
#print axioms j_177_covers_refuted
#print axioms j_178_force_checked
#print axioms j_179_force_checked
#print axioms j_180_covers_refuted
#print axioms j_181_force_checked
#print axioms j_182_force_checked
#print axioms j_183_covers_refuted
#print axioms j_184_force_checked
#print axioms j_185_force_checked
#print axioms j_186_covers_refuted
#print axioms j_187_force_checked
#print axioms j_188_force_checked
#print axioms j_189_covers_refuted
#print axioms j_190_force_checked
#print axioms j_191_force_checked
#print axioms j_192_covers_refuted
#print axioms j_193_force_checked
#print axioms j_194_force_checked
#print axioms j_195_covers_refuted
#print axioms j_196_force_checked
#print axioms j_197_force_checked
#print axioms j_198_covers_refuted
#print axioms j_199_force_checked
#print axioms j_200_force_checked
#print axioms j_201_covers_refuted
#print axioms j_202_force_checked
#print axioms j_203_force_checked
#print axioms j_204_covers_proved
#print axioms j_205_force_checked
#print axioms j_206_force_checked
#print axioms j_207_covers_refuted
#print axioms j_208_force_checked
#print axioms j_209_force_checked
#print axioms j_210_covers_refuted
#print axioms j_211_force_checked
#print axioms j_212_force_checked
#print axioms j_213_covers_refuted
#print axioms j_214_force_checked
#print axioms j_215_force_checked
end Cert_Pairs
