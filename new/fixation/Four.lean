import Moving
import RequiredActor
open ObeliskDictionary ObeliskBridge Preservation ObeliskUnified Distance Geometry
open Fixation Cert_RequiredActor
namespace Four
local notation "B" => pairD modelD
local notation "F" => produceProfile modelD
local infixl:65 " +ₒ " => otherProfile
local notation "Z" => (fun _ : Fin 4 => false)
abbrev p := alg_p
abbrev x := alg_x
abbrev y := alg_y
abbrev b : P 4 := atomProfile 1
abbrev c : P 4 := atomProfile 2
def H (m : P 4) := m = b ∨ m = c

theorem dataBridge :
    case_byC = case_partners.map (F c) ∧ case_byP = case_partners.map (F p) ∧
    read_passes = [0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0] ∧
    F c x = y ∧ F c y = x ∧ x +ₒ y = c ∧ B p x = true ∧ B p y = true ∧
    B b x = false ∧ B b (F p x) = true ∧ B x y = true := by
  exact ⟨rfl,rfl,by decide,by funext j;revert j;decide,by funext j;revert j;decide,
    by funext j;revert j;decide,by decide,by decide,by decide,by decide,by decide⟩

def vec (r s t u : Bool) : P 4 := fun j =>
  if j.val = 0 then r else if j.val = 1 then s else if j.val = 2 then t else u

theorem identified : SelfView.Identity modelD p H x := by
  apply (SelfView.identify modelD modelD_valid.1 modelD_valid.2 p H (a:=x) (by decide)).mpr
  intro z q hit
  have all : ∀ r s t u, let v := vec r s t u
    B p v = false → B b v = false → B c v = false → B x v = false →
    ∀ j, v j = false := by decide
  have e : vec (z 0) (z 1) (z 2) (z 3) = z := by
    funext j
    match j with
    | ⟨0,_⟩ | ⟨1,_⟩ | ⟨2,_⟩ | ⟨3,_⟩ => rfl
  have w := all (z 0) (z 1) (z 2) (z 3)
  rw [e] at w
  have k : z = Z := funext (w q.1 (q.2 _ (.inl rfl)) (q.2 _ (.inr rfl)) hit)
  rw [k]; intro; rfl

theorem hidden : Local modelD p H x y := by
  apply (SelfView.exact modelD modelD_valid.1 modelD_valid.2 p H).mpr
  refine ⟨by decide,⟨rfl,fun _ _ => rfl⟩,by decide,?_⟩
  rintro m (rfl|rfl) <;> decide

theorem apart : ¬ Row modelD y x :=
  fun w => (by decide : B x y ≠ B x x) (w x)

theorem actor (m t : P 4) (s : Local modelD p H x t) :
    (B m t = true ∧ Local modelD p H x (F m t)) ↔ Row modelD m c := by
  have h : B p x = true := by decide
  rw [replacement modelD modelD_valid.1 modelD_valid.2 h identified hidden apart s,
      dataBridge.2.2.2.2.2.1]

theorem selfLeaves : ¬ Local modelD p H x (F p x) := by
  intro v
  have k := (SelfView.exact modelD modelD_valid.1 modelD_valid.2 p H).mp v
  exact (by decide : B b x ≠ B b (F p x)) (k.2.2.2 b (.inl rfl))

end Four
#print axioms Four.dataBridge
#print axioms Four.identified
#print axioms Four.hidden
#print axioms Four.apart
#print axioms Four.actor
#print axioms Four.selfLeaves
