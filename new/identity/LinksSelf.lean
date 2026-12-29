import Exchange
import OwnIdentity
open ObeliskDictionary Preservation Geometry Distance Cert_OwnIdentity SelfView
namespace LinksSelf
abbrev a : P 2 := atomProfile 0
abbrev b : P 2 := atomProfile 1
abbrev p := alg_p
def noneNamed : P 2 → Prop := fun _ => False
local notation "B" => pairD modelD
local notation "T" => turnProfile modelD
local notation "Z" => (fun _ : Fin 2 => false)

theorem actual :
    case_right = List.zipWith (turnProfile modelD) (case_pairs.map headProfile) case_partner ∧
    cview_0_list = compareProfileCases modelD p (case_pairs.map headProfile) ∧
    read_v = [1,1,0,0,1,1] ∧ read_nextV = [1,1,1,1,0,0] ∧
    read_tag = [0,1,1,1,1,0] ∧ ccls_0_list = [0,0,1,1,2,2] ∧
    case_moved = case_live.map (T p) := by
  exact ⟨rfl,by decide,by decide,by decide,by decide,rfl,rfl⟩

theorem cycle :
    B p a = true ∧ B p b = true ∧ B a b = true ∧
    T p p = p ∧ T p a = b ∧ T p b = a ∧ otherProfile a p = b := by
  exact ⟨by decide,by decide,by decide,by funext i;revert i;decide,
    by funext i;revert i;decide,by funext i;revert i;decide,by funext i;revert i;decide⟩

def vec (i j : Bool) : P 2 := fun k => if k.val = 0 then i else j

theorem silent : Only modelD p noneNamed := by
  intro z
  constructor
  · intro q
    have all : ∀ i j, B p (vec i j) = false →
        (∀ k, vec i j k = false) ∨ (∀ k, vec i j k = p k) := by decide
    have t : vec (z 0) (z 1) = z := by
      funext k
      match k with
      | ⟨0,_⟩ => rfl
      | ⟨1,_⟩ => rfl
    have w := all (z 0) (z 1)
    rw [t] at w
    rcases w q.1 with h|h
    · have e : z = Z := funext h
      exact .inl (fun _ => by rw [e])
    · have e : z = p := funext h
      exact .inr (fun _ => by rw [e])
  · intro i
    refine ⟨?_,fun _ h => False.elim h⟩
    rcases i with l|l <;> rw [l] <;> decide

theorem same :
    SelfView.Identity modelD p noneNamed a ∧ SameView modelD p noneNamed p a p b := by
  have w := (sharp modelD modelD_valid.1 modelD_valid.2 p noneNamed cycle.1).mpr silent
  rw [cycle.2.2.2.2.2.2] at w
  exact w

theorem different : ¬ Row modelD b a := by
  intro h
  have v := h a
  exact (by decide : B a b ≠ B a a) v

theorem named (H : P 2 → Prop) :
    SameView modelD p H p a p b ↔ ∀ m, H m → B m p = false := by
  have e := blind modelD modelD_valid.1 modelD_valid.2 p H a
  rw [cycle.2.2.2.2.2.2] at e
  exact e.trans ⟨fun i => i.2,fun h => ⟨by decide,h⟩⟩

theorem parent (H : P 2 → Prop) (e : H a ∨ H b) : ¬ SameView modelD p H p a p b := by
  intro v
  have q := (named H).mp v
  rcases e with i|j
  · exact (by decide : B a p ≠ false) (q a i)
  · exact (by decide : B b p ≠ false) (q b j)

-- The one-sided turn stays. The forward crossing takes p out of slot one.
theorem crossing : ¬ SameView modelD p noneNamed p a (T p a) p := by
  intro v
  have h := v _ _ _ _ Built.first (.own .first)
  exact (by decide : B p (T p p) ≠ B (T p a) (T p (T p a))) h

end LinksSelf
#print axioms LinksSelf.actual
#print axioms LinksSelf.cycle
#print axioms LinksSelf.silent
#print axioms LinksSelf.same
#print axioms LinksSelf.different
#print axioms LinksSelf.named
#print axioms LinksSelf.parent
#print axioms LinksSelf.crossing
