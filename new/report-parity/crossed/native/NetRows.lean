import NetCert
import Net

/- Site 0 is X, 1 is Z and 2 is J. Use the exported dictionary profile
   terms and the exact Net actions on sites and on the length. -/
namespace NetRows
open Cert_Net ObeliskDictionary
set_option autoImplicit false

abbrev P := Fin 2 → Bool
abbrev E := Net.Edge (Fin 3)
def x : E := ⟨1,2,by decide⟩
def z : E := ⟨0,2,by decide⟩
def j : E := ⟨0,1,by decide⟩
def points : List (Fin 3) := [0,1,2]
def profile (i : Fin 3) : P := case_sites.getD i.val alg_I
def bits (u : P) := [u 0,u 1]

theorem letters :
    case_sites.map bits = [[true,false],[false,true],[true,true]] ∧
    (([x,z,j].zip case_sites).all fun (a,p) => points.all fun r =>
      bits (turnProfile modelD p (profile r)) == bits (profile (Net.swap a r)) &&
      pairD modelD (profile r) p == (Net.swap a r != r)) = true := by decide +kernel

def words : List (List E) := [[], [x,x], [z,z], [x,x,x], [z,z,x]]
def sitesAfter (w : List E) := points.map (Future.run Net.swap w)
def touched (w : List E) := (w.any fun a => Net.swap a 1 != 1).toNat
def lengthRead (w : List E) := Future.run (Net.count (Fin 3)).step w 0

theorem ends :
    [case_sites,case_xx,case_zz,case_xxx,case_zzx].map (List.map bits) =
      words.map (fun w => (sitesAfter w).map (bits ∘ profile)) ∧
    words.map sitesAfter = [[0,1,2],[0,1,2],[0,1,2],[0,2,1],[0,2,1]] := by
  decide +kernel

theorem readings :
    read_support = words.map touched ∧ read_support = [0,1,0,1,1] ∧
    read_hi.zipWith (fun h l => 2*h+l) read_lo = words.map lengthRead ∧
    words.map lengthRead = [0,2,2,3,3] := by decide +kernel

#print axioms letters
#print axioms ends
#print axioms readings
end NetRows
