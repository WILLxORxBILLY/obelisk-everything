import SixGapsCert

/- Row provenance for the finite .obl certificate. The four pinned source
   columns below are compared to SevenIdeal.obl by replay.py. -/
namespace GapRows
open Cert_SixGaps

def code (p : Fin 4 → Bool) : Nat :=
  (p 0).toNat + 2 * (p 1).toNat + 4 * (p 2).toNat + 8 * (p 3).toNat

def pack (x y u v : List Nat) : List Nat :=
  (List.range x.length).map fun i =>
    x.getD i 0 + 2 * y.getD i 0 + 4 * u.getD i 0 + 8 * v.getD i 0

theorem seven :
    read_lowL = [0,1,0,1,1,1,1] ∧ read_lowR = [0,0,1,1,1,1,1] ∧
    read_upperB = [0,0,0,0,1,0,1] ∧ read_upperC = [0,0,0,0,0,1,1] ∧
    pack read_lowL read_lowR read_upperB read_upperC = case_ideals.map code ∧
    case_ideals.map code = [0,1,2,3,7,11,15] := by decide

theorem translated :
    case_centered.map code = (case_ideals.map code).map (· ^^^ 3) ∧
    case_centered.map code = [3,2,1,0,4,8,12] ∧
    read_selected = [1,1,1,0,1,1,1] ∧
    case_six.map code = [1,2,3,4,8,12] := by decide

theorem level_set :
    case_cube.map code = List.range 16 ∧ read_quadratic.length = 16 ∧
    ((case_cube.map code).zip read_quadratic).filterMap (fun (i, bit) =>
      if bit = 1 then some i else none) = case_six.map code := by decide

def pairs : List Nat → List (Nat × Nat)
  | [] => []
  | x :: xs => xs.map (fun y => (x,y)) ++ pairs xs

def endpoints := (case_firsts.map code).zip (case_seconds.map code)
def gaps := pack read_dx read_dy read_du read_dv

theorem listing :
    case_firsts.length = 15 ∧ case_seconds.length = 15 ∧
    endpoints = pairs (case_six.map code) ∧
    gaps = endpoints.map (fun (i,j) => i ^^^ j) ∧
    gaps.length = 15 ∧ gaps.Nodup ∧ (∀ i : Fin 15, i.val + 1 ∈ gaps) := by decide

theorem polar :
    read_polar = read_gapQ ∧ read_gapQ = gaps.map (fun g => read_quadratic.getD g 0) ∧
    read_polar = (case_firsts.zip case_seconds).map (fun (u,v) =>
      (ObeliskDictionary.pairD modelD u v).toNat) := by decide

#print axioms seven
#print axioms translated
#print axioms level_set
#print axioms listing
#print axioms polar
end GapRows
